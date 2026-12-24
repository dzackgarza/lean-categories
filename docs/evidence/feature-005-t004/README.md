# Feature 005 T004 — the algebraic grounding (`FR-005`)

Evidence for `specs/005-catalogue-foundation-and-release/tasks.md` T004 (lean-categories#30,
FR-005). This session's GitHub connector cannot comment on #30, so this file is the durable record
of the search, the decisions and the checks. **T004 is complete at
`f784ed84f492849985252b1ad127419ca307fe6f`**: fresh non-author review returned **aligned**
(issue comment **7408220931**), and owner-sdd run `c4bda62e` reached **delivered**. #30 and T005
remain open. The earlier review comment **7407669385** had accepted the mathematical implementation
and returned `tasks_appended` for two evidence defects; the repairs below were then re-reviewed.

## Request and starting revision

| Item | Value |
| --- | --- |
| Request | implement feature 005 **T004 only** from `main` at `8c29c7268fbef8e71d4fed7426a23fb8eaff7a0b` |
| Verified remote tip | `git ls-remote omm main` → `8c29c7268fbef8e71d4fed7426a23fb8eaff7a0b` (the local `main` was stale at `86bd5171`; fetched through the connector) |
| Worktree / branch | `.scratch/wt005-t004`, branch `wt005-t004`, created from that revision |
| Toolchain / Mathlib | `leanprover/lean4:v4.37.0-rc1` / `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (pinned; unchanged) |
| Pre-existing changes | none in the worktree at creation; the shared host checkout's dirty tree was not read for this change and not touched |
| Spec Kit run | `speckit-flow start feature-005-t004-issue-30` → owner-sdd run `c4bda62e`; `intake` → route `analyze`; `analyze` → `consistent`; `delivery-loop/2/execute:2` → **executed**; `delivery-loop/2/converge:2` → **converged**; then `delivery-loop/2/audit-if-converged/audit-contribution`: **blocked (dependency)** on a fresh non-author review |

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
| `rg -rli pseudomonoid` | Mathlib | no hits: no existing pseudomonoid declaration to reuse. `Pseudomonoid` and its equivalence are therefore declared in this unit; the tensor bifunctors and monoidal structure themselves remain Mathlib's |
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
7. **The categorical case uses the corrected ambient universe.** `catObject : ObjCat.{u+1, u}` is the
   explicit bundle of `Cat.{u,u}`: functors between `Type u`-categories live in `Type u` while the
   bundle itself has object type in `Type (u+1)`. `catArity : X ↦ (X × X, X)` is `catSquare`
   paired with the identity, giving `binaryOpsOnCat` by reindexing the arrow object; the unit
   classifier uses the constant terminal-category functor.
8. **The monoidal round trips use the actual structure equations.** `whiskerLeft_eq_tensorHom` and
   `whiskerRight_eq_tensorHom` recover the whiskerings from `tensorHom_def`. The monoidal-side
   equality is proved by nested structure elimination and `congr`, then `funext` with pointwise
   `HEq` on each field; it is not reduced to field recovery. The pseudomonoid-side equality uses
   `Pseudomonoid.ext` and an explicit tensor-functor comparison with product-morphism extensionality.

## Obligation by obligation

| Obligation | State | Where |
| --- | --- | --- |
| `Alg_{E_1}(𝐒𝐞𝐭) ≃ 𝐌𝐨𝐧` | **landed** | `CategoryTheory/OneCat/Grounding.lean`: `e1Mul`, `IsAssociativeOp`, `associativeOps`, `elementOps`, `e1Stack`, `E1Alg`, `E1Alg.toMonCat`, `e1ToMonCat_faithful`/`_full`/`_essSurj`, `algE1EquivMonCat`, `algE1EquivMon` |
| the pseudomonoidal case with strong monoidal 1-morphisms | **landed** | `CategoryTheory/OneCat/Pseudomonoid.lean`: `catObject`, `catSquare`, `catArity`, `binaryOpsOnCat`, `catPoint`, `catStar`, `unitObjectOnCat`; `Pseudomonoid.toMonoidal`, `ofMonoidal`, `Pseudomonoid.ext`, `monoidalCategory_ext`, `Pseudomonoid.ofMonoidal_toMonoidal`, `Pseudomonoid.toMonoidal_ofMonoidal`, `pseudomonoidEquivMonoidal`; `StrongMonoidalHom`, `strongMonoidalEpsIso`, `strongMonoidalMuIso`, their owner-field equations, `strongMonoidalId`, `strongMonoidalComp` |
| role components `AddMag`, `MulMag` equivalent to `MagmaCat` | **landed** | `Algebra/Concrete/Magmas.lean`: `Role`, `roleCategory`, `AddMag`, `MulMag`, `addMagOf`, `mulMagOf`, `addMagEquivMagmaCat`, `mulMagEquivMagmaCat`, `AddMag.ofRing`, `MulMag.ofRing` |
| two-operation pullback over `𝐒𝐞𝐭`, rings by refinement | **landed** | `Grounding.lean`: `twoOperations`, `twoOperationsForget`, `ringHomToMagma`, `ringForgetToMagma`, **`ringToTwoOperations : RingCat ⥤ ↥twoOperations.total`**, `ringRefinementTriangle_obj`/`_map`, `ringToTwoOperations_second_leg`, `ringRefinement_carrier`, `ringRefinementCarrier_map`; exact carrier agreement as in `Rem. 12.4` |
| inverse classifier hosted on monoids; `𝐆𝐫𝐩 → 𝐌𝐨𝐧` fully faithful | **landed** | `Magmas.lean`: `inverseOnMonoids`, `inv_unique`, `map_inv_of_monoidHom`, `grpToMon_faithful`, `grpToMon_full`, `inverseOnMonoids_isProperty` |
| `GroundingTests.lean`: both grounding equivalences elaborate; the negative test | **landed** | `Algebra/Concrete/GroundingTests.lean`: `groundMonCat`, `groundMonInternal`, `roleAdd`, `roleMul`, `inverseClassifier_property`, `grpForget_full`/`_faithful`, `identityInvolution_not_inverse`, `identityInvolution_not_group`, `inverse_unique_on_monoid`, `groundPseudomonoid`, `testStrongMonoidalMuIso`, `testStrongMonoidalEpsIso` |

The three new modules `Grounding`, `Pseudomonoid` and `GroundingTests` are imported by
`LeanCategories/All.lean`. The final increment adds exactly one further import line, for
`CategoryTheory.OneCat.Pseudomonoid`.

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
| `CategoryTheory/OneCat/Pseudomonoid.lean` | built (1812 jobs), no warning of its own | 0 |
| `Algebra/Concrete/GroundingTests.lean` | built (6724 jobs), no warning of its own | 0 |

The final `Pseudomonoid.lean` selector is
`+LeanCategories.CategoryTheory.OneCat.Pseudomonoid` and the acceptance selector is
`+LeanCategories.Algebra.Concrete.GroundingTests`, both under the same unchanged 60-second bound.
Earlier red/green iterations and their exact exits remain in `build-timings/` and `build-logs/`:
those include the `essSurj` repair (`opTwoOfMul` as an `abbrev`), the pair-level unitor repair
(`prodMap`), the corrected ambient `Category` height, and the structure-eta (`congr`) repair.
No `sorry`, no `native_decide`, no axiom, no linter suppression, no dependency or toolchain change,
and no whole-gate run. The only warnings in the final recipe logs are pre-existing ones from
`Foundation/Mathlib.lean` and `Magmas.lean`.

### Axiom reports

`archives/docs/evidence/feature-005-t004/logs/axioms-probe.lean`, with actual output `logs/axioms.txt`, elaborated with
`lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true`, **exit 0**.
The probe file has exactly **75 `#print axioms` commands**, and the output has **75 genuine
reports**, plus the seven-line import warning (82 lines total): 67 reports with a nonempty axiom
list and eight declarations using no axioms. No declaration uses `sorryAx`,
`Lean.ofReduceBool` or `Lean.trustCompiler`; every report uses only
`[propext, Classical.choice, Quot.sound]` or a subset of those three.

