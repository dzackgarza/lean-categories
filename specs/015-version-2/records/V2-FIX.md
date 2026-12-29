# Milestone v2.20: Use addition, multiplication and powers of ordinals as functors
Deliverable: Ordinal arithmetic exposes the variance of the two arguments with the correct order hypotheses.
Inspect: Read the functor signatures and compare the examples in `OrdinalArithmeticFunctors.lean` and `OrdinalPowerFunctor.lean` with the two variable order laws.
Acceptance: just test-push

**Corrections to published declarations**

ordinals, annihilators, flat modules, finite free modules and modules with chosen generators or bases are published with statements that hold in their natural generality, each with a theorem that compares the corrected declaration with the earlier one.

Open `LeanCategories/Modules/PublishedCorrectionsTests.lean`; it contains one named example per corrected declaration, including the ring of 2×2 integer matrices and the ℤ-module ℚ; run `just test-file LeanCategories/Modules/PublishedCorrectionsTests.lean`, whose last line starts with `Build completed successfully`.

Run `just test-push` for this check.

These tasks correct declarations that are already public. The rules are the same in every task.

- A corrected declaration keeps its registry identifier when its mathematical meaning is unchanged. When the meaning changes, the corrected object gets the identifier, and the earlier object is published under a name that says what it is.
- No compatibility alias stays behind a rename. All uses in this repository are changed in the same commit.
- Every hypothesis in a statement has a reason in its documentation comment. A hypothesis that is only convenient for one proof is removed.
- Tests are examples in `LeanCategories/Modules/PublishedCorrectionsTests.lean`, or in the file that the task names. A task appends its examples; it does not change the examples of another task.

Two further defects were corrected in version 1 and need no correction here. Modules with chosen generators, bases or coordinates were declared over commutative rings only; [feature 011 T023](../../011-rankings-and-frames/tasks.md) declares them over every ring, and T19007 adds examples. The second is in the enumerated sets: `EnumeratedSetCat.realizedPositions` and `EnumeratedSetCat.nthMap` in `LeanCategories/Foundation/Sets.lean` used `Encodable.decode`, which can return a value at a number that is not the code of that value. [Feature 011 T001](../../011-rankings-and-frames/tasks.md) replaces it by `Encodable.decode₂` and proves both inverse laws.

## T19014: Define addition and multiplication of ordinals as functors
Role: formalization
Agent: open-high
Budget: 0.5h
Prerequisites: none
Paths: LeanCategories/Foundation/OrdinalArithmeticFunctors.lean
Requirements: none
Catalogue items: 068.addition, 068.multiplication
Proves: addition and multiplication of ordinals are functors of two variables

### Write
If `α ≤ α'` and `β ≤ β'` are ordinals, then `α + β ≤ α' + β'` and `α * β ≤ α' * β'`. So addition and multiplication are functors of two variables on the category of ordinals with the relations `≤` as arrows. They are not strictly monotone in the left variable: `0 + ω = 1 + ω` and `1 * ω = 2 * ω`.

The published comment on ordinals denies these functors; T19001 corrects it and refers to this file.

The text of the file, the hints and the check are in [units/T19014.md](units/T19014.md). `LeanCategories/All.lean` does not change.

### Accept
- `just test-file LeanCategories/Foundation/OrdinalArithmeticFunctors.lean`: first line `test-file: LeanCategories.Foundation.OrdinalArithmeticFunctors (LEAN_TEST_TIMEOUT=60s)`, last line starts with `Build completed successfully`.
- `just test-file .tmp/T19014Check.lean` with the check file of the record exits with status 0 and prints no line with the word `error`.
- `just test-commit` exits with status 0.

## T19015: Define the power of ordinals as a functor
Role: formalization
Agent: open-high
Budget: 0.5h
Prerequisites: none
Paths: LeanCategories/Foundation/OrdinalPowerFunctors.lean
Requirements: none
Catalogue items: 068.exponentiation
Proves: the power of ordinals is a functor of the base, and of both variables for a base of at least 1

### Write
For a fixed exponent the power `α ^ β` is monotone in `α`. For `1 ≤ α` it is monotone in `β`, so it is a functor of two variables on the pairs with `1 ≤ α`. For `α = 0` it is not monotone in `β`, because `0 ^ 0 = 1` and `0 ^ 1 = 0`.

The last theorem shows that the hypothesis `1 ≤ α` cannot be removed.

The text of the file, the hints and the check are in [units/T19015.md](units/T19015.md). `LeanCategories/All.lean` does not change.

### Accept
- `just test-file LeanCategories/Foundation/OrdinalPowerFunctors.lean`: first line `test-file: LeanCategories.Foundation.OrdinalPowerFunctors (LEAN_TEST_TIMEOUT=60s)`, last line starts with `Build completed successfully`.
- `just test-file .tmp/T19015Check.lean` with the check file of the record exits with status 0 and prints no line with the word `error`.
- `just test-commit` exits with status 0.

## T19001: Correct the comment on the arithmetic of ordinals
Role: formalization
Agent: weaker
Budget: 1h
Prerequisites: T19014, T19015
Paths: LeanCategories/Catalogue/Semantics/Foundation/Ordinals.lean, LeanCategories/Foundation/OrdinalArithmeticFunctorsTests.lean, LeanCategories/All.lean
Requirements: none
Catalogue items: 068.addition, 068.multiplication, 068.exponentiation
Proves: addition and multiplication of ordinals are functors in both variables

### Write
The module comment of `LeanCategories/Catalogue/Semantics/Foundation/Ordinals.lean` (lines 22 and 23) says that ordinal arithmetic "does not preserve both order variables as a bifunctor". This is false for addition and multiplication: T19014 defines the two functors `addFunctor` and `mulFunctor`. What fails is strict monotonicity in the left variable (`0 + ω = 1 + ω`, `1 * ω = 2 * ω`), and this does not matter for a category whose arrows are the relations `≤`. T19015 defines the functors of the power and proves that `0 ^ β` is not monotone in `β`.

