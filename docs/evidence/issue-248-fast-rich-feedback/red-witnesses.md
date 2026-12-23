# LC-248-D01/E02 red witnesses at `64131301`

Starting revision: `6413130101409859a9ddaf3f778b06d4f92ad631`.
Toolchain: `leanprover/lean4:v4.37.0-rc1`.
Mathlib: `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`.
Owner-sdd run: `4db95419`, work unit `lean-categories-248-fast-rich-feedback`.

These are reproductions of D01/E02 only. The larger #248 obligation remains open. No production
source, dependency declaration, toolchain or instance configuration has been changed here.

## D01: independent lock inodes allow two real Lean producers

The two actual worktrees are `.scratch/wt248-fast-feedback` and `.scratch/wt005-t005`, both at
`64131301`. Their worktree-local lock identities are:

```
wt248-fast-feedback .tmp/lean.lock  64772:4845190
wt005-t005          .tmp/lean.lock  64772:6863639
```

The commands were entered together in one wrapper, at `entry_ms=1796410402537` for both:

```
just test-file LeanCategories/Lattices/Valued/LocallyRationalDecomposition.lean
LEAN_TEST_TIMEOUT=0.1s just test-file LeanCategories/Catalogue/Syntax.lean
```

Full retained outputs:

- `logs/contended-real-producer-a.log`: exit 0 at `1796410441627`, **39090 ms from entry**.
  It ends `Build completed successfully (6474 jobs)` and was not killed or starved after B failed.
- `logs/contended-real-producer-b.log`: exit 124 at `1796410402657`, **120 ms from entry**.
  The inner process bound therefore started after acquisition and did not bound total time from
  entry. Its diagnostic is admission/timeout management, not a mathematical elaboration error.

This shows real contending Lean elaboration in two independent directories/locks, rather than a
shell-only lock demonstration. The observed current-path total invariants do not establish host
admission. The earlier attempted relative-directory setup failures are intentionally not counted
as witnesses; `logs/control-cwd-error-note.txt` explains that rejected control.

## Positive Lean elaboration and cache controls

Before contention, the unchanged real producer succeeded:

```
just test-file LeanCategories/Catalogue/Syntax.lean
```

`logs/positive-syntax-before.log`: exit 0, **1379 ms**, `2294 jobs`, with the pinned v4.37
`Toolchain`. This is a real elaboration of an eligible module, not a trivial shell command, a
mocked result or a transport-only success. Its warnings are preserved unchanged.

No alternative dependency was selected: the SHA256 hashes of `lean-toolchain` and
`lake-manifest.json` stayed `f11739c25d1640e2b3fda8a98af6d64e97d7b2b1c99840535587a9079b3afee7`
and `12b5e0c7f09b48d8f43d29d72eda8bd7ce5a88e05eb66a2f5213f1cef17b37a5`. Lake materialized
all eleven checkouts at those manifest revisions. `scripts/cache-get.sh` then linked them from the
existing shared store and certified every package up to date. In particular:

```
64772:13201722 .lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean
64772:13201722 ../wt005-t005/.lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean
```

These are the same compatible bytes. Mutable traces remain private to each worktree. The unpinned
bootstrap window expirations in `logs/bootstrap-lake-check.log` are setup diagnostics, not Lean or
mathematical errors and not measurements of the feedback loop. `logs/setup-fast-cache.log` retains
the subsequent successful certification.

## Scope kept distinct

- E10's current host-wide process admission remains applicable; #148's compatible artifact-sharing
  and concurrent preparation are not repealed.
- The ordinary focused 60-second process budget is distinct from the independent T001 300-second
  complete dependent-check obligation. No bound increase was used and no full gate was run.
- These witnesses don't satisfy resident Beam, artifact invalidation, staged/outgoing checks,
  real definition/proof edits, paired-loop metrics, or independent contribution review. They are
  only the required red baseline for the responsible producer owner before its repair.