The set covers the central `E_1`, role and inverse declarations and the negative involution test,
`algE1EquivMonCat`/`algE1EquivMon`, and the test declarations `groundMonCat`, `groundMonInternal`,
`roleAdd`, `roleMul`, `inverseClassifier_property`, `grpForget_full` and `grpForget_faithful`.
It includes `identityInvolution_involutive` (no axioms), all ring refinement declarations
(`ringToTwoOperations`, `ringRefinementTriangle_obj` and `ringRefinementTriangle_map`,
`ringToTwoOperations_second_leg`, `ringRefinement_carrier`, `ringRefinementCarrier_map`), and the
full categorical block: `catObject`, `catSquare`, `catArity`, `binaryOpsOnCat`, `catStar`,
`unitObjectOnCat`, the three `prodMap` facts, `Pseudomonoid`/`toMonoidal`/`ofMonoidal`,
`Pseudomonoid.ext`, `monoidalCategory_ext`, both round trips, and
`pseudomonoidEquivMonoidal` (`[propext, Quot.sound]`). It also reports
`strongMonoidalEpsIso`, `strongMonoidalMuIso`, all four `_hom`/`_inv` owner-field equations,
`strongMonoidal_id` and `strongMonoidal_comp`, and the acceptance declarations
`groundPseudomonoid`, `testStrongMonoidalMuIso` and `testStrongMonoidalEpsIso`.

