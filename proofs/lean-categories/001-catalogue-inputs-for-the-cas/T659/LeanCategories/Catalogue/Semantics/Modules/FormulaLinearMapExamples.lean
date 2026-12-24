/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Modules.FormulaLinearMaps
public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.Data.Fin.VecNotation

@[expose] public section

/-!
# The formula `(x, y) ↦ (x + y, x - y)`

The formula defines a linear map over every commutative ring `R`. Its kernel is the set of the pairs
`(x, y)` with `y = -x` and `2 x = 0`: it is 0 over `ℚ` and has the elements (0, 0) and (1, 1) over
`ℤ/2`. The formulas `(x y, 0)` and `(x + 1, y)` do not define linear maps.
-/

open CategoryTheory

namespace CasCatalogue.Modules.FormulaLinearMapExamples

open FormulaLinearMaps Algebra.NamedCommutativeRings

/-- The function `(x, y) ↦ (x + y, x - y)` on `R²`. -/
def sumDifference (R : CommRingCat.{0}) (v : Fin 2 → R) : Fin 2 → R := ![v 0 + v 1, v 0 - v 1]

/-- The function is linear over every commutative ring. -/
theorem sumDifference_isLinear (R : CommRingCat.{0}) : IsLinearMap R (sumDifference R) := by
  refine (isLinearMap_iff_formula 2 2 R _).2 ⟨!![1, 1; 1, -1], fun x i => ?_⟩
  rw [Fin.sum_univ_two]
  fin_cases i
  · change x 0 + x 1 = 1 * x 0 + 1 * x 1
    ring
  · change x 0 - x 1 = 1 * x 0 + -1 * x 1
    ring

/-- Its matrix is (1, 1; 1, -1). -/
theorem sumDifference_matrix (R : CommRingCat.{0}) :
    formulaMatrix 2 2 R (sumDifference R) = !![1, 1; 1, -1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [formulaMatrix, sumDifference]

/-- The kernel consists of the pairs `(x, y)` with `y = -x` and `2 x = 0`. -/
theorem mem_ker_sumDifference (R : CommRingCat.{0}) (v : Fin 2 → R) :
    v ∈ LinearMap.ker (formulaLinearMap 2 2 R _ (sumDifference_isLinear R)).hom ↔
      v 1 = -v 0 ∧ 2 * v 0 = 0 := by
  change (![v 0 + v 1, v 0 - v 1] : Fin 2 → R) = 0 ↔ _
  constructor
  · intro h
    have h₀ : v 0 + v 1 = 0 := congrFun h 0
    have h₁ : v 0 - v 1 = 0 := congrFun h 1
    exact ⟨by linear_combination h₀, by linear_combination h₀ + h₁⟩
  · rintro ⟨h₀, h₁⟩
    funext i
    fin_cases i
    · change v 0 + v 1 = 0
      linear_combination h₀
    · change v 0 - v 1 = 0
      linear_combination h₁ - h₀

/-- Over `ℚ` the kernel is 0. -/
theorem ker_sumDifference_rationals :
    LinearMap.ker (formulaLinearMap 2 2 rationals _
      (sumDifference_isLinear rationals)).hom = ⊥ := by
  refine (Submodule.eq_bot_iff _).2 fun v hv => ?_
  obtain ⟨h₀, h₁⟩ := (mem_ker_sumDifference rationals v).1 hv
  have h : (v 0 : ℚ) = 0 := by
    have h₂ : (2 : ℚ) * v 0 = 0 := h₁
    linarith
  funext i
  fin_cases i
  · exact h
  · exact h₀.trans ((congrArg Neg.neg h).trans neg_zero)

/-- Over `ℤ/2` the kernel is `{(0, 0), (1, 1)}`. -/
theorem ker_sumDifference_residue_two (v : Fin 2 → ZMod 2) :
    v ∈ LinearMap.ker (formulaLinearMap 2 2 (integersMod 2) _
        (sumDifference_isLinear (integersMod 2))).hom ↔ v = ![0, 0] ∨ v = ![1, 1] := by
  refine (mem_ker_sumDifference (integersMod 2) v).trans ?_
  have h : ∀ v : Fin 2 → ZMod 2, (v 1 = -v 0 ∧ 2 * v 0 = 0) ↔ (v = ![0, 0] ∨ v = ![1, 1]) := by
    decide
  exact h v

/-- Over `ℚ` the formulas `(x y, 0)` and `(x + 1, y)` are refused. -/
theorem refusals :
    ¬ IsLinearMap rationals (fun v : Fin 2 → ℚ => ![v 0 * v 1, 0]) ∧
      ¬ IsLinearMap rationals (fun v : Fin 2 → ℚ => ![v 0 + 1, v 1]) := by
  constructor
  · intro h
    have h₁ := congrFun (h.map_smul (2 : ℚ) ![1, 1]) 0
    change (2 * 1 : ℚ) * (2 * 1) = 2 * (1 * 1) at h₁
    norm_num at h₁
  · intro h
    have h₁ : (0 : ℚ) + 1 = 0 := congrFun h.map_zero 0
    norm_num at h₁

end CasCatalogue.Modules.FormulaLinearMapExamples
