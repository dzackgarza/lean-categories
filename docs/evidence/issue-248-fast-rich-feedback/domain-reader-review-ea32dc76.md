# Domain acceptance assessment — issue #248 at `ea32dc76`

> Retained fresh non-author reader report, taken at the delivered head. It is deliberately
> static: the reader ran no Lean/Lake/Beam/`just` process while another producer held the shared
> admission slot. Its findings and corrections are taken up in
> [`domain-acceptance-ea32dc76.md`](domain-acceptance-ea32dc76.md), which adds the fresh
> observations the reader could not run. Neither file is the programme's signed independent
> receipt or its coordinator allocation; neither claims to be.

Read-only, non-author assessment of whether the **original GitHub issue
dzackgarza/lean-categories#248** acceptance criteria are demonstrated by the artifacts on branch
`itree/248`.


> This is not an implementation task, a repair, or a claim of the issue's "domain/delivery
> acceptance". It is an independent reading of the issue text against the branch and the public
> GitHub state. No Lean, Lake, Beam, `just`, hook or CI process was started.

---

## 1. Identity and provenance

| item | value | how established |
| --- | --- | --- |
| Reviewer | fresh non-author agent context (no authorship of `itree/248`, no participation in the `aligned` review) | this session |
| Repository | `dzackgarza/lean-categories` | cwd |
| Assessed ref | `itree/248` at `ea32dc76034a42254990c6e51996258e39613ad6` | `git rev-parse HEAD` |
| Lean source tree | `a530b92467fbe7254af2e8d75a489e8a4337dfaf` | `git rev-parse HEAD:LeanCategories` |
| Toolchain | `leanprover/lean4:v4.37.0-rc2` | `cat lean-toolchain` |
| Mathlib pin | `f32678fb6cd34a4a6cd8eb0f89cab6197b079716` | `lake-manifest.json:8` |
| Merge state | PR #249 **MERGED** `2026-12-05T16:46:39Z`, merge commit `6953a384…`, head `ea32dc76…` | `gh pr view 249 --json …` |
| Main HEAD | `6953a384`; `ea32dc76` is an ancestor | `git merge-base --is-ancestor HEAD main` |
| Issue state | **OPEN / REOPENED**; auto-closed `16:46:41Z` by the merge, reopened `17:08:50Z` | `gh issue view 248 --json state,stateReason,comments` |
| CI at `ea32dc76` | "Run repository QC in the shared research image" → `success`, completed `16:22:52Z` | GitHub check-runs API |
| CI at `6953a384` | same job → `success`, completed `17:22:20Z` | GitHub check-runs API |

The issue body contains five acceptance bullets. Those five are the source of truth here; the
branch's own `T342`–`T348` checkboxes are treated as claims to be checked, not as evidence.

The reopening comment adds a separate **process** requirement (a real independent coordinator with
an Open Math OS chat and a `capture-baseline` occurrence) and says the completed generic `aligned`
review is not the required domain acceptance. That requirement is **not one of the five
implementation bullets**, and it is **not evidenced anywhere I can read**. I do not claim it exists.

---

## 2. Method

Read-only inspection only:

- issue and PR state through the GitHub API (`gh issue view`, `gh pr view`, `gh api …/check-runs`);
- git objects (`git rev-parse`, `git ls-tree`, `git cat-file`, `git merge-base`, `git diff`);
- the retained evidence tree `docs/evidence/issue-248-fast-rich-feedback/` (224 tracked files),
  `build-timings/`, `docs/beam-feedback.md`, `docs/mathlib-build-store.md`, `scripts/`, `justfile`,
  `specs/`, `README.md`, `AGENTS.md`, `tests/`;
- spot-checks of at least three author claims against the actual blob or log content (listed under
  each bullet and in §4).

Not run: any `lean`, `lake`, `beam`, `just`, hook, or CI command. The shared Lean admission slot was
held by another producer (`lake build LeanCategories.All`), and this assessment is deliberately
non-producer. All "live" conclusions are therefore conclusions about **retained artifacts**, not a
fresh execution.

---

## 3. Verdicts against the five acceptance bullets

### Bullet 1 — installed agent harness uses the pinned native Beam workflow on real source

> "inspection, successful and failed non-mutating speculation, useful versioned diagnostics,
> supported continuation when needed, checkpointing, dependent refresh, stale/failure controls, and
> independent ordinary batch verification. No hidden stale-success, unsafe concurrent build or
> source contamination."

