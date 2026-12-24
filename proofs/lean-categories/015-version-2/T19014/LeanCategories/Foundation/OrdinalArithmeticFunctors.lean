/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.CategoryTheory.Functor.Category
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import Mathlib.SetTheory.Ordinal.Principal

@[expose] public section

/-!
# Addition and multiplication of ordinals as functors of two variables

The ordinals with `≤` form a category with at most one arrow between two objects. Addition and
multiplication are monotone in both variables, so each of them is a functor of two variables. The
functors are written in curried form.
-/

open CategoryTheory

namespace LeanCategories.Foundation.OrdinalArithmetic

universe u

/-- The functor `(α, β) ↦ α + β`. -/
def addFunctor : Ordinal.{u} ⥤ Ordinal.{u} ⥤ Ordinal.{u} where
  obj α :=
    { obj := fun β => α + β
      map := fun h => homOfLE (add_le_add_right (leOfHom h) α) }
  map h := { app := fun β => homOfLE (add_le_add_left (leOfHom h) β) }

/-- The functor `(α, β) ↦ α * β`. -/
def mulFunctor : Ordinal.{u} ⥤ Ordinal.{u} ⥤ Ordinal.{u} where
  obj α :=
    { obj := fun β => α * β
      map := fun h => homOfLE (mul_le_mul_right (leOfHom h) α) }
  map h := { app := fun β => homOfLE (mul_le_mul_left (leOfHom h) β) }

@[simp]
theorem addFunctor_obj_obj (α β : Ordinal.{u}) : (addFunctor.obj α).obj β = α + β :=
  rfl

@[simp]
theorem mulFunctor_obj_obj (α β : Ordinal.{u}) : (mulFunctor.obj α).obj β = α * β :=
  rfl

/-- Addition is not strictly monotone in the left variable: `0 + ω = 1 + ω`. -/
theorem zero_add_omega0_eq_one_add_omega0 :
    (0 : Ordinal.{u}) + Ordinal.omega0 = 1 + Ordinal.omega0 := by --[
  rw [zero_add, Ordinal.one_add_omega0]
--]

/-- Multiplication is not strictly monotone in the left variable: `1 * ω = 2 * ω`. -/
theorem one_mul_omega0_eq_two_mul_omega0 :
    (1 : Ordinal.{u}) * Ordinal.omega0 = 2 * Ordinal.omega0 := by --[
  have h : (2 : Ordinal.{u}) * Ordinal.omega0 = Ordinal.omega0 :=
    Ordinal.mul_omega0 zero_lt_two (Ordinal.natCast_lt_omega0 2)
  rw [one_mul, h]
--]

end LeanCategories.Foundation.OrdinalArithmetic
