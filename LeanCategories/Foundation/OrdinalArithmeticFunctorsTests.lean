/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.OrdinalArithmeticFunctors
public import LeanCategories.Foundation.OrdinalPowerFunctors
public import Mathlib.Tactic.NormNum

/-!
# Examples of ordinal arithmetic functors
-/

@[expose] public section

open CategoryTheory

namespace LeanCategories.Foundation.OrdinalArithmetic

example : (addFunctor.obj 2).obj 3 = 5 := by
  rw [addFunctor_obj_obj]
  norm_num

example : (mulFunctor.obj 2).obj 3 = 6 := by
  rw [mulFunctor_obj_obj]
  calc
    (2 : Ordinal) * 3 = ((2 * 3 : ℕ) : Ordinal) := (Ordinal.natCast_mul 2 3).symm
    _ = (6 : Ordinal) := by norm_num

example : (OrdinalPower.powBaseFunctor 2).obj 3 = 9 := by
  rw [OrdinalPower.powBaseFunctor_obj]
  calc
    (3 : Ordinal) ^ (2 : Ordinal) = (3 : Ordinal) ^ (2 : ℕ) := Ordinal.opow_natCast 3 2
    _ = ((3 ^ 2 : ℕ) : Ordinal) := (Ordinal.natCast_pow 3 2).symm
    _ = (9 : Ordinal) := by norm_num

example : (0 : Ordinal) + Ordinal.omega0 = 1 + Ordinal.omega0 := by
  rw [zero_add, Ordinal.one_add_omega0]

example : ¬ (0 : Ordinal) ^ (0 : Ordinal) ≤ 0 ^ (1 : Ordinal) := by
  rw [Ordinal.opow_zero, Ordinal.zero_opow (one_ne_zero : (1 : Ordinal) ≠ 0)]
  exact not_le_of_gt (zero_lt_one : (0 : Ordinal) < 1)

end LeanCategories.Foundation.OrdinalArithmetic
