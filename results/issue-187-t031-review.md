# Independent re-review of T031 / issue #187 — `24d0ef61`

Worktree `/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt001-t031`,
HEAD `24d0ef6139689056b7d57c585ad427f2fb06cb77`, product diff
`37be45cc96b97c378dcb317053217d216778bd34..24d0ef6139689056b7d57c585ad427f2fb06cb77`.

## Verdict: `aligned`

T031 meets the acceptance written in `specs/001-catalogue-inputs-for-the-cas/tasks.md:91-95`, and the
prior review's single acceptance-blocking finding (a `Discrete (Fin 3)` declaration admitted as a
finite index name) is genuinely closed **at the declaration owner**, on the public registration path,
with a discriminating regression assertion. I found no remaining acceptance-blocking defect. Four
non-blocking observations are recorded at the end; none of them admits a wrong declaration, drops a
required name from a registered row, or weakens the pullback-leg / outside-name acceptance.

## Acceptance mapping

T031 acceptance: a new `Reg/LimitShapeNameTests.lean`; the leg at `one` of a pullback is the leg at
`WalkingCospan.one`; a name outside the shape is refused.

* New module `LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean` (185 lines), imported by
  the root closure at `LeanCategories/Catalogue.lean:24` and `LeanCategories/All.lean:350`.
* Pullback leg: declaration `lim.sets.pullback`, index `WalkingCospan`
  (`LimitShapeNameTests.lean:73-87`). It resolves the *written* name through the row
  (`resolveLimitObjectName pullback pullbackIndex "one"`, line 76), compares that to
  `WalkingCospan.one` (77-79), then compares the real `Cone.π.app` leg at the written name to the leg
  at the constructor of the actual `setsPullback` cone (80-87). This is a leg identity, not a string
  comparison.
* Outside name refused twice: at lookup (`:132-140`, message `is not declared for this shape`) and
  through the real public path `addSemanticEntryChecked` (`:142-155`, four-entry cospan row, message
  `objectNames has 4 entries, expected 3`), the latter inside `withoutModifyingState`.
* Supporting acceptance evidence in the same module: a real binary-product `Fan.proj` identity
  (`:89-106`), a concrete `Fin 3` row validated and looked up by value (`:108-119`), a real finite
  `Fan.proj` identity (`:120-130`), a wrong-value public refusal (`:157-169`), and the wrapped-`Fin`
  public refusal (`:171-183`).

Data-model / contract requirements (`data-model.md:19`, `contracts/registry-additions.md:17`,
`spec.md` FR-014 at `:490-495`) are met: `LimitEntry.objectNames : Array (String × Name)` with
"each name denotes an object of the shape; names distinct", looked up by label, never by position.

## The prior defect and whether `07a9cebd` closes it

Prior finding (`\.ultramath/smx6y0pkw/m1/review.md`, HIGH): a label declaration of type
`Discrete (Fin 3)` passed `validateLimit` because the validator only compared *resolved* index
expressions, and `limitObjectExpression` returns a declaration unchanged when its type already is the
index (`Semantic.lean:2040-2042`). `objectName?` then hands consumers that wrapped term, while
`Fan.proj` needs the unwrapped index.

Repair at `07a9cebd` (`Semantic.lean:2073-2088`): for every label `i` of a `Discrete (Fin n)` index,
it now builds the *declaration itself* and requires it definitionally equal to
`finObjectLiteral n i`:

```
2080    let actualBase ← mkConstWithFreshMVarLevels declaration
2081    let expectedBase ← finObjectLiteral n i
2082    -- `Fan.proj` consumes the base `Fin n`, not an already `Discrete`-wrapped index.
2083    unless ← withTransparency .all <| isDefEq actualBase expectedBase do
2084      throwError "limit {e.id.raw}: objectNames finite index {label} is not the unwrapped Fin object"
```

This subsumes both halves of the prior correction (base type *and* value), because the comparison is
on the term, so the type must be the unwrapped `Fin n` and the value must be `i`. Definitionally
equal base-type aliases still pass, and the resolver still wraps for ordinary cone legs. The check
runs inside `validateLimit` (`:2226`), which is reached from `validateSemanticEntryDeclaration`
(`:3020`, dispatch at `:3080`) inside `persistSemanticEntry` (`:3127`) *before* `modifyEnv`
(`:3183`); `addSemanticEntryChecked` (`:3187`) is the only writer of the extension, and
`normalized_registry` elaborates through it (`:3197-3204`). No path persists a limit row without
`validateLimitObjectNames`.

The walking shapes were never exposed to this defect: `validateExpectedLimitObjectNames`
(`:2056-2066`) requires each label's `Name` to be *exactly* the Mathlib constructor
(`WalkingPair.left/right`, `WalkingCospan.left/right/one`, `WalkingSpan.zero/left/right`,
`WalkingParallelPair.zero/one`), so a differently-named or pre-wrapped declaration is refused by the
`actual == declaration` test before any defeq reasoning.

## What I personally checked

### Static, from the worktree