1. Replace the sentence in the module comment by: "Addition and multiplication are monotone in both variables, hence functors of two variables on this category (`LeanCategories/Foundation/OrdinalArithmeticFunctors.lean`). The power `α ^ β` is monotone in `α`, and in `β` when `1 ≤ α`; it is not monotone in `β` at `α = 0`, since `0 ^ 0 = 1` and `0 ^ 1 = 0` (`LeanCategories/Foundation/OrdinalPowerFunctors.lean`)."
2. Create `LeanCategories/Foundation/OrdinalArithmeticFunctorsTests.lean`, which imports both files, with the examples `(addFunctor.obj 2).obj 3 = 5`, `(mulFunctor.obj 2).obj 3 = 6`, `(powBaseFunctor 2).obj 3 = 9`, `(0 : Ordinal) + Ordinal.omega0 = 1 + Ordinal.omega0`, and `¬ (0 : Ordinal) ^ (0 : Ordinal) ≤ 0 ^ (1 : Ordinal)`.
3. Import the two files and the tests in `LeanCategories/All.lean`.

### Accept
- `git grep -n "does not preserve both order variables" -- '*.lean'` prints nothing.
- `just test-file LeanCategories/Foundation/OrdinalArithmeticFunctorsTests.lean`: first line `test-file: LeanCategories.Foundation.OrdinalArithmeticFunctorsTests (LEAN_TEST_TIMEOUT=60s)`, last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

# Milestone v2.250: Compute two-sided annihilators and recognize flat left modules
Deliverable: A module over a noncommutative ring has a two-sided annihilator. Flatness uses the specified left action and remains well typed under the registered changes of rings.
Inspect: Compare the annihilator and flatness examples in `LeanCategories/Modules/PublishedCorrectionsTests.lean` with their hypotheses over a noncommutative ring.
Acceptance: just test-push

## T19016: Define the annihilator of a module as a two-sided ideal
Role: formalization
Agent: open-high
Budget: 0.5h
Prerequisites: none
Paths: LeanCategories/Modules/Annihilator.lean
Requirements: none
Catalogue items: 025.annihilator, 047.annihilator
Proves: a module over any ring has a two-sided annihilator, invariant under isomorphism

### Write
Let `R` be a ring and `M` a left `R`-module. The elements of `R` that kill `M` form a two-sided ideal: if `r` kills `M`, then `s * r` and `r * s` kill `M`. Isomorphic modules have the same ideal, so it is a functor from the modules and their isomorphisms to the discrete category of two-sided ideals. Forgetting that the ideal is two-sided gives the present `annihilatorFunctor`.

For a ring that is not commutative the present functor returns a left ideal only.

The text of the file, the hints and the check are in [units/T19016.md](units/T19016.md). `LeanCategories/All.lean` does not change.

### Accept
- `just test-file LeanCategories/Modules/Annihilator.lean`: first line `test-file: LeanCategories.Modules.Annihilator (LEAN_TEST_TIMEOUT=60s)`, last line starts with `Build completed successfully`.
- `just test-file .tmp/T19016Check.lean` with the check file of the record exits with status 0 and prints no line with the word `error`.
- `just test-commit` exits with status 0.

## T19002: Publish the annihilator as a two-sided ideal
Role: formalization
Agent: weaker
Budget: 2h
Prerequisites: T19016
Paths: LeanCategories/Catalogue/Semantics/Modules/Operations.lean, LeanCategories/Modules/PublishedCorrectionsTests.lean
Requirements: none
Catalogue items: 025.annihilator, 047.annihilator
Proves: a module over any ring has a two-sided annihilator, invariant under isomorphism

### Write
`annihilatorFunctor` in `LeanCategories/Modules/Annihilator.lean` (line 28) has the target `Discrete (Ideal R)` for an arbitrary ring `R`. In Mathlib `Ideal R` is the type of left ideals. The annihilator of a left module is a two-sided ideal: if `r` kills `M`, then `s * r` and `r * s` kill `M`. For a noncommutative ring the present target loses this fact.

T19016 defines `twoSidedAnnihilatorFunctor (R) : Core (ModuleCat R) ⥤ Discrete (TwoSidedIdeal R)` in `LeanCategories/Modules/Annihilator.lean`, with the membership theorem `mem_twoSidedAnnihilatorFunctor` and the comparison `twoSidedAnnihilatorCompAsIdeal` with `annihilatorFunctor`. This task publishes it in the catalogue.

1. In `LeanCategories/Catalogue/Semantics/Modules/Operations.lean` add the category identifier `cat.two_sided_ideals_r` (Lean name `twoSidedIdeals`), the functor identifier `fun.modules.two_sided_annihilator` (Lean name `modulesTwoSidedAnnihilator`), the category `twoSidedIdealsCategory (R : RingCat.{u}) : ObjCat.{u, u} := Cat.of (Discrete (TwoSidedIdeal R))`, and their realizations and registry entries, written in the same way as `ideals`, `idealsCategory`, `modulesAnnihilator` and `annihilatorDeclaration` in that file. Existing identifiers do not change.
2. Create `LeanCategories/Modules/PublishedCorrectionsTests.lean` with a section `Annihilator`: for `R = Matrix (Fin 2) (Fin 2) ℤ` and `M = ModuleCat.of R R`, the element `0` is in the annihilator and `1` is not; and for `R = ℤ`, `M = ModuleCat.of ℤ (ZMod 4)`, the element `4` is in the annihilator and `2` is not.

### Accept
- `just test-file LeanCategories/Modules/PublishedCorrectionsTests.lean`: first line `test-file: LeanCategories.Modules.PublishedCorrectionsTests (LEAN_TEST_TIMEOUT=60s)`, last line starts with `Build completed successfully`.
- `git grep -c "cat.two_sided_ideals_r" -- LeanCategories/Catalogue/Semantics/Modules/Operations.lean` prints a count of at least 1.
- `just test-commit` exits with status 0.

## T19003: Define flat left modules over an arbitrary ring
Role: formalization
Agent: frontier
Budget: 4h
Prerequisites: T19002
Paths: LeanCategories/Modules/Flat.lean, LeanCategories/Modules/PublishedCorrectionsTests.lean
Requirements: none
Catalogue items: 025.is-flat
Proves: flatness is a property of modules over every ring

### Write
Mathlib defines `Module.Flat R M` for a commutative semiring `R` only. A left module `M` over any ring `R` is flat if `− ⊗_R M` preserves injective maps of right modules. By the equational criterion this is equivalent to the following condition, which needs no tensor product and is the definition here: every relation `∑ i, f i • x i = 0` with `f i ∈ R` and `x i ∈ M` comes from relations in `R`.

Create `LeanCategories/Modules/Flat.lean` with import `Mathlib.RingTheory.Flat.EquationalCriterion`, in the namespace `LeanCategories.Modules`:

