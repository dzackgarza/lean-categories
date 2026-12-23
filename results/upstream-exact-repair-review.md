# Independent audit — upstream `Mathlib.Algebra.Exact` import repair

- **Auditor:** m1, swarm `smx7q26tl` — fresh non-author, read-only except this report.
- **Native run under review:** `ea52b4f3`; worktree `/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt193-import-repair`.
- **Exact HEAD:** `3907ce3d8a9470e5b6478ec66e48b7c3b16247e8`; base and current `omm/main`: `e38c0f277b35e6adc798db289591c1e8064543f5`.
- **Verdict: `aligned`.** The four governing obligations for this unit are met, including the stated one-module focus and the "import-owner only" semantic boundary. No task is appended. Publication of this isolated chain on main is safe and contains no T005 content; T005 remains undelivered and untouched.
- **Limit of this audit:** no build, gate, cache update or source edit was performed. The conclusions rest on the actual Git objects, the byte-identical retained logs, the deleted upstream module's source, and the pinned Mathlib checkout. Items I could not verify are listed in §9.

## 1. Starting revision, scope and ancestry

| Check | Result |
|---|---|
| `git rev-parse HEAD` in wt193 | `3907ce3d8a9470e5b6478ec66e48b7c3b16247e8` |
| `git rev-parse omm/main` | `e38c0f277b35e6adc798db289591c1e8064543f5` |
| `git merge-base omm/main HEAD` | `e38c0f27…` — the branch forks exactly at current communal main |
| `git log --oneline omm/main..HEAD` | `3907ce3d`, `93db7d96`, `d1eb06e0` only |
| Working tree | clean (`git status --porcelain` empty) |
| Remote tracking | `omm/main`; branch is *ahead 3*, i.e. not yet published |
| T005 commits in branch | none of the 8 `omm/main..wt001-t005` commits is an ancestor of `HEAD` (tested one by one) |
| wt001-t005 state | `04c0e66e` ("docs: record T005 review and phase gate blocker"), 8 commits ahead of main, unpushed, T005 not delivered; no repair commit present |

The reviewed unit is therefore an isolated branch from current communal main, not unfinished T005, exactly as required by obligation (1).

## 2. Actual tracked diff against the base

`git diff --stat e38c0f27 HEAD` = 10 files, 50 343 insertions, 4 deletions.

