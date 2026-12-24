/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

Every morphism is an injective function.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Every morphism is an injective function. -/
theorem hom_injective {X Y : MonoSetCat.{u}} (f : X ⟶ Y) : Function.Injective f.hom := by
  exact (mono_iff_injective f.hom).mp f.property

/-- A morphism as an embedding of sets. -/
def toEmbedding {X Y : MonoSetCat.{u}} (f : X ⟶ Y) : X.obj ↪ Y.obj := ⟨f.hom, hom_injective f⟩

/-- The functor to cardinal numbers with their order: an injection from `X` to `Y` gives `|X| ≤
|Y|`. -/
noncomputable def toCardinalities : MonoSetCat.{u} ⥤ Cardinal.{u} where
  obj X := Cardinal.mk X.obj
  map f := homOfLE (Cardinal.mk_le_of_injective (hom_injective f))

end LeanCategories.Foundation.MonoSets
