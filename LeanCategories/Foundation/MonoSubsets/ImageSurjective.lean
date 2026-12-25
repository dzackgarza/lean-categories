/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

Every subset with `k` elements is the image of an injection from `[k]`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Every subset with `k` elements is the image of an injection from `[k]`. -/
theorem image_surjective (k) (X : Type u) : Function.Surjective (image k : (Fin k ↪ X) → _) := by
  intro s
  exact Set.powersetCard.ofFinEmb_surjective k X s

end LeanCategories.Foundation.MonoSets
