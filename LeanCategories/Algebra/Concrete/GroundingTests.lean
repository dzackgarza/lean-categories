/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.Grounding
public import LeanCategories.CategoryTheory.OneCat.Pseudomonoid
public import LeanCategories.Algebra.Concrete.Magmas
public import Mathlib.Tactic

@[expose] public section

/-!
# Tests: the algebraic grounding of feature 005 T004 (`FR-005`)

The acceptance of feature 005 T004 (`specs/005-catalogue-foundation-and-release/tasks.md`), at its
own revision:

* **the two grounding equivalences elaborate**: `algE1EquivMonCat : Alg_{E_1}(𝐒𝐞𝐭) ≌ 𝐌𝐨𝐧` and
  `algE1EquivMon : Alg_{E_1}(𝐒𝐞𝐭) ≌ Mon (Type u)` through Mathlib's `monTypeEquivalenceMon`
  (research `D5`);
* the **role components** `AddMag` and `MulMag` of `Def. 12.2` are equivalent to `MagmaCat` by
  proved equivalences, and the decoration is not an equation on the operations;
* the **inverse classifier is hosted on monoids** and `𝐆𝐫𝐩 → 𝐌𝐨𝐧` is fully faithful (`D3`);
* an **involutive unary operation on a monoid that is not an inverse is refused as a group**: the
  identity involution on `ℤ` satisfies `i ∘ i = id` and no group structure with `ℤ`'s
  multiplication has it as its inverse, because inverses in a monoid are unique.
-/

namespace LeanCategories.GroundingTests

open CategoryTheory CategoryTheory.Limits
open LeanCategories.Foundation.Mathlib
open LeanCategories
open LeanCategories.Algebra

universe u

/-! ## The two grounding equivalences -/

/-- **The set case elaborates**: `Alg_{E_1}(𝐒𝐞𝐭) ≌ 𝐌𝐨𝐧` (`Def. 12.1`). -/
noncomputable def groundMonCat : E1Alg.{u} ≌ MonCat.{u} := algE1EquivMonCat

/-- **The internal case elaborates**: the same grounding through Mathlib's
`monTypeEquivalenceMon`, i.e. `Alg_{E_1}(𝐒𝐞𝐭) ≃ Mon (Type u)` (`D5`). -/
noncomputable def groundMonInternal : E1Alg.{u} ≌ Mon (Type u) := algE1EquivMon

/-- The grounding is not vacuous: the `E_1`-algebra that `ℕ` carries has `ℕ` as its carrier. -/
theorem groundMonCat_nat_carrier :
    (groundMonCat.functor.obj (e1AlgOfMonoid (MonCat.of ℕ)) : Type) = ℕ := rfl

/-- The grounding equivalence is compatible with the forgetful functor at the object `ℕ`: the
multiplication on the object reconstructed by `e1AlgOfMonoid` is the multiplication of the
reconstructed `MonCat`, evaluated through its identity morphism. -/
theorem groundMonCat_nat_mul (a b : ℕ) :
    opTwoMul (e1AlgOfMonoid (MonCat.of ℕ)).op (prodPair a b) =
      (𝟙 (groundMonCat.functor.obj (e1AlgOfMonoid (MonCat.of ℕ)))) (a * b) := by
  change e1Mul (opTwoOfMul (ℕ : Type)) a b = a * b
  exact opTwoOfMul_mul ℕ a b

/-! ## The categorical grounding (`Example 11.3`) -/

/-- **Pseudomonoid data is the same as monoidal structure, by `pseudomonoidEquivMonoidal`. Both
round trips are theorems of the module, not assumptions. -/
noncomputable def groundPseudomonoid (C : Type u) [Category.{u} C] :
    Pseudomonoid C ≃ MonoidalCategory C :=
  pseudomonoidEquivMonoidal C

/-- The strong-monoidal `1`-morphism comparisons are the actual comparison isomorphisms. -/
noncomputable def testStrongMonoidalMuIso {C D : Type u} [Category.{u} C] [Category.{u} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] (X Y : C) :
    MonoidalCategoryStruct.tensorObj (F.obj X) (F.obj Y) ≅
      F.obj (MonoidalCategoryStruct.tensorObj X Y) :=
  strongMonoidalMuIso F X Y

/-- The unit comparison is likewise an isomorphism. -/
noncomputable def testStrongMonoidalEpsIso {C D : Type u} [Category.{u} C] [Category.{u} D]
    [MonoidalCategory C] [MonoidalCategory D] (F : C ⥤ D) [F.Monoidal] :
    MonoidalCategoryStruct.tensorUnit D ≅
      F.obj (MonoidalCategoryStruct.tensorUnit C) :=
  strongMonoidalEpsIso F

/-! ## The operation roles of `Def. 12.2` -/

/-- **`AddMag ≌ MagmaCat`**. -/
noncomputable def roleAdd : AddMag.{u} ≌ MagmaCat.{u} := addMagEquivMagmaCat

/-- **`MulMag ≌ MagmaCat`**. -/
noncomputable def roleMul : MulMag.{u} ≌ MagmaCat.{u} := mulMagEquivMagmaCat

