/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Holds
public import Mathlib.Algebra.Category.Ring.Basic
public import Mathlib.Data.Int.Order.Basic

@[expose] public section

/-!
# The refinement of an object along a property classifier

Let `A` be a property classifier over a category `C` and let `X` be an object that has the property.
Then there is an object of `A` over `X`, and any two such objects have exactly one morphism and
exactly one isomorphism over the identity of `X`. So the refinement is unique up to a unique
isomorphism over `X`.
-/

open CategoryTheory

namespace CasCatalogue

universe uObj uHom

variable {C : LeanCategories.ObjCat.{uObj, uHom}} {A : LeanCategories.Classifier C} {X : C}

/-- The refinement of `X` along `A`: an object of `A` over `X`, for an object that has the
property. -/
noncomputable def refineAlong (h : Classifier.Holds A X) : A.forget.toFunctor.Fiber X :=
  Classical.choice h

/-- The refinement lies over `X`. -/
theorem refineAlong_over (h : Classifier.Holds A X) :
    A.forget.toFunctor.obj (refineAlong h).val = X := by
  exact (refineAlong h).property

/-- Two objects of a property classifier over `X` have exactly one morphism over the identity of
`X`. -/
theorem unique_hom_over (hA : A.IsProperty) (Y Z : A.forget.toFunctor.Fiber X) :
    Nonempty (Unique (Y ⟶ Z)) := by
  have hf : A.forget.toFunctor.Full := hA.left
  have hff : A.forget.toFunctor.Faithful := hA.right.left
  obtain ⟨φ, hφ⟩ := A.forget.toFunctor.map_surjective
    (eqToHom Y.property ≫ 𝟙 X ≫ eqToHom Z.property.symm)
  refine ⟨⟨⟨⟨φ, IsHomLift.of_fac' _ _ _ Y.property Z.property hφ⟩⟩, fun g => ?_⟩⟩
  have := g.property
  exact Subtype.ext (A.forget.toFunctor.map_injective
    ((IsHomLift.fac' A.forget.toFunctor (𝟙 X) g.val).trans hφ.symm))

/-- Two objects of a property classifier over `X` have exactly one isomorphism over the identity of
`X`. -/
theorem unique_iso_over (hA : A.IsProperty) (Y Z : A.forget.toFunctor.Fiber X) :
    Nonempty (Unique (Y ≅ Z)) := by
  obtain ⟨hYZ⟩ := unique_hom_over hA Y Z
  obtain ⟨hZY⟩ := unique_hom_over hA Z Y
  obtain ⟨hYY⟩ := unique_hom_over hA Y Y
  obtain ⟨hZZ⟩ := unique_hom_over hA Z Z
  exact ⟨⟨⟨⟨hYZ.default, hZY.default, Subsingleton.elim _ _, Subsingleton.elim _ _⟩⟩,
    fun e => Iso.ext (Subsingleton.elim _ _)⟩⟩

/-- The property of rings to be commutative. -/
def commutativeProperty : ObjectProperty RingCat.{0} := fun R => ∀ x y : R, x * y = y * x

/-- The ring of integers has the property, so it has a refinement. -/
theorem holds_commutative_int :
    Classifier.Holds (C := Cat.of RingCat.{0})
      (LeanCategories.Classifier.ofProperty commutativeProperty) (RingCat.of ℤ) := by
  exact (Classifier.holds_ofProperty (C := Cat.of RingCat.{0}) _ _).2
    fun x y => mul_comm (G := ℤ) x y

/-- The refinement of the integers is a ring with a proof of commutativity, and its ring is `ℤ`. -/
theorem refine_int :
    (refineAlong holds_commutative_int).val.obj = RingCat.of ℤ := by
  exact refineAlong_over holds_commutative_int

end CasCatalogue
