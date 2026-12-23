import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class LeanAdmissionTest(unittest.TestCase):
    def test_full_gate_hour_budget(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            env = dict(os.environ, LEAN_ADMISSION_BUDGET="1h", LEAN_ADMISSION_BOUNDARY="delivery",
                       LEAN_ADMISSION_LOCK_FILE=f"{directory}/slot.lock", LEAN_ADMISSION_RECORD=f"{directory}/admission.log")
            result = subprocess.run(
                [str(ROOT / "scripts/lean-admission.sh"), "printenv", "LEAN_ADMISSION_BUDGET_MS"],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(result.stdout.strip(), "3600000")

    def test_ordinary_budget_cap(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            produced = Path(directory) / "produced"
            env = dict(os.environ, LEAN_ADMISSION_BUDGET="1h",
                       LEAN_ADMISSION_LOCK_FILE=f"{directory}/slot.lock", LEAN_ADMISSION_RECORD=f"{directory}/admission.log")
            env.pop("LEAN_ADMISSION_BOUNDARY", None)
            result = subprocess.run(
                [str(ROOT / "scripts/lean-admission.sh"), "touch", str(produced)],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
            )
            # 3 is the policy-refusal status; the producer must not run.
            self.assertEqual(result.returncode, 3, result.stderr)
            self.assertFalse(produced.exists())

    def test_nested_timing_retains_actual_test_output(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            env = dict(os.environ, BUILD_TIMING_DIR=directory,
                       BUILD_LOG_DIR=directory + "/whole",
                       LEAN_ADMISSION_LOCK_FILE=directory + "/slot.lock",
                       LEAN_ADMISSION_RECORD=directory + "/admission.log",
                       LEAN_ADMISSION_BUDGET="60s")
            env.pop("BUILD_RUN_LOG", None)
            env.pop("BUILD_TIMING_INPUT", None)
            env.pop("LEAN_ADMISSION_ACTIVE", None)
            writer = str(ROOT / "scripts/build-timing.sh")
            result = subprocess.run(
                [writer, "--log", writer, "--log", "python3", "-m", "unittest",
                 "discover", "-s", "tests", "-p", "test_lean_admission.py",
                 "-k", "test_full_gate_hour_budget"],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=20,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            records = [path.read_text() for path in Path(directory).glob("*.log")]
            child = next(record for record in records if
                         "\ninput: python3 -m unittest discover " in record)
            self.assertIn("Ran 1 test", child)
            self.assertRegex(child, r"elapsed_seconds: [0-9]+\.[0-9]+")
            self.assertIn("exit status 0", child)


class AdmissionOwnershipTest(unittest.TestCase):
    """Stale or foreign owner records must not be accepted as group ownership."""

    def test_stale_token_with_free_lock_is_refused(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            lock = Path(directory) / "slot.lock"
            owner = Path(directory) / "slot.lock.owner"
            owner.write_text("999999 stale-token\n")
            produced = Path(directory) / "produced"
            env = dict(os.environ, LEAN_ADMISSION_LOCK_FILE=str(lock),
                       LEAN_ADMISSION_RECORD=str(Path(directory) / "admission.log"),
                       LEAN_ADMISSION_ACTIVE=str(lock), LEAN_ADMISSION_TOKEN="stale-token")
            result = subprocess.run(
                [str(ROOT / "scripts/lean-admission.sh"), "touch", str(produced)],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 2, result.stderr)
            self.assertFalse(produced.exists())

    def test_stale_token_with_unrelated_holder_is_refused(self) -> None:
        import fcntl
        with tempfile.TemporaryDirectory() as directory:
            lock = Path(directory) / "slot.lock"
            owner = Path(directory) / "slot.lock.owner"
            owner.write_text("999999 stale-token\n")
            produced = Path(directory) / "produced"
            with lock.open("w") as handle:
                fcntl.flock(handle.fileno(), fcntl.LOCK_EX)
                env = dict(os.environ, LEAN_ADMISSION_LOCK_FILE=str(lock),
                           LEAN_ADMISSION_RECORD=str(Path(directory) / "admission.log"),
                           LEAN_ADMISSION_ACTIVE=str(lock), LEAN_ADMISSION_TOKEN="stale-token")
                result = subprocess.run(
                    [str(ROOT / "scripts/lean-admission.sh"), "touch", str(produced)],
                    cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
                )
            self.assertEqual(result.returncode, 2, result.stderr)
            self.assertFalse(produced.exists())

    def test_verify_group_rejects_free_heavy_slot(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            lock = Path(directory) / "slot-1.lock"
            lock.write_text("pid 999999 since now\n")
            env = dict(os.environ, LEAN_ADMISSION_LOCK_FILE=str(lock),
                       AI_REVIEW_CI_HEAVY_GATE_LOCK_DIR=directory,
                       AI_REVIEW_CI_HEAVY_GATE_HELD="999999")
            result = subprocess.run(
                [str(ROOT / "scripts/lean-admission.sh"), "--verify-group"],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 1, result.stderr)

    def test_verify_group_accepts_an_admitted_group(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            lock = Path(directory) / "slot.lock"
            env = dict(os.environ, LEAN_ADMISSION_LOCK_FILE=str(lock),
                       LEAN_ADMISSION_RECORD=str(Path(directory) / "admission.log"),
                       LEAN_ADMISSION_BUDGET="10s")
            result = subprocess.run(
                [str(ROOT / "scripts/lean-admission.sh"), "bash", "-c",
                 f'"{ROOT}/scripts/lean-admission.sh" --verify-group'],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 0, result.stderr)

    def test_producer_failure_is_recorded(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            record = Path(directory) / "admission.log"
            env = dict(os.environ, LEAN_ADMISSION_BUDGET="10s",
                       LEAN_ADMISSION_LOCK_FILE=f"{directory}/slot.lock",
                       LEAN_ADMISSION_RECORD=str(record))
            result = subprocess.run(
                [str(ROOT / "scripts/lean-admission.sh"), "bash", "-c", "exit 7"],
                cwd=ROOT, env=env, capture_output=True, text=True, timeout=10,
            )
            self.assertEqual(result.returncode, 7, result.stderr)
            self.assertIn("status=7", record.read_text())
