/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The map on subsets with `k` elements that an injection gives is injective.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The map on subsets with `k` elements that an injection gives is injective. -/
theorem map_injective (k : ℕ) {X Y : MonoSetCat.{u}} (f : X ⟶ Y) :
    Function.Injective (Set.powersetCard.map k (toEmbedding f)) := by
  intro s t h
  apply Subtype.ext
  apply Finset.map_injective (toEmbedding f)
  exact congrArg Subtype.val h

end LeanCategories.Foundation.MonoSets
