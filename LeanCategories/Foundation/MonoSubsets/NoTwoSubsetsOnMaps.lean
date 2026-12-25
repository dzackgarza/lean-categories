/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

No functor on all maps has the subsets with two elements as its value on every set: a map from two
elements to one element would give a map to the empty set.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- No functor on all maps has the subsets with two elements as its value on every set: a map from
two elements to one element would give a map to the empty set. -/
theorem no_two_subsets_on_maps :
    ∀ F : Type ⥤ Type, IsEmpty (∀ X, F.obj X ≃ Set.powersetCard X 2) := by
  intro F
  rw [isEmpty_iff]
  intro h
  let s : Set.powersetCard Bool 2 :=
    Set.powersetCard.ofCard (s := ({true, false} : Finset Bool)) (by decide)
  let x : F.obj Bool := (h Bool).symm s
  let y : F.obj Unit := F.map (TypeCat.ofHom (fun _ : Bool => ())) x
  have hy : Set.powersetCard Unit 2 := (h Unit) y
  have hcard : (hy : Finset Unit).card = 2 := hy.prop
  have hle : (hy : Finset Unit).card ≤ 1 := by
    simpa using Finset.card_le_univ (hy : Finset Unit)
  omega

end LeanCategories.Foundation.MonoSets
