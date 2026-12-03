"""Focused-build regressions for lean-categories#245.

Two defects were observed while preparing a focused build (feature 005 T001,
`docs/evidence/feature-005-t001/README.md`, environment defects 1 and 3):

1. `$HOME/.elan/bin` does not exist on the provider host, so the `justfile`'s
   `ELAN_HOME/bin` path prepend supplies no `lake` and the recipe silently runs
   the system Lean at `/opt/lean/bin/lake` (4.33.1) instead of the toolchain
   `lean-toolchain` pins (`leanprover/lean4:v4.37.0-rc1`). The focused build then
   fails on the system compiler's own missing Olean, not on the target module.
2. `scripts/cache-get.sh` treats a store entry without a `.complete` marker as
   cold, and its refill path deletes a pre-existing entry (`rm -rf`) before a
   replacement exists. When Mathlib's cache executable does not elaborate at the
   pin (`Cache/Requests.lean:1008`), the run aborts and the entry is gone.

The regressions drive the real entry points: the `justfile` recipe for defect 1,
and `scripts/cache-get.sh` for defect 2 against a workspace shaped like a
worktree (a package checkout at a revision, a manifest naming it, a store entry,
and a `lake` that answers exactly the two calls the script makes). What the
fixture substitutes is the environment: the store, and the cache tool's failure.
The script, its store layout, its lock, its certification and its eviction are
the repository's own.

Run with:

    python3 -m pytest tests/focused_build -q
"""

import json
import os
import re
import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[2]
CACHE_GET = ROOT / "scripts" / "cache-get.sh"
TOOLCHAIN_SCRIPT = ROOT / "scripts" / "lean-toolchain-bin.sh"
PIN = (ROOT / "lean-toolchain").read_text().strip()
FOCUSED_MODULE = "LeanCategories/CategoryTheory/OneCat/Universes.lean"

# `scripts/cache-get.sh` keys an entry by the toolchain file with every run of
# characters outside `[A-Za-z0-9._-]` folded to one underscore.
TOOL = re.sub(r"[^A-Za-z0-9._-]+", "_", PIN)

# The two Lake calls `scripts/cache-get.sh` makes. `build --no-build` is its
# certification of an entry against the workspace; `exe cache get` is the cache
# preparation whose failure at the pin is the observed one.
STUB_LAKE = """#!/usr/bin/env bash
printf 'stub-lake %s\\n' "$*" >> "${STUB_LAKE_LOG:?}"
case "${1:-}" in
  build)
    if [ "${2:-}" = "--no-build" ]; then
      if [ "${STUB_CERTIFY_EXIT:-1}" = 0 ]; then exit 0; fi
      echo "stub-lake: the workspace does not certify against the store" >&2
      exit "${STUB_CERTIFY_EXIT:-1}"
    fi
    echo "stub-lake: build failed" >&2
    exit 1 ;;
  exe)
    echo "stub-lake: error: Mathlib/Cache/Requests.lean:1008:8: expected term" >&2
    exit "${STUB_CACHE_EXIT:-1}" ;;
  *)
    echo "stub-lake: unsupported call: $*" >&2
    exit 1 ;;
esac
"""


def elan_toolchain_dir(elan_home: Path) -> str:
    """The toolchain directory name Elan uses for the pin."""
    return PIN.replace("/", "--").replace(":", "---")


def toolchain_bin(elan_home: Path) -> Path:
    return elan_home / "toolchains" / elan_toolchain_dir(elan_home) / "bin"


def git(cwd: Path, *args: str) -> None:
    subprocess.run(
        ["git", "-C", str(cwd), "-c", "user.name=fixture", "-c", "user.email=fixture@example.invalid", *args],
        check=True,
        capture_output=True,
    )


def snapshot(directory: Path) -> dict:
    """Every file under `directory`, with the bytes and inode it holds."""
    return {
        str(path.relative_to(directory)): (path.stat().st_ino, path.read_bytes())
        for path in sorted(directory.rglob("*"))
        if path.is_file()
    }


