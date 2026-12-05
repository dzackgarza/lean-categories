# Convergence check against the original #248 acceptance

Run `a5734ff5`, occurrence `delivery-loop/0/converge`. The contribution is the recovery branch
from `c87b8134` plus the merge of main `439a47cc` and the repairs recorded in
`native-analysis.md`, `rc2-verification.md` and the audit reports. Lean tree
`a530b92467fbe7254af2e8d75a489e8a4337dfaf`.

## Criterion 1 — pinned native Beam workflow on real source

- `just check-file` at `v4.37.0-rc2` returns document version 1, zero diagnostics and
  `save_ready: true` in 3.81 s, under the 60 s focused budget (`rc2-focused.log`).
- The same operations are now recorded at rc2 on real source: goals, successful and failing
  `run-at`, `run-at-handle` -> `run-with`, `save` with olean/ilean/trace/c artifacts, `refresh` of
  the dependent test with 0 diagnostics and `save_ready`, and a stale `contentModified` after an
  edit (`native-beam-ops-rc2.log`). The rc1 records remain historical.
- No hidden stale success: a failed speculation now exits nonzero through
  `scripts/beam-loop.sh`; a warm check is bounded by the same 60 s; a stale document is rejected
  by Beam itself with `documentVersionMismatch`.
- Limit: the agent harness here uses the supported CLI path. `scripts/setup-beam.sh --check`
  reports no configured skill/MCP for opencode; the CLI is the documented fallback the issue
  permits. No second compiler server or daemon source is added.

## Criterion 2 — shared-environment builds, reuse, invalidation, identity

- `scripts/cache-get.sh` provisioned Mathlib `f32678fb6cd3` (8,765 oleans) and every package in
  3 m 13 s, keyed by revision and toolchain, in the shared store.
- A fresh `LeanCategories.All` build at the merged pin completed 13,094 jobs, exit 0, at
  `v4.37.0-rc2`/Mathlib `f32678fb6cd3` (cold log retained).
- Deleting exactly `Cardinality.olean` rebuilt exactly `Cardinality` (0.967 s) and then
  elaborated its unchanged dependent; no wider rebuild.
- One absolute admission slot serialises CLI producers across worktrees; the upstream MCP server is
  not registered because it creates its own broker runtime outside that slot; the release wait, lock wait
  and producer share one entry-to-exit budget; a resident Beam server's startup is bounded by
  `BEAM_SERVE_WAIT` and recorded, and the server inherits the lock for its lifetime; a shared heavy
  gate's already-held slot is reused instead of deadlocking.
- The rc2 export of the changed module (2,604,904,711 bytes, SHA-256 `bc096d73…`) was replayed
  through `lake check --from-export`: `judgement: accepted`, exit 0, 395.8 s, only the standard
  axioms. The sandbox could not start (`bwrap: Can't mkdir /run/user: Read-only file system`), so the
  run is explicitly labelled unsandboxed; the sandboxed rc1 replay remains the sandboxed evidence and
  CI runs the sandboxed check at its boundary.
- The existing fail-closed cache/store ownership from #245 and the independent-worktree package
  layout from #143/#148 are preserved; this contribution adds no second store or tree.

## Criterion 3 — public/private surface, hooks, CI

- `just --list` exposes exactly `check-file` and `test-file`; builds, loop, tests, hooks, server,
  profiling, import and lint recipes are private.
- Both public selectors reject missing, zero, multiple, non-`.lean`, absolute, parent-relative and
  comment-only input, and read their argument through `$1`, so a selector cannot execute shell
  text or a second recipe.
- `test-commit` checks the staged index only; `test-push` derives a real outgoing range for a new
  branch (oldest commit not reachable from any remote ref, diffed from its parent), refuses a
  pushed candidate that is not the checked-out HEAD, and scans/compiles the candidate's blob.
  Both were exercised, including a wrong-candidate refusal.
- CI runs `just test-ci` (`test-image-lock test`) on the research image; it will exercise the
  opened PR. The existing `just-privacy.py` was recovered from its owning `dzackgarza/ai` commit
  `26275f9a` and run with the `just 1.58.0` it requires: it denies private recipes and allows the two
  public selectors. The actual `ai-review-ci` pre-push and pre-commit hooks were run: pre-push with
  valid refs exits 0 and elaborates the standalone consumer file, empty stdin exits 1 with the
  refusal, and pre-commit with a staged non-package Lean file exits 0. No replacement enforcement
  machinery is added.

