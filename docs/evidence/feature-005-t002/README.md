# Feature 005 T002 — the universal property of reindexing, its coherences, and pasting

Evidence for `specs/005-catalogue-foundation-and-release/tasks.md` T002 (lean-categories#30,
FR-003). The issue cannot be commented on through this session's GitHub connector, so this file is
the durable record of the search, the decisions and the checks. T002 stays **unchecked** and #30
stays **open** until a fresh non-author review.

## Request and starting revision

The exact request: implement feature 005 **T002 only** from published `main`; keep T003–T005 and
#30 open; do not change T001; perform the LC-09/Contract F search and record it; prove the
obligation with focused red/green elaboration of the owning test module; commit and push to `main`
and leave T002 open for independent review.

| Item | Value |
| --- | --- |
| Starting revision | `d736c9ee9de03cf1694d3370a905d6dcb6112c82` (`#245: evidence for the fail-closed aggregate checks`) |
| Verified remote tip | `git ls-remote omm main` → `d736c9ee9de03cf1694d3370a905d6dcb6112c82` |
| Worktree | `.scratch/wt005-t002`, branch `wt005-t002`, created from the starting revision; both removed after verified delivery, this package and the production commits being the whole record |
| Toolchain / Mathlib | `leanprover/lean4:v4.37.0-rc1` / `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` |
| Spec Kit run | `speckit-flow start feature-005-t002-issue-30` → owner-sdd run `efda6b9d`; `intake` → route `analyze`; `feature-analysis/analysis-loop/0/analyze` → `consistent`; `delivery-loop/0/execute` → `executed`; `delivery-loop/0/converge` → `converged`; `delivery-loop/0/audit-if-converged/audit-contribution` → **blocked (dependency)**: no native subagent mechanism is available to this session, and the stage forbids self-approval |
| Published | contribution `3982c9e4e2fe0e02c6e557f636b2d06eb2239359`, evidence-only follow-up `e9ad7ea29a39cc07ee8d6984a8bb2efbaa29213e` (remote `main`) |
| Pre-existing changes | none in the worktree at creation; the shared host checkout's dirty tree was not read for the change and not touched |

## The obligation

> Prove the universal property of `reindex` from Mathlib `CategoricalPullback.functorEquiv`, the
> identity and composition equivalences as theorems in place of the structures `ReindexIdIso`,
> `ReindexCompIso`, and pullback pasting; add `ClassifierSquare` with its actual `CatCommSq`
> (`data-model.md` `ClassifierSquare.iso`) and its composition. Acceptance in a new
> `CategoryTheory/OneCat/ReindexTests.lean`: reindexing commutativity of magmas along groups gives
> commutative groups by a proved equivalence; the composite square's 2-cell is the pasting of its
> two 2-cells.

## LC-09 / Contract F step 2 — search before authoring

| Query | Surface | Hit |
| --- | --- | --- |
| `rg 'functorEquiv\|CatCommSqOver\|catCommSq' Mathlib/CategoryTheory/Limits/Shapes/Pullback/Categorical/Basic.lean` | Mathlib | `CategoricalPullback.functorEquiv : (X ⥤ F ⊡ G) ≌ CatCommSqOver F G X` (`:354`), `CatCommSqOver` (`:204`), `CategoricalPullback.catCommSq` (`:153`), `mkIso` (`:160`), `Hom.w'` (`:127`) — the owner of the universal property, reused rather than reproved |
| `rg 'hComp\|vComp\|hInv\|vInv' Mathlib/CategoryTheory/CatCommSq.lean` | Mathlib | `CatCommSq.hComp` (`:70`), `hComp'` (`:81`), `vComp` (`:87`), `hInv`/`vInv` (`:108`, `:149`) — the pasting of 2-commutative squares, the owner the composite 2-cell is built from |
| `rg 'inverseImage\|prop_of_iso\|isoMk\|homMk' Mathlib/CategoryTheory/ObjectProperty/*.lean` | Mathlib | `ObjectProperty.inverseImage` (`Basic.lean:151`), `IsClosedUnderIsomorphisms.prop_of_iso` (`ClosedUnderIsomorphisms.lean:35`), `ObjectProperty.isoMk`/`homMk`/`id_hom`/`comp_hom` (`FullSubcategory.lean:102,83,73,77`) — the transport of the property proof across the pullback comparison |
| `python3 scripts/formalization_corpus.py search "categorical pullback of functors pseudopullback"` / `"pseudopullback pasting"` | formalization corpus | one source, `jwiegley__category-theory/Instance/Cat/Pullback.v` (Rocq), which constructs the fibre product of categories and proves its universal property; its own header records that it is about the *strict* ambient, with **no** pasting, no 2-categorical universal property, no iso-comma and no comparison to a pseudopullback. Negative for ppasting: nothing to port. |
| web: "Lean Mathlib CategoricalPullback functorEquiv CatCommSq pseudopullback pasting 2-cell" (ceramic) | ecosystem | no result |
| web: "Lean 4 TauCeti CatCommSq CategoricalPullback pseudopullback formalization" (linkup) | ecosystem | TauCeti PR #44196 builds a 2-fibre product whose fibres are Mathlib's `CategoricalPullback`, with `mapIdIso`/`mapCompIso` built from `CategoricalPullback.mkNatIso` and a 2-universal property (`liftIso`, `isoMk`, `hom_ext`) — the identity/composition precedent, at pseudofunctor level. TauCeti `Pullback/Categorical/Equivalence.lean` has `sndEquiv` only. Neither states a classifier square or its pasting. |
| web: "nLab pseudopullback iso-comma pasting lemma 2-categorical pullback" (linkup) | ecosystem | nLab *2-pullback* (strict iso-comma vs strict pseudo-pullback, equivalent but not isomorphic) and *pasting law for pullbacks* — the statements compared against, not a Lean owner |

