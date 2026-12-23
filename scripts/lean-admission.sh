#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

unset LEAN_PATH LEAN_SRC_PATH

lock_held() { ! flock -n "$1" true 2>/dev/null; }
is_ancestor() {
  # True when pid $1 is this process or one of its ancestors. A recorded pid
  # that is dead or foreign is a stale record, not proof of group ownership.
  local target="$1" current="$$" parent
  [ -n "$target" ] || return 1
  while [ "$current" -gt 1 ] 2>/dev/null; do
    [ "$current" = "$target" ] && return 0
    parent="$(awk '/^PPid:/{print $2}' "/proc/$current/status" 2>/dev/null)" || return 1
    [ -n "$parent" ] && [ "$parent" != "$current" ] || return 1
    current="$parent"
  done
  [ "$current" = "$target" ]
}

# A nested helper (build-timing, cache preparation) asks whether it is inside a
# verified producer group. A nonempty marker alone is not proof: the token must
# match the owner record and the lock must still be held, or a shared heavy gate
# must be recorded in the Lean slot itself.
if [ "${1:-}" = "--verify-group" ]; then
  lock="${LEAN_ADMISSION_LOCK_FILE:-/tmp/ai-review-ci-heavy-gate/slot-1.lock}"
  if [ -n "${LEAN_ADMISSION_TOKEN:-}" ] && [ -f "$lock.owner" ] && lock_held "$lock"; then
    read -r owner_pid owner_token < "$lock.owner" || true
    if [ "$owner_token" = "$LEAN_ADMISSION_TOKEN" ] && is_ancestor "$owner_pid"; then
      exit 0
    fi
  fi
  if [ -n "${AI_REVIEW_CI_HEAVY_GATE_HELD:-}" ] && lock_held "$lock"; then
    slot_dir="${AI_REVIEW_CI_HEAVY_GATE_LOCK_DIR:-/tmp/ai-review-ci-heavy-gate}"
    for candidate in "$slot_dir"/slot-*.lock; do
      [ -f "$candidate" ] || continue
      if [ "$candidate" = "$lock" ] \
         && head -n 1 "$candidate" 2>/dev/null | grep -q "^pid ${AI_REVIEW_CI_HEAVY_GATE_HELD} " \
         && is_ancestor "$AI_REVIEW_CI_HEAVY_GATE_HELD"; then
        exit 0
      fi
    done
  fi
  exit 1
fi

if [ "$#" -eq 0 ]; then
  echo "lean-admission: a producer command is required" >&2
  exit 2
fi

# Durations and the entry-to-completion budget need a clock that cannot step
# backwards. This host's wall clock (`date +%s%3N`) does: it was observed
# jumping back ~600ms mid-run, which produced a negative recorded lock wait
# (`wait_ms=-611`) and could hand a producer budget it did not have. `/proc/uptime`
# is monotonic and cheap; its 10ms resolution is well below every budget here.
clock_ms() { awk '{printf "%.0f\n", $1 * 1000}' /proc/uptime; }
lock_ms() { printf '%d.%03d' "$(($1 / 1000))" "$(($1 % 1000))"; }
command_json() { printf '%q ' "$@"; }

BUDGET="${LEAN_ADMISSION_BUDGET:-${LEAN_TEST_TIMEOUT:-60s}}"
BUDGET_MS="$(python3 "$(dirname "$0")/duration-ms.py" "$BUDGET")" || exit "$?"

# Ordinary producers -- a focused check, a resident session, an audit or an ordinary
# `lake build` -- get one ten-minute entry-to-completion allowance. A longer allowance
# is a delivery/CI boundary, which must say so explicitly; it is never the default and
# never a way to keep an edit-loop producer waiting. This is the caller policy that
# issue #248's review found violated by the 1,800,000 ms axiom-audit and 7,200,000 ms
# ordinary-build allowances.
MAX_BUDGET_MS="${LEAN_ADMISSION_MAX_BUDGET_MS:-600000}"
BOUNDARY="${LEAN_ADMISSION_BOUNDARY:-ordinary}"
if [ "$BUDGET_MS" -gt "$MAX_BUDGET_MS" ] && [ "$BOUNDARY" != "delivery" ]; then
  echo "lean-admission: refusing budget_ms=${BUDGET_MS}: the ${BOUNDARY} caller limit is ${MAX_BUDGET_MS} ms entry-to-completion; only an explicit delivery/CI boundary may request more" >&2
  # 3 is the policy-refusal status, distinct from 2 (usage) and 124 (expiry).
  exit 3
fi

