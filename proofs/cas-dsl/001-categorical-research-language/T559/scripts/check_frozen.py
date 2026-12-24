"""Compare the kernel in the working tree with the tag at which it was frozen."""

from __future__ import annotations

import argparse
import re
import subprocess
import sys
import tempfile
from pathlib import Path

KERNEL = "CasElaborator"
LAKEFILE = "lakefile.lean"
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


def compare(root: Path, tag: str) -> tuple[int, list[str]]:
    if not tag_exists(root, tag):
        return 2, [f"missing tag: {tag}"]
    paths = changed_paths(root, tag)
    if paths:
        return 1, [f"changed since {tag}: {path}" for path in paths]
    return 0, ["frozen: no kernel change"]


LAKE = """require lean_categories from git
  "https://example.org/lean-categories" @ "{0}"

require cas_leaf_contracts from git
  "https://example.org/contracts" @ "{1}"
"""


def self_test() -> int:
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
    failed = 0
    for tag, files, expected in cases:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / KERNEL).mkdir()
            (root / runtime).write_text("-- 1\n", encoding="utf-8")
            (root / LAKEFILE).write_text(LAKE.format(a, a), encoding="utf-8")
            git(root, "init", "-q")
            git(root, "add", ".")
            identity = ("-c", "user.name=test", "-c", "user.email=test@example.org")
            git(root, *identity, "commit", "-q", "--no-verify", "-m", "one")
            git(root, "tag", "t")
            for path, text in files.items():
                (root / path).write_text(text, encoding="utf-8")
            found = compare(root, tag)
        if found != expected:
            print(f"check_frozen self-test: expected {expected}, found {found}")
            failed += 1
    if not failed:
        print(f"check_frozen self-test: {len(cases)} cases ok")
    return int(failed > 0)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tag", nargs="?", help="default: the line of frozen.tag")
    parser.add_argument("--self-test", action="store_true")
    options = parser.parse_args()
    if options.self_test:
        return self_test()
    root = Path(__file__).resolve().parent.parent
    tag = options.tag or (root / "frozen.tag").read_text(encoding="utf-8").strip()
    status, lines = compare(root, tag)
    print("\n".join(lines))
    return status


if __name__ == "__main__":
    sys.exit(main())
