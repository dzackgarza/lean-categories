"""Catalogue-interface work and consumer intake are not judged as corpus unit selection."""

import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))

from output_check import Commit, is_interface, report

ALGEBRA = "LeanCategories/Catalogue/Semantics/Algebra/"
MODULES = "LeanCategories/Catalogue/Semantics/Modules/"
VALUED = MODULES + "Bilinear/Valued/"

# The 20 commits that end at e1d422eb: commit, number of parents, subject, changed files.
POPULATION = [
    ("e1d422eb", 1, "Port SpherePacking E8 integration to Lean 4.33",
     ["Integration/SpherePacking/lake-manifest.json", "Integration/SpherePacking/lakefile.toml",
      "Integration/SpherePacking/lean-toolchain",
      "Integration/SpherePacking/port-lean-4.33.patch"]),
    ("7f232311", 1, "Use the shared Lean 4.33 dependency directory",
     ["justfile", "lake-manifest.json", "lakefile.toml"]),
    ("1a538db0", 2, "merge: reconcile formalization main across hosts",
     ["AGENTS.md", "COMPLAINTS.md", "CONTRIBUTING.md", "FOUNDATIONS.md", "LeanCategories/All.lean",
      "LeanCategories/Lattices/Valued.lean", "LeanCategories/Modules/Bilinear/Valued.lean",
      "LeanCategories/Modules/Quadratic/Valued.lean", "README.md", "TODO.md", "justfile"]),
    ("49953d78", 2, "Merge remote-tracking branch 'origin/main'", ["COMPLAINTS.md", "TODO.md"]),
    ("06b08a45", 1, "checkpoint: preserve Eichler theorem source correction", ["COMPLAINTS.md"]),
    ("a25e308b", 1, "catalogue: eliminate redundant module carrier structural edge",
     [ALGEBRA + "LinearAlgebra.lean", MODULES + "CatalogueRegistration.lean", "TODO.md"]),
    ("8341eb15", 2, "Integrate b0/construction into main", []),
    ("76ca85d7", 1, "catalogue: name A-root discriminant cokernel and projection",
     ["LeanCategories/Catalogue/Semantics/Limits/Registration.lean", VALUED + "Lattices.lean"]),
    ("29ff4ade", 1,
     "Request only: state the wanted mathematics, leave its reading to the formalizer",
     ["COMPLAINTS.md", "TODO.md"]),
    ("0e3c561d", 1, "Cite the located sources for the orthogonal-group direct-sum request",
     ["COMPLAINTS.md", "TODO.md"]),
    ("0f8e6826", 1, "Record orthogonal-group direct-sum structure theorem request",
     ["COMPLAINTS.md", "TODO.md"]),
    ("aca89bef", 1, "Refine Hodge formalization domains and generic filtration owner",
     ["COMPLAINTS.md"]),
    ("f4531503", 1, "Record Hodge formalization dependency request", ["COMPLAINTS.md"]),
    ("8a4eb6af", 1, "Expose own-ring and selected-map polynomial evaluation",
     [ALGEBRA + "Polynomials.lean", "TODO.md"]),
    ("6e8a67ec", 1,
     "State matrix rank domain and preserve chosen kernel quotient invariants",
     ["COMPLAINTS.md", ALGEBRA + "LinearAlgebra.lean", MODULES + "Operations.lean",
      "LeanCategories/Modules/RankFunctor.lean", "TODO.md"]),
    ("01b44cd3", 1, "Publish selected lift computations separately from formal laws",
     ["LeanCategories/Catalogue/Lift.lean", "LeanCategories/Catalogue/Registry/Entry.lean",
      "LeanCategories/Catalogue/Registry/Semantic.lean", VALUED + "Kernels.lean", "TODO.md"]),
    ("fa316209", 1, "Complete reusable polynomial and structured linear workflows",
     [ALGEBRA + "Calculus.lean", ALGEBRA + "FiniteGroups.lean", ALGEBRA + "LinearAlgebra.lean",
      ALGEBRA + "Polynomials.lean", ALGEBRA + "Subgroups.lean", VALUED + "Kernels.lean",
      MODULES + "Operations.lean", "LeanCategories/CategoryTheory/OneCat/KernelFunctor.lean",
      "TODO.md"]),
    ("243f3e69", 1, "Preserve reality checks and recurring judgment failures", ["AGENTS.md"]),
    ("3d4634c6", 1, "Expose the supplied additive group of the module fibration",
     ["COMPLAINTS.md", MODULES + "Catalogue.lean", MODULES + "CatalogueRegistration.lean",
      MODULES + "Expressions.lean", "LeanCategories/Modules/Total.lean", "TODO.md"]),
    ("63e9f620", 1, "Define ownership of abstract computational obligations",
     ["AGENTS.md", "CONTRIBUTING.md", "INTENT.md"]),
]
INTERFACE = {
    "a25e308b", "76ca85d7", "8a4eb6af", "6e8a67ec", "01b44cd3", "fa316209", "3d4634c6",
}


def commit(name="0000000", parents=1, subject="subject", paths=(), new=(), rewritten=()):
    return Commit(name, parents, subject, tuple(paths), frozenset(new), frozenset(rewritten))


