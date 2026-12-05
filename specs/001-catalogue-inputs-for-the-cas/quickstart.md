# Validation guide

Prerequisites: the research image (constitution E5); `just cache`; no other Lean process
(`pgrep -a -x 'lean|lake'`).

| Step | Command | Expected outcome |
| --- | --- | --- |
| Focused file check | `just test-file <OneFile.lean>` | elaborates that file and its import closure only; default 60s budget covers lock wait + producer; rejects missing/non-.lean paths |
| Beam diagnostics | `just check-file <OneFile.lean>` | versioned update+sync diagnostics for that one source file via pinned Beam |
| Tier 1 of a task | `just loop <modules>` (T001, the first task) for each changed module and its test modules | no error; the test module's `#guard_msgs` and `example` checks hold; under 300 s |
| Registry state | elaborate `Catalogue/Registry/SnapshotTests.lean` | the new rows are in the snapshot |
| Milestone | `just test` | all audits green for the files of this feature |
| Consumer check | `(cd docs/evidence/issue-248-fast-rich-feedback/consumer-workspace && lake env lean Consumer.lean)` (separate package with a `path` dependency on this repository) | the changed interface elaborates in a compatible consumer without making `just test-ci` depend on it |
| Independent kernel replay | `lake env leanexport <Module> > export.ndjson && lake check --from-export export.ndjson --json` | `judgement: accepted` with only `propext`, `Classical.choice`, `Quot.sound` |

The acceptance scenarios of [spec.md](spec.md) are the assertions of the test modules named in
[plan.md](plan.md).

## Rich feedback (issue #248)

T088 extends T001. The intended one-owner development path is the pinned Beam CLI with explicit
project root, real source updates and completed current-version diagnostics, followed by independent
Lake verification. A checkpoint is not batch authority and may retain warnings or invalid content.
The ordinary focused selector remains `just test-file` on one real Lean file under the 60-second
default total admission budget; this is distinct from T001's 300-second complete dependent check.
Cross-worktree and cross-repository admission use the machine-wide shared QC slot, preserving compatible shared cache
artifacts and independent mutable traces. Public setup, profile, build, server, broad lint and CI
commands remain private; only focused checks and explicit changed-input preparation are public.
The D01/E02 red witnesses and subsequent behavioral controls are retained under
`docs/evidence/issue-248-fast-rich-feedback/`. The durable record of the loop, its public/private
surface and the recorded evidence is [`docs/beam-feedback.md`](../../docs/beam-feedback.md); the
one source-derived definition/proof repair and its dependent evidence are in
[`source-derived-repair.md`](../../docs/evidence/issue-248-fast-rich-feedback/source-derived-repair.md).
They do not replace the complete #248 acceptance or M10 independent review.
