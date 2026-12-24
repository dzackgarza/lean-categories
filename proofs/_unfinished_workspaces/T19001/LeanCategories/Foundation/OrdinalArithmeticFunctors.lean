/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Exponential
public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.CategoryTheory.Functor.Category

/-!
# Ordinal arithmetic as functors

Ordinal addition and multiplication are monotone in both variables, so they are functors of two
variables on the thin category of ordinals. Exponentiation is monotone in the base and, with base
at least one, in the exponent.
-/

@[expose] public section

open CategoryTheory

namespace LeanCategories.Foundation.OrdinalArithmetic

universe u

/-- `(α, β) ↦ α + β`. -/
def addFunctor : Ordinal.{u} ⥤ Ordinal.{u} ⥤ Ordinal.{u} where
  obj α :=
    (show Monotone fun β : Ordinal.{u} => α + β from
      fun _ _ h => add_le_add_right h α).functor
  map h :=
    { app := fun β => CategoryTheory.homOfLE
        (add_le_add_left (CategoryTheory.leOfHom h) β)
      naturality := fun _ _ _ => Subsingleton.elim _ _ }
  map_id _ := by
    ext β
    exact Subsingleton.elim _ _
  map_comp _ _ := by
    ext β
    exact Subsingleton.elim _ _

/-- `(α, β) ↦ α * β`. -/
def mulFunctor : Ordinal.{u} ⥤ Ordinal.{u} ⥤ Ordinal.{u} where
  obj α :=
    (show Monotone fun β : Ordinal.{u} => α * β from
      fun _ _ h => mul_le_mul_right h α).functor
  map h :=
    { app := fun β => CategoryTheory.homOfLE
        (mul_le_mul_left (CategoryTheory.leOfHom h) β)
      naturality := fun _ _ _ => Subsingleton.elim _ _ }
  map_id _ := by
    ext β
    exact Subsingleton.elim _ _
  map_comp _ _ := by
    ext β
    exact Subsingleton.elim _ _

/-- `α ↦ α ^ β` for a fixed exponent. -/
noncomputable def powBaseFunctor (β : Ordinal.{u}) : Ordinal.{u} ⥤ Ordinal.{u} :=
  (show Monotone fun α : Ordinal.{u} => α ^ β from
    fun _ _ h => Ordinal.opow_le_opow_left β h).functor

/-- `(α, β) ↦ α ^ β` for `1 ≤ α`. -/
noncomputable def powFunctor : Set.Ici (1 : Ordinal.{u}) ⥤ Ordinal.{u} ⥤ Ordinal.{u} where
  obj α :=
    (show Monotone fun β : Ordinal.{u} => (α : Ordinal.{u}) ^ β from
      fun _ _ h => Ordinal.opow_le_opow_right
        (lt_of_lt_of_le (zero_lt_one : (0 : Ordinal.{u}) < 1) α.property) h).functor
  map h :=
    { app := fun β => CategoryTheory.homOfLE
        (Ordinal.opow_le_opow_left β (CategoryTheory.leOfHom h))
      naturality := fun _ _ _ => Subsingleton.elim _ _ }
  map_id _ := by
    ext β
    exact Subsingleton.elim _ _
  map_comp _ _ := by
    ext β
    exact Subsingleton.elim _ _

theorem addFunctor_obj_obj (α β : Ordinal.{u}) : (addFunctor.obj α).obj β = α + β :=
  rfl

theorem mulFunctor_obj_obj (α β : Ordinal.{u}) : (mulFunctor.obj α).obj β = α * β :=
  rfl

theorem powFunctor_obj_obj (α : Set.Ici (1 : Ordinal.{u})) (β : Ordinal.{u}) :
    (powFunctor.obj α).obj β = (α : Ordinal.{u}) ^ β :=
  rfl

/-- The hypothesis `1 ≤ α` cannot be removed. -/
theorem not_monotone_zero_opow : ¬ Monotone fun β : Ordinal.{u} => (0 : Ordinal.{u}) ^ β := by
  intro h
  have h01 : (0 : Ordinal.{u}) ^ (0 : Ordinal.{u}) ≤
      (0 : Ordinal.{u}) ^ (1 : Ordinal.{u}) :=
    h (zero_le : (0 : Ordinal.{u}) ≤ (1 : Ordinal.{u}))
  rw [Ordinal.opow_zero, Ordinal.zero_opow (one_ne_zero : (1 : Ordinal.{u}) ≠ 0)] at h01
  exact (not_le_of_gt (zero_lt_one : (0 : Ordinal.{u}) < 1)) h01

end LeanCategories.Foundation.OrdinalArithmetic
