import os
from pathlib import Path
import subprocess


def test_vacuity_audit_elaborates():
    root = Path(__file__).resolve().parents[1]
    environment = os.environ.copy()
    environment["LEAN_NUM_THREADS"] = "1"
    environment["LEAN_PATH"] = subprocess.run(
        ["lake", "env", "printenv", "LEAN_PATH"],
        cwd=root,
        check=True,
        stdout=subprocess.PIPE,
        text=True,
    ).stdout.strip()
    result = subprocess.run(
        [
            "flock",
            str(root / ".tmp/lean.lock"),
            "/opt/elan/toolchains/leanprover--lean4---v4.37.0-rc1/bin/lean",
            "LeanCategories/Tools/VacuityAudit.lean",
        ],
        cwd=root,
        env=environment,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    print(result.stdout)
    assert result.returncode == 0, result.stdout
