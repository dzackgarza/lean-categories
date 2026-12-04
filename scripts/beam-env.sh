#!/usr/bin/env bash
# Shared environment for the pinned Lean Beam/Lake feedback loop (issue #248).
# Every caller resolves the exact toolchain pinned by this repository; a missing
# toolchain is an error. No ambient `lean`, `lake`, or `beam` executable is used.
set -euo pipefail

beam_env_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
# A host LEAN_PATH/LEAN_SRC_PATH makes Beam's import-basis check see duplicate
# and trace-less roots; Lake computes the pinned workspace paths itself
# (lean-categories#248, scripts/lean-admission.sh does the same for batches).
unset LEAN_PATH LEAN_SRC_PATH
beam_env_bin="$(BEAM_ENV_ROOT="$beam_env_root" bash "$beam_env_root/scripts/lean-toolchain-bin.sh")"
export PATH="$beam_env_bin:$PATH"
export BEAM_BIN="$beam_env_bin/lean-beam"
export BEAM_MCP_BIN="$beam_env_bin/lean-beam-mcp"
export TMPDIR="${TMPDIR:-$beam_env_root/.tmp}"
export BEAM_WORKSPACE_ROOT="${BEAM_WORKSPACE_ROOT:-$beam_env_root}"
mkdir -p "$TMPDIR"

beam_env_absolute_root() {
  local root="${1:-$PWD}"
  if [ ! -d "$root" ]; then
    echo "beam-env: workspace root is not a directory: $root" >&2
    return 1
  fi
  (cd "$root" && pwd -P)
}
