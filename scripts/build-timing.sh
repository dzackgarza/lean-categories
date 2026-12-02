#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

DIR="${BUILD_TIMING_DIR:-build-timings}"
LOG_DIR="${BUILD_LOG_DIR:-build-logs}"
COMMIT="$(git rev-parse --short=12 HEAD 2>/dev/null || echo unknown)"
START="$(date -u +%Y%m%dT%H%M%SZ)"
RUN_LOG="$LOG_DIR/$COMMIT-$START.log"
mkdir -p "$LOG_DIR"
echo "build-timing: commit $COMMIT, started $START UTC; durable log -> $RUN_LOG" | tee "$RUN_LOG"

if [ "${1:-}" = "--log" ]; then
  shift
  if [ "$#" -eq 0 ]; then
    echo "build-timing: --log requires a command" >&2
    exit 2
  fi
  set +e
  "$@" 2>&1 | tee -a "$RUN_LOG"
  STATUS="${PIPESTATUS[0]}"
  set -e
else
  LOG="$DIR/$COMMIT-$START.log"
  TSV="$DIR/$COMMIT-$START.tsv"
  mkdir -p "$DIR"
  echo "build-timing: report -> $LOG" | tee -a "$RUN_LOG"
  set +e
  lake build --no-ansi "$@" 2>&1 | tee -a "$RUN_LOG" "$LOG"
  STATUS="${PIPESTATUS[0]}"
  set -e
  {
    printf 'verb\tcaption\tseconds\n'
    sed -nE 's/^.*\[[0-9]+\/[0-9]+\] (Built|Ran) ([^ ]+) \(([0-9]+(\.[0-9]+)?)(ms|s)\)[[:space:]]*$/\1\t\2\t\3\t\5/p' "$LOG" |
      awk -F'\t' -v OFS='\t' '$4 == "ms" { printf "%s\t%s\t%.3f\n", $1, $2, $3 / 1000; next }
        { printf "%s\t%s\t%.3f\n", $1, $2, $3 }'
  } >"$TSV"
  JOBS="$(($(wc -l <"$TSV") - 1))"
  echo "build-timing: $JOBS timed module jobs -> $TSV" | tee -a "$RUN_LOG"
fi

echo "build-timing: exit status $STATUS" | tee -a "$RUN_LOG"
exit "$STATUS"
