# Final verification at `2c78f638` (now T348)

This note records the verification commands run on the branch head that carries this file's
parent commit, `2c78f63878b9ef4238972182ab6ca93ab34ec771` (`itree/248`), on the worker host
`runnervm5g69j`, with `leanprover/lean4:v4.37.0-rc1` and Mathlib
`7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`. The Lean tree is identical to the previously
recorded fresh-elaboration evidence: the commits after `22b20c24` are documentation, the
admission parser repair (`4c5f4d1e`) and agent instructions only. The runs below are warm
replays, and are labelled as such; fresh elaboration evidence remains
[`source-derived-repair.md`](source-derived-repair.md) and
[`acceptance-22b20c24.md`](acceptance-22b20c24.md).

## Focused public selectors

`just test-file` on each changed or dependent module, one shared admission slot, 60 s
per-file budget, entry-to-completion elapsed time from the admission record:

| Module | Result | Admission |
| --- | --- | --- |
| `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` | exit 0, `Build completed successfully (5854 jobs)` | `elapsed_ms=1440 status=0` |
| `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean` | exit 0, `Build completed successfully (6650 jobs)` | `elapsed_ms=1520 status=0` |
| `LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean` | exit 0, `Build completed successfully (6652 jobs)` | `elapsed_ms=1510 status=0` |

The `linter.unusedSimpArgs` warning for `Cardinal.mk_fin` belongs to the earlier
`a8dbbcf4`/`3122a91d` source: commit `c9cf1384` drops that unused argument, and no
`Cardinal.mk_fin` occurrence appears in the `2c78f638` logs. The remaining
`linter.unusedSimpArgs` warnings in the whole-library log are from unrelated modules
(`Registry/RouteSearchCompleteness.lean`, `ForMathlib/GrothendieckFibers.lean`), not from the two
changed files.

`just check-file LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` started a
pinned Beam session under the same slot, returned document `version: 1` with
`{"error":0,"warning":0,"information":0,"hint":0,"unknown":0,"total":0}` and
`beam check: exit=0 elapsed_ms=4308`; the owner stopped on exit. This is development
feedback, not acceptance.

`just --list` exposes exactly the two documented selectors:

```
    check-file FILE # Versioned Beam diagnostics for one repository-relative Lean source path.
    test-file FILE  # Elaborate one small Lean file, rejecting missing, empty or multiple selectors.
```

## Delivery gate

`just test` (private, the delivery boundary) ran under the shared admission slot with
`budget_ms=3600000` and `LEAN_ADMISSION_BOUNDARY=delivery`:

```
Build completed successfully (8585 jobs).    # default target
build-timing: exit status 0
Build completed successfully (13092 jobs).   # LeanCategories.All
build-timing: exit status 0
Build completed successfully (13094 jobs).   # no-sorry / audit stages
build-timing: exit status 0
Build completed successfully (13096 jobs).
build-timing: exit status 0
lean-admission: finished_ms=5434430 elapsed_ms=29980 status=0
```

The gate includes the shared `lean-no-sorry`, vacuity, mathlib-lint, unused-variable and
exported-declaration axiom stages; every stage exited 0. The cached replay reports
`0 timed module jobs`, so this is gate coverage at the head, not a fresh-elaboration
benchmark.

## Admission policy control

The ordinary-producer cap is unchanged and is enforced by the script, not by convention. The
recorded matrix and its raw log are in
[`admission-budget-units.md`](admission-budget-units.md) and
[`logs/admission-budget-units.log`](logs/admission-budget-units.log): `600s`, `10m` accepted;
`601s`, `1h` refused for an ordinary caller; `1h` accepted only with
`LEAN_ADMISSION_BOUNDARY=delivery`. The gate above is that explicit boundary.

## Delivery

The branch and every change are committed and pushed. The pull request cannot be opened with
the only credential available to the worker: the Actions installation token, under a
repository policy that disables Actions-created pull requests. The exact 403s and the admin
recovery are in [`delivery-blocker.md`](delivery-blocker.md); the ready body containing
`Closes #248` is [`PR_BODY.md`](PR_BODY.md).
