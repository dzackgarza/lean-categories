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
    "$BEAM_BIN" --root "$root" doctor >/dev/null
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" serve "$@"
    ;;
  stop)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" stop "$@"
    ;;
  recover)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" recover "$@"
    ;;
  *)
    exec "$BEAM_BIN" --root "$root" --session-dir "$session_dir" "$cmd" "$@"
    ;;
esac
