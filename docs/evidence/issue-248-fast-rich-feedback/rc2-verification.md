# Delivery-pin verification at `v4.37.0-rc2`

This record re-establishes the focused loop and the full gate at the pin current `main` carries
after the recovery merge. It is evidence about this host and this revision; the rc1 records remain
bounded evidence for their own pin and are not relabelled.

## Identity

| item | value |
| --- | --- |
| branch / worktree | `wt248-native-recovery` / `.scratch/wt248-native-recovery` |
| Lean tree | `a530b92467fbe7254af2e8d75a489e8a4337dfaf` (`git rev-parse HEAD:LeanCategories`) |
| toolchain | `leanprover/lean4:v4.37.0-rc2` |
| Mathlib | `f32678fb6cd34a4a6cd8eb0f89cab6197b079716` |
| host | 4 vCPU, 15 GB, single machine-wide admission slot |
| Beam bundle | `lean-beam 0.2.0`, source commit `af3ebb9e7a45ce788762ce1739c5bd0ec165c647` |

`just doctor` reports the rc2 toolchain, the bundled `lean-beam`/`beam-daemon`, a present project
target and no daemon incidents. `scripts/setup-beam.sh --check` reports the opencode skill and MCP
unconfigured on this host; this agent uses the supported CLI path (`scripts/beam-loop.sh`) instead.
The dependency tree was provisioned by `scripts/cache-get.sh` in 3 m 13 s: 8,765 Mathlib oleans at
`f32678fb6cd3` plus every package revision, seeded into the shared store.

## Full delivery gate

`LEAN_GATE_BUDGET=2h just test`, revision `d90936e1` (Lean tree above), all ten stages exit 0:

| stage | result |
| --- | --- |
| `test_lean_admission.py` | 3 tests, 0.263 s |
| `test_foundational_frontier.py` | 16 tests, 0.628 s |
| `just cache` | store entries named by the manifest, 9.2 s |
| default target build | `Build completed successfully`, exit 0 |
| `LeanCategories.All` | `Build completed successfully (13094 jobs)`, exit 0 |
| `lean-no-sorry` | no `sorry` declarations, 2.2 s |
| vacuity audit | exit 0 |
| Mathlib lint audit | 0 errors in 20,742 declarations (13,190 generated), exit 0 |
| unused variables | exit 0 |
| axiom audit | `lake env lean LeanCategories/Tools/AxiomAudit.lean`, exit 0, 1.65 s warm |
| `lake lint --code-quality` on the changed module | exit 0 in 2.33 s, machine-readable records (`native-lint-code-quality.log`) |
| `lake check --from-export` of the changed module | export 2,604,904,711 bytes / SHA-256 `bc096d73…`; unsandboxed replay `judgement: accepted`, exit 0, 395.8 s (bwrap blocked by read-only `/run`; labelled) |

The same gate was rerun at the evidence commit `e8e1dc57` (same Lean tree) and exited 0 in 21.3 s;
its `build-timings/e8e1dc57…` records are retained. After the audit repairs it was rerun at
`48934411`: exit 0 in 40.0 s with one timed module job (the candidate-scope witness had invalidated
one olean), and its `build-timings/48934411…` records are retained. A further warm gate at `63475e67` exits 0
in 19.8 s after the empty-ref and consumer repairs, the final gate at `6be68552` exits 0 in
48.7 s with the seven-test admission suite and three rebuilt modules, and the gate at `a2c8e7c8`
exits 0 in 18.9 s including the nested-comment selector tests, and the gate at `a4a40791`
exits 0 in 20.3 s with the eight-test admission suite, the gate at `dd63fef3` exits 0 in
20.1 s after the bounded-serve repair, and the gate at `e2ede269` exits 0 in 19.4 s after the MCP
policy repair. The final independent review returned `aligned` at `170f8e68`
(`final-alignment-review.md`).

The fresh cold build ran in the first gate attempt: `LeanCategories.All` reached 13,094 jobs and
`Build completed successfully` in the `c1cca72b` log (2.8 MB retained). That attempt then stopped at
the final audit because the recovery session rewrote `scripts/lean-admission.sh` while it was being
executed; the shell read a partially written file (`unexpected EOF`). That is a tooling-edit race,
not a Lean failure; the rerun above replaced it, and the failing attempt is described rather than
counted.

## Focused tier

All runs use one repository-relative file and the 60 s default budget; elapsed is the recipe's
entry-to-exit wall time.

| run | result | wall |
| --- | --- | --- |
| `just test-file .../Foundation/Cardinality.lean` | exit 0, 5,858 jobs | 1.31 s |
| `just test-file .../Foundation/FiniteSubsetLiterals.lean` | exit 0, 6,654 jobs | 1.40 s |
| `just test-file .../FiniteSubsetLiteralTests.lean` | exit 0, 6,656 jobs | 1.43 s |
| delete `Cardinality.olean`, then `just test-file .../FiniteSubsetLiterals.lean` | exit 0; exactly `Cardinality` rebuilt (0.967 s), dependent elaborated | 2.39 s |
| `just check-file .../Foundation/Cardinality.lean` | Beam version 1, 0 diagnostics, `save_ready: true`, 3.81 s | 3.85 s |

The invalidation row is the producer/consumer refresh control: removing one dependency's artifact
rebuilt that module and then elaborated the unchanged dependent, with no wider rebuild.

## Selector and admission controls

- missing, zero, two-file, non-`.lean`, absolute, parent-relative and comment-only selectors are
  rejected before any Lean process (`native-recovery-selectors.log`).
- a 3 s focused budget against a held lock expires inside the declared interval (3.26 s wall) and
  reports `producer_was_not_started=true`.
- a producer inside an ai-review-ci heavy gate reuses the parent slot instead of deadlocking.
- a stale `LEAN_ADMISSION_ACTIVE` marker with a free lock is refused.
- the Beam release step stops polling at the entry-to-exit deadline; a resident Beam server holds
  the admission lock for its lifetime (`native-recovery-admission.log`).

## What this does not claim

The warm gate's module rows are replays (`0 timed module jobs`); the fresh compilation is the cold
`LeanCategories.All` build. The focused invalidation row is the fresh-elaboration check at this pin.
No latency target, paired timing campaign or statistical acceptance gate is introduced; the figures
above are observations of the demonstrated edits.
