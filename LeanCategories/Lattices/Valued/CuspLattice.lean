/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.Cusps

@[expose] public section

/-!
# The lattice of a cusp object

An object of the category of cusps is a pair `(L, Γ)` of an integral lattice and a subgroup of
finite index in its orthogonal group. A morphism is a primitive embedding of the lattices that is
compatible with the two groups. The functor of this file keeps the lattice and the embedding.
-/

open CategoryTheory

namespace LeanCategories.Lattices.Valued

universe u

variable (R : Type u) [CommRing R]

/-- The functor `(L, Γ) ↦ L` from cusp objects to integral lattices. -/
def cuspLattice : CuspObject (R := R) ⥤ IntegralLatticeCat R where
  obj X := X.lattice
  map f := f.hom
  map_id X := by
    rfl
  map_comp f g := by
    rfl

/-- A morphism of cusp objects is determined by its embedding of lattices. -/
instance cuspLattice_faithful : (cuspLattice R).Faithful where
  map_injective := by
    intro X Y f g h
    exact CuspMorphism.ext h

/-- Every subgroup of finite index gives an object with the lattice `L`. -/
theorem cuspLattice_obj_mk (L : IntegralLatticeCat R) (Γ : FiniteIndexSubgroup L) :
    (cuspLattice R).obj ⟨L, Γ⟩ = L := by
  rfl

variable {R} in
/-- If `Γ` is contained in `Δ`, the identity of `L` is a morphism `(L, Γ) → (L, Δ)`. -/
def cuspEnlarge (L : IntegralLatticeCat R) (Γ Δ : FiniteIndexSubgroup L)
    (h : Γ.toSubgroup ≤ Δ.toSubgroup) :
    (⟨L, Γ⟩ : CuspObject (R := R)) ⟶ ⟨L, Δ⟩ where
  hom := 𝟙 L
  primitive := (CuspMorphism.id (⟨L, Γ⟩ : CuspObject (R := R))).primitive
  equivariant := by
    intro γ hγ
    exact ⟨γ, h hγ, by rw [Category.comp_id, Category.id_comp]⟩

/-- The functor sends the enlargement of the group to the identity of the lattice. -/
theorem cuspLattice_map_cuspEnlarge (L : IntegralLatticeCat R) (Γ Δ : FiniteIndexSubgroup L)
    (h : Γ.toSubgroup ≤ Δ.toSubgroup) :
    (cuspLattice R).map (cuspEnlarge L Γ Δ h) = 𝟙 L := by
  rfl

end LeanCategories.Lattices.Valued
