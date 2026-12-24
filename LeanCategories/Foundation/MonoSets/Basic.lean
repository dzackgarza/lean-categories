/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Widesubcategory
public import Mathlib.CategoryTheory.Core
public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.SetTheory.Cardinal.Order
public import Mathlib.Data.Fintype.CardEmbedding
public import LeanCategories.Foundation.Cardinality

@[expose] public section

/-!
# Sets and injective maps

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The category of sets with the injective maps. No set is assumed finite. -/
abbrev MonoSetCat : Type (u + 1) := WideSubcategory (MorphismProperty.monomorphisms (Type u))

/-- The set `X` as an object of the category of injective maps. -/
abbrev of (X : Type u) : MonoSetCat.{u} := ⟨X⟩

/-- An injective function as a morphism. -/
def injection {X Y : Type u} (f : X → Y) (hf : Function.Injective f) : of X ⟶ of Y :=
  ⟨TypeCat.ofHom f, (mono_iff_injective _).mpr hf⟩

/-- The functor to sets, which forgets that the maps are injective. -/
abbrev toSets : MonoSetCat.{u} ⥤ Type u := wideSubcategoryInclusion _

/-- The functor from sets with bijections to sets with injective maps. -/
def coreToMono : Core (Type u) ⥤ MonoSetCat.{u} where
  obj X := of X.of
  map e := ⟨e.iso.hom, .infer_property _⟩

/-- The two functors from sets with bijections to sets agree. -/
def coreTriangle : coreToMono ⋙ toSets ≅ Core.inclusion (Type u) := NatIso.ofComponents (fun _ =>
    Iso.refl _)

end LeanCategories.Foundation.MonoSets
