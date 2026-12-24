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
    Nat.card {e : E.Total // E.proj e = b} = 2 := by
      obtain ⟨e, he⟩ := E.exists_proj b
      have hse : E.proj (E.swap e) = b := (E.proj_swap e).trans he
      rw [Nat.card_eq_two_iff]
      refine ⟨⟨e, he⟩, ⟨E.swap e, hse⟩, ?_, ?_⟩
      · intro hcon
        exact E.swap_ne e (Subtype.ext_iff.mp hcon).symm
      · ext ⟨e', he'⟩
        simp only [Set.mem_insert_iff, Set.mem_singleton_iff, Set.mem_univ, iff_true]
        rcases E.eq_or_eq_swap e e' (he.trans he'.symm) with h | h
        · exact Or.inl (Subtype.ext h)
        · exact Or.inr (Subtype.ext h)

/-- A section is a choice of one element in each fibre. -/
def DoubleCover.sectionsEquiv {B : Type u} (E : DoubleCover B) :
    E.Sections ≃ ((b : B) → {e : E.Total // E.proj e = b}) where
  toFun s b := ⟨s.val b, s.property b⟩
  invFun t := ⟨fun b => (t b).val, fun b => (t b).property⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- A double cover of a finite set `B` has `2 ^ |B|` sections. -/
theorem DoubleCover.card_sections {B : Type u} [Finite B] (E : DoubleCover B) :
    Nat.card E.Sections = 2 ^ Nat.card B := by
      have := Fintype.ofFinite B
      rw [Nat.card_congr E.sectionsEquiv, Nat.card_pi]
      simp [DoubleCover.card_fibre, Nat.card_eq_fintype_card]

/-- A double cover of a set with 2 elements has 4 sections. -/
theorem DoubleCover.card_sections_two (E : DoubleCover (Fin 2)) : Nat.card E.Sections = 4 := by
  rw [DoubleCover.card_sections]
  simp

/-- The pullback of a double cover along a map `Fin 3 → Fin 2` has 8 sections. -/
theorem DoubleCover.card_sections_pullback (f : Fin 3 → Fin 2) (E : DoubleCover (Fin 2)) :
    Nat.card (E.pullback f).Sections = 8 := by
      rw [DoubleCover.card_sections]
      simp

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