**Verdict: demonstrated (artifact-level), with stated limits.**

What the artifacts show:

| Required operation | Evidence |
| --- | --- |
| Pinned toolchain / real source | `native-beam-ops-rc2.log:1` (`v4.37.0-rc2`), `:2` revision `445c250b`; blob at `445c250b` for `FiniteSubsetLiterals.lean` is `1cc19247…`, identical to HEAD's blob |
| Inspection / goals | `native-beam-ops-rc2.log:7-8` gives real hypotheses (`X : Type`, `DecidableEq X`, `s : Finset X`) and the actual cardinality goal |
| Successful non-mutating speculation | `native-beam-ops-rc2.log:10-11` (`success:true`, no goals) |
| Failed speculation preserved | `native-beam-ops-rc2.log:13-14` (`success:false`, real `Type mismatch`, goal retained) |
| Versioned diagnostics | `rc2-focused.log:41-52` (`version: 1`, 0 diagnostics, `save_ready:true`, 3.81 s); `runs/rc2-save-checkpoint.json` valid |
| Continuation | `native-beam-ops-rc2.log:16-20` (`run-at-handle` → handle → `run-with`, goal closed) |
| Checkpointing | `native-beam-ops-rc2.log:22-23` + `runs/rc2-save-checkpoint.json` (olean/ilean/ir/c/trace artifacts) |
| Dependent refresh | `native-beam-ops-rc2.log:24-25` (`FiniteSubsetLiteralTests`, 0 diagnostics, `save_ready:true`) |
| Stale control | `native-beam-ops-rc2.log:27-30` (`contentModified`, expected 1 / accepted 2, `documentVersionMismatch`) |
| Restore / stop | `native-beam-ops-rc2.log:32-35` |
| Failure surfacing in the wrapper | `scripts/beam-loop.sh:223-240` converts `success:false` to a nonzero exit |
| Selector validation | `scripts/beam-loop.sh:155-162` and `justfile:63-74` reject zero/multiple/non-`.lean`/absolute/parent/empty/comment-only |
| Independent batch verification | `just test-file` runs in `rc2-focused.log:6-39`; full build 13,094 jobs in `build-timings/d90936e1…log`; `lake check --from-export` judgement `accepted` in `runs/rc2-lake-check-from-export-unsandboxed.json` |

Limits:

1. The **installed skill/MCP is not configured for opencode**. `native-convergence.md:19-21` and
   `rc2-verification.md:19-20` say `scripts/setup-beam.sh --check` reports the opencode skill and
   MCP unconfigured; the agent uses the supported CLI (`scripts/beam-loop.sh`). The issue body allows
   "upstream CLI otherwise", so this is a documented fallback, not a violation of bullet 1, but the
   "official agent skill provisioned in the actual harness" part of the body is not demonstrated.
   Raw MCP is deliberately refused (`setup-beam-mcp-refusal.log`).
2. The rc2 export replay is **unsandboxed** (`native-convergence.md:38-39`: `bwrap` could not create
   `/run/user`). The sandboxed `lake check --from-export` evidence is the **rc1** replay
   (`runs/acceptance-22b20c24-lake-check-from-export.json`, revision `22b20c24`), not the final pin.
3. All of this is self-recorded evidence on a worker host. I did not re-run it. `native-beam-ops-rc2.log`
   is a text envelope log whose save line is explicitly truncated; the complete JSON is a separate
   file, which parses.

### Bullet 2 — shared-environment builds, reuse, invalidation, concurrency, identity, cache preservation, producer/consumer refresh, native diagnostics, machine-readable results

**Verdict: demonstrated, with one sub-point only partly demonstrated.**

