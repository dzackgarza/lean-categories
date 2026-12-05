## Summary

Implements the fast, rich Lean Beam/Lake feedback loop for mathematical formalization
(issue #248, feature 001 T088 umbrella and its execution tasks T342–T348).

The loop is a pinned native Lean `beam` server plus bounded Lake producers, wired into
public and private `just` recipes and the shared `ai-review-ci` hooks:

- **`just check-file FILE`** — pinned Beam diagnostics for exactly one repository-relative
  Lean source (inspection, goals, valid/invalid speculation, versioned diagnostics,
  checkpoint, dependent refresh).
- **`just test-file FILE`** — one real compiler check through the shared admission slot,
  rejecting missing, empty, non-`.lean`, or multiple selectors.
- **`just test-commit` / `just test-push`** — exact staged-index and outgoing-ref scope,
  with real elaboration and the independent son-of-a-sorry scan.
- **`just build` / `just loop` / `just test`** — ordinary builds, tier-1 loop, and the
  full delivery gate; all record revision, environment, input and per-module timing in
  `build-timings/`.

Ordinary producers now get a hard **600,000 ms entry-to-completion** allowance.
`scripts/lean-admission.sh` refuses a larger budget unless the caller states
`LEAN_ADMISSION_BOUNDARY=delivery`; only `just test` is that boundary. The routine axiom
audit runs `LeanCategories/Tools/AxiomAudit.lean` through the already warmed library
instead of `lake exe`, which was the measured cause of the previous 1,800,000 ms
allowance.

### Source-derived repair included

`CardinalLiteral.denote` now sends finite literals through the registered
`setsCardinality` functor (`⟨Fin n⟩`), with `denote_finite` and repaired dependents
(`FiniteSubsetLiterals.cardinality_literal`, `FiniteSubsetLiteralTests`). This was a real
definition-level duplicate of the semantic source, found with the new loop and reviewed
independently.

## Verification

All figures below are from this branch on `runnervm5g69j`,
`leanprover/lean4:v4.37.0-rc1`, Mathlib `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`,
under the single shared admission slot. They are observations of the demonstrated edits, not
latency targets or acceptance thresholds; the delivery-pin rerun at `v4.37.0-rc2` is recorded in
[`rc2-verification.md`](rc2-verification.md).

| Check | Result |
| --- | --- |
| Forced three-module dependent rebuild | exit 0; 6,652 jobs; median 5.7 s (3 samples) |
| Focused `just test-file` on the changed + dependent modules | exit 0 each; 60 s budget; 1.3–1.4 s |
| Repeated focused / Beam diagnostics | `test-file` median 2,065 ms, p95 2,232 ms; `check-file` median 4,434 ms, p95 4,919 ms |
| Exported-declaration axiom audit | exit 0, `elapsed_ms=6040`, `budget_ms=600000`; only `propext`, `Classical.choice`, `Quot.sound` |
| `lake check --from-export` of the changed module | `judgement: accepted`, kernel success, same three axioms, 580 s |
| `lake build LeanCategories.All` | `Build completed successfully (13092 jobs)`, 553 s, exit 0 |
| Consumer workspace (`.tmp-consumer/Consumer.lean`) | exit 0 in 1,720 ms; positive and two separating cases |
| `just test-commit` staged scope | exit 0; staged syntax and elaboration |
| `just test-push` outgoing refs | exit 0; 7,942 jobs; no `sorry` |
| Budget refusal control | `601s` refused, `600s` accepted |

Durable record: [`docs/evidence/issue-248-fast-rich-feedback/acceptance-22b20c24.md`](docs/evidence/issue-248-fast-rich-feedback/acceptance-22b20c24.md),
[`source-derived-repair.md`](docs/evidence/issue-248-fast-rich-feedback/source-derived-repair.md),
[`red-witnesses.md`](docs/evidence/issue-248-fast-rich-feedback/red-witnesses.md), and
[`docs/beam-feedback.md`](docs/beam-feedback.md). Raw command output, Beam JSON, admission
logs and timing samples are retained under
[`docs/evidence/issue-248-fast-rich-feedback/`](docs/evidence/issue-248-fast-rich-feedback/)
and `build-timings/`.

## Documentation reconciled

`specs/001-catalogue-inputs-for-the-cas/{spec,plan,quickstart,tasks}.md`,
`specs/002-foundational-corpus-sweeps/tasks.md`, `README.md`, `AGENTS.md`,
`docs/beam-feedback.md` and the build-timing records now name the real commands and
evidence; `AGENTS.md` sends Lean edits through `just check-file`/`just test-file`
instead of CI. T345/T346 are ticked; T348 is this delivery.

`scripts/lean-admission.sh` also accepts `m`/`h` duration units. The delivery gate's
`LEAN_GATE_BUDGET` default is `1h`, which the earlier parser rejected, so `just test`
could not start its admitted group at all on this branch; the ordinary 600,000 ms cap
is unchanged.

## Known limits

- Whole-project `lake check` does not fit the 600 s ordinary budget on this host; the
  workaround is an export of the changed module and `lake check --from-export`, which is a
  genuine kernel replay of that export, not whole-project acceptance.
- Warm samples are not cold provisioning; the 553 s `LeanCategories.All` preparation and
  export generation are reported separately.
- Beam checkpoints are development state, never acceptance; independent Lake builds and
  the axiom/kernel checks remain the evidence.

Closes #248
