#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

DIR="${BUILD_TIMING_DIR:-build-timings}"
LOG_DIR="${BUILD_LOG_DIR:-build-logs}"

# Standalone timing invocations also cross the shared admission boundary. Calls already inside
# an admitted workflow keep that group's existing lock and budget instead of acquiring it twice.
if [ -z "${LEAN_ADMISSION_ACTIVE:-}" ]; then
  export LEAN_ADMISSION_BUDGET="${LEAN_BATCH_BUDGET:-60s}"
  exec "$(dirname "$0")/lean-admission.sh" "$0" "$@"
fi
COMMIT="$(git rev-parse --short=12 HEAD 2>/dev/null || echo unknown)"
REVISION="$(git rev-parse HEAD 2>/dev/null || echo unknown)"
START="$(date -u +%Y%m%dT%H%M%S.%NZ)"
PARENT_LOG="${BUILD_RUN_LOG:-}"
RUN_LOG="${PARENT_LOG:-$LOG_DIR/$COMMIT-$START.log}"
LOG="$DIR/$COMMIT-$START.log"
TSV="$DIR/$COMMIT-$START.tsv"
mkdir -p "$(dirname "$RUN_LOG")" "$DIR"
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
INPUT="${BUILD_TIMING_INPUT:-}"
if [ -z "$INPUT" ]; then
  INPUT="$*"
fi
if [ -z "$INPUT" ]; then
  INPUT="<Lake default target>"
fi
TOOLCHAIN="$(tr -d '\n' < lean-toolchain)"
HOST="$(hostname)"
MATHLIB_REV="$(python3 - <<'PY'
import json
with open("lake-manifest.json") as manifest:
    packages = json.load(manifest)["packages"]
print(next(package["rev"] for package in packages if package["name"] == "mathlib"))
PY
)"
write_metadata() {
  printf 'run: %s\n' "$COMMIT-$START"
  printf 'revision: %s\n' "$REVISION"
  printf 'toolchain: %s\n' "$TOOLCHAIN"
  printf 'host: %s\n' "$HOST"
  printf 'mathlib_revision: %s\n' "$MATHLIB_REV"
  printf 'input: %s\n' "$INPUT"
}
if [ -z "$PARENT_LOG" ]; then
  write_metadata | emit
fi
write_metadata >"$LOG"
echo "build-timing: durable log -> $RUN_LOG" | emit
echo "build-timing: timing log -> $LOG" | emit

STATUS=0
set +e
if [ "$GENERIC" = true ] && [ "$#" -eq 0 ]; then
  echo "build-timing: --log requires a command" | emit >&2
  STATUS=2
elif [ "$GENERIC" = true ]; then
  if [ -n "$PARENT_LOG" ]; then
    "$@" 2>&1
    STATUS=$?
  else
    "$@" 2>&1 | tee -a "$RUN_LOG" "$LOG"
    STATUS="${PIPESTATUS[0]}"
  fi
elif [ -n "$PARENT_LOG" ]; then
  lake build --no-ansi "$@" 2>&1 | tee -a "$LOG"
  STATUS="${PIPESTATUS[0]}"
else
  lake build --no-ansi "$@" 2>&1 | tee -a "$RUN_LOG" "$LOG"
  STATUS="${PIPESTATUS[0]}"
fi
set -e
{
  printf 'verb\tcaption\tseconds\n'
  sed -nE 's/^.*\[[0-9]+\/[0-9]+\] (Built|Ran) ([^ ]+) \(([0-9]+(\.[0-9]+)?)(ms|s)\)[[:space:]]*$/\1\t\2\t\3\t\5/p' "$LOG" |
    awk -F'\t' -v OFS='\t' '$4 == "ms" { printf "%s\t%s\t%.3f\n", $1, $2, $3 / 1000; next }
      { printf "%s\t%s\t%.3f\n", $1, $2, $3 }'
} >"$TSV"
JOBS="$(($(wc -l <"$TSV") - 1))"
echo "build-timing: $JOBS timed module jobs -> $TSV" | emit
echo "build-timing: exit status $STATUS" | emit
echo "build-timing: exit status $STATUS" >>"$LOG"
exit "$STATUS"
