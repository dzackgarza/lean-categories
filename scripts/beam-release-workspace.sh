#!/usr/bin/env bash
# Release the workspace from a resident Beam owner before an external Lean/Lake
# producer starts (issue #248, Beam setup/diagnostic contract: external builds
# and open documents must not race). This drops the warm speculative state; it
# is a tooling coordination step, never a mathematical result.
#
# The caller holds no admission lock yet. We stop the documented owner, wait
# for the producer to settle, and prove the shared lock is free. If it does not
# settle, this is a reported tooling failure with the exact owner to inspect --
# never a silent wait, a timeout bump, or a claim that the build ran.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/beam-env.sh

root="$(beam_env_absolute_root "${BEAM_WORKSPACE_ROOT:-$PWD}")"
session_dir="${BEAM_SESSION_DIR:-$root/.beam}"
lock="${LEAN_ADMISSION_LOCK_FILE:-/tmp/ai-review-ci-heavy-gate/slot-1.lock}"
mkdir -p "$(dirname "$lock")"

session_state() {
  "$BEAM_BIN" --root "$root" --session-dir "$session_dir" status 2>/dev/null \
    | python3 -c 'import json,sys; print(json.load(sys.stdin).get("result",{}).get("state",""))' 2>/dev/null || true
}

lock_is_free() {
  flock --nonblock "$lock" true 2>/dev/null
}

state="$(session_state)"
if [ "$state" = "running" ]; then
  echo "beam: stopping resident workspace owner before external build (state=$state)" >&2
  "$BEAM_BIN" --root "$root" --session-dir "$session_dir" stop >/dev/null 2>&1 || true
fi

steps="${BEAM_RELEASE_WAIT_STEPS:-30}"
if [ -n "${LEAN_ADMISSION_ENTRY_MS:-}" ] && [ -n "${LEAN_ADMISSION_BUDGET:-}" ]; then
  budget_ms="$(python3 "$(dirname "$0")/duration-ms.py" "$LEAN_ADMISSION_BUDGET")" || budget_ms=0
  now_ms="$(awk '{printf "%.0f\n", $1 * 1000}' /proc/uptime)"
  remaining_ms=$(( budget_ms - (now_ms - LEAN_ADMISSION_ENTRY_MS) ))
  [ "$remaining_ms" -lt 0 ] && remaining_ms=0
  steps=$(( remaining_ms / 100 ))
  [ "$steps" -gt 30 ] && steps=30
  deadline_ms=$(( LEAN_ADMISSION_ENTRY_MS + budget_ms ))
fi

for i in $(seq 0 "$steps"); do
  lock_is_free && exit 0
  if [ -n "${deadline_ms:-}" ]; then
    now_ms="$(awk '{printf "%.0f\n", $1 * 1000}' /proc/uptime)"
    [ "$now_ms" -ge "$deadline_ms" ] && break
  fi
  [ "$i" -lt "$steps" ] && sleep 0.1
done

echo "beam: another producer still holds $lock after stopping this workspace's Beam owner" >&2
echo "beam: the next step waits for admission inside its own budget; inspect a surviving owner with pgrep -a -f 'lean|lake|beam-daemon' and stop it with 'just beam stop'" >&2
exit 0