Commit-by-commit (each commit's own file list):

- `d1eb06e0` — `results/upstream-exact-repair-red.log`, `results/upstream-exact-repair-red.time` (evidence only).
- `93db7d96` — `LeanCategories/Homological/{CyclicTor,TorArbitrary,TorFreeResolution,TorReductions}.lean`, 4 insertions / 4 deletions (import repair only).
- `3907ce3d` — focused log/time and `build-timings/93db7d96…{log,tsv}` (evidence only).

`git diff -U0 e38c0f27 HEAD -- '*.lean'` gives exactly four one-line hunks and nothing else:

```
CyclicTor.lean:12          -public import Mathlib.Algebra.Exact
                           +public import Mathlib.Algebra.Exact.Basic
TorArbitrary.lean:10       -public import Mathlib.Algebra.Exact
                           +public import Mathlib.Algebra.Exact.Basic
TorFreeResolution.lean:10  -public import Mathlib.Algebra.Exact
                           +public import Mathlib.Algebra.Exact.Basic
TorReductions.lean:9       -public import Mathlib.Algebra.Exact
                           +public import Mathlib.Algebra.Exact.Basic
```

- No other `.lean` line, comment, whitespace, module header or `module`/`public section` data changed; `git diff --summary` shows only the six new evidence files, no mode changes.
- No test file added or changed; no `lakefile.toml`, `lake-manifest.json`, `justfile`, script or tooling change; no new declaration whose axiom dependencies would need checking.
- `git grep 'public import Mathlib.Algebra.Exact$' -- '*.lean'` at HEAD: none. Each of the four files contains exactly one `public import Mathlib.Algebra.Exact.Basic`.

The three files that already imported `Mathlib.Algebra.Exact.Basic` at `e38c0f27` (`Modules/Bilinear/Valued/Cokernel.lean`, `Modules/Bilinear/Valued/Fixed.lean`, `Topology/EilenbergSteenrodHomologyTheory.lean`) are untouched, so "import-owner lines and evidence only" holds.

## 3. The replacement is the exact owner line, not a guess

Pinned Mathlib in both worktrees: `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (`lake-manifest.json`, and the package checkout's `git rev-parse HEAD`).

- `Mathlib/Algebra/Exact/` in that checkout contains only `Basic.lean` and `Sequence.lean`; `Mathlib/Algebra/Exact.lean` does not exist.
- Mathlib log for that path: `53925dda81 chore: delete deprecated modules to May 2026 (#46825)` is the most recent change to `Mathlib/Algebra/Exact.lean`; it is the commit named in `93db7d96`'s message.
- **Decisive point** — the deleted root module's entire body (`git show 53925dda^:Mathlib/Algebra/Exact.lean`) is:

```lean
module -- shake: keep-all

public import Mathlib.Algebra.Exact.Basic

deprecated_module (since := "2026-05-29")
```

  So the root was a pure re-export of `Basic` plus a deprecation marker. Importing `Basic` directly is import-graph-identical for every consumer: no declaration, instance or export is added or lost, and the only behavioural difference is that the deprecation warning disappears. It also proves that the old root import never re-exported `Sequence`, so no consumer can have depended on `Sequence` through it.
- `Function.Exact` is supplied by `Basic.lean`: `namespace Function` (line 36) and `@[to_additive … g y = 0 …] def MulExact [One P] : Prop := …` (line 43) generate the additive `Function.Exact`; the module docstring at the top of the file documents `Function.Exact` as its primary API.
- All four repaired modules use `Function.Exact` and nothing else from the old import: `TorReductions.lean:347`, `TorArbitrary.lean:133,213,223`, `TorFreeResolution.lean:317`, `CyclicTor.lean:681,1146`. No tracked file imports or uses `Mathlib.Algebra.Exact.Sequence`; `Sequence` defines only the finite-exact-sequence Euler-characteristic API, which none of these modules touch.
- No hidden semantic change: the four edited files are otherwise byte-identical to `e38c0f27`, and the red log proves all four imports were genuinely broken before the change, so all four edits are load-bearing rather than cosmetic.

`Sequence` amplification is unnecessary and was correctly not added.

## 4. Red evidence: provenance, locator and first failure

- Committed `results/upstream-exact-repair-red.log` is a byte-faithful copy of the original failure record: SHA-256 `18c64ce25912fcfd1111ba5eae76c94eb4d734fdffb3cc8e74c9ab9e5dcfc614` is identical for `wt001-t005/.tmp/t005-just-test-new.log`, `wt001-t005/build-logs/04c0e66ef82e-20261203T151311.903620829Z.log` and the committed file; 50 232 lines. `.time` carries `Command exited with non-zero status 1`, `elapsed=8:25.41`.
- Provenance, stated plainly: the run is `input: just test` at revision `04c0e66e` in the **wt001-t005** worktree, `run: 04c0e66ef82e-20261203T151311…`, Mathlib `7b706cc6…` (the same pinned revision as the repair) and toolchain `leanprover/lean4:v4.37.0-rc1`. It is pre-existing evidence of the upstream breakage, not a gate run of the repair branch. The owner explicitly accepted this reuse.
- Locator: the first `error:` in the whole log is line **22238**, `error: no such file or directory (error code: 2)`; line 22239 names `…/mathlib/Mathlib/Algebra/Exact.lean`. The four direct failures follow at 22241 (`TorReductions`), 22243 (`TorArbitrary`), 22246 (`TorFreeResolution`) and 22308 (`CyclicTor`), each `bad import 'Mathlib.Algebra.Exact'`. Downstream fallout (`TorExercise3A6`, `TorExercise3A2`, `TorFiniteStage`, `LeanCategories.All`, `VacuityAudit`) and the 13-target failure list at the end are consistent with the same cause. Exit status 1; recipe `test` failed.
- The first substantive failure was inspected and its root cause (upstream deletion of the root module) is exactly what `93db7d96` repairs; no competing cause is present at line 22238.

**Observation, not a defect of this unit:** the reused gate log also contains three unrelated elaboration failures in `AlgebraicGeometry/RelativeSpec/Basic.lean:244`, `AlgebraicGeometry/Modules/Algebra/RegularFunctions.lean:217–218` and `AlgebraicGeometry/Modules/GradedAlgebra/Sections.lean:589` (lines 49140, 49578, 49586, 50192). Those files are byte-identical between `e38c0f27` and `04c0e66e`, so they are not caused by T005's commits and are not touched by this repair. The import repair removes the import/downstream failure chain only; it does not make the full gate green. Publication must not claim a green full gate.

## 5. Focused evidence: the repository's lock/log recipe, status 0

- The tested revision in the log is `93db7d96a6d84979f6acc963a01aca2d10384911`, matching the fix commit; the wrapper records `started 2026-12-03T15:39:23Z`, `finished 2026-12-03T15:39:34Z` (11 s), `terminal_status: 0`, pinned dependency revisions, and "Pinned dependency sources restored; manifest untouched."
- The `loop` recipe exists at the tested revision (`git show 93db7d96:justfile`): it is `loop +MODULES`, runs under `flock .tmp/lean.lock` via `scripts/build-timing.sh --log`, executes `lake build --no-ansi "+$module:deps"` and then `lake env lean "$source_path"`, printing `loop: … dependencies` / `loop: … elaboration`. That is exactly the focused lock/log recipe the assignment names, with dependency build and direct elaboration.
- Committed `results/upstream-exact-repair-focused.log` is byte-identical to `.tmp/upstream-exact-focused-build.log` and `build-logs/93db7d96a6d8-20261203T153931.605082875Z.log` (SHA-256 `f7bb716e…`), 53 lines: `Build completed successfully (5125 jobs)`, then the direct elaboration of `LeanCategories/Homological/TorReductions.lean`, then `build-timing: exit status 0`.
- Error scan: 0 occurrences of `error`; 0 of `sorry`. Five warnings are retained and all are pre-existing linter/deprecation warnings at lines 166, 170, 173, 250 and 251 (two unused `simp` args, deprecated `TensorProduct.induction_on` at 166 and 250, deprecated `LinearEquiv.coe_coe` at 173). `results/upstream-exact-repair-focused.time` records `elapsed=0:03.12 maxrss_kb=1552296`; `build-timings/…tsv` correctly records zero timed module jobs (the dependency build was fully cached and the elaboration was a direct `lean` invocation). The `loop` recipe itself sets no explicit timeout; the retained wrapper measured 11 s total, inside the runbook's 60-second default bound.
- No second full gate was run: the only `just test` record in the branch is the reused red log.

**Record-precision note:** `3907ce3d`'s message says "status 0 and elapsed 8.29s", while the retained timer says 3.12 s and the wrapper's wall time is 11 s. Status 0 is not in question; this is a prose/timer inconsistency in the evidence message, not in the repair. Similarly, `d1eb06e0`'s message says line 22238 "names missing `Mathlib/Algebra/Exact.lean`" — 22238 is the error-code line; the path is on 22239. Neither affects the locator's substance.

## 6. Test and focus obligations

- No test was added or changed, as the assignment requires ("no semantic edits or new test"; the changed lines are imports and the focused module elaborates itself).
- `test-guidelines` (§ Red-Green Evidence) says a failing import is not itself red-green behavioural evidence. Here the obligation is module availability after an upstream dependency removal, and the owner explicitly accepted the existing gate failure as the reproduction and forbade a new test/gate. The retained pair is therefore evidence of the import repair, not a behavioural regression test; this is a stated-waiver, not a defect.
- Focus coverage is narrower than the diff: the focused run elaborates `TorReductions` and its import closure only, and `TorReductions` imports no `LeanCategories` module, so `TorArbitrary`, `TorFreeResolution` and `CyclicTor` have no post-fix elaboration record. Their correctness follows statically from §3 (the deleted root's entire body was `public import Mathlib.Algebra.Exact.Basic`), which is an exact import-equivalence argument rather than an inference. Under the owner's explicit "one focused just loop TorReductions, no second full gate" instruction this satisfies the obligation; direct elaboration evidence for the other three would be a new obligation, not a correction to this one.

## 7. Ownership quirk: the failed ast-grep attempt

- `~/ai/AGENTS.global.md:248` prefers `ast-grep` or LSP for *symbolic refactors*, not text substitution. Replacing an import module path is a dependency-path update, not a symbolic refactor of Lean terms; the owner's assignment (2) prescribes the exact textual replacement of the import line.
- The failed `uvx --from stdlib ast-grep` attempt left no edits: the branch's tracked diff is exactly the four one-line replacements, with no partial rules, no comment changes and no stray files. Nothing was modified to accommodate the tool. The no-change claim therefore rests on the tree, which is what the assignment says to use.
- The attempt itself is not recorded in the committed evidence (no log of the failure). **Disposition: not an acceptance defect** for this unit. It is a record-keeping gap only; I do not reject the repair on tooling preference, and I do not require a source change to satisfy the tool.

## 8. Verdict and publication

**`aligned`.** Obligation by obligation:

1. Isolated branch from current communal main, not T005 — met (§1).
2. Exact replacement of `public import Mathlib.Algebra.Exact` with `…Exact.Basic` in all tracked Lean sources, no `Sequence` amplification, no semantic edits, no new test, red log reused as existing failure evidence — met (§2–§4). The deleted root's body proves the replacement is complete and exact.
3. Commit with upstream removal and red locator; one focused `just loop TorReductions` with the lock/log recipe; first failure inspected; no second full gate — met (§4–§5).
4. Push only the repair to main, then forward-merge/cherry-pick into t005 without delivering T005 — **not yet performed, and correctly so for a pre-publication review**: the branch is still 3 ahead of `omm/main` and wt001-t005 is unchanged at `04c0e66e`. This is the publication step that follows this audit; it is not a defect of the reviewed contribution.

Safe to publish on main without T005: **yes, for this chain only**. Fast-forward main to `3907ce3d` (or cherry-pick the three commits) after this review. The chain contains no T005 source, no T005 commit and no T005 state change; the only T005-derived material is diagnostic text inside the retained red log, which is evidence and not the T005 contribution. Do not include `wt001-t005` in the push, do not mark T005 delivered, and do not claim a green full gate: the three unrelated `AlgebraicGeometry` failures above remain. The T005 forward-merge/cherry-pick is a separate later step and must preserve T005's eight commits.

## 9. What I did not verify

- No `just test`, `just build`, `just loop` or cache operation was run (read-only audit); the focused status 0 is taken from the byte-identical retained log, not reproduced.
- The exact `loop` output at the tested revision was verified from the recipe source and the retained log, not re-executed.
- Mathlib master beyond the pinned `7b706cc6…` was not checked over the network; the local checkout's history and content are the evidence, and the pinned revision is what the build uses.
- The three unrelated `AlgebraicGeometry` failures were not diagnosed or repaired (out of scope; their files are identical on main).
- No transcript of the failed `ast-grep` attempt exists in the worktree, so the "exit 1 / no edits" statement is taken from the tree's no-change state, not from a tool log.

## 10. Governing sources read

`~/ai/spec-kit/workflows/README.md` (§ Contribution alignment, § Focused feedback and evidence reuse, § Review procedure); repository `CONTRIBUTING.md` (LC-06, LC-07 and the rest of the contribution policies) and `AGENTS.md`'s evidence/commit rules; `~/ai/AGENTS.global.md` (independent acceptance, tool preference); `~/.local/share/openmath-os/skills/test-guidelines/SKILL.md` (Red-Green Evidence, Focused execution and retained evidence, Test-Audit Procedure, Regression Rule); `frontier-simplify-review/SKILL.md` (source-first defect/refutation, first-failure and sibling checks); repository `justfile` (`loop`), `scripts/build-timing.sh`, `docs/build-timings.md`; `lake-manifest.json`; Mathlib checkout at `7b706cc6…`.
