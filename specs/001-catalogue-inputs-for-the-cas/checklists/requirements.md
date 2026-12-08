# Specification Quality Checklist: Catalogue inputs for the computer-algebra roadmap

**Purpose**: Validate specification completeness and quality before planning
**Created**: 2026-11-25
**Feature**: [spec.md](../spec.md)

## Content Quality

- [x] No implementation details beyond the registry concepts that the consumers read
- [x] Focused on the value for the readers of the registry
- [x] Written for a mathematician and a consumer author
- [x] All mandatory sections completed

## Requirement Completeness

- [x] No [NEEDS CLARIFICATION] markers remain
- [x] Requirements are testable and unambiguous
- [x] Success criteria are measurable
- [x] All acceptance scenarios are defined
- [x] Edge cases are identified
- [x] Scope is bounded: issues #182 to #225, the scaffolding of the 51 categories and the seven COMPLAINTS.md entries of FR-047 to FR-052, the LC-16 registration gate of FR-051 (e), FR-053 and FR-053a–FR-053u, and the ordinary mathematical construction interfaces in the opening specification
- [x] Dependencies and assumptions identified

## Feature Readiness

- [x] All functional requirements have acceptance criteria (tasks.md)
- [x] User scenarios cover the four readers
- [x] Feature meets the measurable outcomes of the success criteria

## Issue #248 — Fast, rich Lean Beam/Lake feedback (2026-12-04)

