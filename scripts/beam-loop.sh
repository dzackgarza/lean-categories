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
    exec flock "$lock" bash -c '
      "$1" --root "$2" doctor >/dev/null
      exec "$1" --root "$2" --session-dir "$3" serve "${@:4}"
    ' _ "$BEAM_BIN" "$root" "$session_dir" "$@"
    ;;
  stop)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" stop "$@"
    ;;
  recover)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" recover "$@"
    ;;
  *)
    # Client commands talk to the running Beam server; they do not start a
    # separate Lean compiler process, so they do not take the admission lock.
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" "$cmd" "$@"
    ;;
esac
