# Actual downstream contract consumer

The issue requires the changed interface to reach the actual dependent contract/kernel consumer,
not only a local example. The public `dzackgarza/lean-cas-dsl-leaf-contracts` repository is that
consumer; it is the leaf-contracts owner named by feature 001 (T019/T021).

## Exact consumer and override

| item | value |
| --- | --- |
| repository | `https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts` |
| revision | `1c59868581f6a1d1cdeadf12063b282e6ff800ef` |
| consumed package | this worktree through `require lean_categories from "../.."` (a Lake path dependency) |
| package store | `packagesDir = "../../.lake/packages"` (the same store, no duplicate tree) |
| toolchain | `leanprover/lean4:v4.37.0-rc2` |
| command | `lake build CasContract` through `scripts/lean-admission.sh`, 600 s ordinary budget |

The consumer checkout is a scratch copy; no file from it is vendored into this repository, and the
formal gate does not import or depend on it. `CasContract/InterfaceTests.lean` at that revision
imports `LeanCategories.Catalogue.Semantics.Foundation.Cardinality`, reads the actual semantic
state, requires `FunctorId.setsCardinality` and the `obj.sets.fin`/`obj.sets.integers` families, and
runs its admission/port checks over them. It is a `run_cmd` contract test, so the build executes it.

## Result

`Build completed successfully (5879 jobs)`, exit 0, 7.5 s cold / 0.9 s warm. The full log is
`downstream-contract-consumer.log`. The local consumer package in `consumer-workspace/` additionally
supplies the explicit positive and two separating uses of `denote_finite`/`denote_inj`; the leaf
contract supplies the actual dependent owner boundary.

This is evidence at the downstream owner, not mathematical authority for this repository, and it is
not an input to `just test-ci`.
