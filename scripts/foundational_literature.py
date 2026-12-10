"""Publish Literature Links from the repository-owned foundational corpus."""

from __future__ import annotations

import argparse
from collections import Counter
from hashlib import sha1
import json
from pathlib import Path
import re
import tempfile

from foundational_frontier import (
    UNIT_RE, Unit, parse_catalogue, parse_mappings, parse_status,
    source_file, split_table_row,
)
from index_kerodon import STRUCTURAL_KINDS, source_unit_id

ROOT = Path(__file__).resolve().parents[1]
REPOSITORY = "https://github.com/dzackgarza/lean-categories"
GIT_BLOBS = "https://api.github.com/repos/dzackgarza/lean-categories/git/blobs"
ZOTERO = "https://api.zotero.org/users/1049732/items"
EXTENSION = "org.dzackgarza.foundational"
PAGES = re.compile(r"\b(?:pp?\.\s*|pages?\s+)(\d+)(?:\s*[–—-]\s*(\d+))?", re.I)
LINES = re.compile(r"\b(?:L\.?|lines?\b)\s*(\d+)(?:\s*[–—-]\s*(?:L\.?\s*)?(\d+))?", re.I)
NUMBERED = re.compile(r"\b(?:Theorem|Lemma|Proposition|Corollary|Example|Remark|Definition)\s+([\d.]+[A-Z]?)\b", re.I)


def manifest(corpus: Path):
    text = (corpus / "foundational-source-corpus.md").read_text()
    editions = {}
    for line in text.splitlines():
        if not line.startswith("|"):
            continue
        cells = split_table_row(line)
        if len(cells) == 5 and re.fullmatch(r"FC\d+", cells[0]):
            if cells[0] in editions:
                raise ValueError(f"Duplicate admitted source {cells[0]}")
            editions[cells[0]] = cells[2]
    orders = re.findall(r"^(?:`FC\d{2}`, )+`FC\d{2}`\.$", text, re.M)
    order = re.findall(r"FC\d{2}", orders[-1])
    status = parse_status(corpus / "foundational-corpus-status.md")
    if len(order) != len(editions) or set(order) != editions.keys() or set(order) != {s.source_id for s in status}:
        raise ValueError("The admitted source list, traversal order and status ledger disagree")
    return [(source, editions[source]) for source in order]


def printed_number(unit: Unit):
    found = NUMBERED.search(unit.kind + " " + unit.label)
    if not found:
        return None
    number = found[1].rstrip(".")
    if unit.unit_id.startswith("FC06-"):
        chapter = unit.unit_id.split("-")[1]
        if chapter in ("C01", "C02", "C03", "C04", "C05"):
            return ("I", "II", "III", "IV", "V")[int(chapter[1:])-1] + "." + number
    return number


def textbook_subject(unit: Unit, version: str, edition: dict):
    citation = edition["citation"]
    attachment = edition["attachment"]
    title = unit.kind if not unit.label or unit.label == "—" else unit.label
    base = {"uri": f"{ZOTERO}/{attachment}/file", "version": version, "citation": citation,
            "title": title, "identifiers": {"zotero": attachment}}
    location = {"sourceLocator": unit.locator}
    reference = printed_number(unit)
    if reference:
        location["reference"] = reference
    if "pages" in edition:
        match = PAGES.search(unit.locator)
        if not match:
            raise ValueError(f"{unit.unit_id}: no original page in {unit.locator!r}")
        start, end = int(match[1]), int(match[2] or match[1])
        physical = bool(re.search(r"\bpdf\s*$", unit.locator[:match.start()], re.I))
        offset = 0 if physical else edition["printedPageOffset"]
        if not 1 <= start + offset <= end + offset <= edition["pages"]:
            raise ValueError(f"{unit.unit_id}: page outside pinned original")
        return [dict(base, type="pdf", sha256=edition["sha256"], location={"page": page},
                     extensions={EXTENSION: location}) for page in range(start + offset, end + offset + 1)]
    match = LINES.search(unit.locator)
    if match:
        start, end = int(match[1]), int(match[2] or match[1])
        if 1 <= start <= end <= edition["lines"]:
            location["lines"] = [start, end]
        else:
            location["unresolved"] = "Recorded extraction line lies outside the verified attachment"
    if "originalAttachment" in edition:
        location["originalAttachment"] = edition["originalAttachment"]
        location.pop("lines", None)
        label = edition.get("replacementLines", {}).get(unit.unit_id)
        if label:
            location["lines"] = label
        else:
            location["unresolved"] = "Original extraction attachment is unavailable; identify this passage in the replacement edition"
    page = PAGES.search(unit.locator)
    if page:
        location["printedPages"] = [int(page[1]), int(page[2] or page[1])]
    location["member"] = edition["filename"]
    return [dict(base, type="generic", location=location,
                 extensions={EXTENSION: {"extractedFileSha256": edition["sha256"]}})]