# A recipe that must do work before admission (stop a resident Beam owner,
# for example) passes the real entry instant here so the declared budget covers
# that work as well as lock wait and producer completion.
ENTRY_MS="${LEAN_ADMISSION_ENTRY_MS:-$(clock_ms)}"
NOW_MS="$(clock_ms)"
if [ "$ENTRY_MS" -gt "$NOW_MS" ] 2>/dev/null; then
  echo "lean-admission: LEAN_ADMISSION_ENTRY_MS is in the future: $ENTRY_MS > $NOW_MS" >&2
  exit 2
fi
LOCK_FILE="${LEAN_ADMISSION_LOCK_FILE:-/tmp/ai-review-ci-heavy-gate/slot-1.lock}"
if [ "${LEAN_ADMISSION_ACTIVE:-}" = "$LOCK_FILE" ]; then
  # The marker is exported into every producer's environment. It only means
  # "inside this group" while the exported token matches the owner record and
  # the lock is still held; a stale or forged marker must not skip the lock.
  owner_pid=""; owner_token=""
  [ -f "$LOCK_FILE.owner" ] && read -r owner_pid owner_token < "$LOCK_FILE.owner" || true
  if [ -n "${LEAN_ADMISSION_TOKEN:-}" ] && [ "$owner_token" = "$LEAN_ADMISSION_TOKEN" ] \
     && is_ancestor "$owner_pid" && lock_held "$LOCK_FILE"; then
    exec "$@"
  fi
  echo "lean-admission: LEAN_ADMISSION_ACTIVE is set but does not own the held admission lock; refusing a stale marker" >&2
  exit 2
fi

LOG="${LEAN_ADMISSION_RECORD:-}"
if [ -z "$LOG" ]; then
  DIR="${BUILD_TIMING_DIR:-build-timings}"
  mkdir -p "$DIR"
  SHA="$(git rev-parse --short=12 HEAD 2>/dev/null || echo unknown)"
  START="$(date -u +%Y%m%dT%H%M%S.%NZ)"
  LOG="$DIR/$SHA-$START.admission.log"
fi
mkdir -p "$(dirname "$LOG")" "$(dirname "$LOCK_FILE")"

# A shared ai-review-ci heavy gate that sourced heavy-gate-lock.sh exports its
# holder pid but not which slot it took. Reuse it only when the pid is recorded
# in the Lean slot's own file; a JOBS=2 parent may hold another slot while an
# unrelated gate holds slot-1, and treating any marker as inherited would admit
# a Lean producer beside that holder. Otherwise acquire the Lean slot normally.
if [ -n "${AI_REVIEW_CI_HEAVY_GATE_HELD:-}" ]; then
  slot_dir="${AI_REVIEW_CI_HEAVY_GATE_LOCK_DIR:-/tmp/ai-review-ci-heavy-gate}"
  parent_slot=""
  for candidate in "$slot_dir"/slot-*.lock; do
    [ -f "$candidate" ] || continue
    if head -n 1 "$candidate" 2>/dev/null | grep -q "^pid ${AI_REVIEW_CI_HEAVY_GATE_HELD} "; then
      parent_slot="$candidate"
      break
    fi
  done
  if [ -z "$parent_slot" ]; then
    echo "lean-admission: AI_REVIEW_CI_HEAVY_GATE_HELD=${AI_REVIEW_CI_HEAVY_GATE_HELD} is not recorded in any slot under ${slot_dir}; refusing to assume the Lean slot" >&2
    exit 2
  fi
  if [ "$parent_slot" = "$LOCK_FILE" ] && lock_held "$LOCK_FILE" \
     && is_ancestor "$AI_REVIEW_CI_HEAVY_GATE_HELD"; then
    export LEAN_ADMISSION_ACTIVE="$LOCK_FILE"
    export LEAN_ADMISSION_ENTRY_MS="$ENTRY_MS"
    export LEAN_ADMISSION_BUDGET_MS="$BUDGET_MS"
    REMAINING_MS=$(( ENTRY_MS + BUDGET_MS - $(clock_ms) ))
    if [ "$REMAINING_MS" -le 0 ]; then
      printf 'lean-admission: inherited_group_budget_expired remaining_ms=%s\n' "$REMAINING_MS" | tee -a "$LOG" >&2
      exit 124
    fi
    printf 'lean-admission: inherited_heavy_gate_pid=%s lock=%s\n' \
      "$AI_REVIEW_CI_HEAVY_GATE_HELD" "$LOCK_FILE" | tee -a "$LOG" >&2
    printf 'lean-admission: acquired_ms=%s wait_ms=0 remaining_ms=%s\n' \
      "$(clock_ms)" "$REMAINING_MS" | tee -a "$LOG" >&2
    set +e
    timeout --signal=TERM --kill-after=5s "$(lock_ms "$REMAINING_MS")" "$@"
    STATUS=$?
    set -e
    printf 'lean-admission: finished_ms=%s elapsed_ms=%s status=%s\n' \
      "$(clock_ms)" "$(( $(clock_ms) - ENTRY_MS ))" "$STATUS" | tee -a "$LOG" >&2
    exit "$STATUS"
  fi
  printf 'lean-admission: parent_heavy_gate_pid=%s holds %s, not the Lean slot %s; acquiring the Lean slot\n' \
    "$AI_REVIEW_CI_HEAVY_GATE_HELD" "$parent_slot" "$LOCK_FILE" | tee -a "$LOG" >&2