```lean
/-- A left module over any ring is flat when every linear relation between its elements follows
from linear relations in the ring. -/
def IsFlat (R : Type u) [Ring R] (M : Type w) [AddCommGroup M] [Module R M] : Prop :=
  ∀ (l : ℕ) (f : Fin l → R) (x : Fin l → M), ∑ i, f i • x i = 0 →
    ∃ (k : ℕ) (a : Fin l → Fin k → R) (y : Fin k → M),
      (∀ i, x i = ∑ j, a i j • y j) ∧ ∀ j, ∑ i, f i * a i j = 0

/-- Commutativity is needed only because `Module.Flat` is defined for commutative rings. -/
theorem isFlat_iff_flat (R : Type u) [CommRing R] (M : Type w) [AddCommGroup M] [Module R M] :
    IsFlat R M ↔ Module.Flat R M

theorem IsFlat.of_linearEquiv {R : Type u} [Ring R] {M : Type w} {N : Type v}
    [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (e : M ≃ₗ[R] N) (h : IsFlat R M) : IsFlat R N

/-- Free modules over any ring are flat. -/
theorem IsFlat.of_free (R : Type u) [Ring R] (M : Type w) [AddCommGroup M] [Module R M]
    [Module.Free R M] : IsFlat R M

theorem not_isFlat_zmod_two : ¬ IsFlat ℤ (ZMod 2)
```

Proofs. `isFlat_iff_flat` is `Module.Flat.iff_forall_isTrivialRelation` after unfolding `Module.IsTrivialRelation`. For `of_linearEquiv` apply `e.symm` to the elements `x i` and `e` to the elements `y j`. For `of_free` take the basis `b = Module.Free.chooseBasis R M` and the finite union `T` of the supports of the vectors `b.repr (x i)`; number `T` by `Fin k`, let `y j` be the corresponding basis vectors and `a i j` the coordinates; then `∑ i, f i * a i j` is the coordinate of `∑ i, f i • x i = 0` at the `j`-th basis vector. For `ℤ/2` take `l = 1`, `f 0 = 2`, `x 0 = 1`: the equations `2 * a 0 j = 0` in `ℤ` force `a 0 j = 0`, so `x 0 = 0`, which is false.

Append to `LeanCategories/Modules/PublishedCorrectionsTests.lean` a section `Flat` with the examples: `IsFlat (Matrix (Fin 2) (Fin 2) ℤ) (Matrix (Fin 2) (Fin 2) ℤ)`, `IsFlat ℤ ℚ` (through `isFlat_iff_flat` and `IsLocalization.flat ℚ (nonZeroDivisors ℤ)`, with the test import `Mathlib.RingTheory.Flat.Localization`), and `¬ IsFlat ℤ (ZMod 2)`.

### Accept
- `just test-file LeanCategories/Modules/Flat.lean`: last line starts with `Build completed successfully`.
- `just test-file LeanCategories/Modules/PublishedCorrectionsTests.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

## T19004: Extend the categories of flat and faithfully flat modules to all rings
Role: formalization
Agent: frontier
Budget: 4h
Prerequisites: T19003
Paths: LeanCategories/Modules/Flat.lean, LeanCategories/Modules/Mathlib.lean, LeanCategories/Modules/PublishedCorrectionsTests.lean
Requirements: none
Catalogue items: 025.is-flat
Proves: the full subcategories of flat modules exist over every ring

### Write
`FlatModuleCat` and `FaithfullyFlatModuleCat` in `LeanCategories/Modules/Mathlib.lean` (lines 115 and 122) and their inclusions `flatInclusion` and `faithfullyFlatInclusion` (lines 188 and 193) take a commutative ring. Every other category in that file takes `R : RingCat.{u}`.

1. Add to `LeanCategories/Modules/Flat.lean` (new import `Mathlib.RingTheory.Flat.FaithfullyFlat.Basic`):

```lean
/-- A flat left module `M` is faithfully flat when `𝔪 M ≠ M` for every maximal right ideal `𝔪`.
Right ideals are the submodules of `R` over the opposite ring; `𝔪 M` is the additive subgroup
generated by the products, because it need not be a left submodule. -/
def IsFaithfullyFlat (R : Type u) [Ring R] (M : Type w) [AddCommGroup M] [Module R M] : Prop :=
  IsFlat R M ∧ ∀ 𝔪 : Submodule Rᵐᵒᵖ R, IsCoatom 𝔪 →
    AddSubgroup.closure {z : M | ∃ r ∈ 𝔪, ∃ m : M, z = r • m} ≠ ⊤

theorem isFaithfullyFlat_iff_faithfullyFlat (R : Type u) [CommRing R] (M : Type w)
    [AddCommGroup M] [Module R M] : IsFaithfullyFlat R M ↔ Module.FaithfullyFlat R M
```

The comparison uses `Module.faithfullyFlat_iff` (generated by `mk_iff` in `Mathlib/RingTheory/Flat/FaithfullyFlat/Basic.lean`), the bijection between submodules of `R` over `Rᵐᵒᵖ` and over `R` for commutative `R`, and the fact that for an ideal `𝔪` the subgroup above is the carrier of `𝔪 • (⊤ : Submodule R M)`.
2. In `LeanCategories/Modules/Mathlib.lean` import `LeanCategories.Modules.Flat` and change the four declarations to `R : RingCat.{u}`, with the predicates `fun M : ModuleCat.{w} R => LeanCategories.Modules.IsFlat R M` and `fun M : ModuleCat.{w} R => LeanCategories.Modules.IsFaithfullyFlat R M`. `LeanCategories/Modules/Flat.lean` does not import `LeanCategories/Modules/Mathlib.lean`. The four declarations have no other use in the repository; `git grep -nE "FlatModuleCat|flatInclusion|faithfullyFlatInclusion" -- '*.lean'` lists only `LeanCategories/Modules/Mathlib.lean`.
3. Append examples to the section `Flat` of the test file: `IsFaithfullyFlat ℤ ℤ`; `¬ IsFaithfullyFlat ℤ ℚ`, because `2ℚ = ℚ`; and an object `(⟨ModuleCat.of ℤ ℚ, _⟩ : FlatModuleCat (RingCat.of ℤ))`.

### Accept
- `git grep -nE "FlatModuleCat \(R : CommRingCat|latInclusion \(R : CommRingCat" -- '*.lean'` prints nothing.
- `just test-file LeanCategories/Modules/PublishedCorrectionsTests.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

