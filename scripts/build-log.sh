#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

LOG_DIR="${BUILD_LOG_DIR:-build-logs}"

if [ -z "${LEAN_ADMISSION_ACTIVE:-}" ]; then
  export LEAN_ADMISSION_BUDGET="${LEAN_BATCH_BUDGET:-60s}"
  exec "$(dirname "$0")/lean-admission.sh" "$0" "$@"
fi
COMMIT="$(git rev-parse --short=12 HEAD)"
START="$(date -u +%Y%m%dT%H%M%S.%NZ)"
PARENT_LOG="${BUILD_RUN_LOG:-}"
RUN_LOG="${PARENT_LOG:-$LOG_DIR/$COMMIT-$START.log}"
mkdir -p "$(dirname "$RUN_LOG")"
export BUILD_RUN_LOG="$RUN_LOG"
emit() {
  if [ -n "$PARENT_LOG" ]; then
    cat
  else
    tee -a "$RUN_LOG"
  fi
}

GENERIC=false
if [ "${1:-}" = "--log" ]; then
  GENERIC=true
  shift
fi
echo "build-log: durable log -> $RUN_LOG" | emit

STATUS=0
set +e
if [ "$GENERIC" = true ] && [ "$#" -eq 0 ]; then
  echo "build-log: --log requires a command" | emit >&2
  STATUS=2
elif [ "$GENERIC" = true ]; then
  "$@" 2>&1 | emit
  STATUS="${PIPESTATUS[0]}"
else
  lake build --no-ansi "$@" 2>&1 | emit
  STATUS="${PIPESTATUS[0]}"
fi
set -e
echo "build-log: exit status $STATUS" | emit
exit "$STATUS"
