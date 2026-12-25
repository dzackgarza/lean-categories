/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The partial inverse of a composite is the composite of the partial inverses in the other order.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The partial inverse of a composite is the composite of the partial inverses in the other order.
-/
theorem dagger_trans (f : X ↪ Y) (g : Y ↪ Z) : dagger (f.trans g) = (dagger f).comp (dagger g) := by
  have hget : ∀ (z' : Z) (hy : (dagger g z').Dom), (dagger g z').get hy = hy.choose :=
    fun _ _ => rfl
  refine PFun.ext' ?_ ?_
  · intro z
    show (∃ w, (f.trans g) w = z) ↔ ((dagger g z).bind (dagger f)).Dom
    constructor
    · intro h
      have hx : g (f (h.choose)) = z := h.choose_spec
      refine ⟨⟨f (h.choose), hx⟩, h.choose, ?_⟩
      rw [hget z ⟨f (h.choose), hx⟩]
      exact (g.injective ((Exists.choose_spec (⟨f (h.choose), hx⟩ : ∃ w, g w = z)).trans
        hx.symm)).symm
    · intro h
      have hf : f (h.2.choose) = h.1.choose := h.2.choose_spec.trans (hget z h.1)
      have hg : g (h.1.choose) = z := h.1.choose_spec
      exact ⟨h.2.choose, by rw [Function.Embedding.trans_apply, hf, hg]⟩
  · intro z hz hz'
    have hx : g (f (hz.choose)) = z := hz.choose_spec
    have hy : f (hz'.2.choose) = hz'.1.choose := hz'.2.choose_spec.trans (hget z hz'.1)
    have hg : g (hz'.1.choose) = z := hz'.1.choose_spec
    have hfg : g (f (hz'.2.choose)) = g (f (hz.choose)) := by rw [hy, hg, hx]
    show hz.choose = hz'.2.choose
    exact (f.injective (g.injective hfg)).symm

end LeanCategories.Foundation.MonoSets
