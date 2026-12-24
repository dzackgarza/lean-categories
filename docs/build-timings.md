# Per-module elaboration times of every build (lean-categories#160)

Every `just build`, `just loop`, `just test` and `just test-file` leaves, in `build-timings/` at the
root of this repository, a record of the time each module took to elaborate. The question "which
module is slow" is answered from that record, not by a second build.

## Durable whole-run logs

Every invocation of `scripts/build-timing.sh` also writes a verbatim stdout/stderr record to
`build-logs/<commit>-<UTC start time>.log`, including the command's exit status. The timestamp has
nanosecond resolution so separate invocations do not truncate an earlier record.

`just loop` uses one file for its complete ordered module sequence. `just test` uses one shared file
for the Python regressions, cache preparation, the ordinary build, the no-sorry scan,
all remaining audits and their module messages. Nested timing steps append to that file through `BUILD_RUN_LOG`; they still write their
separate timing records. `build-logs/` is ignored like other generated run records.

## Where the timing records are

```
build-timings/<commit>-<UTC start time>.log   metadata followed by the complete build report
build-timings/<commit>-<UTC start time>.tsv   its module lines: verb, caption, seconds
```

The name carries the commit built (`git rev-parse --short=12 HEAD`) and the run's nanosecond UTC
start time, so runs of the same commit do not overwrite each other. Each record's header contains
`run` (`<commit>-<start time>`), the full Git `revision`, `toolchain`, `host`, `mathlib_revision`
from `lake-manifest.json`, and the actual `input` module or test list. The `.log` also ends with
the command's exit status. A loop record covers its complete ordered module list, not only the
Lake dependency build.

The directory is outside the build tree: `lake clean` does not remove it. Records are tracked in
Git so each accepted run's `.log` and `.tsv` pair is committed and shipped with the repository.
`BUILD_TIMING_DIR` moves it for local probes.

CI restores the build outputs of its last run on the same Mathlib, so a run records times only for the modules
that it compiles. The scheduled and dispatchable `Full build` workflow (`.github/workflows/full-build.yml`)
starts from nothing when Mathlib has moved and then records every module.

CI runs the same entry point (`just test-ci` → `just test`), so every CI run of `main` writes the
same files, and the workflow uploads them as the `build-timings` artifact with this step
(`.github/workflows/ci.yml`, landed at `83ff077d53` with the orchestrator's `workflows` permission;
the agent connection has none, so a change to the step travels through a person):

```yaml
      - name: Upload the per-module elaboration times of this run
        if: always()
        uses: actions/upload-artifact@ea165f8d65b6e75b540449e92b4886f43607fa02 # v4.6.2
        with:
          name: build-timings
          path: build-timings/
          if-no-files-found: error
          retention-days: 90
```

`if-no-files-found: error`, not `warn`: `scripts/build-timing.sh` writes a record on every build, so
an upload with nothing in it is a broken build step and should fail the job, not pass quietly.

## Which modules a record covers

A record holds the modules *that build elaborated*; a module Lake replayed from its trace is not
in it. Two builds are recorded, because they cover different sets:

* `just build` runs `lake build`, the repository's default target: the closure of the root module
  `LeanCategories.lean`, which is 191 of this library's 1187 modules.
* the `vacuity-audit` step of `just test` builds `LeanCategories.Tools.VacuityAudit`, which
  imports `LeanCategories.All` and so elaborates the whole library. Its record is the one to
  read for "which module is slow", and a `just test` writes both — one file per build step, each
  named by the commit and by that step's start time.

## What is recorded, and by whom

By Lake, not by us. Lake times each build job it runs (`Lake/Build/Common.lean:331`, the
elapsed time of the job's action) and prints that time beside the job's caption when it prints
the caption at all (`Lake/Build/Run.lean:230`, `showTime := isVerbose || !useAnsi`; `Run.lean:138`
prints `<verb> <caption> (<time>)`). `scripts/build-timing.sh` writes its metadata header and the
complete command output into the `.log`, and extracts the module lines into the `.tsv`. It records
elapsed wall time for generic test and audit commands using Bash’s `time` keyword. Lake builds use
`--no-ansi`; loop elaboration then runs `lake env lean` on the source afresh under the same lock, so its ordered source messages are in the same record.
`--no-ansi` matters: a job's caption is printed only when Lake is not in ANSI
mode (`Run.lean:130`, `showJob := ... || showProgress && !useAnsi && ...`), and its mode is
`--ansi=auto`, which reads `TERM` — unset under `just`, so the captions were withheld there and a
record came out empty.

A module's own job is the elaboration that writes its `.olean` and `.ilean`
(`Built LeanCategories.ForMathlib.Cofibered (3.4s)`); the `:irArts` job that follows is the
code generation. Both appear in the `.tsv`, the elaboration first, so the row for a module's
elaboration is
`Built <Module> <seconds>`. Jobs of dependency packages (Mathlib among them) appear with their
own module names, which is why the first full build of a fresh worktree lists them.

## Reading a record

Largest elaborations of a run first:

```bash
sort -t $'\t' -k3,3gr build-timings/<file>.tsv | head -20
```

All runs of this library's own modules, worst first:

```bash
grep -h '^Built\tLeanCategories' build-timings/*.tsv | sort -t $'\t' -k3,3gr | head -20
```

## What a record does not contain

* **A module Lake replayed.** A build that changes one module rebuilds that module and
  everything above it; the rest are replayed from their traces, take no time, and Lake prints
  no time for them (`Replayed <Module>`, with `buildTime = 0`). A run's `.tsv` is therefore
  the record of what that run elaborated. The record of a commit's whole library is its first
  full build, which is what a fresh worktree and CI both do.
* **A bare `lake build`.** Lake has no post-build hook and this repository cannot intercept
  its own `lake` binary, so builds are recorded only through the repository's entry points,
  `just build`, `just loop`, `just test` and `just test-file`; all run `scripts/build-timing.sh`. CI invokes
  only `just test-ci` for the acceptance build.
* **The other gate steps of `just test`.** The mathlib-lint, unused-variable and axiom-audit
  steps build little of their own beyond what the two recorded builds elaborated.

## Focused elaboration of the fixed AEGS example (#244)

`just test-file FILE` elaborates one repository-relative `.lean` path and only that module's import
closure. It uses the machine-wide shared QC admission slot through `scripts/lean-admission.sh`,
with a visible 60-second total budget including admission wait by default, and uses the same
`.lake/build` inputs and `.olean` outputs as every other Lake build. It
neither cleans this store nor starts a daemon or second cache. Set `LEAN_TEST_TIMEOUT=600s` only for
the measured finite fixed-lattice proofs; a timeout remains an error in the full log.

```bash
just test-file LeanCategories/Lattices/Valued/FoldingAEGSFixedLattice.lean
just test-file LeanCategories/Lattices/Valued/FoldingAEGSCuspQuotientFixedTests.lean
just test-file LeanCategories/Lattices/Valued/FoldingAEGSWallsAxioms.lean
just test-file LeanCategories/Lattices/Valued/FoldingAEGSCuspQuotientAxioms.lean
```

The equivalent named Lake roots are `LeanCategoriesAEGSFixed`, `LeanCategoriesAEGSFixedTests`,
`LeanCategoriesAEGSWallsAxioms`, and `LeanCategoriesAEGSAxioms`. `just test` and `just test-ci` are
unchanged final integration gates, not this edit loop.

### Dependency layout

The original quotient import had 92 project modules and reached the full Mathlib root indirectly
through `VinbergE10Roots`. The revised declaration DAG has 50:

```text
E10RootData          RootCoxeterDiagram
       ↓                     ↓
FoldingEnriquesLattice   FoldingRoots → FoldingFixedLattice → FoldingReflectiveRoots
        ↓                                                       ↓
FoldingAEGSCuspQuotientBase → FoldingAEGSWalls → FoldingAEGSFixedLattice
                                                                ↓
                                  FoldingAEGSCuspQuotient (compatibility re-export)
                                                                ↓
                                  unchanged FoldingAEGSCuspQuotientFixedTests
```

The former owners publicly re-export the extracted declarations, so the root integration surface is
preserved. `Arithmetic` owns the finite-projective carrier instances previously stranded in
`WeylChambers`. The central-pairing and 100-entry Gram regressions import `FoldingAEGSWalls` because
they do not use the later fixed-coordinate layer. Their assertions and the fixed regression are
unchanged; see [declaration-preservation.txt](evidence/focused-elaboration/declaration-preservation.txt),
[import-graph-before.json](evidence/focused-elaboration/import-graph-before.json), and
[import-graph-after.json](evidence/focused-elaboration/import-graph-after.json).

### Measured behavior

Measurements used Lean 4.37.0-rc1, Mathlib `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, and the
unchanged manifest pins. The one-time focused preparation restored 3,306 cache files in 16.70 s; it is
setup, not acceptance timing. The untouched baseline was stopped after ten minutes and 1,430 Mathlib
elaborations with no project elaboration; that failure motivated the narrower imports rather than a
second cache workaround. Logs were made on the working candidate based on `58a9383e`; the HEAD stamp
inside `build-timing.sh` names that base because the candidate had not yet been committed.

| Target | Result | Wall time | Module elaboration |
| --- | --- | ---: | ---: |
| `FoldingAEGSCuspQuotientBase` | pass | 2.16 s | successful |
| `FoldingAEGSWalls` | pass | 24.77 s | 23.000 s |
| `FoldingAEGSCentralPairingRegression` | pass | 4.77 s | 3.6 s |
| `FoldingAEGSGramRegression` | pass | 6.48 s | 5.2 s |
| `FoldingAEGSWallsAxioms` | pass | 1.78 s | 16 named axiom reports |
| `FoldingAEGSFixedLattice`, initial | owned red | 43.72 s | calc plus three timeouts |
| same, no edit | same owned red | 43.33 s | no dependency re-elaboration |
| same, module-doc edit | same owned red | 41.52 s | no dependency re-elaboration |
| `FoldingAEGSCuspQuotientFixedTests` | prerequisite red | 41.72 s | unchanged regression assertions |
| `FoldingAEGSCuspQuotientAxioms` | prerequisite red | 38.52 s | no report until its imports build |

For the no-op and doc-edit runs, the quoted logs contain one `Building` caption for the fixed module
and 30 `Replayed` captions, with no `Built` caption. Snapshots of nine stable direct dependencies
(including quotient base, walls, E10 data, fixed lattice and root systems) have identical SHA-256,
device/inode and nanosecond mtime before and after both runs:
[before](evidence/focused-elaboration/stable-deps-before-noop.tsv),
[after no-op](evidence/focused-elaboration/stable-deps-after-noop.tsv), and
[after the doc edit](evidence/focused-elaboration/stable-deps-after-docedit.tsv). The complete,
unfiltered logs are in [evidence/focused-elaboration](evidence/focused-elaboration/manifest.json).

All 16 quotient/folded-wall reports print exactly `[propext, Classical.choice, Quot.sound]`. The
remaining fixed-coordinate failures are not mathematical acceptance: the final source has a
`Trans Eq Eq ?m` calc error at `FoldingAEGSFixedLattice.lean:278` and deterministic heartbeat
timeouts at lines 385, 369 and 418. These are the original errors at lines 1376, 1483, 1467 and 1516
(the initial split had positions 272, 379, 363 and 412 before six documentation lines were added).
The unchanged fixed regression and final axiom report remain blocked on those exact errors. Their
later repair still needs source review, actual elaboration, its named standard-axiom reports, and
full integration.

### Independent integration review

The first independent reviewer returned `tasks_appended`, not acceptance, after finding a duplicate
`/--` opener in the moved-instance boundary of `WeylChambers.lean`. The narrow AEGS closure could not
expose that integration parser error. Removing only the duplicate opener restored the original
comment, and the corrected file elaborated successfully in 14.29 s after 48.27 s of specific
dependency preparation. See the [review report](evidence/focused-elaboration/independent-review-c901ef2c.md),
[dependency log](evidence/focused-elaboration/weyl-dependency-preparation.log.gz), and
[post-fix elaboration log](evidence/focused-elaboration/weyl-post-review-success.log.gz). The
existing focused evidence remains valid because this integration-only correction is outside its
50-module closure.

The subsequent `ee7ddf45` alignment record is **withdrawn**. Published CI `46844694621` exposed six
private helper declarations whose three consumers remained in `FoldingEnriques`, producing unknown
identifiers in `tdp_pairing_involution_self` and `tdp_fold_square_of_orthogonal`. The [historical
review](evidence/focused-elaboration/independent-review-ee7ddf45.md) is therefore not current
acceptance evidence.

The repair moves only the two coordinate projections and both public theorems into the private-helper
owner, preserving every declaration exactly once and keeping all six helpers private. The folded-wall
statements and fixed regression did not change. Post-repair `FoldingEnriques` elaborates in 3.48 s;
base, walls, central pairing, Gram, and 16 standard-axiom reports also pass in 1.96, 22.08, 4.38,
6.07 and 1.76 seconds respectively. See [the repair preservation report](evidence/focused-elaboration/fe01-preservation.txt)
and the new FE-01 logs in [the evidence manifest](evidence/focused-elaboration/manifest.json). These
are focused results, not a replacement alignment or #244 acceptance; independent re-review and a new
final CI result are still required.

Final CI [`46854654983`](https://github.com/dzackgarza/lean-categories/actions/runs/46854654983)
ran on `d950545c` and completed **failure**. Its timing-artifact upload succeeded, but the official
unauthenticated archive download returns HTTP 401, and #244 has no post-run error lines. Thus the
actual detailed CI failures cannot yet be classified against the permitted fixed-coordinate errors,
or ruled out as additional integration regressions. A fresh independent final-evidence review returns
`tasks_appended`, not a replacement alignment; see [its report](evidence/focused-elaboration/final-evidence-review-d950.md),
which confirms both the repaired private scope and the missing existing-run diagnostics. The recorded
next input is the actual diagnostics from this existing run, not another broad retry. The final fixed
regression and final fixed-lattice axiom reports remain unproved regardless.

### Fixed-lattice mathematical elaboration

The four reported fixed-coordinate failures were then repaired through the focused loop, not by
changing CI. The calc now composes through an explicitly typed `Eq.trans` whose endpoint is
`tdpCuspClassEquiv.apply_symm_apply`; the two finite-sum expansions use the general pairing sum laws
and exact scalar-action forms rather than implicit category-carrier rewrites. The general sum
lemmas and their `pairing_sum_sum` consumer belong to `Arithmetic`, with `RootBase` elaborating that
consumer in **10.39 s** and no new import.

Final local results: `FoldingAEGSFixedLattice` elaborates in **38.71 s**, the byte-identical fixed
regression in **2.27 s**, and all 15 final named axiom reports in **1.76 s**, each exactly
`[propext, Classical.choice, Quot.sound]`. A subsequent no-op run completes in **1.18 s**, replays 31
jobs and builds none. The fixed basis, coordinate matrices, `aegsFixedGram`, 50-module import graph,
FE-01 private-helper boundary, and 16 earlier wall reports are preserved. See
[fixed-math-preservation.txt](evidence/focused-elaboration/fixed-math-preservation.txt) and the
[fixed-math logs in the evidence manifest](evidence/focused-elaboration/manifest.json).

These are actual elaboration and axiom results, not a source-only CI candidate. The fresh independent
mathematical [review of 2cb978b1](evidence/focused-elaboration/independent-mathematical-review-2cb978b1.md)
is aligned on the real quotient, involution, full folded walls, fixed integral coordinates and induced
Gram. Final CI `46869864163` builds `FoldingAEGSFixedLattice` in **143 s** and the unchanged regression
in **1.8 s**, with all four fixed-coordinate and all FE-01 errors absent. The remaining overall CI
failure belongs to unrelated `Mathlib.Algebra.Exact`, Homological and AlgebraicGeometry modules and
their downstream targets, not #244; no unrelated-main green status or #116 completion is claimed.
See the [public CI classification](evidence/focused-elaboration/final-ci-46869864163-issue-reference.md).
