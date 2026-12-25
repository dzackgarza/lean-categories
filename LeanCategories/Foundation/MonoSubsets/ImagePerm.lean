/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The image does not change when the `k` elements are permuted.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The image does not change when the `k` elements are permuted. -/
theorem image_perm (k) {X : Type u} (g : Fin k ↪ X) (σ : Equiv.Perm (Fin k)) :
    image k (σ.toEmbedding.trans g) = image k g := by
  apply SetLike.ext
  intro x
  simp only [image, Set.powersetCard.mem_ofFinEmb_iff_mem_range, Set.mem_range]
  constructor
  · rintro ⟨i, hi⟩
    exact ⟨σ i, hi⟩
  · rintro ⟨i, hi⟩
    refine ⟨σ.symm i, ?_⟩
    simp [hi]

end LeanCategories.Foundation.MonoSets
