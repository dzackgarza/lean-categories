/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.LinearAlgebra
public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

@[expose] public section

/-!
# The units among the square matrices

An `n × n` matrix over a commutative ring `R` is a unit exactly when its determinant is a unit of
`R`. The matrix (1, 2; 3, 4) of determinant -2 is a unit over `ℚ` and not over `ℤ`.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.MatrixUnits

open Foundation.PowerSets LinearAlgebra NamedCommutativeRings

/-- The predicate "`M` is a unit" on the `n × n` matrices over `R`. -/
def matrixIsUnit (n : ℕ) (R : CommRingCat.{0}) : matrices n R ⟶ omega :=
  TypeCat.ofHom fun M => IsUnit M

/-- A matrix is a unit exactly when it has an inverse on both sides. -/
theorem matrixIsUnit_iff_inverse (n : ℕ) (R : CommRingCat.{0}) (M : Matrix (Fin n) (Fin n) R) :
    matrixIsUnit n R M ↔ ∃ N : Matrix (Fin n) (Fin n) R, M * N = 1 ∧ N * M = 1 := by
  exact isUnit_iff_exists

/-- A matrix is a unit exactly when its determinant is a unit of `R`. -/
theorem matrixIsUnit_iff_det (n : ℕ) (R : CommRingCat.{0}) (M : Matrix (Fin n) (Fin n) R) :
    matrixIsUnit n R M ↔ IsUnit (det n R M : R) := by
  exact Matrix.isUnit_iff_isUnit_det M

/-- Over `ℚ` a matrix is a unit exactly when its determinant is not 0. -/
theorem matrixIsUnit_rationals (n : ℕ) (M : Matrix (Fin n) (Fin n) ℚ) :
    matrixIsUnit n rationals M ↔ M.det ≠ 0 := by
  exact (Matrix.isUnit_iff_isUnit_det M).trans isUnit_iff_ne_zero

/-- Over `ℤ` a matrix is a unit exactly when its determinant is 1 or -1. -/
theorem matrixIsUnit_integers (n : ℕ) (M : Matrix (Fin n) (Fin n) ℤ) :
    matrixIsUnit n integers M ↔ M.det = 1 ∨ M.det = -1 := by
  exact (Matrix.isUnit_iff_isUnit_det M).trans Int.isUnit_iff

/-- Over `ℚ` the matrix (1, 2; 3, 4) is a unit and (1, 2; 2, 4) is not. -/
theorem rational_values :
    matrixIsUnit 2 rationals (!![1, 2; 3, 4] : Matrix (Fin 2) (Fin 2) ℚ) ∧
      ¬ matrixIsUnit 2 rationals (!![1, 2; 2, 4] : Matrix (Fin 2) (Fin 2) ℚ) := by
  refine ⟨(matrixIsUnit_rationals 2 _).2 ?_, fun h => (matrixIsUnit_rationals 2 _).1 h ?_⟩ <;>
    rw [Matrix.det_fin_two_of] <;> norm_num

/-- Over `ℤ` the matrix (1, 2; 3, 4) is not a unit and (1, 1; 0, 1) is. -/
theorem integer_values :
    ¬ matrixIsUnit 2 integers (!![1, 2; 3, 4] : Matrix (Fin 2) (Fin 2) ℤ) ∧
      matrixIsUnit 2 integers (!![1, 1; 0, 1] : Matrix (Fin 2) (Fin 2) ℤ) := by
  refine ⟨fun h => ?_, (matrixIsUnit_integers 2 _).2 (Or.inl ?_)⟩
  · have := (matrixIsUnit_integers 2 _).1 h
    rw [Matrix.det_fin_two_of] at this
    omega
  · rw [Matrix.det_fin_two_of]
    norm_num

/-- The empty matrix is a unit over every commutative ring. -/
theorem empty_isUnit (R : CommRingCat.{0}) (M : Matrix (Fin 0) (Fin 0) R) :
    matrixIsUnit 0 R M := by
  refine (matrixIsUnit_iff_det 0 R M).2 ?_
  change IsUnit M.det
  rw [Matrix.det_fin_zero]
  exact isUnit_one

end CasCatalogue.Algebra.MatrixUnits