# Milestone v2.251: Distinguish finite freeness from a chosen basis or generating family
Deliverable: A user can ask for a finite free module, retain a particular basis or generating family, and vary the index set without losing that choice.
Inspect: Check the examples in `LeanCategories/Modules/PublishedCorrectionsTests.lean` and the forgetful maps out of the varying-index category.
Acceptance: just test-push

## T19005: Rename the finite-rank predicate to finite free and state its characterizations
Role: formalization
Agent: weaker
Budget: 4h
Prerequisites: T19004
Paths: LeanCategories/Modules/Mathlib.lean, LeanCategories/Modules/TruncatedResolutions.lean, LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean, LeanCategories/Catalogue/Semantics/Modules/Catalogue.lean, LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/Expressions.lean, LeanCategories/Modules/PublishedCorrectionsTests.lean
Requirements: none
Catalogue items: 059.finite-free
Proves: a finite free module is a module with a finite basis, and finite rank is a different property

### Write
`IsFiniteRank` in `LeanCategories/Modules/Mathlib.lean` (line 222) says: `M` is free and the index of the basis chosen by Mathlib is finite. This describes finite free modules, but the name describes another property: the ℤ-module `ℚ` has rank 1 and is neither free nor finitely generated. The definition also refers to a chosen basis, which is not part of the property. The statement of the rename is fixed in [059-finite-rank-modules-A01](../../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a01).

1. In `LeanCategories/Modules/Mathlib.lean` replace the definition by

```lean
/-- Finite free modules: free and finitely generated. Equivalently, there is a basis indexed by
some `Fin n`. This is not "finite rank": the ℤ-module ℚ has rank 1 and is not free. -/
def IsFiniteFree (R : RingCat.{u}) (M : ModuleCat.{w} R) : Prop :=
  Module.Free R M ∧ Module.Finite R M

/-- The number `n` is determined by `M` when `R` has the invariant basis number property. Over the
zero ring every `n` occurs. -/
theorem isFiniteFree_iff_exists_basis (R : RingCat.{u}) (M : ModuleCat.{w} R) :
    IsFiniteFree R M ↔
      ∃ (n : ℕ) (b : Fin n → M), LinearIndependent R b ∧ Submodule.span R (Set.range b) = ⊤

/-- For a free module, every basis index is finite when `R` is nontrivial and `M` is finite. -/
theorem IsFiniteFree.finite_index (R : RingCat.{u}) [Nontrivial R] {M : ModuleCat.{w} R}
    (h : IsFiniteFree R M) {ι : Type*} (b : Module.Basis ι R M) : Finite ι
```

For the first theorem from left to right, use `Module.Free.chooseBasis` and `Module.Finite.finite_basis` if `R` is nontrivial, and the empty basis if `R` is trivial. From right to left form the basis with `Module.Basis.mk` and use `Module.Free.of_basis` and `Module.Finite.of_basis`. The basis is written as a linearly independent spanning family, because the declaration audit refuses a type that contains `Nonempty`.
2. Rename, with no alias: `FiniteRankModuleCat` to `FiniteFreeModuleCat`; `finiteRank` to `finiteFree`; `FiniteRankModules` to `FiniteFreeModules`; `Coord.toFiniteRankModuleCat` to `Coord.toFiniteFreeModuleCat`; `finiteRankRealization` to `finiteFreeRealization`; `finiteRankModulesRealization` to `finiteFreeModulesRealization`; the Lean names `modulesFiniteRank` and `finiteRankModules` of registry identifiers to `modulesFiniteFree` and `finiteFreeModules`. The identifier strings themselves, for example `cat.finiterankmodules`, are public addresses and stay as they are; the documentation of each says "finite free modules".
3. Correct the comments in `LeanCategories/Modules/Mathlib.lean` (line 38) and `LeanCategories/Modules/TruncatedResolutions.lean` (before `toFiniteFreeModuleCat`) to "free with a finite basis" and "A coordinatized module with a finite index is finite free".
4. Append a section `FiniteFree` to the test file: `IsFiniteFree (RingCat.of ℤ) (ModuleCat.of ℤ (Fin 2 → ℤ))`; `¬ IsFiniteFree (RingCat.of ℤ) (ModuleCat.of ℤ ℚ)`; `Module.rank ℤ ℚ = 1` (Mathlib `IsLocalization.rank_eq` of `Mathlib.LinearAlgebra.Dimension.Localization` compares it with `Module.rank ℚ ℚ`, which is 1 by `Module.rank_self`); `¬ IsFiniteFree (RingCat.of ℤ) (ModuleCat.of ℤ (ZMod 2))`.

### Accept
- `git grep -nwE "IsFiniteRank|FiniteRankModuleCat|finiteRank|FiniteRankModules|toFiniteRankModuleCat|modulesFiniteRank|finiteRankModules|finiteRankRealization|finiteRankModulesRealization" -- '*.lean'` prints nothing.
- `just test-file LeanCategories/Modules/PublishedCorrectionsTests.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

## T19006: Keep one category of finite free modules
Role: formalization
Agent: weaker
Budget: 2h
Prerequisites: T19005
Paths: LeanCategories/Homological/FiniteFreeResolution.lean, LeanCategories/Modules/PublishedCorrectionsTests.lean
Requirements: none
Catalogue items: 059.finite-free
Proves: finite free resolutions use the published category of finite free modules

### Write
`LeanCategories/Homological/FiniteFreeResolution.lean` (lines 26–34) defines a second category of finite free modules: `isFiniteFreeModule`, `FiniteFreeModuleCat` and `finiteFreeModuleInclusion`. Delete `isFiniteFreeModule` and `FiniteFreeModuleCat` there, import `LeanCategories.Modules.Mathlib`, and use `LeanCategories.Modules.Mathlib.FiniteFreeModuleCat (RingCat.of R)` in their place. Keep `finiteFreeModuleInclusion` with the statement

```lean
/-- Inclusion of finite free modules into all modules. -/
def finiteFreeModuleInclusion (R : Type u) [Ring R] :
    LeanCategories.Modules.Mathlib.FiniteFreeModuleCat.{u, u} (RingCat.of R) ⥤ ModuleCat.{u} R :=
  ObjectProperty.ι (C := ModuleCat.{u} R) (LeanCategories.Modules.Mathlib.IsFiniteFree (RingCat.of R))
