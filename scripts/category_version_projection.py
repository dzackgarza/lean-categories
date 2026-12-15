#!/usr/bin/env python3
import argparse
import json
import re
from pathlib import Path


def project(root):
    owner = root / "specs/010-public-api-functorial-transport"
    rows = (owner / "api-obligations.md").read_text()
    versions = (owner / "downstream-owners.md").read_text()
    by_category = {}
    for part in re.split(r"(?m)^### ", rows)[1:]:
        header, _, body = part.partition("\n")
        match = re.fullmatch(r"(\d{3}-[\w-]+)-(A\d+)", header)
        if not match:
            continue
        category, row = match.groups()
        since = re.findall(
            r"\*\*Fixed dependent statement \(first required at version (\d+)\)\.\*\*",
            body,
        )
        if len(since) != 1:
            raise ValueError(
                f"{header}: exactly one authoritative first version required"
            )
        table = by_category.setdefault(category, {})
        if row in table:
            raise ValueError(f"duplicate row: {header}")
        table[row] = int(since[0])
    table_section = versions.split("## Exact receiving tasks", 1)
    if len(table_section) != 2:
        raise ValueError("missing exact receiving tasks table")
    table_text = table_section[1].split("\n## ", 1)[0]
    table_rows = {}
    for line in table_text.splitlines():
        match = re.fullmatch(r"\| \[([^\]]+)\]\(#([^)]+)\) \| (T\d+) \| .* \|", line)
        if not match:
            continue
        label, anchor, task = match.groups()
        if anchor in table_rows:
            raise ValueError(f"duplicate table anchor: {anchor}")
        table_rows[anchor] = (label, task)
    result = {}
    seen_categories = set()
    for part in re.split(r"(?m)^### ", versions)[1:]:
        header, _, body = part.partition("\n")
        match = re.fullmatch(r"(\d{3}-[\w-]+) version (\d+)", header)
        if not match:
            continue
        cat, v = match.groups()
        version = int(v)
        seen_categories.add(cat)
        anchor = f"{cat}-version-{version}"
        info = re.search(r"Consumer: cas-dsl 001 (T\d+) \(`([^`]+@\d+)`\)", body)
        if not info:
            raise ValueError(f"{header}: missing consumer/domain")
        task, domain = info.groups()
        if not domain.endswith(f"@{version}"):
            raise ValueError(f"{header}: mismatched consumer domain {domain}")
        if task in result:
            raise ValueError(f"{header}: duplicate consumer task {task}")
        if anchor not in table_rows:
            raise ValueError(f"{header}: missing exact receiving task table row")
        label, table_task = table_rows[anchor]
        if table_task != task:
            raise ValueError(
                f"{header}: table task {table_task} does not match consumer {task}"
            )
        if cat not in by_category:
            raise ValueError(f"{header}: no canonical mathematical rows")
        symbols = sorted(
            set(
                re.findall(
                    r"`(CasCatalogue\.CategoryVersionChecks\.[\w.]+\.(?:publicInputTelescopes|lawfulPublicBodies|fullDomainPublication))`",
                    body,
                )
            )
        )
        if {s.rsplit(".", 1)[1] for s in symbols} != {
            "publicInputTelescopes",
            "lawfulPublicBodies",
            "fullDomainPublication",
        }:
            raise ValueError(f"{header}: incomplete stage publication")
        selection = sorted(
            (r for r, since in by_category[cat].items() if since <= version),
            key=lambda x: int(x[1:]),
        )
        if not selection:
            raise ValueError(f"{header}: empty selection")
        result[task] = {
            "anchor": anchor,
            "domain": domain,
            "rows": [f"{cat}-{r}" for r in selection],
            "stage_symbols": symbols,
        }
    if not result:
        raise ValueError("no version sections")
    missing_versions = sorted(
        set(table_rows) - {entry["anchor"] for entry in result.values()}
    )
    if missing_versions:
        raise ValueError(f"table rows without version sections: {missing_versions[:5]}")
    for cat, table in sorted(by_category.items()):
        if cat not in seen_categories:
            raise ValueError(f"canonical rows for {cat} have no version sections")
        max_version = max(
            int(entry["anchor"].rsplit("-", 1)[1])
            for entry in result.values()
            if entry["anchor"].startswith(f"{cat}-version-")
        )
        for row, since in sorted(table.items(), key=lambda item: int(item[0][1:])):
            if not any(
                entry["anchor"] == f"{cat}-version-{since}" for entry in result.values()
            ):
                raise ValueError(
                    f"{cat}-{row}: first required version {since} has no version section"
                )
            if since > max_version:
                raise ValueError(
                    f"{cat}-{row}: first required version {since} is beyond max version {max_version}"
                )
    return result


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--root", type=Path, default=Path(__file__).resolve().parents[1]
    )
    args = parser.parse_args()
    print(json.dumps(project(args.root), ensure_ascii=False, sort_keys=True, indent=2))
