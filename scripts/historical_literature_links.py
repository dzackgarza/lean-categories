"""Publish the owner's reviewed historical records and literal author citations.

Run at an immutable source revision. The output is self-contained Literature
Links JSONL. Author citations identify a passage of the formal source as their
object. They do not identify a theorem or assign a proof status.
"""

import argparse
import json
import re
import subprocess
from pathlib import Path

REPOSITORY = "https://github.com/dzackgarza/lean-categories"
ROOT = Path(__file__).resolve().parents[1]
ARXIV = re.compile(r"\barxiv\s*:\s*([0-9]{4}\.[0-9]{4,5}(?:v[0-9]+)?)\b", re.I)
PUBLICATION = ROOT / "site/literature-links/historical.jsonl"


def git(*args):
    return subprocess.check_output(["git", "-C", ROOT, *args])


def author_citations(revision):
    pathnames = git("ls-tree", "-rz", "--name-only", revision, "LeanCategories",
                    "LeanCategoriesSpherePacking").decode().split("\0")
    for name in sorted(pathnames):
        if not name.endswith(".lean"):
            continue
        source = git("show", f"{revision}:{name}").decode()
        module = name[:-5].replace("/", ".")
        for number, line in enumerate(source.splitlines(), 1):
            for identifier in sorted(set(ARXIV.findall(line))):
                yield {
                    "id": f"citation-{module}-{number}-{identifier}",
                    "subject": [{"type": "html", "uri": f"https://arxiv.org/abs/{identifier}",
                                 "identifiers": {"arxiv": identifier}}],
                    "object": [{"type": "lean", "uri": REPOSITORY, "version": revision,
                                "location": {"module": module, "lines": [number]}}],
                    "relation": "relatedMatch",
                    "kind": "citation",
                    "note": "The author cites this work at the indicated line.",
                    "extensions": {"org.lean-categories.history": {
                        "native_status": "not-assessed", "source_comparison": "author-citation"}},
                }


def reviewed():
    for path in sorted((ROOT / "annotations/research").glob("*.jsonl")):
        for n, line in enumerate(path.read_text().splitlines(), 1):
            record = json.loads(line)
            if not record.get("id"):
                raise ValueError(f"{path}:{n}: missing stable record ID")
            yield record


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--revision", required=True, help="the published source tree to scan")
    parser.add_argument("--output", type=Path, default=PUBLICATION)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    revision = git("rev-parse", "--verify", f"{args.revision}^{{commit}}").decode().strip()
    records = [*reviewed(), *author_citations(revision)]
    ids = [record["id"] for record in records]
    if len(set(ids)) != len(ids):
        raise ValueError("duplicate historical annotation ID")
    text = "".join(json.dumps(row, ensure_ascii=False, separators=(",", ":")) + "\n"
                   for row in sorted(records, key=lambda row: row["id"]))
    if args.check:
        if args.output.read_text() != text:
            raise SystemExit(f"{args.output}: regenerate the historical export")
    else:
        args.output.parent.mkdir(parents=True, exist_ok=True)
        args.output.write_text(text)
    print(f"{len(records)} historical annotations at {revision}")


if __name__ == "__main__":
    main()
