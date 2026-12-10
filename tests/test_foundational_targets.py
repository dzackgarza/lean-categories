import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))

import foundational_frontier as frontier
from foundational_targets import TargetResolver


class HartshorneTargets(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        corpus = ROOT / "corpus"
        cls.resolver = TargetResolver(ROOT, corpus)
        cls.units = {u.unit_id: u for u in frontier.parse_catalogue(
            corpus / "foundational-corpus-units-fc06-hartshorne.md")}
        cls.mappings = frontier.parse_mappings(corpus)

    def record(self, suffix):
        uid = "FC06-" + suffix
        record, = self.resolver.annotations(self.units[uid], self.mappings[uid])
        return record

    def test_recorded_scopes(self):
        for suffix, relation, declaration in (
            ("C01-U004", "exactMatch", "MvPolynomial.pointToPoint"),
            ("C01-U006", "hasPart", "CofiniteTopology.isClosed_iff"),
            ("C01-U007", "exactMatch", "IsIrreducible"),
            ("C01-U083", "hasPart", "LeanCategories.Topology.PointBlowupData.projection"),
            ("C01-U117", "narrowMatch", "IsIntegralClosure.isDedekindDomain"),
        ):
            with self.subTest(unit=suffix):
                record = self.record(suffix)
                self.assertEqual(record["relation"], relation)
                self.assertIn(declaration, [e["location"].get("declaration") for e in record["object"]])

    def test_affine_stalk_and_basic_open_clauses(self):
        record = self.record("C02-U109")
        self.assertEqual(record["relation"], "exactMatch")
        locations = [end["location"] for end in record["object"]]
        self.assertIn("AlgebraicGeometry.tilde.isoTop", [loc.get("declaration") for loc in locations])
        self.assertEqual([loc["lines"] for loc in locations if "declaration" not in loc],
                         [[179, 182], [196, 198]])
        self.assertEqual({end["version"] for end in record["object"]},
                         {"db584cd6d46c92f209a44c0f1c829460d327499d"})

    def test_unmapped_unit(self):
        record, = self.resolver.annotations(self.units["FC06-C01-U007"], None)
        self.assertEqual(record["object"], [])
        self.assertNotIn("relation", record)