* Complete product diff `37be45cc..24d0ef61`: `git diff --name-only` lists exactly seven Lean paths
  (`All.lean`, `Catalogue.lean`, `Catalogue/Registry/Entry.lean`,
  `Catalogue/Registry/LimitShapeNameTests.lean`, `Catalogue/Registry/Semantic.lean`,
  `Catalogue/Semantics/Foundation/Terminals.lean`, `Catalogue/Semantics/Limits/Registration.lean`)
  plus six committed `build-timings/` artifacts. No `sorry`, `axiom`, `admit` or `native_decide`
  was added by the diff (grep over added lines: none).
* `Entry.lean:103-107` field with default `#[]` and its "before any `Discrete.mk` wrapping" doc;
  `Entry.lean:119-125` `objectName?` by label (`findSome?`), not by array position. `deriving Repr`
  retained; field inserted with a default, so existing record syntax is unaffected (builds are green).
* All ten `normalized_registry .limit` rows: seven named finite rows at `Registration.lean:397-459`
  (pullback 3, product 2, modules product 2, coproduct 2, cokernel 2, groups kernel 2, groups product
  2 = 15 names), the zero-object terminal `Terminals.lean:59-63` (`#[]`), and the two generic
  diagram rows `Registration.lean:359-365` (`#[]`, no `Fin`/walking index). Declarations, direction
  (`colimit := true` on the coproduct and cokernel rows), `standardization` and `dataConstructor`
  are untouched by this task; no new row was invented.
* `setsCoproduct : ColimitCocone (pair X Y)`, `setsPullback : LimitCone (cospan f g)`,
  `groupsKernel : LimitCone (parallelPair f 1)`, `bilWFormCokernel : ColimitCocone (parallelPair f 0)`,
  `terminalLimit : LimitCone (Functor.empty (Type u))` — so the resolver's `Discrete.mk` wrapping and
  the `Cocone.ι`/`Cone.π` index convention agree with the actual index categories.
* Pinned API `.lake/packages/mathlib/Mathlib/CategoryTheory/Limits/Shapes/Products.lean:73-74`:
  `Fan.proj {f : β → C} (p : Fan f) (j : β) : p.pt ⟶ f j := p.π.app (Discrete.mk j)`. Unwrapped `β`
  is required, as the prior finding said.