/-- Both role components carry the same underlying operation: the additive copy of a magma has
that magma as its image under the equivalence. -/
theorem role_add_obj (M : MagmaCat.{u}) : roleAdd.functor.obj (addMagOf M) = M := rfl

/-- The multiplicative copy likewise. -/
theorem role_mul_obj (M : MagmaCat.{u}) : roleMul.functor.obj (mulMagOf M) = M := rfl

/-- **The role decoration is not an equation between the operations**: the operation on the actual
additive role object `AddMag.ofRing` and the operation on the multiplicative role object
`MulMag.ofRing` of one ring can take different values on the same inputs; here
`2 + 3 ≠ 2 * 3`. The statement is evaluated at the two objects, not relabelled arithmetic. -/
theorem role_different_operations :
    (show (AddMag.ofRing (RingCat.of ℤ)).toMagma from Multiplicative.ofAdd (2 : ℤ)) *
        (show (AddMag.ofRing (RingCat.of ℤ)).toMagma from Multiplicative.ofAdd (3 : ℤ)) ≠
      (show (MulMag.ofRing (RingCat.of ℤ)).toMagma from (2 : ℤ)) *
        (show (MulMag.ofRing (RingCat.of ℤ)).toMagma from (3 : ℤ)) := by
  change ((2 : ℤ) + 3) ≠ ((2 : ℤ) * 3)
  norm_num

/-! ## The inverse classifier on monoids (`Def. 12.1`, research `D3`) -/

/-- The inverse classifier is hosted on monoids. -/
noncomputable def inverseClassifier : Classifier Monoids.{u} := inverseOnMonoids

/-- Its fibre is a truth value: the inverse classifier on monoids is a property classifier. -/
theorem inverseClassifier_property : inverseOnMonoids.{u}.IsProperty := inverseOnMonoids_isProperty

/-- The forgetful `𝐆𝐫𝐩 → 𝐌𝐨𝐧` is faithful. -/
theorem grpForget_faithful : (forget₂ GrpCat.{u} MonCat.{u}).Faithful := grpToMon_faithful

/-- The forgetful `𝐆𝐫𝐩 → 𝐌𝐨𝐧` is full: inverses in a monoid are unique. -/
theorem grpForget_full : (forget₂ GrpCat.{u} MonCat.{u}).Full := grpToMon_full

/-- A monoid homomorphism between groups preserves inverses, by `inv_unique`. -/
theorem grpForget_map_inv {G H : Type u} [Group G] [Group H] (f : G →* H) (x : G) :
    f x⁻¹ = (f x)⁻¹ := map_inv_of_monoidHom f x

/-! ## The negative test: an involutive operation that is not an inverse

The separating example of `D3`. The identity map is always an involutive unary operation, and the
inverse law is not a consequence of the involution law: `ℤ` with the identity involution satisfies
`i ∘ i = id` and `2 * i 2 ≠ 1`, so the identity is not an inverse. Every group structure on `ℤ`
with `ℤ`'s multiplication therefore has an inverse different from the identity, by uniqueness. -/

/-- The identity involution on a type. -/
def identityInvolution (X : Type u) : X → X := id

/-- It is involutive: `i ∘ i = id`. -/
theorem identityInvolution_involutive (X : Type u) (x : X) :
    identityInvolution X (identityInvolution X x) = x := rfl

/-- **The involution law does not imply the inverse law**: on `ℤ` the identity involution fails
`x * i y = 1`. -/
theorem identityInvolution_not_inverse :
    ¬ ∀ x y : ℤ, x * identityInvolution ℤ y = 1 := by
  intro h
  have h2 := h 2 2
  norm_num [identityInvolution] at h2

/-- **An involutive unary operation on a monoid that is not an inverse is refused as a group**: no
inverse operation on `ℤ` whose multiplication is `ℤ`'s multiplication can be the identity, because
the inverse law at `2` would say `2 * 2 = 1`. -/
theorem identityInvolution_not_group (inv : ℤ → ℤ) (hinv : ∀ x, inv x = x)
    (hlaw : ∀ x, x * inv x = 1) : False := by
  have h := hlaw 2
  rw [hinv] at h
  norm_num at h

/-- The inverse law pins the inverse down: on a monoid there is at most one inverse operation, so
`𝐆𝐫𝐩 → 𝐌𝐨𝐧` is fully faithful and the inverse is a property of a monoid (`D3`). -/
theorem inverse_unique_on_monoid {M : Type u} [Monoid M] {inv inv' : M → M}
    (h : ∀ x, x * inv x = 1) (h' : ∀ x, inv' x * x = 1) : inv = inv' := by
  funext x
  exact inv_unique (h x) (h' x)

/-- Uniqueness of inverse in a monoid, the fact the refusal rests on. -/
theorem inv_unique_test {M : Type u} [Monoid M] {x y z : M} (hy : x * y = 1) (hz : z * x = 1) :
    y = z := inv_unique hy hz

end LeanCategories.GroundingTests
