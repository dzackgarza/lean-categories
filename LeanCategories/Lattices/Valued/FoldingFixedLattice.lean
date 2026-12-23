module

public import LeanCategories.Lattices.Valued.FoldingRoots
public import LeanCategories.Lattices.Valued.Sublattice

/-! # The fixed sublattice of a lattice involution -/


@[expose] public section

open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

variable {L : FiniteProjectiveLatticeCat ℤ ℤ}

/-! ## The invariant lattice -/

/-- **The invariant lattice** `M^σ`: the fixed submodule of an involution, with the restricted
form. The `Module.Projective` argument is the Smith-normal-form input that
`formedSublattice`/`orthogonalSubmodule` also take (`Submodule.basisOfPid`). -/
noncomputable def invariantFixedLattice (g : OrthogonalGroup L.obj)
    [Module.Projective ℤ (involutionFixedSubmodule g)] : FiniteProjectiveLatticeCat ℤ ℤ where
  obj := formedSublattice L.obj (involutionFixedSubmodule g)
  property := Module.Finite.of_injective (Submodule.subtype _) fun _ _ h => Subtype.ext h

@[simp] theorem invariantFixedLattice_pairing (g : OrthogonalGroup L.obj)
    [Module.Projective ℤ (involutionFixedSubmodule g)]
    (v w : involutionFixedSubmodule g) :
    (invariantFixedLattice (L := L) g).obj.obj.pairing v w
      = L.obj.obj.pairing (v : L.obj.obj.carrier) (w : L.obj.obj.carrier) := rfl


end LeanCategories.Lattices.Valued
