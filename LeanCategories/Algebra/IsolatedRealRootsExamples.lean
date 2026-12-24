/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Algebra.IsolatedRealRoots
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.NormNum
public import Mathlib.Tactic.Ring

@[expose] public section

/-!
# Examples of isolated real roots
-/

open Polynomial

namespace LeanCategories.Algebra

private lemma sqrt2_mem : Real.sqrt 2 ∈ Set.Ioo ((1 : ℚ) : ℝ) ((2 : ℚ) : ℝ) := by
  have hsq : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have h1 : (1 : ℝ) < Real.sqrt 2 := by nlinarith [Real.sqrt_nonneg 2]
  have h2 : Real.sqrt 2 < (2 : ℝ) := by nlinarith [Real.sqrt_nonneg 2]
  constructor
  · exact_mod_cast h1
  · exact_mod_cast h2

private lemma aeval_sqrt2_sq_sub_two : aeval (Real.sqrt 2) (X ^ 2 - 2 : ℚ[X]) = 0 := by
  simp [map_ofNat, Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]

private lemma aeval_neg_sqrt2_sq_sub_two : aeval (-Real.sqrt 2) (X ^ 2 - 2 : ℚ[X]) = 0 := by
  simp [map_ofNat, Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]

/-- The root is `√2`. -/
theorem isolatesRealRoot_sq_sub_two : IsolatesRealRoot (X ^ 2 - 2) 1 2 := by
  refine ⟨X_pow_sub_C_ne_zero (by norm_num) 2, by norm_num, Real.sqrt 2,
    ⟨sqrt2_mem, aeval_sqrt2_sq_sub_two⟩, ?_⟩
  rintro x ⟨hx, hxe⟩
  norm_num at hx
  have hx2 : x ^ 2 = 2 := by
    have h := hxe
    simp [map_ofNat] at h
    linarith
  have hsqrt : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
  have hprod : (x - Real.sqrt 2) * (x + Real.sqrt 2) = 0 := by nlinarith
  rcases mul_eq_zero.mp hprod with h | h
  · linarith
  · have hpos : x + Real.sqrt 2 > 0 := by
      nlinarith [Real.sqrt_nonneg 2, hx.1]
    linarith

/-- The root `√2` is a double root of `(X ^ 2 - 2) ^ 2`. -/
theorem isolatesRealRoot_sq_sub_two_sq : IsolatesRealRoot ((X ^ 2 - 2) ^ 2) 1 2 := by
  refine ⟨pow_ne_zero 2 (X_pow_sub_C_ne_zero (by norm_num) 2), by norm_num, Real.sqrt 2,
    ⟨sqrt2_mem, ?_⟩, ?_⟩
  · simp [map_ofNat, Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  · rintro x ⟨hx, hxe⟩
    have hsquare : (aeval x (X ^ 2 - 2 : ℚ[X])) ^ 2 = 0 := by
      simpa using hxe
    have hroot : aeval x (X ^ 2 - 2 : ℚ[X]) = 0 := eq_zero_of_pow_eq_zero hsquare
    exact isolatesRealRoot_sq_sub_two.2.2.unique ⟨hx, hroot⟩
      ⟨sqrt2_mem, aeval_sqrt2_sq_sub_two⟩

/-- The root is `1`. The bounds `0` and `2` are roots too, and they do not lie in the open
interval. -/
theorem isolatesRealRoot_cubic : IsolatesRealRoot (X * (X - 1) * (X - 2)) 0 2 := by
  refine ⟨mul_ne_zero (mul_ne_zero X_ne_zero (X_sub_C_ne_zero 1))
    (X_sub_C_ne_zero 2), by norm_num, 1, ⟨⟨by norm_num, by norm_num⟩, ?_⟩, ?_⟩
  · simp [map_ofNat]
  · rintro x ⟨hx, hxe⟩
    norm_num at hx
    have heval : x * (x - 1) * (x - 2) = 0 := by
      simpa [map_ofNat] using hxe
    rcases mul_eq_zero.mp heval with h | h
    · rcases mul_eq_zero.mp h with h0 | h1
      · linarith [hx.1]
      · linarith
    · linarith [hx.2]

/-- The interval contains `√2` and `-√2`. -/
theorem not_isolatesRealRoot_sq_sub_two : ¬ IsolatesRealRoot (X ^ 2 - 2) (-2) 2 := by
  intro h
  have h2 : Real.sqrt 2 < (2 : ℝ) := by exact_mod_cast sqrt2_mem.2
  have hmem_pos : Real.sqrt 2 ∈ Set.Ioo (((-2 : ℚ) : ℝ)) ((2 : ℚ) : ℝ) := by
    constructor
    · have : (-2 : ℝ) < Real.sqrt 2 := by linarith [Real.sqrt_nonneg 2]
      exact_mod_cast this
    · exact_mod_cast h2
  have hmem_neg : -Real.sqrt 2 ∈ Set.Ioo (((-2 : ℚ) : ℝ)) ((2 : ℚ) : ℝ) := by
    constructor
    · have : (-2 : ℝ) < -Real.sqrt 2 := by linarith
      exact_mod_cast this
    · have : (-Real.sqrt 2 : ℝ) < 2 := by linarith [Real.sqrt_nonneg 2]
      exact_mod_cast this
  have e1 := h.2.2.choose_spec.2 (Real.sqrt 2) ⟨hmem_pos, aeval_sqrt2_sq_sub_two⟩
  have e2 := h.2.2.choose_spec.2 (-Real.sqrt 2) ⟨hmem_neg, aeval_neg_sqrt2_sq_sub_two⟩
  have hpos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  linarith

/-- The only root `0` is the lower bound. -/
theorem not_isolatesRealRoot_X : ¬ IsolatesRealRoot X 0 1 := by
  rintro ⟨_, _, x, ⟨hx, hxe⟩, _⟩
  norm_num at hx
  simp at hxe
  linarith [hx.1]

/-- The only root `1` is the upper bound. -/
theorem not_isolatesRealRoot_X_sub_one : ¬ IsolatesRealRoot (X - 1) 0 1 := by
  rintro ⟨_, _, x, ⟨hx, hxe⟩, _⟩
  norm_num at hx
  simp at hxe
  linarith [hx.2]

/-- Two different polynomials name the same number. -/
theorem value_sq_sub_two :
    IsolatedRealRoot.value ⟨(X ^ 2 - 2, 1, 2), isolatesRealRoot_sq_sub_two⟩ =
      IsolatedRealRoot.value ⟨((X ^ 2 - 2) ^ 2, 1, 2), isolatesRealRoot_sq_sub_two_sq⟩ := by
  exact IsolatedRealRoot.value_eq_value _ _ sqrt2_mem aeval_sqrt2_sq_sub_two
    sqrt2_mem (by simp [map_ofNat, Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)])

/-- The value of `(X (X - 1) (X - 2), 0, 2)` is `1`. -/
theorem value_cubic :
    IsolatedRealRoot.value ⟨(X * (X - 1) * (X - 2), 0, 2), isolatesRealRoot_cubic⟩ = 1 := by
  exact (IsolatedRealRoot.eq_value _ ⟨by norm_num, by norm_num⟩ (by simp [map_ofNat])).symm

end LeanCategories.Algebra
