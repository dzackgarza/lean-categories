/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

No functor on all maps has the cardinality as its value on every set, because a map from two
elements to one element exists.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- No functor on all maps has the cardinality as its value on every set, because a map from two
elements to one element exists. -/
theorem no_cardinality_on_maps : ¬ ∃ F : Type ⥤ Cardinal.{0}, ∀ X, F.obj X = Cardinal.mk X := by
  rintro ⟨F, hF⟩
  let f : (Fin 2 : Type) ⟶ (Fin 1 : Type) := TypeCat.ofHom fun _ => 0
  have h : Cardinal.mk (Fin 2) ≤ Cardinal.mk (Fin 1) := by
    simpa only [hF] using leOfHom (F.map f)
  simp at h

end LeanCategories.Foundation.MonoSets
