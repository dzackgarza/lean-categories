/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

An injection followed by its partial inverse is the identity.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- An injection followed by its partial inverse is the identity. -/
theorem dagger_comp_self (f : X ↪ Y) : (dagger f).comp (f : X →. Y) = PFun.id X := by
  ext a b
  rw [PFun.comp_apply, PFun.coe_val]
  erw [Part.mem_bind_iff]
  simp only [Part.mem_some_iff, PFun.id_apply, dagger, Part.mem_mk_iff]
  constructor
  · rintro ⟨y, rfl, h, hb⟩
    exact hb.symm.trans (f.injective h.choose_spec)
  · intro hb
    have hfb : f b = f a := congrArg f hb
    set h : ∃ x, f x = f a := ⟨b, hfb⟩
    refine ⟨f a, rfl, h, ?_⟩
    exact f.injective (h.choose_spec.trans hfb.symm)

end LeanCategories.Foundation.MonoSets
