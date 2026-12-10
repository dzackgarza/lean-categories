import json
from pathlib import Path
import sys
import unittest


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))

import foundational_literature as literature


class SourceEndpointsTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        corpus = ROOT / "corpus"
        cls.editions = json.loads((corpus / "foundational-source-editions.json").read_text())
        cls.manifest = dict(literature.manifest(corpus))
        cls.units = {
            u.unit_id: u
            for book in cls.manifest
            for u in literature.canonical_units(literature.source_file(corpus, "foundational-corpus-units", book))
        }

    def subject(self, name):
        book = name[:4]
        return literature.textbook_subject(self.units[name], self.manifest[book], self.editions[book])

    def test_original_positions_and_printed_references(self):
        record, = self.subject("FC06-C02-U109")
        self.assertEqual(record["citation"]["author"][0]["family"], "Hartshorne")
        self.assertEqual(record["location"]["reference"], "II.5.1")
        self.assertEqual(record["location"]["lines"], [2706, 2712])
        self.assertEqual(record["location"]["printedPages"], [108, 128])
        self.assertEqual(record["type"], "generic")

    def test_distinguishes_explicit_physical_pages_from_book_foliation(self):
        front, = self.subject("FC13-C00-U001")
        main, = self.subject("FC13-C01-U001")
        self.assertEqual(front["location"], {"page": 9})
        self.assertEqual(main["location"], {"page": 10})
        self.assertEqual(front["sha256"], main["sha256"])

    def test_canonical_order_includes_kerodon_and_all_munkres_chapters(self):
        self.assertEqual(len(self.units), 19318)
        self.assertEqual(len([name for name in self.units if name.startswith("FC17-")]), 7673)
        self.assertEqual(len([name for name in self.units if name.startswith("FC02-")]), 844)
        self.assertLess(list(self.manifest).index("FC13"), list(self.manifest).index("FC06"))


if __name__ == "__main__":
    unittest.main()
