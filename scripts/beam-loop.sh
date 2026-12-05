#!/usr/bin/env bash
# Pinned Lean Beam workflow for lean-categories (issue #248).
# This is a thin owner for the bundled lean-beam CLI: it resolves the toolchain
# pinned by this repository, runs doctor before serving, and delegates to the
# supported lean-beam command surface. It never edits source files and never
# runs a second compiler server.
#
# Admission (constitution E10, LC-248-D01/E02): every producer -- a resident
# Beam session, the one-shot check below, `just loop`, `just test-file` and the
# batch gates -- takes the same machine-wide Lean admission slot, so separate
# worktrees and agent sessions share one boundary. `scripts/lean-admission.sh`
# includes lock wait in the total budget and records entry/acquisition/completion.
# `flock --close` keeps the lock with the flock parent instead of an inherited
# descriptor, so a server that outlives a wrapper can never strand the lock.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/beam-env.sh

usage() {
  cat <<'EOF'
Usage:
  scripts/beam-loop.sh doctor [--json]
  scripts/beam-loop.sh status
  scripts/beam-loop.sh serve
  scripts/beam-loop.sh stop
  scripts/beam-loop.sh check FILE
  scripts/beam-loop.sh recover --generation ID
  scripts/beam-loop.sh <beam-subcommand> [args...]

Runs the toolchain-bundled lean-beam against this repository (or
BEAM_WORKSPACE_ROOT). Examples:
  scripts/beam-loop.sh doctor --json
  scripts/beam-loop.sh serve
  scripts/beam-loop.sh check LeanCategories/Foundation/Cardinality.lean
  scripts/beam-loop.sh run-at LeanCategories/Foundation/Cardinality.lean 3 10 2 -- "rfl"

`check` is bounded by BEAM_CHECK_TIMEOUT (default 60s) from entry through
server start, update, sync and stop. It prints the versioned sync JSON and
exits 1 when the file has blocking errors.
EOF
}

root="$(beam_env_absolute_root "${BEAM_WORKSPACE_ROOT:-$PWD}")"
session_dir="${BEAM_SESSION_DIR:-$root/.beam}"
lock="${LEAN_ADMISSION_LOCK_FILE:-/tmp/ai-review-ci-heavy-gate/slot-1.lock}"
mkdir -p "$(dirname "$lock")"
cmd="${1:-}"
if [ -z "$cmd" ] || [ "$cmd" = "-h" ] || [ "$cmd" = "--help" ]; then
  usage
  exit 0
fi
shift || true

beam_session_state() {
  "$BEAM_BIN" --root "$root" --session-dir "$session_dir" status 2>/dev/null \
    | python3 -c 'import json,sys; print(json.load(sys.stdin).get("result",{}).get("state",""))' 2>/dev/null || true
}

beam_session_generation() {
  "$BEAM_BIN" --root "$root" --session-dir "$session_dir" status 2>/dev/null \
    | python3 -c 'import json,sys; print(json.load(sys.stdin).get("result",{}).get("generation",""))' 2>/dev/null || true
}

# A killed owner leaves a quarantined generation. Recover only after proving no
# daemon owns this root any more (the upstream recovery precondition), and
# report recovery as a tooling event, never as mathematical failure.
beam_recover_stale() {
  local state generation
  state="$(beam_session_state)"
  [ "$state" = "recoveryRequired" ] || return 0
  if pgrep -f "beam-daemon --root $root" >/dev/null 2>&1; then
    echo "beam: session requires recovery but a daemon still owns $root; stop the owner first" >&2
    exit 3
  fi
  generation="$(beam_session_generation)"
  [ -n "$generation" ] || { echo "beam: recovery required but no generation recorded" >&2; exit 3; }
  echo "beam: recovering stale session generation $generation" >&2
  "$BEAM_BIN" --root "$root" --session-dir "$session_dir" recover --generation "$generation" >/dev/null
}

# Print the diagnostics written to stdout as a JSON object and return 1 when
# the sync reports blocking errors. A missing or malformed envelope is a
# transport failure, never a silent success.
beam_report_sync() {
  python3 -c '
import json, sys
raw = sys.stdin.read()
try:
    envelope = json.loads(raw)
except json.JSONDecodeError:
    print(json.dumps({"ok": False, "error": "malformed sync output", "raw": raw}))
    sys.exit(3)
result = envelope.get("result") or {}
diagnostics = result.get("diagnostics") or {}
counts = diagnostics.get("counts") or {}
errors = counts.get("error", 0)
print(json.dumps(envelope, sort_keys=True))
sys.exit(1 if errors else 0)
'
}

