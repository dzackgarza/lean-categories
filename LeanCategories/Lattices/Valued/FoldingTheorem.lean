/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.FoldingChamberOfDefinition37

@[expose] public section

/-!
# The folding theorem

The fixed submodule of an isometry of a finite projective ℤ-lattice is projective, so the folded
chamber theorem needs no such hypothesis. The theorem joins the two conclusions: the folded root
set cuts out a chamber of the fixed lattice, and the Coxeter diagram of that chamber is the folded
diagram.
-/

open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

variable {L : FiniteProjectiveLatticeCat ℤ ℤ}

/-- The fixed submodule of every isometry of a finite projective ℤ-lattice is projective. -/
instance involutionFixedSubmodule_projective (g : OrthogonalGroup L.obj) :
    Module.Projective ℤ (involutionFixedSubmodule g) := by
  have : Module.Finite ℤ L.obj.obj.carrier := L.property
  obtain ⟨_, ⟨b⟩⟩ := Submodule.nonempty_basis_of_pid
    (Module.Free.chooseBasis ℤ L.obj.obj.carrier) (involutionFixedSubmodule g)
  have h := @Module.Projective.of_basis _ _ _ _ (involutionFixedSubmodule g).module _ b
  convert h
  exact Subsingleton.elim _ _

/-- **The folding theorem.** The folded root set of an involution `g` cuts out a chamber of the
fixed lattice, and the Coxeter diagram of its walls, computed in the fixed lattice, is the folded
diagram. -/
theorem foldingChamberTheorem (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    {n : ℕ} (R : Fin n → L.obj.obj.carrier) (w : involutionFixedSubmodule g)
    (hw : 0 < (invariantFixedLattice (L := L) g).obj.obj.pairing w w)
    (hwamb : ∀ i, 0 < L.obj.obj.pairing (w : L.obj.obj.carrier) (R i))
    (hR : ∀ i, IsReflectiveRoot L.obj (R i))
    (hneg : ∀ i, L.obj.obj.pairing (R i) (R i) < 0)
    (hcase : ∀ i, g.val (R i) = R i ∨ L.obj.obj.pairing (R i) (g.val (R i)) = 0)
    (hsq : ∀ ρ ∈ negativeReflectiveRoots (invariantFixedLattice (L := L) g),
      (invariantFixedLattice (L := L) g).obj.obj.pairing ρ ρ = -2 ∨
        ((invariantFixedLattice (L := L) g).obj.obj.pairing ρ ρ = -4 ∧
          ∀ y : L.obj.obj.carrier,
            (2 : ℤ) ∣ L.obj.obj.pairing (invariantCarrierToAmbient (L := L) g ρ) y))
    (hamb : ∀ ρ ∈ negativeReflectiveRoots L, ∃ c : Fin n → ℤ,
      ρ = ∑ i, c i • R i ∧ ((∀ i, 0 ≤ c i) ∨ ∀ i, c i ≤ 0)) :
    IsChamberWithWalls (invariantFixedLattice (L := L) g) (toRealForm _ w)
        (foldedRootSet (L := L) g (Set.range R)) ∧
      ∃ h : ∀ v : {v // v ∈ foldedRootSet (L := L) g (Set.range R)},
          (invariantFixedLattice (L := L) g).obj.obj.pairing v.val v.val < 0,
        coxeterDiagramOfRoots (invariantFixedLattice (L := L) g)
            (fun v : {v // v ∈ foldedRootSet (L := L) g (Set.range R)} => v.val) h =
          foldedDiagramOfRoots g (Set.range R) := by
  exact ⟨isChamberWithWalls_invariant_of_foldedRootSet g hg R w hw hwamb hR hneg hcase hsq hamb,
    fun v => foldedRootSet_negSquare g (Set.range R) v.property, rfl⟩

end LeanCategories.Lattices.Valued
