# Feature 005 T004 — the algebraic grounding (`FR-005`)

Evidence for `specs/005-catalogue-foundation-and-release/tasks.md` T004 (lean-categories#30,
FR-005). This session's GitHub connector cannot comment on #30, so this file is the durable record
of the search, the decisions and the checks. **T004 stays unchecked and #30 open**, awaiting a fresh
non-author review: no independent review of this contribution has been obtained.

## Request and starting revision

| Item | Value |
| --- | --- |
| Request | implement feature 005 **T004 only** from `main` at `8c29c7268fbef8e71d4fed7426a23fb8eaff7a0b` |
| Verified remote tip | `git ls-remote omm main` → `8c29c7268fbef8e71d4fed7426a23fb8eaff7a0b` (the local `main` was stale at `86bd5171`; fetched through the connector) |
| Worktree / branch | `.scratch/wt005-t004`, branch `wt005-t004`, created from that revision |
| Toolchain / Mathlib | `leanprover/lean4:v4.37.0-rc1` / `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (pinned; unchanged) |
| Pre-existing changes | none in the worktree at creation; the shared host checkout's dirty tree was not read for this change and not touched |
| Spec Kit run | `speckit-flow start feature-005-t004-issue-30` → owner-sdd run `c4bda62e`; `intake` → route `analyze`; `feature-analysis/analysis-loop/0/analyze` → `consistent`; the run stands at `delivery-loop/0/execute` |

## The obligation (FR-005)

> The algebraic testbed MUST prove `Alg_{E_1}(𝐒𝐞𝐭) ≃ 𝐌𝐨𝐧` and its categorical case
> (pseudomonoids with strong monoidal 1-morphisms); the role components `𝐀𝐝𝐝𝐌𝐚𝐠`, `𝐌𝐮𝐥𝐌𝐚𝐠`
> MUST be equivalent to `𝐌𝐚𝐠𝐦𝐚𝐂𝐚𝐭` by proved equivalences; the two-operation category MUST be the
> pullback of two magma structures over `𝐒𝐞𝐭`, and rings its iterated refinement; the inverse
> classifier MUST be hosted on monoids with `𝐆𝐫𝐩 → 𝐌𝐨𝐧` fully faithful (`FOUNDATIONS` Def.
> 12.1–12.3, Ex. 11.1, 11.3; research D3, D5). Acceptance in a new
> `Algebra/Concrete/GroundingTests.lean`: the two equivalences elaborate; an involutive unary
> operation on a monoid that is not an inverse is refused as a group.

## LC-09 / Contract F step 2 — search before authoring

Raw output: `logs/lc09-search.txt`. Mathlib was read at the pinned revision in this worktree's own
`.lake/packages/mathlib`.

| Query | Surface | Hit |
| --- | --- | --- |
| `rg -n monTypeEquivalenceMon` | Mathlib | `CategoryTheory/Monoidal/Internal/Types/Basic.lean:78` — `monTypeEquivalenceMon : Mon (Type u) ≌ MonCat`, the owner the grounding composes with (`D5`), not re-proved |
| `rg -n "class MonObj"` | Mathlib | `CategoryTheory/Monoidal/Mon.lean:71` — `MonObj` is the owner of monoid objects; `Mon C` is its category. The `E_1`-algebra category is compared with `MonCat` and then with `Mon (Type u)` through the equivalence above, so no second internal-monoid notion is declared |
| `rg -rli pseudomonoid` | Mathlib | no hits: the pseudomonoid case of Ex. 11.3 has no Mathlib owner and is **not** delivered here (see Remaining obligations) |
| `rg -n "class LaxMonoidal\|class OplaxMonoidal\|class Monoidal (F"` | Mathlib | `CategoryTheory/Monoidal/Functor.lean:64/249/386` — strong monoidal 1-morphisms are `F.Monoidal`, with `ε`/`μ` comparisons; the class the pseudomonoid case needs, and the reason `Rem. 65.2` keeps that convention local |
| `rg -n "operationRole\|RoleDecoration\|roleDecorat"` | Mathlib | no hits: the operation-role decoration of `Def. 12.2` is not in Mathlib and is declared here |
| `rg -n fullyFaithfulForget₂ToMonCat` | Mathlib | `Algebra/Category/Grp/Basic.lean:233` — Mathlib has the instance. `Grp → Mon` is therefore *re-proved* here as `grpToMon_full`/`grpToMon_faithful` from `inv_unique` (uniqueness of inverse), because `D3` asks for the mathematical reason rather than the instance |
| `python3 scripts/formalization_corpus.py search "pseudomonoid"` | formalization corpus | 0 files, 0 matches — nothing to port |

Not run: a web search. The unit's sources are Mathlib and the corpus, the pinned Mathlib carries
every owner the obligations name, and the one gap found (pseudomonoids) is a gap in the tree rather
than a missing reference.

## Decisions taken

1. **Property classifiers over the operation classifier, not a second presentation.** `AssociativeOps`
   is `Classifier.ofProperty` over `Op_2(𝐒𝐞𝐭)`, and the nullary operation is `Op_0(𝐒𝐞𝐭)` reindexed
   along the base `(X, μ) ↦ X` (`elementOps`). The `E_1` stack is those owners composed
   (`e1Stack`). `Example 11.1`'s own statement — "associativity is therefore a property of a chosen
   binary operation" — is what licenses the property form.
2. **The extraction is elementwise, and the comparisons are data.** `E1Alg` records the operation,
   the chosen element and the three diagrams; `e1Mul`/`opTwoMul` come from the pullback's 2-cell
   (`operationClassifier_square`), so nothing is stored on a carrier (`M6`).
3. **The equivalence is full, faithful and essentially surjective, with its inverse.** Faithfulness
   is `opTwoHom_ext` (a morphism of `Op_2` is its base component), fullness builds the arrow
   component from a multiplicative function (`opTwoArrowHomOfFun`), and essential surjectivity is
   `e1AlgOfMonoid`. `algE1EquivMon` then composes with `monTypeEquivalenceMon.symm`, so the internal
   case is reached through Mathlib's owner rather than restated.
4. **Roles are copies, never equations.** `AddMag` and `MulMag` are `Cat.of AdditiveMagma`/`Cat.of
   MultiplicativeMagma` with proved equivalences to `MagmaCat`; the role label is carried by the
   object, and the separating example (`role_different_operations`, `2 + 3 ≠ 2 * 3`) shows that the
   two roles of one carrier are different operations, not a law relating them.
5. **The inverse is a property on monoids, structure on unital magmas.** `inverseOnMonoids` has host
   `Mon` and total `𝐆𝐫𝐩`; `inv_unique` is the mathematical content of fullness, and the existing
   `inverse : Classifier unital.total` (with `UnitalMagmaWithInv`) keeps `D3`'s counterexample.
6. **The two-operation category is the categorical pullback, and a ring is a point of it.**
   `twoOperations` is `Op_2(𝐒𝐞𝐭)` reindexed along `𝐌𝐚𝐠 ⟶ 𝐒𝐞𝐭`, i.e. the pullback of two magma
   structures over `𝐒𝐞𝐭`; `ringTwoOperations` places a ring's multiplicative magma and its additive
   operation on one carrier, and `ringTwoOperations_carrier` is `Rem. 12.4`'s agreement of the two
   legs at the level of sets.

## Obligation by obligation

| Obligation | State | Where |
| --- | --- | --- |
| `Alg_{E_1}(𝐒𝐞𝐭) ≃ 𝐌𝐨𝐧` | **landed** | `CategoryTheory/OneCat/Grounding.lean`: `e1Mul`, `IsAssociativeOp`, `associativeOps`, `elementOps`, `e1Stack`, `E1Alg`, `E1Alg.toMonCat`, `e1ToMonCat_faithful`/`_full`/`_essSurj`, `algE1EquivMonCat`, `algE1EquivMon` |
| the pseudomonoidal case with strong monoidal 1-morphisms | **not delivered** | see Remaining obligations 1 |
| role components `AddMag`, `MulMag` equivalent to `MagmaCat` | **landed** | `Algebra/Concrete/Magmas.lean`: `Role`, `roleCategory`, `AddMag`, `MulMag`, `addMagOf`, `mulMagOf`, `addMagEquivMagmaCat`, `mulMagEquivMagmaCat`, `AddMag.ofRing`, `MulMag.ofRing` |
| two-operation pullback over `𝐒𝐞𝐭`, rings by refinement | **landed at the classifier and object level** | `Grounding.lean`: `magmaForget`, `twoOperations`, `twoOperationsForget`, `opTwoOfFun`, `opTwoOfAdd`, `ringTwoOperations`, `ringTwoOperations_base`/`_carrier`/`_second`; the ring-to-two-operation *functor* is not built (Remaining obligations 2) |
| inverse classifier hosted on monoids; `𝐆𝐫𝐩 → 𝐌𝐨𝐧` fully faithful | **landed** | `Magmas.lean`: `inverseOnMonoids`, `inv_unique`, `map_inv_of_monoidHom`, `grpToMon_faithful`, `grpToMon_full`, `inverseOnMonoids_isProperty` |
| `GroundingTests.lean`: both equivalences elaborate; the negative test | **landed for the set case** | `Algebra/Concrete/GroundingTests.lean`: `groundMonCat`, `groundMonInternal`, `roleAdd`, `roleMul`, `inverseClassifier_property`, `grpForget_full`/`_faithful`, `identityInvolution_not_inverse`, `identityInvolution_not_group`, `inverse_unique_on_monoid` |

Both new modules are imported by `LeanCategories/All.lean`, added by explicit lines (the diff of
`All.lean` is those two lines only).

## Focused evidence

Recipe: `just test-file <module>` — `lake build +<module>` through the lakefile's
`relaxedAutoImplicit = false` and `weak.linter.mathlibStandardSet = true`, under a `timeout 60s`
bound, in `.scratch/wt005-t004` at this revision (toolchain `leanprover/lean4:v4.37.0-rc1`, Mathlib
`7b706cc67efa`). Dependency preparation: `scripts/cache-get.sh` linked the certified build store
(exit 0).

| Module | Result | Exit |
| --- | --- | --- |
| `Algebra/Concrete/Magmas.lean` | built, no warning of its own | 0 |
| `CategoryTheory/OneCat/Grounding.lean` | built, no warning of its own | 0 |
| `Algebra/Concrete/GroundingTests.lean` | built (6721 jobs), no warning of its own | 0 |

Red runs during this unit were iterations inside `Grounding.lean` (the `essSurj` comparison needed
`opTwoOfMul` as an `abbrev`, and the unit diagrams needed the carried multiplication to reduce);
their logs are the `build-timings/` records of the failing runs at this revision. No `sorry`, no
`native_decide`, no axiom, no linter suppression, no dependency or toolchain change.

### Axiom reports

`logs/axioms-probe.lean`, elaborated with `lake env lean -DrelaxedAutoImplicit=false`, exit 0. Every
central declaration reports exactly `[propext, Classical.choice, Quot.sound]`: `algE1EquivMonCat`,
`algE1EquivMon`, `E1Alg.toMonCat`, `e1AlgOfMonoid`, `e1ToMonCat_full`, `e1ToMonCat_faithful`,
`e1ToMonCat_essSurj`, `associativeOps`, `elementOps`, `e1Stack`, `twoOperations`,
`twoOperationsForget`, `ringTwoOperations`, `opTwoHomOfFun`, `opTwoHom_ext`,
`addMagEquivMagmaCat`, `mulMagEquivMagmaCat`, `inverseOnMonoids`, `inverseOnMonoids_isProperty`,
`grpToMon_full`, `grpToMon_faithful`, `groundMonInternal`. Subsets: `inv_unique` (none),
`map_inv_of_monoidHom`/`identityInvolution_not_inverse`/`identityInvolution_not_group` (`propext`),
`inverse_unique_on_monoid` (`Quot.sound`).

### Not run

`just test` (the whole-library gate) and a whole-`LeanCategories.All` elaboration: the task names no
whole-library gate, the acceptance is the focused elaboration of the modules above, and CI is the
gate's owner.

## Remaining obligations

1. **The pseudomonoidal case of `Ex. 11.3` is not delivered.** Mathlib has `F.Monoidal` as the
   strong-monoidal class but no pseudomonoid structure and no category of monoidal categories, so
   the comparison has to be built: pseudomonoid data in `Cat` (associator isomorphism, pentagon,
   unitors, triangle) against `Mathlib.CategoryTheory.Monoidal.Category`, with `F.Monoidal` as the
   1-morphism class and its `ε`/`μ` comparisons as data. This is the largest open piece of FR-005.
2. **The ring-to-two-operation functor is not built.** `ringTwoOperations` is the object-level
   refinement (with the forget equations); the functor `RingCat ⥤ twoOperations.total` and the
   iterated-refinement triangle (`U_+`, `U_×`, `Rem. 12.4`'s diamond) remain.
3. No independent non-author review has been obtained for this contribution; T004 stays unchecked
   and #30 open for it.