* Specification sources read: `tasks.md:88-95` (T030/T031), `data-model.md:19`,
  `contracts/registry-additions.md:17`, `spec.md:490-495` (FR-014), `plan.md:106` and `:289-295`
  (row #187 / decision D11).
* Live GitHub API for issue #187: **open**, title "Names for the objects of a limit shape", Expected
  Behavior "for each registered limit and colimit shape with finitely many objects: each object of the
  shape has a declared name, or the shape has a declared order / the leg at a written name is the leg
  at that object", consumer lean-cas-dsl T048. I changed no issue state.

### Dynamic — one focused probe (allowed, and run under the prescribed environment)

No other `lean`/`lake` process was running (`pgrep -a lean`, `pgrep -a lake`: none). I created
`.tmp/T031Reprobe.lean` in the worktree's gitignored `.tmp/` (not the worktree root) and ran it once
under `ELAN_HOME=$repo/.scratch/elan`, `PATH=$ELAN_HOME/bin:$PATH`, `TMPDIR=$PWD/.tmp`,
`flock .tmp/lean.lock lake env lean .tmp/T031Reprobe.lean`. Log retained at
`.tmp/t031-reprobe.log`; exit status 0, no errors, final line `PROBE OK`. The probe imports the
committed `LimitShapeNameTests` and the repaired `Semantic`, and the `.olean`s it used are newer
than their sources (`Semantic.olean` 02:55:39 vs source 02:54:59; `LimitShapeNameTests.olean`
03:01:16 vs 02:56:09), so it exercised the current code, not a stale build. Results:

| Check | Result |
| --- | --- |
| `#check @Functor.empty` | domain `Discrete PEmpty`; the terminal row's index really is `Discrete PEmpty` |
| `state.limits` | 10 rows; name counts `terminal 0, diagram 0, colim.diagram 0, pullback 3, product 2, modules.product 2, coproduct 2, cokernel 2, groups.kernel 2, groups.product 2` |
| `validateLimit` on every registered row | all pass, terminal included |
| `Fin 0` row, `#[]` | accepted |
| `Fin 0` row with one name | refused, `expected 0` |
| valid `Fin 3` row (`finZero/finOne/finTwo`) | accepted |
| **wrapped `Fin 3` row at the declaration owner** | **refused: `objectNames finite index 0 is not the unwrapped Fin object`** |
| wrong value (`finZero` at label `"1"`) | refused, same diagnostic |
| missing label (2 of 3) | refused, `expected 3` |
| duplicated label (`0,0,2`) | refused, `missing finite index 1` |
| wrapped `WalkingPair` declaration | refused, `objectNames maps left to … expected …WalkingPair.left` |
| `Fan.proj` with the wrapped declaration | **rejected by elaboration**; with `finTwo` accepted |
| `abbrev`-aliased `Discrete (Fin 3)` index | named refused (`no finite object naming scheme`), bare accepted |

The refusal string `is not the unwrapped Fin object` can only be produced by the new branch, so this
is a direct, personal reproduction of the repair, not an inference from the author's logs.

### Supplied evidence, inspected but not produced by me

* `build-logs/07a9cebdbd67-20261203T030104.273875876Z.log`: header revision `07a9cebd` (the fix
  commit, whose Lean sources are byte-identical to HEAD — `git diff 07a9cebd..24d0ef61` adds only this
  log and its TSV), toolchain `v4.37.0-rc1`, mathlib `7b706cc6…`, `Built
  LeanCategories.Catalogue.Registry.LimitShapeNameTests (3.6s)` inside the `Catalogue` closure,
  `Build completed successfully (7863 jobs)`, `exit status 0`, zero `error` lines. This is the
  committed-tree proof that the regression assertions pass, and it is a *fresh* build of the test
  module, not a replay.
* `build-logs/39df9a9965c4-20261203T025616.714784093Z.log`: status 0, test-module elaboration only,
  0 timed module jobs, ~4.07 s from run id to file mtime. **Caveat I checked:** its `revision:` field
  is `39df9a99`, which is the *pre-repair* commit; at that commit the committed test (`git show
  39df9a99:…/LimitShapeNameTests.lean`) already demands the `unwrapped Fin object` message while
  `git show 39df9a99:…/Semantic.lean` has no base check, so that tree's own test cannot pass. The log
  is therefore a working-source run with the fix uncommitted, and it is not independent
  committed-tree evidence; the `07a9cebd` log is, and it is consistent with my probe.
* `.tmp-t031-axioms.log`: `objectName?`, `limitObjectExpression`, `resolveLimitObjectName`,
  `validateExpectedLimitObjectNames`, `finObjectLiteral`, `validateFinObjectNames`,
  `validateLimitObjectNames`, `finiteProduct` report `[propext, Classical.choice, Quot.sound]`;
  `finZero/One/Two` report `[propext]`. No added trust axiom. Consistent with the diff containing no
  new `native_decide`/`axiom`.

### Lint, and the evidence I did not produce

Nonfatal only, and not the basis of the verdict: the fresh build carries seven
`linter.style.emptyLine` warnings in the new test (`:72, 88, 107, 131, 141, 156, 170` — seven at
HEAD, not six), one new long-line warning in the test (`:171`), one new long-line warning from the
repair itself (`Semantic.lean:2084`), and pre-existing `native_decide`/long-line warnings elsewhere.
`Entry.lean`/`Registration.lean`/`Terminals.lean` added lines are clean.

I did not run `just test`, the full `All` closure, or the whole library; they were not requested.
Nothing I checked depends on them.

## Non-blocking observations (not acceptance blockers)

1. **Diagnostic conflation.** `Semantic.lean:2083-2084` is the only guard that can fire for a
   `Fin n` label, so a wrapped type and a wrong-but-unwrapped value both report "is not the unwrapped
   Fin object". Consequence: the two negative tests (`LimitShapeNameTests.lean:157-169` and
   `:171-183`) assert the same substring, so the suite cannot report which defect it saw. Smallest
   correction, if wanted: test `isDefEq (← inferType actualBase) index` first with a "wrapped" message,
   then compare values with a "wrong value" message.
2. **Dead second comparison.** Once `actualBase` is defeq to `expectedBase`, the comparison at
   `:2086-2088` (`actual` vs `expected`) can no longer fail. Harmless defensive code.
3. **Syntactic index dispatch.** `validateLimitObjectNames:2104-2128` recognises `Discrete PEmpty`,
   the four walking shapes (by defeq) and `Discrete (Fin n)` (by head-constant shape). An `abbrev`
   alias of `Discrete (Fin 3)` is not recognised: names are refused (over-strict), and the same row
   with no names is admitted, which would slip past FR-014's "MUST declare a name" for a future row
   written through an alias. I observed both behaviours in the probe. No such row exists today, so
   nothing registered is under-specified; the normalisation that would close it is a `whnf` of the
   index before dispatch.
4. **Resolver robustness.** `resolveLimitObjectName:2048-2054` still returns a pre-wrapped term if it
   is handed an entry that never went through registration (`limitObjectExpression:2040-2042` returns
   a declaration whose type already is the index). Registration closes this for every registry row;
   the note matters only for a future caller outside the registry.
   Coverage note: colimit legs are validated but no colimit leg identity is asserted (only limit legs:
   pullback `:80-87`, binary product `:99-106`, finite fan `:120-130`). There is no direction defect —
   both colimit rows use the same resolver and `limitShapeIndex` still selects `ColimitCocone` by
   `e.colimit` — only untested output.

## Worktree hygiene

Tracked tree unmodified (`git status --porcelain --untracked-files=no` empty). The only untracked
entries are the pre-existing `build-timings/*.log|*.tsv` artifacts and my two gitignored probe files
under `.tmp/`. I edited no file in the worktree, changed no task, issue, workflow or remote state,
and did not start T004 or Phase 3.
