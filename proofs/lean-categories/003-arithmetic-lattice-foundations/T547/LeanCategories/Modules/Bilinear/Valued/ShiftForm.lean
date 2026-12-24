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
    shiftBilinMap (Finsupp.single i 1) y = y (i + 1) := by --[
  simp [shiftBilinMap]
--]

theorem shiftBilinMap_single_right (x : ℕ →₀ ℚ) (i : ℕ) :
    shiftBilinMap x (Finsupp.single (i + 1) 1) = x i := by --[
  classical
  simpa [shiftBilinMap, Finsupp.sum, Finsupp.single_apply] using fun h => h.symm
--]

theorem ker_shiftBilinMap : LinearMap.ker shiftBilinMap = ⊥ := by --[
  refine LinearMap.ker_eq_bot'.mpr fun x hx => Finsupp.ext fun i => ?_
  rw [← shiftBilinMap_single_right x i, hx]
  rfl
--]

theorem ker_flip_shiftBilinMap :
    LinearMap.ker shiftBilinMap.flip = Submodule.span ℚ {Finsupp.single 0 1} := by --[
  refine le_antisymm (fun y hy => ?_) ?_
  · refine Submodule.mem_span_singleton.mpr ⟨y 0, Finsupp.ext fun i => ?_⟩
    cases i with
    | zero => simp
    | succ i =>
      have h : y (i + 1) = 0 :=
        (shiftBilinMap_single_left i y).symm.trans (LinearMap.congr_fun hy (Finsupp.single i 1))
      simp [h]
  · refine Submodule.span_le.mpr (Set.singleton_subset_iff.mpr (LinearMap.ext fun x => ?_))
    simp [shiftBilinMap, Finsupp.sum]
--]

theorem shiftForm_leftRadical : shiftForm.leftRadical = ⊥ := by --[
  exact ker_shiftBilinMap
--]

theorem shiftForm_rightRadical :
    shiftForm.rightRadical = Submodule.span ℚ {(Finsupp.single 0 1 : ℕ →₀ ℚ)} := by --[
  exact ker_flip_shiftBilinMap
--]

theorem shiftForm_isLeftNondegenerate : shiftForm.IsLeftNondegenerate := by --[
  exact shiftForm.isLeftNondegenerate_iff_leftRadical_eq_bot.mpr shiftForm_leftRadical
--]

theorem shiftForm_not_isRightNondegenerate : ¬ shiftForm.IsRightNondegenerate := by --[
  rw [BilinModuleCat.isRightNondegenerate_iff_rightRadical_eq_bot, shiftForm_rightRadical]
  intro h
  have h' : (Finsupp.single 0 1 : ℕ →₀ ℚ) = 0 := Submodule.span_singleton_eq_bot.mp h
  simp at h'
--]

end LeanCategories.Modules.Bilinear.Valued
