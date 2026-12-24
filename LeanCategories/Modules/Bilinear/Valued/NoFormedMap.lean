/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.Bilinear.Valued.Total
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Data.Rat.Defs
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith

@[expose] public section

/-!
# Functions that are no bilinear maps and linear maps that are no formed maps

The shift `x ↦ x + 1` of the rational numbers is not additive, and the sum `(x, y) ↦ x + y` is not
bilinear. The modules `ℤ` with `b (x, y) = x y` and with `b (x, y) = 2 x y` have the same rank, but
there is no formed map between them over the identity of the values: `1 = 2 n ^ 2` and
`2 = n ^ 2` have no solution in `ℤ`.
-/

open CategoryTheory

namespace LeanCategories.Modules.Bilinear.Valued

/-- The shift by 1 is not additive. -/
theorem shift_not_additive : ¬ ∀ x y : ℚ, (x + y) + 1 = (x + 1) + (y + 1) := by
  intro h
  exact absurd (h 0 0) (by norm_num)

/-- The sum of two rational numbers is not a bilinear function of them. -/
theorem sum_not_bilinear : ¬ IsBilinearMap ℚ (fun x y : ℚ => x + y) := by
  intro h
  have h2 := h.smul_left 2 1 1
  norm_num at h2

/-- The form `b (x, y) = a x y` on `ℤ`. -/
noncomputable def scaledIntForm (a : ℤ) : BilinModuleCat ℤ ℤ :=
  BilinModuleCat.ofBilinMap (a • LinearMap.mul ℤ ℤ)

/-- The value of the form. -/
theorem scaledIntForm_pairing (a x y : ℤ) :
    (scaledIntForm a).pairing (show (scaledIntForm a).carrier from x) y = a * (x * y) := by
  rfl

/-- A formed map from `b (x, y) = a x y` to `c x y` over the identity of `ℤ` gives an integer `n`
with `a = c n ^ 2`. -/
theorem exists_square_of_hom {a c : ℤ} (f : scaledIntForm a ⟶ scaledIntForm c) :
    ∃ n : ℤ, a = c * (n * n) := by
  let one : (scaledIntForm a).carrier := (1 : ℤ)
  refine ⟨BilinModuleCat.underlyingMap f one, ?_⟩
  have h := BilinModuleCat.map_pairing f one one
  have h1 : (scaledIntForm a).pairing one one = a := by
    change a * (1 * 1) = a
    ring
  exact (h.trans h1).symm

/-- There is no formed map from `x y` to `2 x y` and none from `2 x y` to `x y` over the identity
of the values. -/
theorem no_hom_one_two :
    IsEmpty (scaledIntForm 1 ⟶ scaledIntForm 2) ∧
      IsEmpty (scaledIntForm 2 ⟶ scaledIntForm 1) := by
  constructor
  · refine ⟨fun f => ?_⟩
    obtain ⟨n, hn⟩ := exists_square_of_hom f
    omega
  · refine ⟨fun f => ?_⟩
    obtain ⟨n, hn⟩ := exists_square_of_hom f
    have h1 : n < 2 := by nlinarith
    have h2 : -2 < n := by nlinarith
    interval_cases n <;> omega

end LeanCategories.Modules.Bilinear.Valued
