"""Check which backend answers the operations that one category owns."""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PORTS = ROOT / ".lake" / "packages" / "cas_leaf_contracts" / "api" / "declared-ports.json"
START = re.compile(r"route (\S+):\d+")
STEP = re.compile(r"\s+[\d.]+ (structural|derived|primitive|comparison) (\S+)(?: .*)?")

Result = tuple[int, list[str]]


def lake(*arguments: str) -> str:
    return subprocess.run(
        ["lake", "exe", *arguments], check=True, stdout=subprocess.PIPE, encoding="utf-8", cwd=ROOT
    ).stdout


def operations(manifest: dict, ports: dict, backend: str) -> set[str]:
    """The operations that the manifest gives to the backend, by registrations or by claims."""
    if manifest.get("version", 2) < 3:
        return {row["operation"] for row in manifest["registrations"] if row["backend"] == backend}
    declared = {row["id"]: row["operation"] for row in ports["obligations"]}
    claims = [row["obligation"] for row in manifest["claims"] if row["backend"] == backend]
    return {operation for item in claims for operation in declared.get(item, [])}


def audit_manifest(
    manifest: dict, ports: dict, backends: list[str], owned: set[str], owner: str
) -> Result:
    known = {row["name"] for row in manifest["backends"]}
    unknown = [name for name in backends if name not in known]
    if unknown:
        return 2, [f"unknown backend {name}" for name in unknown]
    findings = [
        f"{name} registers {operation} owned by {owner}"
        for name in backends
        for operation in sorted(operations(manifest, ports, name))
        if operation.split("#", 1)[0] in owned
    ]
    if findings:
        return 1, findings
    return 0, [f"audit: backends {', '.join(backends)} register 0 operations owned by {owner}"]


def audit_routes(output: str, owned: set[str], owner: str, backend: str) -> Result:
    findings, routes, relevant, place = [], 0, False, ""
    for line in output.splitlines():
        if START.fullmatch(line):
            place, relevant = line.removeprefix("route "), False
        elif line == "end":
            routes += relevant
        elif step := STEP.fullmatch(line):
            kind, identifier = step.groups()
            if identifier.split("#", 1)[0] not in owned:
                continue
            relevant = True
            if kind in ("primitive", "comparison") and not line.endswith(f" [{backend}]"):
                findings.append(f"{place}: {line.strip()}")
    if findings:
        return 1, findings
    if not routes:
        return 1, [f"audit: no route has a step owned by {owner}"]
    return 0, [f"audit: every primitive step owned by {owner} in {routes} route(s) is served by {backend}"]


def self_test() -> int:
    owned, owner = {"op.nth"}, "cat.e"
    ports = {"obligations": [{"id": "1.nth", "operation": ["op.nth"]}, {"id": "2.size", "operation": ["op.size"]}]}
    backends = [{"name": "a"}, {"name": "b"}]

    def second(operation: str) -> dict:
        return {"backends": backends, "registrations": [
            {"operation": operation, "input": "i", "backend": "a"},
            {"operation": "op.nth", "input": "i", "backend": "b"}]}

    def third(item: str) -> dict:
        return {"version": 3, "backends": backends, "registrations": [], "claims": [
            {"obligation": item, "backend": "a"}, {"obligation": "1.nth", "backend": "b"}]}

    def route(identifier: str) -> str:
        return f"route f.cas:3\n  1 primitive {identifier} cat.e -> cat.s [a]\nend\n"

    good = (0, ["audit: backends a register 0 operations owned by cat.e"])
    bad = (1, ["a registers op.nth owned by cat.e"])
    results = [
        (audit_manifest(second("op.size"), {}, ["a"], owned, owner), good),
        (audit_manifest(second("op.nth"), {}, ["a"], owned, owner), bad),
        (audit_manifest(third("2.size"), ports, ["a"], owned, owner), good),
        (audit_manifest(third("1.nth"), ports, ["a"], owned, owner), bad),
        (audit_routes(route("op.nth"), owned, owner, "b"),
         (1, ["f.cas:3: 1 primitive op.nth cat.e -> cat.s [a]"])),
        (audit_routes(route("op.size"), owned, owner, "a"),
         (1, ["audit: no route has a step owned by cat.e"])),
        (audit_manifest(second("op.size"), {}, ["c"], owned, owner), (2, ["unknown backend c"])),
    ]
    failed = [(found, expected) for found, expected in results if found != expected]
    for found, expected in failed:
        print(f"audit_owner self-test: expected {expected}, found {found}")
    if not failed:
        print(f"audit_owner self-test: {len(results)} cases ok")
    return int(bool(failed))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", type=Path)
    parser.add_argument("--backend", action="append", default=[])
    parser.add_argument("--forbid-owner", metavar="CATEGORY")
    parser.add_argument("--routes", nargs="+", metavar="FILE")
    parser.add_argument("--owner", metavar="CATEGORY")
    parser.add_argument("--served-by", metavar="BACKEND")
    parser.add_argument("--self-test", action="store_true")
    options = parser.parse_args()
    manifest_mode = (options.manifest, options.backend, options.forbid_owner)
    route_mode = (options.routes, options.owner, options.served_by)
    if options.self_test:
        return self_test()
    if all(manifest_mode) and not any(route_mode):
        manifest = json.loads(options.manifest.read_text(encoding="utf-8"))
        old = manifest.get("version", 2) < 3
        ports = {} if old else json.loads(PORTS.read_text(encoding="utf-8"))
        owned = set(lake("cas-catalogue-snapshot", "--owned-by", options.forbid_owner).split())
        status, lines = audit_manifest(manifest, ports, options.backend, owned, options.forbid_owner)
    elif all(route_mode) and not any(manifest_mode):
        owned = set(lake("cas-catalogue-snapshot", "--owned-by", options.owner).split())
        output = lake("cas-elaborator", "route", *options.routes)
        status, lines = audit_routes(output, owned, options.owner, options.served_by)
    else:
        parser.error("give --manifest, --backend and --forbid-owner, or --routes, --owner and --served-by")
    print("\n".join(lines))
    return status


if __name__ == "__main__":
    sys.exit(main())
