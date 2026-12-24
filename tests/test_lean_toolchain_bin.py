"""`scripts/lean-toolchain-bin.sh` finds the pinned toolchain in the documented order (#263)."""

import os
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PIN = (ROOT / "lean-toolchain").read_text().strip()
NAME = PIN.replace("/", "--").replace(":", "---")
VERSION = PIN.split(":v")[1]
MISSING = "lean-toolchain-bin: the toolchain this repository pins is not installed."


class LookupTest(unittest.TestCase):
    def setUp(self) -> None:
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.base = Path(directory.name).resolve()
        (self.base / "home").mkdir()
        (self.base / "repo" / "scripts").mkdir(parents=True)
        shutil.copy2(ROOT / "lean-toolchain", self.base / "repo" / "lean-toolchain")
        self.script = self.base / "repo" / "scripts" / "lean-toolchain-bin.sh"
        shutil.copy2(ROOT / "scripts" / "lean-toolchain-bin.sh", self.script)
        self.calls = self.base / "calls"

    def programs(self, directory: Path, version: str, names=("lean", "lake"), code: int = 0) -> str:
        """Create programs that record each call, print the version of Lean and exit with `code`."""
        directory.mkdir(parents=True)
        for name in names:
            program = directory / name
            program.write_text(
                "#!/bin/sh\n"
                f'echo "$0" >> "{self.calls}"\n'
                f'echo "Lean (version {version}, x86_64-unknown-linux-gnu, commit 0, Release)"\n'
                f"exit {code}\n"
            )
            program.chmod(0o755)
        return str(directory)

    def toolchain(self, elan_home: str, **options) -> str:
        return self.programs(self.base / elan_home / "toolchains" / NAME / "bin", VERSION, **options)

    def run_script(self, path: str = "", **extra: str) -> subprocess.CompletedProcess[str]:
        env = {
            "HOME": str(self.base / "home"),
            "PATH": f"{path}:/usr/bin:/bin" if path else "/usr/bin:/bin",
            "LEAN_IMAGE_ELAN_HOME": str(self.base / "image"),
            **extra,
        }
        return subprocess.run(["bash", str(self.script)], env=env, capture_output=True, text=True)

    def assert_found(self, expected: str, result: subprocess.CompletedProcess[str]) -> None:
        self.assertEqual((result.returncode, result.stdout, result.stderr), (0, expected + "\n", ""))

    def assert_missing(self, elan_home: Path, result: subprocess.CompletedProcess[str]) -> None:
        self.assertNotEqual(result.returncode, 0)
        self.assertEqual(result.stdout, "")
        self.assertIn(MISSING, result.stderr)
        self.assertIn(f"  expected installation: {elan_home}/toolchains/{NAME}/bin\n", result.stderr)

    def test_elan_home_that_is_set_comes_first(self) -> None:
        expected = self.toolchain("chosen")
        self.toolchain("home/.elan")
        self.toolchain("image")
        launcher = self.programs(self.base / "launcher", VERSION)
        self.assert_found(expected, self.run_script(launcher, ELAN_HOME=str(self.base / "chosen")))

    def test_elan_home_that_is_set_admits_no_other_place(self) -> None:
        self.toolchain("home/.elan")
        self.toolchain("image")
        launcher = self.programs(self.base / "launcher", VERSION)
        chosen = self.base / "chosen"
        self.assert_missing(chosen, self.run_script(launcher, ELAN_HOME=str(chosen)))

    def test_home_comes_before_the_image(self) -> None:
        expected = self.toolchain("home/.elan")
        self.toolchain("image")
        self.assert_found(expected, self.run_script())

    def test_image_when_home_does_not_hold_the_toolchain(self) -> None:
        expected = self.toolchain("image")
        home = self.base / "home" / ".elan"
        self.assert_found(expected, self.run_script())
        self.assert_found(expected, self.run_script(ELAN_HOME=str(home)))
        self.toolchain("home/.elan", names=("lean",))
        self.assert_found(expected, self.run_script())

    def test_image_comes_before_the_launcher(self) -> None:
        expected = self.toolchain("image")
        launcher = self.programs(self.base / "launcher", VERSION)
        self.assert_found(expected, self.run_script(launcher))
        self.assertFalse(self.calls.exists())

    def test_launcher_with_the_pinned_version(self) -> None:
        launcher = self.programs(self.base / "launcher", VERSION)
        self.assert_found(launcher, self.run_script(launcher))
        self.assert_found(launcher, self.run_script(launcher, ELAN_HOME=str(self.base / "home" / ".elan")))

    def test_launcher_that_is_refused(self) -> None:
        home = self.base / "home" / ".elan"
        refused = {
            "another version": self.programs(self.base / "other", "4.33.1"),
            "longer version": self.programs(self.base / "longer", VERSION + "0"),
            "no container": self.programs(self.base / "stopped", VERSION, code=1),
            "no lake": self.programs(self.base / "lean-only", VERSION, names=("lean",)),
        }
        for reason, launcher in refused.items():
            with self.subTest(reason=reason):
                self.assert_missing(home, self.run_script(launcher))

    def test_shims_of_an_elan_home_are_not_called(self) -> None:
        shims = self.programs(self.base / "home" / ".elan" / "bin", VERSION)
        self.assert_missing(self.base / "home" / ".elan", self.run_script(shims))
        self.assertFalse(self.calls.exists())

    def test_every_place_empty(self) -> None:
        self.assert_missing(self.base / "home" / ".elan", self.run_script())


if __name__ == "__main__":
    unittest.main()
