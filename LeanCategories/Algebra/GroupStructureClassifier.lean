/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.CategoryTheory.OneCat.Classifier
public import Mathlib.Algebra.Category.Grp.Basic
public import Mathlib.CategoryTheory.FiberedCategory.Fiber

@[expose] public section

/-!
# Two group structures on one set

The functor from groups to sets is a structure classifier and not a property classifier. On the set
with two elements there are two group structures, one with the unit false, whose operation is the
exclusive or, and one with the unit true, whose operation is equality of truth values. They are
isomorphic as groups, but there is no homomorphism over the identity of the set. So a refinement
along a structure classifier is not unique up to an isomorphism over the object.
-/

open CategoryTheory

namespace LeanCategories.GroupStructures

/-- The classifier of the group structures on sets. -/
def groupStructures : Classifier (B := Cat.{0, 1}) (Cat.of (Type 0)) where
  total := Cat.of GrpCat.{0}
  forget := (forget GrpCat.{0}).toCatHom

/-- The group structure on the truth values with the unit false, the exclusive or. -/
abbrev unitFalse : Group (Bool) where
  mul a b := xor a b
  one := false
  inv a := a
  mul_assoc := by
    decide
  one_mul := by
    decide
  mul_one := by
    decide
  inv_mul_cancel := by
    decide

/-- The group structure on the truth values with the unit true, `a = b` as a truth value. -/
abbrev unitTrue : Group (Bool) where
  mul a b := a == b
  one := true
  inv a := a
  mul_assoc := by
    decide
  one_mul := by
    decide
  mul_one := by
    decide
  inv_mul_cancel := by
    decide

/-- The group with the unit false. -/
def groupFalse : GrpCat.{0} := @GrpCat.of Bool unitFalse

/-- The group with the unit true. -/
def groupTrue : GrpCat.{0} := @GrpCat.of Bool unitTrue

/-- The group with the unit false, as an object over the set of truth values. -/
def overFalse : groupStructures.forget.toFunctor.Fiber Bool := ⟨groupFalse, rfl⟩

/-- The group with the unit true, as an object over the set of truth values. -/
def overTrue : groupStructures.forget.toFunctor.Fiber Bool := ⟨groupTrue, rfl⟩

/-- The two groups are isomorphic: exchange false and true. -/
theorem groupFalse_iso_groupTrue : Nonempty (groupFalse ≅ groupTrue) := by
  exact ⟨MulEquiv.toGrpIso (X := groupFalse) (Y := groupTrue)
    { toFun := not
      invFun := not
      left_inv := Bool.not_not
      right_inv := Bool.not_not
      map_mul' := (by decide : ∀ a b : Bool, (!(xor a b)) = ((!a) == (!b))) }⟩

/-- There is no homomorphism from the first group to the second over the identity of the set: it
would send the unit false to false, and the unit of the second group is true. -/
theorem no_hom_over : IsEmpty (overFalse ⟶ overTrue) := by
  refine ⟨fun f => ?_⟩
  have := f.property
  have h : (forget GrpCat.{0}).map (X := groupFalse) (Y := groupTrue) f.val = 𝟙 (Bool : Type) :=
    IsHomLift.fac' groupStructures.forget.toFunctor (𝟙 (Bool : Type)) f.val
  have h1 : GrpCat.Hom.hom (X := groupFalse) (Y := groupTrue) f.val 1 = 1 := map_one _
  have h2 : GrpCat.Hom.hom (X := groupFalse) (Y := groupTrue) f.val 1 = (1 : groupFalse) :=
    ConcreteCategory.congr_hom h (false : Bool)
  exact Bool.false_ne_true (h2.symm.trans h1)

/-- The classifier of group structures is a structure classifier. -/
theorem groupStructures_isStructure : groupStructures.IsStructure := by
  exact inferInstanceAs (forget GrpCat.{0}).Faithful

/-- The classifier of group structures is not a property classifier. -/
theorem groupStructures_not_isProperty : ¬ groupStructures.IsProperty := by
  intro h
  have hf : (forget GrpCat.{0}).Full := h.left
  obtain ⟨φ, hφ⟩ := (forget GrpCat.{0}).map_surjective
    (X := groupFalse) (Y := groupTrue) (𝟙 (Bool : Type))
  refine no_hom_over.false ⟨φ, ?_⟩
  exact IsHomLift.of_fac' _ _ _ overFalse.property overTrue.property hφ

end LeanCategories.GroupStructures
