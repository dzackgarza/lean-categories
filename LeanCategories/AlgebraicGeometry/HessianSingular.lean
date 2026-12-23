module

public import Mathlib.RingTheory.MvPolynomial.EulerIdentity
public import Mathlib.LinearAlgebra.Matrix.Rank

@[expose] public section

namespace LeanCategories.AlgebraicGeometry

open MvPolynomial Matrix

variable {σ : Type*} {k : Type*}


noncomputable def hessianAt [CommSemiring k] (F : MvPolynomial σ k) (p : σ → k) :
    Matrix σ σ k :=
  Matrix.of fun i j ↦ eval p (pderiv i (pderiv j F))


def IsSingularPoint [CommSemiring k] (F : MvPolynomial σ k) (p : σ → k) : Prop :=
  eval p F = 0 ∧ ∀ j, eval p (pderiv j F) = 0

variable [Fintype σ]


theorem vecMul_hessianAt_eq_zero [CommRing k] {F : MvPolynomial σ k} {n : ℕ} {p : σ → k}
    (hF : F.IsHomogeneous n) (hp : ∀ j, eval p (pderiv j F) = 0) :
    p ᵥ* hessianAt F p = 0 := by
  ext j
  have h := congr_arg (eval p) (hF.pderiv (i := j)).sum_X_mul_pderiv
  simp only [map_sum, map_mul, eval_X, map_nsmul, hp j, nsmul_zero] at h
  simpa [Matrix.vecMul, dotProduct, hessianAt] using h


theorem hessianAt_rank_le_of_pderiv_eq_zero [Field k] {F : MvPolynomial σ k} {n : ℕ}
    {p : σ → k} (hF : F.IsHomogeneous n) (hp : ∀ j, eval p (pderiv j F) = 0) (hp0 : p ≠ 0) :
    (hessianAt F p).rank ≤ Fintype.card σ - 1 := by
  classical
  set H := hessianAt F p
  have hker : p ∈ LinearMap.ker (Hᵀ.mulVecLin) := by
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, Matrix.mulVec_transpose]
    exact vecMul_hessianAt_eq_zero hF hp
  have hpos : 0 < Module.finrank k (LinearMap.ker (Hᵀ.mulVecLin)) :=
    Module.finrank_pos_iff_exists_ne_zero.mpr ⟨⟨p, hker⟩, fun h ↦ hp0 (congr_arg Subtype.val h)⟩
  have hrn := LinearMap.finrank_range_add_finrank_ker (Hᵀ.mulVecLin)
  rw [Module.finrank_fintype_fun_eq_card] at hrn
  rw [← Matrix.rank_transpose, ← Matrix.finrank_range_mulVecLin]
  omega


theorem hessianAt_rank_le_of_isSingularPoint [Field k] {F : MvPolynomial σ k} {n : ℕ}
    {p : σ → k} (hF : F.IsHomogeneous n) (hs : IsSingularPoint F p) (hp0 : p ≠ 0) :
    (hessianAt F p).rank ≤ Fintype.card σ - 1 :=
  hessianAt_rank_le_of_pderiv_eq_zero hF hs.2 hp0


theorem hessianAt_rank_le_two_of_singular [Field k] {F : MvPolynomial (Fin 3) k} {n : ℕ}
    {p : Fin 3 → k} (hF : F.IsHomogeneous n) (hs : IsSingularPoint F p) (hp0 : p ≠ 0) :
    (hessianAt F p).rank ≤ 2 := by
  simpa using hessianAt_rank_le_of_isSingularPoint hF hs hp0

end LeanCategories.AlgebraicGeometry