```

The structure `FiniteFreeCover`, the function `finiteFreeCover` and all theorems of the file keep their names and statements; only the type of the finite free source changes. The membership proofs stay pairs `⟨inferInstance, inferInstance⟩`, because the predicate is again the conjunction of `Module.Free` and `Module.Finite`. No other file mentions the deleted declarations.

Append to the section `FiniteFree` of the test file an example that the source of `LeanCategories.Homological.finiteFreeCover ℤ (ModuleCat.of ℤ (ZMod 2))` is an object of `LeanCategories.Modules.Mathlib.FiniteFreeModuleCat (RingCat.of ℤ)`. Use the namespace that `FiniteFreeResolution.lean` opens.

### Accept
- `git grep -nw "isFiniteFreeModule" -- '*.lean'` prints nothing.
- `git grep -nE "abbrev FiniteFreeModuleCat" -- '*.lean'` prints exactly one line, in `LeanCategories/Modules/Mathlib.lean`.
- `just test-file LeanCategories/Homological/FiniteFreeResolution.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

## T19007: State chosen generators, bases and coordinates over a ring of matrices
Role: formalization
Agent: weaker
Budget: 2h
Prerequisites: T19005
Paths: LeanCategories/Modules/PublishedCorrectionsTests.lean
Requirements: none
Catalogue items: 051.from-generators, 053.from-basis, 055.composition
Proves: chosen generators and chosen bases do not need a commutative ring

### Write
[Feature 011 T023](../../011-rankings-and-frames/tasks.md) declares `StandardFreeModule`, `FreeCover`, `BasedModule` and `Coord` over an arbitrary ring, with left modules. Its tests state that the categories exist. This task adds objects, a map and a composite over a ring that is not commutative.

Append a section `ChosenBases` to the test file, with `A := Matrix (Fin 2) (Fin 2) ℤ`.

1. An object of `BasedModule A (Fin 3)` whose augmentation is the identity of `StandardFreeModule A (Fin 3)`, its image under `Coord.fromBasedModule`, its image under `basedModuleToFreeCover`, and the statement that `(BasedModule.forget A (Fin 3)).obj` of it is `StandardFreeModule A (Fin 3)`, by `rfl`.
2. Let `a := !![0, 1; 0, 0]` and `b := !![0, 0; 1, 0]` in `A`. A linear map from the left module `A` to itself is right multiplication by an element. Let `f` be right multiplication by `a` and `g` right multiplication by `b`, as morphisms of `Coord A (Fin 1)` from the object `Y` to itself. The module of `Y` is `A`, and its chosen basis is 1: `Y := Coord.ofIso A (Fin 1) e.toModuleIso` with `e := (Finsupp.linearEquivFunOnFinite A A (Fin 1)).trans (LinearEquiv.funUnique (Fin 1) A A)`. The maps are `LinearMap.toSpanSingleton A A a` and `LinearMap.toSpanSingleton A A b`. State that `f ≫ g` sends 1 to `a * b = !![1, 0; 0, 0]` and that `g ≫ f` sends 1 to `b * a = !![0, 0; 0, 1]`. The matrix of a composite is the product in the order in which the maps are applied, and the order matters because `A` is not commutative.

### Accept
- `just test-file LeanCategories/Modules/PublishedCorrectionsTests.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

## T19008: Define the categories of generated and based modules with varying index set
Role: formalization
Agent: frontier
Budget: 4h
Prerequisites: T19007
Paths: LeanCategories/Modules/VaryingIndex.lean, LeanCategories/Modules/PublishedCorrectionsTests.lean
Requirements: none
Catalogue items: 051.forget-to-modules, 051.forget-to-index, 053.forget-to-modules, 053.forget-to-index, 053.to-free-cover, 055.from-based
Proves: the index set of a chosen family is part of the object, not a parameter of the category

### Write
`FreeCover R I`, `BasedModule R I` and `Coord R I` fix the index set `I`, so two modules with bases indexed by different sets lie in different categories, and there is no map from `ℤ²` with its basis to `ℤ³` with its basis. Create `LeanCategories/Modules/VaryingIndex.lean` (import `LeanCategories.Modules.TruncatedResolutions`, namespace `LeanCategories.Modules`), in a `noncomputable section`, with `open CategoryTheory`, `variable (R : Type u) [Ring R]` and index sets in `Type v`.

```lean
/-- A module with a chosen generating family indexed by some set. -/
structure GeneratedModule where
  index : Type v
  cover : FreeCover R index

/-- A map of generated modules: a map `σ` of index sets and a linear map `f` with
`f (a s) = b (σ s)`. -/
@[ext] structure GeneratedModule.Hom (X Y : GeneratedModule.{u, v} R) where
  indexMap : X.index → Y.index
  linear : X.cover.obj.right ⟶ Y.cover.obj.right
  comm : X.cover.obj.hom ≫ linear =
    ModuleCat.ofHom (Finsupp.lmapDomain R R indexMap) ≫ Y.cover.obj.hom

/-- A module with a chosen basis indexed by some set; maps send basis vectors to basis vectors. -/
structure FramedModule where
  index : Type v
  based : BasedModule R index

@[ext] structure FramedModule.Hom (X Y : FramedModule.{u, v} R) where
  indexMap : X.index → Y.index
  linear : X.based.obj.right ⟶ Y.based.obj.right
  comm : X.based.obj.hom ≫ linear =
    ModuleCat.ofHom (Finsupp.lmapDomain R R indexMap) ≫ Y.based.obj.hom

/-- The same objects as `FramedModule`, with all linear maps. -/
structure CoordinatizedModule where
  framed : FramedModule.{u, v} R
```

Write `Category` instances for the three structures. The identity has `indexMap = id` and uses `Finsupp.lmapDomain_id`; composition uses `Finsupp.lmapDomain_comp`. The morphisms of `CoordinatizedModule` are the arrows of `ModuleCat.{max u v} R` between the underlying modules. Then write the functors

```lean
def GeneratedModule.forget : GeneratedModule.{u, v} R ⥤ ModuleCat.{max u v} R
def GeneratedModule.indexSet : GeneratedModule.{u, v} R ⥤ Type v
def FramedModule.forget : FramedModule.{u, v} R ⥤ ModuleCat.{max u v} R
def FramedModule.indexSet : FramedModule.{u, v} R ⥤ Type v
def FramedModule.toGeneratedModule : FramedModule.{u, v} R ⥤ GeneratedModule.{u, v} R
def FramedModule.toCoordinatizedModule : FramedModule.{u, v} R ⥤ CoordinatizedModule.{u, v} R
def CoordinatizedModule.forget : CoordinatizedModule.{u, v} R ⥤ ModuleCat.{max u v} R
def FramedModule.ofFixedIndex (I : Type v) : BasedModule R I ⥤ FramedModule.{u, v} R
```

and the theorems

```lean
/-- A map of generated modules is determined by its map of index sets. -/
theorem GeneratedModule.hom_ext_index {X Y : GeneratedModule.{u, v} R} {f g : X ⟶ Y}
    (h : f.indexMap = g.indexMap) : f = g
