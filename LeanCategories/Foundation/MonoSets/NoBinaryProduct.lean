/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

The set with two elements has no product with itself in the category of injective maps.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The set with two elements has no product with itself in the category of injective maps. -/
theorem no_binary_product : ¬ ∃ (P : MonoSetCat.{0}) (p q : P ⟶ of (Fin 2)), Function.Bijective (fun
    x => (p.hom x, q.hom x)) := by
  rintro ⟨P, p, q, hbij⟩
  have hp : Function.Injective p.hom := (mono_iff_injective p.hom).mp p.property
  obtain ⟨x₀, hx₀⟩ := hbij.2 (0, 0)
  obtain ⟨x₁, hx₁⟩ := hbij.2 (0, 1)
  have hp₀ : p.hom x₀ = 0 := by simpa using congrArg Prod.fst hx₀
  have hp₁ : p.hom x₁ = 0 := by simpa using congrArg Prod.fst hx₁
  have hxx : x₀ = x₁ := hp (hp₀.trans hp₁.symm)
  have hq₀ : q.hom x₀ = 0 := by simpa using congrArg Prod.snd hx₀
  have hq₁ : q.hom x₁ = 1 := by simpa using congrArg Prod.snd hx₁
  have hq : q.hom x₀ = q.hom x₁ := by rw [hxx]
  rw [hq₀, hq₁] at hq
  exact absurd hq (by decide)

end LeanCategories.Foundation.MonoSets
