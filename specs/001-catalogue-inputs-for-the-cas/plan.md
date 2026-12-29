# Implementation Plan: Catalogue inputs for the computer-algebra roadmap

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The order and the number of the tasks are those of [tasks.md](tasks.md) and not those of this document.

**Branch**: `001-catalogue-inputs-for-the-cas` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/001-catalogue-inputs-for-the-cas/spec.md`

Paths are relative to `LeanCategories/`. `Sem/` is `Catalogue/Semantics/`. `Reg/` is
`Catalogue/Registry/`. Line numbers are of `main` at `443fba9`.

## Summary

The feature adds to the registry the 44 declarations that the kernel task list consumes
(issues #182 to #225). Each declaration is stated at its generating category, from its source,
and enters through `normalized_registry`. Four schema additions carry them: a computation
reference for object applications and binder operations, a result kind with choice fibres, a
structured notation field, and constructor roles. The design decisions are in
[research.md](research.md); the schema is in [data-model.md](data-model.md); the read surface
is in [contracts/registry-additions.md](contracts/registry-additions.md).

The [category versions](https://github.com/dzackgarza/lean-cas-dsl-leaves/tree/main/specs)
and the [kernel roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/category-versions.md)
require the ordinary construction calculus first, not a sequence driven
by specialized research examples. Establish the actual finite diagram,
category-constructor, elementary algebra and ordinary module interfaces
and their chosen presentations, then the action, scalar change with restriction/coextension, free
algebra, graded/filtered/super and complex structures on their stated
domains. Co-develop mutually dependent formal declarations and comparisons.
Preserve the original issue requirements and later research scope. The
formal owner fixes general mathematical definitions; native implementations
and concrete supported computational domains remain separate.

The immediate formal dependency is the exact finite symbolic and graph
interface in the specification: reuse the accepted finite set/subset,
mapping-object, core and cardinality mathematics, add the missing
Symbols literal and finite extent/graph restrictions and their actual
comparisons. Do not wait for completion of the entire catalogue before
the first real computational interface. Expose the cyclic module property
via the actual rank-one cover and selected scalar restriction alongside
the ordinary module interface; no separate module arithmetic is introduced.
The formal registry supplies the typed mathematics. The common contract
retains the computational versions on the actual resolved ports and does
not introduce new meanings of the formal declarations.

## Results and checks

Each row identifies the calculation or development operation that its tasks support. The [task list](tasks.md) gives the examples, negative controls and acceptance commands. The version 0 rows retain the work already demonstrated.

| Milestone | Result | Tasks | Hours |
| --- | --- | --- | ---: |
| v0.1 | Edit a declaration and trace the feedback to the exact source | T001, T002, T003, T342, T343, T344, T345, T346, T347, T348 | 20 |
| v0.2 | Name the objects in a finite diagram | T030, T031 | 4 |
| v0.3 | Resolve multiplication and addition throughout the algebra tower | T004, T005 | 4 |
| v0.4 | Compute direct and inverse images of subsets | T012, T013, T084 | 6 |
| v2.4 | Inspect successive library edits in one resident Lean session | T364, T600, T351, T350, T601, T349, T352, T602, T360, T605 | 33 |
| v2.5 | Reproduce the build and trust checks for a particular library revision | T353, T603, T354, T355, T358, T604, T359, T357, T356, T361, T362, T363, T088 | 39 |
| v2.740 | Evaluate finite subsets, strings and maps from literals | T089, T606 | 8 |
| v2.741 | Use the integers as a countable set | T665, T095 | 2.5 |
| v2.6 | Reject an operation on objects lacking its required structure | T083, T087, T079, T607 | 16 |
| v2.742 | Recover products, automorphism groups and stabilizers from categorical data | T082, T085, T086 | 9 |
| v2.7 | Prove or refute primality, invertibility and polynomial identities | T080, T608, T081 | 12 |
| v2.743 | Certify nonvanishing and regularity of real functions | T609, T610, T042 | 10 |
| v2.22 | Read the same map or subset through its different presentations | T700, T007, T009, T011, T611, T025 | 15 |
| v2.744 | Interpret numerals, subtraction and arithmetic progressions in their domains | T015, T017, T612, T039 | 12 |
| v2.745 | Construct polynomial rings on several variables and compute their dimension | T636, T637, T021 | 2.5 |
| v2.746 | Change the value module of a lattice form | T710, T711, T029 | 4.5 |
| v2.747 | Resolve written forms and binders through their registered operations | T019, T626, T027, T615 | 14 |
| v2.23 | Form opposite and slice categories and interpret relative Spec | T727, T023, T728, T613, T035, T617 | 14.5 |
| v2.748 | Restrict an object or a category by evidence of a property | T729, T614, T725, T726, T033, T616 | 10.5 |
| v2.24 | Carry a chosen generating family, basis or free cover through a calculation | T037, T618, T619 | 12 |
| v2.749 | Forget order structure and compare the order types of well-orders | T712, T713, T717, T041, T714, T715, T716, T620, T621, T622 | 16 |
| v2.29 | Finite limits, colimits and images of sets with their mediators | T718, T719, T720, T721, T434, T723, T623, T722, T435, T724, T624, T436 | 18.5 |
| v2.33 | Powers of cardinals and the order by embeddings | T640, T065, T641, T625 | 7 |
| v2.71 | Ring operations and the scalar action in every universe | T638, T639, T064 | 4 |
| v3.1 | Approximate real and complex values by rationals at a requested precision | T643, T066, T644, T627 | 7 |
| v3.740 | Recover a factorization and greatest common divisor up to associates | T645, T646, T068, T647, T069, T648, T649, T630 | 9.5 |
| v3.741 | Find polynomial roots with multiplicity and select a square-root branch | T642, T067, T650, T651, T070, T652, T653, T629, T654, T628 | 14.5 |
| v3.742 | Truncate a power series and extend its coefficients | T655, T071, T656, T072 | 4.5 |
| v3.2 | Recover the rank and kernel of a linear map given by a formula | T657, T073, T658, T659, T074, T660, T631, T663, T076 | 11.5 |
| v3.743 | Relate a cyclic module to its annihilator and generators | T661, T075, T662, T632, T078, T664, T633 | 12 |
| v3.86 | Forget scheme and metric structure through topological spaces | T046, T634 | 6 |
| v4.740 | View an ideal as a subobject of the regular module | T703, T701, T702, T048, T050 | 7 |
| v4.1 | Recover the module and base ring of a bilinear or quadratic form | T704, T705, T052, T706, T054, T056, T635 | 12 |
| v4.741 | Recover the integral lattice of a cusp or a lattice with additional properties | T707, T058, T708, T060, T709, T062 | 6.5 |

## Technical Context

**Feedback loop (issue #248)**: The bundled tools are `lean-beam` 0.2.0 and `lean-beam-mcp` in
the pinned toolchain. A workspace's producer is a **resident admitted owner** (D-52.1): it is
started once by the admitted lifecycle owner inside the shared admission slot, stays warm across
ordinary iterations, and is released when the owner settles or the workspace is stopped. Clients
attach to that running owner and perform inspection and versioned speculation against it; starting a
second owner for the same workspace, or a raw `lean-beam serve`, is prohibited. The **caller (client)**
applies the real source edit to disk; the owner then synchronizes, checkpoints and refreshes the named
importer — the owner never writes source on the caller's behalf.
Toolchain, store and readiness **preparation** is private and runs only when its required inputs
actually changed — never unconditionally before an ordinary step (D-52.10). `scripts/beam-loop.sh`
is the private lifecycle owner; the official upstream skill is provisioned by `scripts/setup-beam.sh` under the harness
configuration, not copied into the mathematical library. The upstream MCP server is not registered:
it creates its own broker runtime and would bypass the shared admission slot, so the supported path
here is the CLI. The same scripts take a
workspace root from the caller for co-development; they never import a consumer into this
repository's build. `just profile`, `just imports`, `just lint`, `just test-commit` and
`just test-push` use native Lake/Lean facilities and `scripts/lean-admission.sh`, the existing
machine-wide QC admission slot, durable logs and timing records. The admission lock is shared by
interactive, focused, batch, gate and cache producers, so one Lean/Beam producer is admitted
host-wide across worktrees (E10, LC-248-D01); Beam's resident owner takes the same lock.
`just test-file` measures elapsed time from entry through lock acquisition and producer completion
and applies its explicit budget to that whole interval, distinguishing lock-wait timeout from
producer timeout (LC-248-E02). `just test-ci`/`just test` remain the independent full gate.

**Language/Version**: Lean 4, toolchain of `lean-toolchain`
**Primary Dependencies**: Mathlib (`rev = "master"` in `lakefile.toml`, locked in `lake-manifest.json`), BrauerGroup (the absorbed `BrauerGroup` lean_lib)
**Storage**: Lean source files; registry rows through `normalized_registry`
**Testing**: Lean test modules with `example`, `#guard_msgs` and theorems (`Reg/*Tests.lean`, `Reg/*Probes.lean`, `Sem/*Tests.lean`); `just test`
**Target Platform**: Linux, research image `ghcr.io/dzackgarza/sage:develop` (constitution E5)
**Project Type**: Lean library (formal mathematics and its registry)
**Performance Goals**: tier-1 loop of each task under 300 s (constitution E1, E4)
**Constraints**: one admitted Lean producer through the machine-wide shared QC admission slot (E10); no `sorry`, no axiom (M3). T088 precedes later large formalization batches, preserves the separate T001 300-second dependent check, and keeps focused feedback's full entry-to-completion timeout and lock-wait evidence under a 60-second ordinary budget. The pinned bundled Beam/CLI and independent Lake batch verification use distinct roles, never competing defaults; no new semantic service or bespoke protocol is introduced.
**Scale/Scope**: 44 mathematical issues (#182 to #225) and 7 COMPLAINTS.md entries; the
separate #248 feedback-loop amendment (engineering support, not a 45th mathematical input);
100 registered categories; 675 registry rows at `443fba9`

## Feedback-loop design (issue #248)

Phase 1 is extended in place. One private script, `scripts/beam-loop.sh`, owns the supported Beam
CLI lifecycle for a caller's workspace: resolve the pinned toolchain, start **one resident** server
with an explicit session directory behind the shared admission slot, serve only named
inspection/probe subcommands to **attaching** clients, and release the owner when it settles or the
workspace is stopped. A second owner for the same workspace is not started, and the readiness check
is a preparation step that runs only when its inputs changed rather than before every loop
(D-52.10). `scripts/setup-beam.sh` provisions the upstream skill
using the bundled binary's own discovery, reports client state, and refuses raw MCP registration
because that server creates its own runtime outside the shared admission slot; it does not vendor a
second skill into the mathematical library. A companion probe driver consumes JSON results and
prints the current version, diagnostics, goals and classification separately. The repository's
existing lock, cache store, timing writer and log directories remain the only serialization and
evidence mechanism.

The private readiness check (`just doctor`) verifies the pin, cache/store, resources and Beam
readiness **only when those inputs changed**, never as an unconditional step before a loop.
`just beam SUBCOMMAND ...` and `just check-file FILE` use the resident session; `just loop` and
`just test-file` keep their current import-first semantics, gaining a Beam inspection/preparation
step only when explicitly requested. `just profile`, `just imports` and `just lint` call the
native Lake options without editing source (`lake shake --explain`, `lake query`, structured
`lake lean FILE -- -Dlinter...`), while `just test-commit`, `just test-push`, `just test-ci` and
`just test` are separate, progressively stronger gates. The edit-to-result record is written through the existing `build-timings/` writer; no second
report system and no paired timing campaign is added.

The declaration/proof demonstration uses an existing registry module and one real importing module.
A scratch source edit under `.tmp-*` supplies the paired before/after consumer; it is never added to
`LeanCategories/All.lean`, and the final source is restored before the ordinary gate. Negative
controls are existing `#guard_msgs` refusals. Cross-workspace co-development uses only the same
workspace-root argument and does not add a downstream import to this package.

## Phase 52 design: closing the audited acceptance gaps (issue #248)

The merged #249 implementation is retained in full. An independent read-only audit of that
implementation against the five original acceptance bullets found that **no bullet is fully met**:
the capability is largely present and several demonstrations are reproducible, but the installed
harness clause is unproven, several retained records are stale, empty, replayed or overstated, two
status contracts are inconsistent, and the plan/quickstart still designate the batch `just loop` as
Tier 1. This phase is the plan for closing exactly those findings. It changes no mathematical
statement, no acceptance bullet and no audit, and it adds no second implementation surface.

The audit is recorded at `.specify/workflows/runs/ea89d0b9/work.md` §15–§20 (four
independently accepted directions plus a planner-run criterion-5 audit); each decision below names
the finding it answers.

### D-52.1 The complete upstream skill is installed and used from the real harness

- **Owner**: a resident Beam producer is started and stopped **only** by the repository's existing
  admitted lifecycle owner (`scripts/beam-loop.sh` behind the documented `just beam` surface, which
  is documented in `docs/beam-feedback.md` and this plan but deliberately absent from `just --list`).
  The agent's direct operations are client operations against that running owner. Starting a raw
  `lean-beam serve`, `lean-beam-mcp`, or any replacement lifecycle is **prohibited**, because it
  would run a producer outside the shared admission slot; the owner's identity and its settled
  release are recorded. This is the only way the ordinary route reaches Beam operations without
  either exposing a listed private recipe or bypassing admission.
- **Decision**: closing criterion 1 **requires**, mandatorily, (a) the complete upstream
  `lean-beam` skill installed at its actual harness path in the real shared research image by
  `scripts/setup-beam.sh`, confirmed by `--check` output that names the harness, the resolved skill
  path and the bundle/source identity; (b) a real harness-side invocation of the pinned Beam
  workflow on a repository file, recorded with its returned version and diagnostics; and (c)
  reconciliation of existing Lean/LSP workflows into **one supported default**, the pinned upstream
  CLI. The actual inventory found a legacy local `lean-lsp` registration running `uvx
  lean-lsp-mcp` at `~/ai/opencode/configs/config_skeleton.json:158-164` and at generated
  `~/ai/opencode/opencode.json:98-104`, plus four legacy agents referencing `mcp__lean-lsp__*`
  (`skills/lean4/agents/{axiom-eliminator,proof-golfer,proof-repair,sorry-filler-deep}.md`). The
  project-local `.skill/lean-beam` exists, while `~/.config/opencode` and
  `~/.agents/skills/lean-beam` are absent in this image. T349 must refresh that inventory at the
  delivered harness, migrate or disable conflicting registrations and dependent instructions at
  their actual owners, change the configuration source and regenerate the existing config through
  its builder rather than editing only generated output, and retain evidence that exactly one
  default remains. The upstream Beam MCP server and the legacy `lean-lsp-mcp` server stay
  unregistered. A genuine installation or migration blocker leaves criterion 1 **open**; a CLI-only
  disclosure does not close it, and the acceptance map is not rewritten to claim otherwise.
- **Reason**: issue §1 requires the official agent skill "in the real shared research image and
  agents' actual harnesses (native MCP when supported, upstream CLI otherwise)", and acceptance
  bullet 1 requires "The actual installed agent harness uses the pinned native Beam workflow". The
  retained baseline shows a shell invocation and an unconfigured OpenCode skill; MCP would create
  its own broker runtime and run Lean outside the shared admission slot
  (`scripts/setup-beam.sh:83-124`, pinned Beam Setup/MCP transport contract).
- **Excluded**: registering `lean-beam-mcp`; vendoring a second skill into the mathematical
  library; treating an installed binary, a CLI transcript, or a truthful limitation as an
  installed-harness result.

### D-52.2 One status contract for every wrapper subcommand

- **Decision**: the private wrapper returns non-zero whenever the returned envelope reports Lean
  failure — `success: false` or non-empty blocking diagnostics — for `check`, `run-at*`, `sync` and
  `refresh` alike. `run-at*` and `check` already map; the default branch that `exec`s `sync` must
  route through the same mapping. A retained post-change record shows a failed speculation exiting
  non-zero and a `sync` on a document with blocking errors exiting non-zero.
- **Controls**: the contract is accepted only by a **4 × 2 matrix** — `check`, `sync`, `refresh` and
  `run-at` each recorded in a **successful** form (exit 0) and a **failing** form (non-zero). No
  family may be covered by another: a `sync`-only failure record and a `refresh`-only success record
  leave both unmapped in one direction, and a red-only set cannot distinguish the contract from a
  wrapper that always fails while a green-only set cannot distinguish it from one that always passes.
  Each row is accepted on the **pinned serializer's current fields**, never on transport success or
  exit status alone: `result.success`; `result.proof_state.goals` for an open goal;
  `result.diagnostics.counts` and `result.diagnostics.items` (each item's severity and
  `save_blocking`); `readiness.save_ready`, `readiness.blocking_error_count` and
  `readiness.blocking_messages`; and `error.code`/`error.data` for a failed envelope. The historical
  `readiness.blocking_diagnostics` key is **not** part of the current-pin schema and may appear only
  as an additional compatibility field, never as the controlling one. An **open goal** is distinct
  from semantic success, and neither is batch acceptance.
- **Reason**: the issue requires the agent to "distinguish Lean semantic errors from transport,
  timeout, stale-content and environment failures". Today `runs/t091-sync-before-repair.json`
  carries three errors and a populated `blocking_diagnostics` with `exit_status: 0`, and the only
  recorded failed speculation (`runs/t089-probe-run-at-failure.json`) predates the mapping that
  `scripts/beam-loop.sh:221-247` now applies.
- **Excluded**: changing Beam's own envelopes; making a checkpoint or a transport success an
  acceptance verdict; raising timeouts to mask a status defect.

### D-52.3 Inspection is a current-pin operation matrix, and evidence names its event

- **Decision**: "inspection" is satisfied only by the following matrix at the **delivered pin**
  against real repository declarations, with exact workspace and document identity per row group.
  Not every row is one continuous session: `restartWorkspace` ends its owning session, and batch
  producers run separately after owner release, never nested.

  | Required class | Operation | Recorded result |
  | --- | --- | --- |
  | declaration, signature, universe parameters, instance context | `hover`, `signature-help`, declaration print | type, universe binders and instance arguments of a real declaration |
  | definitions | `definition` | defining module and position |
  | references | `references` | call sites in the tree |
  | goals | `goals` at a position | hypotheses and target |
  | document symbols | `document-symbols` | the file's symbol outline |
  | workspace symbols | `workspace-symbols` | cross-file symbol lookup result |
  | outstanding obligations | `todo` | holes, sorries, errors, code actions and incomplete proofs, each classified |
  | semantic traces | request result's `traces` | actual semantic trace payload and its outcome |
  | request timings | native timing field when present, else existing probe `wall_ms` | operation interval and its outcome, never inferred from a later build |

  Each row MUST be accepted on its **semantic content**, not on the presence of an envelope: the
  signature row must show a real declaration's type with its universe binders and instance
  arguments; the definitions/references rows must name a real module and position; the goals row
  must show hypotheses and a target; the symbols rows must return entries; and the `todo` row MUST
  contain **at least one classified item from real repository source**, recording the kind, the range
  and the file. A clean file's empty result may appear only as an **additional** control for a kind
  that file genuinely lacks; an empty or absent result is never the witness, and naming a file where
  nothing was found is not a pass. The witness is taken from the real source as it is: no `sorry`, no
  manufactured hole, no new obligation is created to populate it — the record names which class
  actually returned items and which classes were genuinely empty.
  Successful and failed speculation, versioned `sync`, stale-content controls, checkpoint and
  dependent refresh remain **separate** rows (D-52.2 owns the status contract; the delivered-pin
  record already covers speculation, save, refresh and the `contentModified` control). Continuation
  is conditional, never an ordinary prerequisite: record an ordinary no-handle path, and only when
  exact continuation is useful and supported exercise `run-at-handle`/`run-with` or
  `run-with-linear`, followed by `lean-beam release` for every unneeded handle. After an edit,
  `update`, `sync`, close or restart, discard old handles without salvage and reacquire a fresh
  root when continuation remains useful; released, consumed or invalidated handles must not be
  reused. These use the existing upstream declarations visible in `scripts/beam_probe.py:117-131`,
  not another service. Recovery and checkpoint setup have their own required rows. The supported
  `error.data.recovery_plan` is reserved for the stale-sync/direct-dependency sequence, with exact
  workspace root, `target_path` and `save_deps`; execute only its listed saves/refreshes through the
  owning integration, stopping at the first failure and never inventing missing dependencies. Worker
  failures, including explicit `workerExited`/`workerCrashed` replies, instead use
  `error.data.recovery.kind`: `sync` reopens the affected `uri` from saved
  source; `newHelper` creates a fresh helper on the next request but requires save-state inspection
  before a repeated save; `newBackend` creates a fresh backend after confirmed exit but establishes
  no completion of the failed request; and `restartWorkspace` is the unconfirmed-exit path, where
  the owning session is dropped/stopped with cleanup confirmed and a recorded release before new
  work. A no-reply crash supplies no recovery kind: stop the session and confirm cleanup without
  labelling it `restartWorkspace`. Every loss is tooling, never mathematical, failure, with no
  timeout inflation or cache destruction. `documentClosing` remains an admission refusal while an
  unresolved close-save owns the document; record it if observed, never manufacture or bypass it,
  and preserve supplied `saved`/`operation_response` receipts and `error.data.original_data` with
  their phase. No recovery hint auto-replays, rolls back or erases cleanup failure. Checkpoint setup
  is limited to supported states: effective `moreLeanArgs` and deferred compilation
  (`compiler.postponeCompile`) reject with `saveUnsupportedSetup` before artifacts or traces change,
  with `readiness.reason: "deferredCompilation"` where applicable. Stop and confirm cleanup, then
  use ordinary independently built verification whenever setup or server-sensitive elaboration
  requires independent verification; no stale/eligible substitute or cold build per valid probe is
  introduced. Independently of Shake, checkpoint saves carry the Lake trace of **every workspace
  module in the loaded import closure**. A changed loaded trace rejects with `saveImportsChanged`
  and `error.data.changed_imports`; an unresolved or unrecorded one rejects with
  `error.data.unresolved_imports` where known, with either array allowed to be empty. Prior artifacts,
  traces and `error.data.sync` are preserved, and a rejected `close-save` leaves the document open.
  Refresh the target and retry save rather than re-elaborating an unchanged closure or racing an
  external build against live documents. **Bounded independent speculation** is its own row, not
  T364's two attached clients or T343's one successful and one failed probe. At one accepted
  document version in the resident owner's elaborated context, issue at least two independent
  position-bound `run-at` alternatives sequentially, with distinct payloads at the same or distinct
  positions and no intervening `update`/`sync`/`refresh`/`save` or required continuation. Bind each
  by its recorded invocation (file, version, zero-based LSP line, UTF-16 character and payload),
  retaining `result.success`, goals/messages and classification, including one success and one Lean
  semantic failure; run-at results need not echo version or range. Re-issue one at the old version
  and require `contentModified`/`documentVersionMismatch` with expected and accepted versions. The
  process/memory regime is the existing single admitted owner and its held slot, no second producer
  or external build, doctor memory/disk/process census before and after, and at most one peak-RSS
  observation. The caller interval stays inside 600,000 ms. These are observations, never thresholds
  or latency targets; recovery or `documentClosing` during the row voids it and is resolved before
  re-taking. A truncated
  operation record is completed only by the save from the **same** session, matched on
  `document_progress.updates` and version; otherwise the provenance sentence is removed. Earlier
  evidence is reused only where toolchain, declaration sources, harness and protocol inputs are
  actually unchanged, and is otherwise re-run at the delivered pin.
- **Reason**: issue §1 names signature, universe parameters, instance context, definitions,
  references, goals, document **and workspace** symbols and outstanding obligations, and separately
  requires `todo` for holes, sorries, errors, actions and incomplete proofs; the pinned Beam
  `STATUS.md` "Core Lean Surface" lists `workspace-symbols` and `todo` as supported operations. The
  issue separately requires returned semantic traces and request timings, which are distinct from
  later build intervals; the existing probe's `wall_ms` and retained `traces` fields supply those
  observation surfaces without a new schema. The
  pinned upstream `references/mcts-search.md` at `af3ebb9e7a45ce788762ce1739c5bd0ec165c647`
  (:28-35, :78-85, :113-134) defines `release` as dropping preserved handles, says to release side
  branches aggressively, and requires fresh roots after edit/update/sync, close or restart. At the
  same revision, `docs/SYNC_AND_DIAGNOSTICS.md` sections Worker Errors And Document Recovery and
  Development Checkpoints And Batch Validation distinguishes `sync` recovery from stop-and-confirmed
  cleanup and documents `moreLeanArgs` and deferred-compilation rejection, while `docs/STATUS.md`
  section Sync, Save, And Staleness names `saveUnsupportedSetup` and the full-worker-crash limit.
  The same Sync contract scopes `error.data.recovery_plan` to stale-sync dependencies, assigns
  worker/backend behavior from `error.data.recovery.kind` (`sync`, `newHelper`, `newBackend`,
  `restartWorkspace`), preserves close-save `documentClosing` admission and supplies
  `saved`/`operation_response` plus original error data. It requires refresh-then-save after
  `saveImportsChanged`, not a cold closure rebuild. `docs/STATUS.md:114-121` makes each request
  position/payload-bound, and :135-139 makes separate run-at calls independent rather than hidden
  continuation; their invocations, not a promised result version, are the record bound. The rc2
  record contains only `update`/`goals`, and its save reports `updates: 255` against the
  session's `153`, so neither the inspection family nor the checkpoint provenance is currently at
  the delivered pin.
- **Excluded**: an earlier-pin label as a substitute for a required current-pin row; four
  operations presented as the complete inspection surface; new probe machinery; presenting a second
  save as the completion of the first; `recovery_plan` as a worker/backend discriminator; replay,
  rollback or a close-save-owner/cleanup bypass; manufactured `documentClosing` or broken traces;
  concurrent Lean producers as "independence" or a distinct-position requirement; a new memory
  limit, scheduler or performance threshold.

### D-52.4 Failed cache preparation preserves the same certified entry, and the native cache is evaluated

- **Decision**: demonstrate preservation on the **preparation/replacement** path, not on a source
  compile error. Start from a certified useful entry in the shared store; induce a
  preparation/certification/replacement failure through the existing `scripts/cache-get.sh` — its
  `adopt` path retains an entry that fails certification and its `seed` path leaves the previous
  entry alone when the new tree does not certify or the guarded replacement fails; retain the first
  diagnostic and the non-zero status; then prove the prior entry and its `.complete` marker still
  certify and are **reused** with no unrelated re-elaboration and without deleting or rehydrating
  the store. Record the **actual source, dependency, toolchain, platform and effective-option
  tuple** used for keyed reuse and invalidation, including the real dependency tuple and exact
  external consumer identity with independent mutable traces; demonstrate an affected rebuild when
  that identity changes and reuse when it is unchanged and compatible. In the same task, evaluate
  at the delivered rc2 toolchain the native Lake artifact-cache contract against the shared store
  and that external consumer: `enableArtifactCache` / `LAKE_ARTIFACT_CACHE`, input-to-output
  mappings, on-demand
  and package-level restoration, and `restoreAllArtifacts`. Record either the measured behaviour or
  a concrete current-pin reason the operation is inapplicable to this store layout.
- **Reason**: the criterion names "failure preservation of useful caches" and requires evaluating
  the native cache operations; a Lean error that leaves an unrelated `.olean` in place does not show
  that a failed refill, uncertified candidate or failed replacement preserves a useful shared entry,
  and older "why not Lake" prose predates the rc2 contract.
- **Excluded**: a second cache mechanism; deleting or re-hydrating the shared store to manufacture
  the pair; a generic older-pin inapplicability claim; hydrating the whole cache or rebuilding
  unrelated modules.

### D-52.5a Axiom rejection covers a union population; only the count is content-based

- **Decision**: two populations, stated by their actual set relation.
  **(i) Rejection population** — this MUST NOT be weaker than the existing gate. It is the **union**
  of (a) every constant whose name carries the `LeanCategories` or `CasCatalogue` prefix, exactly as
  `LeanCategories/Tools/AxiomAudit.lean:30-35` filters it, and (b) every constant whose **defining
  module** is a `LeanCategories` module. Branch (a) keeps the tooling covered —
  `LeanCategories.Tools.*` is in it — and branch (b) adds the module-owned declarations whose names
  fall outside both prefixes, such as `AddSubgroup.Completion` in
  `LeanCategories.ForMathlib.AddSubgroupCompletion`. The audit MUST keep rejecting every
  non-permitted axiom in that union, so constitution M3 ("No `sorry`, no project axioms, auditable
  alone") stays unqualified. Generated recursors are **included** here: `.recInfo` is a
  `ConstantInfo` kind, not a ground for exemption from axiom rejection.
  **(ii) Count population** — a `LeanCategories` module that is **not** `LeanCategories.Tools.*` and
  whose constant is **not** a `.recInfo` entry. The emitted declaration count and its independent
  regenerated reference-graph validation are taken over it, because a count is only meaningful over
  stable mathematical content. Because (ii) is defined by module, it **is** a genuine subset of
  branch (b) of (i) — the earlier text's subset claim was false only because rejection was
  prefix-only; the union repairs the relation instead of restating it. The `.recInfo` exclusion
  applies **only** to the count and never to rejection.
- **Fixture modules**: the negative controls cannot be "unselected, unbuilt files", and cannot be one
  module either. A single module cannot be both a normal-content module and a
  `LeanCategories.Tools.*` module; and a constant of the module currently being elaborated has **no
  imported module index** (`Environment.getModuleIdxFor?` returns `none`), so `isContent` cannot
  classify it and the outside-prefix control would be silently dropped. The controls are therefore
  **separately elaborated fixture modules**, each compiled to an olean and **imported** by an audit
  runner that invokes the audit in the resulting environment: (1) a normal-content fixture carrying a
  non-permitted-axiom declaration; (2) a `LeanCategories.Tools.*` fixture carrying one; (3) an
  outside-prefix fixture whose constant name is outside both prefixes while its module is a content
  module; (4) a **genuinely generated recursor** — an inductive in a content fixture whose
  constructor's type mentions a definition carrying a non-permitted axiom, so the compiled recursor's
  own type depends on that axiom and the entry is a real `.recInfo`, never a name that merely looks
  like one.
- **Observed population, decoupled from rejection.** The rejection loop includes the core and tooling;
  `Lean.collectAxioms` and a candidate-shaped audit both transiently depend on all three permitted
  axioms, so that loop can never show an empty or proper set. The **observed** set is taken over the
  **count** population and **rejection** over the **union**; neither loop is narrowed to manufacture a
  result.
- **Core boundary and production owner.** Predicate in
  `LeanCategories/Tools/AxiomAudit/Core.lean` (`…AxiomAudit.Core`, importing only
  `Lean.Util.CollectAxioms` and `Lean.Elab.Command`; declaring `permitted`, `inRejection`, `inCount`,
  `observedAxioms`, `reject`, `emitSummary`). `LeanCategories/Tools/AxiomAudit.lean` keeps
  `public import LeanCategories.All` and re-exports it; the **production control is the existing
  `_lean-axiom-audit` invocation** (`justfile:329-330`), never pruned and not replaced by a redundant
  `RunnerFull`.
- **Fixtures with fixed declarations and expected closures — distinct names in every fixture**, because
  `RunnerReject` imports all of them into one environment and a duplicated `NonPermitted`/`Carrier`
  would collide:
  `ContentClean`: `theorem cleanDef : True := True.intro`, `theorem cleanTheorem : True := True.intro`
  → **no axioms**; `ContentPropext`: `theorem propextOnly : (True ∧ True) = True := propext ⟨And.left,
  And.intro True.intro⟩` → **`[propext]`** (printed, not inferred);
  `ContentViolating`: `axiom NonPermitted : Prop`, `def Carrier : Prop := NonPermitted`;
  `ContentRecursor` (imports `ContentViolating`): `inductive Wire : Type where | mk : Carrier → Wire`
  → `NonPermitted` in the closures of `Wire`, `Wire.mk` and the genuine generated **`Wire.rec`**;
  `OutsidePrefix`: `axiom OutsideNonPermitted : Prop` and `def outsideCarrier : Prop :=
  OutsideNonPermitted` in the namespace `PublicContract` (full names
  `PublicContract.OutsideNonPermitted`, `PublicContract.outsideCarrier`), outside both prefixes while
  the module is a content module;
  `ToolsViolating` (namespace `LeanCategories.Tools.AxiomControls`):
  `axiom ToolsNonPermitted : Prop` and `def toolsCarrier : Prop := ToolsNonPermitted`.
  None is imported by `LeanCategories/All.lean`; none is production source.
  **Expected membership table of the negative runner's count artifact** — `CollectAxioms` inserts an
  axiom's own name into its closure, so each axiom's expected closure is its singleton, never a dash:
  | constant | owning module | kind | expected axiom closure | in rejection | in count |
  | `NonPermitted` | `ContentViolating` | axiom | `[NonPermitted]` | yes | yes |
  | `Carrier` | `ContentViolating` | def | `[NonPermitted]` | yes | yes |
  | `Wire` | `ContentRecursor` | inductive | `[NonPermitted]` | yes | yes |
  | `Wire.mk` | `ContentRecursor` | constructor | `[NonPermitted]` | yes | yes |
  | **`Wire.rec`** | `ContentRecursor` | **`.recInfo`** | `[NonPermitted]` | **yes (rejected)** | **no (count-excluded)** |
  | `Wire.recOn` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.mk.noConfusion` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire._sizeOf_1` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.mk.sizeOf_spec` | `ContentRecursor` | **theorem** | `[NonPermitted]` | yes | yes |
  | `Wire.noConfusion` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.casesOn` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire._sizeOf_inst` | `ContentRecursor` | instance | `[NonPermitted]` | yes | yes |
  | `Wire.ctorIdx` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.noConfusionType` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `PublicContract.OutsideNonPermitted` | `OutsidePrefix` | axiom | `[OutsideNonPermitted]` | yes | yes |
  | `PublicContract.outsideCarrier` | `OutsidePrefix` | def | `[OutsideNonPermitted]` | yes | yes |
  | `LeanCategories.Tools.AxiomControls.ToolsNonPermitted` | `ToolsViolating` | axiom | `[ToolsNonPermitted]` | yes | **no (count-excluded)** |
  | `LeanCategories.Tools.AxiomControls.toolsCarrier` | `ToolsViolating` | def | `[ToolsNonPermitted]` | yes | **no (count-excluded)** |
  Only `Wire.rec` (`.recInfo`) and the two `Tools.*` entries are excluded from the count; every other
  membership flag is rejected and counted, because those declarations are genuine `.axiomInfo`, `.defnInfo`,
  `.inductInfo`, `.ctorInfo`, `.thmInfo` or instance declarations in the count population. The complete
  twelve-entry `Wire` family is what forces the independent count artifact to be generated in its own
  environment rather than asserted against a prose table.
  A generated recursor and a `Tools.*` declaration
  are therefore both **rejected while absent from the count**, while an outside-prefix declaration is
  rejected and counted because it is module-owned.
- **Runners with entrypoints and effect order** (imports and re-exports alone execute nothing, so each
  ends in an explicit `run_cmd`). `RunnerReject` imports only the core plus the four violating
  fixtures and performs **count-artifact generation first, which must succeed and write**
  `docs/evidence/issue-248-fast-rich-feedback/axiom-controls/count-artifact-<rev>.json` (per-constant
  module, `.recInfo` kind, *in rejection* / *in count* flags, `Wire.rec` rejected and count-excluded),
  **then `reject` as the final throwing action** — the write must precede the throw or the artifact is
  lost. `RunnerEmpty` (core + `ContentClean`) and `RunnerProper` (core + `ContentPropext`) each perform
  `reject` first (passing) **then `emitSummary`**. Expected polarities are recorded separately: clean
  and production runners succeed; `RunnerReject` **fails at elaboration** with the thrown report, so a
  successful build of it is a control failure.
  **Lifetime and full-gate compatibility.** `lakefile.toml` declares
  `defaultTargets = ["LeanCategories"]` with **no `roots`**, so every module under `LeanCategories/` is
  compiled by the default target — and `just test`/`test-ci` builds that target and
  `LeanCategories.All` before the no-sorry, vacuity, Mathlib-lint, unused-variable and axiom audits. A
  module that intentionally fails elaboration can therefore **never** be a permanent inhabitant of this
  tree: it would keep the production gate red. The negative runner cannot be "permanently excluded from
  `All.lean`" either, because the All-module gate is itself a requirement and exclusion by exclusion is
  not a resolution. The fixtures and runners therefore have an explicit **lifetime**:
  (1) they are created as **uncommitted scratch modules** at their named locations, never committed and
  never imported by `LeanCategories/All.lean`;
  (2) each is compiled **individually** with `lake build <FixtureModule>` or `lake build <RunnerModule>`
  — not by the default glob — so the deliberately failing runner never enters a production build;
  (3) each is executed with `lake lean <RunnerPath>`, and all artifacts are written to
  `docs/evidence/issue-248-fast-rich-feedback/axiom-controls/` (membership table, count artifact,
  failure report, successful summaries, printed `#print axioms` closures, exact commands and exit
  statuses);
  (4) they are then **retired before `just test`/`test-ci`**, leaving the production tree clean of
  intentionally failing modules, so the full gate builds exactly what it built before and stays green
  on the real library.
  Replay is exact, not permanent: re-materialise the same modules from the recorded fixture
  specification (names, declarations, expected closures, import lists, entrypoints) and repeat. No
  second test framework and no lifecycle daemon is introduced, and no module is permanently excluded
  from the library's complete `All.lean` import.

- **Five controls.** (1) full-production complete rejection via the existing invocation; (2)
  rejection/count exclusion via `RunnerReject`'s artifact plus its failure report; (3) clean empty
  success with `#print axioms` of `cleanDef`/`cleanTheorem`; (4) clean proper success with
  `#print axioms` of `propextOnly` showing `[propext]`; (5) synthetic parser rejection in
  `tests/test_axiom_summary.py`, invoked as
  `scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_axiom_summary.py` and
  added to the existing full `test` selection (`justfile:111-113`), so it cannot be a file that never
  runs; no new public recipe or test framework.
- **Count scoping.** Regenerated-graph equality applies **only** to the production summary, because
  `scripts/reference_graph.lean` imports `All` and cannot see unimported fixtures; each minimal runner
  instead carries a same-environment count artifact or an exact expected count from its named
  declarations. Terminology throughout is **observed axiom set** over the **count population**:
  **a set of axiom names over the count population, never a per-declaration multiplicity** — and never
  an unqualified "audited population".
  No fixture is added to `LeanCategories/All.lean` and none becomes production source; the evidence
  records each fixture's module name, its exact build command, its own runner module and invocation,
  with harness text and the outputs of all five controls.
- **Reason**: the previous text claimed the count was a subset of a prefix-only rejection population,
  which `AddSubgroup.Completion` refutes, and it treated an unbuilt scratch file as a control, which
  cannot affect the imported audit environment at all. Separately, no sequence of "unselected"
  controls could ever show tooling coverage.
- **Excluded**: dropping tooling or `.recInfo` entries from rejection; using the count population as
  the rejection population; a curated or convenience list on either side; relaxing M3; declaring
  negative declarations as production modules.

### D-52.5 The axiom audit emits a machine-readable result

- **Decision**: `LeanCategories/Tools/AxiomAudit.lean` prints a machine-readable summary on success
  — declaration count, the **observed axiom set** actually emitted (a set of axiom names, not a
  per-declaration multiplicity), and a `sorryAx: false` field — and the
  plan's evidence quotes the emitted number. The unsupported "233 declarations" figure is replaced
  by that output or deleted, and the "20,742" figure is attributed to the Mathlib lint audit it
  actually comes from.
- **Controls**: the emitted summary is accepted only when a consumer **parses** it and finds
  (i) a declaration count that an independent count of the **count population** matches,
  (ii) the **observed axiom set is a subset of** the permitted `propext`, `Classical.choice`,
  `Quot.sound` — not equal to all three. The permitted names are an **allowlist** (as both
  `LeanCategories/Tools/AxiomAudit.lean:24-41` and the pinned Lake `Check.lean:964-980` treat them), so a
  sound population may use a **proper subset, or none** of them, and requiring every permitted axiom
  to occur would reject sound mathematics and invite artificial dependencies; and
  (iii) `sorryAx: false`. The **actual** emitted set and count are recorded, not a restatement of the
  allowlist. The populations and every control — violation rejection, the clean empty and proper
  positive runners, and the parser-level truncated/unparseable control — are fixed by **D-52.5a**;
  this decision supplies only the emitted summary's content. Printing the text `sorryAx: false`
  without those checks is not a machine-readable true result.
- **Reason**: the criterion requires "the machine-readable result rather than process-success
  alone"; today the audit's log is eight lines with no output, so "audited and clean" and "audited
  nothing" are indistinguishable. The tool file is not a statement and no mathematics changes.
- **Excluded**: weakening the audit, **widening** the existing allowlist, or suppressing a violation to go green.

### D-52.6 The import diagnostic is exercised only on a settled tree, and decided deliberately

- **Decision**: run the native import analysis on **freshly built artifacts** — the target is the
  changed module `LeanCategories.Catalogue.Semantics.Foundation.Cardinality` (the PR's only removed
  direct import case), **including its full transitive import closure**, so the "out of date oleans"
  refusal cannot occur — and record an explicit decision for every suggestion the native analysis
  returns across that closure, not merely direct imports, **conditional on those results**: a genuine
  missing direct import, **when identified**, is added as an import-only
  edit and verified by that module's focused consumer with affected-rebuild evidence; a deliberate
  public import or deliberate side-effect import, **when identified**, is preserved with
  its recorded reason (a public interface, instance, attribute, notation, registration or
  **metaprogram effect** — the invalidation-reduction objective never licenses deleting those).
  **A fully adjudicated no-addition result is acceptable**: if the real analysis
  returns no suggestions, or only imports already known to be deliberate, the record names the exact
  target, the invoked command and the output, including an empty set, with its adjudication, and the
  task passes — no artificial import defect is manufactured to obtain a positive edit, and an empty
  set is not called insufficient. Any incomplete direct-import set left unrepaired is recorded as an
  open obligation with its evidence. The same record MUST include an explicit compilation-boundary
  decision: stable interfaces belong below frequently edited consumers, production is separated
  from test/profiling imports, and module visibility and boundaries are selected by mathematical
  ownership and the actual dependency structure. A documented no-refactor result is valid when the
  dependency analysis supports it; no module is split solely for speculative performance, and no
  outcome blanket-retains genuinely unused imports.
- **Reason**: the retained runs both exit 1 after the diagnostic reports imports; `lake shake`
  suggestions include `public import Init`-style entries that are frequently false positives for
  deliberate side-effect imports, and this repository's policy forbids automatic import edits. The
  original clause separately requires stable interfaces, production/test/profiling separation and
  ownership/dependency-based boundaries, which import suggestion adjudication alone does not decide.
  Pinned rc2 `Lake/CLI/Shake.lean:18-21` checks the target and all dependencies, :79-99 distinguishes
  public/private and public-meta/private-meta dependencies, :597-618 computes removal edits, and
  :697-756 loads the closure and fails while suggested edits remain; these removal suggestions require
  adjudication, never blanket acceptance.
- **Excluded**: putting broad shake runs or import rewriting in the hot loop; adding imports merely
  to turn the diagnostic green.

### D-52.7 The admission budget matrix states the merged script's real statuses

- **Decision**: re-record `logs/admission-budget-units.log` against the merged
  `scripts/lean-admission.sh` — over-cap ordinary budgets exit 3, malformed or zero exit 2 with the
  `duration-ms:` messages — and update `admission-budget-units.md` and the repeated row in
  `acceptance-22b20c24.md`; historical rows keep their commit label.
- **Reason**: the note presents `rc=2`/`rc=1` from `4c5f4d1e` as "real script output" while the
  merged script returns 3/2 and `tests/test_lean_admission.py:32-34` asserts 3.
- **Excluded**: changing the script's policy statuses to match the stale log.

### D-52.8 The shared hooks are installed and exercised by their intended callers

- **Decision**: install the shared `ai-review-ci` hook through its own installer (or an explicit,
  documented repository install step), then record one real `git commit` invoking `just test-commit`
  on the staged index and one real `git push` invoking `just test-push` on the actual outgoing
  committed refs/diff at the delivered revision, with exit statuses. The pre-push must use the shared
  hook input/base contract: missing or malformed ref lines, invalid or unresolved local/remote object
  identities, and otherwise unusable inputs or base ranges fail with diagnostics and non-zero status
  before any success is reported. Record those red witnesses, distinguishing an explicitly reported
  empty valid outgoing change set from invalid input. Selector rejections are re-recorded at the
  delivered revision, and the untracked-Lean refusals of both recipes gain red witnesses.
- **Reason**: the criterion says "shared hooks … exercised by the intended callers". The retained
  hook evidence invokes the recipes with a temporary index and hand-written ref lines; a dispatched
  pre-push run was demonstrated by the planner, but nothing is installed and no `git commit` has
  ever run the commit tier. `"expected exactly one"` and `"untracked Lean files are present"` appear
  nowhere in the delivered evidence.
- **Excluded**: a second enforcement mechanism; stacking hooks by hand; making the hook recipes
  public.

### D-52.9 The privacy guard is reproducible where it runs

- **Decision**: assert the `just` version the guard's `--json` listing requires where the guard
  actually runs (a CI step or a documented prerequisite), and re-record `just-privacy.log` against
  the **final** justfile. Because D-52.12's documentation change edits the justfile's listing and
  aliases, that edit is ordered **before** the hook and guard recording — or, if it lands later, the
  guard is re-run at the final candidate — so the recorded guard output always describes the
  delivered justfile, with the `just` version identity and the exact output retained. If the guard
  cannot run in the research image, the record states that boundary instead of implying a current
  run.
- **Reason**: the retained log claims `rust-just` 1.58.0; the image has 1.46.0, which rejects
  `--json`, and no 1.58.0 binary exists in the environment, so the guard's verdict is not
  reproducible as recorded.
- **Excluded**: making a private recipe public to satisfy the guard; replacing the guard. An
  unavailable guard may be recorded as an environment boundary, but that boundary **cannot itself
  discharge criterion 3**: the criterion stays open until the guard actually runs against the
  delivered justfile.

### D-52.10 Agent-facing documents route through the public selectors

- **Decision**: `plan.md` and `quickstart.md` define **Tier 1 as the edit loop** — `just check-file`
  and `just test-file` on one file under the 60-second entry-to-completion budget — and keep T001's
  complete dependent check (300 s, `just loop <modules>`) as the separate task-level obligation that
  follows the edit loop. The **whole** validation guide is reconciled, not only its tier row: the
  ordinary route is upstream Beam plus `check-file`/`test-file`; `test-prepare` is named as the
  private preparation owner for changed required inputs only; there is **no unconditional
  `just cache` prerequisite**; and staged, outgoing, CI, independent formal, registry and downstream
  checks are labelled at their actual owners' boundaries instead of being presented as agent hot-loop
  steps. `README.md` and `AGENTS.md` route the agent through the two public selectors; private
  recipes are described only as their owning callers' surface (`test-commit` under pre-commit,
  `test-push` under pre-push, `test-ci`/`test` at CI and delivery, preparation under changed
  inputs).
- **Reason**: the issue says "Make this workflow usable by the agent through the authorized tools,
  not an instruction to bypass private recipes"; criterion 5 says "so the working loop is the
  default". Before this phase the tier rows in `plan.md` and `quickstart.md` named the batch loop
  as Tier 1 (audit §19), and `README.md:133-137` still instructs `just cache`/`just build`, both
  private; this phase reconciles the two feature artifacts and plans the README/AGENTS repair.
- **Excluded**: a competing process document; promoting private recipes to public; removing T001's
  dependent check.

### D-52.11 Criterion 4 is a definition edit plus an additive interface lemma, not a statement rewrite

- **Decision**: the delivered demonstration is recorded as what it is: a substantive
  **definition-body** rerouting of `CardinalLiteral.denote` through the registered cardinality
  functor, an additive `@[simp]` interface lemma `denote_finite`, and the repaired proofs
  `denote_inj` and `cardinality_literal`, with all statements byte-identical to `439a47cc`.
  "Definition/interface edit" is read as definition-of-or-interface: a statement-changing edit is
  **not** required and must not be manufactured. The residual work is evidentiary: record the
  dependent's own red control (delete the rewrite and record the failure), remove the
  `expectRefused` vacuity by distinguishing "evaluation threw" from "goal remained open", correct
  the docstring that still names `Cardinal.mk_fin` where the proof uses `mk_fintype`, and re-execute
  the external consumer (`CasContract.InterfaceTests` built, not replayed) at its own owner. It
  also includes the criterion-4 **source/reuse record** through the repository's existing gate
  (constitution M8/LC-09, `docs/agents/reuse-gate.md`, record fields fixed by
  `specs/002-foundational-corpus-sweeps/plan.md:125-147`) at the delivered pin: the pinned-Mathlib
  declarations re-confirmed at that revision, the live formalization-corpus searches re-issued
  with their surface and actual results, an applicable Loogle/LeanSearch/other discovery row with
  the surface actually used, each plausible candidate opened at its exact repository/commit/path
  and compared for hypotheses, instances, imports and generality, its signature checked through
  the existing `scripts/beam_probe.py run-at`, and the explicit reuse decision for the demonstrated
  definition — direct pinned-Mathlib use with no import, port or newly authored substitute, and
  the full intended generality at its owner/category. A search hit remains a candidate, not
  evidence of the intended mathematics, and an unreachable surface is a boundary, not a negative.
- **Reason**: the audit confirmed the type, both dependent statements and the denotation are
  unchanged, and reproduced the repair from the rebuilt pre-repair blob; the remaining defects are
  in the record and in one negative-test helper, not in the mathematics. The independent review F2
  `9c54c8e1` also finds that FR-053d, this decision and T343 narrow the issue's required reuse gate
  (`original-request.md:81`) to declaration inspection, leaving no #248 owner for the live corpus,
  discovery, candidate or generality record required by `original-request.md:92`. The retained
  record is genuine but earlier-pin and its live counts drift, so its valid source comparisons are
  retained while applicable live searches are re-issued at the delivered pin rather than frozen.
- **Excluded**: weakening or strengthening any statement to produce an "interface" change; touching
  `CuspMorphism`-class decisions; presenting a replayed consumer as an execution; a second search
  service, index, registry or mapping ledger; a second process document; restating OpenAPI paths or
  schemas here; counting an unreachable surface as a negative result; or carrying earlier live
  results forward as current.

### D-52.12 The delivered bundle's records match their claims or say what they are

- **Decision**: every retained record either matches the claim it supports or is relabelled: the
  0-byte stderr is filled or its claim dropped; the replayed downstream consumer is labelled a
  replay until D-52.11 re-executes it; the stale selector log is replaced; checkpoint provenance is
  corrected per D-52.3; the "233"/"20,742" attribution is fixed per D-52.5. Items that cannot be
  recomputed in this VM — the 2.6 GB export digest and any CI run — are recorded as verified at
  their external boundary, never as locally verified.
- **Reason**: a bundle whose prose outruns its artifacts is exactly what the reopened issue is
  about; the criterion-3 audit found four classes of drift in one pass.
- **Excluded**: deleting inconvenient history; claiming an external verification that was not
  performed.

### D-52.13 Native target, profiling and lint diagnostics have current-pin owners

- **Decision**: add current-pin rows, each with a machine-readable artifact consumed as data:
  (a) target/facet identification and `lake query --json` for the exact target output, noting that
  query may build targets and is therefore not a cheap hot-loop read; (b) Lean/Beam profiling of one
  real expensive declaration (`-Dtrace.profiler=true --profile`), retaining its elaboration,
  instance-synthesis and unification observations and reading its cumulative table as data, not
  scored; (c) substantive, defect- and tier-appropriate lint selection using `lake lint`'s
  builtin linter selection and `--code-quality` in the appropriate tier, with per-module counts or
  per-declaration findings consumed as data, policy deciding whether actual findings fail a gate, and
  exit zero **not** evidence of zero findings. A missing, malformed, truncated or incomplete report is
  rejected as invalid evidence, never treated as zero violations. A module selection never runs the
  entire package custom lint driver merely because a module was selected: the selector narrows builtin
  lints, not the package's custom driver. Finally, (d) the independent formal
  check, which requires **all** of: `judgement: accepted`; **`sandboxed: true`**; successful
  `check_axioms` and `kernel_reports` entries for the relevant target reporting only the permitted
  axioms; the **exact source and toolchain identity** of the checked tree; and the exact local or
  hosted-CI artifact carrying them. The retained rc2 verdict is `sandboxed: false`, so an
  **unsandboxed replay is supporting evidence only** and cannot discharge this row; an operational
  failure of the sandbox is not a Lean rejection and is reported as an operational failure. `lake comparator`
  remains **conditional** on a real trusted challenge statement existing at its owner; it is never
  manufactured to fill the row. These rows sit beside D-52.6's deliberate `lake shake` decision and
  the repository's existing formal audits, which are preserved.
- **Reason**: acceptance bullet 2 names "native import/target/profiling/lint diagnostics" and
  requires "the machine-readable result rather than process-success alone". The original native-quality
  clause also fixes defect/tier selection, the builtin-versus-custom-driver boundary and report integrity;
  report-as-data alone does not preserve those obligations. The retained profile record is rc1 while the
  baseline is rc2, and the current-pin bundle has no row for target or profiling at all.
- **Excluded**: a profiling campaign, performance thresholds, statistical reporting, latency gates,
  a second lint driver, or suppressing a finding to go green.

### D-52.14 LC-248-D01/E02 are discharged by named witnesses, not by the cap alone

- **Decision**: two retained witnesses discharge the audit's D01 and E02 findings, and they are
  distinct from the budget-cap matrix of D-52.7. Both witnesses are **paired records** in one file,
  `docs/evidence/issue-248-fast-rich-feedback/admission-d01-e02.md`, inlining both records and
  writing the predicates beside them.
  **D01 (one host-wide identity)**: two producers in *different worktrees*, both at the delivered
  revision, contend for the default lock. Each record MUST carry the canonical lock **`dev:inode`**
  (`stat -c %d:%i`), the producer's **`cwd`**, **`pid`** and **revision**, and the holder's
  **acquisition, release and `status=0`**. The accepted predicate is **identity**: both records name
  the same `dev:inode`, which is what the original red witness falsified (two worktree-local locks,
  same device, different inodes). Serialization alone is *not* the witness.
  **E02 (deadline placement, holder success preserved)**: with the holder running, the focused
  selector's clock starts at entry. **Two branches are distinguished, and each has its own
  predicate** — an expiry has no acquisition, so an acquisition field must never be required of it:

  - *Acquiring waiter* (serialized success): `waiter.entry_ms < holder.released_ms ≤
    waiter.acquired_ms`, with the waiter's own `status=0` and successful result after the holder
    released.
  - *Expiring waiter*: `holder.acquired_ms < waiter.entry_ms` (the holder already held when the
    waiter started) and the waiter's expiry falling **before** the holder's release, evidenced by
    `status=124`, `admission_timed_out`, `producer_was_not_started=true` and the **declared total
    budget** in the record; the holder's subsequent release carries `status=0` **and its successful
    result**.

  A later uncontended success is not a substitute for either observation. A focused uncontended
  **positive control** accompanies the pair. The scripts must therefore record `dev:inode`, `cwd`,
  `pid`, revision and the holder's release; a record that cannot supply them is not a witness.
- **Reason**: `LC-248-D01` and `LC-248-E02` are the two findings the specification audit raised at
  filing, and the existing evidence covers the budget units and a same-lock expiry but neither a
  cross-worktree contention pair nor the held-lock entry-to-completion witness at the delivered
  revision.
- **Non-overridable maximum**: the ordinary 600,000 ms maximum is a **policy constant, not a
  configuration**. Raising it by environment (`LEAN_ADMISSION_MAX_BUDGET_MS`) or any other
  configuration MUST be **rejected or clamped to 600,000 ms before the producer starts** for an
  ordinary caller; only the explicit delivery/CI boundary may exceed it. The regression is a focused
  test in `tests/test_lean_admission.py` that sets `LEAN_ADMISSION_MAX_BUDGET_MS=3600000` together
  with `LEAN_ADMISSION_BUDGET=1h` **and clears or sets `LEAN_ADMISSION_BOUNDARY=ordinary`** — the
  full-gate justfile exports `LEAN_ADMISSION_BOUNDARY=delivery` (`justfile:104`), so a test that
  inherited it would be exempt — asserts the policy status **3**, and asserts the producer never ran.
  A separate **delivery positive control** keeps the explicit larger allowance working, and T362's
  `just test-ci` exception is preserved. The task must establish this from the script's real ignition/control flow
  (`scripts/lean-admission.sh:71-76`), not from the variable's spelling.
- **Excluded**: a second admission mechanism; raising a budget to make a witness pass; treating an
  uncontended run as a contention witness; leaving the cap overridable by configuration.

### D-52.15 The phase closes with one integration and delivery task at the exact candidate

- **Decision**: Phase 53 ends with **two named tasks**. **T362** (final integration and delivery)
  owns the final state, because the
  intermediate tasks each change Lean source, scripts, tests or the justfile and therefore invalidate
  each other's verification. Before that run, **T354** owns the private CI recipe wiring: `test-ci`
  delegates to the shared Lean QC profile's actual
  `just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . test-ci`, retains the image lock and every
  repository-specific mathematical audit, and compiles production early before expensive engine
  setup; no copied shared-recipe subset or name-only gate is permitted. **T362** then runs, at the
  final candidate and only there: early production compilation before expensive engine setup; the
  ordinary batch build of affected targets; the full `just test-ci` boundary, exercising its actual
  shared-profile delegation together with all repository-specific mathematical audits and retaining
  every relevant stdout/stderr, exit status, elapsed time and result; the exact downstream consumer
  result at its own owner; and assembly of the evidence the independent approach, result and delivery
  assessments consume. Record-level reconciliation (D-52.12) is
  **T363**, which runs after T362 because before it there are no final records to reconcile. T088's
  umbrella closure is defined over **T342–T364**, and that range appears in **both** governing
  orders — T088's own refinement list in `tasks.md` and the repository-wide Groundwork band in
  `specs/002-foundational-corpus-sweeps/tasks.md`. The order is a **dependency order, not an
  ascending-ID order**: **T364 comes first**, before T349, because it replaces the lifecycle that
  T350/T351/T360 observe; then the sequence **T364 → T349–T353 → T354 → T355–T360 → T361 → T362 →
  T363** — exactly what feature 002 selects after the already-checked T342–T348, with **T354 appearing
  once**, before **T361** (hook install and the real commit/push, which must see the final justfile),
  and **T362/T363 after every production edit**. The M11 selector therefore reaches and completes the
  whole sequence and cannot close the umbrella on an earlier range.
- **Reason**: the plan review found that no task owned the final ordinary batch, full CI result,
  exact downstream result or the independent assessment, that T354 pushed an intermediate revision
  while no final delivery step existed, and that the record reconciliation preceded the records it
  was meant to reconcile. The original CI row independently requires shared-profile delegation,
  exact-candidate complete acceptance and production compilation early before expensive engine
  setup; naming a repository-local `test-ci` recipe does not by itself provide those behaviors.
- **Excluded**: a second delivery pipeline; publishing a plan as a substitute for the implementation
  obligations; closing #248 from a green CI report alone.

### Ordering and scope of this phase

Phase 52 extends the T001 umbrella in place and follows Phase 51 in execution order; it does not
create a second queue, a competing order, or a new semantic service. Its repairs precede later
large formalization batches because constitution E1 makes the slow tier-1 loop the dependency of
dependent work. Every task keeps the five original acceptance bullets verbatim, the no-sorry,
axiom, vacuity, Mathlib-lint and unused-variable audits, the owner-directed box scope, and the
current dependent-consumer bound (`lean-cas-dsl-leaf-contracts@1c598685…` as evidence at its own
owner, never as mathematical authority here). Sibling obligations #118, #144, #148/#149, #150, #160
and #245 are coordinated with, never duplicated or undone.

## Constitution Check

| Article | Check for this feature | Status |
| --- | --- | --- |
| M1 | Every declaration is mathematics of this repository; no kernel input shapes it | pass: requirements come from the issues and their sources |
| M2 | Each FR cites its source; each task compares clause by clause | pass by task acceptance |
| M3 | No `sorry`, axiom or `native_decide`; `just test` at the milestone | pass by task acceptance; the `native_decide` sites of `Reg/PresentationProbes.lean` and `Reg/ComparisonProbes.lean` are removed by feature 002 T129 |
| M4 | Each operation at its generating category; rows above it are restrictions | FR-001, FR-006, FR-007, FR-018, FR-019 |
| M5 | Total operations; domain evidence; numerals as universal images | FR-004, FR-006, FR-007, FR-018 (ℕ subtraction on $b \le a$) |
| M6 | A cell for every parallel route; chosen data never from existence | FR-001, FR-002, FR-015, FR-017, FR-019 |
| M7 | One field per meaning; schema changes owned here | data-model.md: references by existing rows; notation migrates `name` |
| M8 | Search record per issue | first task of each issue |
| M9 | Formal authors use the owning issue and mathematical sources; acceptance cases never shape a definition | Source review and reuse record per task |
| M10 | Independent review of each change | task acceptance includes review by an author who did not write the change |
| M11 | Repository-wide definition-first Spec Kit order (002 tasks.md); actual prerequisites first | pass; the #248 feedback extension is a prerequisite of dependent work, not a change to definition-first mathematical order |
| M12 | Record observed failures with the five-field workaround record where applicable | pass; this is development tooling and adds no mathematical defect or workaround; the Actions-PR delivery block is recorded in its evidence file, not worked around |
| M13 | Distinguish implementation evidence, source review and consumer acceptance | pass; Beam diagnostics, checkpoints and probes are development feedback only, never mathematical or acceptance authority |
| E1 | Bounded real focused elaboration and full dependency check | T001, T088 |
| E2 | Public mathematical interfaces tested without mocks | Named acceptance modules per task |
| E3 | Corrections preserve the lessons in CONTRIBUTING.md | Review each correction against the applicable LC rules |
| E4 | Short focused edit/check cycles before widening work | T001, T088 |
| E5 | Use the shared research image and its pinned dependencies | Feature 002 T131 |
| E6 | Durable logs identify the tested revision and outcome | T002 |
| E7 | Timing records retain run, revision, environment and input | T003; `scripts/build-timing.sh` |
| E8 | Optimize observed bottlenecks, not guessed performance | T088: repair concrete obstructions to the real edit loop |
| E10 | One admitted Lean producer; forward Git history; repository-local state | T001, T088, feature 002 T131; explicit pathspec commits |

These checks are requirements for execution, not evidence that unfinished tasks have passed.
No constitutional exception is authorized.

## Initial finite interface and rich feedback

T089 owns FR-054, after the exact predicate/extent prerequisites and groundwork
identified in tasks.md under the repository-wide M11 order.
It extends the existing Foundation Objects, Morphisms, FiniteObjects,
FiniteSubsetLiterals and Cardinality modules with the missing mathematical
interfaces and the focused tests named by T089. The ordinary finite
representation is a comparison with the actual subtype extent, not a
replacement for it. T088 owns FR-053/US10 and preserves T001–T003, with
acceptance SC-012; neither task is marked complete by successful setup.

## Checks of this repository

| Tier | Command | Source |
| --- | --- | --- |
| Tier 1 (edit loop) | `just check-file FILE` and `just test-file FILE` on exactly one file; 60 s entry-to-completion covering admission wait and producer time (public) | issue #248 §1/§3; constitution E1, E4 |
| Task-level dependent check | `just loop <modules>` (T001) for each changed module and its test modules, **after** the edit loop, when the task needs the complete dependent check | `TODO.md` "One Lean process"; constitution E1; T001 300 s |
| Full gate | `just test` (build, `lean-no-sorry`, vacuity audit, Mathlib lint audit, unused-variable check, axiom audit) | `justfile` |
| CI | `just test-ci` on push | `.github/workflows/ci.yml` |

Every task passes tier 1 at each change. CI runs the full gate on push; T042 is
the final full-gate milestone on main.

## Search before authoring

The first task of each issue runs this search and writes the record in the issue (constitution
M8); for #212 to #225 the search is the first step of the one task of the issue: `python scripts/formalization_corpus.py search '<query>'` under each formulation, Mathlib
(Loogle, `#find`, source tree), and the broader ecosystem. The table lists the Mathlib notions to
look for.

| Issue | Mathlib notions and queries |
| --- | --- |
| #193 | `MagmaCat`, `AddMagmaCat`, `Semigrp`, `AddSemigrp`, `MonCat`, `AddMonCat`, `forget₂ SemiRingCat AddCommMonCat`, `Mul`, `Add`, `npow` |
| #200 | `Subobject`, `MonoOver`, `Subobject.underlying`, `Subobject.mk`, `Subobject.underlyingIso` |
| #185 | `CartesianClosed`, `exp.ev`, `Polynomial.eval₂`, `Matrix.mulVec` |
| #183 | `ZMod.natCast_self`, `Fin.mk`, `Nat.decLt`, `Fintype.decidableForallFintype`, `DecidableEq` |
| #191 | `Set.image`, `Set.preimage`, `Set.range`, `Set.image_subset_iff`, `Set.mem_def`, `CategoryTheory.Subobject`, `Topos` (any power-object formalization) |
| #186 | `AddMonCat`, `Limits.IsInitial`, `Zero` |
| #194 | `AddMonoidWithOne`, `Nat.cast`, `Nat.castAddMonoidHom`, `Int.cast_natCast`, `Under`, `Nat.cast_zero`, `Nat.cast_one` |
| #184 | Mathlib notation classes (`abs` notation `|a|`, `HDiv`, `Finset.card` notation) |
| #189 | `MvPolynomial`, `MvPolynomial.instCommRing`, `CommRingCat.of`, `ringKrullDim`, `MvPolynomial.ringKrullDim` |
| #198 | `Opposite`, `CategoryTheory.op`, `AlgebraicGeometry.Scheme.Spec`, `Spec.map`, `Over.mk`, `Over.forget`, `nonZeroDivisors`, `Set.compl` |
| #188 | `Polynomial.eval`, `Polynomial.aeval`, `Under.mk`, `Set.range`, `Function.Injective` |
| #190 | `Finset.sum`, `Finset.prod`, `tsum`, `Summable`, `intervalIntegral`, `Filter.Tendsto`, `tendsto_nhds_unique`, `PowerSeries` |
| #192 | `ModuleCat.ofHom`, `ModuleCat.Hom.hom`, `LinearMap.compr₂`, `LinearMap.BilinForm`, `QuadraticForm.comp` |
| #187 | `WalkingPair`, `WalkingCospan`, `WalkingSpan`, `WalkingParallelPair`, `Limits.Fan.proj` |
| #197 | `ObjectProperty.FullSubcategory`, `Functor.Fiber`, `FullSubcategory.lift` |
| #196 | `Arrow`, `Arrow.leftFunc`, `Arrow.rightFunc`, `Core`, `Core.inclusion`, `Over.forget`, `Under.forget`, `CategoryOfElements.π`, `Subobject.underlying`, `evaluation`, `opOp` |
| #182 | `Basis`, `Module.Finite`, `Module.Free`, `Module.rank`, `Submodule.span`, `Function.Surjective`, `Classical.choice` |
| #199 | `nsmul`, `Set.range`, `sub_eq_add_neg`, `Nat.sub`, `tsub` |
| #195 | `Preord`, `PartOrd`, `LinOrd`, `SemilatSupCat`, `SemilatInfCat`, `Lat`, `BddLat`, `BoolAlg`, `SupHom`, `InfHom`, `LatticeHom` |
| #201 | `Crystal` (`Exceptional/Mathlib.lean`), crystal, Kashiwara operator, `forget` |
| #202 | `AlgebraicGeometry.Scheme.forgetToTop`, `TopCat`, `forget TopCat`, `TopologicalSpace` |
| #203 | `Ideal`, `Submodule`, `Submodule.subtype`, `Subobject.mk` |
| #204 | `ObjectProperty.FullSubcategory`, `ObjectProperty.ι`, `CategoryExpr.refine`, `structuralEdges` |
| #205 | `LinearMap.BilinMap`, `CategoryTheory.Grothendieck.forget` |
| #206 | `QuadraticMap`, `QuadraticModuleCat` |
| #207 | `ModuleCat.extendScalars`, `ModuleCat.restrictScalars`, `ModuleCat.extendRestrictScalarsAdj`, `CategoryTheory.Grothendieck`, `forget₂ CommRingCat RingCat` |
| #208 | `CuspObject`, `Subgroup.FiniteIndex` |
| #209 | `ObjectProperty.ι`, `QuadraticForm.PosDef`, signature |
| #210 | `ObjectProperty.ι`, `Module.Free`, `Module.Finite` |
| #211 | `RingCat`, `ModuleCat`, universe polymorphism of `NamedRings`, `Operations.scalarAction` |
| #216 | `Cardinal.power`, `HPow Cardinal Cardinal`, `Cardinal.mk_set`, `Cardinal.natCast_pow` |
| #212 | `exists_rat_btwn`, `Rat.cast`, `abs_sub_lt_iff`, approximation, `Real` decimal expansion |
| #215 | `Complex.cpow`, `Complex.log`, `Complex.arg`, square root on `ℂ`, branch cut |
| #213 | `UniqueFactorizationMonoid`, `UniqueFactorizationMonoid.normalizedFactors`, `NormalizationMonoid`, `Int.instUniqueFactorizationMonoid`, `Int.normalize` |
| #214 | `Prime`, `Int.prime_iff_natAbs_prime`, `Ideal.span_singleton_prime`, `Ideal.IsPrime`, `Nat.Prime` decidability |
| #218 | `Polynomial.roots`, `Polynomial.rootMultiplicity`, `Polynomial.count_roots`, `Polynomial.mem_roots`, `Polynomial.rootSet` |
| #219 | `PowerSeries.trunc`, `PowerSeries.X`, `Ideal.Quotient.mk`, `Ideal.Quotient.mkₐ`, `Ideal.span` |
| #220 | `PowerSeries.map`, `algebraMap ℚ ℝ`, injectivity of `PowerSeries.map` |
| #221 | `IsUnit`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.GeneralLinearGroup`, `Matrix.det` |
| #217 | `LinearMap`, `IsLinearMap`, `LinearMap.pi`, `Matrix.toLin'`, `LinearMap.toMatrix'`, `LinearMap.ker`, `LinearMap.range` |
| #222 | `ZMod`, `ModuleCat.of ℤ (ZMod n)`, `AddCommGroup.toIntModule` |
| #223 | `Polynomial.derivative`, `Polynomial.derivative` as `R[X] →ₗ[R] R[X]`, `LinearMap.ker` |
| #224 | `Denumerable`, `Denumerable.ofNat`, `Encodable`, the `Denumerable ℤ` and `Denumerable ℚ` instances |
| #225 | `Ideal.span`, `Module.annihilator`, `Submodule.annihilator`, `Ideal.span_singleton` |

## Files and registry rows per requirement

Each row gives the files to add or change and the registry rows. New modules are imported in
`LeanCategories/All.lean` by the same task (constitution M9).

### FR-001 (#193): one multiplication, one addition

- `Sem/Algebra/Catalogue/Magmas.lean`, `Sem/Algebra/CatalogueRegistration.lean`: add
  `op.magmas.mul` (`·`) at `cat.magmas` and `op.additive_magmas.add` (`+`) at
  `cat.additive_magmas`.
- `Sem/Algebra/MonoidOperations.lean` (`op.monoids.mul`, `op.monoids.one`),
  `Sem/Algebra/AdditiveOperations.lean` (`op.additive_monoids.add`), `Sem/Algebra/Semirings.lean`
  (`op.semirings.mul`, `op.semirings.add`, `op.semirings.pow`), `Sem/Algebra/NamedRings.lean`
  (`op.rings.mul`, `op.rings.add`, `op.rings.neg`, `op.rings.pow`): set `refines` to the owner
  along the stated route (`Reg/Entry.lean` `OperationEntry.refines`), with the agreement theorem.
  `op.groups.inverse` stays the owner of the inverse; `op.rings.neg` refines the negation of
  additive groups, which is added at `cat.additive_groups`.
- `Sem/Algebra/MonoidOperationAgreement.lean`: the agreement theorems for whole families
  (extend `ring_mul`).
- `Sem/Algebra/Ports.lean`: add structural `fun.additive_monoids.semigroup`,
  `fun.additive_semigroups.magma`, `fun.additive_magmas.sets`; add structural
  `fun.semirings.additive_commutative_monoid`; set `fun.additive_groups.to_groups` to
  `structural := false`.
- `Sem/Algebra/ComputationDerivations.lean`: cell `cell.rings.additive_monoid.routes` for the two
  routes $\mathbf{Ring} \to \mathbf{AddMon}$.
- `Sem/Algebra/...` row of `cat.magmaswithtwooperations`: its two magmas as structural functors.
  The category is opaque today; the task replaces the opaque expression by the atom of Mathlib's
  ring-like structure with two operations (`Mul`, `Add` on one carrier) so that the functors are
  rows.
- Tests: `Reg/OperationBindingTests.lean` (one binding per symbol on each route).

### FR-002 (#200): the cycle through `Subobjects(Sets)`

- `Sem/Foundation/Subsets.lean`: cell `cell.sets.whole_subset.domain` ($\mathrm{dom} \circ
  \mathrm{whole} \cong 1$, identity components); theorem that $\mathrm{whole} \circ \mathrm{dom}$
  is not isomorphic to the identity (counterexample: $\emptyset \subseteq \{0\}$ has domain
  $\emptyset$, while the identity keeps the ambient $\{0\}$).
- `Reg/Semantic.lean`: validation that each structural cycle carries a cell to the identity.
- Tests: `Reg/RouteSearchCompleteness.lean`, `Reg/RouteDiscovery.lean`.

### FR-003 (#185): computation reference of an application

- `Reg/Computation.lean`: constructor `ComputationRef.application (object : ObjectId)`; resolution
  to `ObjectEntry.application`.
- `Reg/Semantic.lean`: validation of the new reference in derivations.
- Tests: `Reg/ComputationProbes.lean` (a derivation with target
  `obj.sets.polynomials#application`).

### FR-004 (#183): proof procedures of literal obligations

- `Reg/Entry.lean`: `GraphLiteralEntry.evidence : Name`; `LiteralEntry.closing : Name`; the
  `NumeralEntry` docstring states that numerals are images of initial maps only (research D24).
- `Sem/Foundation/Morphisms.lean`: delete the numeral row `num.sets.fin`; give `obj.sets.fin` the
  inclusion `Fin.val` into ℕ, the admission `finPoint` and the evidence `k < n` by decision on ℕ.
- Graph-literal rows: evidence of totality and distinct arguments by decision over the finite
  domain with decidable equality.
- Literal rows: closing procedure by the decidable equality of the literal type.
- `Sem/EvidenceTests.lean`: the numeral `7` of `ZMod 7` is accepted and equals `0`; the position
  `7` of `Fin 7` is refuted; `7 < 12` is proved; a graph literal on `Fin 3` is settled; an open
  statement stays unsettled.

### FR-005 (#191): power-object maps

- In `Sem/Foundation/PowerSets.lean`, preserve the existing Sets carrier (`Type`),
  $P X=\operatorname{Set} X$, $1=\operatorname{Fin}1$, $\Omega=\operatorname{Prop}$.
  Register the following Sets morphism rows before `pow.sets` (name is the final ID segment,
  declaration namespace `CasCatalogue.Foundation.PowerSets`).

  | Field | Row ID | Declaration | Full dependent signature |
  | --- | --- | --- | --- |
  | member | mor.sets.member | member | $\forall X, X\times P X\to\Omega$ |
  | extent | mor.sets.extent | extentInclusion | $\forall X, A:1\to P X, \{x:X\mid x\in A(0)\}\to X$ |
  | image | mor.sets.image | image | $\forall X,Y,f:X\to Y, 1\to P Y$ |
  | inverseImage | mor.sets.inverse_image | inverseImage | $\forall X,Y,f:X\to Y, P Y\to P X$ |
  | transposeAt | mor.sets.transpose_at | transposeAtMap | $\forall S,X,p:S\times X\to\Omega, S\to P X$ |

  Use the existing extent subtype as the source of its inclusion. Define `imageFactor` by
  `Set.rangeFactorization`, prove `extentInclusion_mono`, `imageFactor_comp` and
  `image_eq_directImage_univ` (use `Set.image_univ`).
  Implement `inverseImage` with `Set.preimage` and prove `directImage_le_iff`
  using `Set.image_subset_iff`. Define `untransposeAtMap` and the equivalence
  `transposeAt`; prove `untranspose_transposeAt`, `transpose_untransposeAt`,
  `transposeAt_terminal`, `transposeAt_stage`, `transposeAt_preimage` and
  `member_preimage` with the equations in FR-005. These laws are direct Lean declarations,
  not additional computation rows.
- In `Reg/Entry.lean` migrate the existing `PowerObjectEntry` as specified in the data model.
  The five fields in `pow.sets` are the table's MorphismIds; `directImage` is the existing
  direct-image declaration name (not optional), `imagePreimageAdjunction` names
  `directImage_le_iff`. In `Reg/Semantic.lean`, resolve the five rows in the same category
  and compare each complete dependent type against its table signature with rigid universally
  quantified parameters, not merely its codomain. Form the expected types from the existing
  category carrier, registered power-object and omega types, terminal source and point,
  product and subtype. Keep the existing full direct-image and other retained-field checks;
  check the exact universally quantified adjunction type using the actual resolved actions
  and subset propositions. Reject missing/wrong-category rows and wrong signatures/theorem types.
  `SemanticEntry.declarations` lists truth, point, transpose, empty, singleton, terminal,
  directImage and imagePreimageAdjunction; `totalityDeclarations` lists the same except the
  theorem. The five morphism rows own their declaration/totality checks. Snapshot integrity
  checks these same-category references. Migrate existing callers and the direct-image refusal
  tests (remove `some`); release and repin the changed interface, no parallel registry.
- In `Sem/Foundation/Subsets.lean`, prove `member_extent_contains` for the selected mono
  `⟨Arrow.mk (extentInclusion X A), extentInclusion_mono X A⟩`: the predicate in
  `(subsetContains.obj (Core.mk M)).2` agrees pointwise with `member X` at `(x,A 0)`.
- Tests: in `Sem/FiniteSubsetLiteralTests.lean`, apply the actual registry-resolved
  declarations and adjunction to the finite example specified in T013; retain the five
  existing red assertions. In `Sem/Foundation/PowerSetsTests.lean`, retain
  global/specialized direct-image refusals and refuse a swapped/wrong-signature
  morphism row and wrong adjunction type. Check the general law declarations in Lean
  and the integer range witnesses in T013. The existing `Reg/LiteralDomainProbes.lean`
  checks unique literal-domain selectors, not power-object signatures; retain it unchanged.

### FR-006 (#186): the numeral of additive monoids

- `Sem/Algebra/AdditiveOperations.lean`: row `num.additive_monoids` with declaration
  $0 : 1 \to A$, the image of the unique map from the zero monoid.
- Tests: `Sem/EvidenceTests.lean` (`0` in $\mathbb{Q}^n$ reads as the zero vector).

### FR-007 (#194): numerals of semirings and rings

- `Sem/Algebra/AdditiveOperations.lean`: object `obj.additive_monoids.naturals` ($\mathbb{N}$);
  category row `cat.additive_monoids_with_one` = `coslice(cat.additive_monoids,
  obj.additive_monoids.naturals)`; numeral row `num.additive_monoids_with_one` (image of $k$ under
  the unique map $\mathbb{N} \to A$ that sends $1$ to the chosen element).
- `Sem/ConstructorRegistration.lean`: structural coslice forget for `ctor.coslice`.
- `Sem/Algebra/Semirings.lean`: functor $S \mapsto (U_+(S), 1)$; `num.semirings` as restriction.
- `Sem/Algebra/NamedRings.lean`: `num.rings` restriction theorem for $k \in \mathbb{N}$
  (`Int.cast_natCast`); theorems for $0$ and $1$.
- Tests: `Sem/EvidenceTests.lean`.

### FR-008 (#184): written forms of morphisms and methods

- `Reg/Entry.lean`: `NotationForm` and the single notation field on rows declaring written
  forms, using the typed patterns in data-model.md (including construction forms).
- `Reg/Semantic.lean`: the projected index from written form to rows; refusal of two rows with one
  form at one owner; refusal of a notation equal to the function-call form of `name`.
- Rows: absolute value (`|x|`) and square root in `Sem/Algebra/NumberSystems.lean`; cardinality
  (`|X|`), `image`, `coefficient` and `derivative` (`Sem/Algebra/Differentials.lean`); division
  (`/`).
- Tests: `Reg/PresentationProbes.lean`.

### FR-009 (#189): multivariate polynomial rings as commutative rings

- `Sem/Algebra/Polynomials.lean`: `obj.commutative_rings.mv_polynomials` for $(R, \sigma)$ with
  `refines` to `obj.rings.mv_polynomials`, and the comparison to the base ring of
  `obj.algebras.mv_polynomials`.
- Tests: `Sem/PolynomialContractTests.lean` (Krull dimension applies to $\mathbb{Q}[x, y]$).

### FR-010 (#198): Spec, complements of zero, objects of a slice

- `Catalogue/Constructors.lean`, `Sem/ConstructorRegistration.lean`: `ctor.opposite` with
  signature `#[.category]` and its functorial action.
- `Sem/Algebra/Schemes.lean`: functor rows `fun.commutative_rings.spec` on
  `opposite(cat.commutative_rings)` to `cat.schemes`, and the relative Spec to
  `cat.schemes_over`; `functorPresentation` of `obj.schemes_over.spec_polynomials` and
  `obj.schemes_over.spec_mv_polynomials`; notation `Spec`.
- `Sem/ConstructorRegistration.lean`: structural slice forget for `ctor.slice`; object
  constructor `Over.mk` of a slice with notation `X in C/Y`.
- `family.schemes_over_ring`: structural fibre inclusion.
- `Sem/Algebra/Polynomials.lean`: construction `nonzero` of an object with zero, with inclusion
  and admission; `obj.sets.nonzero_polynomials` as its value; notation `X ∖ 0`.
- Tests: `Sem/PolynomialPresentationEvidenceTests.lean`, `Reg/PresentationProbes.lean`.

### FR-011 (#188): reading rules

- `Reg/Entry.lean`: `ReadingEntry` with `source`, `target`, `map` (a selected morphism, route or
  inclusion row) and `identification` (theorem).
- Rows: `read.global_point` (uses `pow.sets.terminal`), `read.carrier` (selected structural
  route), `read.whole_subset` (requires an `InclusionEntry`), `read.own_evaluation`
  (`evaluation_own`, `Sem/Algebra/Polynomials.lean:71-93`).
- Tests: `Reg/AcceptanceProbes.lean`: the inclusions $i_0, i_1 : 1 \to \{0, 1\}$ give $\{0\}$ and
  $\{1\}$; with no declared inclusion no reading applies.

### FR-012 (#190): binder operations

- `Reg/Computation.lean`: constructor `ComputationRef.binder (id : BinderId)` naming the
  `operation` of the binder row.
- `Sem/Algebra/FiniteSums.lean`, `Calculus.lean`, `Series.lean`, `RealLimits.lean`: derivation
  rows for `sumOver_eq_sum`, `prodOver_eq_prod`, `realSeriesSum_eq`, `complexSeriesSum_eq`,
  `powerSeriesSum_eq`, `limit_eq`; uniqueness theorem of the limit.
- Tests: `Reg/BinderProbes.lean`, `Sem/BinderTests.lean`.

### FR-013 (#192): change of values at module morphisms

- `Sem/Modules/Bilinear/Valued/CatalogueRegistration.lean`, `ChangeValueLifts.lean`,
  `Sem/Modules/Quadratic/Valued/CatalogueRegistration.lean`,
  `Sem/Lattices/Valued/CatalogueRegistration.lean`: parameter `f : W ⟶ W'` in `ModuleCat R`;
  functors $\mathbf{Mod}_R \to \mathbf{Cat}$ with `changeValue_id`, `changeValue_comp`.
- `Sem/Modules/LinearMaps.lean`: the admission `admitLinear` serves the parameter.
- Tests: a test module `Sem/Modules/Bilinear/Valued/ChangeValueTests.lean`.

### FR-014 (#187): names of the objects of a shape

- `Reg/Entry.lean`: `LimitEntry.objectNames : Array (String × Name)`.
- Limit rows of pairs, pullbacks, pushouts, equalizers and finite products: names from Mathlib.
- Tests: `Reg/IsoCommaExample.lean` or a new `Reg/LimitShapeNameTests.lean`.

### FR-015 (#197): refinement along a classifier

- `Catalogue/Refinement.lean` (T725): `refineAlong (p) (X) (h : Holds p X)`, the comparison and the
  uniqueness, for property classifiers (`ObjectProperty.FullSubcategory`).
- `Reg/Entry.lean`: `PropertyEntry.evidence : Name`.
- `Reg/Semantic.lean`: refusal of a refinement row for a structure classifier.
- Property rows `is_finite`, `is_commutative`, `is_abelian`, `is_lattice`, `is_alternating`: their
  procedures.
- Tests: `Reg/PropertySubcategoryAtomTests.lean`.

### FR-016 (#196): universal data of the constructors

- `Reg/Entry.lean`: `ConstructorRole` and `ConstructorEntry.role`.
- `Sem/ConstructorRegistration.lean`: roles and data of `ctor.arrow`, `ctor.core`, `ctor.slice`,
  `ctor.coslice`, `ctor.elements`, `ctor.subobjects`, `ctor.functor_category`, `ctor.opposite`;
  the core inclusion as a structural functor with its naturality cell.
- `Reg/Semantic.lean:2797-2815`: find the core row by role; delete the name test.
- Tests: `Reg/ComparisonProbes.lean`.

### FR-017 (#182): choice-producing operations

- `Reg/Entry.lean`: `ResultKind` (`fixed`, `choice`) on operation, functor-method and morphism
  rows; `ChoiceFibre` with fibre family, admissibility and dependent continuation type.
- `Catalogue/Lift.lean`, `Modules/TruncatedResolutions.lean`, `Modules/Bilinear/Valued/Based.lean`:
  the fibres of generators, bases and free covers; structural fibre inclusions of
  `fam.based_module`, `fam.free_cover`, `fam.coord_indexed`.
- `Sem/Modules/Rank.lean`: `fun.modules.rank` kind `fixed`; `#print axioms` in its test shows
  `Classical.choice`.
- Tests: a test module `Reg/ChoiceFibreTests.lean`.

### FR-018 (#199): progressions and subtraction

- `Sem/Algebra/AdditiveOperations.lean`: `progression a d`, its finite sections, its enumeration;
  `op.additive_groups.sub`; `op.naturals.sub` with domain $b \le a$ and its admission.
- The ellipsis proposition and its procedure.
- Tests: `Sem/FiniteSubsetLiteralTests.lean`.

### FR-019 (#195): one category for each kind of order

- `Sem/Foundation/PowerSets.lean`: keep `cat.partial_orders`, `cat.linear_orders`; add
  `cat.preorders`, `cat.join_semilattices`, `cat.meet_semilattices`, `cat.order_lattices`,
  `cat.bounded_order_lattices`; structural functors of the tower; cells for parallel routes;
  operations `≤`, `<` at preorders, `⊔`, `⊓` at the semilattices, `min`, `max`, `⊥`, `⊤`; delete
  `fun.linear_orders.to_partial_orders` when it becomes a composite.
- `ForMathlib/Order/Category/`: categories of join- and meet-semilattices without bounds
  (Mathlib `SemilatSupCat` and `SemilatInfCat` are the bounded cases), after the search.
- `Sem/Foundation/CatalogueRegistration.lean`, `Foundation/Sets.lean`: delete
  `cat.partially_ordered_sets`, `cat.totally_ordered_sets` and their functors.
- `Sem/Foundation/WellOrderedSetsRegistration.lean`, `Foundation/WellOrderedSets.lean`: host
  `cat.linear_orders`; delete the second definition of $\mathbf{LinOrd} \to \mathbf{PartOrd}$;
  `cat.enumerated_monotone_sets` functors structural with their cell.
- `cat.boolean_algebras`: structural functor to `cat.bounded_order_lattices`; its functor to sets
  is deleted when it becomes a composite.
- Tests: a test module `Sem/Foundation/OrderTowerTests.lean`.

### FR-032 (#211): ring operations and the scalar action at every universe

- `Sem/Algebra/NamedRings.lean` (`:73-97`): `add`, `mul`, `neg`, `pow` for `R : Rings.{u}`; the
  rows of `op.rings.*` at that generality.
- `Sem/Modules/Operations.lean` (`:99`): `scalarAction` for `R : RingCat.{u}`,
  `M : ModuleCat.{max u v} R`; R × M and M must lie in one universe.
- Tests: `Sem/Modules/LinearMapsTests.lean` and a universe case in `Reg/OperationBindingTests.lean`.
- Consumer: lean-cas-dsl T146, before the construction classification T143.

### Rows that the spike computations need (#212 to #225)

Line numbers and the present rows are those of `main` at `fc549ba` (the evidence of each issue).
The consumer of each row is the lean-cas-dsl category task that implements it (the leaves spec of
its category holds the row); the kernel upstream task precedes that category task.

| Requirement | Issue | Files and registry rows | Test module | Kernel upstream task, consumer |
| --- | --- | --- | --- | --- |
| FR-033 | #216 | `Sem/Foundation/Cardinality.lean`: an operation `op.cardinals.power` at `cat.cardinals` declared by `Cardinal.power`; the theorem $\lvert\mathcal{P}(A)\rvert = 2^{\lvert A \rvert}$ from `Cardinal.mk_set`; the finite value from `Cardinal.natCast_pow` | a new `Sem/Foundation/CardinalArithmeticTests.lean` | T332, Cardinals V1 (T201) |
| FR-034 | #212 | `Sem/Algebra/NumberSystems.lean`: a `choice` operation `mor.sets.real_approximation` on $\mathbb{R} \times \mathbb{Q}_{>0}$ with its `ChoiceFibre` (FR-017): real fibre $(a,\delta)$ with $0<\delta\leq\varepsilon$, $\lvert x-a\rvert<\delta$; retain $x,\varepsilon,a,\delta$; complex fibre of FR-034 with rational coordinate/value projections and selected positive bound; inhabitation by rational density and the triangle inequality | a new `Sem/Algebra/NumberSystemsTests.lean` | T328, Sets V1 (T202) |
| FR-035 | #215 | A58 (the exact radical, multiset, explicit principal and totalized real interfaces referenced by FR-035); NumberSystems.lean and Polynomials.lean | A58 complete independent statement/proof and public acceptance | T331, Sets V1 (T202) |
| FR-036 | #213 | `Sem/Algebra/NamedCommutativeRings.lean`: a morphism `mor.sets.ufd_factorization` at the unique factorization domains with a normalization (unit and multiset of normalized factors, `normalizedFactors`); its value at $\mathbb{Z}$ | a new `Sem/Algebra/FactorizationTests.lean` | T329, Commutative rings V1 (T221) |
| FR-037 | #214 | `Sem/Algebra/NamedCommutativeRings.lean`: a predicate `mor.sets.is_prime` $R \to \Omega$ on the elements of a commutative ring, declared by `Prime`, with the procedure at $\mathbb{Z}$ through `Int.prime_iff_natAbs_prime` and `mor.sets.nat_is_prime` (`Sem/Algebra/Semirings.lean:199`); at the actual UFD owner, irreducibility and normalized divisibility gcd including zero, multiplicity minima on nonzero inputs and comparison with a normalized generator only on the principal locus, as specified in FR-037 | `Sem/EvidenceTests.lean` (including the nonprincipal ideal $(2,x)$ in $\mathbb{Z}[x]$ as in T069) | T330, Commutative rings V1 (T221) |
| FR-038 | #218 | A44 (pointwise multiplicity, support and finite-support multiset referenced by FR-038); Polynomials.lean and occurrence-family owner | A44 complete independent statement/proof and public acceptance | T334, Commutative rings V1 (T221) |
| FR-039 | #219 | `Sem/Algebra/Series.lean`: a morphism `mor.sets.power_series_truncation` $R[[t]] \to R[[t]]/(t^n)$ declared by the $R$-algebra map `Ideal.Quotient.mkₐ R (Ideal.span {X ^ n})`, the identification of the target with `PowerSeries.trunc n`, and the notation $\sum_{k<n} a_k t^k + O(t^n)$ | a new `Sem/Algebra/SeriesTests.lean` | T335, Commutative rings V1 (T221) |
| FR-040 | #220 | `Sem/Algebra/Series.lean`: an inclusion row `incl.sets.power_series_map` declared by `PowerSeries.map f` for injective $f$, at `algebraMap ℚ ℝ` | `Sem/Algebra/SeriesTests.lean` | T336, Commutative rings V1 (T221) |
| FR-041 | #221 | `Sem/Algebra/LinearAlgebra.lean`: a predicate `mor.sets.matrix_is_unit` $\mathrm{Mat}_n(R) \to \Omega$ declared by `IsUnit`, with `Matrix.isUnit_iff_isUnit_det` and the procedure that computes $\det M$ of a closed matrix over $\mathbb{Q}$ | `Sem/EvidenceTests.lean` | T337, Commutative rings V1 (T221) |
| FR-042 | #217 | `Sem/Modules/LinearMaps.lean`, `Sem/Algebra/LinearAlgebra.lean`: a morphism row `mor.modules.formula_linear_map` from a function $R^n \to R^m$ and a proof of `IsLinearMap`, with the procedure that settles linearity for a formula linear in its binders; kernel and image through `mor.sets.matrix_ker` and the image row by `LinearMap.toMatrix'` | `Sem/Modules/LinearMapsTests.lean` | T333, Modules V1 (T224) |
| FR-043 | #222 | `Sem/Modules/CatalogueRegistration.lean`: an object row `obj.modules.integers_mod` next to `obj.modules.regular` (`:457`), `ModuleCat.of ℤ (ZMod n)`, with its written form | `Sem/Modules/LinearMapsTests.lean` | T338, Modules V1 (T224) |
| FR-044 | #223 | `Sem/Algebra/Differentials.lean`: a morphism row `mor.modules.polynomial_derivative` next to `mor.sets.polynomial_derivative` (`:172`), declared by `Polynomial.derivative` as a linear map, with the theorem that its underlying map is the set map | `Sem/Modules/LinearMapsTests.lean` | T339, Modules V1 (T224) |
| FR-045 | #224 | `Sem/Foundation/Catalogue.lean`: object rows `obj.enumerated_sets.naturals`, `obj.enumerated_sets.integers` and `obj.enumerated_sets.rationals` of `cat.enumerated_sets` (`:13`) with `Denumerable.ofNat`; the morphism `mor.sets.enumeration_at` $k \mapsto X[k]$; the progressions of FR-018 as objects; the selected finite frame, inverse carrier comparisons and rankings of FR-045 (#10) at `Modules/TruncatedResolutions.lean`, `Sem/Foundation/Rankings.lean` and the catalogue | `Sem/Foundation/EnumeratedSetsTests.lean` and the mathematical ranking/finite-frame tests of T077 | T340, Enumerated sets V1 (T250), cas-dsl T153 |
| FR-046 | #225 | `Sem/Modules/Operations.lean`: the actual ideal poset/core interface, principal object and finite-family image/selected cover and generator-fibre operations of FR-046, using `Ideal.span {a}` and the actual free-module map, with the principal ideal written form `(a)`, and the theorem $\operatorname{Ann}_{\mathbb{Z}}(\mathbb{Z}/4) = (4)$ for `fun.modules.annihilator` (`:59`) | a new `Sem/Modules/IdealTests.lean` | T341, Ideals V1 (T252) |

The row identifiers of this table are the catalogue IDs of the rows; the leaves specs of
lean-cas-dsl-leaves name them.

## Catalogue defects recorded in COMPLAINTS.md (FR-047 to FR-052)

Read at `a3a66fba`. Each task starts from the source at its revision and closes its COMPLAINTS.md
entry with its evidence (LC-05, "On resolution").

| Requirement | Entry | Files and rows | Test module |
| --- | --- | --- | --- |
| FR-052 | #95, two test modules outside the build | `Catalogue.lean` imports `Sem/Foundation/{PowerSetsTests,FiniteOrdersTests}.lean`; the rows they report are repaired | the two modules |
| FR-047 | Catalogue review of bd31fe3, item 1 | every catalogue declaration with a binder `(X : Type …) [inst]`: at `a3a66fba` `Sem/Algebra/Automorphisms.lean` (`actionHom`), `Sem/Lattices/Valued/CatalogueRegistration.lean` and `Property.lean` (`(R : Type u) [CommRing R]` family parameters), and the rows of the entry still of that shape | `Sem/BinderTests.lean` |
| FR-048 | Catalogue rows in violation of LC-13, LC-14 and LC-15 | at `a3a66fba` `LinearAlgebra.companion` is defined on `monics`, no `Option`-valued row was found in `Sem/Algebra/{LinearAlgebra,FiniteSums,Calculus,Series}.lean`, and the `Fractions`, `PartialMaps` and element-literal declarations of the entry are absent; the task confirms each row of the entry at its revision and repairs any that remain | `Sem/TotalityProbes.lean` |
| FR-049 | Membership evidence (LC-18) | `Sem/Algebra/{Semirings,Units,PolynomialEvidence,LinearAlgebra,Calculus}.lean` | `Sem/EvidenceTests.lean`, `Sem/PolynomialContractTests.lean` |
| FR-050 | No registered binary product in the category of groups | `Sem/Limits/Registration.lean`: `lim.groups.product` from `Algebra/GroupProduct.lean` | `Algebra/GroupProductTests.lean` |
| FR-051 (a) | Non-inherited constructions (`Aut`, `Stab`) | `Reg/Entry.lean` (`ConstructionEntry`, method shape), `Sem/Algebra/Automorphisms.lean` | a new `Reg/GenericConstructionTests.lean` |
| FR-051 (b) | An object row cannot be identified with a functor value | `Reg/Entry.lean` (`ObjectFunctorPresentation`), `Sem/Algebra/Units.lean` | `Sem/UnitInverseTests.lean` |
| FR-051 (d) | Catalogue review of bd31fe3, item 3 | `Reg/Totality.lean` | `Sem/TotalityProbes.lean` |
| FR-051 (e) | `CONTRIBUTING.md` LC-16, the registration gate | `Reg/Semantic.lean` | `Sem/TotalityProbes.lean` |

## Structural functors of the scaffolding gaps

Each requirement adds a structural edge that the [computational milestones](https://github.com/dzackgarza/lean-cas-dsl/blob/main/specs/001-categorical-research-language/plan.md#computational-milestones) of lean-cas-dsl need: a category is implemented after the categories that its structural functors reach. The V3 category tasks of the kernel task list are added when the kernel classification (kernel T141, T143) records the classified statements; each upstream task stands before its first consumer. Line numbers are of `main` at `f009120`. Each row adds its test cases to the new test module `Reg/ScaffoldingReachTests.lean`, which asserts that the category reaches `cat.sets` along structural edges.

| Requirement | Issue | Files and rows | Consumer (lean-cas-dsl) |
| --- | --- | --- | --- |
| FR-022 | #201 | `Sem/Exceptional/CatalogueRegistration.lean`: `cat.crystals` with a non-opaque expression; a structural functor row to `cat.sets` declared by `crystalsToSets` (`Exceptional/Mathlib.lean:153`); delete `oport.crystals.sets` | [Version 5 T044](../018-version-5/tasks.md) joins the crystal capability in v5.46, before its operations are formalized. |
| FR-023 | #202 | `Sem/Foundation/`: `cat.topological_spaces` (Mathlib `TopCat`) with its structural forget; `Sem/Algebra/Schemes.lean`: structural `fun.schemes.space` declared by `Scheme.forgetToTop` | T226, before the V3 task of `cat.schemes` |
| FR-024 | #203 | `Sem/Modules/Operations.lean`: structural functor from the ideal inclusion preorder `cat.ideal_inclusions_r` to `cat.subobjects_modules_r` at the regular module, with the core comparison to `cat.ideals_r` | T227, before Ideals V1 (T252) |
| FR-025 | #204 | `Reg/Semantic.lean` `SemanticState.structuralEdges` (`:1680-1693`): derive `refine(B, c) → B`; the immediate-functor validation (`validateImmediateFunctor`) refuses a row equal to it | T228, before the V3 task of the first refined category of forms over rings |
| FR-026 | #205 | `Sem/FibrationRegistration.lean`: structural `fun.bilin_forms.module` from `cat.bilin_forms_over_rings` to `cat.modules_over_rings_ext` | T229, before the V3 task of `cat.bilin_forms_over_rings` |
| FR-027 | #206 | `Sem/QuadFibrationRegistration.lean`: structural `fun.quad_forms.module` to `cat.modules_over_rings_ext` | T230, before the V3 task of `cat.quad_forms_over_rings` |
| FR-028 | #207 | `Sem/FibrationRegistration.lean`: structural functor from `cat.modules_over_rings_ext` to `cat.modules_total` over $\mathbf{CRing} \to \mathbf{Ring}$, with the commuting theorem for the two projections | T231, before the V3 task of `cat.modules_over_rings_ext` |
| FR-029 | #208 | `Lattices/Valued/Cusps.lean`: structural functor from `cat.cusps` to `cat.integral_lattice`, declared by `CuspObject.lattice` | T232, before the V3 task of `cat.cusps` |
| FR-030 | #209 | `Sem/Lattices/Valued/CatalogueRegistration.lean`: structural rows for `definiteForget`, `indefiniteForget` (`Lattices/Valued/DefiniteIndefinite.lean:46`, `:57`) into `cat.finite_projective_lattice` at $(\mathbb{Z}, \mathbb{Z})$ | T233, before the V3 tasks of `cat.definite_lattice` and `cat.indefinite_lattice` |
| FR-031 | #210 | `Sem/Lattices/Valued/CatalogueRegistration.lean`: structural rows for the inclusions of `cat.finite_free_lattice` (`Lattices/Valued/Arithmetic.lean:40-46`), `cat.even_lattice` (`ScaleAndEvenness.lean:265`) and `cat.unimodular_lattice` (`MetricDual.lean:166`) | T234, before the V3 tasks of the finite free, even and unimodular lattice families |

## Project Structure

### Documentation (this feature)

```text
specs/001-catalogue-inputs-for-the-cas/
├── plan.md
├── spec.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/registry-additions.md
├── checklists/requirements.md
└── tasks.md
```

### Source Code (repository root)

```text
LeanCategories/
├── Catalogue/
│   ├── Registry/        # schema (Entry, Computation), validators (Semantic), tests and probes
│   ├── Semantics/       # rows: Algebra/, Foundation/, Modules/, Lattices/, ConstructorRegistration
│   ├── Holds.lean       # classifier inhabitation and refinement
│   └── Constructors.lean
├── Foundation/          # Sets, Subsets, WellOrderedSets
├── Modules/             # TruncatedResolutions, Bilinear/Valued
├── ForMathlib/          # notions that Mathlib lacks (unbounded semilattice categories)
└── All.lean             # imports every module with a row
```

**Structure Decision**: the existing library layout. Rows stay with the module of their
mathematics; schema changes are in `Catalogue/Registry/`.

## Complexity Tracking

No constitution violation is justified.
