/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.Bilinear.Valued.Fixed
public import Mathlib.LinearAlgebra.Finsupp.LSum

@[expose] public section

/-!
# A bilinear form that is left but not right nondegenerate

On the rational vector space with basis `e 0, e 1, e 2, …` let `b x y = ∑ i, x i * y (i + 1)`. The
left radical of `b` is zero and its right radical is the line of `e 0`. The infinite dimension is
needed: a form on a finite free module over a domain, with values in the domain, has zero left
radical exactly when its Gram determinant is not zero, and then its right radical is zero too.
-/

namespace LeanCategories.Modules.Bilinear.Valued

/-- The bilinear map `b x y = ∑ i, x i * y (i + 1)` on the finitely supported sequences of rational
numbers. -/
noncomputable def shiftBilinMap : LinearMap.BilinMap ℚ (ℕ →₀ ℚ) ℚ :=
  Finsupp.lsum ℚ fun i => LinearMap.toSpanSingleton ℚ ((ℕ →₀ ℚ) →ₗ[ℚ] ℚ)
    (FunLike.evalLinearMap ℚ (ℕ →₀ ℚ) (i + 1))

/-- The formed module of `shiftBilinMap`. -/
noncomputable def shiftForm : BilinModuleCat ℚ ℚ :=
  BilinModuleCat.ofBilinMap shiftBilinMap

theorem shiftBilinMap_single_left (i : ℕ) (y : ℕ →₀ ℚ) :
    shiftBilinMap (Finsupp.single i 1) y = y (i + 1) := by
  simp [shiftBilinMap]

theorem shiftBilinMap_single_right (x : ℕ →₀ ℚ) (i : ℕ) :
    shiftBilinMap x (Finsupp.single (i + 1) 1) = x i := by
  induction x using Finsupp.induction_linear with
  | zero => simp [shiftBilinMap]
  | add f g hf hg => simp [map_add, hf, hg]
  | single j a =>
      by_cases h : j = i
      · rw [h]
        simp [shiftBilinMap]
      · have h' : i ≠ j := fun hij => h hij.symm
        simp [shiftBilinMap, h, h']

theorem ker_shiftBilinMap : LinearMap.ker shiftBilinMap = ⊥ := by
  rw [LinearMap.ker_eq_bot']
  intro x hx
  ext i
  have h := LinearMap.congr_fun hx (Finsupp.single (i + 1) 1)
  rw [shiftBilinMap_single_right] at h
  simpa using h

theorem ker_flip_shiftBilinMap :
    LinearMap.ker shiftBilinMap.flip = Submodule.span ℚ {Finsupp.single 0 1} := by
  apply le_antisymm
  · intro y hy
    rw [Submodule.mem_span_singleton]
    refine ⟨y 0, ?_⟩
    ext n
    cases n with
    | zero => simp
    | succ i =>
      have h := LinearMap.congr_fun hy (Finsupp.single i 1)
      change shiftBilinMap (Finsupp.single i 1) y = 0 at h
      rw [shiftBilinMap_single_left] at h
      simpa using h.symm
  · rw [Submodule.span_le]
    intro y hy
    rw [Set.mem_singleton_iff] at hy
    subst hy
    change shiftBilinMap.flip (Finsupp.single 0 1) = 0
    apply LinearMap.ext
    intro x
    change shiftBilinMap x (Finsupp.single 0 1) = 0
    simp [shiftBilinMap]

theorem shiftForm_leftRadical : shiftForm.leftRadical = ⊥ := by
  exact ker_shiftBilinMap

theorem shiftForm_rightRadical :
    shiftForm.rightRadical = Submodule.span ℚ {(Finsupp.single 0 1 : ℕ →₀ ℚ)} := by
  exact ker_flip_shiftBilinMap

theorem shiftForm_isLeftNondegenerate : shiftForm.IsLeftNondegenerate := by
  rw [BilinModuleCat.isLeftNondegenerate_iff_leftRadical_eq_bot]
  exact shiftForm_leftRadical

theorem shiftForm_not_isRightNondegenerate : ¬ shiftForm.IsRightNondegenerate := by
  intro h
  have hbot : shiftForm.rightRadical = ⊥ :=
    (BilinModuleCat.isRightNondegenerate_iff_rightRadical_eq_bot shiftForm).mp h
  rw [shiftForm_rightRadical] at hbot
  have hzero : (Finsupp.single 0 1 : ℕ →₀ ℚ) = 0 :=
    Submodule.span_singleton_eq_bot.mp hbot
  exact one_ne_zero (Finsupp.single_eq_zero.mp hzero)

end LeanCategories.Modules.Bilinear.Valued
