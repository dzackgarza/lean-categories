/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.DefiniteIndefinite
public import LeanCategories.Lattices.Valued.Standard

@[expose] public section

/-!
# A definite lattice, an indefinite lattice and a lattice that is neither

The lattice `ℤ²` with the form `2 x₀ y₀ + 2 x₁ y₁` is definite. The hyperbolic plane with the form
`x₀ y₁ + x₁ y₀` is indefinite. The lattice `ℤ` with the zero form is neither, so the hypothesis on
the null part in `isDefiniteLattice_or_isIndefiniteLattice` cannot be omitted.
-/

open CategoryTheory

namespace LeanCategories.Lattices.Valued

/-- The matrix with rows `(2, 0)` and `(0, 2)` is symmetric. -/
theorem twoSquaresGramMatrix_isSymm : (!![2, 0; 0, 2] : Matrix (Fin 2) (Fin 2) ℤ).IsSymm := by
  ext i j
  fin_cases i <;> fin_cases j <;> rfl

/-- The lattice `ℤ²` with the form `2 x₀ y₀ + 2 x₁ y₁`. -/
def twoSquaresLattice : FiniteProjectiveLatticeCat ℤ ℤ :=
  finiteLatticeOfGramMatrix !![2, 0; 0, 2] twoSquaresGramMatrix_isSymm

/-- The form of `twoSquaresLattice` in coordinates. -/
theorem twoSquaresLattice_pairing (x y : Fin 2 → ℤ) :
    twoSquaresLattice.obj.obj.pairing x y = 2 * x 0 * y 0 + 2 * x 1 * y 1 := by
  change Matrix.toBilin' !![2, 0; 0, 2] x y = _
  simp [Matrix.toBilin'_apply, Fin.sum_univ_two]
  ring

/-- The real signature of `2 x₀ y₀ + 2 x₁ y₁` is `(2, 0, 0)`. -/
theorem twoSquaresLattice_integralSignature :
    integralSignature twoSquaresLattice = (2, 0, 0) := by
  rw [integralSignature_eq_matrixSignature twoSquaresLattice (Pi.basisFun ℤ (Fin 2))]
  rw [show gramMatrix twoSquaresLattice.obj (Pi.basisFun ℤ (Fin 2)) = !![2, 0; 0, 2] from
    latticeOfGramMatrix_gramMatrix _ twoSquaresGramMatrix_isSymm]
  rw [show (!![2, 0; 0, 2] : Matrix (Fin 2) (Fin 2) ℤ).map (Int.castRingHom ℝ) =
      Matrix.diagonal (fun _ => (2 : ℝ)) by
    ext i j
    fin_cases i <;> fin_cases j <;> simp]
  rw [matrixSignature_diagonal]
  simp [show ¬ ((2 : ℝ) < 0) by norm_num]

/-- `ℤ²` with the form `2 x₀ y₀ + 2 x₁ y₁` is definite. -/
theorem isDefiniteLattice_twoSquaresLattice : isDefiniteLattice twoSquaresLattice := by
  left
  change IsPositiveDefiniteSignature (integralSignature twoSquaresLattice)
  rw [twoSquaresLattice_integralSignature]
  simp [IsPositiveDefiniteSignature]

/-- The hyperbolic plane is indefinite and not definite. -/
theorem isIndefiniteLattice_hyperbolicPlane :
    isIndefiniteLattice hyperbolicPlaneFiniteLattice ∧
      ¬ isDefiniteLattice hyperbolicPlaneFiniteLattice := by
  exact ⟨hyperbolicPlane_isIndefinite, fun h =>
    not_isIndefiniteLattice_of_isDefiniteLattice h hyperbolicPlane_isIndefinite⟩

/-- `ℤ` with the zero form is neither definite nor indefinite. -/
theorem rankOneFiniteLattice_zero_not_definite_not_indefinite :
    ¬ isDefiniteLattice (rankOneFiniteLattice 0) ∧
      ¬ isIndefiniteLattice (rankOneFiniteLattice 0) := by
  have hs : integralSignature (rankOneFiniteLattice 0) = (0, 0, 1) := by
    rw [integralSignature_eq_matrixSignature (rankOneFiniteLattice 0) (Pi.basisFun ℤ (Fin 1))]
    rw [show gramMatrix (rankOneFiniteLattice 0).obj (Pi.basisFun ℤ (Fin 1)) =
      rankOneGramMatrix 0 from rankOneLattice_gramMatrix 0]
    rw [show (rankOneGramMatrix 0).map (Int.castRingHom ℝ) =
        Matrix.diagonal (fun _ => (0 : ℝ)) by
      ext i j
      fin_cases i
      fin_cases j
      simp [rankOneGramMatrix]]
    rw [matrixSignature_diagonal]
    simp
  constructor
  · change ¬ (IsPositiveDefiniteSignature (integralSignature (rankOneFiniteLattice 0)) ∨
      IsNegativeDefiniteSignature (integralSignature (rankOneFiniteLattice 0)))
    rw [hs]
    simp [IsPositiveDefiniteSignature, IsNegativeDefiniteSignature]
  · change ¬ IsIndefiniteSignature (integralSignature (rankOneFiniteLattice 0))
    rw [hs]
    simp [IsIndefiniteSignature]

end LeanCategories.Lattices.Valued
