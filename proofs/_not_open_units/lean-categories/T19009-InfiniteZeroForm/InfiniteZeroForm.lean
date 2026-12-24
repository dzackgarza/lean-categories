/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.Basic
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic

@[expose] public section

/-!
# A projective module of infinite rank with the zero form

The objects of `LatticeCat R R` are projective modules with a symmetric form. The rank can be
infinite and the form can be zero.
-/

open CategoryTheory
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

/-- The free module `ℤ^(ℕ)` with the zero form. -/
noncomputable def infiniteZeroForm : LatticeCat ℤ ℤ where
  obj := BilinModuleCat.ofBilinMap (0 : (ℕ →₀ ℤ) →ₗ[ℤ] (ℕ →₀ ℤ) →ₗ[ℤ] ℤ)
  property := by
    --PROOF
    refine ⟨?_, fun _ _ => rfl⟩
    change Module.Projective ℤ (ℕ →₀ ℤ)
    infer_instance
    --QED

/-- The module of `infiniteZeroForm` is not finite. -/
theorem infiniteZeroForm_not_finite :
    ¬ Module.Finite ℤ infiniteZeroForm.obj.carrier := by
  --PROOF
  intro h
  have : Module.Finite ℤ (ℕ →₀ ℤ) := h
  exact not_finite_iff_infinite.mpr inferInstance (Module.Finite.finite_basis
    (Finsupp.basisSingleOne (R := ℤ) (ι := ℕ)))
  --QED

/-- The form of `infiniteZeroForm` is zero, and its module is not. -/
theorem infiniteZeroForm_degenerate :
    (∀ x y, infiniteZeroForm.obj.pairing x y = 0) ∧
      ∃ x : infiniteZeroForm.obj.carrier, x ≠ 0 := by
  --PROOF
  refine ⟨fun _ _ => rfl, (Finsupp.single 0 1 : ℕ →₀ ℤ), ?_⟩
  exact Finsupp.single_ne_zero.mpr one_ne_zero
  --QED

end LeanCategories.Lattices.Valued
