/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.FoldingChamberOfDefinition37
public import LeanCategories.Lattices.Valued.FoldingWitness

/-!
# The folded-chamber theorem on its smallest inputs (`#116`, T002)

The check of feature 006's task T002: the end of the `#116` chain,
`isChamberWithWalls_invariant_of_foldedRootSet` (`FoldingChamberOfDefinition37.lean`), which is
AEGS Lemma 3.8 at Definition 3.7's object, is instantiated twice on the hyperbolic plane `U`,
whose negative reflective roots are classified (`u_reflective_neg_classification`).

* **Positive**: with the identity involution, every hypothesis of the end of the chain is
  discharged — `hw`, `hwv` (an interior vector of the folded cone), `hR`, `hneg` (the wall is a
  root of negative square), `hcase` (it is fixed), `hsq` (Lemma 3.4's converse, read in `M^σ`) and
  `hamb` (the one-sign expansion, here a one-line classification) — and the conclusion
  `u_wall_data_chamber` is `IsChamberWithWalls (M^σ) ... {e - f}` for the folded root set of
  Definition 3.7. This closes the chain at a concrete lattice: the same object that
  `FoldingWitness.lean` reaches by the older `of_chamber` route is reached here by the route whose
  hypotheses are diagram-level.

* **Separating** (owed): an involution of `U` that preserves no chamber, with a folded root set
  that is empty. The swap `e ↔ f` is the candidate: it sends `e - f` to its negative, so it
  exchanges the two sides of the chamber, and the fold of `e - f` is `0`, whose square is `0`, so
  Definition 3.7's filter drops it and the folded root set is empty. This is not proved here yet.

## References

* V. Alexeev, P. Engel, D. Z. Garza, L. Schaffler, *Compact moduli of Enriques surfaces of degree
  2*, Nagoya Math. J. 259 (2025), arXiv:2312.03638v2, §3.7: Definition 3.3 (**printed p. 592**),
  Lemma 3.4 (**printed pp. 592–593**), Definition 3.7 (**printed p. 593**), Lemma 3.8 (**printed
  p. 593**).
* N. Bourbaki, *Lie Groups and Lie Algebras*, Ch. V §1, for chambers and their walls.

## LC-09 record

Searched before writing: `rg -n "wall_data|of_foldedRootSet"` over `LeanCategories/` finds the two
chamber theorems the tests instantiate and no previous instantiation of them at a concrete
lattice (the existing witnesses `u_witnessed`, `FoldingInvariantChamberTests.lean` and the `T_dP`
chain reach `IsChamberWithWalls` by `isChamberWithWalls_invariant_of_chamber` or carry the
hypotheses as binders); `rg -n "uSwap|swap" LeanCategories/Lattices/Valued/` finds no involution
of `U` other than the identity, so the separating one is built here; `rg -n "not_isChamberWithWalls
|IsChamberWithWalls.*empty"` finds no statement that an empty wall set fails to be a chamber.
Mathlib at the pinned head has no chamber of a hyperbolic lattice and no classification of the
reflective vectors of `U`. Nothing to port.
-/

@[expose] public section

set_option backward.isDefEq.respectTransparency false

open QuadraticMap
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

/-! ## The positive example: the end of the chain on the hyperbolic plane -/

/-- The one-root wall family of `U`, whose only wall is `e - f`. -/
def uWallFamily : Fin 1 → hyperbolicPlaneFiniteLattice.obj.obj.carrier := fun _ => uRoot

theorem uWallFamily_range : Set.range uWallFamily = {uRoot} := by
  ext x
  constructor
  · rintro ⟨i, rfl⟩
    exact Set.mem_singleton uRoot
  · intro hx
    have hx' : x = uRoot := hx
    subst hx'
    exact ⟨0, rfl⟩

theorem uRootFixed_neg_square :
    (invariantFixedLattice (L := hyperbolicPlaneFiniteLattice) (1 : OrthogonalGroup hyperbolicPlaneFiniteLattice.obj)).obj.obj.pairing
        (-uRootFixed) (-uRootFixed) = -2 := by
  rw [invariantFixedLattice_pairing]
  change hyperbolicPlaneFiniteLattice.obj.obj.pairing (-uRoot) (-uRoot) = -2
  rw [u_pairing_eq]
  norm_num [uRoot]

/-- **Vinberg's one-sign expansion at `U`**: every negative reflective root of `U` is `±(e - f)`,
which is a `ℤ`-multiple of the single wall with the coefficient of one sign. -/
theorem u_one_sign_expansion (ρ : hyperbolicPlaneFiniteLattice.obj.obj.carrier)
    (hρ : ρ ∈ negativeReflectiveRoots hyperbolicPlaneFiniteLattice) :
    ∃ c : Fin 1 → ℤ, ρ = ∑ i, c i • uWallFamily i ∧
      ((∀ i, 0 ≤ c i) ∨ ∀ i, c i ≤ 0) := by
  rcases u_reflective_neg_classification ρ hρ.1 hρ.2 with h | h
  · refine ⟨fun _ => 1, ?_, Or.inl (fun i => by fin_cases i; norm_num)⟩
    rw [Fin.sum_univ_one, h]
    simp [uWallFamily]
  · refine ⟨fun _ => -1, ?_, Or.inr (fun i => by fin_cases i; norm_num)⟩
    rw [Fin.sum_univ_one, h]
    simp [uWallFamily]

/-- **The chamber theorem at the end of the chain, fully discharged.** On the hyperbolic plane
with the identity involution — the only chamber-preserving involution of `U` — every hypothesis of
`isChamberWithWalls_invariant_of_foldedRootSet` is a theorem, and the conclusion is AEGS Lemma 3.8
at Definition 3.7's folded root set. -/
theorem u_wall_data_chamber :
    IsChamberWithWalls
      (invariantFixedLattice (L := hyperbolicPlaneFiniteLattice) (1 : OrthogonalGroup hyperbolicPlaneFiniteLattice.obj))
      (toRealForm _ uInteriorFixed) {uRootFixed} := by
  have h := isChamberWithWalls_invariant_of_foldedRootSet (L := hyperbolicPlaneFiniteLattice)
    (g := (1 : OrthogonalGroup hyperbolicPlaneFiniteLattice.obj)) (hg := by simp) (R := uWallFamily) (w := uInteriorFixed)
    (by
      rw [invariantFixedLattice_pairing]
      change 0 < hyperbolicPlaneFiniteLattice.obj.obj.pairing uInterior uInterior
      rw [uInterior_square]
      norm_num)
    (by
      intro i
      fin_cases i
      change 0 < hyperbolicPlaneFiniteLattice.obj.obj.pairing uInterior uRoot
      rw [uInterior_pairing_root]
      norm_num)
    (by
      intro i
      fin_cases i
      exact uRoot_reflective)
    (by
      intro i
      fin_cases i
      change hyperbolicPlaneFiniteLattice.obj.obj.pairing uRoot uRoot < 0
      rw [uRoot_square]
      norm_num)
    (by
      intro i
      left
      rfl)
    (by
      intro ρ hρ
      left
      rcases u_root_classification_fixed ρ hρ with h | h
      · rw [h]
        rw [invariantFixedLattice_pairing]
        change hyperbolicPlaneFiniteLattice.obj.obj.pairing uRoot uRoot = -2
        exact uRoot_square
      · rw [h]
        exact uRootFixed_neg_square)
    u_one_sign_expansion
  rw [uWallFamily_range, u_foldedRootSet_one] at h
  exact h

end LeanCategories.Lattices.Valued