## Decisions taken

1. **The universal property is Mathlib's, exported at the classifier interface.**
   `Classifier.reindex_universal F A X` is `CategoricalPullback.functorEquiv F.toFunctor
   A.forget.toFunctor X`, with `reindex_universal_fst` recording that a functor to the reindexed
   total is presented by its composites with the two projections. `ReindexTests.reindex_universal_eq_functorEquiv`
   is the `rfl` proof that the exported statement *is* Mathlib's, so the acceptance cannot drift
   from the owner.
2. **`ClassifierSquare` is data.** Fields `base`, `total`, `iso : CatCommSq …` exactly as
   `data-model.md` states; the 2-cell is the record's own field and `twoCell` names it. No
   `Nonempty`, no existence proposition: `Tools/Linters.lean`'s `noBareNonempty` would refuse one
   anyway.
3. **Composition pastes the 2-cells.** `ClassifierSquare.comp S₁ S₂` is over the composite base
   `S₂.base ≫ S₁.base` and carries `CatCommSq.hComp' S₂.iso S₁.iso`. `pastingHom` writes the
   same composite out as associators, whiskerings and the two 2-cells; `comp_iso_hom` is `rfl`
   (`(S₁.comp S₂).twoCell.hom = pastingHom S₁ S₂`) and `comp_iso_hom_app` gives the component
   formula `S₁.twoCell.hom.app (S₂.total.obj x) ≫ S₁.base.map (S₂.twoCell.hom.app x)`.
4. **The records are gone, the theorems are the API.** `ReindexIdIso` and `ReindexCompIso` are
   deleted; `reindexIdEquiv` and `reindexCompEquiv` are proved equivalences, with their functor and
   projection coherences (`reindexIdEquiv_functor`, `reindexIdEquiv_inverse_baseProjection`,
   `reindexCompEquiv_functor`, `reindexCompSquare_base`).
5. **Owners own their coherence.** The pullback coherences `pullbackIdEquiv`/`pullbackCompEquiv`
   moved from `ForMathlib/CategoricalPullback.lean` into `CategoryTheory/OneCat/CategoricalPullback.lean`,
   the owner of the construction, which is also where the classifier-level theorems of `Reindex.lean`
   can see them. `ForMathlib/CategoricalPullback.lean` remains as the import path downstream code
   may name and declares nothing of its own. Nothing else in the tree referenced the moved lemmas
   or the removed structures (`rg` over `*.lean`/`*.md`).
6. **The strict property shadow needs its repleteness, and it is proved not assumed.**
   `reindexOfPropertyEquiv` (`Prop. 7.3` in the strict model) takes
   `hP : P.IsClosedUnderIsomorphisms` and transports the `P`-proof across the pullback's
   comparison isomorphism. That is exactly the repleteness `FOUNDATIONS` Def. 6.2 records; for
   commutativity of magmas it is proved (`isCommutativeMagma_closedUnderIsomorphisms`) from the
   bijectivity of an iso of magmas. The unit and counit only elaborate when the two functors are
   stated with the plain legs `F` and `P.ι`; that is why `reindexOfPropertyEquivAux` is stated at
   the plain pullback and `reindexOfPropertyEquiv` is its `ObjCat` transport.

