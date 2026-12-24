/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.Bilinear.Valued.Fixed
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Data.ZMod.Basic

@[expose] public section

/-!
# Alternating, skew-symmetric and reflexive forms

An alternating form is skew-symmetric. The converse holds when the values have no element of order
two, and it fails for the form `x y mod 2` on `ℤ`. Symmetric forms and alternating forms are
reflexive: `b (x, y) = 0` implies `b (y, x) = 0`.
-/

namespace LeanCategories.Modules.Bilinear.Valued

universe u

variable {R : Type u} [CommRing R] {W : Type u} [AddCommGroup W] [Module R W]

/-- A form is reflexive if orthogonality is symmetric. -/
def BilinModuleCat.IsReflexive (L : BilinModuleCat R W) : Prop :=
  ∀ x y, L.pairing x y = 0 → L.pairing y x = 0

/-- A symmetric form is reflexive. -/
theorem isReflexive_of_isSymmetric (L : BilinModuleCat R W) (h : L.IsSymmetric) :
    L.IsReflexive := by
  intro x y hxy
  rw [← hxy]
  exact h y x

/-- A skew-symmetric form is reflexive. -/
theorem isReflexive_of_isSkewSymmetric (L : BilinModuleCat R W) (h : L.IsSkewSymmetric) :
    L.IsReflexive := by
  intro x y hxy
  have h2 : L.pairing y x = -L.pairing x y := h y x
  rw [h2, hxy, neg_zero]

/-- If the values have no element of order two, then a skew-symmetric form is alternating. -/
theorem isAlternating_of_isSkewSymmetric (L : BilinModuleCat R W) (h : L.IsSkewSymmetric)
    (hW : ∀ w : W, w + w = 0 → w = 0) : L.IsAlternating := by
  intro x
  apply hW
  have h2 : L.pairing x x = -L.pairing x x := h x x
  exact add_eq_zero_iff_eq_neg.2 h2

/-- The form `x y mod 2` on `ℤ`. -/
noncomputable def productModTwo : BilinModuleCat ℤ (ZMod 2) :=
  BilinModuleCat.ofBilinMap
    ((LinearMap.mul ℤ ℤ).compr₂ (Int.castAddHom (ZMod 2)).toIntLinearMap)

/-- The form `x y mod 2` is skew-symmetric and not alternating. -/
theorem productModTwo_skew_not_alternating :
    productModTwo.IsSkewSymmetric ∧ ¬ productModTwo.IsAlternating := by
  constructor
  · intro x y
    let a : ℤ := x
    let b : ℤ := y
    change ((a * b : ℤ) : ZMod 2) = -((b * a : ℤ) : ZMod 2)
    rw [mul_comm, ZMod.neg_eq_self_mod_two]
  · intro h
    have h1 : ((1 * 1 : ℤ) : ZMod 2) = 0 := h (show productModTwo.carrier from (1 : ℤ))
    revert h1
    decide

end LeanCategories.Modules.Bilinear.Valued
