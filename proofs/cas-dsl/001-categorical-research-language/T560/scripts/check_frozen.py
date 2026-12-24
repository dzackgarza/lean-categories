"""Compare the kernel in the working tree and in every later commit with the tag of its freeze."""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

KERNEL = "CasElaborator"
LAKEFILE = "lakefile.lean"
MANIFEST = "lake-manifest.json"
CONTRACT = "cas_leaf_contracts"
LIBRARY = "CasContract"
PIN = re.compile(
    r"(^require (?:lean_categories|cas_leaf_contracts) from git\s+\"[^\"]*\" @ \")[0-9a-f]{40}(\")",
    re.MULTILINE,
)


def git(root: Path, *arguments: str) -> bytes:
    command = ["git", "-C", str(root), *arguments]
    return subprocess.run(command, check=True, capture_output=True).stdout


def tag_exists(root: Path, tag: str) -> bool:
    command = ["git", "-C", str(root), "rev-parse", "--verify", "--quiet", f"refs/tags/{tag}^{{commit}}"]
    return subprocess.run(command, check=False, capture_output=True).returncode == 0


def without_pins(text: str) -> str:
    return PIN.sub(r"\1REV\2", text)


def changed_paths(root: Path, tag: str) -> list[str]:
    """The kernel files, and `lakefile.lean` up to its two pins, that differ from the tag."""
    tracked = git(root, "diff", "--name-only", "--no-renames", "-z", tag, "--", KERNEL)
    untracked = git(root, "ls-files", "--others", "-z", "--", KERNEL)
    paths = {path for path in (tracked + untracked).decode().split("\0") if path}
    before = git(root, "show", f"{tag}:{LAKEFILE}").decode()
    file = root / LAKEFILE
    now = file.read_text(encoding="utf-8") if file.is_file() else ""
    if without_pins(before) != without_pins(now):
        paths.add(LAKEFILE)
    return sorted(paths)


def is_ancestor(root: Path, tag: str) -> bool:
    command = ["git", "-C", str(root), "merge-base", "--is-ancestor", f"refs/tags/{tag}", "HEAD"]
    return subprocess.run(command, check=False).returncode == 0


def lakefile_at(root: Path, commit: str) -> str:
    """The text of `lakefile.lean` up to its two pins, empty when the commit has no such file."""
    if not git(root, "ls-tree", "--name-only", commit, "--", LAKEFILE):
        return ""
    return without_pins(git(root, "show", f"{commit}:{LAKEFILE}").decode())


def changed_commits(root: Path, tag: str) -> list[tuple[str, str]]:
    """The kernel paths that a commit after the tag changes against its first parent, with its short hash."""
    changes = []
    commits = git(root, "rev-list", "--reverse", "--topo-order", f"refs/tags/{tag}..HEAD").decode().split()
    for commit in commits:
        parent = f"{commit}^1"
        names = git(root, "diff", "--name-only", "--no-renames", "-z", parent, commit, "--", KERNEL)
        paths = [path for path in names.decode().split("\0") if path]
        if lakefile_at(root, parent) != lakefile_at(root, commit):
            paths.append(LAKEFILE)
        short = git(root, "rev-parse", "--short", commit).decode().strip()
        changes += [(path, short) for path in sorted(paths)]
    return changes


def contract_revision(manifest: str) -> str:
    return next(entry["rev"] for entry in json.loads(manifest)["packages"] if entry["name"] == CONTRACT)


def changed_contract(root: Path, tag: str) -> list[str]:
    """The files of the contract library, without the published interfaces, that differ from the tag."""
    before = contract_revision(git(root, "show", f"{tag}:{MANIFEST}").decode())
    now = contract_revision((root / MANIFEST).read_text(encoding="utf-8"))
    clone = root / ".lake" / "packages" / CONTRACT
    selected = [f"{LIBRARY}/", f":(exclude){LIBRARY}/Ports/"]
    names = git(clone, "diff", "--name-only", "--no-renames", "-z", before, now, "--", *selected)
    return sorted(path for path in names.decode().split("\0") if path)


def compare(root: Path, tag: str, contract: bool = False) -> tuple[int, list[str]]:
    if not tag_exists(root, tag):
        return 2, [f"missing tag: {tag}"]
    if not is_ancestor(root, tag):
        return 1, [f"not an ancestor: {tag}"]
    lines = [f"changed since {tag}: {path}" for path in changed_paths(root, tag)]
    lines += [f"changed since {tag}: {path} (commit {short})" for path, short in changed_commits(root, tag)]
    status = int(bool(lines))
    lines = lines or ["frozen: no kernel change"]
    if contract:
        paths = changed_contract(root, tag)
        status = int(status or bool(paths))
        lines += [f"contract changed since {tag}: {path}" for path in paths] or [
            "frozen: no change of the contract library"
        ]
    return status, lines


LAKE = """require lean_categories from git
  "https://example.org/lean-categories" @ "{0}"

require cas_leaf_contracts from git
  "https://example.org/contracts" @ "{1}"
"""


def commit(root: Path, message: str) -> str:
    identity = ("-c", "user.name=test", "-c", "user.email=test@example.org")
    git(root, "add", "-A")
    git(root, *identity, "commit", "-q", "--no-verify", "--allow-empty", "-m", message)
    return git(root, "rev-parse", "--short", "HEAD").decode().strip()


def write(file: Path, text: str) -> None:
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text(text, encoding="utf-8")


def manifest(revision: str) -> str:
    return json.dumps({"packages": [{"name": CONTRACT, "rev": revision}]})


def example(root: Path) -> None:
    write(root / KERNEL / "Runtime.lean", "-- 1\n")
    write(root / LAKEFILE, LAKE.format("a" * 40, "a" * 40))
    write(root / MANIFEST, manifest("a" * 40))
    git(root, "init", "-q")
    commit(root, "one")
    git(root, "tag", "t")


def working_tree_cases() -> list[tuple[object, object]]:
    """The found and the expected result for six states of the working tree."""
    a, b = "a" * 40, "b" * 40
    runtime, other = f"{KERNEL}/Runtime.lean", f"{KERNEL}/Other.lean"
    unchanged = (0, ["frozen: no kernel change"])
    cases = [
        ("t", {}, unchanged),
        ("t", {runtime: "-- 2\n"}, (1, [f"changed since t: {runtime}"])),
        ("t", {other: "-- 1\n"}, (1, [f"changed since t: {other}"])),
        ("t", {LAKEFILE: LAKE.format(b, a)}, unchanged),
        ("t", {LAKEFILE: LAKE.format(a, a) + "-- 1\n"}, (1, [f"changed since t: {LAKEFILE}"])),
        ("u", {}, (2, ["missing tag: u"])),
    ]
    results: list[tuple[object, object]] = []
    for tag, files, expected in cases:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            example(root)
            for path, text in files.items():
                write(root / path, text)
            results.append((compare(root, tag), expected))
    return results


def history_cases() -> list[tuple[object, object]]:
    """A change that is taken back, and a tag on another branch."""
    runtime = f"{KERNEL}/Runtime.lean"
    with tempfile.TemporaryDirectory() as directory:
        root = Path(directory)
        example(root)
        write(root / runtime, "-- 2\n")
        first = commit(root, "two")
        write(root / runtime, "-- 1\n")
        second = commit(root, "three")
        restored = compare(root, "t")
        git(root, "checkout", "-q", "-b", "side", "t")
        commit(root, "four")
        git(root, "tag", "s")
        git(root, "checkout", "-q", "-b", "last", "t")
        aside = compare(root, "s")
    lines = [f"changed since t: {runtime} (commit {short})" for short in (first, second)]
    return [(restored, (1, lines)), (aside, (1, ["not an ancestor: s"]))]


def contract_cases() -> list[tuple[object, object]]:
    """Two contract revisions that differ in the published interfaces only, and two that do not."""
    results: list[tuple[object, object]] = []
    kernel, same = "frozen: no kernel change", "frozen: no change of the contract library"
    library = f"{LIBRARY}/Wire.lean"
    for path, expected in [
        (f"{LIBRARY}/Ports/Sets.lean", (0, [kernel, same])),
        (library, (1, [kernel, f"contract changed since t: {library}"])),
    ]:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            clone = root / ".lake" / "packages" / CONTRACT
            write(clone / library, "-- 1\n")
            git(clone, "init", "-q")
            commit(clone, "one")
            before = git(clone, "rev-parse", "HEAD").decode().strip()
            write(clone / path, "-- 2\n")
            commit(clone, "two")
            now = git(clone, "rev-parse", "HEAD").decode().strip()
            write(root / ".gitignore", ".lake/\n")
            example(root)
            write(root / MANIFEST, manifest(before))
            commit(root, "pin")
            git(root, "tag", "--force", "t")
            write(root / MANIFEST, manifest(now))
            results.append((compare(root, "t", contract=True), expected))
    return results


def self_test() -> int:
    results = working_tree_cases() + history_cases() + contract_cases()
    failed = [(found, expected) for found, expected in results if found != expected]
    for found, expected in failed:
        print(f"check_frozen self-test: expected {expected}, found {found}")
    if not failed:
        print(f"check_frozen self-test: {len(results)} cases ok")
    return int(bool(failed))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tag", nargs="?", help="default: the line of frozen.tag")
    parser.add_argument("--contract", action="store_true", help="compare the contract library too")
    parser.add_argument("--self-test", action="store_true")
    options = parser.parse_args()
    if options.self_test:
        return self_test()
    root = Path(__file__).resolve().parent.parent
    tag = options.tag or (root / "frozen.tag").read_text(encoding="utf-8").strip()
    status, lines = compare(root, tag, options.contract)
    print("\n".join(lines))
    return status


if __name__ == "__main__":
    sys.exit(main())
