# Repairs from the independent contribution audit (`smxahdrwz`, Kimi K3.1 Pro)

The reviewer returned `tasks_appended` on frozen `49824b76` with five blocking findings. Each is
corrected at its owner here; the run then re-converges and is re-reviewed.

## M1-01 — false source identities in the historical acceptance record

`acceptance-22b20c24.md` named three object ids that are not objects in this repository. They are
replaced with the ids `git rev-parse 22b20c24:<path>` actually returns:

| file | corrected blob |
| --- | --- |
| `…/Foundation/Cardinality.lean` | `a8dbbcf493016db83eae6eaa796ab9b137e48488` |
| `…/Foundation/FiniteSubsetLiterals.lean` | `1cc19247fc6d9550a3eed2e3d6149eeefc60c18b` |
| `…/FiniteSubsetLiteralTests.lean` | `4fa584197c5b68f482f149733af441b437f284a9` |

The export identity record now names the producing revision and source blob, so the 2.6 GB export
input is established even though the export itself is not committed. A correction note is at the
top of the document. The final source is `423d9abb…` at `c9cf1384` and is not relabelled as the
`22b20c24` blob.

## M1-02 — forbidden paired/statistical timing remained active

- `tasks.md` Phase-51 umbrella now requires "single bounded edit-to-result observations of the
  demonstrated edits (no paired timing experiment, statistical report or latency target)".
- `docs/beam-feedback.md` replaces the median/p95 rows with single delivery-pin observations
  (focused run 1.31 s, Beam check 3.81 s, one-module rebuild 0.967 s); the rc1 per-version,
  checkpoint and refresh values remain as single values.
- `acceptance-22b20c24.md` removes the n/min/median/p95 table and the `#paired-measurements` link;
  the raw sample file stays as a clearly historical record, not acceptance evidence. Its
  acceptance map now names single bounded observations.
- `PR_BODY.md` uses the delivery-pin single-observation table only.

## M1-03 — missing dependent consumer

Added `consumer-workspace/`: a separate Lake package whose `lakefile.toml` declares a `path`
dependency on this repository, its own `lean-toolchain` at `v4.37.0-rc2`, the same package store,
and `Consumer.lean` with the changed declarations, one positive and two separating examples. Run
from that directory, `lake env lean Consumer.lean` exits 0 (4.1 s first run, 1.09 s warm) and prints both signatures
(`consumer-workspace/consumer-workspace-run.log`, `lake-manifest.json`). It is not imported by this
package and not an input to `just test-ci`. No external downstream repository is available in this
environment; downstream owners remain the authority for their own acceptance.

## M1-04 — `reference-graph` ran full-library Lean outside admission

The private recipe now captures its entry instant, releases a resident Beam owner, and runs
`lake env lean scripts/reference_graph.lean` through `scripts/lean-admission.sh` and
`scripts/build-timing.sh` under a 300 s ordinary budget. It was not executed here because it
rewrites a tracked artifact; the recipe parses and the admission path is the same exercised one.

## M1-05 — any heavy-gate marker counted as the Lean slot

`scripts/lean-admission.sh` now reads the shared slot files and inherits only when the exported
`AI_REVIEW_CI_HEAVY_GATE_HELD` pid is recorded in the Lean slot itself. A parent in slot-2 while
slot-1 is held by another producer now acquires the Lean slot and waits (or expires); an
unidentifiable marker is refused. Witness with two real slot holders:

- parent in slot-2, slot-1 held: `admission_timed_out`, `producer_was_not_started=true`, exit 124;
- parent in slot-1: `inherited_heavy_gate_pid=…`, `wait_ms=0`, exit 0;
- unknown marker: exit 2.

Full transcript appended to `native-recovery-focused-controls.log`.
