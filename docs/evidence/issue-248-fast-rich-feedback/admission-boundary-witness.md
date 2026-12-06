# Admission-boundary witness: the Lean slot is host-wide, not worktree-local

Read-only mechanism evidence for issue
[#248](https://github.com/dzackgarza/lean-categories/issues/248), recorded from the native
domain-assessment run `da72765f` at baseline `9174ecc1b9af67db3e499df4c435d582021ab43a`
(tree `68c5e8105ce3221103fdf20c13607dcee420380d`).

This is an observation of the current mechanism. It is not an acceptance verdict, and it does not
close #248.

## What the issue's audit alleged

The `github-issue-spec-audit:v1` report on #248 raised `LC-248-D01` (CRITICAL) against `b649e96a`:

> Both loop and test-file use worktree-relative `.tmp/lean.lock`; separate worktrees have distinct
> lock inodes. Full test invokes build-timing directly, outside either lock. Thus the implemented
> lock cannot enforce the stated host-wide invariant, even before introducing resident Beam
> workers. … Either enforce the current E10 invariant through a common coordination mechanism …
> do not merely add another worktree-local lock.

Its required demonstration is contending worktrees, "including one ordinary batch caller and a
resident Beam producer", without unsafe overlapping producers or stale/false success.

## What the current implementation does

- `scripts/lean-admission.sh` binds the slot to one constant absolute path, independent of the
  worktree that invokes it:

  ```
  LOCK_FILE="${LEAN_ADMISSION_LOCK_FILE:-/tmp/ai-review-ci-heavy-gate/slot-1.lock}"   # line 88
  ```

  It is the same slot family as the shared ai-review-ci heavy gate (`--verify-group`, lines 24–46;
  slot scan, lines 113–158), with an owner record `$LOCK_FILE.owner` and an ancestry-checked token
  (`is_ancestor`) so a stale or forged marker cannot skip the lock, and a monotonic
  `/proc/uptime` clock because this host's wall clock was observed stepping backwards.
- No live recipe or script uses a repository-relative lock:
  `grep -rn '\.tmp/lean\.lock' justfile scripts/ docs/` matches only historical evidence prose.

## Witness

Environment: no Lean process was running (`pgrep -a -x 'lean|lake'` printed nothing). Both
producers run `sleep` only, so the witness starts no Lean and holds no memory headroom.

- Producer A: this worktree, `/home/runner/work/lean-categories/lean-categories`.
- Producer B: a different repository directory, `/home/runner/ai`.
- Both invoke the absolute script path with `LEAN_ADMISSION_BUDGET=20s`.

```
A: entry_utc=2026-12-06T02:16:33Z entry_ms=1770490 budget_ms=20000 lock=/tmp/ai-review-ci-heavy-gate/slot-1.lock command=sleep 4
   acquired_ms=1770500 wait_ms=10 remaining_ms=19990
   finished_ms=1774510 elapsed_ms=4020 status=0

B: entry_utc=2026-12-06T02:16:33Z entry_ms=1770890 budget_ms=20000 lock=/tmp/ai-review-ci-heavy-gate/slot-1.lock command=sleep 1
   acquired_ms=1774520 wait_ms=3630 remaining_ms=16370
   finished_ms=1775530 elapsed_ms=4640 status=0
```

A held the slot 4 020 ms. B entered 400 ms later from a different directory and waited 3 630 ms,
being started only after A finished. With the audited worktree-relative lock, each directory would
have locked a different inode and B would have acquired with `wait_ms≈0`.

## What this does and does not show

- Shown: the admission boundary is one host-wide slot for producers started from distinct working
  directories, which is the property `LC-248-D01` said was missing.
- Not shown here: the audit's fuller demonstration — an ordinary batch caller contending with a
  **resident Beam producer** across distinct *git worktrees*. That needs two checked-out worktrees
  and a live `just loop` session, so it is outside this read-only record and remains open for the
  result review. This document must not be read as closing `LC-248-D01` on its own.

## Why this is not on `itree/248`

The native run `da72765f` froze its approach candidate at tree
`68c5e8105ce3221103fdf20c13607dcee420380d`, and `research-review.py`'s `consume` requires
`snapshot()["tree"] == record["candidate"]["tree"]`. `snapshot()` stages the whole worktree, so any
tracked or untracked change invalidates that candidate. This record is therefore banked on the
evidence branch `itree/248-assessment-record`; `itree/248` stays byte-identical to the frozen
candidate. Land it on `itree/248` once the run is past `consume`.
