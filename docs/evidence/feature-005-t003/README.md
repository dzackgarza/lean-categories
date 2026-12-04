# Feature 005 T003 — arrow, diagram and operation objects, and the operadic matching hook

Evidence for `specs/005-catalogue-foundation-and-release/tasks.md` T003 (lean-categories#30,
FR-004). This session's GitHub connector cannot comment on #30, so this file is the durable record
of the search, the decisions and the checks. T003 stays **unchecked** and #30 **open**.

**This is still a partial contribution and it does not satisfy T003's acceptance.** The arity-3
filler (`assocFillerIso`) and the transported associativity (`opTwoOfMagma_mul_assoc`) — the two
obstructions the previous record named — are now proved, so the arity-3 stage of a semigroup is
built (`assocStageOfSemigroup`) and only the three equivalence properties of `assocToSemigrp`
(`EssSurj`, `Faithful`, `Full`) and `assocEquivSemigrp` remain. It holds
the whole declaration layer of FR-004 — the arrow and diagram objects, `Op_n(ℰ)`, the
diagram-extension classifier, the matching hook with the named cofibrant associahedral
presentation, *both* instantiations of the hook (arity 3 over `Op_2(𝐒𝐞𝐭)`, arity 4 over the
associativity stage's total), the new `OperationClassifierTests.lean`, and the first of the two
acceptance equivalences, `Op_2(𝐒𝐞𝐭) ≌ MagmaCat` (`opTwoEquivMagmaCat`, full, faithful and
essentially surjective). The second equivalence has its semigroup structure
(`assocSemigroup`, from `assocStage_sides`), its functor
`assocToSemigrp : associahedralAssociator.matchingObj ⤳ Semigrp`, the filler of the arity-3 cell
over a semigroup (`intervalDiagram`, `assocFillerIso`) and the stage object of a semigroup
(`assocStageOfSemigroup`); `EssSurj`/`Full`/`Faithful` and `assocEquivSemigrp` are not written.
**`EssSurj` is now proved**, by the instance-named transport the previous record prescribed:
`assocStage_mul_apply`/`assocStage_mul` state the compatibility with the multiplication named
explicitly as `@Mul.mul (S : Type u) (@Semigroup.toMul (S : Type u) S.str)`, transported by
term-mode definitional equality from `opTwoOfMagma_mul_apply`; `assocStageIso` and
`assocToSemigrp_essSurj` assemble it. **`Faithful` is now proved** too: `opTwoHom_ext` (extracted from the `MagmaCat` template) gives
`assocBase_ext`, and with `restrict_injective` it cancels `f.w`/`g.w` to identify the filler
component, so `assocToSemigrp_faithful` holds. Only `Full` and `assocEquivSemigrp` remain; the
first failing goal of `Full` is recorded verbatim in `logs/red-full-intervalLift.log`: the lift of
a morphism of restricted interval diagrams needs the hom-subsingleton of the interval *at the
classifier's category instance*, which `Subsingleton (false ⟶ false)` does not provide because
`Preorder.subsingleton_hom` is keyed on `[Preorder α]` while the elaborated type is `↥intervalCell`.
Nothing here is claimed as T003's acceptance.

## Request and starting revision

| Item | Value |
| --- | --- |
| Request | implement feature 005 **T003 only** from `main` at `50c76b3123f849b479cfac525615501f71387032`; keep T003–T005 and #30 open |
| Verified remote tip | `git ls-remote omm main` → `50c76b3123f849b479cfac525615501f71387032` |
| Worktree / branch | `.scratch/wt005-t003`, branch `wt005-t003`, created from that revision |
| Toolchain / Mathlib | `leanprover/lean4:v4.37.0-rc1` / `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (pinned; unchanged) |
| Pre-existing changes | none in the worktree at creation; the shared host checkout's dirty tree was not read for this change and not touched |
| Spec Kit run | `speckit-flow start feature-005-t003-issue-30` → owner-sdd run `375014a7`; `intake` → route `analyze`; `feature-analysis/analysis-loop/0/analyze` → `consistent`; the run stands at `delivery-loop/0/execute`, **not** advanced to `executed`, because the execution is partial |

## The obligation (FR-004)

> The arrow and diagram objects, the operation classifier
> `Op_n(ℰ) = ℰ ×^h_{ℰ × ℰ} Ar(ℰ)` and the diagram-extension classifier
> `ℬ.A = ℬ ×^h_{Fun(∂K, ℰ)} Fun(K, ℰ)` MUST be declared; the operadic matching hook MUST name its
> cofibrant operad model and MUST be instantiated by the associativity-to-pentagon coherence.
> Acceptance in a new `CategoryTheory/OneCat/OperationClassifierTests.lean`: `Op_2(𝐒𝐞𝐭)` is
> equivalent to `MagmaCat`; the associativity extension classifier over it is equivalent to
> `Semigrp`.

## LC-09 / Contract F step 2 — search before authoring

Mathlib and the corpus were read at the pinned revision in this worktree's own
`.lake/packages/mathlib` and through `scripts/formalization_corpus.py`.

| Query | Surface | Hit |
| --- | --- | --- |
| `rg -li operad Mathlib` | Mathlib | one hit, and it is a citation only: `Algebra/NonAssoc/PreLie/Basic.lean` cites Chapoton–Livernet. Mathlib has **no** operad, matching object or associahedron |
| `rg -rli 'associahedr\|stasheff' Mathlib`, `rg -rn 'matching object\|MatchingObject' Mathlib`, `rg -rn 'A_∞\|AInfinity' Mathlib` | Mathlib | no hits: the matching-object tower of Def. 10.2 has no Mathlib owner and is declared here |
| `rg -n 'def Arrow\|leftFunc\|rightFunc\|isoMk' Mathlib/CategoryTheory/Comma/Arrow.lean` | Mathlib | `Arrow := Comma (𝟭 T) (𝟭 T)` (`:34`), `leftFunc` (`:323`), `rightFunc`, `homMk` (`:161`), `isoMk` (`:208`) — the arrow object is reused, not rebuilt |
| `rg -n 'structure CategoricalPullback\|def π₁\|def π₂\|functorEquiv\|catCommSq\|mkIso\|hom_ext' Mathlib/CategoryTheory/Limits/Shapes/Pullback/Categorical/Basic.lean` | Mathlib | `CategoricalPullback` (`:104`), `Hom` with its `w` (`:127`), `π₁`/`π₂` (`:180`/`:186`), `catCommSq` (`:196`), `mkIso` (`:218`), `hom_ext` (`:161`), `functorEquiv` (`:354`) — the pseudo-pullback, used as-is |
| `rg -n 'def fst\|def snd\|def prod.\|prod.associator\|associator_naturality\|prod.map_fst' Mathlib/CategoryTheory/Products/Basic.lean Mathlib/CategoryTheory/Limits/Shapes/BinaryProducts/BinaryProducts.lean` | Mathlib | `Prod.fst`/`Prod.snd` (`Basic.lean:185`, `:191`), `Functor.prod'` (`:280`), `prod.map`, `prod.lift_fst/snd`, `prod.hom_ext`, `prod.associator` (`:301`) with `prod.associator_naturality` (`:313`) — the product calculus the set level needs |
| `rg -n 'instance.*smallCategory\|def homOfLE' Mathlib/CategoryTheory/Category/Preorder.lean`, `rg -n 'inductive WalkingParallelPair\|def parallelPair\|parallelPairHom_left' Mathlib/CategoryTheory/Limits/Shapes/Equalizers.lean` | Mathlib | thin categories (`Preorder.smallCategory` `:45`, `homOfLE` `:64`); `WalkingParallelPair` (`:62`) with `parallelPair` (`:231`) and its `@[simp]` object/arrow lemmas — the shapes of the `0`-truncated cells (Rem. 9.3) |
| `rg -n 'def Paths\|categoryPaths\|lift_toPath\|lift_cons' Mathlib/CategoryTheory/PathCategory/Basic.lean` | Mathlib | `Paths` free categories (`:47`), `Paths.lift` (`:110`), `lift_cons`/`lift_toPath` (`:135`, `:139`) — considered for a *free* square/triangle boundary and not used, because the two-composite (`WalkingParallelPair`) boundary is smaller and sufficient |
| `rg -n 'structure MagmaCat\|structure Semigrp\|hasForgetToMagmaCat' Mathlib/Algebra/Category/Semigrp/Basic.lean` | Mathlib | `MagmaCat` (`:51`), `Semigrp` (`:220`), `Semigrp.hasForgetToMagmaCat` (`:381`) — the acceptance targets and the full-and-faithful comparison the semigroup identification will use |
| `python3 scripts/formalization_corpus.py search "operad"` | formalization corpus | 58 files, 465 matches. The closest owners are `facebookresearch/atlas-lean` `MathlibExt/CategoryTheory/Operad/Tensor/*` (a tensor-operad layer), `TauCetiProject/TauCeti` `TauCeti/CategoryTheory/CategoryOfOperators/{Assoc,LM}.lean` (the associative and left-module operads as categories of operators over `Fin_*`), and `jwiegley/category-theory` `Construction/PROP/*` (Rocq, PROPs). **None** has a cellular/matching-object presentation, an associahedron or a cofibrant model: the matching tower of Def. 10.2 is not in the corpus, so nothing is ported and the source (FOUNDATIONS Def. 10.1–10.3) is followed instead |
| `python3 scripts/formalization_corpus.py search "associahedron"` | formalization corpus | 2 files, neither operadic (`jimscarver/quantum-logical-framework` cites the associahedron literature; `LionSR/TNLean` has a pentagon module for tensor fusion) — negative |
| `python3 scripts/formalization_corpus.py search "operad algebra endomorphism operad free operad"`, `"category of operators associative operad LM"`, `"matching object operad algebra"` | formalization corpus | the PROP-algebra and TauCeti `Assoc`/`LM` hits above; `"matching object operad algebra"` has 0 files |
| web (ceramic): "Lean 4 formalization operad associahedra Stasheff A-infinity matching object" | ecosystem | no results |
| web (linkup): "Lean Mathlib operad associahedra formalization TauCeti A-infinity operadic algebra category" | ecosystem | TauCeti PRs #45824/#46940 (∞-operads over `N(Fin_*)`, nerves of `Assoc^⊗` and `LM^⊗`), `landonfox00/lean-operads` (a non-symmetric operad library: endomorphism operad, algebras, circle product; its README lists bar–cobar, Koszul duality, model structures and ∞-operads as long-term, and has no associahedra), and the classical associahedron references (Stasheff's `Ass_∞` as a resolution of `Ass`; the unital associahedra paper). No Lean library carries a cofibrant cellular presentation with matching objects, which is what Rem. 10.4/65.3 requires to be *named* |

## Decisions taken

1. **One ambient model, and shapes small.** `OperationClassifier.lean` states the product object,
   the arrow object, `Fun(K, ℰ)` and `Op_n(ℰ)` at `ObjCat.{u + 1, u}` — the ambient model of
   `Foundation/Mathlib.lean`, where `Sets` and `Magmas` live. The shape of a diagram object is an
   object of `ObjCat.{0, 0}`: natural transformations over a small shape live in `Type u`, so
   `Fun(∂K, ℰ)` is again an object of `ObjCat.{u + 1, u}` and the categorical pullback of Def. 9.2
   is a pullback in one ambient model. Commit `438c5917` is exactly this universe bookkeeping.
2. **The product object is written out and its laws are proved.** Mathlib's pinned `Cat` has no
   `HasBinaryProducts` instance (`inferInstance` fails), so `productObj A B = Cat.of (A × B)` with
   `productFst`, `productSnd` and the pairing `productPair = Functor.prod'`, with
   `productPair_fst`/`productPair_snd` as theorems. The *uniqueness* half of the universal
   property is not stated: no declaration in this unit uses it, and stating it would need
   `eqToHom` transport of `Functor.ext`. That gap is named here rather than papered over.
3. **`Op_n(ℰ)` is the categorical pullback, and the arity functor is built, not assumed.** `γ_n`
   is `Functor.prod' (powerFunctor n) (𝟭 ℰ)` with `powerFunctor 0 = terminal`,
   `powerFunctor 1 = 𝟭` and the recursion `X^{n+1} = Xⁿ × X`; `powerFunctor 2` is therefore
   *definitionally* `X ↦ X ⨯ X`, which is what makes `Op_2(Sets)` usable without transport.
   `opClassifier` is `Classifier.reindex γ_n (arrowClassifier ℰ)`, so the classifier, its
   projection `U_n`, the pulled-back operation morphism and the pullback's 2-cell are the T001/T002
   owners' output, not a second construction.
4. **The datum is the classifier's index.** `BoundaryExtensionDatum E` carries `∂K`, `K`,
   `j : ∂K ⟶ K`, the base `ℬ` and `R_A : ℬ ⟶ Fun(∂K, ℰ)`; `classifier_total_eq` and
   `classifier_forget_eq` are `rfl`, so the total is `CategoricalPullback R_A j^*` written with
   the datum's own `R_A`. Two data with one base and different `R_A` are different classifiers by
   construction — `A` indexes the datum, not the codomain shape.
5. **The filler is data.** `Filler A b` is `⟨diagram, iso⟩` with the comparison an actual
   `Iso`; `Filler.ofTotal : ℬ.A → Filler` and `Filler.toTotal` are inverse. No `Nonempty`, no
   proposition that a comparison exists (`Conv. 64.2`).
6. **The hook derives its cell.** `OperadicMatchingHook E` is `(presentation, arity, datum)`, and
   `cell`, `matchingClassifier`, `matchingObj` and `matchingConditions` are all derived. A hook
   cannot name a cell that its datum does not instantiate, which is the mechanical form of "no
   unconstrained extension point".
7. **The named model is Stasheff's associahedra.** `CofibrantOperadModel` has exactly one
   constructor, `stasheffAssociahedra`; a further cofibrant model enters with the cells that
   realize it, per Rem. 10.4 ("the chosen operad is mathematical data and should be named").
8. **The `0`-truncated shapes are Rem. 9.3's.** A coherence's two composite sides are the boundary
   `WalkingParallelPair`; its filler is the unique arrow of the interval (`Bool` as a poset), with
   `collapseInclusion` sending both boundary arrows to it. This is the source's own licence: "in a
   `0`-truncated setting, a commutative square can be expressed as equality of two composites, and
   an equifier gives an equivalent low-dimensional presentation".

## Obligation by obligation

| Obligation | State | Where |
| --- | --- | --- |
| Arrow object `Ar(ℰ)` and endpoint evaluation | **landed** | `OperationClassifier.lean`: `arrowObj`, `arrowFst`, `arrowSnd`, `endpointEval`, `arrowClassifier` |
| Diagram object `Fun(K, ℰ)` | **landed** | `OperationClassifier.lean`: `diagramObj` (small shape, same ambient model) |
| `Op_n(ℰ) = ℰ ×^h_{ℰ × ℰ} Ar(ℰ)` | **landed** | `OperationClassifier.lean`: `arityFunctor`, `operationClassifier`, `operationObj`, `operationForget`, `operationArrow`, `operationClassifier_square`, `operationSourceIso`/`operationTargetIso`, `operationMorphism`; relative form `relativeOperationClassifier` (Def. 8.4) |
| `ℬ.A = ℬ ×^h_{Fun(∂K, ℰ)} Fun(K, ℰ)`, indexed by the boundary datum | **landed** | `DiagramExtension.lean`: `BoundaryExtensionDatum`, `restrict`, `total`, `classifier`, `baseProjection`, `diagramProjection`, `square`/`squareIso`, `classifier_total_eq`, `Filler` |
| Operadic matching hook with a named cofibrant associahedral presentation | **landed** (model + hook + shapes + the `Op_2(Sets)` multiplication the stage consumes) | `OperadicMatching.lean`: `CofibrantOperadModel`, `GeneratingCell`, `OperadicMatchingHook` and its derived `cell`/`matchingClassifier`/`matchingObj`/`matchingConditions`, `parallelBoundary`, `intervalCell`, `collapseInclusion`, `prodPair` and its calculus, `parallelNatTrans`, `opTwoMul` with `opTwoMul_natural` |
| Hook **instantiated by associativity** (arity 3) | **landed** | `OperadicMatching.lean`: `assocLeft`/`assocRight` with `assocLeft_apply`/`assocRight_apply`, `assocLeft_natural`/`assocRight_natural`, `assocComponent`/`baseComponent` with their identity and composition laws, `associativityBuildFunctor`, `associativityDatum`, `associahedralAssociator` |
| Hook **instantiated by the pentagon** (arity 4) | **landed** | `leftFour`/`rightFour` (the two outer four-fold paths) with `leftFour_apply`/`rightFour_apply`, `leftFour_natural`/`rightFour_natural`, `quadComponent` with its laws, `pentagonBuildFunctor`, `pentagonDatum` (base = the associativity stage's total), `associahedralPentagon` |
| `Op_2(𝐒𝐞𝐭) ≌ MagmaCat` | **landed** | `OperationClassifierTests.lean`: `opTwoToMagma` (`opTwoMagma`, `opTwoHom`), `opTwoToMagma_faithful`, `opTwoToMagma_full` (`magmaArrowHom`, `magmaOpTwoHom`), `opTwoToMagma_essSurj` (`opTwoOfMagma`, `opTwoOfMagmaIso`), and `opTwoEquivMagmaCat` |
| associativity extension classifier `≌ Semigrp` | **partly landed**: functor, both directions of the coherence, `EssSurj` and `Faithful` proved; `Full` and `assocEquivSemigrp` not | `assocStage_sides` (the filler identifies the two sides), `assocSemigroup`, `assocLeft_eq_assocRight_of_mul_assoc`, `assocBase`/`assocBaseApply` with their laws, `assocToSemigrp`, `opTwoOfMagma_mulMap`/`_apply`/`_assoc` (the transported associativity), `intervalDiagram`, `restrictIntervalDiagram(_eq)`, `assocFillerIso` (**the arity-3 filler over an associative multiplication**), `opTwoOfSemigroup(_mul_assoc, _sides, _apply)`, `assocStageOfSemigroup`. `assocStage_mul_apply`/`assocStage_mul` (the instance-named multiplication transport), `assocStageIso`, `assocToSemigrp_essSurj`, `restrict_injective`. `opTwoHom_ext`, `assocBase_ext`, `assocToSemigrp_faithful`. Missing: `intervalLift` (its naturality needs the interval's hom-subsingleton at the classifier's category instance), `assocToSemigrp_full`, `assocEquivSemigrp` |

Three modules and no test module; `LeanCategories/All.lean` is deliberately **not** edited, because
Contract F step 6 adds a task's modules and its test module together and T003 is incomplete. The
modules are green by focused elaboration (below) but are therefore outside the library closure, and
the whole-library gate has not seen them.

## Focused evidence

Recipe: `just test-file <module>` — `lake build +<module>` through the lakefile's
`relaxedAutoImplicit = false` and `weak.linter.mathlibStandardSet = true`, under a `timeout 60s`
bound, in `.scratch/wt005-t003` at `438c5917` (toolchain `leanprover/lean4:v4.37.0-rc1`, Mathlib
`7b706cc67efa`). Each log carries the recipe header (run, revision, toolchain, Mathlib revision,
input), the recipe's own `build-timing: exit status` and the job count; each run recompiled the
module (its olean was deleted first), so the logs are elaborations and not cache hits. The matching
E7 timing records are committed under `build-timings/438c59176eeb-…`.

### Green

| Module | Log | Result | Exit |
| --- | --- | --- | --- |
| `CategoryTheory/OneCat/OperationClassifier.lean` | `logs/green-OperationClassifier.log` | `Built … (1712 jobs)` | 0 |
| `CategoryTheory/OneCat/DiagramExtension.lean` | `logs/green-DiagramExtension.log` | `Built … (1714 jobs)` | 0 |
| `CategoryTheory/OneCat/OperadicMatching.lean` | `logs/green-OperadicMatching.log` | `Built … (1810 jobs)` | 0 |
| `CategoryTheory/OneCat/OperationClassifierTests.lean` | `logs/green-OperationClassifierTests.log` | `Built … (6676 jobs)` | 0 |

`OperationClassifierTests` now builds with no warning of its own; the `simp`-pair linter at
`opTwoOfMagma_mulMap` is discharged by a term-mode `exact Category.comp_id _`.

The only warning in the logs originates outside the change
(`Foundation/Mathlib.lean:14`, a deprecated import). No `sorry`, no `native_decide`, no axiom, no
linter suppression.

### Red

`logs/red-OperadicMatching-prod_lift_apply.log` is a genuine pre-fix run, not a reconstruction: the
step `rw [← prodPair_eta (Limits.prod.lift f g x)]` in `prod_lift_apply` was written in the wrong
direction, and the recipe reproduces the failure at that state:

```
error: OperadicMatching.lean:168:6: Tactic `rewrite` failed: Did not find an occurrence of the
pattern prodPair ((prod.fst) ((prod.lift f g) x)) ((prod.snd) ((prod.lift f g) x))
build-timing: exit status 1
```

`logs/red-essSurj-map_mul.log` is the verbatim first failure of the remaining step (`EssSurj`'s
`map_mul'`): `rw` cannot rewrite `id (a * b)` because the target is not type-correct under the
implicit transparency level, the two `Mul` instances on the carrier being syntactically distinct.

`logs/red-OperationClassifierTests-assocStage_sides.log` is the second genuine pre-fix run: the
cancellation in `assocStage_sides` was written with the two equations composed in the wrong order,
and the recipe reproduces the type mismatch at `OperationClassifierTests.lean:353` (`exit status 1`).

Both sources were restored from saved copies and re-elaborated; the green logs above are the runs of
the delivered sources.

### Axiom reports

`logs/axioms.txt`, from `logs/axioms-probe.lean` (`lake env lean -DrelaxedAutoImplicit=false`,
exit 0). Twenty-two declarations report exactly

```
[propext, Classical.choice, Quot.sound]
```

(`productPair_fst`, `productPair_snd`, `operationClassifier`, `operationClassifier_square`,
`operationSourceIso`, `operationMorphism`, `relativeOperationClassifier`,
`BoundaryExtensionDatum.restrict`, `.classifier`, `.squareIso`, `Filler.ofTotal`, `Filler.toTotal`,
`Filler.ofTotal_toTotal`, `OperadicMatchingHook.cell`, `.matchingClassifier`, `prodPair_eta`,
`prod_lift_apply`, `prod_map_apply`, `prodAssoc_apply`, `parallelNatTrans`, `opTwoMul`,
`opTwoMul_natural`), and `collapseInclusion` reports `[propext, Classical.choice]` — a subset, with
no axiom added anywhere. `logs/axioms-tests.txt` (from `logs/axioms-tests-probe.lean`, exit 0)
reports the same three axioms for the acceptance declarations: `opTwoToMagma`, its `faithful`,
`full` and `essSurj`, `opTwoEquivMagmaCat`, `magmaArrowHom`, `magmaOpTwoHom`, `opTwoOfMagma_mul`,
`opTwoOfMagmaIso`, `assocStage_sides`, `collapseInclusion_map_left_eq_right`,
`restrict_map_left_eq_right`, `assocLeft_eq_assocRight_of_mul_assoc`, `assocSemigroup`,
`assocToSemigrp` and `assocBaseApply_comp`.

### Not run

`just test` (the full gate) and a whole-`LeanCategories.All` elaboration: the acceptance is not
met, `All.lean` is not edited, and the task names no whole-library gate.

## Run record

`.specify/workflows/runs/375014a7/` is gitignored and lives only inside the worktree, so its record
is banked here: `run/inputs.json`, `run/log.jsonl` (each stage transition) and `run/state.json`
(the state with the current occurrence at `delivery-loop/0/execute`).

## Remaining obligations

1. `Full`: `intervalLift` (a morphism of restricted interval diagrams is a morphism of the
   diagrams) needs two things the recorded log names — `Subsingleton ((false : Bool) ⟶ false)` and
   `Subsingleton ((false : Bool) ⟶ true)` supplied at `Bool` rather than at `↥intervalCell`
   (`haveI := Preorder.subsingleton_hom (α := Bool) _ _`, or `Subsingleton.elim` with that
   instance), and the identification `(restrict S).map left = S.map f` through
   `associativityDatum.inclusion.toFunctor.obj zero = false`. With `intervalLift` in place,
   `Full` builds its lift as `⟨magmaOpTwoHom Φ, intervalLift (y.iso.inv ≫ build ≫ z.iso.hom)⟩`,
   whose `w` holds by `restrict_intervalLift`, and `assocEquivSemigrp` follows.
2. Then add the four modules to `LeanCategories/All.lean` (Contract F step 6) and rerun the
   acceptance through the focused recipe.
3. Resume the Spec Kit run at `delivery-loop/0/execute`, converge, obtain a fresh non-author
   review at `audit-contribution`, and only then check T003.
4. The product uniqueness lemma (`productPair_unique`, deliberately absent, decision 2) if a later
   task needs it.