## Obligation by obligation

| Obligation | Where |
| --- | --- |
| Universal property from `CategoricalPullback.functorEquiv` | `CategoricalPullback.lean:143`, `:151`; test `ReindexTests.lean:45` |
| `ClassifierSquare` with its actual `CatCommSq` 2-cell | `CategoricalPullback.lean:65` (fields `base`, `total`, `iso`), `twoCell` |
| Composition composes the 2-cell (pasting) | `CategoricalPullback.lean:90` (`pastingHom`), `:101` (`comp`), `:108` (`comp_iso_hom`), `:113` (`comp_iso_hom_app`) |
| Reindexing square as a square of classifiers | `CategoricalPullback.lean:130` (`Reindexed.asSquare`) |
| Identity equivalence as a theorem | `Reindex.lean:66`, coherences `:71`, `:77` |
| Composition equivalence as a theorem | `Reindex.lean:86`, coherences `:93`, `:100` |
| `ReindexIdIso` / `ReindexCompIso` removed | absent from the tree (`rg`) |
| Pullback identity and composition coherences at their owner | `CategoricalPullback.lean:190`, `:285` |
| Reindexing preserves the property classifier | `Reindex.lean:116`, `:130`, `:150`, `:170` |
| Commutativity of magmas along groups = commutative groups, by proved equivalence | `ReindexTests.lean:85` (`groupsToMagmas`), `:91` (repleteness), `:101` (`commutativeGroups`), `:107` (its objects are the commutativity proofs), `:118` (`reindexCommutativeEquiv`), `:126` (targeted at `commutativeGroups`) |
| Composite square's 2-cell is the pasting of its two 2-cells | `ReindexTests.lean:148`, `:152`, `:158` |
| New module in `LeanCategories/All.lean` | `All.lean:347` |

## Focused evidence

Recipe: `just test-file <module>` — `lake build +<module>` through the lakefile's
`relaxedAutoImplicit = false` and `weak.linter.mathlibStandardSet = true`, under a `timeout 60s`
bound, in `.scratch/wt005-t002` at `d736c9ee` (toolchain `leanprover/lean4:v4.37.0-rc1`, Mathlib
`7b706cc67efa`). Each log is complete and carries the recipe header (run, revision, toolchain,
Mathlib revision, input), the recipe's own `build-timing: exit status`, and the job count.
Nothing was installed and no dependency pin changed. The matching E7 timing records are committed
beside this package under `build-timings/`: `…231756.798275306Z` (CategoricalPullback),
`…231757.272745561Z` (Reindex), `…231807.746175535Z` (the red reconstruction) and
`…231834.794549496Z` (ReindexTests).

### Green

| Module | Log | Result | Exit |
| --- | --- | --- | --- |
| `CategoryTheory/OneCat/CategoricalPullback.lean` | `logs/green-CategoricalPullback.log` | `Build completed successfully (1358 jobs)` | 0 |
| `CategoryTheory/OneCat/Reindex.lean` | `logs/green-Reindex.log` | `Build completed successfully (1362 jobs)` | 0 |
| `CategoryTheory/OneCat/ReindexTests.lean` | `logs/green-ReindexTests.log` | `Build completed successfully (6684 jobs)` | 0 |

No warning originates in the three changed modules or in the new test module. The two warnings in
the test module's log are replayed dependency warnings already present on `main`
(`Foundation/Mathlib.lean:14` deprecated import; `Algebra/Concrete/Magmas.lean:119` whitespace).

### Red

`logs/red-ReindexTests-before-last-fix.log` is a **reconstruction**, labelled as such: the source
is the published-state test module with the single last repair reverted
(`CategoryTheory.ConcreteCategory.bijective_of_isIso` → `CategoryTheory.bijective_of_isIso`), and
the run reproduces the failure at that state:

```
error: ReindexTests.lean:95:24: Unknown identifier `CategoryTheory.bijective_of_isIso`
error: ReindexTests.lean:95:11: Tactic `rcases` failed: `x✝ : ?m.16` is not an inductive datatype
build-timing: exit status 1
```

The acceptance module's *first* run failed with three elaboration errors in its statements — a
universe constraint at the universal-property test, an unknown `…inverseImage` spelling, and
argument inference for `comp_iso_hom_app` — plus, after those, a missing `HasForget₂` import and
the wrong `bijective_of_isIso` name. That run's console output was not retained to a file and is
not presented as a log here. After both the red capture
and the reconstruction the published file was restored, and `logs/green-ReindexTests.log` is the
run of the published source.