fi

export LEAN_ADMISSION_ACTIVE="$LOCK_FILE"
export LEAN_ADMISSION_ENTRY_MS="$ENTRY_MS"
export LEAN_ADMISSION_BUDGET_MS="$BUDGET_MS"
printf 'lean-admission: entry_utc=%s entry_ms=%s budget_ms=%s lock=%s command=%s\n' \
  "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$ENTRY_MS" "$BUDGET_MS" "$LOCK_FILE" "$(command_json "$@")" \
  | tee -a "$LOG" >&2

if [ "$(clock_ms)" -gt "$((ENTRY_MS + BUDGET_MS))" ]; then
  echo "lean-admission: budget expired before admission" >&2
  exit 124
fi

if [ -n "${LEAN_ADMISSION_NESTED:-}" ]; then
  echo "lean-admission: nested coordination is not supported; use an active producer group" >&2
  exit 2
fi

exec {FD}<>"$LOCK_FILE"
WAIT_MS=$((ENTRY_MS + BUDGET_MS - $(clock_ms)))
if [ "$WAIT_MS" -lt 0 ]; then
  WAIT_MS=0
fi
set +e
flock -w "$(lock_ms "$WAIT_MS")" -E 124 "$FD"
STATUS=$?
set -e
ACQUIRED_MS="$(clock_ms)"
WAITED_MS=$((ACQUIRED_MS - ENTRY_MS))
if [ "$WAITED_MS" -lt 0 ]; then
  echo "lean-admission: clock_went_backwards entry_ms=$ENTRY_MS acquired_ms=$ACQUIRED_MS" >&2
  WAITED_MS=0
fi
if [ "$STATUS" -eq 124 ]; then
  printf 'lean-admission: admission_timed_out ms=%s status=%s\n' "$ACQUIRED_MS" "$STATUS" | tee -a "$LOG" >&2
  printf 'lean-admission: producer_was_not_started=true\n' | tee -a "$LOG" >&2
else
  if [ "$STATUS" -ne 0 ]; then
    printf 'lean-admission: lock_error status=%s\n' "$STATUS" | tee -a "$LOG" >&2
    exit "$STATUS"
  fi
  REMAINING_MS=$((BUDGET_MS - WAITED_MS))
  if [ "$REMAINING_MS" -le 0 ]; then
    STATUS=124
  else
    GROUP_TOKEN="$$-$(clock_ms)"
    printf '%s %s\n' "$$" "$GROUP_TOKEN" > "$LOCK_FILE.owner"
    export LEAN_ADMISSION_TOKEN="$GROUP_TOKEN"
    cleanup_owner() {
      read -r _ recorded_token < "$LOCK_FILE.owner" 2>/dev/null || true
      if [ "$recorded_token" = "$GROUP_TOKEN" ]; then
        rm -f "$LOCK_FILE.owner"
      fi
    }
    trap cleanup_owner EXIT
    printf 'lean-admission: acquired_ms=%s wait_ms=%s remaining_ms=%s\n' \
      "$ACQUIRED_MS" "$WAITED_MS" "$REMAINING_MS" | tee -a "$LOG" >&2
    # The producer is allowed to fail; record that status rather than letting
    # `set -e` abort before the durable completion line is written.
    set +e
    timeout --signal=TERM --kill-after=5s "$(lock_ms "$REMAINING_MS")" "$@"
    STATUS=$?
    set -e
  fi
fi
FINISHED_MS="$(clock_ms)"
printf 'lean-admission: finished_ms=%s elapsed_ms=%s status=%s\n' \
  "$FINISHED_MS" "$((FINISHED_MS - ENTRY_MS))" "$STATUS" | tee -a "$LOG" >&2
exit "$STATUS"
