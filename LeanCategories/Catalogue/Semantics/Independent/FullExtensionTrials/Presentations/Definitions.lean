/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.Tactic.LinearCombination

@[expose] public section

/-!
# Two presentations of one ring, and a map from a third

The rings are `ℤ[x]/(x² - 2)`, `ℤ[y]/(y² - 2y - 1)` and `ℤ[u]/(u² - 8)`. The maps are `x ↦ y - 1`,
`y ↦ x + 1` and `u ↦ 2x`.
-/

open Polynomial

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- The ring `ℤ[x]/(x² - 2)`. -/
abbrev RootTwo : Type := AdjoinRoot (X ^ 2 - 2 : ℤ[X])

/-- The ring `ℤ[y]/(y² - 2y - 1)`. -/
abbrev Shifted : Type := AdjoinRoot (X ^ 2 - 2 * X - 1 : ℤ[X])

/-- The ring `ℤ[u]/(u² - 8)`. -/
abbrev RootEight : Type := AdjoinRoot (X ^ 2 - 8 : ℤ[X])

/-- The class `x`. -/
noncomputable def x : RootTwo := AdjoinRoot.root _

/-- The class `y`. -/
noncomputable def y : Shifted := AdjoinRoot.root _

/-- The class `u`. -/
noncomputable def u : RootEight := AdjoinRoot.root _

/-- The relation `x² = 2`. -/
theorem x_sq : x ^ 2 = 2 := by
  have h := AdjoinRoot.eval₂_root (X ^ 2 - 2 : ℤ[X])
  simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_ofNat] at h
  simpa [x, sub_eq_zero] using h

/-- The relation `y² = 2y + 1`. -/
theorem y_sq : y ^ 2 = 2 * y + 1 := by
  have h : y ^ 2 - 2 * y - 1 = 0 := by
    have h' := AdjoinRoot.eval₂_root (X ^ 2 - 2 * X - 1 : ℤ[X])
    simp only [eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_ofNat, eval₂_one] at h'
    simpa [y] using h'
  linear_combination h

/-- The element `y - 1` is a root of `x² - 2`. -/
theorem forward_relation :
    (X ^ 2 - 2 : ℤ[X]).eval₂ (algebraMap ℤ Shifted) (y - 1) = 0 := by
  have h : (X ^ 2 - 2 : ℤ[X]).eval₂ (algebraMap ℤ Shifted) (y - 1) =
      (y - 1) ^ 2 - 2 := by
    simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_ofNat]
  rw [h]
  linear_combination y_sq

/-- The element `x + 1` is a root of `y² - 2y - 1`. -/
theorem backward_relation :
    (X ^ 2 - 2 * X - 1 : ℤ[X]).eval₂ (algebraMap ℤ RootTwo) (x + 1) = 0 := by
  have h : (X ^ 2 - 2 * X - 1 : ℤ[X]).eval₂ (algebraMap ℤ RootTwo) (x + 1) =
      (x + 1) ^ 2 - 2 * (x + 1) - 1 := by
    simp only [eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_ofNat, eval₂_one]
  rw [h]
  linear_combination x_sq

/-- The element `2x` is a root of `u² - 8`. -/
theorem directed_relation :
    (X ^ 2 - 8 : ℤ[X]).eval₂ (algebraMap ℤ RootTwo) (2 * x) = 0 := by
  have h : (X ^ 2 - 8 : ℤ[X]).eval₂ (algebraMap ℤ RootTwo) (2 * x) =
      (2 * x) ^ 2 - 8 := by
    simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_ofNat]
  rw [h]
  linear_combination 4 * x_sq

/-- The map `ℤ[x]/(x² - 2) → ℤ[y]/(y² - 2y - 1)`, `x ↦ y - 1`. -/
noncomputable def forward : RootTwo →+* Shifted :=
  AdjoinRoot.lift (algebraMap ℤ Shifted) (y - 1) forward_relation

/-- The map `ℤ[y]/(y² - 2y - 1) → ℤ[x]/(x² - 2)`, `y ↦ x + 1`. -/
noncomputable def backward : Shifted →+* RootTwo :=
  AdjoinRoot.lift (algebraMap ℤ RootTwo) (x + 1) backward_relation

/-- The map `ℤ[u]/(u² - 8) → ℤ[x]/(x² - 2)`, `u ↦ 2x`. -/
noncomputable def directed : RootEight →+* RootTwo :=
  AdjoinRoot.lift (algebraMap ℤ RootTwo) (2 * x) directed_relation

@[simp] theorem forward_x : forward x = y - 1 := AdjoinRoot.lift_root forward_relation

@[simp] theorem backward_y : backward y = x + 1 := AdjoinRoot.lift_root backward_relation

@[simp] theorem directed_u : directed u = 2 * x := AdjoinRoot.lift_root directed_relation

end CasCatalogue.Independent.FullExtensionTrials.Presentations