class InterfaceClassTest(unittest.TestCase):
    def test_changed_files(self) -> None:
        intake = ["COMPLAINTS.md", "LeanCategories/Modules/Total.lean"]
        cases = [
            (True, commit(paths=["LeanCategories/Catalogue/Lift.lean"])),
            (True, commit(paths=["specs/012-category-interfaces/README.md", "TODO.md"])),
            (True, commit(subject="catalogue: name the projection", paths=["TODO.md"])),
            (True, commit(paths=intake)),
            (False, commit(paths=intake, parents=2)),
            (False, commit(paths=["COMPLAINTS.md", "TODO.md"])),
            (False, commit(paths=["COMPLAINTS.md", "Integration/SpherePacking/Main.lean"])),
            (False, commit(paths=["COMPLAINTS.md", "LeanCategories/Modules/notes.md"])),
            (False, commit(paths=["LeanCategories/Modules/Total.lean"])),
            (False, commit(paths=["LeanCategories/CatalogueNotes.lean"])),
            (False, commit(subject="Repair the catalogue: scanner", paths=["TODO.md"])),
        ]
        for expected, case in cases:
            with self.subTest(case=case):
                self.assertIs(is_interface(case), expected)


class ReportTest(unittest.TestCase):
    def test_recorded_population(self) -> None:
        lines, code = report([commit(*entry) for entry in POPULATION])
        self.assertEqual(len(lines), 20 + 4)
        marked = {line.split()[0] for line in lines[:20] if line.split("  ")[1] == "interface work"}
        self.assertEqual(marked, INTERFACE)
        self.assertEqual(
            lines[20:22],
            ["", "7 of 20 recent commits are catalogue-interface work or consumer intake: not judged."],
        )
        self.assertEqual(lines[22], "0 of 13 other commits realized a definition (0%).")
        self.assertTrue(lines[23].startswith("Below half: stop selecting units."))
        self.assertEqual(code, 1)

    def test_realization_is_counted_before_the_interface_class(self) -> None:
        interface = ["LeanCategories/Catalogue/Lift.lean", "corpus/map.md"]
        commits = [
            commit("a", paths=interface, new=["FC01-C01-U001"]),
            commit("b", paths=interface, rewritten=["FC01-C01-U002"]),
            commit("c", paths=["LeanCategories/Modules/Total.lean"], new=["FC01-C01-U003"]),
            commit("d", paths=["corpus/map.md"], rewritten=["FC01-C01-U004"]),
            commit("e", paths=["TODO.md"]),
            commit("f", paths=["LeanCategories/Catalogue/Lift.lean"]),
        ]
        lines, code = report(commits)
        self.assertEqual(
            lines,
            [
                "a  realized 1       subject",
                "b  rebuilt 1        subject",
                "c  realized 1       subject",
                "d  no realization   subject",
                "e  no realization   subject",
                "f  interface work   subject",
                "",
                "1 of 6 recent commits are catalogue-interface work or consumer intake: not judged.",
                "3 of 5 other commits realized a definition (60%).",
            ],
        )
        self.assertEqual(code, 0)

    def test_too_few_commits_to_judge(self) -> None:
        interface = commit(paths=["LeanCategories/Catalogue/Lift.lean"])
        lines, code = report([interface] * 16 + [commit(paths=["TODO.md"])] * 4)
        self.assertEqual(
            lines[-1],
            "4 other commits since the governing rules last changed; too few to judge. Carry on.",
        )
        self.assertEqual(code, 0)

    def test_scheduler_flag_is_kept(self) -> None:
        lines, _ = report([commit(paths=["scripts/foundational_frontier.py"])])
        self.assertIn("  SCHEDULER CHANGED: scripts/foundational_frontier.py", lines[0])


class CommandTest(unittest.TestCase):
    def test_command_reads_a_repository(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)

            def git(*args: str) -> None:
                identity = ["-c", "user.name=t", "-c", "user.email=t@example.org"]
                hooks = ["-c", "core.hooksPath=/dev/null", "-c", "commit.gpgsign=false"]
                subprocess.run(["git", *identity, *hooks, *args], cwd=root, check=True,
                               capture_output=True)

            def add(subject: str, files: dict[str, str]) -> None:
                for name, text in files.items():
                    (root / name).parent.mkdir(parents=True, exist_ok=True)
                    (root / name).write_text(text)
                git("add", "-A")
                git("commit", "-qm", subject)

            git("init", "-q", "-b", "main")
            add("start", {"README.md": "0\n"})
            add("other", {"TODO.md": "0\n"})
            for number in range(4):
                row = f"| `FC01-C01-U00{number}` | [realized] |\n"
                add(f"unit {number}", {f"corpus/{number}.md": row})
            add("interface", {"LeanCategories/Catalogue/Lift.lean": "-- 0\n"})
            git("checkout", "-qb", "side")
            add("side", {"LeanCategories/Modules/Total.lean": "-- 0\n", "COMPLAINTS.md": "side\n"})
            git("checkout", "-q", "main")
            git("merge", "-q", "--no-ff", "-m", "merge side", "side")
            result = subprocess.run([sys.executable, str(ROOT / "scripts/output_check.py")],
                                    cwd=root, capture_output=True, text=True)
        self.assertEqual(result.stderr, "")
        lines = result.stdout.splitlines()
        marks = {line.split(maxsplit=1)[1] for line in lines[:9]}
        self.assertIn("interface work   interface", marks)
        self.assertIn("interface work   side", marks)
        self.assertIn("no realization   merge side", marks)
        self.assertIn("realized 1       unit 3", marks)
        self.assertEqual(
            lines[9:],
            [
                "",
                "2 of 9 recent commits are catalogue-interface work or consumer intake: not judged.",
                "4 of 7 other commits realized a definition (57%).",
            ],
        )
        self.assertEqual(result.returncode, 0)


if __name__ == "__main__":
    unittest.main()