def source_anchor(path: Path, line: int, cache: dict):
    if path not in cache:
        data = path.read_bytes()
        blob = sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()
        cache[path] = {"path": "corpus/" + path.name, "blob": f"{GIT_BLOBS}/{blob}"}
    return {**cache[path], "line": line, "url": f"{REPOSITORY}/blob/main/corpus/{path.name}#L{line}"}


def canonical_units(path: Path):
    units = parse_catalogue(path)

    declared = []
    for line in path.read_text().splitlines():
        match = re.match(r"^#{1,6}\s+`?(FC\d{2}-[A-Z0-9]+-U\d+)\b", line)
        if match:
            declared.append(match[1])
        elif line.startswith("|"):
            cells = split_table_row(line)
            if cells and UNIT_RE.fullmatch(cells[0]):
                declared.append(cells[0])
    if list(dict.fromkeys(declared)) != [unit.unit_id for unit in units]:
        raise ValueError(f"{path}: exported identity or order differs from the complete source")
    return units


def export(corpus: Path, output: Path):
    from foundational_targets import TargetResolver

    editions = json.loads((corpus / "foundational-source-editions.json").read_text())
    snapshot = json.loads((corpus / "kerodon-source-units.json").read_text())
    kerodon = {source_unit_id(row["tag"]): row for row in snapshot["records"] if row["kind"] not in STRUCTURAL_KINDS}
    mappings = parse_mappings(corpus)
    targets = TargetResolver(corpus.parent, corpus)
    population = [(source, version, source_file(corpus, "foundational-corpus-units", source))
                  for source, version in manifest(corpus)]
    if set(editions) | {"FC17"} != {source for source, _, _ in population}:
        raise ValueError("Source edition metadata disagrees with the admitted population")
    paths = {source: canonical_units(path) for source, _, path in population}
    all_ids = {unit.unit_id for group in paths.values() for unit in group}
    if set(mappings) - all_ids or set(kerodon) != {unit.unit_id for unit in paths["FC17"]}:
        raise ValueError("Mapping or Kerodon snapshot references a different catalogue")
    anchors = {}
    count = Counter()
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile("w", encoding="utf-8", dir=output.parent, delete=False) as stream:
        temporary = Path(stream.name)
        try:
            for source, version, path in population:
                for ordinal, unit in enumerate(paths[source], 1):
                    if not set(unit.dependencies) <= all_ids:
                        raise ValueError(f"{unit.unit_id}: dangling dependency")
                    metadata = {"source": source, "order": ordinal, "kind": unit.kind,
                                "dependencies": unit.dependencies, "sourceScope": version,
                                "catalogue": source_anchor(path, unit.line, anchors)}
                    if source == "FC17":
                        item = kerodon[unit.unit_id]
                        subject = [{"type": "html", "uri": f"https://kerodon.net/tag/{item['tag']}",
                                    "title": item.get("name") or f"Kerodon {item['reference']}",
                                    "identifiers": {"kerodon": item["tag"]},
                                    "citation": {"id": "FC17", "type": "webpage", "title": "Kerodon",
                                                 "author": [{"family": "Lurie", "given": "Jacob"}]}}]
                        metadata.update({"reference": item["reference"], "sourceState": item["state"],
                                         "metadataSnapshot": snapshot["source"]["retrieved_at"]})
                    else:
                        subject = textbook_subject(unit, version, editions[source])
                    mapping = mappings.get(unit.unit_id)
                    if mapping:
                        metadata["mapping"] = {**source_anchor(corpus / mapping.source, mapping.line, anchors),
                                               "verdict": mapping.verdict, "route": mapping.route,
                                               "realized": mapping.realized,
                                               "definitionOnly": mapping.definition_only}
                    for partial in targets.annotations(unit, mapping):
                        row = {"id": unit.unit_id, "kind": unit.kind, "subject": subject, **partial}
                        row["extensions"] = {**partial.get("extensions", {}), EXTENSION: metadata}
                        stream.write(json.dumps(row, ensure_ascii=False, separators=(",", ":")) + "\n")
                        count[source] += 1
            stream.close()
            temporary.chmod(0o644)
            temporary.replace(output)
        finally:
            temporary.unlink(missing_ok=True)
    return len(all_ids), sum(count.values())


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--corpus", type=Path, default=ROOT / "corpus")
    cli.add_argument("--output", type=Path, default=ROOT / "site/literature-links/foundational.jsonl")
    args = cli.parse_args()
    units, rows = export(args.corpus, args.output)
    print(f"Published {rows} Literature Links annotations for {units} admitted units.")