| Required property | Evidence |
| --- | --- |
| Artifact reuse | `scripts/cache-get.sh` shared store, keyed by package/revision/toolchain; `native-convergence.md:24-26` (Mathlib `f32678fb6cd3`, 8,765 oleans, 3 m 13 s) |
| Targeted invalidation | `rc2-focused.log:36-39` (deleting `Cardinality.olean` rebuilt only `Cardinality`, 0.967 s) |
| Resource-safe concurrency | one admission slot; `scripts/lean-admission.sh` lock/reuse/owner-token logic; `AGENTS.md:291-300`; `native-serve-admission.log` |
| Pinned identity | `lean-toolchain` rc2, `lake-manifest.json:8` Mathlib rev, `rc2-verification.md` identity table |
| Producer/consumer refresh | Beam dependent refresh (`native-beam-ops-rc2.log:24-25`); actual downstream `CasContract` build (`downstream-contract-consumer.md`) |
| Native import/target/profiling/lint | `justfile` `imports` (`lake shake --explain`), `profile`, `lint`; `native-lint-code-quality.log` is JSON |
| Independent formal checks | `lake check --from-export` accepted; axiom audit `Build completed successfully (19632 jobs)`; vacuity/no-sorry audits in `justfile:95-120` |
| Machine-readable, not process-success | lint JSON consumed as data; `lake check --from-export` judgement parsed; `lake query-olean` (`runs/rc2-query-olean.json`) |

The partly-demonstrated sub-point is **failure preservation of useful caches**. `scripts/cache-get.sh`
contains the intended logic (skip a failed package without dropping the store; warn rather than seed
an uncertified tree; never drop an entry a running build owns) and `docs/mathlib-build-store.md`
describes it, but I did not find an **induced failed-preparation run** that proves the store survived.
The evidence shows the design and its normal operation, not a red/green failure test.

Also note: the repository deliberately does **not** adopt Lake's `enableArtifactCache` /
`LAKE_ARTIFACT_CACHE`; `docs/mathlib-build-store.md:228` explains that the hardlink store is keyed
by revision/toolchain and the Lake cache is keyed more finely. That is a legitimate evaluation
outcome under the bullet ("evaluate … against the existing shared Mathlib store"), but the
`restoreAllArtifacts` / on-demand artifact-download experiments the issue names were not exercised.

### Bullet 3 — public/private justfile surface, shared hooks and CI exercised by intended callers, one-file/one-case selection, rejection, no hidden preparation, exact staged/outgoing/candidate scope, diagnostic preservation, failure controls

**Verdict: demonstrated, with a stale-surface-evidence caveat.**

| Required property | Evidence |
| --- | --- |
| Public surface | `justfile:60` (`test-file`, `[doc]`), `justfile:134-141` (`check-file`, `[doc]`); all other recipes carry `[private]`, including `test` (`justfile:95-96`, both `[doc]` and `[private]`) |
| Listing evidence | `logs/verify-3122-just-list.txt` shows exactly `check-file` and `test-file` |
| One-file/one-case selection | `justfile:63-74`; `scripts/beam-loop.sh:155-162` |
| Missing/zero/empty/comment-only rejection | `justfile:63-74`; `scripts/lean-source-has-content.py` (nested block comments, comments-in-strings); `native-recovery-selectors.log` |
| No hidden preparation | `test-file` calls `beam-release-workspace.sh` + `lean-admission.sh` (coordination) but performs no download/install; `test-prepare` is private (`justfile:273-286`) and README says it runs only for explicit changed inputs (`README.md:207`) |
| Staged-index scope | `native-candidate-scope.log` (a): staged blob differs from worktree → refuses to compile; green run after match |
| Outgoing/candidate scope | `ai-review-ci-pre-push.log:676-679` (outgoing Lean files + direct importers); wrong-candidate/refusal cases |
| Diagnostic preservation | logs carry selector, exit status, elapsed, admission identity, stdout/stderr (e.g. `rc2-focused.log`, `ai-review-ci-pre-push.log`) |
| Shared hooks | real `ai-review-ci` pre-commit/pre-push output in `native-recovery-hooks.log`, `ai-review-ci-pre-commit.log`, `ai-review-ci-pre-push.log` |
| Privacy guard | `just-privacy.log`: `just test`/`just build`/`just _lean-axiom-audit` denied; `test-file`/`check-file` allowed |
| CI | `justfile:304` `test-ci: test-image-lock test`; `.github/workflows/ci.yml` runs it; observed `success` at both `ea32dc76` and `6953a384` |

Caveats:

1. The only `just --list` capture is `logs/verify-3122-just-list.txt`, taken at revision
   `3122a91d` (see its filename and `rc2-focused.log` heading lineage). At HEAD the selector
   signatures are `*FILES` (`justfile:60`, `justfile:135`), while that listing says `FILE`. The
   private annotations are unchanged, so the surface is very likely still two entries, but it is
   **not re-captured at the delivery pin**.
