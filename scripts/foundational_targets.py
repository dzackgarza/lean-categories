"""Resolve Sweep-II references against immutable Lean source.

Publication reads the bundled source indexes offline. Refresh an index with
python scripts/foundational_targets.py OWNER/REPO COMMIT ARCHIVE.tar.gz
using https://codeload.github.com/OWNER/REPO/tar.gz/COMMIT.
The indexes contain source locations, never unit IDs or mapping decisions.
"""

from __future__ import annotations

import argparse
import gzip
import io
import re
import subprocess
import tarfile
from collections import defaultdict
from functools import lru_cache
from pathlib import Path

import foundational_frontier as frontier


PROJECT = "dzackgarza/lean-categories"
MATHLIB = "leanprover-community/mathlib4"
PIN = "db584cd6d46c92f209a44c0f1c829460d327499d"
OLDER = "81a5d257c8e410db227a6665ed08f64fea08e997"
FIRST = "915159e569989ee5b74673bb4a4ddaa022e7b356"
EXT = "org.dzackgarza.correspondence"
DATA = Path(__file__).with_name("foundational_target_index")
ID = r"[^\W\d][\w'₀-₉]*"
NAME = rf"{ID}(?:\.{ID})*"
FILE = r"[\w'/-]+\.lean"
WORD = re.compile(NAME)
BRACES = re.compile(rf"({NAME}\.)?\{{({NAME}(?:\s*,\s*{NAME})+)\}}")
COMMAND = re.compile(
    rf"^\s*(?:@\[[^\]]+\]\s*)*(?:(?:public|protected|private|noncomputable|"
    rf"nonrec|unsafe|partial|scoped|local|nonexposed)\s+)*"
    rf"(namespace|section|end|def|theorem|lemma|abbrev|class|structure|inductive|"
    rf"axiom|opaque|instance|alias)\b(?:\s+(?:inductive\s+)?({NAME}))?"
)
LEX = re.compile(r'/-|-/|--[^\n]*|"(?:\\.|[^"\\])*"')
TILDE = "Mathlib.AlgebraicGeometry.Modules.Tilde"
EXTRA_NAMES = {
    "PrimeSpectrum.mem_zeroLocus", "Polynomial.eq_zero_of_infinite_isRoot",
    "MvPolynomial.pointToPoint", "CofiniteTopology.isClosed_iff",
}


def source_commands(source: str):
    """Ignore nested Lean comments and strings while retaining source coordinates."""
    chunks = []
    pos = depth = 0
    while pos < len(source):
        if depth:
            marker = COMMENT.search(source, pos)
        else:
            marker = LEX.search(source, pos)
        stop = marker.start() if marker else len(source)
        span = source[pos:stop]
        chunks.append("\n" * span.count("\n") if depth else span)
        if marker is None:
            break
        token = marker.group()
        if token == "/-":
            depth += 1
        elif token == "-/" and depth:
            depth -= 1
        chunks.append(" " + "\n" * token.count("\n"))
        pos = marker.end()
    scopes = []
    for number, line in enumerate("".join(chunks).splitlines(), 1):
        match = COMMAND.match(line)
        if not match:
            continue
        cmd, name = match.groups()
        if cmd in ("namespace", "section"):
            scopes.append((cmd, name))
        elif cmd == "end":
            if scopes and (not name or scopes[-1][1] == name):
                scopes.pop()
        elif name:
            prefix = [n for kind, n in scopes if kind == "namespace" and n]
            full = ".".join([*prefix, name])
            if "_root_." in full:
                full = full.split("_root_.")[-1]
            yield full, number


COMMENT = re.compile(r"/-|-/")


def module_name(path: str) -> str:
    return path.removesuffix(".lean").replace("/", ".")


