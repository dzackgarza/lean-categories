/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Category.Grp.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.Data.ZMod.Basic

@[expose] public section

/-!
# The category of groups with a central element of order at most two

The objects of `E` are the pairs `(G, z)` of a group and an element `z` of its centre with `z ^ 2 =
1`. The morphisms from `(G, z)` to `(G', z')` are the homomorphisms that send `z` to `z'`. The
functor `p` to groups forgets `z`. It is faithful and not full.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement

/-- A group with a central element `z` such that `z ^ 2 = 1`. -/
structure CentralInvolution : Type (u + 1) where
  /-- The group. -/
  group : GrpCat.{u}
  /-- The element. -/
  element : group
  /-- The element is central. -/
  central : element ∈ Subgroup.center group
  /-- The square of the element is the unit. -/
  sq_eq_one : element ^ 2 = 1

namespace CentralInvolution

/-- A homomorphism that sends the chosen element to the chosen element. -/
@[ext]
structure Hom (X Y : CentralInvolution.{u}) where
  /-- The homomorphism of groups. -/
  hom : X.group ⟶ Y.group
  /-- The chosen element goes to the chosen element. -/
  map_element : hom.hom X.element = Y.element

instance : Category.{u} CentralInvolution.{u} where
  Hom := Hom
  id X := ⟨𝟙 X.group, rfl⟩
  comp f g := ⟨f.hom ≫ g.hom, by
    exact (congrArg g.hom.hom f.map_element).trans g.map_element
  ⟩

/-- The functor `p` that forgets the chosen element. -/
def forgetElement : CentralInvolution.{u} ⥤ GrpCat.{u} where
  obj X := X.group
  map f := f.hom
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The admission of a group with a central element of order at most two. -/
def refine (G : Type u) [Group G] (z : {z : G // z ∈ Subgroup.center G ∧ z ^ 2 = 1}) :
    CentralInvolution.{u} where
  group := GrpCat.of G
  element := z.val
  central := z.property.1
  sq_eq_one := z.property.2

/-- The group of the admitted pair `(G, z)` is `G`. -/
theorem forgetElement_refine (G : Type u) [Group G]
    (z : {z : G // z ∈ Subgroup.center G ∧ z ^ 2 = 1}) :
    forgetElement.obj (refine G z) = GrpCat.of G := by
  rfl

/-- A morphism is determined by its homomorphism of groups. -/
theorem forgetElement_faithful : forgetElement.{u}.Faithful := by
  exact ⟨fun h => Hom.ext h⟩

/-- A homomorphism `f` between the groups comes from a morphism if and only if it respects the
chosen elements. -/
theorem exists_hom_iff (X Y : CentralInvolution.{u}) (f : X.group ⟶ Y.group) :
    (∃ g : X ⟶ Y, forgetElement.map g = f) ↔ f.hom X.element = Y.element := by
  constructor
  · rintro ⟨g, rfl⟩
    exact g.map_element
  · intro h
    exact ⟨⟨f, h⟩, rfl⟩

/-- The group ℤ/2 with the element 1, written multiplicatively. -/
def two : CentralInvolution.{0} :=
  refine (Multiplicative (ZMod 2)) ⟨Multiplicative.ofAdd 1, by
    exact ⟨by rw [CommGroup.center_eq_top]; exact Subgroup.mem_top _, by decide⟩
  ⟩

/-- The functor `p` is not full, because the trivial endomorphism of ℤ/2 does not send 1 to 1. -/
theorem forgetElement_not_full : ¬ forgetElement.{0}.Full := by
  intro h
  obtain ⟨g, hg⟩ := h.map_surjective (X := two) (Y := two)
    (GrpCat.ofHom (1 : Multiplicative (ZMod 2) →* Multiplicative (ZMod 2)))
  have h1 := (exists_hom_iff two two _).mp ⟨g, hg⟩
  have h2 : (0 : ZMod 2) = 1 := congrArg Multiplicative.toAdd h1
  exact absurd h2 (by decide)

end CentralInvolution

end CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement
