/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The inverse of a composite is found by inverting one factor after the other.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The inverse of a composite is found by inverting one factor after the other. -/
theorem totalInverse_trans [Fintype X] [Fintype Y] [DecidableEq Y] [DecidableEq Z] (f : X ↪ Y) (g :
    Y ↪ Z) :
    totalInverse (f.trans g) = Sum.elim (totalInverse f) Sum.inr ∘ totalInverse g := by
  funext y
  change totalInverse (f.trans g) y = Sum.elim (totalInverse f) Sum.inr (totalInverse g y)
  have comp : ∀ x, (f.trans g) x = g (f x) := fun _ => rfl
  by_cases hg : ∃ z ∈ (Finset.univ : Finset Y), g z = y
  · obtain ⟨z, hz, hgz⟩ := hg
    have hitg : totalInverse g y = Sum.inl z := by
      rw [totalInverse, dite_eq_left ⟨z, hz, hgz⟩]
      exact congrArg Sum.inl (g.injective ((Finset.univ.choose_property (fun x => g x = y)
        ⟨z, ⟨hz, hgz⟩, fun w hw => g.injective (hw.2.trans hgz.symm)⟩).trans hgz.symm))
    rw [hitg, Sum.elim_inl]
    by_cases hf : ∃ x ∈ (Finset.univ : Finset X), f x = z
    · obtain ⟨x, hx, hfx⟩ := hf
      have fgy : (f.trans g) x = y := (comp x).trans ((congrArg g hfx).trans hgz)
      have hitf : totalInverse f z = Sum.inl x := by
        rw [totalInverse, dite_eq_left ⟨x, hx, hfx⟩]
        exact congrArg Sum.inl (f.injective ((Finset.univ.choose_property (fun w => f w = z)
          ⟨x, ⟨hx, hfx⟩, fun w hw => f.injective (hw.2.trans hfx.symm)⟩).trans hfx.symm))
      have hitfg : totalInverse (f.trans g) y = Sum.inl x := by
        rw [totalInverse, dite_eq_left ⟨x, hx, fgy⟩]
        exact congrArg Sum.inl ((f.trans g).injective ((Finset.univ.choose_property
          (fun w => (f.trans g) w = y) ⟨x, ⟨hx, fgy⟩, fun w hw =>
            (f.trans g).injective (hw.2.trans fgy.symm)⟩).trans fgy.symm))
      rw [hitf, hitfg]
    · have hng : ¬ ∃ w ∈ (Finset.univ : Finset X), (f.trans g) w = y := by
        intro hx
        obtain ⟨w, hw, hwg⟩ := hx
        apply hf
        refine ⟨w, hw, ?_⟩
        apply g.injective
        rw [← comp w]
        exact hwg.trans hgz.symm
      have missfg : totalInverse (f.trans g) y = Sum.inr 0 := by
        rw [totalInverse, dite_eq_right hng]
      have missf : totalInverse f z = Sum.inr 0 := by rw [totalInverse, dite_eq_right hf]
      rw [missfg, missf]
  · have hng : ¬ ∃ w ∈ (Finset.univ : Finset X), (f.trans g) w = y := by
      intro hx
      obtain ⟨w, hw, hwg⟩ := hx
      exact hg ⟨f w, Finset.mem_univ _, (comp w).symm.trans hwg⟩
    have missfg : totalInverse (f.trans g) y = Sum.inr 0 := by rw [totalInverse, dite_eq_right hng]
    have missg : totalInverse g y = Sum.inr 0 := by rw [totalInverse, dite_eq_right hg]
    rw [missfg, missg, Sum.elim_inr]

end LeanCategories.Foundation.MonoSets
