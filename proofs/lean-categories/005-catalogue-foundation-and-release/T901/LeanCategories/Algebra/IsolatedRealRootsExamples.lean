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

/-- The root is `√2`. -/
theorem isolatesRealRoot_sq_sub_two : IsolatesRealRoot (X ^ 2 - 2) 1 2 := by --[
  have hs : √2 ^ 2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
  have hp : 0 ≤ √(2 : ℝ) := Real.sqrt_nonneg 2
  refine ⟨X_pow_sub_C_ne_zero two_pos 2, by norm_num, √2, ⟨⟨?_, ?_⟩, ?_⟩, ?_⟩
  · push_cast; nlinarith
  · push_cast; nlinarith
  · simp [hs, map_ofNat]
  · rintro y ⟨⟨h1, h2⟩, h3⟩
    have h4 : y ^ 2 = 2 := by simpa [sub_eq_zero, map_ofNat] using h3
    push_cast at h1
    have h5 : (y - √2) * (y + √2) = 0 := by linear_combination h4 - hs
    rcases mul_eq_zero.mp h5 with h | h
    · linarith
    · linarith
--]

/-- The root `√2` is a double root of `(X ^ 2 - 2) ^ 2`. -/
theorem isolatesRealRoot_sq_sub_two_sq : IsolatesRealRoot ((X ^ 2 - 2) ^ 2) 1 2 := by --[
  obtain ⟨h0, h1, x, ⟨hx, hx'⟩, hu⟩ := isolatesRealRoot_sq_sub_two
  refine ⟨pow_ne_zero 2 h0, h1, x, ⟨hx, by rw [map_pow, hx', zero_pow two_ne_zero]⟩, ?_⟩
  rintro y ⟨hy, hy'⟩
  exact hu y ⟨hy, by rw [map_pow] at hy'; exact pow_eq_zero_iff two_ne_zero |>.mp hy'⟩
--]

/-- The root is `1`. The bounds `0` and `2` are roots too, and they do not lie in the open
interval. -/
theorem isolatesRealRoot_cubic : IsolatesRealRoot (X * (X - 1) * (X - 2)) 0 2 := by --[
  refine ⟨mul_ne_zero (mul_ne_zero X_ne_zero (X_sub_C_ne_zero 1)) (X_sub_C_ne_zero 2),
    by norm_num, 1, ⟨by norm_num, by simp⟩, ?_⟩
  rintro y ⟨⟨h1, h2⟩, h3⟩
  push_cast at h1 h2
  have h4 : y * (y - 1) * (y - 2) = 0 := by simpa [map_ofNat] using h3
  rcases mul_eq_zero.mp h4 with h | h
  · rcases mul_eq_zero.mp h with h | h
    · linarith
    · linarith
  · linarith
--]

/-- The interval contains `√2` and `-√2`. -/
theorem not_isolatesRealRoot_sq_sub_two : ¬ IsolatesRealRoot (X ^ 2 - 2) (-2) 2 := by --[
  rintro ⟨-, -, h⟩
  have hs : √2 ^ 2 = (2 : ℝ) := Real.sq_sqrt (by norm_num)
  have hp : 0 < √(2 : ℝ) := Real.sqrt_pos.mpr two_pos
  have h2 : √(2 : ℝ) < 2 := by nlinarith
  have := h.unique (y₁ := √2) (y₂ := -√2)
    ⟨⟨by push_cast; linarith, by push_cast; linarith⟩, by simp [hs, map_ofNat]⟩
    ⟨⟨by push_cast; linarith, by push_cast; linarith⟩, by simp [hs, map_ofNat]⟩
  linarith
--]

/-- The only root `0` is the lower bound. -/
theorem not_isolatesRealRoot_X : ¬ IsolatesRealRoot X 0 1 := by --[
  rintro ⟨-, -, x, ⟨⟨h1, -⟩, h3⟩, -⟩
  simp at h1 h3
  linarith
--]

/-- The only root `1` is the upper bound. -/
theorem not_isolatesRealRoot_X_sub_one : ¬ IsolatesRealRoot (X - 1) 0 1 := by --[
  rintro ⟨-, -, x, ⟨⟨-, h2⟩, h3⟩, -⟩
  simp [sub_eq_zero] at h2 h3
  linarith
--]

/-- Two different polynomials name the same number. -/
theorem value_sq_sub_two :
    IsolatedRealRoot.value ⟨(X ^ 2 - 2, 1, 2), isolatesRealRoot_sq_sub_two⟩ =
      IsolatedRealRoot.value ⟨((X ^ 2 - 2) ^ 2, 1, 2), isolatesRealRoot_sq_sub_two_sq⟩ := by --[
  refine IsolatedRealRoot.eq_value ⟨((X ^ 2 - 2) ^ 2, 1, 2), isolatesRealRoot_sq_sub_two_sq⟩
    (IsolatedRealRoot.value_mem ⟨(X ^ 2 - 2, 1, 2), isolatesRealRoot_sq_sub_two⟩) ?_
  have := IsolatedRealRoot.aeval_value ⟨(X ^ 2 - 2, 1, 2), isolatesRealRoot_sq_sub_two⟩
  change aeval _ ((X ^ 2 - 2 : ℚ[X]) ^ 2) = 0
  rw [map_pow, this, zero_pow two_ne_zero]
--]

/-- The value of `(X (X - 1) (X - 2), 0, 2)` is `1`. -/
theorem value_cubic :
    IsolatedRealRoot.value ⟨(X * (X - 1) * (X - 2), 0, 2), isolatesRealRoot_cubic⟩ = 1 := by --[
  refine (IsolatedRealRoot.eq_value
    ⟨(X * (X - 1) * (X - 2), 0, 2), isolatesRealRoot_cubic⟩ ?_ ?_).symm
  · norm_num
  · simp
--]

end LeanCategories.Algebra
