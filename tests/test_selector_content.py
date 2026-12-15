import json
import re
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
HELPER = ROOT / "scripts" / "lean-source-has-content.py"


class SelectorContentTest(unittest.TestCase):
    def check(self, text: str) -> int:
        with tempfile.NamedTemporaryFile("w", suffix=".lean", delete=False) as handle:
            handle.write(text)
            path = Path(handle.name)
        try:
            return subprocess.run([sys.executable, str(HELPER), str(path)]).returncode
        finally:
            path.unlink()

    def test_line_and_plain_block_comments_select_no_case(self) -> None:
        self.assertEqual(self.check("-- only a comment\n"), 1)
        self.assertEqual(self.check("/- only a block comment -/\n"), 1)

    def test_nested_block_comment_selects_no_case(self) -> None:
        self.assertEqual(self.check("/- outer\n/- inner -/\nstill a comment\n-/\n"), 1)

    def test_comment_markers_in_strings_are_content(self) -> None:
        self.assertEqual(self.check('def s : String := "/- not a comment -/"\n'), 0)

    def test_a_real_declaration_selects_a_case(self) -> None:
        self.assertEqual(self.check("theorem t : True := trivial\n"), 0)


class CategoryVersionProjectionTest(unittest.TestCase):
    def run_projection(
        self, root: Path | None = None
    ) -> subprocess.CompletedProcess[str]:
        command = [
            sys.executable,
            str(ROOT / "scripts" / "category_version_projection.py"),
        ]
        if root is not None:
            command.extend(["--root", str(root)])
        return subprocess.run(command, capture_output=True, text=True)

    def test_current_projection_and_mutation_detection(self) -> None:
        result = self.run_projection()
        self.assertEqual(result.returncode, 0, result.stderr)
        data = json.loads(result.stdout)
        self.assertEqual(len(data), 149)
        self.assertEqual(sum(len(item["rows"]) for item in data.values()), 1280)
        with tempfile.TemporaryDirectory() as raw:
            root = Path(raw)
            owner = root / "specs" / "010-public-api-functorial-transport"
            owner.mkdir(parents=True)
            source = ROOT / "specs" / "010-public-api-functorial-transport"
            for name in ("api-obligations.md", "downstream-owners.md"):
                (owner / name).write_text((source / name).read_text())
            api = owner / "api-obligations.md"
            text = api.read_text()
            match = re.search(
                r"### 001-sets-A(\d+)\n\n\*\*Fixed dependent statement \(first required at version 1\)\.",
                text,
            )
            self.assertIsNotNone(match)
            row = "A" + match.group(1)
            updated = text.replace(
                match.group(0),
                match.group(0).replace("version 1", "version 2"),
                1,
            )
            api.write_text(updated)
            changed = self.run_projection(root)
            self.assertEqual(changed.returncode, 0, changed.stderr)
            changed_data = json.loads(changed.stdout)
            self.assertIn(f"001-sets-{row}", data["T007"]["rows"])
            self.assertNotIn(f"001-sets-{row}", changed_data["T007"]["rows"])
            self.assertIn(f"001-sets-{row}", changed_data["T010"]["rows"])
            versions = owner / "downstream-owners.md"
            stale = versions.read_text().replace(
                "| [cat.sets@0](#001-sets-version-0) | T004 |",
                "| [cat.sets@0](#001-sets-version-0) | T999 |",
                1,
            )
            versions.write_text(stale)
            mismatch = self.run_projection(root)
            self.assertNotEqual(mismatch.returncode, 0)
            self.assertIn("does not match consumer", mismatch.stderr)
