"""Focused-build regressions for lean-categories#245.

Two defects were observed while preparing a focused build (feature 005 T001,
`docs/evidence/feature-005-t001/README.md`, environment defects 1 and 3):

1. `$HOME/.elan/bin` does not exist on the provider host, so the `justfile`'s
   `ELAN_HOME/bin` path prepend supplies no `lake` and the recipe silently runs
   the system Lean at `/opt/lean/bin/lake` (4.33.1) instead of the toolchain
   `lean-toolchain` pins (`leanprover/lean4:v4.37.0-rc1`). The focused build then
   fails on the system compiler's own missing Olean, not on the target module.
2. `scripts/cache-get.sh` treated a store entry without a `.complete` marker as
   cold, and its refill path deleted a pre-existing entry (`rm -rf`) before a
   replacement existed. When Mathlib's cache executable does not elaborate at the
   pin (`Cache/Requests.lean:1008`), the run aborted and the entry was gone.

The first repair left two claims untested, and both were false:

3. Adoption wrote `.complete` where no Lake check ran at all, because a package
   whose root module is not named after it (`checkdecls` has `Main.lean`) had no
   "root module" to check and certification returned success for having checked
   nothing. The marker then says "Lake certifies it" about a package Lake never
   saw.
4. `seed` moved a pre-existing entry aside and restored it with an unchecked
   `mv`: a restoration that failed left the old entry only under
   `$e.old.$$`, with nothing at the entry's own path.

The regressions drive the real entry points: the `justfile` recipe for defect 1,
and `scripts/cache-get.sh` for the rest, against a workspace shaped like a
worktree (a package checkout at a revision, a manifest naming it, a store entry,
and a `lake` that answers exactly the calls the script makes). What the fixture
substitutes is the environment: the store, the cache tool's failure, and — only
in the move regressions — a `mv` that fails where the filesystem would have to
fail for the case to arise. The script, its store layout, its lock, its
certification and its eviction are the repository's own.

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
REAL_MV = shutil.which("mv") or "/usr/bin/mv"

TOOL = re.sub(r"[^A-Za-z0-9._-]+", "_", PIN)

STUB_LAKE = """#!/usr/bin/env bash
printf 'stub-lake %s\\n' "$*" >> "${STUB_LAKE_LOG:?}"
count() {
  local file="${STUB_LAKE_LOG}.$1" n
  n=$(( $(cat "$file" 2>/dev/null || echo 0) + 1 ))
  printf '%s' "$n" > "$file"
  printf '%s' "$n"
}
make_olean() {
  local module="${1:-Mathlib}"
  mkdir -p "${STUB_TREE:?}"
  printf 'olean built by the fixture\\n' > "${STUB_TREE}/${module//./\\/}.olean"
}
case "${1:-}" in
  build)
    if [ "${2:-}" = "--no-build" ]; then
      call="$(count certify)"
      read -r -a sequence <<< "${STUB_CERTIFY_SEQ:-1}"
      index=$(( call - 1 ))
      [ "$index" -ge "${#sequence[@]}" ] && index=$(( ${#sequence[@]} - 1 ))
      code="${sequence[$index]}"
      if [ "$code" != 0 ]; then
        echo "stub-lake: the workspace does not certify against the store" >&2
        exit "$code"
      fi
      exit 0
    fi
    make_olean "${2#+}"
    exit "${STUB_BUILD_EXIT:-0}" ;;
  exe)
    if [ "${STUB_CACHE_EXIT:-1}" != 0 ]; then
      echo "stub-lake: error: Mathlib/Cache/Requests.lean:1008:8: expected term" >&2
      exit "${STUB_CACHE_EXIT:-1}"
    fi
    make_olean "${4:-Mathlib}"
    exit 0 ;;
  *)
    echo "stub-lake: unsupported call: $*" >&2
    exit 1 ;;
esac
"""

STUB_MV = """#!/usr/bin/env bash
target="${*: -1}"
if [ -n "${STUB_MV_FAIL_PATTERN:-}" ] && [[ "$target" == $STUB_MV_FAIL_PATTERN ]]; then
  file="${STUB_MV_LOG:?}.count"
  n=$(( $(cat "$file" 2>/dev/null || echo 0) + 1 ))
  printf '%s' "$n" > "$file"
  for occurrence in ${STUB_MV_FAIL_OCCURRENCES:-1}; do
    if [ "$n" -eq "$occurrence" ]; then
      echo "stub-mv: cannot move onto $target" >&2
      exit 1
    fi
  done
fi
exec REAL_MV "$@"
""".replace("REAL_MV", REAL_MV)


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


OUTER_PREFIXES = ("LEAN_ADMISSION_", "AI_REVIEW_CI_", "BUILD_TIMING_", "BUILD_RUN_")


def outer_environment() -> dict:
    """The environment without the deadline, lock and refs of a check that runs these tests."""
    return {key: value for key, value in os.environ.items() if not key.startswith(OUTER_PREFIXES)}


def make_workspace(
    base: Path, *, complete_marker: bool, root_name="Mathlib", with_entry: bool = True
) -> dict:
    """A worktree-shaped workspace, its store entry, and the pinned toolchain.

    The workspace is a git repository with one package checkout at a revision,
    which is what `named_revs`, `pkg_rev` and `git worktree list` read. The
    store entry is hardlinked into the workspace, which is what a worktree
    linked into the shared store looks like.

    `root_name` is the package's root module. Its default matches the package
    name (`mathlib` -> `Mathlib.lean`); `"Main"` is the case a real package
    (`checkdecls`) has and the one the first repair certified without asking
    Lake. `None` is a package with *no* resolvable root at all: no namesake
    source, no `Main.lean` and no lakefile declaring one, so there is nothing
    for Lake to certify.

    `with_entry` is whether the store already holds this package's tree.
    """
    workspace = base / "workspace"
    (workspace / "scripts").mkdir(parents=True)
    shutil.copy2(CACHE_GET, workspace / "scripts" / "cache-get.sh")
    for helper in ("lean-admission.sh", "duration-ms.py"):
        shutil.copy2(ROOT / "scripts" / helper, workspace / "scripts" / helper)
    if TOOLCHAIN_SCRIPT.exists():
        shutil.copy2(TOOLCHAIN_SCRIPT, workspace / "scripts" / "lean-toolchain-bin.sh")
    (workspace / "lean-toolchain").write_text(PIN + "\n")
    (workspace / ".gitignore").write_text(".lake/\n")

    package = workspace / ".lake" / "packages" / "mathlib"
    package.mkdir(parents=True)
    source = root_name if root_name is not None else "Other"
    (package / f"{source}.lean").write_text("-- fixture: the package's source\n")
    (package / "README.md").write_text("fixture package for lean-categories#245\n")
    if root_name not in (None, "Mathlib"):
        (package / "lakefile.toml").write_text(
            'name = "mathlib"\n\n[[lean_exe]]\nname = "fixture"\nroot = "%s"\n' % root_name
        )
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
    tree = package / ".lake" / "build" / "lib" / "lean"
    tree.mkdir(parents=True)
    if with_entry:
        (entry / "lib" / "lean").mkdir(parents=True)
        (entry / "lib" / "lean" / f"{source}.olean").write_bytes(b"pre-existing olean bytes\n")
        (entry / "lib" / "lean" / "Mathlib.ilean").write_text("pre-existing ilean bytes\n")
        if complete_marker:
            (entry / ".complete").write_text("")
        os.link(entry / "lib" / "lean" / f"{source}.olean", tree / f"{source}.olean")

    stub_dir = base / "bin"
    stub_dir.mkdir()
    (stub_dir / "mv").write_text(STUB_MV)
    (stub_dir / "mv").chmod(0o755)

    return {
        "workspace": workspace,
        "package": package,
        "tree": tree,
        "store": store,
        "entry": entry,
        "elan_home": elan_home,
        "bin_dir": bin_dir,
        "stub_dir": stub_dir,
        "root_name": root_name or "Other",
        "lake-log": base / "lake-log",
        "mv-log": base / "mv-log",
    }


def run_cache_get(
    fixture: dict,
    *,
    certify=(1,),
    cache_exit: int = 1,
    build_exit: int = 0,
    mv_fail=None,
) -> subprocess.CompletedProcess:
    env = outer_environment()
    env.update(
        {
            "LEAN_ADMISSION_LOCK_FILE": str(fixture["workspace"].parent / "admission.lock"),
            "ELAN_HOME": str(fixture["elan_home"]),
            "MATHLIB_BUILD_STORE": str(fixture["store"]),
            "STUB_LAKE_LOG": str(fixture["lake-log"]),
            "STUB_TREE": str(fixture["tree"]),
            "STUB_CERTIFY_SEQ": " ".join(str(code) for code in certify),
            "STUB_CACHE_EXIT": str(cache_exit),
            "STUB_BUILD_EXIT": str(build_exit),
            "STUB_MV_LOG": str(fixture["mv-log"]),
            "PATH": ":".join(
                [str(fixture["bin_dir"]), str(fixture["stub_dir"]), "/usr/local/bin", "/usr/bin", "/bin"]
            ),
            "TMPDIR": str(fixture["workspace"] / ".tmp"),
        }
    )
    if mv_fail:
        pattern, occurrences = mv_fail
        env["STUB_MV_FAIL_PATTERN"] = pattern
        env["STUB_MV_FAIL_OCCURRENCES"] = " ".join(str(n) for n in occurrences)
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


def entry_files(fixture: dict) -> dict:
    return snapshot(fixture["entry"])


def leftovers(fixture: dict) -> list:
    """Seeding temporaries left beside the entry: `$e.tmp.$$` and `$e.old.$$`."""
    return sorted(
        path.name
        for path in fixture["entry"].parent.iterdir()
        if ".tmp." in path.name or ".old." in path.name
    )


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
    # The host of the test can have the pinned toolchain in the research image or behind launchers.
    env["LEAN_IMAGE_ELAN_HOME"] = str(scratch / "image")
    launchers = scratch / "launchers"
    launchers.mkdir()
    for name in ("lean", "lake"):
        (launchers / name).write_text("#!/bin/sh\necho 'no research container is running' >&2\nexit 1\n")
        (launchers / name).chmod(0o755)
    env["PATH"] = f"{launchers}:{Path(just).parent}:{os.environ['PATH']}"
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
    before = entry_files(fixture)

    result = run_cache_get(fixture, certify=(0,))

    output = result.stdout + result.stderr
    assert result.returncode == 0, output
    assert f"build --no-build +{fixture['root_name']}" in calls(fixture), (
        "adoption must run Lake's own check:\n" + calls(fixture)
    )
    assert (entry / ".complete").is_file(), output
    after = entry_files(fixture)
    kept = {path: value for path, value in after.items() if path in before}
    assert kept == before, "adopting the entry must not rewrite what it holds"
    assert "exe cache get" not in calls(fixture), (
        "a certified entry needs no cache preparation:\n" + calls(fixture)
    )
    assert fixture["tree"].joinpath(f"{fixture['root_name']}.olean").stat().st_ino == after[
        f"lib/lean/{fixture['root_name']}.olean"
    ][0], "the workspace must link the adopted entry"


def test_adoption_of_a_package_whose_root_is_not_its_name(scratch):
    """`checkdecls` is `Main.lean`: it still has a root module to certify.

    Red before the repair: no namesake `.lean` meant `pkg_root_module` failed,
    certification returned success for having checked nothing, and `.complete`
    was written with no Lake call in the log.
    """
    fixture = make_workspace(scratch, complete_marker=False, root_name="Main")
    entry = fixture["entry"]

    result = run_cache_get(fixture, certify=(0,))

    output = result.stdout + result.stderr
    assert result.returncode == 0, output
    assert "build --no-build +Main" in calls(fixture), (
        "a package whose root is not its name must still be checked by Lake:\n" + calls(fixture)
    )
    assert (entry / ".complete").is_file(), output


def test_adoption_refuses_an_uncertified_entry_without_a_namesake_root(scratch):
    """Lake saying "not up to date" must stop the marker, whatever the root.

    Red before the repair: this entry was adopted and marked even though the one
    real Lake check asked about it answered failure.
    """
    fixture = make_workspace(scratch, complete_marker=False, root_name="Main")
    entry = fixture["entry"]
    before = entry_files(fixture)

    result = run_cache_get(fixture, certify=(1,))

    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert not (entry / ".complete").exists(), f"a refused entry must not be marked:\n{output}"
    assert entry_files(fixture) == before, "a refused entry must be left as it was"
    assert "build --no-build +Main" in calls(fixture), calls(fixture)


def test_failed_cache_preparation_preserves_a_marked_entry(scratch):
    """A cache failure leaves every pre-existing entry intact and usable.

    Red before the repair: the refill path deleted the entry (`rm -rf`) before
    the replacement existed, and the run then aborted in cache preparation.
    """
    fixture = make_workspace(scratch, complete_marker=True)
    entry = fixture["entry"]
    before = entry_files(fixture)

    result = run_cache_get(fixture, certify=(1,))
    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert "Requests.lean:1008" in output, f"the observed cache failure must be exercised:\n{output}"
    assert entry_files(fixture) == before, "a failed cache preparation changed the store entry"

    recovered = run_cache_get(fixture, certify=(0,))
    assert recovered.returncode == 0, recovered.stdout + recovered.stderr
    assert entry_files(fixture) == before


def test_failed_cache_preparation_preserves_an_unmarked_entry(scratch):
    """The same contract for an entry that carries no marker at all."""
    fixture = make_workspace(scratch, complete_marker=False)
    entry = fixture["entry"]
    before = entry_files(fixture)

    result = run_cache_get(fixture, certify=(1,))
    assert result.returncode != 0, result.stdout + result.stderr
    assert entry_files(fixture) == before, "a failed cache preparation changed the store entry"


def seed_run(scratch, *, mv_fail=None):
    """A run that reaches `seed` over an existing, certified-again entry.

    The entry is marked, the first workspace-wide certification fails (a stale
    workspace), the refill succeeds, the second certification passes, and the
    replacement is then installed over the entry -- the only path that reaches
    `seed` with an entry to preserve.
    """
    fixture = make_workspace(scratch, complete_marker=True)
    result = run_cache_get(fixture, certify=(1, 0, 0, 0), cache_exit=0, mv_fail=mv_fail)
    return fixture, result


def test_seed_installs_a_verified_replacement(scratch):
    """The replacing path itself works, so the failure regressions mean something."""
    fixture, result = seed_run(scratch)
    output = result.stdout + result.stderr
    assert result.returncode == 0, output
    assert "seeded" in output, output
    assert (fixture["entry"] / ".complete").is_file()
    assert leftovers(fixture) == [], f"temporary names left beside the entry: {leftovers(fixture)}"


def test_a_worktree_that_links_its_packages_keeps_no_entry(scratch):
    """Its manifest names nothing, because it builds with the packages of another one.

    Red before the repair: an idle worktree at an older head kept that head's
    Mathlib, and the new one found no place on the disk.
    """
    fixture = make_workspace(scratch, complete_marker=True)
    old = "0" * 40
    entry = fixture["store"] / "mathlib" / f"{old}-{TOOL}"
    (entry / "lib" / "lean").mkdir(parents=True)
    idle = scratch / "idle"
    git(fixture["workspace"], "worktree", "add", "-q", "--detach", str(idle))
    manifest = {"packages": [{"name": "mathlib", "rev": old}]}
    (idle / "lake-manifest.json").write_text(json.dumps(manifest) + "\n")
    (idle / ".lake" / "packages").mkdir(parents=True)

    result = run_cache_get(fixture, certify=(0,))
    assert result.returncode == 0, result.stdout + result.stderr
    assert entry.is_dir(), "a worktree with its own packages keeps the entry that it names"

    (idle / ".lake" / "packages").rmdir()
    (idle / ".lake" / "packages").symlink_to(fixture["workspace"] / ".lake" / "packages")
    result = run_cache_get(fixture, certify=(0,))
    assert result.returncode == 0, result.stdout + result.stderr
    assert not entry.exists(), result.stdout + result.stderr
    assert fixture["entry"].is_dir(), "the entry of the packages in use stays"


def test_seed_first_move_failure_keeps_the_entry_at_its_path(scratch):
    """If the old entry cannot be moved aside, nothing else may happen to it."""
    fixture = make_workspace(scratch, complete_marker=True)
    before = entry_files(fixture)

    result = run_cache_get(fixture, certify=(1, 0, 0, 0), cache_exit=0, mv_fail=("*.old.*", (1,)))

    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert entry_files(fixture) == before, "the entry must be untouched at its own path"
    assert leftovers(fixture) == [], f"temporary names left beside the entry: {leftovers(fixture)}"


def test_seed_install_failure_restores_the_entry_at_its_path(scratch):
    """A failed install puts the previous entry back where worktrees read it."""
    fixture = make_workspace(scratch, complete_marker=True)
    before = entry_files(fixture)

    result = run_cache_get(
        fixture,
        certify=(1, 0, 0, 0),
        cache_exit=0,
        mv_fail=(str(fixture["entry"]), (1,)),
    )

    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert entry_files(fixture) == before, "the previous entry must be back at its own path"
    assert leftovers(fixture) == [], f"temporary names left beside the entry: {leftovers(fixture)}"


def test_seed_restore_failure_keeps_the_entry_at_its_path(scratch):
    """A restoration that itself fails must still leave the entry at its path.

    Red before the repair: the restore was an unchecked rename, so a failing one
    left the old entry only under `$e.old.$$` and nothing at `$e`.
    """
    fixture = make_workspace(scratch, complete_marker=True)
    before = entry_files(fixture)
    entry = fixture["entry"]

    result = run_cache_get(
        fixture,
        certify=(1, 0, 0, 0),
        cache_exit=0,
        mv_fail=(str(entry), (1, 2)),
    )

    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert entry.is_dir(), f"the entry must exist at its own path:\n{output}\nleftovers: {leftovers(fixture)}"
    assert entry_files(fixture) == before, "the previous entry must be readable at its own path"
    assert leftovers(fixture) == [], f"temporary names left beside the entry: {leftovers(fixture)}"


def test_cold_preparation_fails_without_a_resolvable_root(scratch):
    """Nothing to certify is a failure of cache preparation, not a success.

    Red before the repair: `fill` returned success with an empty tree, `seed`
    returned success with no oleans, and `certify_all` skipped the package, so
    the script exited 0 having certified nothing at all.
    """
    fixture = make_workspace(scratch, complete_marker=False, root_name=None, with_entry=False)

    result = run_cache_get(fixture, certify=(0,))

    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert not fixture["entry"].exists(), "a package that cannot be checked must not be seeded"
    assert "no root module" in output, output


def test_unresolvable_root_never_adopts_or_marks(scratch):
    """An entry beside an unresolvable package is left alone, and the run fails.

    Red before the repair: adoption was refused (correctly), but the run then
    reported success without certifying or replacing anything.
    """
    fixture = make_workspace(scratch, complete_marker=False, root_name=None)
    entry = fixture["entry"]
    before = entry_files(fixture)

    result = run_cache_get(fixture, certify=(0,))

    output = result.stdout + result.stderr
    assert result.returncode != 0, output
    assert not (entry / ".complete").exists(), f"nothing certified, so no marker:\n{output}"
    assert entry_files(fixture) == before, "the entry must be left as it was"


def recipe_workspace(base: Path) -> tuple[Path, dict]:
    workspace = base / "workspace"
    owner = Path("specs") / "010-public-api-functorial-transport"
    for relative in (
        Path("justfile"),
        Path("lean-toolchain"),
        Path("scripts") / "beam-env.sh",
        Path("scripts") / "lean-toolchain-bin.sh",
        Path("scripts") / "lean-source-has-content.py",
        Path("scripts") / "category_version_projection.py",
        Path("tests") / "test_selector_content.py",
        owner / "api-obligations.md",
        owner / "downstream-owners.md",
    ):
        (workspace / relative).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(ROOT / relative, workspace / relative)
    (workspace / ".gitignore").write_text(".tmp/\n")
    git(workspace, "init", "-q", "-b", "main")
    git(workspace, "add", "-A")
    git(workspace, "commit", "--no-verify", "-qm", "fixture workspace")
    (base / "elan").mkdir()
    (base / "tmp").mkdir()
    env = dict(outer_environment(), ELAN_HOME=str(base / "elan"), TMPDIR=str(base / "tmp"))
    return workspace, env


def run_gate(workspace: Path, env: dict, recipe: str, stdin: str = "") -> tuple[int, str]:
    result = subprocess.run(
        ["just", recipe], cwd=workspace, env=env, input=stdin, capture_output=True, text=True, timeout=60
    )
    return result.returncode, result.stdout + result.stderr


def head(workspace: Path) -> str:
    return subprocess.run(
        ["git", "-C", str(workspace), "rev-parse", "HEAD"], check=True, capture_output=True, text=True
    ).stdout.strip()


def test_commit_gate_without_lean_needs_no_toolchain(scratch):
    workspace, env = recipe_workspace(scratch)
    (workspace / "notes.md").write_text("# Notes\n")
    git(workspace, "add", "notes.md")

    code, output = run_gate(workspace, env, "test-commit")

    assert code == 0, output
    assert "test-commit: no staged/selected Lean files; shared non-Lean check already ran" in output, output


def test_push_gate_without_lean_needs_no_toolchain(scratch):
    workspace, env = recipe_workspace(scratch)
    base = head(workspace)
    (workspace / "notes.md").write_text("# Notes\n")
    git(workspace, "add", "notes.md")
    git(workspace, "commit", "--no-verify", "-qm", "notes")
    outgoing = head(workspace)

    env = dict(env, AI_REVIEW_CI_PRE_PUSH_REMOTE="origin")
    code, output = run_gate(workspace, env, "test-push", f"refs/heads/main {outgoing} refs/heads/main {base}\n")

    assert code == 0, output
    assert "Push feedback: 0 defect(s)" in output, output


def test_commit_gate_with_lean_requires_the_pinned_toolchain(scratch):
    workspace, env = recipe_workspace(scratch)
    (workspace / "LeanCategories").mkdir()
    (workspace / "LeanCategories" / "Fixture.lean").write_text("theorem fixture : True := trivial\n")
    git(workspace, "add", "LeanCategories/Fixture.lean")

    code, output = run_gate(workspace, env, "test-commit")

    assert code != 0, output
    assert "lean-toolchain-bin: the toolchain this repository pins is not installed." in output, output


def test_focused_recipe_runs_a_python_test_file(tmp_path: Path) -> None:
    workspace, env = recipe_workspace(tmp_path)
    result = subprocess.run(
        ["just", "test-file", "tests/test_selector_content.py"],
        cwd=workspace,
        env=env,
        capture_output=True,
        text=True,
        timeout=120,
    )
    output = result.stdout + result.stderr
    assert result.returncode == 0, output
    assert "5 passed" in output