def make_workspace(base: Path, *, complete_marker: bool) -> dict:
    """A worktree-shaped workspace, its store entry, and the pinned toolchain.

    The workspace is a git repository with one package checkout at a revision,
    which is what `named_revs`, `pkg_rev` and `git worktree list` read. The
    store entry is hardlinked into the workspace, which is what a worktree
    linked into the shared store looks like.
    """
    workspace = base / "workspace"
    (workspace / "scripts").mkdir(parents=True)
    shutil.copy2(CACHE_GET, workspace / "scripts" / "cache-get.sh")
    if TOOLCHAIN_SCRIPT.exists():
        shutil.copy2(TOOLCHAIN_SCRIPT, workspace / "scripts" / "lean-toolchain-bin.sh")
    (workspace / "lean-toolchain").write_text(PIN + "\n")
    (workspace / ".gitignore").write_text(".lake/\n")

    package = workspace / ".lake" / "packages" / "mathlib"
    package.mkdir(parents=True)
    (package / "Mathlib.lean").write_text("-- fixture: Mathlib's root module\n")
    (package / "README.md").write_text("fixture package for lean-categories#245\n")
    git(package, "init", "-q", "-b", "main")
    git(package, "add", "-A")
    git(package, "commit", "-qm", "fixture package")
    rev = subprocess.run(
        ["git", "-C", str(package), "rev-parse", "HEAD"],
        check=True,
        capture_output=True,
        text=True,
    ).stdout.strip()

    (workspace / "lake-manifest.json").write_text(
        json.dumps({"packages": [{"name": "mathlib", "rev": rev}]}) + "\n"
    )
    git(workspace, "init", "-q", "-b", "main")
    git(workspace, "add", "-A")
    git(workspace, "commit", "-qm", "fixture workspace")

    # The pinned toolchain, installed where Elan would have it. `$ELAN_HOME/bin`
    # is deliberately absent: that is the host condition of the defect.
    elan_home = base / "elan"
    bin_dir = toolchain_bin(elan_home)
    bin_dir.mkdir(parents=True)
    (bin_dir / "lake").write_text(STUB_LAKE)
    (bin_dir / "lake").chmod(0o755)
    (bin_dir / "lean").write_text(
        '#!/usr/bin/env bash\necho "Lean (version %s, fixture toolchain)"\n' % PIN.split(":")[-1]
    )
    (bin_dir / "lean").chmod(0o755)

    store = base / "store"
    entry = store / "mathlib" / f"{rev}-{TOOL}"
    (entry / "lib" / "lean").mkdir(parents=True)
    (entry / "lib" / "lean" / "Mathlib.olean").write_bytes(b"pre-existing olean bytes\n")
    (entry / "lib" / "lean" / "Mathlib.ilean").write_text("pre-existing ilean bytes\n")
    if complete_marker:
        (entry / ".complete").write_text("")

    tree = package / ".lake" / "build" / "lib" / "lean"
    tree.mkdir(parents=True)
    os.link(entry / "lib" / "lean" / "Mathlib.olean", tree / "Mathlib.olean")

    return {
        "workspace": workspace,
        "package": package,
        "tree": tree,
        "store": store,
        "entry": entry,
        "elan_home": elan_home,
        "bin_dir": bin_dir,
        "lake-log": base / "lake-log",
    }


def run_cache_get(fixture: dict, *, certify_exit: int, cache_exit: int = 1) -> subprocess.CompletedProcess:
    log = fixture["lake-log"]
    env = dict(os.environ)
    env.update(
        {
            "ELAN_HOME": str(fixture["elan_home"]),
            "MATHLIB_BUILD_STORE": str(fixture["store"]),
            "STUB_LAKE_LOG": str(log),
            "STUB_CERTIFY_EXIT": str(certify_exit),
            "STUB_CACHE_EXIT": str(cache_exit),
            "PATH": f"{fixture['bin_dir']}:/usr/local/bin:/usr/bin:/bin",
            "TMPDIR": str(fixture["workspace"] / ".tmp"),
        }
    )
    return subprocess.run(
        ["bash", str(fixture["workspace"] / "scripts" / "cache-get.sh")],
        cwd=fixture["workspace"],
        env=env,
        capture_output=True,
        text=True,
        timeout=300,
    )


def calls(fixture: dict) -> str:
    log = fixture["lake-log"]
    return log.read_text() if log.exists() else ""


@pytest.fixture
def scratch(request):
    base = ROOT / ".tmp" / "focused-build-tests" / request.node.name
    shutil.rmtree(base, ignore_errors=True)
    base.mkdir(parents=True)
    try:
        yield base
    finally:
        shutil.rmtree(base, ignore_errors=True)


def test_focused_recipe_reports_the_missing_pinned_toolchain(scratch):
    """The recipe must name the absent Elan installation, not run a system Lean.

    Red before the repair: with `$HOME/.elan` absent the recipe's path prepend
    supplies nothing, `lake` resolves to the system Lean, and the run fails on
    that compiler instead of resolving the pin.
    """
    just = shutil.which("just")
    assert just, "the focused recipes run through `just`"
    home = scratch / "home"
    home.mkdir()
    env = {key: value for key, value in os.environ.items() if key != "ELAN_HOME"}
    env["HOME"] = str(home)
    env["PATH"] = f"{Path(just).parent}:{os.environ['PATH']}"
    (scratch / "tmp").mkdir()
    env["TMPDIR"] = str(scratch / "tmp")
    result = subprocess.run(
        [just, "test-file", FOCUSED_MODULE],
        cwd=ROOT,
        env=env,
        capture_output=True,
        text=True,
        timeout=600,
    )
    output = result.stdout + result.stderr
    expected = str(toolchain_bin(home / ".elan"))
    assert result.returncode != 0, output
    assert expected in output, f"the failure must name the missing installation {expected}:\n{output}"
    assert "/opt/lean" not in output, f"the recipe fell back to the system Lean:\n{output}"


def test_toolchain_script_resolves_the_pin(scratch):
    """The pinned toolchain's own `lean` is what the recipes put on the path."""
    result = subprocess.run(
        [str(TOOLCHAIN_SCRIPT)],
        cwd=ROOT,
        capture_output=True,
        text=True,
        timeout=60,
    )
    assert result.returncode == 0, result.stderr
    resolved = Path(result.stdout.strip())
    elan_home = Path(os.environ.get("ELAN_HOME") or Path.home() / ".elan")
    assert resolved == toolchain_bin(elan_home)
    version = subprocess.run(
        [str(resolved / "lean"), "--version"], capture_output=True, text=True, check=True
    ).stdout
    pinned_version = PIN.split(":")[-1].lstrip("v")
    assert pinned_version in version, version


def test_entry_without_a_marker_is_verified_and_adopted(scratch):
    """A marker is not what makes an entry valid; Lake certifying it is.

    Red before the repair: the entry is treated as cold, this worktree's tree is
    dropped, and the run fails in cache preparation with a usable entry present.
    """
    fixture = make_workspace(scratch, complete_marker=False)
    entry = fixture["entry"]
    before = snapshot(entry)

    result = run_cache_get(fixture, certify_exit=0)

    output = result.stdout + result.stderr
    assert result.returncode == 0, output
    assert (entry / ".complete").is_file(), output
    after = snapshot(entry)
    kept = {path: value for path, value in after.items() if path in before}
    assert kept == before, "adopting the entry must not rewrite what it holds"
    assert "exe cache get" not in calls(fixture), (
        "a certified entry needs no cache preparation:\n" + calls(fixture)
    )
    assert fixture["tree"].joinpath("Mathlib.olean").stat().st_ino == after["lib/lean/Mathlib.olean"][0], (
        "the workspace must link the adopted entry"
    )


def test_failed_cache_preparation_preserves_a_marked_entry(scratch):
    """A cache failure leaves every pre-existing entry intact and usable.

    Red before the repair: the refill path deletes the entry (`rm -rf`) before
    the replacement exists, and the run then aborts in cache preparation.
    """
    fixture = make_workspace(scratch, complete_marker=True)
    entry = fixture["entry"]
    before = snapshot(entry)

    result = run_cache_get(fixture, certify_exit=1)
    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert "Requests.lean:1008" in output, f"the observed cache failure must be exercised:\n{output}"
    assert snapshot(entry) == before, "a failed cache preparation changed the store entry"

    # The entry is not merely present: it is still what the workspace uses.
    recovered = run_cache_get(fixture, certify_exit=0)
    assert recovered.returncode == 0, recovered.stdout + recovered.stderr
    assert snapshot(entry) == before


def test_failed_cache_preparation_preserves_an_unmarked_entry(scratch):
    """The same contract for an entry that carries no marker at all."""
    fixture = make_workspace(scratch, complete_marker=False)
    entry = fixture["entry"]
    before = snapshot(entry)

    result = run_cache_get(fixture, certify_exit=1)
    assert result.returncode != 0, result.stdout + result.stderr
    assert snapshot(entry) == before, "a failed cache preparation changed the store entry"
