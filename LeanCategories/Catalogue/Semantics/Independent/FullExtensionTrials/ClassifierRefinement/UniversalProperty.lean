/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.ClassifierRefinement.Category

@[expose] public section

/-!
# The universal property of the category of central elements of order at most two

Let `T : D → groups` be a functor. The functors `S : D → E` with `p ∘ S = T` correspond to the
families of elements `z d` of the centre of `T d` with `z d ^ 2 = 1` such that `T u` sends `z d` to
`z d'` for every `u : d → d'`.
-/

universe u v w

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement

namespace CentralInvolution

/-- The compatible families of central elements of order at most two of a functor `T`. -/
structure Family {D : Type w} [Category.{v} D] (T : D ⥤ GrpCat.{u}) where
  /-- The element of the group `T d`. -/
  element : ∀ d, T.obj d
  /-- The elements are central. -/
  central : ∀ d, element d ∈ Subgroup.center (T.obj d)
  /-- The squares of the elements are the units. -/
  sq_eq_one : ∀ d, element d ^ 2 = 1
  /-- The homomorphisms of `T` respect the elements. -/
  map_element : ∀ {d d' : D} (u : d ⟶ d'), (T.map u).hom (element d) = element d'

/-- The functor `d ↦ (T d, z d)` of a family. -/
def Family.functor {D : Type w} [Category.{v} D] {T : D ⥤ GrpCat.{u}} (z : Family T) :
    D ⥤ CentralInvolution.{u} where
  obj d := ⟨T.obj d, z.element d, z.central d, z.sq_eq_one d⟩
  map u := ⟨T.map u, z.map_element u⟩
  map_id := by
    intro d
    exact Hom.ext (T.map_id d)
  map_comp := by
    intro _ _ _ f g
    exact Hom.ext (T.map_comp f g)

/-- The composite of the functor of a family with `p` is `T`. -/
theorem Family.functor_comp_forgetElement {D : Type w} [Category.{v} D] {T : D ⥤ GrpCat.{u}}
    (z : Family T) : z.functor ⋙ forgetElement = T := by
  rfl

/-- The family of the elements of a functor `S` for `T = p ∘ S`. -/
def Family.ofFunctor {D : Type w} [Category.{v} D] (S : D ⥤ CentralInvolution.{u}) :
    Family (S ⋙ forgetElement) where
  element d := (S.obj d).element
  central d := (S.obj d).central
  sq_eq_one d := (S.obj d).sq_eq_one
  map_element u := (S.map u).map_element

/-- The functors `S` with `p ∘ S = T` correspond to the compatible families of `T`. -/
def liftEquiv {D : Type w} [Category.{v} D] (T : D ⥤ GrpCat.{u}) :
    {S : D ⥤ CentralInvolution.{u} // S ⋙ forgetElement = T} ≃ Family T where
  toFun S := S.property ▸ Family.ofFunctor S.val
  invFun z := ⟨z.functor, z.functor_comp_forgetElement⟩
  left_inv := by
    rintro ⟨S, rfl⟩
    rfl
  right_inv := by
    intro z
    rfl

/-- For `T = p ∘ S` the family that corresponds to `S` consists of the elements of `S`. -/
theorem liftEquiv_apply_element {D : Type w} [Category.{v} D] (S : D ⥤ CentralInvolution.{u})
    (d : D) :
    (liftEquiv (S ⋙ forgetElement) ⟨S, rfl⟩).element d = (S.obj d).element := by
  rfl

end CentralInvolution

end CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement
