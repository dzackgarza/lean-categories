"""Check the backends and the manifest against the five leaf rules of CONTRIBUTING.md."""

from __future__ import annotations

import argparse
import subprocess
import sys
import urllib.request
from pathlib import Path

from leaf_rules import rule1, rule2, rule3, rule4, rule5
from leaf_rules.example import changed_tree
from leaf_rules.tree import Tree, read_tree

EXPORT = "api/declared-ports.json"
SOURCE = "https://raw.githubusercontent.com/dzackgarza/lean-cas-dsl-leaf-contracts"
CHECKOUT = "../lean-cas-dsl-leaf-contracts"
RULES = (rule1, rule2, rule3, rule4, rule5)


def declared_ports(root: Path, contract: Path | None) -> str:
    """The contract export: from `contract`, or of the revision in `contract.pin`."""
    if contract is not None:
        return (contract / EXPORT).read_text(encoding="utf-8")
    pin = (root / "contract.pin").read_text(encoding="utf-8").strip()
    checkout = root / CHECKOUT
    if checkout.is_dir():
        command = ["git", "-C", str(checkout), "show", f"{pin}:{EXPORT}"]
        shown = subprocess.run(command, capture_output=True, encoding="utf-8", check=False)
        if shown.returncode == 0:
            return shown.stdout
    cached = root / ".cache" / "declared-ports" / f"{pin}.json"
    if not cached.is_file():
        with urllib.request.urlopen(f"{SOURCE}/{pin}/{EXPORT}", timeout=30) as answer:
            text = answer.read().decode("utf-8")
        cached.parent.mkdir(parents=True, exist_ok=True)
        cached.write_text(text, encoding="utf-8")
    return cached.read_text(encoding="utf-8")


def findings(tree: Tree) -> list[str]:
    return [message for rule in RULES for message in rule.findings(tree)]


def self_test() -> int:
    """The example has no finding, and each case of a rule has exactly its one finding."""
    cases = [("", "", "", None), *(case for rule in RULES for case in rule.CASES)]
    failed = 0
    for path, old, new, message in cases:
        expected = [] if message is None else [message]
        found = findings(changed_tree(path, old, new))
        if found != expected:
            print(f"leaf rules self-test: expected {expected}, found {found}")
            failed += 1
    if not failed:
        print(f"leaf rules self-test: {len(cases)} cases ok")
    return int(failed > 0)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--contract", type=Path, metavar="DIR", help="a contract checkout")
    parser.add_argument("--self-test", action="store_true", help="check the rules on small trees")
    options = parser.parse_args()
    if options.self_test:
        return self_test()
    root = Path(__file__).resolve().parent.parent
    tree = read_tree(root, declared_ports(root, options.contract))
    found = findings(tree)
    if found:
        print("\n".join(found))
        return 1
    print(
        f"leaf rules: {len(tree.backends)} backends, "
        f"{len(tree.registrations)} registrations, 0 findings"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
