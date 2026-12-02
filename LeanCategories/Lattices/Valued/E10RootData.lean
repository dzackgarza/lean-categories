module

public import Mathlib.Data.Matrix.Basis
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.Tactic

/-! # E10 diagram and simple-root coordinate data -/


@[expose] public section

open Matrix
open scoped BigOperators

namespace LeanCategories.Lattices.Valued

/-! ## The `E₁₀` diagram -/

/-- The nine edges of the `E₁₀` diagram, in the node order `α₀, α₁, …, α₈, α₋₁`: the `E₈` chain,
the affine node `0` attached to `α₈` (node `8`), and the hyperbolic node `9` attached to the affine
node. -/
def e10Edge : Fin 9 → Fin 10 × Fin 10 :=
  ![(0, 8), (0, 9), (1, 3), (2, 4), (3, 4), (4, 5), (5, 6), (6, 7), (7, 8)]

/-- The adjacency matrix of the `E₁₀` diagram, as the sum of the elementary matrices of its edges.
Symmetric by construction; this is the form in which the quadratic form of the diagram is
manipulated. -/
def e10Adjacency : Matrix (Fin 10) (Fin 10) ℤ :=
  ∑ k, (Matrix.single (e10Edge k).1 (e10Edge k).2 1 +
    Matrix.single (e10Edge k).2 (e10Edge k).1 1)

/-- The Cartan matrix of the `E₁₀` diagram: `2` on the diagonal and `-1` on the edges. -/
def e10Cartan : Matrix (Fin 10) (Fin 10) ℤ := ![
  ![ 2,  0,  0,  0,  0,  0,  0,  0, -1, -1],
  ![ 0,  2,  0, -1,  0,  0,  0,  0,  0,  0],
  ![ 0,  0,  2,  0, -1,  0,  0,  0,  0,  0],
  ![ 0, -1,  0,  2, -1,  0,  0,  0,  0,  0],
  ![ 0,  0, -1, -1,  2, -1,  0,  0,  0,  0],
  ![ 0,  0,  0,  0, -1,  2, -1,  0,  0,  0],
  ![ 0,  0,  0,  0,  0, -1,  2, -1,  0,  0],
  ![ 0,  0,  0,  0,  0,  0, -1,  2, -1,  0],
  ![-1,  0,  0,  0,  0,  0,  0, -1,  2,  0],
  ![-1,  0,  0,  0,  0,  0,  0,  0,  0,  2]]


/-! ## The ten simple roots of `E₁₀` inside `E₁₀(2)` -/

/-- The `U`-coordinate of each simple root in the block basis `(e, f)`. -/
def e10RootE : Fin 10 → ℤ := ![1, 0, 0, 0, 0, 0, 0, 0, 0, -1]

/-- The `f`-coordinate of each simple root in the block basis `(e, f)`. -/
def e10RootF : Fin 10 → ℤ := ![0, 0, 0, 0, 0, 0, 0, 0, 0, 1]

/-- The `E₈`-coordinates of each simple root: `α₀ = e - θ` with `θ` the highest root of `E₈`,
the eight simple roots, and `α₋₁ = f - e`. -/
def e10RootW : Fin 10 → Fin 8 → ℤ := ![
  ![-2, -3, -4, -6, -5, -4, -3, -2],
  ![ 1,  0,  0,  0,  0,  0,  0,  0],
  ![ 0,  1,  0,  0,  0,  0,  0,  0],
  ![ 0,  0,  1,  0,  0,  0,  0,  0],
  ![ 0,  0,  0,  1,  0,  0,  0,  0],
  ![ 0,  0,  0,  0,  1,  0,  0,  0],
  ![ 0,  0,  0,  0,  0,  1,  0,  0],
  ![ 0,  0,  0,  0,  0,  0,  1,  0],
  ![ 0,  0,  0,  0,  0,  0,  0,  1],
  ![ 0,  0,  0,  0,  0,  0,  0,  0]]

/-- The ten simple roots of the `E₁₀` diagram as block vectors of `E₁₀(2)`. -/
def e10Root (i : Fin 10) : Fin 2 ⊕ Fin 8 → ℤ :=
  Sum.elim (fun c => if c = 0 then e10RootE i else e10RootF i) (fun j => e10RootW i j)

/-- The coordinate matrix of the ten simple roots: column `i` is the root `i`. -/
def e10RootMatrix : Matrix (Fin 2 ⊕ Fin 8) (Fin 10) ℤ :=
  fun c i => e10Root i c

/-- The inverse of the coordinate matrix of the simple roots: column `c` gives the coordinates
of the block basis vector `c` in the simple-root basis (`e = α₀ + θ`, `f = e + α₋₁`, and the
`E₈` basis vector `uⱼ` is `α_{j+1}`). -/
def e10RootMatrixInverse : Matrix (Fin 10) (Fin 2 ⊕ Fin 8) ℤ :=
  fun i c => Sum.elim (fun u =>
    ![![1, 1], ![2, 2], ![3, 3], ![4, 4], ![6, 6], ![5, 5], ![4, 4], ![3, 3], ![2, 2],
      ![0, 1]] i u) (fun j => if i = Fin.succ (Fin.castSucc j) then (1 : ℤ) else 0) c

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
-- the hundred entries of the product are decided one by one
/-- The coordinate matrix of the simple roots is inverted by `e10RootMatrixInverse`. -/
theorem e10RootMatrix_mul_inverse : e10RootMatrix * e10RootMatrixInverse = 1 := by
  ext i j
  rcases i with i | i <;> rcases j with j | j <;>
    fin_cases i <;> fin_cases j <;>
    simp only [e10RootMatrix, e10RootMatrixInverse, e10Root, e10RootE, e10RootF, e10RootW,
      Fin.sum_univ_succ, Matrix.mul_apply, Sum.elim_inl, Sum.elim_inr, Matrix.one_apply,
      Fin.isValue, Matrix.cons_val', Matrix.cons_val_zero] <;>
    decide


/-! ## Simple-root coordinates -/

/-- The coordinates of a block vector in the simple-root basis: the integral matrix
`e10RootMatrixInverse` applied to `v`. -/
def e10RootCoord (v : Fin 2 ⊕ Fin 8 → ℤ) : Fin 10 → ℤ := e10RootMatrixInverse *ᵥ v

/-- Every block vector is the sum of its simple-root coordinates times the simple roots. -/
theorem e10Root_sum_coord (v : Fin 2 ⊕ Fin 8 → ℤ) :
    ∑ i, e10RootCoord v i • e10Root i = v := by
  have hmat : (∑ i, e10RootCoord v i • e10Root i) = e10RootMatrix *ᵥ e10RootCoord v := by
    funext c
    rw [Finset.sum_apply]
    simp only [Matrix.mulVec, dotProduct]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Pi.smul_apply, smul_eq_mul, e10RootMatrix]
    ring
  rw [hmat, e10RootCoord, Matrix.mulVec_mulVec, e10RootMatrix_mul_inverse, Matrix.one_mulVec]


end LeanCategories.Lattices.Valued
