/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GroupValued.Definitions
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.Algebra.Group.Commutator
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# The Heisenberg group of the product of ℤ/2

For the multiplication `ℤ/2 × ℤ/2 → ℤ/2` the Heisenberg group has 8 elements, its centre is
`{(0, 0, 0), (0, 0, 1)}`, and the commutator of `(1, 0, 0)` and `(0, 1, 0)` is `(0, 0, 1)`.
-/

open scoped commutatorElement

namespace CasCatalogue.Independent.FullExtensionTrials.GroupValued

/-- The Heisenberg group of the multiplication of ℤ/2. -/
abbrev HeisenbergTwo : Type :=
  Heisenberg (AddMonoidHom.mul : ZMod 2 →+ ZMod 2 →+ ZMod 2)

/-- It has 8 elements. -/
theorem card_heisenbergTwo : Nat.card HeisenbergTwo = 8 := by --P
  rw [Nat.card_congr (Heisenberg.equivProd _), Nat.card_eq_fintype_card]
  decide
--E

/-- An element lies in the centre if and only if it is `(0, 0, 0)` or `(0, 0, 1)`. -/
theorem mem_center_heisenbergTwo (x : HeisenbergTwo) :
    x ∈ Subgroup.center HeisenbergTwo ↔ x = ⟨0, 0, 0⟩ ∨ x = ⟨0, 0, 1⟩ := by --P
  rw [Subgroup.mem_center_iff]
  constructor
  · intro h
    have h1 := congrArg Heisenberg.value (h ⟨1, 0, 0⟩)
    have h2 := congrArg Heisenberg.value (h ⟨0, 1, 0⟩)
    obtain ⟨a, b, c⟩ := x
    have ha : a = 0 := by simpa using h2.symm
    have hb : b = 0 := by simpa using h1
    subst ha hb
    have key : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
    rcases key c with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
  · rintro (rfl | rfl) y <;> ext <;> simp [add_comm]
--E

/-- The commutator of `(1, 0, 0)` and `(0, 1, 0)` is `(0, 0, 1)`. -/
theorem commutator_heisenbergTwo :
    ⁅(⟨1, 0, 0⟩ : HeisenbergTwo), (⟨0, 1, 0⟩ : HeisenbergTwo)⁆ = ⟨0, 0, 1⟩ := by --P
  rw [commutatorElement_def]
  ext <;> simp <;> rfl
--E

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
