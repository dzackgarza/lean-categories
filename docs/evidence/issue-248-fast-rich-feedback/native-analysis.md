# Speckit analysis: feature 001 + issue #248 against current main

Run `a5734ff5`, occurrence `feature-analysis/analysis-loop/0/analyze`.
Analyzed at merge commit `36428516` (contribution tip `c87b8134` integrated with
main `439a47cc`).

## Findings

- **A1 (artifact identity collision).** Current main added its own #248 umbrella
  task `T088` (Phase 1.5) and requirement `FR-053`, plus an unrelated
  `FR-054`/`T089` initial finite interface, after the contribution's Phase 51
  was written. The merged file would carry two `T088`s, two `T089`s, two
  `FR-053`s and two `FR-054`s with different meanings. Repaired: main's
  identities stay canonical; the contribution's detailed requirements are
  `FR-053a`–`FR-053h` and its execution tasks `T342`–`T348`, named under the
  T088 umbrella.
- **A2 (requirement broader than its authority).** The contribution's
  `FR-059`/`T091` required paired real-edit timing, sample counts and
  median/p95. Issue #248 explicitly says: "Do not introduce latency targets,
  paired timing experiments, statistical reporting, profiling campaigns or
  performance acceptance gates." Repaired: `FR-053g`/`T345` now require the
  command, revision, pinned identity, cache state, first diagnostic, rebuilt
  modules, complete edit-to-result interval and exit status for the
  demonstrated edits, as observations only; the existing measurements remain
  bounded evidence.
- **A3 (merged test contradiction).** Main's `tests/test_lean_admission.py`
  expected an ordinary `1h` budget to be accepted, while the contribution's
  admission policy refuses more than 600 s unless the caller declares the
  delivery boundary. Repaired at the contract, not by weakening the cap: the
  full-gate case now sets `LEAN_ADMISSION_BOUNDARY=delivery`, and a new
  `test_ordinary_budget_cap` asserts an ordinary `1h` request is refused.
- **A4 (stale delivery pin).** All recorded Lean evidence is at
  `leanprover/lean4:v4.37.0-rc1` / Mathlib `7b706cc67e`; current main pins
  `v4.37.0-rc2` / Mathlib `f32678fb6c`. `T348` now requires verification at the
  merged pin; the rc1 evidence is bounded evidence, not delivery evidence.
  The rc2 toolchain is being provisioned in this environment.
- **A5 (focused Beams selector bounds).** `just check-file` uses
  `BEAM_CHECK_TIMEOUT` 180 s and does not reject an empty file, while the issue's
  focused tier is a 60 s default that rejects missing/empty/multiple selectors.
  Execution must lower the default and add the empty-file rejection.
- **A6 (unavailable shared guard).** `just-privacy.py`, named by the issue as an
  existing guard, is absent from the whole image (`find / -name
  'just-privacy.py'` empty), and ai-review-ci's pre-commit/pre-push hooks are
  not installed in this checkout (`git config core.hooksPath` unset, no
  `.git/hooks`). The public surface is enforced by `[private]` annotations and
  `just --list`; the private hook recipes will be exercised directly and the
  absence recorded. No replacement machinery is invented.
- **A7 (delivery route).** `T094`'s recorded blocker is real for an Actions
  token, but this session's platform connector can open the PR. `T348` records
  the connector route and forbids changing repository settings.

## Checks run

- `just --list` after the merge: exactly `check-file` and `test-file` public.
- `bash -n` on the changed shell scripts: ok.
- Selector rejection: missing, empty, non-`.lean` and multiple selectors all
  rejected (`docs/evidence/issue-248-fast-rich-feedback/native-recovery-selectors.log`).
- Shared admission: a second producer waited 1.82 s for a 2 s producer and the
  wait is included in its elapsed time
  (`docs/evidence/issue-248-fast-rich-feedback/native-recovery-admission.log`).
- `tests/test_lean_admission.py`: 3 tests pass after the repair.
- `tests/test_foundational_frontier.py`: 16 tests pass.

## Verdict

`repair`: A1–A3 are corrected in their owning artifacts, A4 is a delivery
verification obligation now named by T348, A5 is an execution fix, and A6/A7
are recorded environment/delivery facts. Reanalysis after repair checks that no
duplicate identity or contradicted requirement remains.
