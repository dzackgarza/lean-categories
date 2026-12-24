/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Reindexing.PullbackFunctor
public import Mathlib.CategoryTheory.Types.Basic

@[expose] public section

/-!
# The sections of double covers and the pullback

A morphism `m : E → F` of double covers of `B` sends a section `s` to `m ∘ s`. This makes the set of
sections a functor. The map from the sections of `E` to those of `f* E` is natural in `E`, and it is
compatible with the isomorphisms for the identity and for composites.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.Reindexing

namespace DoubleCover

/-- The section `m ∘ s`. -/
def Sections.map {B : Type u} {E F : DoubleCover B} (m : E ⟶ F) (s : E.Sections) : F.Sections :=
  ⟨fun b => m.toFun (s.val b), by
    intro b
    exact (m.proj_toFun _).trans (s.property b)
  ⟩

/-- The functor of sections. -/
def sectionsFunctor (B : Type u) : DoubleCover B ⥤ Type u where
  obj E := E.Sections
  map m := ↾(Sections.map m)
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The map `Γ(B, E) → Γ(B', f* E)` is natural in `E`. -/
def pullbackSectionTransformation {B B' : Type u} (f : B' → B) :
    sectionsFunctor B ⟶ pullbackFunctor f ⋙ sectionsFunctor B' where
  app E := ↾(pullbackSection f E)
  naturality := by
    intros
    rfl

/-- For the identity the map of sections followed by the isomorphism `id* E → E` is the identity. -/
theorem map_pullbackIdHom_pullbackSection {B : Type u} (E : DoubleCover B) (s : E.Sections) :
    Sections.map (pullbackIdHom E) (pullbackSection id E s) = s := by
  rfl

/-- For a composite the map of sections followed by the isomorphism `(g ∘ f)* E → f* g* E` is the
composite of the two maps of sections. -/
theorem map_pullbackCompHom_pullbackSection {B B' B'' : Type u} (g : B' → B) (f : B'' → B')
    (E : DoubleCover B) (s : E.Sections) :
    Sections.map (pullbackCompHom g f E) (pullbackSection (g ∘ f) E s) =
      pullbackSection f (E.pullback g) (pullbackSection g E s) := by
  rfl

/-- The involution of `E` sends each section to a different one if `B` has an element. -/
theorem map_swapHom_ne {B : Type u} [Nonempty B] (E : DoubleCover B) (s : E.Sections) :
    Sections.map E.swapHom s ≠ s := by
  intro h
  exact E.swap_ne _ (congrFun (congrArg Subtype.val h) (Classical.arbitrary B))

end DoubleCover

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
