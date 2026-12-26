/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

Two injections from `[k]` have the same image exactly when one permutation of `[k]` takes the
first to the second, and that permutation is unique.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Two injections from `[k]` have the same image exactly when one permutation of `[k]` takes the
first to the second, and that permutation is unique. -/
theorem injections_torsor (k) {X : Type u} (g h : Fin k ↪ X) :
    image k g = image k h ↔ ∃! σ : Equiv.Perm (Fin k), σ.toEmbedding.trans g = h := by
  constructor
  · intro himage
    have hrange : Set.range h = Set.range g := by
      have hcoe := congrArg (fun s : Set.powersetCard X k => (s : Set X)) himage.symm
      simpa only [image, Set.powersetCard.coe_ofFinEmb] using hcoe
    refine ⟨Equiv.ofInjectiveRange h g h.injective g.injective hrange, ?_, ?_⟩
    · apply Function.Embedding.ext
      intro i
      exact Equiv.map_ofInjectiveRange_apply h.injective g.injective hrange i
    · intro τ hτ
      apply Equiv.ext
      intro i
      apply g.injective
      have hτi := congrArg (fun e : Fin k ↪ X => e i) hτ
      exact hτi.trans (Equiv.map_ofInjectiveRange_apply h.injective g.injective hrange i).symm
  · rintro ⟨σ, hσ, -⟩
    subst h
    apply SetLike.ext
    intro x
    simp only [image, Set.powersetCard.mem_ofFinEmb_iff_mem_range, Set.mem_range]
    constructor
    · rintro ⟨i, hi⟩
      refine ⟨σ.symm i, ?_⟩
      simp [hi]
    · rintro ⟨i, hi⟩
      exact ⟨σ i, hi⟩

end LeanCategories.Foundation.MonoSets