## Criterion 4 — substantive definition edit and proof repair

- `CardinalLiteral.denote` now sends finite literals through the registered `setsCardinality`
  functor on `Fin n`; `denote_finite` records the functor's action and is used by both dependents.
  The base consumer proof was real (`Cardinal.mk_coe_finset`), so this is a source-ownership
  repair, not a fabricated failure (corrected in `source-derived-repair.md`).
- `denote_inj` and `cardinality_literal` statements are unchanged; the diff adds no hypothesis and
  no `sorry`, `admit`, `native_decide` or axiom. The axiom audit exits 0 over 20,742 declarations.
- The fresh dependent build, the targeted invalidation row and the consumer module (compiled
  outside `LeanCategories/`, positive plus two separating cases) are retained.
- The actual downstream contract consumer, `dzackgarza/lean-cas-dsl-leaf-contracts` at revision
  `1c598685`, builds `CasContract` against this worktree through a Lake path dependency on the same
  `v4.37.0-rc2` toolchain and package store: 5,879 jobs, exit 0. Its `CasContract/InterfaceTests.lean`
  imports the changed module and checks the registered `setsCardinality` functor; the consumer
  checkout is not vendored and is not an input to `just test-ci`
  (`downstream-contract-consumer.md`, `.log`).
- The separate `consumer-workspace/` package adds the explicit positive and two separating uses of
  `denote_finite`/`denote_inj` (exit 0, 4.1 s first run / 1.09 s warm).
- Limit: the edit does not change the interface type or the extensional function; the independent
  audit graded the "interface" half as limited. Downstream owners remain the authority for their own
  acceptance.

## Criterion 5 — Spec Kit, plan, quickstart and agent guidance

- Main's `T088` umbrella and `FR-053`/`FR-054` identities are preserved; the contribution's
  detailed requirements are `FR-053a`–`FR-053h` and its execution tasks `T342`–`T348`, with
  Phase 51 explicitly refining the umbrella.
- `FR-053g`/`T345` no longer require paired timing experiments, statistical reporting or latency
  targets; the recorded timings are labelled bounded observations.
- `AGENTS.md`, README, `docs/beam-feedback.md`, plan and quickstart name the real public commands,
  the 60 s default, the 600 s ordinary cap and the two selectors; no competing workflow document
  is added.

## Remaining

`T348` is the delivery step: push the recovery branch, open the PR with `Closes #248`, record its
URL, and observe the CI result. The independent non-author alignment review is the next stage.

Correction (domain assessment `ea32dc76`): an earlier version of this paragraph said "No
substantive gap remains in the implementation, evidence or documentation." That overstates the
branch's own record. The interface half of the source-derived repair is graded limited
(`source-derived-repair.md`), the negative-control helper is weaker than a selective refusal
(`source-derived-repair.md`, "Negative-control limitation"), and the rc2 kernel replay is
unsandboxed because this VM's `/run` is read-only. The implementation, evidence and documentation
are complete as far as this branch can establish; the remaining acceptance is the owner's separate
read-only domain/delivery review, not a claim made by this document.

## Post-audit repairs

The first independent review (`smxahdrwz`, Kimi K3.1 Pro) returned `tasks_appended` with five
blocking findings (false historical blob ids, remaining paired/statistical timing text, no separate
consumer, `reference-graph` outside admission, and heavy-gate slot identification). Each is
corrected at its owner in `audit-repairs.md`; the affected focused, consumer, slot and gate checks
are rerun before the next independent review. The sibling reports `m2` and `m3` added candidate
isolation, stale-marker/owner-token, inherited-budget, native-lint/comparator, hook/privacy-guard and
documentation findings; those are corrected in the same document and the focused, consumer, hook and
slot controls are rerun.

The budget-refusal test now asserts the structured policy status (3) and that the producer did not
run, and the candidate-scope red/green witnesses are retained. The second re-review added the
empty-ref-stream refusal and the actual leaf-contracts consumer; both are recorded in
`audit-repairs.md`, with the full pre-push hook log and the leaf-contracts build log.
