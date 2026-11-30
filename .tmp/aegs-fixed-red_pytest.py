from pathlib import Path
import subprocess


def test_fixed_folded_root_declarations():
    root = Path.cwd()
    prepared = Path("/home/dzack/gitclones/lean-categories/.scratch/wt244-red/.lake")
    (root / ".lake").symlink_to(prepared, target_is_directory=True)
    result = subprocess.run(
        [
            "lake",
            "env",
            "lean",
            "LeanCategories/Lattices/Valued/FoldingAEGSCuspQuotientFixedTests.lean",
        ],
        cwd=root,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    print(result.stdout)
    assert result.returncode == 0, result.stdout
