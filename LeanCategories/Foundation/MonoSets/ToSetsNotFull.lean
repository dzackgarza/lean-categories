/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

The functor to sets is not full: a constant map on two elements is not injective.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The functor to sets is not full: a constant map on two elements is not injective. -/
theorem toSets_not_full : ¬ toSets.{0}.Full := by
  intro h
  let c : toSets.{0}.obj (of (Fin 2)) ⟶ toSets.{0}.obj (of (Fin 2)) :=
    TypeCat.ofHom (fun _ : Fin 2 => (0 : Fin 2))
  obtain ⟨f, hf⟩ := h.map_surjective c
  have hf' : f.hom = c := hf
  have hinj : Function.Injective ⇑f.hom := (mono_iff_injective _).mp f.property
  rw [hf'] at hinj
  exact absurd (hinj (a₁ := 0) (a₂ := 1) rfl) (by decide)

end LeanCategories.Foundation.MonoSets
