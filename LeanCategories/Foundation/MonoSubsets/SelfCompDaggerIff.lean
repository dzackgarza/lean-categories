/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The partial inverse followed by the injection is the identity exactly when the injection is
surjective.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The partial inverse followed by the injection is the identity exactly when the injection is
surjective. -/
theorem self_comp_dagger_iff (f : X ↪ Y) :
    (f : X →. Y).comp (dagger f) = PFun.id Y ↔ Function.Surjective f := by
  have mem_dagger {x : X} {y : Y} : x ∈ dagger f y ↔ f x = y := by
    constructor
    · rintro ⟨h, rfl⟩
      exact h.choose_spec
    · intro h
      have hp : ∃ x, f x = y := ⟨x, h⟩
      refine ⟨hp, ?_⟩
      apply f.injective
      exact hp.choose_spec.trans h.symm
  constructor
  · intro h y
    have hy : y ∈ (f : X →. Y).comp (dagger f) y := by
      rw [h]
      exact Part.mem_some y
    change y ∈ (dagger f y).bind (f : X →. Y) at hy
    obtain ⟨x, hx, _⟩ := Part.mem_bind_iff.mp hy
    exact ⟨x, mem_dagger.mp hx⟩
  · intro hf
    apply PFun.ext
    intro y z
    change z ∈ (dagger f y).bind (f : X →. Y) ↔ z ∈ Part.some y
    constructor
    · intro h
      obtain ⟨x, hx, hz⟩ := Part.mem_bind_iff.mp h
      have hz' : z = f x := by
        simpa only [PFun.coe_val, Part.mem_some_iff] using hz
      exact Part.mem_some_iff.mpr (hz'.trans (mem_dagger.mp hx))
    · intro h
      have hz : z = y := Part.mem_some_iff.mp h
      obtain ⟨x, hx⟩ := hf y
      subst z
      apply Part.mem_bind_iff.mpr
      refine ⟨x, mem_dagger.mpr hx, ?_⟩
      simpa only [PFun.coe_val, Part.mem_some_iff] using hx.symm

end LeanCategories.Foundation.MonoSets
