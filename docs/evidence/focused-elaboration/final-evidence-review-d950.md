# Independent read-only final-evidence review — FE-01 / d950

**Reviewed result:** `d950545c1ae8c45a4bbbf88d23e84874d559485a` on `main`.
**Scope:** exact source and task requirements, prior reviews, retained focused evidence, live public CI metadata, and public issue #244. No source or evidence files were changed, no Lean/full-QC run or workflow was started, and nothing was published or delegated.

## Decision

**FE-01 is resolved as the identified private-helper engineering defect, but the withdrawn alignment must not yet be replaced.**

The repair moves `tdpE8First`, `tdpE8Second`, `tdp_pairing_involution_self`, and `tdp_fold_square_of_orthogonal` into `FoldingEnriquesLattice.lean`, the owner of all six private bilinear helpers. After insignificant surrounding blank lines are removed, all four moved texts are byte-identical to their `d950^` texts. Each declaration occurs exactly once, the six helpers remain private, and `FoldingEnriques.lean` publicly imports their owner, preserving access to the public declarations without exporting the helpers.

The six committed FE-01 logs match their retained raw logs and record status 0 for `FoldingEnriques`, quotient base, walls, central pairing, Gram regression, and the wall axiom target. There are no error diagnostics in those logs; the wall target emits 16 reports, each using only `propext`, `Classical.choice`, and `Quot.sound`. All 30 evidence-manifest entries match their recorded uncompressed lengths and SHA-256 hashes. The pinned toolchain file is Lean 4.37.0-rc1. A separate exact-d950 post-commit retained report also replays `FoldingEnriques` and ends `Build completed successfully (8158 jobs)`. The fixed source, unchanged regression, final integration wiring, and focused targets have not changed since `c901ef2c`.

## Evidence checked

- Public final run: https://github.com/dzackgarza/lean-categories/actions/runs/46854654983
  - Live run/job metadata confirms head SHA `d950545c…`, `main`, `completed/failure`.
  - Its sole `Run repository QC` step failed; checkout and setup succeeded.
  - Timing upload succeeded. Artifact `build-timings` / `15593115690` exists, is unexpired, and has the recorded SHA-256 digest. The official unauthenticated archive download returns 401; no alternate access route was attempted.
- Public issue #244 has 19 comments. Its latest is the FE-01 withdrawal at 09:11: https://github.com/dzackgarza/lean-categories/issues/244#issuecomment-7340515663 . It predates the final run’s 10:08 completion and contains no actual post-repair failure lines.
- Earlier retained fixed-lattice evidence separately shows the permitted calc `Trans` failure and three deterministic heartbeat failures. It is not evidence about the attribution of final run `46854654983`.

## Precise missing evidence / appended task

Obtain through an authorized ordinary channel and record the actual `Run repository QC` diagnostics from **existing** run `46854654983`, including file/line/message for every emitted error (and, where useful, the existing timing artifact). Classify every error against the four permitted fixed-coordinate calc/heartbeat obligations and establish whether any private-helper, import, Weyl, or other integration failure remains. Do not start a new broad CI retry merely to obtain this evidence. Then independently re-review replacement alignment.

Until those existing-run diagnostics are available, the final integration gate has run but its result cannot be adjudicated: detailed CI diagnostics remain unavailable, and it would be unsound to assume that all failures are the known fixed-coordinate ones. The unchanged fixed regression and final fixed-lattice standard-axiom reports also remain formal #244 obligations; this review makes no mathematical acceptance claim.

**Verdict: tasks_appended**