2. The selector-rejection log `native-recovery-selectors.log` is at `3642851631`, and its
   "multiple" cases (`just test-file a.lean a.lean`, `just check-file a.lean b.lean`) produce just's
   "Justfile does not contain recipe …" rather than the current explicit `expected exactly one`
   message. The current code (`justfile:63`, `:138`) would reject cleanly, but that exact behavior
   is not shown at HEAD.
3. The hooks are **not installed in this checkout** (`core.hooksPath` unset). The hook evidence is
   retained output, not a hook run by this working tree.
4. `just-privacy.py` was initially reported absent from the image (`native-recovery.md`); the later
   records say it was recovered from `dzackgarza/ai` commit `26275f9a` and run (`just-privacy.log`).
   The final artifact is coherent, but the evidence tree contains both statements.

### Bullet 4 — substantive definition/interface edit and proof repair with real dependents, positive/negative checks, source/reuse review, independent batch build, upstream/downstream consumption

**Verdict: partially demonstrated.**

What is real:

- `CardinalLiteral.denote` changed at `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean:106`:
  `.finite n => ⟨n⟩` → `.finite n => setsCardinality.obj ⟨Fin n⟩`.
- Added `CardinalLiteral.denote_finite` (`Cardinality.lean:111`), used to repair `denote_inj`
  (`:119`) and `cardinality_literal` (`FiniteSubsetLiterals.lean:158-162`).
- `git diff 439a47cc..HEAD` on the library sources is 26 insertions / 7 deletions; the statements of
  `denote_inj` and `cardinality_literal` are byte-identical to the pre-change statements, so no
  hypothesis was added and no obligation weakened.
- Real dependents: `FiniteSubsetLiterals.lean` and `FiniteSubsetLiteralTests.lean`; the tests have
  positive (`|{1,2,3}| = 3`) and separating (`≠ 4`, `≠ ℵ₀`) examples (`FiniteSubsetLiteralTests.lean:156-167`).
- Complete dependent build at the change (`logs/batch-3122a91d-lake-build.log`), full build 13,094
  jobs, and the downstream `lean-cas-dsl-leaf-contracts` at `1c598685` builds `CasContract`
  (`5,879 jobs`, exit 0) and its `InterfaceTests.lean` imports and checks the changed module
  (`downstream-contract-consumer.md`; `downstream-contract-consumer.log`).
- Source/reuse review is recorded in `source-derived-repair.md` (Mathlib/corpus searches and the
  reason `Cardinal.toNat` is not the right route).

Why only partial:

1. **Interface half is limited, by the branch's own admission.** `native-convergence.md:79-82`:
   "the edit does not change the interface type or the extensional function; the independent audit
   graded the 'interface' half as limited." The edit changes **ownership/route** (`⟨n⟩` → the
   registered `setsCardinality` functor on `Fin n`) but is extensionally the identity (`n ↦ n`,
   `ℵ₀ ↦ ℵ₀`). That is a legitimate source-ownership repair, but it is not a change to the
   mathematical interface, and the acceptance bullet asks for a "substantive definition/interface
   edit".
2. **Negative controls are weaker than they read.** `source-derived-repair.md:246-252` states that
   `FiniteSubsetLiteralTests.lean` (`evaluateAndDecide`/`expectRefused`, lines ~70-104) returns
   `none` for **any** exception and treats `none` as "refused". A failure selective to the negative
   statements is therefore indistinguishable from a correct refusal. The positive statements are
   kernel-checked and would catch a globally broken evaluator, but the negative side is not a strong
   separation. This is honestly recorded, and it is pre-existing, but it limits the claim.
3. **The final definition edit was not itself run through the rc2 Beam cycle.**
   `native-beam-ops-rc2.log` is on `FiniteSubsetLiterals.lean` (the dependent proof file) at
   `445c250b`. The proof-repair red→green Beam sequence was at `3122a91d` with the rc1 `Cardinality`
   blob `a8dbbcf4…`; HEAD's `Cardinality` blob is `423d9abb…` (the later change drops an unused
   `Cardinal.mk_fin` from `simp`). The final `Cardinality` edit is verified by `just test-file` and
   `lake check --from-export`, not by a fresh rc2 Beam probe of that file.

### Bullet 5 — reconcile Spec Kit tasks, plan/quickstart, README and agent instructions in place; no competing process docs; no duplicated sibling infrastructure; no unowned original requirements

**Verdict: demonstrated, with two administrative gaps.**

