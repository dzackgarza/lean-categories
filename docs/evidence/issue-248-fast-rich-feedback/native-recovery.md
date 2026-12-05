# Native recovery run: 248 acceptance on current main

## Identity

- Owning issue: dzackgarza/lean-categories#248.
- Native run: `a5734ff5`, workflow `owner-sdd`, work unit
  `lean-categories-248-native-recovery-4db95419`, started from this worktree on
  2026-12-05.
- Reconstructed because the recorded run `4db95419` has no `state.json` under
  `.specify/workflows/runs/` and no `.scratch/wt248*` worktree exists here. The
  five issue comments `7424415243`, `7425517946`, `7425862440` and
  `7437858746`/`7438547464` confirm the state loss and the need for a new
  identity. This note does not claim resumption of `4db95419`.
- Worktree: `.scratch/wt248-native-recovery`, branch
  `wt248-native-recovery`.
- Starting contribution revision: `c87b81342c60d246c46f17e657b97df4024bd701`
  (`itree/248` remote tip at fetch), whose base is
  `9725ea1c584f9cba8398e15397e3977f2a360760`. The brief's named base
  `c87b8134` is therefore the actual tip; the earlier local
  `22b20c24` is its ancestor.
- Current `main` at intake: `439a47cce288f167b646c98cb383a28f6a95328e`
  (24 commits ahead of the contribution's merge-base; advanced past the
  `10c8c329` recorded in the issue comment). The contribution is 35 ahead of
  and 24 behind this main.

## Scope

Complete the original #248 acceptance, not the branch's self-authored
checkboxes:

1. Pinned native Beam workflow exercised on real source with versioned
   diagnostics, speculation, checkpoint, dependent refresh and stale/failure
   controls.
2. Shared-environment builds demonstrating artifact reuse, targeted
   invalidation, pinned identity, resource-safe concurrency and producer /
   consumer refresh, with native import/profile/lint/check diagnostics.
3. Public/private justfile surface and hooks exercised by their real callers:
   one-file/one-case selection, rejection of missing/zero/multiple cases, exact
   staged/outgoing scope, no hidden preparation.
4. A substantive definition/interface edit and a proof repair with actual
   dependents, independent batch verification, no weakening.
5. Feature 001/plan/quickstart/README/AGENTS reconciliation in place.

T088-T093 checkboxes and the branch evidence are source evidence only. Earlier
independent review accepted only the bounded import-basis repair
(`0592e582..9725ea1c`) and a bounded CardinalLiteral scope; neither is native
acceptance of #248.

## Real environment gaps found at intake

- The read-only `/tmp/ai-review-ci-heavy-gate` slot in
  `scripts/lean-admission.sh` is the shared machine-wide admission point;
  ai-review-ci's own pre-commit/pre-push hooks are not installed in this
  checkout (`core.hooksPath` unset, `.git/hooks` absent), so caller-level hook
  invocation needs a real exercise or an explicit statement of the gap.
- `just-privacy.py`, named by the issue as the existing guard, is not present
  anywhere in the shared image (`find / -name 'just-privacy.py'` is empty).
  The public surface is enforced only by `[private]` annotations plus
  `just --list`; this is recorded as an unavailable upstream obligation rather
  than replaced by new machinery.

  Correction: this was the intake state. The guard was later recovered from
  `dzackgarza/ai` commit `26275f9a` and run; `audit-repairs.md` and
  `just-privacy.log` record the recovery and the actual allow/deny matrix, and
  `native-convergence.md` names the recovered guard. The intake statement is
  retained as the intake fact rather than rewritten.
- The contribution's evidence is at `leanprover/lean4:v4.37.0-rc1` and
  Mathlib `7b706cc67e`; current main pins `v4.37.0-rc2` and Mathlib
  `f32678fb6c`. The worktree has no provisioned `.lake/packages` or build
  store yet, so delivery-boundary verification at the main pin requires
  provisioning before any Lean run is meaningful.
- `lean-beam` 0.2.0 is bundled in the installed rc1 toolchain (not on the
  ambient `PATH`); the merged pin is rc2, whose toolchain was absent and is
  being installed. `scripts/beam-loop.sh` must be exercised at the merged pin
  before Beam acceptance is claimed.

## Route

`analyze`: the specification, plan, checklist and task list already exist and
are being extended in place; the earliest applicable work is to reconcile them
with current main and the original #248 acceptance before execution.