The archived output retains the original two names. The current declarations
and probe use `strongMonoidalId` and `strongMonoidalComp` to satisfy Mathlib's
`defsWithUnderscore` linter; their types and bodies are unchanged.

### Not run

`just test` (the whole-library gate) and a whole-`LeanCategories.All` elaboration: the task names no
whole-library gate, the acceptance is the focused elaboration of the modules above, and CI is the
gate's owner.

## Evidence repairs after review comment 7407669385

The fresh review accepted the mathematical content, including both pseudomonoidal round trips, and
found two assertions too weak and the reported axiom count inaccurate. This increment changes only
the two evidence assertions and the evidence files, not `Grounding.lean`, `Magmas.lean` or
`Pseudomonoid.lean`:

* `GroundingTests.groundMonCat_nat_mul` no longer proves a vacuous reflexive arithmetic identity. It
  evaluates the **actual transported operation**
  `opTwoMul (e1AlgOfMonoid (MonCat.of ℕ)).op (prodPair a b)` and compares it with `a * b` evaluated
  by the identity morphism of `groundMonCat.functor.obj (e1AlgOfMonoid (MonCat.of ℕ))`. Its proof is
  `opTwoOfMul_mul`; substituting a different reconstructed operation makes the equality false.
* `GroundingTests.role_different_operations` evaluates the sum of
  `Multiplicative.ofAdd 2` and `Multiplicative.ofAdd 3` **on `(AddMag.ofRing ...).toMagma`** versus
  the product of `2` and `3` **on `(MulMag.ofRing ...).toMagma`**, preserving the nontrivial
  `2 + 3 ≠ 2 * 3` example through the two owned operations.
* The probe adds `GroundingTests.groundMonCat`, `roleAdd`, `roleMul`,
  `inverseClassifier_property`, `grpForget_full`, `grpForget_faithful` and
  `identityInvolution_involutive`, restoring exactly 75 genuine reports.

`just test-file LeanCategories/Algebra/Concrete/GroundingTests.lean` is green again: exit 0, 6724
jobs, 0.650 s, with `build-timings/3bf2cd62c427-20261204T094509.139287377Z.*` as its durable log
and timing record. The regenerated axiom probe also exits 0 with 75 reports and no nonstandard
axioms.

## The three published increments and the final complete candidate

* `3418405c69dd76763199520c437c3a5a3fe42af6`: the set-level `E_1` grounding, role components,
  inverse classifier and the negative involution test.
* `64e4655e2db50371261a8f5edc9df07faeee2470`: the ring-to-two-operation functor and the
  refinement-triangle/carrier facts.
* `128002607fcd076eb25fcc7850a82940ba1175f0`: the categorical `E_1` classifiers for `𝐂𝐚𝐭`,
  pseudomonoid data with both constructions, **both round trips**, and
  `pseudomonoidEquivMonoidal`, together with the actual `F.Monoidal` comparison 2-cells and
  identity/composition closure, and the complete acceptance and axiom evidence.

## Remaining obligations

No mathematical obligation selected for this implementation remains open: both grounding
equivalences, the categorical pullback at `𝐂𝐚𝐭`, the role equivalences, the inverse classifier,
the ring refinement and the negative involution test are proved and focused-green. The remaining
owner-level obligations are:
1. **Review and delivery are complete.** Comment 7408220931 returned **aligned** for all evidence
   repairs at `f784ed84…`; owner-sdd run `c4bda62e` is **completed / delivered**. T004 is checked,
   #30 and T005 remain open.
2. `just test` and a whole-`LeanCategories.All` elaboration have not been run: the assignment
   required focused elaboration and no full gate, and CI owns the gate.
3. T005 is the next fresh unit in its own new run and worktree; #30 stays open.
