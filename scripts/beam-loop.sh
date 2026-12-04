#!/usr/bin/env bash
# Pinned Lean Beam workflow for lean-categories (issue #248).
# This is a thin owner for the bundled lean-beam CLI: it resolves the toolchain
# pinned by this repository, runs doctor before serving, and delegates to the
# supported lean-beam command surface. It never edits source files and never
# runs a second compiler server.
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
  scripts/beam-loop.sh recover --generation ID
  scripts/beam-loop.sh <beam-subcommand> [args...]

Runs the toolchain-bundled lean-beam against this repository (or
BEAM_WORKSPACE_ROOT). Examples:
  scripts/beam-loop.sh doctor --json
  scripts/beam-loop.sh serve
  scripts/beam-loop.sh update LeanCategories/CategoryTheory/OneCat/Singleton.lean
  scripts/beam-loop.sh sync LeanCategories/CategoryTheory/OneCat/Singleton.lean
  scripts/beam-loop.sh run-at LeanCategories/CategoryTheory/OneCat/Singleton.lean 3 10 2 -- "rfl"
EOF
}

root="$(beam_env_absolute_root "${BEAM_WORKSPACE_ROOT:-$PWD}")"
session_dir="${BEAM_SESSION_DIR:-$root/.beam}"
common_dir="$(git -C "$root" rev-parse --path-format=absolute --git-common-dir 2>/dev/null || echo "$root/.git")"
lock_dir="$common_dir/.tmp"
mkdir -p "$lock_dir"
lock="$lock_dir/lean.lock"
cmd="${1:-}"
if [ -z "$cmd" ] || [ "$cmd" = "-h" ] || [ "$cmd" = "--help" ]; then
  usage
  exit 0
fi
shift || true

case "$cmd" in
  doctor)
    exec "$BEAM_BIN" --root "$root" doctor "$@"
    ;;
  status)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" status "$@"
    ;;
  serve)
    # A resident Beam producer owns the Lean admission lock for its lifetime
    # (E10 / LC-248-D01): no external Lake/Lean build may overlap it.
    "$BEAM_BIN" --root "$root" doctor >/dev/null
    exec flock "$lock" "$BEAM_BIN" --root "$root" --session-dir "$session_dir" serve "$@"
    ;;
  stop)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" stop "$@"
    ;;
  recover)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" recover "$@"
    ;;
  check)
    # Focused diagnostic for one file. If a Beam session is already running,
    # use it (preserving warm state). Otherwise start a temporary owner under
    # the admission lock, update+sync, print JSON, and stop it.
    file="${1:?check requires a repository-relative .lean source path}"
    case "$file" in /*|*..*) echo "beam check: expected a repository-relative .lean source path" >&2; exit 2 ;; *.lean) ;; *) echo "beam check: expected one .lean source path" >&2; exit 2 ;; esac
    state=$("$BEAM_BIN" --root "$root" --session-dir "$session_dir" status 2>/dev/null | python3 -c 'import sys,json; print(json.load(sys.stdin).get("result",{}).get("state",""))' 2>/dev/null || true)
    if [ "$state" = "running" ]; then
      "$BEAM_BIN" --root "$root" --session-dir "$session_dir" update "$file" >/dev/null
      exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" sync "$file"
    fi
    "$BEAM_BIN" --root "$root" doctor >/dev/null
    exec flock "$lock" bash -c '
      set -euo pipefail
      beam="$1"; root="$2"; session="$3"; file="$4"
      "$beam" --root "$root" --session-dir "$session" serve >/tmp/lean-beam-serve-$$.log 2>&1 &
      pid=$!
      cleanup() { "$beam" --root "$root" --session-dir "$session" stop >/dev/null 2>&1 || true; wait "$pid" 2>/dev/null || true; }
      trap cleanup EXIT
      for i in $(seq 1 50); do
        state=$("$beam" --root "$root" --session-dir "$session" status 2>/dev/null | python3 -c "import sys,json; print(json.load(sys.stdin).get(\"result\",{}).get(\"state\",\"\"))" 2>/dev/null || true)
        [ "$state" = "running" ] && break
        sleep 0.2
      done
      "$beam" --root "$root" --session-dir "$session" update "$file" >/dev/null
      exec "$beam" --root "$root" --session-dir "$session" sync "$file"
    ' _ "$BEAM_BIN" "$root" "$session_dir" "$file"
    ;;
  *)
    # Client commands talk to the running Beam server; they do not start a
    # separate Lean compiler process, so they do not take the admission lock.
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" "$cmd" "$@"
    ;;
esac
