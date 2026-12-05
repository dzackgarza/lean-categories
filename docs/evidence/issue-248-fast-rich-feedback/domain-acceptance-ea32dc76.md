# Domain and delivery acceptance at `ea32dc76` (issue #248)

| item | value |
| --- | --- |
| assessment identity | `lean-categories-248-domain-assessment-ea32dc76` |
| assessed implementation head | `ea32dc76034a42254990c6e51996258e39613ad6` (`itree/248`, 77 commits from `439a47cc`) |
| merged ref | `6953a384d4bf16cf6f49352ef50297f43b366b5d` = merge of `439a47cc` and `ea32dc76` |
| original base | `439a47cce288f167b646c98cb383a28f6a95328e` |
| Lean tree | `a530b92467fbe7254af2e8d75a489e8a4337dfaf` (`git rev-parse HEAD:LeanCategories`) |
| toolchain | `leanprover/lean4:v4.37.0-rc2` |
| Mathlib | `f32678fb6cd34a4a6cd8eb0f89cab6197b079716` |
| Beam bundle | `lean-beam 0.2.0` from the pinned toolchain's own `bin` |
| fresh-observation revision | `ea32dc76`; the evidence-only commit that adds this file does not touch `LeanCategories/`, so the Lean tree stays `a530b924…` |
| date | 2026-12-05 |
| retained artifacts | [`domain-248/`](domain-248/) |
| independent reader report | [`domain-reader-review-ea32dc76.md`](domain-reader-review-ea32dc76.md) |

## What this record is, and what it is not

This is the current inlined domain approach/result acceptance that the reopened issue asks for:
it assesses the implementation actually at `ea32dc76` against the five original acceptance
bullets, using fresh commands run on this host at that head and the branch's retained artifacts.
It adds no Lean source change, no theorem and no new test scheme; the reopened issue explicitly
does not ask for another implementation loop.

It is **not** the programme's separate native `research-infrastructure` coordinator allocation.
The reopen requires a real independent coordinator with an actual Open Math OS chat, distinct from
the fresh non-author domain readers, and a signed independent receipt verified by the existing
authority. That allocation is an orchestration action outside this branch and this worktree; no
such chat, signature or receipt is claimed here, and none is fabricated. The completed generic run
`a5734ff5` remains historical evidence; its missing `request.md`/`work.md` are not backfilled with
invented prior stages.

The reader report retained beside this file is a fresh non-author context, not a signed receipt. It
read the issue and the branch statically (it deliberately ran no Lean/Lake/Beam/`just` process while
another producer held the shared admission slot). Its findings are resolved or recorded below, and
the fresh executable observations it could not run are the second half of this record.

## Provenance and hosted state

| fact | value |
| --- | --- |
| PR #249 | merged 2026-12-05T16:46:39Z as `6953a384`; no source delta beyond `ea32dc76` |
| hosted CI at `ea32dc76` | `Run repository QC in the shared research image`: `success`, completed 2026-12-05T16:22:52Z |
| hosted CI at `6953a384` | `Run repository QC in the shared research image`: `success`, completed 2026-12-05T17:22:20Z |
| branch tip | pushed; implementation and evidence commits are all on `itree/248` |

The earlier reopen note recorded the `6953a384` gate as `IN_PROGRESS`; it has since completed
successfully, and that is stated here as the later observed fact rather than as a retroactive
claim. A new PR from `itree/248` carrying this record is required, with `Closes #248`; PR #249 is
the earlier delivery, not a substitute for the reopened acceptance. The PR object is not yet
created because this environment's Actions token is refused by the repository setting; the exact
observed failure and the one-step recovery are in
[`delivery-blocker.md`](delivery-blocker.md).

## The five original acceptance bullets

### 1. Persistent compiler feedback as an actual agent capability

**Verdict: demonstrated.**

