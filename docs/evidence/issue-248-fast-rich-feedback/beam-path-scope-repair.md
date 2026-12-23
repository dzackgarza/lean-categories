# Beam import-basis repair: host search-path contamination

## Scope and result

This is one focused environment repair, not completion of issue #248 or feature 001 T088. No Lean
source, mathematical declaration, dependency revision or acceptance criterion was changed. The
previous worktrees, preparations, contention witnesses and native run remain in place.

Starting revision: `0592e582a5da3370e3c2213b439fae7551c178b6`.
Toolchain: `leanprover/lean4:v4.37.0-rc1`; bundled Beam 0.2.0 from source commit
`10c7238efd7915bba2a7cca951c32b8485b8fa2e`.

In `scripts/lean-admission.sh`, discard the host-provided `LEAN_PATH` and `LEAN_SRC_PATH` before
starting any producer. Lake already computes the current workspace's paths from its pinned
configuration. This is the only production-code change.

## Decisive red evidence

Workspace and reported path were the same throughout:

```text
workspace: /workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt248-fast-feedback
source:    /workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt248-fast-feedback/LeanCategories/Catalogue/Syntax.lean
reported:  LeanCategories/Catalogue/Syntax.lean
version:   1
module:    LeanCategories.Catalogue.Syntax
declaration in the inspected module: CasCatalogue.CategoryExpr.refine' (lines 359--360)
```

`logs/beam-save-syntax-after-refresh.json` is the original `saveImportsChanged`, CLI exit 1:
1,036 unresolved imports and zero changed imports, even after the documented refresh. Its recovery
plan only says to refresh the same module. A repeated refresh could not repair this. The elapsed
time of the original red `save` was not captured before its caller was interrupted and is not
invented here. Its complete machine-readable error and CLI stderr are retained.

The decisive `run-at` probe (`logs/beam-run-at-search-path.json`, probe status 0 and semantic
`success: true`) showed the actual worktree paths followed by `/opt/mathlib/...` and `/opt/lean`.
For example, the worker's local Batteries trace existed:

```text
/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt248-fast-feedback/.lake/packages/batteries/.lake/build/lib/lean/Batteries/Logic.trace
```

but the appended host Batteries root supplied a second trace at a different absolute path. Its
module was therefore ambiguous to Beam's import-basis check. The analogous trace for
`Mathlib.Tactic.Linter.DirectoryDependency` existed locally,
not under `/opt/mathlib`. The pinned protocol's `Beam.LSP.ImportBasis.locateTrace` requires one
unambiguous Lake trace
([source](https://github.com/leanprover/lean-beam/blob/10c7238efd7915bba2a7cca951c32b8485b8fa2e/Beam/LSP/ImportBasis.lean)).
The issue is path contamination, not a missing local artifact or a theorem error.

## Green checkpoint and real dependent

Using `env -u LEAN_PATH -u LEAN_SRC_PATH` for the same pinned owner, `update`, `sync` and `save`
on `LeanCategories/Catalogue/Syntax.lean` returned status 0 at version 1. Their per-command elapsed
times were 81 ms, 1,414 ms and 919 ms (`logs/beam-clean-syntax-timing.log`). The final
`save_ready: true` and concrete artifact paths are in `logs/beam-clean-save-syntax.json`. This is a
server checkpoint receipt, not a batch-verification claim.

The real importer `LeanCategories/Catalogue/Realization.lean` was then refreshed at the same
workspace root: version 1, `save_ready: true`, no errors, warnings or other diagnostics in 2,249 ms
(`logs/beam-clean-refresh-dependent.json` and `logs/beam-clean-dependent-timing.log`).

The owner was stopped and its status was confirmed `absent` before external building. Its admission
record finished with status 0 and 56,397 ms elapsed, inside the deliberately 60-second bound
(`logs/beam-owner-clean-60s.log`). There was no live interactive producer during the batch check.

```text
command: just test-file LeanCategories/Catalogue/Realization.lean
elapsed including admission: 1,265 ms; lock wait: 14 ms
exit status: 0
Lean: 4.37.0-rc1; Mathlib: 7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd
Build completed successfully (3064 jobs).
```

The exact output is `logs/batch-dependent.log`; its full admission record is
`logs/batch-dependent-admission.log`, and its independent Lake output is among the retained build
logs. After the owner-local `unset` was installed, `bash -n scripts/lean-admission.sh` passed. A
red-host-environment control returned status 0 with `host_path_unset=true`, and an identical real
consumer test again completed 3,064 jobs: status 0, 614 ms admitted, 13 ms wait
(`logs/path-sanitization.log`, `logs/path-sanitization-admission.log`,
`logs/batch-dependent-owner-correction.log`, and its matching admission log).

## Remaining obligations

#248 and T088 remain open. This focused result makes no claim about a substantive definition or
proof-repair exercise, downstream publication, representative measurements, the complete
public/private workflow, full mathematical acceptance or independent review. No full gate or long
producer was run for this bounded correction, and none of its timings substitutes for those
requirements. Supporting observations that are not part of this exact repair remain untracked in
the retained worktree.