case "$cmd" in
  doctor)
    exec "$BEAM_BIN" --root "$root" doctor "$@"
    ;;
  status)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" status "$@"
    ;;
  serve)
    # A resident Beam producer owns the Lean admission lock for its lifetime
    # (E10 / LC-248-D01): no external Lake/Lean build may overlap it. Startup
    # uses the same bounded admission identity as every other producer; once
    # acquired, the server inherits the descriptor and keeps the lock until it
    # stops, so killing a wrapper cannot release it early.
    "$BEAM_BIN" --root "$root" doctor >/dev/null
    beam_recover_stale
    wait_budget="${BEAM_SERVE_WAIT:-60s}"
    wait_ms="$(python3 "$beam_env_root/scripts/duration-ms.py" "$wait_budget")" || exit 2
    entry_ms=$(awk '{printf "%.0f\n", $1 * 1000}' /proc/uptime)
    serve_log="${LEAN_ADMISSION_RECORD:-$beam_env_root/build-timings/$(git -C "$beam_env_root" rev-parse --short=12 HEAD 2>/dev/null || echo unknown)-$(date -u +%Y%m%dT%H%M%S.%NZ).serve.admission.log}"
    mkdir -p "$(dirname "$serve_log")"
    {
      printf 'beam-serve: entry_utc=%s entry_ms=%s wait_budget_ms=%s lock=%s\n' \
        "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$entry_ms" "$wait_ms" "$lock"
    } | tee -a "$serve_log" >&2
    exec {FD}<>"$lock"
    set +e
    flock -w "$(printf '%d.%03d' "$((wait_ms / 1000))" "$((wait_ms % 1000))")" -E 124 "$FD"
    status=$?
    set -e
    acquired_ms=$(awk '{printf "%.0f\n", $1 * 1000}' /proc/uptime)
    if [ "$status" -eq 124 ]; then
      printf 'beam-serve: admission_timed_out ms=%s status=124\nbeam-serve: producer_was_not_started=true\n' "$acquired_ms" \
        | tee -a "$serve_log" >&2
      exit 124
    fi
    if [ "$status" -ne 0 ]; then
      printf 'beam-serve: lock_error status=%s\n' "$status" | tee -a "$serve_log" >&2
      exit "$status"
    fi
    token="serve-$$-$acquired_ms"
    printf '%s %s\n' "$$" "$token" > "$lock.owner"
    export LEAN_ADMISSION_ACTIVE="$lock" LEAN_ADMISSION_TOKEN="$token"
    printf 'beam-serve: acquired_ms=%s wait_ms=%s\n' "$acquired_ms" "$((acquired_ms - entry_ms))" \
      | tee -a "$serve_log" >&2
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" serve "$@"
    ;;
  stop)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" stop "$@"
    ;;
  recover)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" recover "$@"
    ;;
  check)
    [ "$#" -eq 1 ] || { echo "beam check: expected exactly one .lean source path" >&2; exit 2; }
    file="$1"
    [ -n "$file" ] || { echo "beam check: expected one .lean source path" >&2; exit 2; }
    case "$file" in /*|*..*) echo "beam check: expected a repository-relative Lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "beam check: expected one .lean source path" >&2; exit 2 ;; esac
    [ -f "$root/$file" ] || { echo "beam check: no such Lean source file: $file" >&2; exit 2; }
    [ -s "$root/$file" ] || { echo "beam check: an empty source file selects no elaboration case" >&2; exit 2; }
    python3 "$beam_env_root/scripts/lean-source-has-content.py" "$root/$file" || {
      echo "beam check: an empty or comment-only source file selects no elaboration case" >&2; exit 2
    }
    budget="${BEAM_CHECK_TIMEOUT:-60s}"
    check_entry_ms=$(awk '{printf "%.0f\n", $1 * 1000}' /proc/uptime)
    if [ "$(beam_session_state)" = "running" ]; then
      # Warm resident session: use it, preserving elaborated state. The same
      # entry-to-exit budget still bounds update and sync on this path.
      set +e
      timeout --signal=TERM --kill-after=5s "$budget" bash -c '
        set -euo pipefail
        beam="$1"; root="$2"; session="$3"; file="$4"
        "$beam" --root "$root" --session-dir "$session" update "$file" >/dev/null
        "$beam" --root "$root" --session-dir "$session" sync "$file"
      ' _ "$BEAM_BIN" "$root" "$session_dir" "$file" | beam_report_sync
      rcs=("${PIPESTATUS[@]}")
      set -e
      rc="${rcs[0]:-0}"
      [ "$rc" -eq 0 ] && rc="${rcs[1]:-0}"
      echo "beam check: exit=$rc elapsed_ms=$(( $(awk '{printf "%.0f", $1 * 1000}' /proc/uptime) - check_entry_ms ))" >&2
      exit "$rc"
    fi
    "$BEAM_BIN" --root "$root" doctor >/dev/null
    beam_recover_stale
    start_ms="$check_entry_ms"
    log="$TMPDIR/beam-check.$$.log"
    set +e
    LEAN_ADMISSION_ENTRY_MS="$check_entry_ms" LEAN_ADMISSION_BUDGET="$budget" "$beam_env_root/scripts/lean-admission.sh" bash -c '
      set -euo pipefail
      beam="$1"; root="$2"; session="$3"; file="$4"; log="$5"
      stop_server() {
        "$beam" --root "$root" --session-dir "$session" stop >/dev/null 2>&1 || true
        for _ in $(seq 1 50); do kill -0 "$pid" 2>/dev/null || break; sleep 0.1; done
        kill "$pid" 2>/dev/null || true
        wait "$pid" 2>/dev/null || true
      }
      "$beam" --root "$root" --session-dir "$session" serve >"$log" 2>&1 &
      pid=$!
      trap stop_server EXIT
      for _ in $(seq 1 600); do
        [ "$(  "$beam" --root "$root" --session-dir "$session" status 2>/dev/null \
              | python3 -c "import json,sys; print(json.load(sys.stdin).get(\"result\",{}).get(\"state\",\"\"))" 2>/dev/null || true)" = running ] && break
        kill -0 "$pid" 2>/dev/null || { echo "beam check: server exited before becoming ready; log=$log" >&2; cat "$log" >&2; exit 3; }
        sleep 0.1
      done
      "$beam" --root "$root" --session-dir "$session" update "$file" >/dev/null
      "$beam" --root "$root" --session-dir "$session" sync "$file"
    ' _ "$BEAM_BIN" "$root" "$session_dir" "$file" "$log" | beam_report_sync
    producer_rcs=("${PIPESTATUS[@]}")
    set -e
    rc="${producer_rcs[0]:-0}"
    if [ "$rc" -eq 0 ]; then rc="${producer_rcs[1]:-0}"; fi
    end_ms=$(awk '{printf "%.0f\n", $1 * 1000}' /proc/uptime)
    elapsed_ms=$(( end_ms - start_ms ))
    if [ "$rc" -eq 124 ]; then
      echo "beam check: timed out after ${budget} (elapsed_ms=${elapsed_ms}, log=$log)" >&2
    fi
    echo "beam check: exit=$rc elapsed_ms=${elapsed_ms}" >&2
    exit "$rc"
    ;;
  run-at|run-at-handle|run-with)
    # Client commands talk to the running Beam server; they do not start a
    # separate Lean compiler process, so they do not take the admission lock.
    # A Lean-level speculation failure is reported inside an ok envelope with
    # `success: false` and the CLI exits 0; surface it as a nonzero status so a
    # caller cannot mistake it for success.
    out="$TMPDIR/beam-$cmd.$$.json"
    set +e
    "$BEAM_BIN" --root "$root" --session-dir "$session_dir" "$cmd" "$@" >"$out"
    status=$?
    set -e
    cat "$out"
    if [ "$status" -eq 0 ]; then
      if ! python3 - "$out" <<'PY'
import json, sys
try:
    data = json.load(open(sys.argv[1]))
except Exception:
    sys.exit(0)
sys.exit(1 if data.get("result", {}).get("success") is False else 0)
PY
      then
        status=1
      fi
    fi
    exit "$status"
    ;;
  *)
    # Client commands talk to the running Beam server; they do not start a
    # separate Lean compiler process, so they do not take the admission lock.
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" "$cmd" "$@"
    ;;
esac
