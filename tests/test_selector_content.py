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
