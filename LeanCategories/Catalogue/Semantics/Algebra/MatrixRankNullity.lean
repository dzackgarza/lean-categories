/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.LinearAlgebra
public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.LinearAlgebra.Matrix.Rank

@[expose] public section

/-!
# The rank and the kernel of a matrix over a field

The rank of an `n × n` matrix over a field is the dimension of the image of its linear map, and the
dimension of the kernel is `n` minus the rank. Over `ℚ` the matrix (1, 2; 2, 4) has rank 1.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.MatrixRankNullity

open LinearAlgebra NamedCommutativeRings

/-- The rank plus the dimension of the kernel is `n`. -/
theorem rank_add_finrank_ker (n : ℕ) (K : Type) [Field K] (M : Matrix (Fin n) (Fin n) K) :
    (rank n (CommRingCat.of K) M : ℕ) +
      Module.finrank K (LinearMap.ker (matrixLinearMap n (CommRingCat.of K) M).hom) = n := by
  refine (congrArg (· + _) (rank_matrixLinearMap n (CommRingCat.of K) M)).trans ?_
  refine (LinearMap.finrank_range_add_finrank_ker M.mulVecLin).trans ?_
  rw [Module.finrank_fintype_fun_eq_card, Fintype.card_fin]

/-- The rank is `n` exactly when the determinant is not 0. -/
theorem rank_eq_size_iff (n : ℕ) (K : Type) [Field K] (M : Matrix (Fin n) (Fin n) K) :
    (rank n (CommRingCat.of K) M : ℕ) = n ↔ (det n (CommRingCat.of K) M : K) ≠ 0 := by
  change M.rank = n ↔ M.det ≠ 0
  constructor
  · intro h
    have hs : Function.Surjective M.mulVecLin := by
      rw [← LinearMap.range_eq_top]
      apply Submodule.eq_top_of_finrank_eq
      rw [Module.finrank_fintype_fun_eq_card, Fintype.card_fin]
      exact (Matrix.finrank_range_mulVecLin (A := M)).trans h
    have hu : IsUnit M := Matrix.mulVec_surjective_iff_isUnit.1 hs
    exact ((Matrix.isUnit_iff_isUnit_det M).1 hu).ne_zero
  · intro h
    have hu : IsUnit M := (Matrix.isUnit_iff_isUnit_det M).2 (isUnit_iff_ne_zero.2 h)
    exact (Matrix.rank_of_isUnit M hu).trans (Fintype.card_fin n)

/-- Over `ℚ` the matrix (1, 2; 2, 4) has rank 1. -/
theorem rank_dependent_rows :
    (rank 2 rationals (!![1, 2; 2, 4] : Matrix (Fin 2) (Fin 2) ℚ) : ℕ) = 1 := by
  have h : (!![1, 2; 2, 4] : Matrix (Fin 2) (Fin 2) ℚ) = Matrix.vecMulVec ![1, 2] ![1, 2] := by
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Matrix.vecMulVec_apply]
  apply le_antisymm
  · change (!![1, 2; 2, 4] : Matrix (Fin 2) (Fin 2) ℚ).rank ≤ 1
    rw [h]
    exact Matrix.rank_vecMulVec_le _ _
  · refine Nat.one_le_iff_ne_zero.2 fun h0 => ?_
    have h0' : (!![1, 2; 2, 4] : Matrix (Fin 2) (Fin 2) ℚ).rank = 0 := h0
    have hr := (Matrix.finrank_range_mulVecLin (A := !![1, 2; 2, (4 : ℚ)])).trans h0'
    have hz := LinearMap.range_eq_bot.1 (Submodule.finrank_eq_zero.1 hr)
    have h1 := congrFun (LinearMap.congr_fun hz ![1, 0]) 0
    simp [Matrix.mulVec, dotProduct] at h1

/-- The span of (1, 0), (0, 1) and (1, 1) in `ℚ²` has dimension 2. -/
theorem finrank_span_three :
    Module.finrank ℚ (Submodule.span ℚ {![1, 0], ![0, 1], ![1, 1]} :
      Submodule ℚ (Fin 2 → ℚ)) = 2 := by
  have h : (Submodule.span ℚ {![1, 0], ![0, 1], ![1, 1]} : Submodule ℚ (Fin 2 → ℚ)) = ⊤ := by
    rw [eq_top_iff]
    intro v _
    have e : v = v 0 • ![1, 0] + v 1 • ![0, 1] := by
      funext i
      fin_cases i <;> simp
    rw [e]
    exact add_mem (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
      (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
  rw [h, finrank_top, Module.finrank_fintype_fun_eq_card, Fintype.card_fin]

end CasCatalogue.Algebra.MatrixRankNullity