### Axiom reports

The current declaration name is `Classifier.reindexUniversal` (formerly `Classifier.reindex_universal`).
The probe uses the current name; the retained raw report below records the original revision and spelling.

Raw elaborator output, `logs/axioms.txt`, from `archives/docs/evidence/feature-005-t002/logs/axioms-probe.lean` under the same toolchain
and declaration environment (`lake env lean -DrelaxedAutoImplicit=false
-Dweak.linter.mathlibStandardSet=true`, exit 0). Every declaration reported depends on exactly

```
[propext, Classical.choice, Quot.sound]
```

and on nothing else: `ClassifierSquare.comp`, `.id`, `.pastingHom`, `.comp_iso_hom`,
`.comp_iso_hom_app`, `Reindexed.asSquare`, `Classifier.reindex_universal`,
`Classifier.reindex_universal_fst`, `pullbackIdEquiv`, `pullbackCompEquiv`,
`reindexIdEquiv`, `reindexCompEquiv`, `reindexIdEquiv_inverse_baseProjection`,
`reindexCompSquare_base`, `reindexOfPropertyEquivAux`, `reindexOfPropertyEquiv`,
`reindex_universal_eq_functorEquiv`, `isCommutativeMagma_closedUnderIsomorphisms`,
`commutativeGroups_mem`, `reindexCommutativeEquiv`, `compositeSquare_twoCell`,
`compositeSquare_twoCell_app`, `compositeSquare_base`.

There is no `sorry`, no `native_decide`, no new axiom and no linter suppression in the
contribution.

### Not run

`just test` (the full gate) and a whole-`LeanCategories.All` elaboration were not run: T002's
acceptance is the test module and its import closure (plan.md Contract F step 6 names the module
list, and the task names no whole-library gate). `All.lean`'s new import line names a module that
is itself green here and whose import closure is the four modules above.

## Frontier Simplify audit (before_converge hook)

`sh ~/ai/spec-kit/extensions/frontier-simplify/skills/frontier-simplify-audit/scripts/measure.sh
'^(\.github|docs|scripts|specs|build-timings|build-logs|site|Tools|Integration)/' '^LeanCategories/'`
at `3982c9e4`, plus `git log --first-parent --numstat`.

Repository-wide the standing ratio is 1 572 309 machinery LOC to 280 253 product LOC, with 12 of
4175 commits flagged as candidate loop commits (0.3 %); that is the repository's inherited state,
not this unit's. This unit's own contribution is product: 536 lines across the three Lean modules
(240 `CategoricalPullback`, 129 `Reindex`, 166 `ReindexTests`, 1 `All`) — a mathematical interface
and its behavioural tests. Its support is 180 lines of evidence README plus retained logs and
timing records, no new machinery, audit or gate. The delivered behaviour is the focused green run
of the acceptance module, not a claim.

## Run record

`.specify/workflows/runs/efda6b9d/` is gitignored and lives only inside a worktree, so the run's
own record is banked here before the worktree is removed: `run/inputs.json`, `run/log.jsonl`
(each stage transition) and `run/state.json` (the completed state, including the
`audit-contribution` verdict and the `delivered` step).

## Review

Fresh non-author reviewer `chat-283225027a` returned **aligned** for the complete contribution at
`7a833b6ffc60d6cc3fe2c821ba1c35832986cf97`; its response is issue comment `7395973671` on #30. It
reviewed `d736c9ee..7a833b6f` against remote `main` and verified the genuine pullback universal
property with its projection compatibility, the identity and composition equivalences with both
functors, units, counits and projection data, the actual `CatCommSq` 2-cells with `hComp'`
composition and the componentwise pasting formula, the `GrpCat → MonCat → Semigrp → MagmaCat`
chain and the repleteness transport's direction, the reconstructed red/green pair, all 23 retained
axiom reports, and that the pins and T001 files are unchanged. It named no remaining T002 defect
and made no edits. The run's `audit-contribution` stage recorded that verdict unchanged; the
further transported-square coherence below is outside T002.

## Remaining obligations

* #30 stays open and T003–T005 stay unchecked; this package covers T002 only.
* Not attempted here, and not part of T002's acceptance: a comparison theorem identifying the
  square of `reindex (G ≫ F) A` with the composite of the two reindexing squares *under*
  `reindexCompEquiv` (the 2-cell comparison along the pasting equivalence). The pasting that
  `comp_iso_hom` states is the pasting of the composite square's own two 2-cells; the
  transported form would be a further coherence.
