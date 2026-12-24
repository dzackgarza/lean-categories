/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.ClassifierRefinement.Category
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.ClassifierRefinement.FibreCounts
public import Mathlib.CategoryTheory.FiberedCategory.Fiber

@[expose] public section

/-!
# The strict fibres of the functor that forgets the central element

The strict fibre of `p` over a group `G` has the pairs `(G, z)` as objects and the morphisms over
the identity of `G` as morphisms. It is the discrete category on the set `Z(G)[2]` of the central
elements `z` with `z ^ 2 = 1`.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement

namespace CentralInvolution

/-- The objects of the fibre over `G` are the central elements `z` of `G` with `z ^ 2 = 1`. -/
def fibreEquiv (G : GrpCat.{u}) :
    forgetElement.{u}.Fiber G ≃ {z : G // z ∈ Subgroup.center G ∧ z ^ 2 = 1} where
  toFun X := ⟨(eqToHom X.property).hom X.val.element, by
    obtain ⟨X, rfl⟩ := X
    exact ⟨X.central, X.sq_eq_one⟩
  ⟩
  invFun z := ⟨refine G z, rfl⟩
  left_inv := by
    rintro ⟨X, rfl⟩
    rfl
  right_inv := by
    intro z
    rfl

/-- The fibre is a discrete category: between two objects there is at most one morphism, and only
between equal objects. -/
theorem fibre_isDiscrete (G : GrpCat.{u}) : IsDiscrete (forgetElement.{u}.Fiber G) := by
  constructor
  · intro a b
    constructor
    intro f g
    apply Subtype.ext
    have := f.property
    have := g.property
    apply Hom.ext
    exact (IsHomLift.fac' forgetElement (𝟙 G) f.val).trans
      (IsHomLift.fac' forgetElement (𝟙 G) g.val).symm
  · intro a b f
    obtain ⟨X, hX⟩ := a
    obtain ⟨Y, rfl⟩ := b
    have := f.property
    have h := IsHomLift.fac' forgetElement (𝟙 (forgetElement.obj Y)) f.val
    obtain ⟨G, z, h1, h2⟩ := X
    obtain ⟨G', z', h1', h2'⟩ := Y
    obtain rfl : G = G' := hX
    have hz : z = z' := by
      have h3 := f.val.map_element
      have h4 : f.val.hom = 𝟙 G := h
      rw [h4] at h3
      exact h3
    subst hz
    rfl

/-- The fibre over the quaternion group with 8 elements has 2 objects. -/
theorem card_fibre_quaternion :
    Nat.card (forgetElement.{0}.Fiber (GrpCat.of (QuaternionGroup 2))) = 2 := by
  exact (Nat.card_congr (fibreEquiv _)).trans card_centralInvolutions_quaternion

/-- The fibre over the dihedral group with 8 elements has 2 objects. -/
theorem card_fibre_dihedral :
    Nat.card (forgetElement.{0}.Fiber (GrpCat.of (DihedralGroup 4))) = 2 := by
  exact (Nat.card_congr (fibreEquiv _)).trans card_centralInvolutions_dihedral

/-- The fibre over `(ℤ/2) × (ℤ/2)` has 4 objects. -/
theorem card_fibre_klein :
    Nat.card (forgetElement.{0}.Fiber (GrpCat.of (Multiplicative (ZMod 2 × ZMod 2)))) = 4 := by
  exact (Nat.card_congr (fibreEquiv _)).trans card_centralInvolutions_klein

/-- The fibre over the symmetric group on 3 points has 1 object. -/
theorem card_fibre_perm_three :
    Nat.card (forgetElement.{0}.Fiber (GrpCat.of (Equiv.Perm (Fin 3)))) = 1 := by
  exact (Nat.card_congr (fibreEquiv _)).trans card_centralInvolutions_perm_three

end CentralInvolution

end CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement
