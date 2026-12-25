/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

Every set has exactly one subset with no element.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Every set has exactly one subset with no element. -/
@[instance_reducible] def kSubsetsZero (X : Type u) : Unique (Set.powersetCard X 0) := by
  refine ⟨⟨⟨∅, Finset.card_empty⟩⟩, fun s => Subtype.ext ?_⟩
  exact Finset.card_eq_zero.mp (Set.powersetCard.card_eq s)

end LeanCategories.Foundation.MonoSets
