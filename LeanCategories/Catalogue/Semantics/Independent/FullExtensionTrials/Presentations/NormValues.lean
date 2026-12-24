/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Presentations.Coordinates
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

@[expose] public section

/-!
# The norm in the two presentations

The norm of `a + b x` over ℤ is `a² - 2 b²`, and the norm of `c + d y` is `c² + 2 c d - d²`. The
isomorphism of the two rings preserves the norm. The elements `1 + x` and `y` have the norm -1.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- The isomorphism of the two rings preserves the norm. -/
theorem norm_comparison (z : RootTwo) :
    Algebra.norm ℤ (comparison z) = Algebra.norm ℤ z := by
  exact Algebra.norm_eq_of_algEquiv comparison.toIntAlgEquiv z

/-- The coordinates `(a, b)` of `a + b x` as an isomorphism of ℤ-modules. -/
noncomputable def coordinatesLinear : RootTwo ≃ₗ[ℤ] (Fin 2 → ℤ) where
  toFun z := ![(toZsqrtd z).re, (toZsqrtd z).im]
  invFun p := (p 0 : RootTwo) + (p 1 : RootTwo) * x
  map_add' := by
    intro z w
    ext i
    fin_cases i <;> simp
  map_smul' := by
    intro n z
    ext i
    rw [zsmul_eq_mul, map_mul, map_intCast]
    fin_cases i <;> simp
  left_inv := by
    intro z
    exact ofZsqrtd_toZsqrtd z
  right_inv := by
    intro p
    dsimp only
    rw [toZsqrtd_apply]
    ext i
    fin_cases i <;> rfl

/-- The norm of `a + b x` is `a² - 2 b²`. -/
theorem norm_rootTwo (a b : ℤ) :
    Algebra.norm ℤ ((a : RootTwo) + (b : RootTwo) * x) = a ^ 2 - 2 * b ^ 2 := by
  let B := Module.Basis.ofEquivFun coordinatesLinear
  have h0 : B 0 = 1 := by
    rw [show B 0 = coordinatesLinear.symm (Pi.single 0 1) from
      congrFun (Module.Basis.coe_ofEquivFun _) 0]
    change (((Pi.single 0 1 : Fin 2 → ℤ) 0 : ℤ) : RootTwo) +
      (((Pi.single 0 1 : Fin 2 → ℤ) 1 : ℤ) : RootTwo) * x = 1
    simp
  have h1 : B 1 = x := by
    rw [show B 1 = coordinatesLinear.symm (Pi.single 1 1) from
      congrFun (Module.Basis.coe_ofEquivFun _) 1]
    change (((Pi.single 1 1 : Fin 2 → ℤ) 0 : ℤ) : RootTwo) +
      (((Pi.single 1 1 : Fin 2 → ℤ) 1 : ℤ) : RootTwo) * x = x
    simp
  have e1 : ((a : RootTwo) + (b : RootTwo) * x) * x =
      ((2 * b : ℤ) : RootTwo) + (a : RootTwo) * x := by
    push_cast
    linear_combination (b : RootTwo) * x_sq
  have r (z : RootTwo) (i : Fin 2) : B.repr z i = coordinatesLinear z i := rfl
  rw [Algebra.norm_eq_matrix_det B, Matrix.det_fin_two]
  simp only [Algebra.leftMulMatrix_eq_repr_mul, h0, h1, mul_one, e1, r, coordinatesLinear,
    LinearEquiv.coe_mk, LinearMap.coe_mk, AddHom.coe_mk, toZsqrtd_apply]
  simp
  ring

/-- The norm of `c + d y` is `c² + 2 c d - d²`. -/
theorem norm_shifted (c d : ℤ) :
    Algebra.norm ℤ ((c : Shifted) + (d : Shifted) * y) = c ^ 2 + 2 * c * d - d ^ 2 := by
  have h : comparison ((c + d : ℤ) + (d : RootTwo) * x) = (c : Shifted) + (d : Shifted) * y := by
    rw [comparison_coordinates, add_sub_cancel_right]
  rw [← h, norm_comparison, norm_rootTwo]
  ring

/-- The elements `1 + x` and `y`, which correspond, have the norm -1. -/
theorem norm_unit : Algebra.norm ℤ (1 + x) = -1 ∧ Algebra.norm ℤ y = -1 := by
  have h := norm_rootTwo 1 1
  have h' := norm_shifted 0 1
  norm_num at h h'
  exact ⟨h, h'⟩

end CasCatalogue.Independent.FullExtensionTrials.Presentations
