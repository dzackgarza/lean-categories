import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class LeanAdmissionTest(unittest.TestCase):
    def test_full_gate_hour_budget(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            env = dict(os.environ, LEAN_ADMISSION_BUDGET="1h", LEAN_ADMISSION_LOCK_FILE=f"{directory}/slot.lock", LEAN_ADMISSION_RECORD=f"{directory}/admission.log")
            result = subprocess.run(
                [str(ROOT / "scripts/lean-admission.sh"), "printenv", "LEAN_ADMISSION_BUDGET_MS"],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(result.stdout.strip(), "3600000")