def refresh(repository: str, revision: str, archive: Path, corpus: Path):
    mappings = frontier.parse_mappings(corpus)
    words = {word.split(".")[-1] for name in EXTRA_NAMES for word in WORD.findall(name)}
    for m in mappings.values():
        cells = frontier.split_table_row(m.row)
        target = cells[3 if m.route else 2]
        words.update(word.split(".")[-1] for word in WORD.findall(target))
    rows = []
    with tarfile.open(archive, "r|gz") as files:
        for entry in files:
            root, _, path = entry.name.partition("/")
            if root != f"{repository.split('/')[-1]}-{revision}":
                raise ValueError(f"Unexpected archive root {root}")
            if not entry.isfile() or not path.endswith(".lean") or "/.lake/" in path:
                continue
            if repository == MATHLIB and not path.startswith(("Mathlib/", "Counterexamples/")):
                continue
            module = module_name(path)
            rows.append((module, "", 0))
            source = files.extractfile(entry).read().decode()
            for name, line in source_commands(source):
                if name.split(".")[-1] in words:
                    rows.append((module, name, line))
            if module == TILDE and revision == PIN:
                lines = source.splitlines()
                for start, end, signature in ((179, 182, "IsLocalizedModule.Away f"),
                                              (196, 198, "IsLocalizedModule x.asIdeal.primeCompl")):
                    if signature not in "\n".join(lines[start - 1:end]):
                        raise ValueError(f"Missing {signature} in {module}:{start}-{end}")
                    rows.append((module, f"@{end}", start))
    DATA.mkdir(exist_ok=True)
    dest = DATA / (repository.replace("/", "--") + "@" + revision + ".tsv.gz")
    data = "".join(f"{module}\t{name}\t{line}\n" for module, name, line in sorted(rows))
    dest.write_bytes(gzip.compress(data.encode(), mtime=0))


class Index:
    def __init__(self, repo: str, rev: str):
        self.repo = repo
        self.rev = rev
        self.modules = set()
        self.names = defaultdict(list)
        self.local = defaultdict(list)

    def add(self, module, name, line):
        self.modules.add(module)
        if name:
            loc = {"module": module, "declaration": name, "lines": [line, line]}
            if name.startswith("@"):
                loc = {"module": module, "lines": [line, int(name[1:])]}
            self.names[name].append(loc)
            parts = name.split(".")
            for i in range(len(parts)):
                self.local[module, ".".join(parts[i:])].append(loc)

    def find(self, name, module):
        choices = self.local.get((module, name)) or self.names.get(name, [])
        if len(choices) == 1:
            return self.end(choices[0])
        return None

    def end(self, location=None):
        end = {"type": "lean", "uri": "https://github.com/" + self.repo, "version": self.rev}
        if location:
            end["location"] = location
        return end


@lru_cache(maxsize=None)
def read_index(path):
    owner, rev = path.name.removesuffix(".tsv.gz").split("@")
    index = Index(owner.replace("--", "/"), rev)
    with gzip.open(path, "rt") as data:
        for row in data:
            module, name, line = row.rstrip("\n").split("\t")
            index.add(module, name, int(line))
    return index


def expand_names(text: str) -> str:
    def expand(match):
        return ", ".join((match[1] or "") + item.strip() for item in match[2].split(","))
    return BRACES.sub(expand, text)


def references(text):
    """Read declaration lists, retaining the file context of abbreviated names."""
    text = expand_names(text)
    for item in re.split(r"[;,]", text):
        item = item.strip().strip("`").strip()
        if not item:
            continue
        match = re.search(rf"({FILE})(?:::\s*)?", item)
        if match:
            yield "module", module_name(match[1])
            item = item[match.end():].strip("` ")
            if not item:
                continue
        if re.fullmatch(NAME, item):
            yield "name", item
        else:
            for ref in re.finditer(rf"(?:^|\x60)({NAME})(?=\x60|$|\s+[({{\[α-ωA-Z])", item):
                yield "name", ref[1]
            yield "description", item


