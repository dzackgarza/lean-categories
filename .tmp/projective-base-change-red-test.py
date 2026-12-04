import os
from pathlib import Path
import subprocess


def test_projective_base_change_elaborates():
    root = Path.cwd()
    prepared = Path("/home/dzack/gitclones/lean-categories/.scratch/wt244-red/.lake")
    if not (root / ".lake").exists():
        (root / ".lake").symlink_to(prepared, target_is_directory=True)
    environment = os.environ.copy()
    environment["LEAN_NUM_THREADS"] = "1"
    environment["LEAN_PATH"] = subprocess.run(
        ["lake", "env", "printenv", "LEAN_PATH"],
        cwd=prepared.parent,
        check=True,
        stdout=subprocess.PIPE,
        text=True,
    ).stdout.strip()
    result = subprocess.run(
        [
            "flock",
            str(prepared.parent / ".tmp/lean.lock"),
            "/opt/elan/toolchains/leanprover--lean4---v4.37.0-rc1/bin/lean",
            "LeanCategories/AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean",
        ],
        cwd=root,
        env=environment,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    print(result.stdout)
    assert result.returncode == 0, result.stdout