| Requirement | Evidence |
| --- | --- |
| Spec Kit tasks | `specs/001-catalogue-inputs-for-the-cas/tasks.md:86` T001 `[X]`; `:693` Phase 51 refines the `T088` umbrella; `:716-769` T342–T348 `[X]` |
| Plan / quickstart | `specs/001-catalogue-inputs-for-the-cas/plan.md` feedback-loop section names the real commands; `quickstart.md` carries the co-development route |
| README / AGENTS | `README.md:203-207`; `AGENTS.md:274-282`; `docs/beam-feedback.md:49-55` |
| Spec acceptance row | `spec.md` adds `SC-014` for issue #248 |
| No competing workflow doc | `scripts/beam-loop.sh` is the private lifecycle owner; the upstream skill is fetched, not vendored; the MCP refusal is documented |
| No duplicate sibling infra | `docs/beam-feedback.md` and `plan.md` say the formal gate does not import downstream packages; downstream execution is evidence at its own owner |

Gaps:

1. `.specify/feature.json` is **absent** in this checkout (no history of it on any ref). The
   repository `AGENTS.md` says `.specify/feature.json` "names the feature of the next applicable
   Spec Kit task … set it with `jq`." This is not necessarily a #248 defect — the file may be
   local-only — but it is not present to demonstrate the reconciliation instruction.
2. The `T088` umbrella remains `[ ]` (`specs/002-foundational-corpus-sweeps/tasks.md:522`) while its
   Phase 51 refinement tasks are `[X]`. That is consistent with the issue being reopened, but it
   means the reconciliation is intentionally incomplete and should not be reported as closed.

---

## 4. Discrepancies between claims and artifacts

1. **Reopen comment is stale about main CI.** The `17:08:50Z` comment says main CI at `6953a384`
   "was still `IN_PROGRESS` when last read and is not being called a green gate." The check-runs
   API now shows that job `completed` / `success` at `17:22:20Z`. The comment was true when written;
   it is no longer the current state.
2. **"No substantive gap remains" contradicts the branch's own limits and the owner's action.**
   `native-convergence.md:100` says "No substantive gap remains in the implementation, evidence or
   documentation." The same document says the interface half is limited (`:81-82`) and the export
   replay is unsandboxed (`:38-39`); `source-derived-repair.md` records the negative-control weakness;
   and the owner reopened #248 for missing domain/delivery acceptance. The sentence overstates.
3. **`just-privacy.py` availability is stated two ways.** `native-recovery.md` says it is absent from
   the image; `audit-repairs.md`/`native-convergence.md` say it was recovered from `dzackgarza/ai`
   commit `26275f9a` and run. The final run log exists, but the evidence tree is internally
   inconsistent about the intake state.
4. **The `just --list` / selector-rejection evidence predates HEAD.** `logs/verify-3122-just-list.txt`
   is at `3122a91d` and lists `check-file FILE` / `test-file FILE`; HEAD's recipes are `*FILES`
   (`justfile:60`, `:135`). `native-recovery-selectors.log` is at `3642851631` and its multiple-arg
   cases fail as just parse errors, not as the current explicit `$# -eq 1` rejection. The behavior is
   implemented at HEAD, but the captured surface/rejection evidence is not from HEAD.
5. **The final-pin independent replay is unsandboxed.** `native-convergence.md:38-39` records
   `bwrap: Can't mkdir /run/user: Read-only file system` (`native-convergence.md:38-39`); the
   accepted rc2 run is labelled unsandboxed. The sandboxed replay is rc1 at `22b20c24`. CI runs the
   sandboxed check, and that is green, but the retained "independent formal check" at the delivery
   pin is not the sandboxed one.
6. **Branch size and log tracking conflict with the issue's "keep supporting logs/probes untracked".**
   `git diff --stat 439a47cc..HEAD` = 694 files, 2,626,568 insertions, 58 deletions; 2,403,406 of
   those insertions are under `build-timings/`. HEAD tracks 688 `build-timings/` files, of which 219
   are `*.admission.log`, even though this branch adds `/build-timings/*.admission.log` to
   `.gitignore` (`:15`). Main already tracked 688/219 at the parent, so this is an existing repository
   convention, not an #248 invention — but the issue text explicitly asks for supporting logs/probes
   to stay untracked, and the branch adds 472 more build-timing files.
