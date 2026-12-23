/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.Classifier
public import LeanCategories.Algebra.Concrete.Magmas
public import Mathlib.CategoryTheory.Bicategory.Opposites
public import Mathlib.Tactic

@[expose] public section

/-!
# Tests: the ambient model, the property classifier and the inverse counterexample

The acceptance of feature 005 T001 (`specs/005-catalogue-foundation-and-release/tasks.md`), at its
own revision:

* the classifier interface is stated over an ambient model, and `Cat` is one model among others;
* the commutativity classifier of magmas is a property classifier;
* the forgetful functor of unital magmas with inverse is faithful and not full, by research
  D3's counterexample `A = {1, x}`, `B = {1, y, z}`, `x ↦ y` — not by the fully-faithful assertion
  that D3 supersedes.
-/

namespace LeanCategories.ClassifierTests

open CategoryTheory

universe u

/-! ## The ambient model is not `Cat` -/

/-- The classifier interface carries its ambient model: the opposite bicategory of categories is a
second model, and a classifier is a term of the same `Classifier` type there. -/
def oppositeModelClassifier (C : Cat.{0, 0}) : Classifier (B := Cat.{0, 0}ᵒᵖ) (Opposite.op C) :=
  ⟨Opposite.op C, 𝟙 _⟩

/-- The first realization is used when the model is not named, and there the classifier is the
Mathlib functor `forgetFunctor`. -/
theorem forgetFunctor_opaque (C : ObjCat.{0, 0}) :
    (Classifier.forgetFunctor (⟨C, 𝟙 C⟩ : Classifier C)) = 𝟭 C := rfl

/-! ## The commutativity classifier of magmas is a property classifier -/

/-- The commutativity classifier of magmas, as the classifier of the property on `MagmaCat`. -/
noncomputable def commutativityClassifier : Classifier (Algebra.Magmas.{u}) :=
  Classifier.ofProperty Algebra.IsCommutativeMagma

/-- It is the classifier the algebra module registers: same total, same forgetful functor. -/
theorem commutativityClassifier_eq : commutativityClassifier.{u} = Algebra.commutative.{u} := rfl

/-- The commutativity classifier of magmas is a property classifier. -/
theorem commutativityClassifier_isProperty :
    (commutativityClassifier.{u}).IsProperty :=
  Classifier.ofProperty_isProperty (C := Algebra.Magmas.{u}) Algebra.IsCommutativeMagma

/-- Its total is the full subcategory of commutative magmas. -/
theorem commutativityClassifier_total :
    (commutativityClassifier.{u}).total = Cat.of Algebra.CommMagmaCat.{u} := rfl

/-! ## The inverse classifier over unital magmas: faithful and not full

Research D3's counterexample. `A = {1, x}` carries the inverse `inv = id` (so `x * x = 1`), and
`B = {1, y, z}` the inverse with `inv y = z`, `inv z = y`. The unit-preserving homomorphism
`x ↦ y` is not a morphism of unital magmas with inverse, because it would have to carry
`inv x = x` to `inv y = z`. -/

/-- The multiplication shared by both magmas: `1` is the unit and every other product is `1`. -/
def nonUnitProduct (n : Nat) [NeZero n] (a b : Fin n) : Fin n :=
  if a = 0 then b else if b = 0 then a else 0

/-- `A = {1, x}` as a unital magma: `x * x = 1`. -/
abbrev unitalA : Algebra.UnitalMagma where
  underlyingSet := Fin 2
  mul := ⟨nonUnitProduct 2⟩
  one := ⟨0⟩
  one_mul := fun a => by fin_cases a <;> decide
  mul_one := fun a => by fin_cases a <;> decide

/-- `B = {1, y, z}` as a unital magma: `y * y = y * z = z * y = z * z = 1`. -/
abbrev unitalB : Algebra.UnitalMagma where
  underlyingSet := Fin 3
  mul := ⟨nonUnitProduct 3⟩
  one := ⟨0⟩
  one_mul := fun a => by fin_cases a <;> decide
  mul_one := fun a => by fin_cases a <;> decide

/-- `A` with the inverse `inv = id`. -/
abbrev withInvA : Algebra.UnitalMagmaWithInv where
  toUnitalMagma := unitalA
  inv := fun a => a
  mul_inv := fun a => by fin_cases a <;> decide
  inv_mul := fun a => by fin_cases a <;> decide

/-- `B` with the inverse `inv y = z`, `inv z = y`. -/
abbrev withInvB : Algebra.UnitalMagmaWithInv where
  toUnitalMagma := unitalB
  inv := fun a => if a = 1 then 2 else if a = 2 then 1 else 0
  mul_inv := fun a => by fin_cases a <;> decide
  inv_mul := fun a => by fin_cases a <;> decide

/-- The unit-preserving homomorphism `A → B` sending `x` to `y`. -/
abbrev homAB : withInvA.toUnitalMagma ⟶ withInvB.toUnitalMagma where
  toFun := fun a => if a = 1 then 1 else 0
  map_mul := fun a b => by fin_cases a <;> fin_cases b <;> decide
  map_one := by decide

/-- No morphism of unital magmas with inverse lies over `homAB`: it would carry `inv x = x` to
`inv y = z`. This is the separating part of the counterexample. -/
theorem noInverseHomLift : ¬ ∃ g : withInvA ⟶ withInvB, g.toHom = homAB := by
  rintro ⟨g, hg⟩
  have hinv := g.map_inv (1 : Fin 2)
  rw [hg] at hinv
  exact absurd hinv (by decide)

/-- The inverse classifier over unital magmas is faithful. -/
theorem inverse_isStructure : (Algebra.inverse.{0}).IsStructure :=
  ⟨fun {_ _} _ _ h => Algebra.UnitalMagmaWithInv.Hom.ext h⟩

/-- The inverse classifier over unital magmas is not full: `homAB` has no inverse-preserving
lift. -/
theorem inverse_not_full :
    ¬ (Classifier.forgetFunctor (Algebra.inverse.{0})).Full := by
  intro hfull
  obtain ⟨g, hg⟩ := hfull.map_surjective (X := withInvA) (Y := withInvB) homAB
  exact noInverseHomLift ⟨g, hg⟩

/-- The inverse classifier over unital magmas is a structure classifier and not a property
classifier: faithful, not full (research D3). -/
theorem inverse_isStructure_not_isProperty :
    (Algebra.inverse.{0}).IsStructure ∧ ¬ (Algebra.inverse.{0}).IsProperty :=
  ⟨inverse_isStructure, fun h => inverse_not_full h.left⟩

end LeanCategories.ClassifierTests