- The repository uses the pinned toolchain's bundled `lean-beam` through the single owner
  `scripts/beam-loop.sh`, which resolves `lean-toolchain`, runs `doctor` before serving, and
  exposes `status`, `serve`, `stop`, `recover`, `check` and the supported client commands. No
  separate installation, ambient PATH entry or second compiler server is used.
- Fresh raw rc2 envelopes on real source at `ea32dc76`
  (`LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, the module whose definition
  this branch repaired) are retained in `domain-248/rc2-*.json` and ordered in
  `domain-248/beam-sequence.log`:
  `update` → document version 1; `goals before 112:3` → the real goal
  `(finite n).denote = { as := ↑n }` with `n : ℕ`; a successful `run-at` speculation
  (`simp [CardinalLiteral.denote, setsCardinality]`, `success: true`, no goals); a failed
  `run-at` speculation (`exact Nat.zero_ne_one`, `success: false`, a real `Type mismatch` message,
  goal preserved); `run-at-handle` with a partial tactic → `success: true` plus `next_handle`;
  `run-with` that handle → `success: true`, goal closed; `save` with
  `olean`/`olean_server`/`ilean`/`ir`/`c`/`trace` artifacts, zero diagnostics and
  `save_ready: true`; `refresh` of the dependent `FiniteSubsetLiterals.lean` (0 diagnostics,
  `save_ready: true`); a stale version-1 request refused with `contentModified` after the document
  moved to version 2 and then 3; then `stop`.
- A Lean-level failure is never read as success: `scripts/beam-loop.sh` surfaces
  `result.success = false` as a nonzero exit, and `scripts/beam_probe.py` classifies transport
  failure, request failure, partial progress, semantic failure, diagnostic completion and
  checkpoint eligibility from the actual envelopes. The retained failure and checkpoint envelopes
  show the classification inputs directly.
- The real source edit and proof repair below were carried out through this loop, then verified by
  an independent ordinary Lake build, not by a checkpoint. The Beam records are development
  feedback; the independent build and audits remain the evidence.
- `scripts/setup-beam.sh --check` reports the opencode skill and MCP client unconfigured on this
  host; the supported CLI path is used, which the issue permits (`native MCP when supported,
  upstream CLI otherwise`). Raw MCP registration is refused because the upstream server creates
  its own runtime outside the shared admission slot (`setup-beam-mcp-refusal.log`).

### 2. Native Lake and Lean feedback with actual semantics

**Verdict: demonstrated, with the stated limits below.**

- **Artifact reuse and identity.** `scripts/cache-get.sh` links one build tree per
  (package, revision, toolchain) from `.git/lake-build-store` and gives each worktree its own
  trace files; `lean-toolchain`, `lake-manifest.json` and the Mathlib revision are recorded in
  `build-timings/*.tsv`. The red witnesses and the store-lifetime rule are in
  [`red-witnesses.md`](red-witnesses.md) and [`docs/mathlib-build-store.md`](../../mathlib-build-store.md).
- **Targeted invalidation (fresh).** Removing exactly
  `.lake/build/lib/lean/LeanCategories/Catalogue/Semantics/Foundation/Cardinality.olean` and then
  elaborating the *unchanged* dependent `FiniteSubsetLiterals.lean` rebuilt exactly
  `Cardinality (1.3s)` before the dependent, `Build completed successfully (6654 jobs)`, exit 0
  (`domain-248/invalidate-dependent.txt`).
- **Producer/consumer refresh.** The Beam `refresh` of the dependent (bullet 1) and this Lake
  dependent elaboration both exercise the producer/consumer boundary; the full gate then
  independently rebuilds the library.
- **Machine-readable diagnostics (fresh).** `lake lint --code-quality` on the changed module emits
  per-finding JSON records across the import basis and exits 0 with findings present; the records
  are consumed as data (`domain-248/lint-code-quality.log`). `lake shake --explain` reports
  import suggestions for the changed module and exits 1 with findings
  (`domain-248/shake-imports.txt`); the private tier treats that exit as "findings present", not a
  failed build. `lake query --json` supplied the actual `olean` target
  (`runs/rc2-query-olean.json`). Import analysis stays in the private tier (`just imports`), not
  the hot loop.
- **Independent formal checks.** The changed module's export was replayed by
  `lake check --from-export`: `judgement: accepted`, axioms
  `propext, Classical.choice, Quot.sound` (`runs/rc2-lake-check-from-export-unsandboxed.json`).
  The sandboxed attempt is blocked by this VM's read-only `/run`
  (`bwrap: Can't mkdir /run/user`), which is an operational failure, not a Lean rejection; the
  unsandboxed replay is labelled as such, and CI performs the sandboxed check. `lake comparator`
  is inapplicable at this pin: it requires a clean build and a second challenge export, and no
  challenge export exists for the revised module.
- **Resource safety.** All producers share one machine-wide admission slot. The fresh full gate ran
  as a single Lake producer under the delivery boundary, with no second `lean`/`lake`/Beam server
  started concurrently (`doctor` reported `lean_processes=none`, `admission_lock=free` before the
  sequence).

### 3. The five-layer workflow and the public/private surface

**Verdict: demonstrated; the fresh captures replace the older revision-bound ones.**

- `just --list` at `ea32dc76` exposes only `check-file *FILES` and `test-file *FILES`, each with
  its `[doc(...)]` (`domain-248/just-list.log`). Every other recipe (build, loop, doctor, beam,
  profile, imports, lint, test, test-commit, test-push, audit helpers) is private.
- `just check-file` runs the pinned Beam `check` path (a bounded server, one shared admission
  slot) and preserves diagnostics; the fresh run on the changed module exited 0 with
  `counts: {error: 0, warning: 0, information: 0, total: 0}` and `save_ready: true`
  (`domain-248/check-file-cardinality.log`). `just test-file` performs one real
  admitted Lake elaboration with `LEAN_TEST_TIMEOUT` defaulting to `60s` over the full
  entry-to-exit interval including lock wait.
- Selection is enforced before any Lean process. Fresh controls
  (`domain-248/selector-controls.txt`) give a distinct message and exit 2 for each of: no
  argument, two arguments, non-`.lean`, absolute path, parent-relative path, internal `..`, a
  directory, an absent file, an empty file, and a comment-only file. Because each case has its own
  specific refusal message rather than "any exception", this is a stronger negative control than
  the pre-existing evaluator helper described under bullet 4.
- Layer 2 `just test-commit` checks the staged index only, refuses a staged Lean candidate that
  differs from the working tree, and refuses a non-isolated index; layer 3 `just test-push`
  checks the actual outgoing committed refs, refuses invalid/unresolved refs and refuses a pushed
  candidate that is not the checked-out HEAD (`native-recovery-hooks.log`). This worktree's git
  hooks are not installed (`core.hooksPath` unset), so both recipes are exercised directly with
  the real ref-line format rather than through a hook shim.
- Layer 4 `just test` is the delivery boundary; layer 5 is the independent review. The gate is not
  invoked by the focused recipes, and no hook or recipe hides a dependency download or a
  preparation build inside test discovery.

### 4. Substantive definition/proof repair with dependents

**Verdict: demonstrated for the definition/proof-with-dependents requirement, with the limits
recorded below.**

The real repair is in `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`: finite
`CardinalLiteral.denote` used to return the numeral cardinal directly (`| .finite n => ⟨n⟩`),
duplicating the registered `setsCardinality` functor instead of using it. The repair sends it
through that functor (`setsCardinality.obj ⟨Fin n⟩`), proves `denote_finite`
(`(finite n).denote = ⟨n⟩`), and repairs the dependent proofs (`denote_inj` and the dependent
`FiniteSubsetLiterals.cardinality_literal` / `FiniteSubsetLiteralTests`). The statements of the
catalogue laws are unchanged by the diff; the definition now has one source.
`docs/evidence/issue-248-fast-rich-feedback/source-derived-repair.md` records the M8/M2/M11
provenance, the Beam sequence and the independent review. The fresh Beam sequence in bullet 1 was
replayed directly at this definition.

Dependents and consumers:

- positive and separating catalogue tests: `FiniteSubsetLiteralTests` and the catalogue
  evaluation tests, including the negative cases retained in the suite;
- independent batch build: the fresh full `LeanCategories.All` gate below plus the fresh targeted
  invalidation observation;
- upstream/downstream interface consumption: `lean-cas-dsl-leaf-contracts` at `1c598685` builds
  `CasContract` against this worktree through a path dependency at the same pin/store (5,879
  jobs, exit 0) and its `InterfaceTests` imports the changed module
  (`downstream-contract-consumer.md`); a separate compatible consumer package builds and runs a
  positive and two separating cases (`consumer/`).
- source/reuse review: the repair was found with the reuse gate and the new loop, and reviewed by
  a fresh non-author reader whose findings were repaired at their owner (`audit-repairs.md`).

Limits of this bullet, stated rather than smoothed over:

- The change is a **source-ownership/interface** repair, not an extensional change: both
  definitions denote the same cardinal. `native-convergence.md` grades the interface half as
  limited; that grading is retained.
- The pre-existing test helper `FiniteSubsetLiteralTests.lean` treats any exception as a refusal,
  so a failure selective to its negative statements is indistinguishable from a proper refusal.
  This is recorded in `source-derived-repair.md` ("Negative-control limitation") and is not
  claimed as a stronger guarantee. The selector controls above do not depend on that helper.

### 5. Spec Kit and documentation reconciliation

**Verdict: demonstrated.**

- `specs/001-catalogue-inputs-for-the-cas/tasks.md` carries the T088 umbrella and Phase 51
  T342–T348; the execution tasks are checked and T348 is this delivery. The umbrella's own
  checkbox remains open deliberately: its acceptance requires the independent non-author M10
  completion named above, which this record does not impersonate.
- `specs/002-foundational-corpus-sweeps/tasks.md` was reconciled to the same order without
  displacing the definition-first corpus obligations; feature 002 T128–T131 remain intact.
- `README.md`, `AGENTS.md`, `docs/beam-feedback.md`, the feature 001 plan/quickstart and the
  build-timing records name the real commands and the real evidence. No competing process
  document was introduced, and the original mathematical requirements keep their owners.

## Fresh observations on this host

Single bounded observations of the delivered workflow at `ea32dc76`, not latency targets or a
statistical study. Raw envelopes are retained under [`domain-248/`](domain-248/); the 8.4M gate
log and 293K shake log stay untracked and their retained summaries name them.

| Observation | Command | Result |
| --- | --- | --- |
| public surface | `just --list` | exactly `check-file`/`test-file`, `*FILES` |
| environment | `just doctor` | rc2 bundle, `lean_processes=none`, `admission_lock=free` |
| Beam diagnostics | `just check-file .../Cardinality.lean` | exit 0, 0 diagnostics, `save_ready: true` |
| selectors | 10 rejection cases | all exit 2, distinct messages |
| goal | `scripts/beam-loop.sh goals before …Cardinality.lean 1 112 3` | `(finite n).denote = { as := ↑n }` |
| speculation success | `run-at … --text-file spec-success.txt` | `success: true`, 0 goals |
| speculation failure | `run-at … --text-file spec-failure.txt` | `success: false`, `Type mismatch`, goal preserved, wrapper exit 1 |
| handle | `run-at-handle … --text-file spec-partial.txt` | `success: true`, `next_handle`, goal `(setsCardinality.obj { of := Fin n }).as = ↑n` |
| continuation | `run-with … '<handle>' 'simp [setsCardinality]'` | `success: true`, 0 goals |
| checkpoint | `save …Cardinality.lean` | version 1, `olean`/`olean_server`/`ilean`/`ir`/`c`/`trace`, 0 diagnostics, `save_ready: true` |
| stale version | version-1 `goals` after versions 2 and 3 | refused `contentModified` |
| dependent refresh | `refresh …FiniteSubsetLiterals.lean` | 0 diagnostics, `save_ready: true` |
| targeted invalidation | remove `Cardinality.olean`, `just test-file` dependent | rebuilt exactly `Cardinality (1.3s)`, 6654 jobs, exit 0 |
| code-quality lint | `lake lint --code-quality …Cardinality` | exit 0, per-finding JSON consumed as data |
| import analysis | `just imports …Cardinality` | exit 1 with import findings, consumed as data |
| delivery gate | `LEAN_GATE_BUDGET=1h just test` | unit tests 8/16/4 OK; `LeanCategories.All` 13,094 jobs; vacuity, Mathlib-lint, unused, axiom all 0; final `status=0`, ~20.5 min including lock wait |

The gate's successful builds in order: 18,358 (cache preparation), 8,130, 28, 10, 106, 62, 346,
30, 402, 4, 9, 8,587, 13,094 (`LeanCategories.All`), 13,096, 13,098; the retained
`domain-248/full-gate-summary.txt` records each `Build completed successfully` line and the final
`lean-admission: finished_ms=2392660 elapsed_ms=1232940 status=0`.

## Discrepancies and their resolution

1. **Stale surface capture.** The reader found `just --list` evidence at `3122a91d` saying `FILE`,
   while the head has `*FILES`. Resolved by the fresh capture above.
2. **Stale selector capture.** The reader found the older multiple-argument cases failing as
   `just` parse errors rather than the explicit rejection. Resolved by the fresh ten-case matrix
   with distinct messages; it also replaces the weaker "any exception is a refusal" negative
   control for the selector surface.
3. **Overstated convergence sentence.** `native-convergence.md` said "No substantive gap remains
   in the implementation, evidence or documentation." Corrected in place to name the limited
   interface half, the weak negative helper and the unsandboxed replay.
4. **Contradictory `just-privacy.py` statements.** `native-recovery.md` recorded the intake fact
   that the guard was absent while `audit-repairs.md` and `native-convergence.md` recorded its
   later recovery and run. Corrected by retaining the intake fact and adding the recovery, rather
   than deleting either.
5. **Unsandboxed kernel replay.** The rc2 `lake check --from-export` could not sandbox on this VM
   (read-only `/run`). Recorded as a limit; CI performs the sandboxed check. Sandboxed evidence
   remains rc1, not rc2.
6. **Tracked build-timing records.** The branch adds 472 tracked files under `build-timings/`
   (`216 → 688`). The base repository already tracks timing records of this kind as durable
   evidence, `build-logs/` and `build-timings/*.admission.log` are gitignored for new runs, and the
   evidence documents cite specific timing files. They are retained rather than deleted now: a
   472-file deletion would rewrite cited evidence for no functional gain. This is recorded as an
   observed divergence from the generic "keep supporting logs/probes untracked" guidance, not
   claimed as compliance.

## Limits of this assessment

- The coordinator/Open Math OS allocation and the signed independent receipt required by the
  reopen are not present in this environment and are not claimed. This is the remaining
  programme-side acceptance action.
- The reader report was static; the executable observations here are from a non-author session
  that did run the workflow, but they are still not a signed receipt and do not make the
  mathematical or acceptance verdict of the `lean-cas-dsl` suite.
- The `lake check` replay above was forced unsandboxed by the VM's read-only `/run`.
- The fresh gate log, Beam probe records and `lake shake` output are untracked development
  artifacts; only the summaries and raw envelopes cited here are retained.
- T088 remains open deliberately; this record does not close the independent M10 acceptance step.
