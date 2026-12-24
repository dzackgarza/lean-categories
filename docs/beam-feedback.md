# The fast Lean Beam/Lake feedback loop (feature 001 T088 umbrella and T342–T348, issue #248)

This is the durable record for the development feedback loop added by
[#248](https://github.com/dzackgarza/lean-categories/issues/248) and owned by feature 001 phase 51
(T088 umbrella and its execution tasks T342–T348). It records what the loop is, which checks run
where, and the evidence from a real
definition edit and proof repair. It is development tooling: Beam diagnostics, checkpoints and
probes are never mathematical or acceptance authority, and they never replace an independent Lake
build, the repository audits or the `lean-cas-dsl` acceptance suite
([`docs/agents/mathematical-simplicity.md`](agents/mathematical-simplicity.md)).

## One loop, one admission slot

The toolchain pinned in `lean-toolchain` (`leanprover/lean4:v4.37.0-rc2` at this delivery) bundles
`lean-beam` and `lean-beam-mcp` in its own `bin`; `scripts/beam-env.sh` prepends that directory, so
no separate Beam installation or ambient PATH entry is used. `scripts/beam-loop.sh` is the only owner of that CLI: it resolves the pinned
toolchain, runs `lean-beam doctor`, and exposes `status`, `serve`, `stop`, `recover`, `check` and
the supported probe/client subcommands. `scripts/beam_probe.py` prints the returned operation as
classified JSON (transport failure, Lean semantic failure, partial progress, diagnostic completion,
checkpoint eligibility, verification) so a transport success is never read as a Lean success.

Every CLI producer takes the same machine-wide admission slot through
`scripts/lean-admission.sh`: a resident Beam server, `just test-file`, `just loop`, the batch gates
and the cache preparation. The upstream `lean-beam-mcp` server is deliberately not registered:
it creates its own broker runtime and does not attach to the CLI daemon, so it would run Lean
outside this slot. `scripts/setup-beam.sh` says so and refuses `--install-mcp`; the supported harness
path here is the CLI (`scripts/beam-loop.sh`, `just beam …`). The lock is outside any one worktree, so distinct worktrees contend for
one boundary instead of each holding a private lock; the recipe's entry instant is captured
before the Beam release step, and the release wait, admission wait and producer completion all
share the caller's budget. `build-timings/*.admission.log` records entry, acquisition, wait and
completion. A resident server inherits and keeps the lock for its lifetime; the focused and batch
recipes call `scripts/beam-release-workspace.sh`, which stops the owner before an external Lake
build, as Beam's own setup and sync contracts require (`just beam stop` does the same by hand).

Ordinary producers get one ten-minute entry-to-completion allowance. `scripts/lean-admission.sh`
refuses a larger budget unless the caller states `LEAN_ADMISSION_BOUNDARY=delivery`; only the full
`just test` gate is the delivery boundary. This is the remedy for the two caller-budget defects the
#248 evidence review found (a 1,800,000 ms axiom audit and a 7,200,000 ms ordinary build). The
routine axiom audit runs `LeanCategories/Tools/AxiomAudit.lean` through the already built library
instead of `lake exe`, whose native compilation of every module was the measured reason the old
audit needed an extended allowance. The exact compliant entries, refusal control and the
`LeanCategories.All` preparation are in
[`docs/evidence/issue-248-fast-rich-feedback/acceptance-22b20c24.md`](evidence/issue-248-fast-rich-feedback/acceptance-22b20c24.md).

The five layers are the existing ones, not a menu:

| Layer | Caller | Command |
| --- | --- | --- |
| Edit | agent, one file | `just test-file FILE` (public, 60 s default), `just check-file FILE` (public, 60 s default Beam update+sync diagnostics; goals/speculation/checkpoint/refresh via the private `just beam` surface) |
| Commit | pre-commit hook | `just test-commit` (private, staged index only) |
| Push | pre-push hook | `just test-push` (private, outgoing refs only) |
| CI / delivery | CI and the milestone | `just test-ci` / `just test` (private, full build and audits) |
| Review | a non-author | the change and its issue |

`just --list` exposes only `test-file` and `check-file`; everything else (setup, builds, server
control, profiling, import analysis, broad lint, hooks, CI, export) is private. The shared
`ai-review-ci` Lean profile remains the source of the staged/push/CI non-Lean checks; this
repository supplies only the Lean-side scope and diagnostics.

## Evidence for a real definition edit and proof repair

The demonstration is commit `67497100` on `itree/248`. `CardinalLiteral.denote` used to return the
raw cardinal for a finite literal, duplicating the cardinality that the module already registers as
the functor `setsCardinality`. The edit sends a finite literal through that registered functor on
the standard `n`-element set `Fin n` and adds `CardinalLiteral.denote_finite`; the proofs
`denote_inj` and the consumer `cardinality_literal` in `FiniteSubsetLiterals.lean` then have to
follow the functor's actual action. The mathematical statements are unchanged: `n ↦ n` on finite
literals and `ℵ₀` for the infinite one.

Beam's versioned diagnostics on the real file, from the retained JSON in
`docs/evidence/issue-248-fast-rich-feedback/runs/`:

| version | blocking errors | readiness | wall |
| --- | --- | --- | --- |
| 2 (`t091-sync-before-repair.json`) | 3 (`denote_inj` no longer sees through the definition) | not save-ready | 164.6 ms |
| 3 (`t091-sync-repair.json`) | 1 (unsolved `denote_finite` goal) | not save-ready | 147.4 ms |
| 4 (`t091-sync-repair2.json`) | 1 (same goal, asymmetric form) | not save-ready | 118.2 ms |
| 5 (`t091-sync-repair3.json`) | 0 | save-ready | 129.0 ms |

The error text is the actual Lean message, e.g. version 2 reports
`Application type mismatch: The argument h has type (finite n).denote.as = (finite m).denote.as but
is expected to have type ↑n = ↑m in the application Nat.cast_injective h`. A checkpoint
(`t091-save-Cardinality2.json`) then returned `save_ready: true`, and the affected importers were
refreshed through Beam: `FiniteSubsetLiterals.lean` and the test module
`FiniteSubsetLiteralTests.lean` (`t091-refresh-*.json`). A stale request was rejected with
`contentModified` and the accepted version, not silently served (`t091-stale-version.json`).

The same checkpoint carries a warning (`linter.style.numericProjections`), which is reported and
kept: save-ready is a checkpoint, not an acceptance verdict.

## Observed edit-loop timings (bounded observations, not acceptance thresholds)

Observed on the shared research image (`runnervm5g69j`), toolchain `leanprover/lean4:v4.37.0-rc1`,
Mathlib `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, with the existing warm build tree.

| Scenario | What it measures | Result |
| --- | --- | --- |
| Red witness, old worktree-local lock (`docs/evidence/.../red-witnesses.md`) | two actual Lean producers started together | one run: second exited 124 after 120 ms while its inner bound began after acquisition; the first ran 39 090 ms |
| Focused check at the delivery pin (`just test-file`) | one compiler check, entry through admission and completion | 1.31 s, exit 0 (`rc2-verification.md`) |
| Beam check at the delivery pin (`just check-file`) | server start, update, sync and stop on one file | 3.81 s, version 1, 0 diagnostics, `save_ready: true` |
| Targeted invalidation at the delivery pin | one dependency `.olean` removed, dependent re-elaborated | exactly `Cardinality` rebuilt in 0.967 s; dependent exit 0 |
| Beam versioned diagnostics | edit → completed diagnostics on the warm session | 118–165 ms per `sync` at versions 2–5 |
| Small checkpoint | checkpoint eligibility on the elaborated file | 3 075 ms (`t091-save-Cardinality2.json`); 2 121 ms re-verified at `3122a91d` |
| Dependent refresh | affected importer reopened through Beam | 3 494 ms (`Cardinality`), 4 828 ms (`FiniteSubsetLiteralTests`); importer `FiniteSubsetLiterals` re-verified at 2 800 ms |
| Independent batch | existing Lake build of the changed declaration and its dependents | 8 585 jobs, 145 s, exit 0 at `3122a91d` |
| Independent kernel check | exported changed module replayed through `lake check --from-export` | `judgement: accepted`, kernel success, only `propext`, `Classical.choice`, `Quot.sound`; 580 s, exit 0 |
| Whole-library preparation | `lake build LeanCategories.All` inside the ten-minute ordinary budget | 13 092 jobs, `elapsed_ms=553160`, exit 0 |

The old failure mode was not a slow compiler alone: a separate process per probe lost the
elaborated context and a worktree-local lock let a second producer contend. The loop removes the
restart between probes and puts the whole edit-to-result interval inside one admitted budget.

## Re-verification at `3122a91d`

The full record is
[`docs/evidence/issue-248-fast-rich-feedback/source-derived-repair.md`](evidence/issue-248-fast-rich-feedback/source-derived-repair.md);
the retained envelopes are in `docs/evidence/issue-248-fast-rich-feedback/runs/` and the command
outputs in its `logs/`. Host `runnervm5g69j`, toolchain `leanprover/lean4:v4.37.0-rc1`, Mathlib
`7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, revision `3122a91d12093bed114faafe4be43811ac604118`.

| Check | Command | Result |
| --- | --- | --- |
| Positive diagnostic on the committed source | `scripts/beam-loop.sh check …/Foundation/Cardinality.lean` | version 2, 0 errors, `save_ready: true`; after re-check, version 4, 0 errors |
| Protected negative at the same declaration | pre-repair proof restored, same path/workspace | version 3, 3 real Lean type errors, not save-ready; restored blob equals the then-`HEAD` (`a8dbbcf4…` at `3122a91d`) |
| Checkpoint | `save` on that file | `checkpoint_eligible`, 2 121 ms |
| Dependent sync barrier | `sync …/FiniteSubsetLiterals.lean` before the checkpoint | `syncBarrierIncomplete`, naming the stale direct dependency and the `save → refresh` plan |
| Dependent importer | `save` then `refresh …/FiniteSubsetLiterals.lean` | 2 800 ms, 0 diagnostics, save-ready |
| Focused importer check | `just test-file …/FiniteSubsetLiterals.lean`, olean removed to force elaboration | module 1.2 s, admitted wall 2 700 ms, exit 0 |
| Focused consumer check | `just test-file …/FiniteSubsetLiteralTests.lean`, olean removed to force elaboration | module 1.6 s, admitted wall 3 120 ms, exit 0 |
| Warm replay of both | same two commands on the up-to-date tree | 1 520 ms / 1 560 ms, exit 0 |
| Owner settlement | `just beam stop`, `status`, `flock --nonblock` | `absent`; admission lock free |
| Ordinary batch | `lake build` (default `LeanCategories` target) under admission | 8 585 jobs, 145 s admitted, exit 0; the changed module (1.6 s) and both dependents (2.1 s, 2.8 s) elaborated fresh |

The consumer module carries the positive and separating cases for this declaration: `= denote 3`,
`= denote 5`, and the separating `≠ denote 4`, `≠ denote 2`, `≠ denote .aleph0` together with
`expectRefused` cases. The negative control is the pre-repair proof text itself, and its restore is
proved by the blob hash matching `HEAD`, so the green result belongs to the published source rather
than to a scratch file. Beam checkpoints remain server state; the ordinary `lake build` and the
audits are the independent verdict.

## Co-development with a consumer workspace (T346)

A consumer workspace on the same pinned toolchain is exercised with a real file outside the package,
`.tmp-consumer/Consumer.lean` (source retained at
`docs/evidence/issue-248-fast-rich-feedback/consumer/Consumer.lean.txt`). It imports only
`LeanCategories.Catalogue.Semantics.Foundation.Cardinality` and checks the changed interface:

```
lake env lean .tmp-consumer/Consumer.lean
```

The run exits 0 in 1 720 ms: it prints the types of `CardinalLiteral.denote_finite` and
`CardinalLiteral.denote_inj`, proves the positive finite denotation, and proves the two separating
cases (`finite 3 ≠ finite 4`, `finite 3 ≠ ℵ₀`). The transcript and admission record are
`logs/acceptance-22b20c24-consumer-check.log` and
`logs/acceptance-22b20c24-consumer-admission.log`.

The actual dependent contract consumer, `dzackgarza/lean-cas-dsl-leaf-contracts` at revision
`1c598685`, is also built against this worktree: `lake build CasContract` through a path dependency
on the same pin and store completes 5,879 jobs, exit 0, and its `InterfaceTests.lean` imports the
changed module and checks the registered cardinality functor (`downstream-contract-consumer.md`).
The consumer checkout is not vendored and is not an input to `just test-ci`.

A separate compatible Lake package is also exercised at the delivery pin:
[`consumer-workspace/`](../archives/docs/evidence/issue-248-fast-rich-feedback/consumer-workspace/) has its own
`lakefile.toml` with a `path` dependency on this repository, its own `lean-toolchain` at
`v4.37.0-rc2`, and the same package store. `lake env lean Consumer.lean` from that directory
prints both changed signatures and elaborates the positive and two separating examples, exit 0 (4.1 s first run, 1.09 s warm; `consumer-workspace-run.log` and `lake-manifest.json` are
retained). The script also accepts
a consumer root with `BEAM_WORKSPACE_ROOT=/path/to/consumer scripts/beam-loop.sh check <file>`; the
separate package is the co-development run recorded here, and no downstream package is an input to
`just test-ci`.

The consumer is never imported into this package, `just test-ci` remains buildable without any
downstream package, and a downstream answer is evidence at its own owner, never mathematical
authority here. A changed formal interface reaches a consumer by the consumer re-pinning a published
revision; an interactive checkpoint is not a release.

## What still has independent authority

* `just test-ci` / `just test`: the full independent build, `lean-no-sorry`, vacuity, Mathlib-lint,
  unused-variable and axiom audits.
* `lake check --json` and the axiom audit over the declared public surface.
* `lake lint --code-quality` on the changed module (machine-readable records, exit 0) is recorded in
  [`native-native-checks.md`](evidence/issue-248-fast-rich-feedback/native-native-checks.md), which
  also states why `lake comparator` is inapplicable at this pin (it needs a challenge export and a
  clean second build).
* Source review against the cited mathematics: a green build does not show that a definition models
  the source.

Beam checkpoints are server-accepted environments, not independently batch-elaborated modules;
custom elaboration and build-only options can make a checkpoint ineligible, which the probe
reports as `checkpoint_ineligible` rather than as a failure or a success.