7. **`source-derived-repair.md` overstates the Lean diff.** `:233-234` says
   `git diff main...HEAD -- '*.lean'` touches only `Cardinality.lean` and `FiniteSubsetLiterals.lean`
   (26 insertions, 7 deletions). At HEAD the same pathspec also lists
   `docs/evidence/issue-248-fast-rich-feedback/consumer-workspace/Consumer.lean`. The library-source
   claim is true; the literal `*.lean` claim is not, because the evidence-workspace consumer is a
   `.lean` file. It is a documentation-precision issue, not a source defect.
8. **Beam rc2 ops were recorded at `445c250b`, not at `ea32dc76`.** The log itself says so
   (`native-beam-ops-rc2.log:2`). This is not a content mismatch — the `FiniteSubsetLiterals.lean`
   blob at `445c250b` is exactly HEAD's `1cc19247…` — but a reader should not treat the log as a HEAD
   commit checkout.
9. **PR body said `Closes #248`, and the merge auto-closed it, but the owner reopened it.** The
   administrative close is not acceptance. This is consistent with the reopen comment, but the PR
   body/merge event alone must not be counted as bullet satisfaction.

---

## 5. Limits of this assessment

- **No execution.** I did not run Lean, Lake, Beam, `just`, the hooks, or CI. Every conclusion is
  about the retained artifacts and the public GitHub state. A log can be complete and still not
  reproduce; I cannot certify reproducibility from here.
- **Shared host constraint.** The single Lean admission slot was occupied by another producer; the
  repository's own `AGENTS.md` forbids adding a second Lean process. I did not kill or wait on the
  other producer.
- **Hooks are not installed in this checkout** (`core.hooksPath` unset), so the hook evidence is
  the retained `ai-review-ci` output, not a live pre-commit/pre-push invocation.
- **`just --list` was not executed.** The public surface is judged from the `[doc]`/`[private]`
  annotations and the retained `verify-3122-just-list.txt`, which is from an older revision.
- **The owner's process acceptance is out of reach.** The reopen comment requires a real independent
  coordinator with an actual Open Math OS chat and a `capture-baseline` occurrence, and says the
  generic `aligned` record is not the required domain acceptance. Nothing in this repository or the
  public GitHub API evidences that coordinator. I do **not** claim it exists, and no amount of
  repository evidence could establish it.
- **I cannot adjudicate mathematical intent.** Whether the `CardinalLiteral.denote` route change is
  the *intended* mathematics is a question for the mathematician and the owning source, not for this
  assessment. I only checked that the statements were preserved and the dependents build.
- **Evidence-tree claims are author statements.** Where I did not re-derive a number from a blob or
  a log line (for example the full 13,094-job build and the 5,879-job consumer build), I am
  reporting the retained artifact, not an independent reproduction.

---

## 6. Bottom line

| Bullet | Verdict |
| --- | --- |
| 1. Pinned native Beam workflow on real source | **Demonstrated** by retained rc2 envelopes/logs, with CLI-instead-of-MCP and unsandboxed-final-replay limits |
| 2. Shared builds, reuse, invalidation, concurrency, identity, refresh, native diagnostics | **Demonstrated**, except failure-preservation is design/code rather than an induced failure run |
| 3. Public/private surface, hooks, CI, selectors, scope, failure controls | **Demonstrated**, with `just --list` and selector-rejection evidence captured only at older revisions |
| 4. Substantive definition/interface edit + proof repair | **Partially demonstrated** — real edit, real proof repair, real dependents and downstream consumer, but the edit is extensionally identity, the interface half is explicitly limited, and negative controls have a recorded weakness |
| 5. Spec Kit / plan / quickstart / README / AGENTS reconciliation | **Demonstrated**, with `.specify/feature.json` absent and the `T088` umbrella deliberately still open |

The five **implementation** bullets are largely supported by a large, unusually detailed evidence
tree, and the branch's CI is green at both the head and the merge commit. The weakest substantive
area is bullet 4: the "definition/interface edit" is real but content-preserving, and the negative
controls are weaker than the surrounding prose implies. The largest non-mathematical concerns are
the stale evidence captures (bullets 1 and 3), the unsandboxed final replay, the branch's 2.4M-line
`build-timings/` addition, and the fact that the issue's **domain/delivery acceptance** — the reason
the owner reopened it — is a separate process obligation that this repository's artifacts do not and
cannot demonstrate.