class TargetResolver:
    def __init__(self, repository: Path, corpus: Path):
        self.repository = repository
        self.corpus = corpus
        self.files = {p.name.split("@")[1].split(".")[0]: p for p in DATA.glob("*.tsv.gz")}
        self.revision = subprocess.check_output(
            ["git", "-C", repository, "rev-parse", "HEAD"], text=True).strip()

    @lru_cache(maxsize=None)
    def contract(self, source, chapter, mapping_file):
        suffix = chapter.lower()
        prefix = "" if source == "FC04" else source.lower() + "-"
        names = ["provenance-contract-for-" + prefix + suffix]
        if chapter in ("A", "B", "C"):
            names.append("provenance-contract-for-" + prefix + "appendix-" + suffix)
        for name in names:
            path = self.corpus / (name + ".md")
            if path.is_file():
                return path.name, path.read_text()
        path = self.corpus / mapping_file
        if path.is_file():
            prose = "\n".join(s for s in path.read_text().splitlines() if not s.startswith("|"))
            sections = re.split(r"(?m)(?=^## )", prose)
            section = "\n".join(s for s in sections if
                                re.match(rf"## (?:Provenance contract for (?:{source} )?)?{chapter}\b", s))
            return path.name, section or prose
        return "", ""

    @lru_cache(maxsize=4)
    def project(self, revision):
        index = Index(PROJECT, revision)
        proc = subprocess.run(["git", "-C", self.repository, "archive", revision, "LeanCategories"],
                              capture_output=True)
        if proc.returncode:
            return None
        with tarfile.open(fileobj=io.BytesIO(proc.stdout)) as tree:
            for entry in tree:
                if entry.isfile() and entry.name.endswith(".lean"):
                    module = module_name(entry.name)
                    index.modules.add(module)
                    for name, line in source_commands(tree.extractfile(entry).read().decode()):
                        index.add(module, name, line)
        return index

    def indexes(self, uid, mapping, targets, provenance):
        source, chapter, _ = uid.split("-")
        contract_file, contract = self.contract(source, chapter, mapping.source)
        details = {"recordedTargets": targets, "targetProvenance": provenance}
        if contract_file:
            details["provenanceRecord"] = contract_file
        pin = None
        if PIN in provenance or PIN in contract or PIN in mapping.row:
            pin = PIN
        elif source == "FC17" and re.search(r"\bP=\x60?db584cd6", provenance):
            pin = PIN
            details["pinEvidence"] = "Full P in the FC17 mapping at FC17-KER-U00010."
        if source == "FC01" and re.fullmatch(r"C\d+", chapter):
            if int(chapter[1:]) <= 5:
                details["unavailableRecordedPin"] = FIRST
                pin = {"C00": "fe6e3cde435e82b2407df2760cbac392694c9e64",
                       "C01": "fe6e3cde435e82b2407df2760cbac392694c9e64",
                       "C02": "7974e751bece493b6ff508039423ca9fa2452fa8",
                       "C03": "7974e751bece493b6ff508039423ca9fa2452fa8",
                       "C04": "7974e751bece493b6ff508039423ca9fa2452fa8"}.get(chapter)
            elif PIN not in provenance:
                pin = OLDER
        indexes = []
        if "LeanCategories" in targets or mapping.route == "project-existing":
            match = re.search(r"\bA=\x60?([0-9a-f]{40})", provenance)
            index = self.project(match[1]) if match else None
            if index is None:
                index = self.project(self.revision)
                if match:
                    details["unavailableProjectPin"] = match[1]
            if index:
                indexes.append(index)
        for rev, path in self.files.items():
            if path.name.startswith("leanprover-community--mathlib4@"):
                continue
            if rev in targets or rev in provenance:
                indexes.append(read_index(path))
        if mapping.route in ("reference-port", "package-import"):
            for rev, path in self.files.items():
                if path.name.startswith("leanprover-community--mathlib4@"):
                    continue
                if rev in contract and (
                    path.name.split("--")[1].split("@")[0].lower() in targets.lower()
                    or re.search(rf"(?m)^.*\b{re.escape(provenance)}\b.*{rev}", contract)
                ) and all(index.rev != rev for index in indexes):
                    indexes.append(read_index(path))
        if pin in self.files:
            indexes.append(read_index(self.files[pin]))
        return indexes, details, pin

    def annotations(self, unit: frontier.Unit, mapping: frontier.Mapping | None) -> list[dict]:
        if mapping is None:
            return [{"object": [], "note": "No Sweep-II comparison is recorded.",
                     "extensions": {EXT: {}}}]
        cells = [s.strip() for s in re.split(r"(?<!\\)\|(?=(?:[^`]*`[^`]*`)*[^`]*$)",
                                             mapping.row.strip().strip("|"))]
        offset = 3 if mapping.route else 2
        targets = cells[offset] if len(cells) > offset else ""
        provenance = cells[offset + 1] if len(cells) > offset + 1 else ""
        comparison = " | ".join(cells[offset + 2 + int(unit.unit_id.startswith("FC17-") and len(cells) > 6):])
        indexes, details, pin = self.indexes(unit.unit_id, mapping, targets, provenance)
        alternatives = re.split(r"\s*;?\s*(?:alternatively\b|alternative:|"
                                r"reusable parallel comparison:)\s*|(?<=`)\s+or\s+(?=`)",
                                targets, flags=re.I)
        records = []
        for group in alternatives:
            record = self.resolve_group(unit, mapping, group, comparison, details, indexes)
            records.append(record)
        if (mapping.route == "unmatched" and pin in self.files
            and re.search(r"\b(?:pinned|P/H|[Pp]in [Pp])\b", comparison)
            and re.search(r"\bno (?:checked|searched|matching|compatible|pinned)\b", comparison, re.I)
            and re.search(r"\b(?:search|audit|checked|found)\w*", provenance + " " + comparison, re.I)
            and not any(record["object"] for record in records)
            and not details.get("unavailableRecordedPin")):
            records[0]["object"] = [read_index(self.files[pin]).end()]
            records[0]["relation"] = "noMatch"
        return records

    def resolve_group(self, unit, mapping, group, comparison, details, indexes):
        ends = []
        unresolved = []
        active = indexes
        module = None
        def add(end):
            if end is not None and end not in ends:
                ends.append(end)
        for kind, value in references(group):
            if kind == "module":
                module = value
                active = [idx for idx in indexes if module in idx.modules]
                if not active:
                    suffixes = [(idx, m) for idx in indexes for m in idx.modules if m.endswith("." + module)]
                    if len(suffixes) == 1:
                        idx, module = suffixes[0]
                        active = [idx]
                if not active:
                    unresolved.append(value)
            elif kind == "description":
                unresolved.append(value)
            else:
                hits = [hit for idx in active if (hit := idx.find(value, module))]
                if not hits and module and "." in value and active:
                    hits = [hit for idx in indexes if (hit := idx.find(value, None))]
                if len(hits) == 1:
                    add(hits[0])
                else:
                    unresolved.append(value)
        verdict = mapping.verdict.lower()
        relation = None
        mathlib = next((idx for idx in indexes if idx.rev == PIN), None)
        uid = unit.unit_id
        if uid == "FC06-C01-U004" and mathlib and not unresolved:
            add(mathlib.find("PrimeSpectrum.mem_zeroLocus", None))
        if uid == "FC06-C01-U006" and mathlib:
            add(mathlib.find("Polynomial.eq_zero_of_infinite_isRoot", None))
            if any(e["location"].get("declaration") == "CofiniteTopology.isClosed_iff" for e in ends):
                relation = "hasPart"
        elif uid == "FC06-C01-U117" and mathlib and "separab" in comparison.lower():
            if any(e["location"].get("declaration") == "IsIntegralClosure.isDedekindDomain" for e in ends):
                relation = "narrowMatch"
        elif uid == "FC06-C01-U083":
            ends = [e for e in ends if ".PointBlowupData." in e["location"].get("declaration", "")]
            if len(ends) == 2 and "incidence" in comparison:
                relation = "hasPart"
        elif uid == "FC06-C02-U109" and mathlib:
            for end in (182, 198):
                hit = mathlib.find(f"@{end}", TILDE)
                if hit:
                    add(hit)
                else:
                    unresolved.append(f"{TILDE}:{end}")
        if ends and not relation and comparison:
            if "partial" in verdict or mapping.route == "unmatched":
                relation = "relatedMatch"
            elif not unresolved and not mapping.definition_only:
                if re.search(r"\b(?:more general|specializes to|specialization of)\b", comparison, re.I):
                    relation = "broadMatch"
                elif verdict.startswith("exact") and not re.search(
                    r"\b(?:missing|partial|deferred|stronger hypothesis|weaker conclusion)\b",
                    comparison, re.I
                ):
                    relation = "exactMatch"
        ext = dict(details)
        if unresolved:
            ext["unresolvedTargets"] = list(dict.fromkeys(unresolved))
        record = {"object": ends, "extensions": {EXT: ext},
                  "note": comparison or mapping.verdict}
        if relation:
            record["relation"] = relation
        elif not ends:
            record["note"] += " The recorded target has no verified declaration location in this comparison."
        return record


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repository")
    parser.add_argument("revision")
    parser.add_argument("archive", type=Path)
    args = parser.parse_args()
    refresh(args.repository, args.revision, args.archive, Path(__file__).resolve().parents[1] / "corpus")
