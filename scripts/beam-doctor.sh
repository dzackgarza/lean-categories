#!/usr/bin/env bash
# Doctor for the pinned Lean Beam/Lake feedback loop (issue #248).
# Reports pinned toolchain, shared build store, basic resources, and Beam readiness.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/beam-env.sh

echo "doctor: root=$beam_env_root"
echo "doctor: toolchain=$(tr -d '\n' < lean-toolchain)"
echo "doctor: lean=$(command -v lean)"
echo "doctor: lake=$(command -v lake)"
echo "doctor: lean-beam=$(command -v lean-beam)"
echo "doctor: lean-beam-mcp=$(command -v lean-beam-mcp)"

store="${MATHLIB_BUILD_STORE:-$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null || echo .lake)/lake-build-store}"
if [ -d "$store" ]; then
  echo "doctor: shared_store=$store"
else
  echo "doctor: shared_store=$store (missing; run just cache)"
fi

if [ -f /opt/lean-image.json ]; then
  echo "doctor: shared_image=$(tr -d '\n' < /opt/lean-image.json)"
else
  echo "doctor: shared_image=absent (no /opt/lean-image.json)"
fi
echo "doctor: memory_available_mb=$(free -m | awk '/^Mem:/ {print $7}')"
echo "doctor: disk_available=$(df -h . | awk 'NR==2 {print $4}')"
if pgrep -a -x 'lean|lake|beam-daemon' >/dev/null 2>&1; then
  echo "doctor: warning=existing lean/lake/beam-daemon process detected"
  pgrep -a -x 'lean|lake|beam-daemon' || true
else
  echo "doctor: lean_processes=none"
fi
lock="${LEAN_ADMISSION_LOCK_FILE:-/tmp/ai-review-ci-heavy-gate/slot-1.lock}"
mkdir -p "$(dirname "$lock")"
if [ -f "$lock" ]; then
  if flock -n "$lock" true 2>/dev/null; then
    echo "doctor: admission_lock=free ($lock)"
  else
    echo "doctor: admission_lock=held ($lock)"
  fi
else
  echo "doctor: admission_lock=absent ($lock)"
fi

exec "$BEAM_BIN" --root "$(beam_env_absolute_root "${BEAM_WORKSPACE_ROOT:-$PWD}")" doctor "$@"
