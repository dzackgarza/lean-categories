/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.ClassifierRefinement.Category
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.ClassifierRefinement.Transport

@[expose] public section

/-!
# An isomorphism of groups lifts to an isomorphism of the refinements

For an isomorphism `e : G ≃* H` and a central element `z` of `G` with `z ^ 2 = 1` the pairs `(G, z)`
and `(H, e z)` are isomorphic in `E` by an isomorphism over `e`. Two pairs are isomorphic if and
only if an isomorphism of the groups sends the first element to the second.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement

namespace CentralInvolution

/-- An isomorphism of groups that respects the chosen elements gives an isomorphism in `E`. -/
def isoOfMulEquiv {X Y : CentralInvolution.{u}} (e : X.group ≃* Y.group)
    (h : e X.element = Y.element) : X ≅ Y where
  hom := ⟨GrpCat.ofHom e.toMonoidHom, h⟩
  inv := ⟨GrpCat.ofHom e.symm.toMonoidHom, by
    exact (congrArg e.symm h).symm.trans (e.symm_apply_apply X.element)
  ⟩
  hom_inv_id := by
    apply Hom.ext
    apply GrpCat.hom_ext
    exact MonoidHom.ext e.symm_apply_apply
  inv_hom_id := by
    apply Hom.ext
    apply GrpCat.hom_ext
    exact MonoidHom.ext e.apply_symm_apply

/-- The isomorphism of `(G, z)` with the pair that `e : G ≃* H` transports to `H`. -/
def refineIso {G H : Type u} [Group G] [Group H] (e : G ≃* H)
    (z : {z : G // z ∈ Subgroup.center G ∧ z ^ 2 = 1}) :
    refine G z ≅ refine H (transport e z) :=
  isoOfMulEquiv (X := refine G z) (Y := refine H (transport e z)) e rfl

/-- The isomorphism lies over the homomorphism `e`. -/
theorem forgetElement_map_refineIso {G H : Type u} [Group G] [Group H] (e : G ≃* H)
    (z : {z : G // z ∈ Subgroup.center G ∧ z ^ 2 = 1}) :
    forgetElement.map (refineIso e z).hom = GrpCat.ofHom e.toMonoidHom := by
  rfl

/-- Two pairs are isomorphic if and only if an isomorphism of the groups respects the elements. -/
theorem nonempty_iso_iff (X Y : CentralInvolution.{u}) :
    Nonempty (X ≅ Y) ↔ ∃ e : X.group ≃* Y.group, e X.element = Y.element := by
  constructor
  · rintro ⟨i⟩
    exact ⟨(forgetElement.mapIso i).groupIsoToMulEquiv, i.hom.map_element⟩
  · rintro ⟨e, h⟩
    exact ⟨isoOfMulEquiv e h⟩

end CentralInvolution

end CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement
