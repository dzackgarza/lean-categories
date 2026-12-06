Occurrence: substantive-loop/0/choose-supported-remedy
Outcome: established

# Work context — issue #248 domain assessment (native run `da72765f`)

Owning workspace: `/home/runner/work/lean-categories/lean-categories`
Native run: `da72765f` (`research-infrastructure`, revision `0c5104e7b558d89eee7d00c15fddfb9760768998`)
Work-unit identity: `lean-categories-248-domain-assessment-ea32dc76`

## Assignment and deliverable

This is a **findings-only, read-only domain assessment** of issue #248's committed evidence, not a
mathematical result, formalization, computation, code change, editorial repair or implementation
loop. The owner correction of 2026-12-05T16:55Z created exactly this identity and said the
preserve-old implementation run `a5734ff5` stays intact and that this is "expressly not a second
implementation assignment". The 2026-12-05T17:08Z reopen repeated that "the required work is not
another implementation loop, another theorem or a new test scheme". The 2026-12-06T01:49Z directive
added that the next allocation must be a real read-only coordinator with a genuine `run_id` and
`capture-baseline` occurrence, distinct from the required fresh non-author Kimi/max reader; that
occurrence is this run.

Consequently the deliverable is the assessment itself and its independent acceptance, at the
existing implementation evidence. **No product source, specification, plan or task text is changed
by this work unit.**

## Owner-defined objective (repository)

Issue #248 exists to give this repository's agents a fast, rich Lean Beam/Lake edit-to-result loop as
the default working capability: Beam as the persistent compiler feedback channel, native Lake
artifact reuse / targeted invalidation / actionable diagnostics / machine-readable quality feedback,
the enforced five-layer `justfile` workflow (only `test-file`/`check-file` public at layer 1),
fast feedback by construction, and a real formalization consumer with cross-owner co-development.
Its five acceptance bullets are quoted in full in `request.md`, including the rule that this is not
a performance-optimization or benchmarking project.

## Complete intended result of this work unit

1. Establish, from original sources and the actual branch artifacts, the real consumer interaction
   (the agent's edit → diagnostics → dependent refresh loop) and the actual prior evidence.
2. Assess the committed implementation evidence at implementation head
   `ea32dc76034a42254990c6e51996258e39613ad6` (base `439a47cce288f167b646c98cb383a28f6a95328e`,
   merged as `6953a384d4bf16cf6f49352ef50297f43b366b5d`) against **all five** original acceptance
   bullets, distinguishing what was actually exercised from what is documented or assumed.
3. Carry the assessment through the native stages: independent native approach review by a fresh
   non-author reader, execution of the remaining verification actions that the reviewed method
   requires, independent result review by a fresh non-author Kimi/max reader, and the delivery
   review.
4. Record the findings where their governing artifacts live, without inventing a new research goal,
   prerequisite, workflow or completion claim. A `NOT MET` verdict is a valid finding.
5. Relate the findings to the pending delivery/closing reconciliation, but do not treat this run as
   authorization to retry the same failed PR creation, to rerun the forbidden full gate, or to
   close #248 by assertion.

## Concrete consumer and why this advances the objective

The consumer is the owner's decision on whether #248's committed implementation satisfies its own
acceptance, and the delivery/closing event that the owner said may be reconciled only after genuine
independent acceptance. Without that acceptance the repository cannot tell a working feedback loop
from a well-documented one, and the fast-loop capability would remain unowned. The assessment's
findings are the input that decision needs; the durable feedback-loop behavior itself is already
implemented, not something this run builds.

## Source locators and revisions

- Issue #248 body and comments: `https://github.com/dzackgarza/lean-categories/issues/248`
  (full body and the three governing corrections are transcribed in `request.md`).
- Original base: `439a47cce288f167b646c98cb383a28f6a95328e` (2026-12-05T13:18:59Z, "Complete T131
  after integrated shared-image CI passes (#118)").
- Implementation head: `ea32dc76034a42254990c6e51996258e39613ad6` (77 commits from base).
- Merge commit / current `origin/main`: `6953a384d4bf16cf6f49352ef50297f43b366b5d`.
- Current branch tip / native baseline: `9174ecc1b9af67db3e499df4c435d582021ab43a`; the eleven
  commits after the merge are evidence-only and add no `LeanCategories/` delta, so the Lean tree is
  still `a530b92467fbe7254af2e8d75a489e8a4337dfaf` at `HEAD:LeanCategories`.
- Toolchain `leanprover/lean4:v4.37.0-rc2`; Mathlib `f32678fb6cd34a4a6cd8eb0f89cab6197b079716`.
- Spec Kit tasks: `specs/001-catalogue-inputs-for-the-cas/tasks.md` T342–T348 (checked); the
  repository-wide order at `specs/002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order`.
- Feedback-loop documentation: `docs/beam-feedback.md`; public surface `justfile`
  (`test-file`, `check-file`); implementation `scripts/beam-loop.sh`, `scripts/lean-admission.sh`,
  `scripts/build-timing.sh`, `scripts/beam-doctor.sh`.
- Retained evidence: `docs/evidence/issue-248-fast-rich-feedback/` — notably
  `domain-acceptance-ea32dc76.md`, `domain-reader-review-ea32dc76.md`,
  `verification-a4f6cf83.md`, `delivery-blocker.md`, `rc2-verification.md`,
  `acceptance-22b20c24.md`, `native-*.md`, `domain-248/`, `consumer/`, `consumer-workspace/`.
  The two `domain-*ea32dc76` files are **retained but unaccepted** evidence per comment 7449470938.
- Prior native runs: generic owner-sdd `a5734ff5` (completed/aligned/delivered but not the required
  `research-infrastructure` acceptance) and old `4db95419` (unavailable; historical). Their missing
  `request.md`/`work.md` are not backfilled.

## Known accepted outputs (scoped; not acceptance of #248)

- Bounded import-basis environment repair: MET, `0592e582..9725ea1c`, review `chat-4d85fe3312`
  (`oc_002f54bf853d6ee9`), comment 7424415243.
- Three earlier evidence gaps: MET at `22b20c24`, review `chat-d810e3e14b`
  (`oc_2561123f6fdf61cd`), comment 7427352534.
- Hosted CI success at `ea32dc76` and at `6953a384`; PR #249 merged at `6953a384`.

## Failed approaches and limits (do not repeat)

- Opening a PR from `itree/248`: the only credential is the `github-actions[bot]` installation
  token (`GH_TOKEN`, `ghs_…`, also the git `extraheader`); `gh pr create` returns
  `GraphQL: GitHub Actions is not permitted to create or approve pull requests (createPullRequest)`,
  `gh api repos/dzackgarza/lean-categories --jq .permissions` is all-false, and
  `can_approve_pull_request_reviews=false`. Repeated unchanged attempts are explicitly not a repair.
- Rerunning the full aggregate gate with `LEAN_GATE_BUDGET=1h` (`elapsed_ms=1232940`) exceeded the
  600,000 ms ordinary caller limit; the owner calls this a process violation and forbids repeating
  it as repair. Focused edit-loop runs are the admissible evidence now.
- Treating a green CI report, a Beam checkpoint, or documented behavior as independent domain
  acceptance; each is explicitly insufficient.

## Working constraints for this run

- One Lean process at a time; check `pgrep -a -x 'lean|lake'` and available memory before any
  elaborate. The focused default is 60 s; take the shared admission slot.
- Keep derived logs/probes untracked under repository-owned ignored paths.
- Do not commit status-only reports or log dumps to the product repository; this run is read-only
  toward product source.
- The independent reader is fresh and non-author, delivered by the native coordinator as a signed
  receipt; this worker never writes a receipt or supplies a review verdict.

## Identify-consumer findings (occurrence `substantive-loop/0/identify-consumer`)

**Actual caller and environment.** An agent in the repository's harness, working in this checkout
(`/home/runner/work/lean-categories/lean-categories`) on `leanprover/lean4:v4.37.0-rc2` with Mathlib
`f32678fb6cd34a4a6cd8eb0f89cab6197b079716`; Beam is the bundle in that pinned toolchain's own
`bin`, reached only through `scripts/beam-loop.sh`. The caller is not CI and not a downstream
package.

**The operation before this change.** A probe was a separate batch process (`just loop`: build
imports, then fresh source elaboration). The elaborated context did not survive between probes, the
admission lock was worktree-local so two producers could contend (the recorded red witness: one run
exited 124 after 120 ms while the first ran 39 090 ms), and commit/push checks were empty/no-sorry
respectively. The measured consequence was agents discovering ordinary compiler errors through
repeated remote CI runs.

**The operation now, observed at the delivered head.** Public surface is exactly two recipes
(`docs/evidence/issue-248-fast-rich-feedback/verification-a4f6cf83.md`, taken at `a4f6cf83`,
whose `LeanCategories/` tree is unchanged from `ea32dc76`, `a530b924…`):

```
$ just --list
    check-file *FILES # Versioned Beam diagnostics for one repository-relative Lean source path.
    test-file *FILES  # Elaborate one small Lean file, rejecting missing, empty or multiple selectors.
```

- `just check-file LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` → Beam document
  `version: 1`, `diagnostics.counts.total: 0`, `readiness.save_ready: true`, `exit=0`,
  `elapsed_ms=29440`.
- `just test-file …/Foundation/Cardinality.lean` → 5,858 jobs, `elapsed_ms=2420`, exit 0.
  `…/FiniteSubsetLiterals.lean` → 6,654 jobs, `elapsed_ms=26970`, exit 0.
  `…/FiniteSubsetLiteralTests.lean` → 6,656 jobs, `elapsed_ms=3160`, exit 0.
- Seven selector-rejection controls (missing, two files, nonexistent, empty file, directory,
  non-`.lean`) all exit 2 with the documented message.
- Targeted invalidation: deleting `Cardinality.olean`/`.ilean`/`.trace` rebuilt exactly
  `[6651/6656] Built … Cardinality (946ms)`, completed 6,656 jobs exit 0; an immediately repeated run
  reported `0 timed module jobs`, so unchanged dependents are not rebuilt.

**The edit → error → checkpoint → refresh interaction actually exercised.** On the real definition
change (`67497100`, `CardinalLiteral.denote` routed through the registered `setsCardinality` functor
on `Fin n`, plus `denote_finite`), `docs/beam-feedback.md` records the retained versions: v2 → 3
blocking errors (`Application type mismatch … Nat.cast_injective h`), not save-ready, 164.6 ms; v3 →
1 unsolved goal, 147.4 ms; v4 → same goal asymmetric, 118.2 ms; v5 → 0, save-ready, 129.0 ms. A
checkpoint returned `save_ready: true` while still carrying a `linter.style.numericProjections`
warning (so save-ready is not acceptance); importers `FiniteSubsetLiterals.lean` and
`FiniteSubsetLiteralTests.lean` were refreshed through Beam (3,494 ms / 4,828 ms); a stale version was
rejected with `contentModified` rather than served. An independent `lake build` of the change and
dependents (8,585 jobs, 145 s, exit 0 at `3122a91d`) and a `lake check --from-export` replay
(`judgement: accepted`, axioms `propext`, `Classical.choice`, `Quot.sound`) are the non-interactive
checks beyond Beam.

**Owners and versions.** This repository owns the loop and its admission slot; feature 001 T001 /
T342–T348 own the obligations; `lean-cas-dsl` consumes a pinned release and adds only realizations.
Toolchain and artifact identity are the pinned rc2 and the Mathlib commit above, which the delivered
gate actually used. Nothing here claims a downstream consumer was rebuilt as mathematical authority.

**Impact for the assessment.** The real consumer interaction is the ordinary edit loop above — an
edit, versioned diagnostics, a checkpoint, dependent refresh — not installation or cold-start state.
The remaining domain question is whether each of the five acceptance bullets is fully evidenced by
these artifacts, including the acknowledged gaps (negative/cache-failure controls, and the fact that
the `ea32dc76` domain files are themselves unaccepted).

## Supported-remedy findings (occurrence `substantive-loop/0/choose-supported-remedy`)

**Required consumer outcome.** An agent editing one Lean file gets real, versioned Lean feedback and
dependent refresh inside one admitted interval, at the pinned toolchain, without CI, temporary
modules, guessed signatures or a second toolchain. Acceptance is the five original bullets, not an
install status or a cold-start number.

**Established mechanism under assessment (already implemented; no new remedy proposed).**
[`Lean Beam`](https://github.com/leanprover/lean-beam) as bundled in `leanprover/lean4:v4.37.0-rc2`,
driven only through `scripts/beam-loop.sh` under the single machine-wide slot
(`scripts/lean-admission.sh`), with native Lake focused builds through the public `just test-file` /
`just check-file`. Exact identities: `justfile` recipes (public selectors at lines 59–60 and 134–135;
private at 188/304/352), `scripts/beam-loop.sh`, `scripts/beam_probe.py`,
`scripts/beam-env.sh`, `scripts/beam-release-workspace.sh`, `scripts/lean-admission.sh`,
`docs/beam-feedback.md`, T342–T348 in `specs/001-catalogue-inputs-for-the-cas/tasks.md`.

**Alternatives rejected, with the source that rejects them.**

- The upstream `lean-beam-mcp` server: it creates its own broker runtime and does not attach to the
  CLI daemon, so it would run Lean outside the one admission slot. `scripts/setup-beam.sh`
  deliberately refuses `--install-mcp` (`docs/beam-feedback.md`, "One loop, one admission slot").
- A separate Beam install or a second toolchain: duplicates the pinned bundle and risks a
  pin/protocol mismatch the issue explicitly tells us to verify rather than assume.
- A bespoke scheduler, daemon, proof-search/test framework or cache protocol: forbidden by the issue
  body and by `docs/beam-feedback.md`; the loop must reuse native Beam/Lake.
- Per-probe batch processes (`just loop` per probe): loses the elaborated context, which is the
  actual failure cause.
- A worktree-local admission lock: lets two producers contend; the recorded red witness shows the
  second exiting 124 after 120 ms while the first ran 39 090 ms.

**Real failure cause, from the first decisive supported diagnostics.** Not raw compile time: the
lost elaborated context between probes plus lock scope. The decisive evidence is the red witness
above, the versioned Beam table (v2: 3 blocking errors, 164.6 ms → v5: 0, save-ready, 129.0 ms), and
the targeted invalidation (`Cardinality` rebuilt in 946 ms; the warm rerun reported `0 timed module
jobs`). Those distinguish a context/scheduling defect from an install or performance problem, which
is why the remedy is native Beam + one slot + the existing focused recipes rather than any new
producer machinery.

**Current-head check available for the next stage.** At `9174ecc1` (this run's baseline),
`just --list` still exposes exactly `check-file` and `test-file`, and `just test-file` with no
selector exits 2 with `expected exactly one .lean source path`. The next executable focused command
for result verification is `just check-file LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`
(or `just test-file` on the same file and its two dependents) under the 60-second focused budget;
the assessment must also close the acknowledged gaps rather than re-derive the implemented loop.

**Acceptance path.** Fresh non-author Kimi/max approach review of this method, then the substantive
result assessment against all five bullets and the real artifacts, then independent result and
delivery review through the native receipt. No source edit, gate rerun, PR retry or new prerequisite
is part of this remedy.

## Current action record

- Occurrence `substantive-loop/0/choose-supported-remedy`, decision `established`.
- Evidence: `docs/beam-feedback.md` (slot/MCP refusal, versioned table, timings), `scripts/setup-beam.sh`
  refusal text, `justfile` public/private split, fresh `just --list` and selector control at `9174ecc1`.
- Next action: advance `choose-supported-remedy` as `established`; the engine then freezes the
  approach snapshot for independent review. Stop at `await-approach-review` and wait for the real
  signed receipt; do not author a verdict or a receipt.



## Status classification

- **Proved / accepted:** the bounded import-basis repair and the three earlier evidence gaps, at
  their exact scoped revisions; hosted CI success at the two heads.
- **Implemented but not independently accepted here:** the feedback loop itself (public
  `test-file`/`check-file`, admission/timing, Beam loop, hooks, T342–T348).
- **Retained unaccepted evidence:** `domain-acceptance-ea32dc76.md` and
  `domain-reader-review-ea32dc76.md`.
- **Unresolved (this run's remaining obligations):** the independent native approach review, the
  substantive fresh non-author Kimi/max assessment of all five bullets against real artifacts, the
  independent result review and the delivery review; and the separate PR/closing reconciliation,
  which depends on those findings and on a credential/setting this environment does not hold.
