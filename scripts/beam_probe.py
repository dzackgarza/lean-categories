#!/usr/bin/env python3
"""Normalize Lean Beam JSON results for agent-side feedback (issue #248).

This program is a presentation helper only. It invokes the pinned `lean-beam`
CLI through scripts/beam-loop.sh, preserves the returned version/position/data,
and classifies one operation into transport failure, Lean semantic failure,
partial progress, diagnostic completion, checkpoint eligibility, or verification.
It never edits source and never declares a mathematical result.
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import os
import subprocess
import sys
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parent.parent
LOOP = ROOT / "scripts" / "beam-loop.sh"


def now() -> str:
    return dt.datetime.now(dt.timezone.utc).strftime("%Y%m%dT%H%M%S.%fZ")


def invoke(args: list[str]) -> tuple[int, Any, list[str]]:
    proc = subprocess.run(
        [str(LOOP), *args], cwd=ROOT, text=True, capture_output=True
    )
    stderr = [line for line in proc.stderr.splitlines() if line.strip()]
    result: Any = None
    try:
        result = json.loads(proc.stdout)
    except json.JSONDecodeError:
        pass
    return proc.returncode, result, stderr


def classify(code: int, envelope: Any, expected: str | None) -> str:
    if code == 3:
        return "transport_failure"
    if code == 2:
        return "request_failure"
    if code == 130:
        return "partial_progress"
    if not isinstance(envelope, dict):
        return "transport_failure"
    if envelope.get("ok") is False:
        err = envelope.get("error") or {}
        data = err.get("data") or {}
        if data.get("sync") or err.get("code") == "saveUnsupportedSetup":
            return "checkpoint_ineligible"
        return "transport_failure"
    result = envelope.get("result")
    if not isinstance(result, dict):
        return "transport_failure"
    if expected == "run":
        return "speculation_success" if result.get("success") is True else "semantic_failure"
    if expected == "checkpoint":
        # `save`/`close-save` report the barrier under `result.sync` (the
        # checkpoint's own sync), not at the top level; read both spellings so
        # a real checkpoint is never classified as ineligible.
        readiness = result.get("readiness") or (result.get("sync") or {}).get("readiness") or {}
        return "checkpoint_eligible" if readiness.get("save_ready") else "checkpoint_ineligible"
    if expected == "diagnostics":
        return "diagnostic_completion"
    if expected == "verification":
        return "verification" if result.get("success") is not False else "semantic_failure"
    return "operation_result"


def compact_result(code: int, envelope: Any, stderr: list[str]) -> dict[str, Any]:
    result = envelope.get("result") if isinstance(envelope, dict) else None
    error = envelope.get("error") if isinstance(envelope, dict) else None
    checkpoint = (result or {}).get("sync") if isinstance(result, dict) else None
    return {
        "version": (result or {}).get("version") if isinstance(result, dict) else None,
        "success": (result or {}).get("success") if isinstance(result, dict) else None,
        "diagnostics": ((result or {}).get("diagnostics")
                        or (checkpoint or {}).get("diagnostics")),
        "readiness": ((result or {}).get("readiness")
                      or (checkpoint or {}).get("readiness")),
        "document_progress": (result or {}).get("document_progress") if isinstance(result, dict) else None,
        "error": error,
        "stderr": stderr,
        "exit_status": code,
    }


def record(payload: dict[str, Any]) -> None:
    """Append to the existing durable log and timing directories."""
    # Ordinary probes are untracked development feedback (issue #248); both
    # records go to the ignored build-logs directory. Promoted evidence is
    # copied into docs/evidence by the task that owns it.
    log_dir = ROOT / "build-logs"
    timing_dir = ROOT / "build-logs"
    log_dir.mkdir(exist_ok=True)
    timing_dir.mkdir(exist_ok=True)
    commit = subprocess.run(
        ["git", "rev-parse", "--short=12", "HEAD"], cwd=ROOT, text=True, capture_output=True
    ).stdout.strip() or "unknown"
    stamp = f"{commit}-{now()}"
    (log_dir / f"{stamp}.json.log").write_text(json.dumps(payload, indent=2, sort_keys=True) + "\n")
    (timing_dir / f"{stamp}-beam.tsv").write_text(
        "operation\tclassification\twall_ms\texit_status\n"
        + f"{payload['operation']}\t{payload['classification']}\t{payload['wall_ms']}\t{payload['exit_status']}\n"
    )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-record", action="store_true", help="do not write evidence files")
    sub = parser.add_subparsers(dest="operation", required=True)
    for name in ("update", "sync", "refresh", "save", "close-save", "open-files", "status", "doctor", "version", "stats", "goals", "todo", "hover", "signature-help", "definition", "references", "document-symbols", "workspace-symbols", "run-at", "run-at-handle", "run-with", "run-with-linear", "release", "cancel"):
        p = sub.add_parser(name)
        p.add_argument("args", nargs="*")
    p = sub.add_parser("verify")
    p.add_argument("file")
    p.add_argument("--expect", default="diagnostics")
    args = parser.parse_args()

    expected = {
        "save": "checkpoint",
        "close-save": "checkpoint",
        "run-at": "run",
        "run-at-handle": "run",
        "run-with": "run",
        "run-with-linear": "run",
        "sync": "diagnostics",
        "refresh": "diagnostics",
    }.get(args.operation)

    start = dt.datetime.now(dt.timezone.utc)
    if args.operation == "verify":
        source_path = Path(args.file)
        if source_path.is_absolute() or ".." in source_path.parts or source_path.suffix != ".lean":
            print("beam-probe: expected a repository-relative .lean source path", file=sys.stderr)
            return 2
        if not (ROOT / source_path).is_file():
            print(f"beam-probe: no such source file: {source_path}", file=sys.stderr)
            return 2
        update_code, update_env, update_err = invoke(["update", str(source_path)])
        sync_code, sync_env, sync_err = invoke(["sync", str(source_path)])
        code = update_code or sync_code
        env = sync_env or update_env
        stderr = update_err + sync_err
        cmd = ["update+sync", str(source_path)]
    else:
        cmd = [args.operation, *args.args]
        code, env, stderr = invoke(cmd)
    wall_ms = round((dt.datetime.now(dt.timezone.utc) - start).total_seconds() * 1000, 3)

    payload = {
        "run": now(),
        "revision": subprocess.run(
            ["git", "rev-parse", "HEAD"], cwd=ROOT, text=True, capture_output=True
        ).stdout.strip(),
        "toolchain": (ROOT / "lean-toolchain").read_text().strip(),
        "host": os.uname().nodename,
        "command": "scripts/beam-loop.sh " + " ".join(cmd),
        "operation": args.operation,
        "classification": classify(code, env, expected),
        **compact_result(code, env, stderr),
        "wall_ms": wall_ms,
    }
    print(json.dumps(payload, indent=2, sort_keys=True))
    if not args.no_record:
        record(payload)
    return 0 if payload["classification"] not in (
        "transport_failure", "request_failure", "semantic_failure", "checkpoint_ineligible"
    ) else 1


if __name__ == "__main__":
    raise SystemExit(main())