- [x] CHK248-001 FR-053a/053c/053d name the actual toolchain-bundled Beam (`lean-beam` 0.2.0), supported operations and lifecycle: a resident admitted owner started once through the shared slot, clients attaching to it, no second owner or raw `lean-beam serve` for a workspace, and no unconditional toolchain/store/readiness preparation before ordinary steps.
- [x] CHK248-002 FR-053b states version-associated, source-located result classes (transport, semantic failure, partial progress, diagnostic completion, checkpoint eligibility, verification) and forbids stale-success reporting.
- [x] CHK248-003 FR-053c states the supported external-build/refresh boundary (CLI owner stop, producer settlement, importer refresh; raw MCP is not registered because it would bypass the slot) and that accepted probes/checkpoints are not proofs or saved source.
- [x] CHK248-004 FR-053e distinguishes doctor/beam/check, loop/test-file, test-commit, test-push and test-ci/test with independent full formal verification.
- [x] CHK248-005 FR-053f preserves existing single-process lock, hardlink store, local mutable traces, preflight, no second Mathlib/toolchain install, and native Lake/Lean tooling.
- [x] CHK248-006 FR-053g records the command, revision, pinned identity, cache state, first diagnostic, rebuilt modules, complete edit-to-result interval and exit status for the demonstrated edits, with unchanged consumer/negative controls, and does not introduce paired timing or acceptance targets.
- [x] CHK248-007 FR-053h keeps the formal gate independent of downstream packages and keeps the one-way evidence firewall (Beam/leaf/runtime not mathematical authority).
- [x] CHK248-008 Acceptance is tied to real catalogue/registry modules plus unchanged importing consumer and negative controls; proposed warm targets are labelled defaults, not acceptance thresholds.
- [x] CHK248-009 FR-053i requires the complete upstream skill at its real harness path, the setup script's own check output naming harness, resolved path and bundle identity, and a harness-side invocation of the pinned workflow; a blocker leaves the requirement open and a CLI-only transcript is not a substitute.
- [x] CHK248-010 FR-053j requires a delivered-pin inspection matrix covering signature/universe/instance context, definitions, references, goals, document and workspace symbols, and `todo` for holes/sorries/errors/actions/incomplete proofs, with speculation, sync, stale, checkpoint and refresh as separate rows and earlier evidence only where its inputs are unchanged; it also requires the supported all-severity selection whenever warnings or information are in scope, keeps returned per-severity counts/items distinct from readiness, and treats `save_ready` with zero blocking errors as not acceptance.
- [x] CHK248-011 FR-053k fixes one status contract: every subcommand returns non-zero on `success: false` or non-empty blocking diagnostics, including `sync`/`refresh`; a transport success or empty stream is never elaboration success.
- [x] CHK248-012 FR-053l demonstrates failed preparation/certification/replacement preserving and reusing the same certified entry with its marker intact and no unrelated re-elaboration, and evaluates the native artifact-cache, mapping, on-demand restoration and `restoreAllArtifacts` at the delivered pin with a concrete inapplicability reason if ruled out.
- [x] CHK248-013 FR-053m requires machine-readable target/query JSON with documented building behaviour, real-declaration profiling read as data, `lint --code-quality` consumed as data where exit zero is not zero findings, and `lake check`/`lake comparator` JSON verdicts, with no thresholds or campaign.
- [x] CHK248-014 FR-053n requires exactly the focused selectors public, hooks installed and exercised by a real `git commit` and `git push`, selector and untracked-Lean refusals witnessed at the delivered revision, and a reproducible privacy guard whose unavailability is a boundary rather than a discharge.
- [x] CHK248-015 FR-053o routes `plan.md`, `quickstart.md`, `README.md` and agent instructions through the upstream Beam workflow and the two public selectors, names `test-prepare` as the private changed-input-only owner, forbids an unconditional cache prerequisite, and keeps other checks at their owners' boundaries.
- [x] CHK248-016 FR-053p requires every retained record to support its claim or be relabelled: no empty failure diagnostic, no replayed consumer as execution, no stale selector/admission record as current, no mismatched checkpoint provenance, no unsupported figures, and external-boundary items recorded as such.
- [x] CHK248-017 FR-053q requires the dependent's own failing control, a non-vacuous refusal helper, documentation naming the lemmas the final proof uses, and a downstream consumer that builds its contract test rather than replaying it, with no statement rewritten to manufacture an interface change.
- [x] CHK248-018 FR-053r fixes both the population relation and the five-control architecture, with named owners, distinct fixture declarations and effect order. Rejection is the **union** of the `LeanCategories`/`CasCatalogue` name-prefix population (covering `LeanCategories.Tools.*`) and every constant whose defining module is a `LeanCategories` module (covering outside-prefix declarations such as `AddSubgroup.Completion`), with `.recInfo` entries **included** because `.recInfo` is a `ConstantInfo` kind. Count is a `LeanCategories` module excluding `Tools` and `.recInfo` entries — a subset of the union's module branch — and that exclusion is a counting rule only. The **observed axiom set is taken over the count population and decoupled from rejection**, and the summary reports a set of axiom names, never a per-declaration multiplicity or an unqualified audited population. `Tools/AxiomAudit.lean` publicly imports `LeanCategories.All`, so the predicate lives in `LeanCategories/Tools/AxiomAudit/Core.lean` (imports only `Lean.Util.CollectAxioms` and `Lean.Elab.Command`), while `AxiomAudit.lean` keeps its `All` import and re-exports so the production control is the existing `_lean-axiom-audit` invocation, never pruned. Fixtures have distinct declarations, because `RunnerReject` imports all of them and duplicates would collide: `ContentClean` with `cleanDef` and `cleanTheorem` (**no axioms**); `ContentPropext` with `propextOnly` (**`[propext]`**, printed not inferred); `ContentViolating` with `axiom NonPermitted` and `def Carrier`; `ContentRecursor` importing it with `inductive Wire` whose generated **`Wire.rec`** carries `NonPermitted`; `OutsidePrefix` with `PublicContract.OutsideNonPermitted` and `PublicContract.outsideCarrier` outside both prefixes; and `ToolsViolating` with `LeanCategories.Tools.AxiomControls.ToolsNonPermitted` and `toolsCarrier`. The negative runner's expected membership table lists each constant with its owning module, kind and expected closure and flags — `Carrier`, `Wire`, `Wire.mk` rejected and counted; **`Wire.rec` rejected but count-excluded**; `outsideCarrier` rejected and counted; `toolsCarrier` rejected but count-excluded. Each runner ends in an explicit `run_cmd` with stated effect order: `RunnerReject` generates and writes `docs/evidence/…/axiom-controls/count-artifact-<rev>.json` **before** `reject` throws; `RunnerEmpty` and `RunnerProper` do `reject` then `emitSummary`; build and direct-`lean` results are recorded separately with expected polarity, `RunnerReject` must fail at elaboration. The five controls are full-production complete rejection, rejection/count exclusion, clean empty success, clean proper success, and synthetic parser rejection in `tests/test_axiom_summary.py`, invoked as `scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_axiom_summary.py` and added to the existing full `test` selection, treating a missing path, empty file, malformed JSON, truncated summary, a syntactically valid summary missing declaration count, observed set or `sorryAx`, and an entirely absent report as failures, never zero violations. Regenerated-reference-graph equality applies **only to the production summary**; minimal runners carry a same-environment count artifact or the exact expected count from their named declarations (two for `RunnerEmpty`, one for `RunnerProper`), since the production graph cannot see unimported fixtures.
- [x] CHK248-019 FR-053s requires import analysis on a settled tree followed by an explicit recorded decision for every suggested direct import (genuine missing import added import-only, deliberate side-effect import preserved with its reason), records any unrepaired incomplete set as an open obligation, and retains the ban on broad hot-loop shake runs, automatic import rewriting and green-by-addition.
- [x] CHK248-020 FR-053t requires the owner's 600,000 ms ordinary caller maximum measured entry-to-completion including admission wait, refusal before the producer starts with a distinct non-zero policy status, no acceptance by expiry within a longer allowance, and an explicit delivery/CI boundary as the only larger-budget exception, all stated where the caller reads them. The ordinary maximum is a policy constant, not a configuration: a raised `LEAN_ADMISSION_MAX_BUDGET_MS` or any other configuration must be rejected or clamped to 600,000 ms before the producer starts, with a regression exercising `LEAN_ADMISSION_MAX_BUDGET_MS=3600000` and `LEAN_ADMISSION_BUDGET=1h` with the boundary cleared or set to `ordinary` (the full gate exports `delivery`), observing the policy refusal with no producer execution, while a separate delivery positive control keeps the larger allowance working.
- [x] CHK248-021 FR-053u requires `[doc("…")]` on the private default listing, privacy for every alias of a private recipe, and README ownership of the build/test/shared-QC logic, without exposing any non-focused recipe (`just --list` unchanged).

## Notes

- The requirements name registry rows and Mathlib declarations. These are the mathematical
  objects of the feature, not implementation choices.
