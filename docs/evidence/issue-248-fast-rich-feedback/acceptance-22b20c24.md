# Acceptance evidence at `22b20c24`: budgets, independent checks, consumer (now T345/T346)

> Historical task IDs: the current task list numbers these execution tasks T345/T346.
>
> Correction (native run `a5734ff5`): an earlier version of the table below named three object ids
> that do not exist in this repository. The ids now shown are exactly `git rev-parse
> 22b20c24:<path>`. The earlier statistical timing summary in this document and its
> `#paired-measurements` link were removed because issue #248 excludes paired timing experiments and
> statistical reporting; the raw sample files remain historical records and are not acceptance
> evidence. The delivery-pin single observations are in `rc2-verification.md`.

This record closes the two caller-budget defects from
[issue comment 7427352534](https://github.com/dzackgarza/lean-categories/issues/248#issuecomment-7427352534)
and supplies the T091/T092 evidence that the earlier records did not contain. It is evidence about
the development loop, not mathematical authority: Beam checkpoints, Lake command success and this
document do not accept mathematics. The source-derived repair and its independent review remain in
[`source-derived-repair.md`](source-derived-repair.md); the durable loop record is
[`docs/beam-feedback.md`](../../beam-feedback.md).

## Revision and environment

| item | value |
| --- | --- |
| evidence-producing revision | `22b20c24df8624669defffb5d4cbbec895af4b3d` (`itree/248`) |
| policy/source banked as | `c9cf1384bed121caa209f9edc930142933bc08aa` |
| changed module blob | `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` = `a8dbbcf493016db83eae6eaa796ab9b137e48488` |
| dependent blob | `Foundation/FiniteSubsetLiterals.lean` = `1cc19247fc6d9550a3eed2e3d6149eeefc60c18b` |
| consumer-test blob | `FiniteSubsetLiteralTests.lean` = `4fa584197c5b68f482f149733af441b437f284a9` |
| host | `runnervm5g69j` |
| toolchain | `leanprover/lean4:v4.37.0-rc1` |
| Mathlib | `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` |
| admission | one shared slot, `/tmp/ai-review-ci-heavy-gate/slot-1.lock`; every figure below is entry-to-completion |

The two review-named defects were:

- `logs/axiom-audit.log` admitted `just _lean-axiom-audit` with `budget_ms=1800000`;
- `batch-3122a91d-lake-build.log` admitted ordinary `lake build` with `budget_ms=7200000`.

Both exceed the standing 600,000 ms limit. The completed technical output was not invalidated, but
the allowances were not compliant.

## Caller-budget remedy

`scripts/lean-admission.sh` now refuses an ordinary budget above 600,000 ms unless the caller states
`LEAN_ADMISSION_BOUNDARY=delivery`. `just build` defaults to `LEAN_BUILD_BUDGET=600s`;
`_lean-axiom-audit` defaults to `LEAN_AXIOM_AUDIT_BUDGET=600s`; only the full `just test` gate is the
delivery boundary, and it builds `LeanCategories.All` before the audit so the direct-source audit
finds a warm olean. Retained outputs are in
[`logs/acceptance-22b20c24-selection-budget-controls.log`](logs/acceptance-22b20c24-selection-budget-controls.log):

| command | result |
| --- | --- |
| `LEAN_ADMISSION_BUDGET=601s scripts/lean-admission.sh true` | exit 2, `refusing budget_ms=601000: the ordinary caller limit is 600000 ms...` |
| `LEAN_ADMISSION_BUDGET=600s scripts/lean-admission.sh true` | exit 0, `budget_ms=600000`, `elapsed_ms=30` |
| `just test-file LeanCategories/NoSuchFile.lean` | exit 2, `no such Lean file` |
| `just test-file LeanCategories` | exit 2, `expected one .lean source path` |
| `just test-file .tmp/empty.lean` | exit 2, `an empty source file selects no elaboration case` |
| `just test-file FILE1.lean FILE2.lean` | exit 1, `justfile does not contain recipe ...` (one selector only) |
| `just test-commit LeanCategories/NoSuchStagedFile.lean` | exit 2, `no staged blob` |

## The later runs are compliant

| operation | admission | outcome |
| --- | --- | --- |
| direct axiom audit `lake env lean LeanCategories/Tools/AxiomAudit.lean` | `budget_ms=600000` | `elapsed_ms=2580 status=0`, exit 0 |
| prepare the whole library, `lake build LeanCategories.All` | `budget_ms=600000` | `Build completed successfully (13092 jobs)`, `elapsed_ms=553160 status=0` |
| ordinary `just build` (default target, warm) | `budget_ms=600000` | `Build completed successfully (8585 jobs)`, `elapsed_ms=1670 status=0` |
| forced three-module dependent rebuild | `budget_ms=600000` | `6652 jobs`, `elapsed_ms=5590 status=0` |
| consumer elaboration | `budget_ms=600000` | `elapsed_ms=1720 status=0` |

The earlier `lake exe lean-categories-axiom-audit` path is the measured cause of the old allowance:
it began compiling native code for every module (443 modules built before the 600 s bound, with the
13,092-job `All` target still incomplete). Running the audit source through the already elaborated
library removes that compilation, so the audit now finishes in 2.6 s and needs no extended budget.
The `LeanCategories.All` preparation is itself inside the ten-minute budget at 553 s.

The ordinary `just build` figure is a warm replay: the changed modules and the rest of the library
were already built. The fresh-elaboration evidence is the forced three-module rebuild below, and
the `3122a91d` batch in [`source-derived-repair.md`](source-derived-repair.md) (145 s, 8,585 jobs).

## Independent formal checks on the changed declaration

### `lake check --from-export` (accepted)

The default-target `lake check --json` was attempted first and exceeded 600 s (exit 124) because it
exports and replays the whole project; the attempt is retained in
[`logs/acceptance-22b20c24-lake-check-default-target.log`](logs/acceptance-22b20c24-lake-check-default-target.log).
The applicable targeted check is an export of the changed module and its import closure:

```
lake env leanexport LeanCategories.Catalogue.Semantics.Foundation.Cardinality > .tmp/cardinality.ndjson
lake check --from-export .tmp/cardinality.ndjson --json
```

The export is 2,603,626,330 bytes / 45,741,650 NDJSON lines with SHA-256
`5a932cfc2ea133cf18cb5870a1f4a451a44ed520e09122676d7302ffa13ad268`
([identity record](logs/acceptance-22b20c24-export-identity.txt)); the identity record names the
producing revision `22b20c24` and the `Cardinality.lean` blob `a8dbbcf4…`, so the input is
established even though the 2.6 GB export itself is not committed. The check completed in `elapsed_ms=580220`,
exit 0, and returned:

```json
{"version": "0.1.0",
 "sandboxed": true,
 "report":
 {"resolve_dependencies": {"output": {"str": {"string": ""}}, "judgement": "skipped"},
  "kernel_reports":
  {"Lean default":
   {"output": {"proc": {"stdout": "", "stderr": ""}}, "judgement": "success"}},
  "check_axioms":
  {"output":
   {"str": {"string": "Uses axioms: propext, Classical.choice, Quot.sound"}},
   "judgement": "success"},
  "build_report": {"output": {"str": {"string": ""}}, "judgement": "skipped"}},
 "judgement": "accepted"}
```

Retained: [`runs/acceptance-22b20c24-lake-check-from-export.json`](runs/acceptance-22b20c24-lake-check-from-export.json)
and [`logs/acceptance-22b20c24-lake-check-admission.log`](logs/acceptance-22b20c24-lake-check-admission.log).
`--from-export` establishes that the export is accepted by the kernel and uses only the permitted
axioms; it deliberately says nothing about the project configuration, so it complements rather than
replaces the ordinary Lake build and the axiom audit.

### Exported-declaration axiom audit

`LeanCategories/Tools/AxiomAudit.lean` runs `Lean.Util.CollectAxioms` over every exported
`LeanCategories`/`CasCatalogue` name and permits only `propext`, `Classical.choice`, `Quot.sound`.
The compliant run is [`logs/acceptance-22b20c24-axiom-audit.log`](logs/acceptance-22b20c24-axiom-audit.log);
[`logs/acceptance-22b20c24-axiom-admission.log`](logs/acceptance-22b20c24-axiom-admission.log)
records `budget_ms=600000` and `elapsed_ms=2580 status=0`.

## T092: a consumer workspace on the same pin

The consumer module lives outside the package, at `.tmp-consumer/Consumer.lean` (copy retained at
[`consumer/Consumer.lean.txt`](consumer/Consumer.lean.txt)). It imports only the published module and
checks the changed interface the way a downstream consumer does after re-pinning. It is a module
outside `LeanCategories/`, compiled in this workspace against the built library, not a separately
pinned consumer Lake workspace:

```lean
import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
open CasCatalogue.Foundation.Cardinality

#check @CardinalLiteral.denote_finite
#check @CardinalLiteral.denote_inj

example : (CardinalLiteral.finite 3).denote = ⟨(3 : Cardinal)⟩ :=
  CardinalLiteral.denote_finite 3

example : (CardinalLiteral.finite 3).denote ≠ (CardinalLiteral.finite 4).denote := by
  intro h
  have h34 : (3 : ℕ) = 4 := by injection (CardinalLiteral.denote_inj).mp h
  exact absurd h34 (by decide)

example : (CardinalLiteral.finite 3).denote ≠ (CardinalLiteral.aleph0).denote := by
  intro h
  exact absurd ((CardinalLiteral.denote_inj).mp h) (by decide)
```

Run with the built library on `LEAN_PATH`:

```
lake env lean .tmp-consumer/Consumer.lean
```

Exit 0, `elapsed_ms=1720`. The output confirms both signatures and elaborates all three examples
([`logs/acceptance-22b20c24-consumer-check.log`](logs/acceptance-22b20c24-consumer-check.log),
[admission](logs/acceptance-22b20c24-consumer-admission.log)). `grep` finds no reference to
`.tmp-consumer` in `LeanCategories/`, `justfile` or `lakefile.toml`, so `just test-ci` stays
downstream-independent; the consumer is evidence at its own owner, not mathematical authority here.
The command is recorded in [`quickstart.md`](../../../specs/001-catalogue-inputs-for-the-cas/quickstart.md).

A separate compatible Lake package at
[`consumer-workspace/`](../../../archives/docs/evidence/issue-248-fast-rich-feedback/consumer-workspace/) later consumes the same declaration through a `path`
dependency on the same toolchain and package store; its `lake env lean Consumer.lean` run is exit 0
(4.1 s first run, 1.09 s warm) with the positive and separating cases
(`consumer-workspace-run.log`).

## Historical raw samples (not acceptance evidence)

The earlier rc1 five-sample and three-sample records remain at
[`runs/paired-22b20c24/samples.tsv`](runs/paired-22b20c24/samples.tsv) as raw historical files. They
are not reproduced or summarised here and are not acceptance evidence: issue #248 excludes paired
timing experiments and statistical reporting. The delivery-pin single observations (focused run,
targeted rebuild, Beam check, warm gate) are in
[`rc2-verification.md`](rc2-verification.md).

## Acceptance-criteria map

| #248 criterion | evidence here and in the branch record |
| --- | --- |
| 1. installed harness uses pinned Beam on real source | `runs/t088-*`, `runs/t089-*`, `runs/t091-*`; doctor/status, inspection, success/failure speculation, versioned diagnostics, stale rejection, `save`/refresh, owner settlement in `source-derived-repair.md` |
| 2. shared-environment builds: reuse, invalidation, concurrency, pin, cache preservation, refresh, native diagnostics, independent checks | forced three-module rebuild (targeted invalidation), `lake check --from-export` acceptance, axiom audit, `lake query --json`, imports/profile/lint logs, contention witness `red-witnesses.md`, blob/pin identity above |
| 3. public/private surface, hooks, CI exercised with exact scope and rejection | `logs/verify-3122-just-list.txt`, `verify-3122-test-commit.log`, `verify-3122-test-push.log`, `selection-budget-controls.log`; `just test` is the full gate |
| 4. substantive definition/interface edit and proof repair with dependents and controls | `source-derived-repair.md`, blobs above, positive/separating tests, dependent `cardinality_literal` rewrite, independent batch and this kernel check |
| 5. single bounded edit-to-result observations and the bottleneck remedy | this document: the ten-minute caller cap and direct-source audit remedy; delivery-pin single observations in `rc2-verification.md` |
| 6. reconcile Spec Kit, plan/quickstart, README, agent instructions | `specs/001-catalogue-inputs-for-the-cas/{tasks,plan,quickstart}.md`, `README.md`, `AGENTS.md`, `docs/beam-feedback.md` |

## Limits kept explicit

- The full default-target `lake check` did not complete inside 600 s; the targeted module export was
  used and is labelled as such. It is a genuine kernel replay of the changed export, not a whole
  project acceptance.
- The warm ordinary build and the repeated samples are not cold-start or whole-library timings. The
  fresh whole-library preparation is the 553 s `LeanCategories.All` run.
- This evidence does not discharge native owner-sdd run `4db95419`, the independent non-author M10
  review, or the other mathematical exercises named in the issue. It closes the two caller-budget
  defects and supplies the T091/T092 artifacts; it does not itself close #248.
