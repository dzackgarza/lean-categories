## Summary

Implements the fast, rich Lean Beam/Lake feedback loop for mathematical formalization
(issue #248, feature 001 T088 umbrella and its execution tasks T342–T348).

The loop is a pinned native Lean `beam` server plus bounded Lake producers, wired into
public and private `just` recipes and the shared `ai-review-ci` hooks:

- **`just check-file FILE`** — pinned Beam update+sync diagnostics for exactly one
  repository-relative Lean source; goals, valid/invalid speculation, checkpointing and dependent
  refresh are exposed through the private `just beam` surface and `scripts/beam_probe.py`.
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

Delivery-pin figures are from this branch at `leanprover/lean4:v4.37.0-rc2`, Mathlib
`f32678fb6cd34a4a6cd8eb0f89cab6197b079716`, under the single shared admission slot. They are
single observations of the demonstrated edits, not latency targets or acceptance thresholds. The
rc1 records remain bounded historical evidence in `docs/evidence/issue-248-fast-rich-feedback/`.

| Check | Result |
| --- | --- |
| Cold `LeanCategories.All` | `Build completed successfully (13094 jobs)`, exit 0 |
| Warm full `just test`, all ten stages | exit 0 in 21.3 s; no-sorry, vacuity, Mathlib lint, unused, axiom audit |
| Axiom audit | exit 0; only `propext`, `Classical.choice`, `Quot.sound` |
| Focused `just test-file`, three modules | exit 0, 1.31–1.43 s each under the 60 s budget |
| Targeted invalidation | one `Cardinality.olean` removed, exactly `Cardinality` rebuilt (0.967 s) for its dependent |
| Actual downstream contract consumer | `lean-cas-dsl-leaf-contracts` at `1c598685`, path dependency on this worktree, same pin/store; `lake build CasContract` 5,879 jobs, exit 0; its `InterfaceTests` imports the changed module |
| Compatible consumer package | separate Lake package with a `path` dependency, same pin/store; `lake env lean Consumer.lean` exit 0 (4.1 s first run, 1.09 s warm), positive and two separating cases |
| `just check-file .../Cardinality.lean` | Beam version 1, 0 diagnostics, `save_ready: true`, 3.81 s |
| Public surface | `just --list` shows exactly `check-file` and `test-file` |
| Selectors / admission | missing, empty, comment-only, multiple and malformed inputs rejected; contended budget expires with `producer_was_not_started`; stale marker refused |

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

- The rc2 `lake check --from-export` replay is unsandboxed because this VM's `/run` is read-only and
  bwrap cannot start; the result is labelled, and CI runs the sandboxed check.

Closes #248