/-- Between based modules every map of index sets extends to a unique linear map. -/
theorem FramedModule.indexSet_bijective (X Y : FramedModule.{u, v} R) :
    Function.Bijective (fun f : X ⟶ Y => f.indexMap)
theorem FramedModule.toGeneratedModule_comp_forget :
    FramedModule.toGeneratedModule R ⋙ GeneratedModule.forget R = FramedModule.forget R := rfl
theorem FramedModule.toCoordinatizedModule_comp_forget :
    FramedModule.toCoordinatizedModule R ⋙ CoordinatizedModule.forget R = FramedModule.forget R := rfl
instance : (CoordinatizedModule.forget.{u, v} R).Full
instance : (CoordinatizedModule.forget.{u, v} R).Faithful
```

`hom_ext_index` holds because the augmentation of a generated module is an epimorphism. For the second theorem the inverse sends `σ` to the composite of the inverse of the first augmentation, `Finsupp.lmapDomain R R σ` and the second augmentation. The index map need not be injective: the map `Fin 2 → Fin 1` gives the linear map `(a, b) ↦ a + b`.

Append a section `VaryingIndex` to the test file: the based modules `R^(Fin 2)` and `R^(Fin 1)` over `ℤ` with the identity augmentation, the map `Fin 2 → Fin 1` between them, and the statement that its linear map sends `Finsupp.single 0 3 + Finsupp.single 1 4` to `Finsupp.single 0 7`.

### Accept
- `just test-file LeanCategories/Modules/VaryingIndex.lean`: last line starts with `Build completed successfully`.
- `just test-file LeanCategories/Modules/PublishedCorrectionsTests.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0, and then `just test-push` exits with status 0.

# Milestone v2.21: Integral lattices are finite projective and nondegenerate
Deliverable: `IntegralLatticeCat R` is the category of finite projective modules over an integral domain with a symmetric `R`-valued form that is nondegenerate over the fraction field, and the category of all projective modules with a symmetric form is published under its own name.
Inspect: open `LeanCategories/Lattices/Valued/IntegralTests.lean`, which shows that the hyperbolic plane and `E8` over ℤ are integral lattices and that the zero form on ℤ is not; run `just test-file LeanCategories/Lattices/Valued/IntegralTests.lean`, whose last line starts with `Build completed successfully`.
Acceptance: just test-push

**Integral lattices are finite projective and nondegenerate**

`IntegralLatticeCat R` is the category of finite projective modules over an integral domain with a symmetric `R`-valued form that is nondegenerate over the fraction field, and the category of all projective modules with a symmetric form is published under its own name.

Open `LeanCategories/Lattices/Valued/IntegralTests.lean`, which shows that the hyperbolic plane and `E8` over ℤ are integral lattices and that the zero form on ℤ is not; run `just test-file LeanCategories/Lattices/Valued/IntegralTests.lean`, whose last line starts with `Build completed successfully`.

Run `just test-push` for this check.

Requirement FR-003 of [feature 003](../../003-arithmetic-lattice-foundations/spec.md) fixes the notion: an intrinsic `R`-lattice is a finite projective `R`-module with an `R`-valued symmetric form that is nondegenerate over the fraction field. The declaration `IntegralLatticeCat R := LatticeCat R R` in `LeanCategories/Lattices/Valued/Basic.lean` (line 51) requires only a projective module and a symmetric form. It therefore contains the zero form on ℤ and modules of infinite rank, for which the discriminant group, the signature and the genus are not defined. The matching category exists as `GenericallyNondegenerateLatticeCat` in `LeanCategories/Lattices/Valued/MetricDual.lean` (line 143) and is used nowhere.

The correction has two parts. First the present category gets the name `ProjectiveSymmetricFormCat`, and all theorems, which are true for it, keep their proofs. Then the name `IntegralLatticeCat` is given to the category of FR-003, with a full and faithful functor to `ProjectiveSymmetricFormCat`, along which every existing construction applies to it.

## T19013: Generate the reference graph instead of storing it
Role: integration
Agent: weaker
Budget: 1h
Prerequisites: lean-categories 010 T042
Paths: LeanCategories/Tools/reference-graph.json, LeanCategories/Tools/ReferenceGraph.lean, scripts/reference_graph.lean, scripts/extract_cards.py, tests/test_extract_cards.py, justfile
Requirements: none
Proves: the script that selects cards never reads a graph of other sources

### Write
`LeanCategories/Tools/reference-graph.json` lists every declaration of the library with the declarations that it uses. `just reference-graph` computes it from the library in less than a minute. The file has 20 MB, it is out of date after each commit that adds a declaration, and only `scripts/extract_cards.py` reads it. A stored copy would have to be renewed in each such commit, and nothing refuses an old one. So the file leaves Git, and its name says from which sources it was made.

1. `git rm LeanCategories/Tools/reference-graph.json`. Delete `outputPath` in `LeanCategories/Tools/ReferenceGraph.lean`.
2. In `scripts/reference_graph.lean` the value of the variable `REFERENCE_GRAPH_WRITE` is the path of the file to write. Without the variable the script writes nothing, as T042 of feature 010 has it.
3. The graph of a commit has the path `.tmp/reference-graph-TREE.json`, where `TREE` is the output of `git rev-parse HEAD:LeanCategories`. `.gitignore` already excludes `/.tmp/`. The recipe `reference-graph` first checks that `git status --porcelain -- LeanCategories` prints nothing, and otherwise prints `reference-graph: commit the changes in LeanCategories first` and exits with status 2, because the name would then describe other sources. It creates `.tmp` when it is missing and sets the variable to this path.
4. In `scripts/extract_cards.py` replace the constant `GRAPH` by a function `graph_path(root: Path) -> Path` with the same rule: it returns the path for the present commit, raises `SystemExit("extract_cards: commit the changes in LeanCategories first")` when `LeanCategories` differs from the commit, and raises `SystemExit("extract_cards: run `just reference-graph` first")` when the file does not exist. `load` takes the path as its argument.
5. Append three tests to `tests/test_extract_cards.py`, each in a new Git repository in `tmp_path` with one file `LeanCategories/A.lean`: the path is returned when the file for the present tree exists; a second commit that changes `A.lean` gives the message with `just reference-graph`, although the file of the first commit is still there; a change of `A.lean` without a commit gives the first message.

