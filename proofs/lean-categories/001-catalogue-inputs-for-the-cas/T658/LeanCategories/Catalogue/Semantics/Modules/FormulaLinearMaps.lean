/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.RectangularLinearAlgebra
public import Mathlib.LinearAlgebra.Matrix.ToLin

@[expose] public section

/-!
# The matrix of a linear map given by a formula

Let `R` be a commutative ring. A function `f : Rⁿ → Rᵐ` is `R`-linear exactly when each coordinate
of `f x` is a sum of constants times the variables `x_j`. The constants are the entries of the
matrix `M` of `f`, whose column `j` is `f e_j`, and `f` is the map `x ↦ M x`.
-/

open CategoryTheory

namespace CasCatalogue.Modules.FormulaLinearMaps

open Algebra.LinearAlgebra Algebra.RectangularLinearAlgebra

/-- The morphism `Rⁿ ⟶ Rᵐ` of a function `f` with a proof that `f` is linear. -/
def formulaLinearMap (n m : ℕ) (R : CommRingCat.{0}) (f : (Fin n → R) → Fin m → R)
    (h : IsLinearMap R f) : vectorModule (RingCat.of R) n ⟶ vectorModule (RingCat.of R) m :=
  ModuleCat.ofHom (IsLinearMap.mk' f h)

/-- The morphism has the values of `f`. -/
theorem formulaLinearMap_apply (n m : ℕ) (R : CommRingCat.{0}) (f : (Fin n → R) → Fin m → R)
    (h : IsLinearMap R f) (x : Fin n → R) : (formulaLinearMap n m R f h).hom x = f x := by
  rfl

/-- The `m × n` matrix with the entry `(f e_j) i` in the row `i` and the column `j`. -/
def formulaMatrix (n m : ℕ) (R : CommRingCat.{0}) (f : (Fin n → R) → Fin m → R) :
    Matrix (Fin m) (Fin n) R :=
  Matrix.of fun i j => f (Pi.single j 1) i

/-- The morphism of a linear function `f` is the registered morphism of its matrix. -/
theorem formulaLinearMap_eq_matrix (n m : ℕ) (R : CommRingCat.{0})
    (f : (Fin n → R) → Fin m → R) (h : IsLinearMap R f) :
    formulaLinearMap n m R f h = rectangularLinearMap m n R (formulaMatrix n m R f) := by
  apply ModuleCat.hom_ext
  refine LinearMap.pi_ext' fun j => LinearMap.ext_ring ?_
  funext i
  change f (Pi.single j 1) i = (formulaMatrix n m R f).mulVec (Pi.single j 1) i
  rw [Matrix.mulVec_single_one]
  rfl

/-- A function is linear exactly when each coordinate is a sum of constants times the variables. -/
theorem isLinearMap_iff_formula (n m : ℕ) (R : CommRingCat.{0}) (f : (Fin n → R) → Fin m → R) :
    IsLinearMap R f ↔
      ∃ M : Matrix (Fin m) (Fin n) R, ∀ x i, f x i = ∑ j, M i j * x j := by
  constructor
  · intro h
    refine ⟨formulaMatrix n m R f, fun x i => ?_⟩
    have e := formulaLinearMap_eq_matrix n m R f h
    exact congrFun (congrArg (fun g : vectorModule (RingCat.of R) n ⟶
      vectorModule (RingCat.of R) m => g.hom x) e) i
  · rintro ⟨M, hM⟩
    have e : f = M.mulVecLin := by
      funext x i
      exact hM x i
    rw [e]
    exact M.mulVecLin.isLinear

/-- The matrix is determined by the function: the matrix of `x ↦ M x` is `M`. -/
theorem formulaMatrix_mulVec (n m : ℕ) (R : CommRingCat.{0}) (M : Matrix (Fin m) (Fin n) R) :
    formulaMatrix n m R (fun x => M.mulVec x) = M := by
  ext i j
  change M.mulVec (Pi.single j 1) i = M i j
  rw [Matrix.mulVec_single_one]
  rfl

end CasCatalogue.Modules.FormulaLinearMaps
