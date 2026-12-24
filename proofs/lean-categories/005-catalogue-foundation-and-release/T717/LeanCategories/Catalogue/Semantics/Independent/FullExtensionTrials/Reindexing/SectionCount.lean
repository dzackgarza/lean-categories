/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Reindexing.Definitions
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# The number of sections of a double cover of a finite set

Each fibre of a double cover has 2 elements. A section chooses one element in each fibre. So a
double cover of a set with `n` elements has `2 ^ n` sections: 4 over a set with 2 elements and 8
over one with 3.
-/

universe u

namespace CasCatalogue.Independent.FullExtensionTrials.Reindexing

/-- Each fibre of a double cover has 2 elements. -/
theorem DoubleCover.card_fibre {B : Type u} (E : DoubleCover B) (b : B) :
    Nat.card {e : E.Total // E.proj e = b} = 2 := by --P
  obtain ⟨e, he⟩ := E.exists_proj b
  rw [Nat.card_eq_two_iff]
  refine ⟨⟨e, he⟩, ⟨E.swap e, (E.proj_swap e).trans he⟩, ?_, ?_⟩
  · intro h
    exact E.swap_ne e (congrArg Subtype.val h).symm
  · ext ⟨e', he'⟩
    simpa [Subtype.ext_iff] using E.eq_or_eq_swap e e' (he.trans he'.symm)
--E

/-- A section is a choice of one element in each fibre. -/
def DoubleCover.sectionsEquiv {B : Type u} (E : DoubleCover B) :
    E.Sections ≃ ((b : B) → {e : E.Total // E.proj e = b}) where
  toFun s b := ⟨s.val b, s.property b⟩
  invFun t := ⟨fun b => (t b).val, fun b => (t b).property⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- A double cover of a finite set `B` has `2 ^ |B|` sections. -/
theorem DoubleCover.card_sections {B : Type u} [Finite B] (E : DoubleCover B) :
    Nat.card E.Sections = 2 ^ Nat.card B := by --P
  have := Fintype.ofFinite B
  rw [Nat.card_congr E.sectionsEquiv, Nat.card_pi]
  simp [DoubleCover.card_fibre, Nat.card_eq_fintype_card]
--E

/-- A double cover of a set with 2 elements has 4 sections. -/
theorem DoubleCover.card_sections_two (E : DoubleCover (Fin 2)) : Nat.card E.Sections = 4 := by --P
  simp [DoubleCover.card_sections]
--E

/-- The pullback of a double cover along a map `Fin 3 → Fin 2` has 8 sections. -/
theorem DoubleCover.card_sections_pullback (f : Fin 3 → Fin 2) (E : DoubleCover (Fin 2)) :
    Nat.card (E.pullback f).Sections = 8 := by --P
  simp [DoubleCover.card_sections]
--E

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
