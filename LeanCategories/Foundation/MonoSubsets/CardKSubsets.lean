/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

A finite set `X` has `|X|` choose `k` subsets with `k` elements.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- A finite set `X` has `|X|` choose `k` subsets with `k` elements. -/
theorem card_kSubsets (k) (X : Type u) [Fintype X] :
    Nat.card (Set.powersetCard X k) = (Fintype.card X).choose k := by
  simpa only [Nat.card_eq_fintype_card] using Set.powersetCard.card X k

end LeanCategories.Foundation.MonoSets