### Accept
- `git ls-files 'LeanCategories/Tools/*.json'` prints nothing.
- `git grep -n "Tools/reference-graph.json" -- ':!docs' ':!specs' ':!build-timings'` prints nothing.
- `just test-file tests/test_extract_cards.py` exits with status 0, and the last line of pytest counts three more passed tests than at the parent commit.
- After the commit, `just reference-graph` prints a line that starts with `reference graph:`, the file `.tmp/reference-graph-$(git rev-parse HEAD:LeanCategories).json` exists, and `git status --short` prints nothing.
- `just test-commit` exits with status 0.

## T19009: Name the category of projective modules with a symmetric form
Role: formalization
Agent: weaker
Budget: 4h
Prerequisites: none
Paths: LeanCategories/Lattices/Valued/**, LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/Constructions.lean, LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ConstructionTests.lean, LeanCategoriesSpherePacking/E8/**
Requirements: none
Catalogue items: 032.symmetric
Proves: the general form-module theorems do not depend on the lattice hypotheses

### Write
1. In `LeanCategories/Lattices/Valued/Basic.lean` replace the declaration of `IntegralLatticeCat` by

```lean
/-- Projective modules with an `R`-valued symmetric form. The module can have infinite rank and the
form can be degenerate. Integral lattices are the finite projective ones over a domain whose form is
nondegenerate over the fraction field. -/
abbrev ProjectiveSymmetricFormCat := LatticeCat R R
```

2. Replace the whole word `IntegralLatticeCat` by `ProjectiveSymmetricFormCat` in every Lean file: `git grep -lw IntegralLatticeCat -- '*.lean' | xargs sed -i 's/\bIntegralLatticeCat\b/ProjectiveSymmetricFormCat/g'`. The files are 93 modules in `LeanCategories/Lattices/Valued/`, three in `LeanCategories/Catalogue/Semantics/` and one in `LeanCategoriesSpherePacking/E8/`. The new name is longer; break every line that exceeds 100 characters.
3. No definition, statement or proof changes in any other way, and no alias is added. Documentation comments that say "integral lattice" stay until T19010.

### Accept
- `git grep -nw "IntegralLatticeCat" -- '*.lean'` prints nothing.
- `git grep -cw "ProjectiveSymmetricFormCat" -- LeanCategories/Lattices/Valued/Basic.lean` prints `LeanCategories/Lattices/Valued/Basic.lean:1`.
- `just test-file LeanCategories/Lattices/Valued/MetricDual.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

## T19010: Define integral lattices as in FR-003
Role: formalization
Agent: frontier
Budget: 4h
Prerequisites: T19009
Paths: LeanCategories/Lattices/Valued/Integral.lean, LeanCategories/Lattices/Valued/IntegralTests.lean, LeanCategories/Lattices/Valued/MetricDual.lean
Requirements: none
Catalogue items: 034.lattice, 034.forget-form
Proves: the published category of integral lattices satisfies FR-003

### Write
1. In `LeanCategories/Lattices/Valued/MetricDual.lean` delete `isGenericallyNondegenerateLattice`, `GenericallyNondegenerateLatticeCat` and `genericallyNondegenerateForget` (lines 136–149); no other file uses them.
2. Create `LeanCategories/Lattices/Valued/Integral.lean`, importing `LeanCategories.Lattices.Valued.MetricDual`, in the namespace `LeanCategories.Lattices.Valued`, with `variable (R : Type u) [CommRing R] [IsDomain R]`. The domain hypothesis is part of the notion: nondegeneracy is stated over the fraction field.

```lean
/-- The form of a finite projective module with symmetric form is nondegenerate over `Frac R`. -/
def isIntegralLattice : ObjectProperty (FiniteProjectiveLatticeCat R R) :=
  fun L ↦ IsFractionFieldNondegenerate R L.obj

/-- Integral `R`-lattices: finite projective `R`-modules with a symmetric `R`-valued form that is
nondegenerate over the fraction field. Morphisms are the linear maps that preserve the form. No
basis, sign or evenness is part of an object. -/
abbrev IntegralLatticeCat := (isIntegralLattice R).FullSubcategory

def integralLatticeToFiniteProjective :
    IntegralLatticeCat R ⥤ FiniteProjectiveLatticeCat R R := (isIntegralLattice R).ι

/-- Forget finiteness and nondegeneracy. -/
def integralLatticeToProjectiveSymmetricForm :
    IntegralLatticeCat R ⥤ ProjectiveSymmetricFormCat R :=
  (isIntegralLattice R).ι ⋙ (isFiniteProjectiveLattice R R).ι

instance : (integralLatticeToProjectiveSymmetricForm R).Full
instance : (integralLatticeToProjectiveSymmetricForm R).Faithful

/-- For finite projective modules nondegeneracy and perfection over the fraction field agree, so the
two full subcategories are equal. -/
theorem isIntegralLattice_eq_isFractionFieldPerfect :
    isIntegralLattice R = isFractionFieldPerfectFiniteProjectiveLattice R

/-- Every arrow out of an integral lattice is injective. This fails for degenerate forms: the zero
map of ℤ with the zero form preserves the form. -/
theorem integralLattice_hom_injective {L M : IntegralLatticeCat R} (f : L ⟶ M) :
    Function.Injective
      (BilinModuleCat.underlyingMap ((integralLatticeToProjectiveSymmetricForm R).map f).hom)
```

The equality uses `isFractionFieldNondegenerate_iff_isFractionFieldPerfect` of `MetricDual.lean`. The full and faithful instances are compositions of the instances of the two inclusions. For injectivity: if `f x = 0`, then `b(x, y) = b(f x, f y) = 0` for all `y`; so `1 ⊗ x` is in the radical of the form over the fraction field and vanishes, and `x = 0` because a projective module over a domain has no torsion. `BilinModuleCat.underlyingMap` is the underlying linear map of an arrow, from `LeanCategories/Modules/Bilinear/Valued/Fixed.lean`; the file opens `LeanCategories.Modules.Bilinear.Valued`.
3. Create `LeanCategories/Lattices/Valued/IntegralTests.lean` with: the hyperbolic plane over ℤ (Gram matrix `![![0, 1], ![1, 0]]` on `Fin 2 → ℤ`) as an object of `IntegralLatticeCat ℤ`; the lattice `e8Lattice` as an object of `IntegralLatticeCat ℤ`; the proof that ℤ with the zero form does not satisfy the predicate; and the proof that the zero module satisfies it.
4. In the files changed by T19009, change the documentation comments that call an object of `ProjectiveSymmetricFormCat` an "integral lattice" to "projective module with symmetric form". `git grep -niE "integral lattice" -- LeanCategories/Lattices/Valued` lists them.

### Accept
- `git grep -nw "GenericallyNondegenerateLatticeCat" -- '*.lean'` prints nothing.
- `just test-file LeanCategories/Lattices/Valued/IntegralTests.lean`: first line `test-file: LeanCategories.Lattices.Valued.IntegralTests (LEAN_TEST_TIMEOUT=60s)`, last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0.

## T19011: Register the corrected family of integral lattices
Role: formalization
Agent: frontier
Budget: 4h
Prerequisites: T19010
Paths: LeanCategories/Catalogue/Semantics/Lattices/Valued/Catalogue.lean, LeanCategories/Lattices/Valued/Based.lean, LeanCategories/Catalogue/Semantics/Lattices/Valued/Expressions.lean, LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/Lattices.lean
Requirements: none
Catalogue items: 034.lattice, 034.forget-form
Proves: the public address of integral lattices denotes the category of FR-003

### Write
The identifiers `cat.integral_lattice` and `fam.integral_lattice` denote at present the family over all commutative rings `R` of projective modules with a symmetric form.

1. Add the category identifier `cat.projective_symmetric_form` (Lean name `projectiveSymmetricForm`), the family identifier `fam.projective_symmetric_form`, and the functor identifiers `fun.projective_symmetric_form.forget_form`, `fun.projective_symmetric_form.forget` and `fun.integral_lattice.to_projective_symmetric_form`.
2. The new family has the parameter schema `.commRing` and receives the declarations that `integralLatticeFamilyTransport`, `integralLatticeFamilyRealization`, `integralLatticeCategory`, `integralLatticeRealization` and the two forgetful functors with their realizations have now. Rename these declarations by replacing the prefix `integralLattice` by `projectiveSymmetricForm`.
3. Write new declarations with the old names for `IntegralLatticeCat R` with `[IsDomain R]` and the parameter schema `.domain`, in the same way as `fractionFieldPerfectFiniteProjectiveLatticeFamilyTransport` and `fractionFieldPerfectFiniteProjectiveLatticeFamilyRealization` in the same file. In `Expressions.lean` the expression becomes `.familyApp CategoryFamilyId.integralLattice #[.variable ParameterId.r, .variable ParameterId.domain]`. The forgetful functors of integral lattices are the composites of `integralLatticeToProjectiveSymmetricForm` with the forgetful functors of the new family.
4. Change endpoints where the old family was used:
   - `CoordLatticeToIntegral`: a symmetric matrix can be degenerate, so the target is the new family. Rename it to `CoordLatticeToProjectiveSymmetricForm`, and `coordLatticeToIntegral` in `LeanCategories/Lattices/Valued/Based.lean`, together with its lemmas, to `coordLatticeToProjectiveSymmetricForm`. Its identifier string is replaced by `fun.coord_lattice.to_projective_symmetric_form`.
   - `FractionFieldPerfectFiniteProjectiveForget`: its target is the corrected family of integral lattices, and by `isIntegralLattice_eq_isFractionFieldPerfect` the functor is an isomorphism of categories.
   - `obj.integral_lattice.e8` keeps its identifier. Its declaration becomes the object of `IntegralLatticeCat ℤ` written in T19010.
5. Every changed registry entry has a documentation line that names the ring hypothesis and its reason.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean`: last line starts with `Build completed successfully`.
- `git grep -n "CoordLatticeToIntegral\|coordLatticeToIntegral" -- '*.lean'` prints nothing.
- `just test-commit` exits with status 0.

## T19012: Correct integral lattices over a varying ring
Role: formalization
Agent: frontier
Budget: 4h
Prerequisites: T19011
Paths: LeanCategories/Catalogue/Semantics/FibrationCatalogue.lean, LeanCategories/Catalogue/Semantics/FibrationRegistration.lean, LeanCategories/Catalogue/Semantics/LatticeRefinements.lean, LeanCategories/Lattices/Valued/IntegralOverRings.lean
Requirements: none
Catalogue items: 034.lattice
Proves: the category of integral lattices with varying base ring has the fibres of the corrected family

### Write
`cat.integral_lattices` is the category whose objects are pairs of a commutative ring and an integral form over it, restricted by the classifier `clf.bilin_forms.lattice` (projective module, symmetric form). Its fibre over a domain is therefore not the corrected category.

1. Create `LeanCategories/Lattices/Valued/IntegralOverRings.lean`. It defines the object property on the category of integral forms with varying ring: the ring is a domain, the module is finite and projective, the form is symmetric, and the form is nondegenerate over the fraction field. The predicate at an object with ring `R` and form `L` is `∃ _ : IsDomain R, Module.Finite R L.carrier ∧ Module.Projective R L.carrier ∧ L.IsSymmetric ∧ (the form over FractionRing R is nondegenerate)`, stated with `rationalizedForm` of `LeanCategories/Lattices/Valued/`. It also proves that the property is invariant under isomorphism.
2. Add the classifier identifier `clf.integral_forms.integral_lattice` with this property and its realization to `FibrationCatalogue.lean` and `FibrationRegistration.lean`, in the same way as `clf.bilin_forms.lattice`.
3. Add the category identifier `cat.projective_symmetric_forms_over_rings` with the present declaration and refinement of `cat.integral_lattices`. Redefine `integralLatticesCategory`, `integralLatticesRealization` and `integralLatticesRefinement` with the new classifier.
4. In `LatticeRefinements.lean` the declaration `evenIntegralLatticesCategory` is a refinement of `cat.integral_lattices` by evenness and keeps its text. Its projection now ends in the corrected category.
5. Prove that for a domain `R` the fibre of the corrected category over `R` is equivalent to `IntegralLatticeCat R`, with the identity on carriers and forms.

### Accept
- `just test-file LeanCategories/Lattices/Valued/IntegralOverRings.lean`: last line starts with `Build completed successfully`.
- `just test-file LeanCategories/Catalogue/Semantics/LatticeRefinements.lean`: last line starts with `Build completed successfully`.
- `just test-commit` exits with status 0, and then `just test-push` exits with status 0.
