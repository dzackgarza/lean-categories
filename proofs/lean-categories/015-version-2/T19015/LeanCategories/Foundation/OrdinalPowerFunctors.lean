/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.CategoryTheory.Functor.Category
public import Mathlib.SetTheory.Ordinal.Exponential

@[expose] public section

/-!
# The power of ordinals as a functor

The power `α ^ β` is monotone in `α` for each `β`. It is monotone in `β` when `1 ≤ α`, and it is
not monotone in `β` for `α = 0`. So it is a functor of two variables on the pairs with `1 ≤ α`.
-/

open CategoryTheory

namespace LeanCategories.Foundation.OrdinalPower

universe u

/-- The functor `α ↦ α ^ β` for a fixed exponent `β`. -/
noncomputable def powBaseFunctor (β : Ordinal.{u}) : Ordinal.{u} ⥤ Ordinal.{u} where
  obj α := α ^ β
  map h := homOfLE (Ordinal.opow_le_opow_left β (leOfHom h))

/-- The functor `(α, β) ↦ α ^ β` on the pairs with `1 ≤ α`. The hypothesis is needed, see
`not_monotone_zero_opow`. -/
noncomputable def powFunctor : Set.Ici (1 : Ordinal.{u}) ⥤ Ordinal.{u} ⥤ Ordinal.{u} where
  obj α :=
    { obj := fun β => (α : Ordinal.{u}) ^ β
      map := fun h => homOfLE
        (Ordinal.opow_le_opow_right (zero_lt_one.trans_le α.property) (leOfHom h)) }
  map h := { app := fun β => homOfLE (Ordinal.opow_le_opow_left β (leOfHom h)) }

@[simp]
theorem powBaseFunctor_obj (α β : Ordinal.{u}) : (powBaseFunctor β).obj α = α ^ β :=
  rfl

@[simp]
theorem powFunctor_obj_obj (α : Set.Ici (1 : Ordinal.{u})) (β : Ordinal.{u}) :
    (powFunctor.obj α).obj β = (α : Ordinal.{u}) ^ β :=
  rfl

/-- At the base `0` the power is not monotone in the exponent, since `0 ^ 0 = 1` and
`0 ^ 1 = 0`. -/
theorem not_monotone_zero_opow : ¬ Monotone fun β : Ordinal.{u} => (0 : Ordinal.{u}) ^ β := by --[
  intro h
  have := h (zero_le_one : (0 : Ordinal.{u}) ≤ 1)
  simp at this
--]

end LeanCategories.Foundation.OrdinalPower
