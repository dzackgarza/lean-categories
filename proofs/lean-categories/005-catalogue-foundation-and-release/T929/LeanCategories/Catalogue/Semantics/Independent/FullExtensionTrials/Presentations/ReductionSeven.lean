/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Presentations.Isomorphism
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Presentations.ResiduesSeven
public import Mathlib.RingTheory.Ideal.Quotient.Operations

@[expose] public section

/-!
# The reduction modulo 7 of the two presentations

The isomorphism of the two rings gives an isomorphism of their reductions modulo 7. The ring
homomorphisms from `ℤ[x]/(x² - 2)` to ℤ/7 send `x` to 3 or 4. The homomorphism with the value `r` at
`x` corresponds to the homomorphism with the value `r + 1` at `y`.
-/

open Polynomial

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- The isomorphism of the two reductions modulo 7. -/
noncomputable def reductionComparison :
    RootTwo ⧸ Ideal.span {(7 : RootTwo)} ≃+* Shifted ⧸ Ideal.span {(7 : Shifted)} :=
  Ideal.quotientEquiv _ _ comparison (by
    rw [Ideal.map_span, Set.image_singleton]
    congr 2
    exact (map_ofNat comparison 7).symm
  )

/-- The isomorphism is compatible with the reductions of the elements. -/
theorem reductionComparison_mk (z : RootTwo) :
    reductionComparison (Ideal.Quotient.mk _ z) = Ideal.Quotient.mk _ (comparison z) := by
  rfl

/-- The homomorphism from `ℤ[x]/(x² - 2)` to ℤ/7 with the value `r` at `x`. -/
noncomputable def residue (r : ZMod 7) (h : r ^ 2 - 2 = 0) : RootTwo →+* ZMod 7 :=
  AdjoinRoot.lift (algebraMap ℤ (ZMod 7)) r (by
    simpa only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_ofNat] using h
  )

/-- The homomorphism from `ℤ[y]/(y² - 2y - 1)` to ℤ/7 with the value `s` at `y`. -/
noncomputable def residueShifted (s : ZMod 7) (h : s ^ 2 - 2 * s - 1 = 0) : Shifted →+* ZMod 7 :=
  AdjoinRoot.lift (algebraMap ℤ (ZMod 7)) s (by
    simpa only [eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_ofNat, eval₂_one] using h
  )

/-- The value at `x` is `r`. -/
theorem residue_x (r : ZMod 7) (h : r ^ 2 - 2 = 0) : residue r h x = r := by
  exact AdjoinRoot.lift_root _

/-- The value at `y` is `s`. -/
theorem residueShifted_y (s : ZMod 7) (h : s ^ 2 - 2 * s - 1 = 0) :
    residueShifted s h y = s := by
  exact AdjoinRoot.lift_root _

/-- The homomorphisms for `r` and for `r + 1` correspond under the isomorphism of the rings. -/
theorem residueShifted_comparison (r : ZMod 7) (h : r ^ 2 - 2 = 0) (z : RootTwo) :
    residueShifted (r + 1) ((root_iff_succ_root r).mp h) (comparison z) = residue r h z := by
  have key : (residueShifted (r + 1) ((root_iff_succ_root r).mp h)).comp forward = residue r h := by
    refine AdjoinRoot.ringHom_ext (RingHom.ext_int _ _) ?_
    change residueShifted (r + 1) ((root_iff_succ_root r).mp h) (forward x) = residue r h x
    rw [forward_x, map_sub, map_one, residueShifted_y, residue_x, add_sub_cancel_right]
  exact DFunLike.congr_fun key z

/-- Every homomorphism from `ℤ[x]/(x² - 2)` to ℤ/7 sends `x` to 3 or 4. -/
theorem hom_x_eq (φ : RootTwo →+* ZMod 7) : φ x = 3 ∨ φ x = 4 := by
  rw [← roots_first_seven, ← map_pow, x_sq, map_ofNat, sub_self]

/-- Every homomorphism from `ℤ[y]/(y² - 2y - 1)` to ℤ/7 sends `y` to 4 or 5. -/
theorem hom_y_eq (φ : Shifted →+* ZMod 7) : φ y = 4 ∨ φ y = 5 := by
  rw [← roots_second_seven, ← map_pow, y_sq, map_add, map_mul, map_one, map_ofNat]
  ring

end CasCatalogue.Independent.FullExtensionTrials.Presentations
