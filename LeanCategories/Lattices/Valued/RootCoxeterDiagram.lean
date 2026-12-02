module

public import LeanCategories.Lattices.Valued.Arithmetic
public import LeanCategories.Algebra.CoxeterGraphData

/-! # Coxeter diagrams of lattice root families -/


@[expose] public section

open LeanCategories.Algebra

namespace LeanCategories.Lattices.Valued

variable (L : FiniteProjectiveLatticeCat ℤ ℤ)

/-! ## The Coxeter diagram of a root family -/

/-- The edge weights of the Coxeter diagram of a root family: the normalized pairing
squares `(r i, r j)² / ((r i)² (r j)²)`. -/
noncomputable def coxeterDiagramOfRootsEdges {ι : Type*} (r : ι → L.obj.obj.carrier)
    (i j : ι) : ℚ :=
  (L.obj.obj.pairing (r i) (r j) : ℚ) ^ 2 /
    ((L.obj.obj.pairing (r i) (r i) : ℚ) * (L.obj.obj.pairing (r j) (r j) : ℚ))

/-- **The Coxeter diagram of a family of roots** (#23; Vinberg 1972, §1): the edge weight
between `r i` and `r j` is the normalized pairing square
`(r i, r j)² / ((r i)² (r j)²)`, a rational number since the pairings are integral. For
negative-square roots the denominator is positive, so the weights are nonnegative. The weight
is not the Coxeter order of the edge, and neither is a Gram entry: the Gram entry of a Coxeter
diagram edge of order `m` is `−2 cos (π / m)` with diagonal `2` (#23, comment 5). -/
noncomputable def coxeterDiagramOfRoots {ι : Type*} (r : ι → L.obj.obj.carrier)
    (hr : ∀ i, L.obj.obj.pairing (r i) (r i) < 0) : CoxeterDiagram ι where
  edges := coxeterDiagramOfRootsEdges L r
  edges_nonneg i j := by
    have hi : ((L.obj.obj.pairing (r i) (r i) : ℚ)) < 0 := by exact_mod_cast hr i
    have hj : ((L.obj.obj.pairing (r j) (r j) : ℚ)) < 0 := by exact_mod_cast hr j
    simp only [coxeterDiagramOfRootsEdges]
    exact div_nonneg (sq_nonneg _) (le_of_lt (mul_pos_of_neg_of_neg hi hj))
  edges_symm i j := by
    simp only [coxeterDiagramOfRootsEdges]
    rw [L.obj.property.2 (r i) (r j)]
    ring

theorem coxeterDiagramOfRoots_edges {ι : Type*} (r : ι → L.obj.obj.carrier)
    (hr : ∀ i, L.obj.obj.pairing (r i) (r i) < 0) (i j : ι) :
    (coxeterDiagramOfRoots L r hr).edges i j = coxeterDiagramOfRootsEdges L r i j :=
  rfl


end LeanCategories.Lattices.Valued
