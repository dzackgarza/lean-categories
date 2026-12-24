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
theorem card_heisenbergTwo : Nat.card HeisenbergTwo = 8 := by
  rw [Nat.card_congr (Heisenberg.equivProd _), Nat.card_eq_fintype_card]
  decide

/-- An element lies in the centre if and only if it is `(0, 0, 0)` or `(0, 0, 1)`. -/
theorem mem_center_heisenbergTwo (x : HeisenbergTwo) :
    x ∈ Subgroup.center HeisenbergTwo ↔ x = ⟨0, 0, 0⟩ ∨ x = ⟨0, 0, 1⟩ := by
      rw [Subgroup.mem_center_iff]
      constructor
      · intro h
        obtain ⟨a, b, c⟩ := x
        have hb : b = 0 := by
          simpa using congrArg Heisenberg.value (h ⟨1, 0, 0⟩)
        have ha : a = 0 := by
          simpa using congrArg Heisenberg.value (h ⟨0, 1, 0⟩)
        subst a
        subst b
        have hc : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
        rcases hc c with rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
      · rintro (rfl | rfl) y <;> ext <;> simp [add_comm]

/-- The commutator of `(1, 0, 0)` and `(0, 1, 0)` is `(0, 0, 1)`. -/
theorem commutator_heisenbergTwo :
    ⁅(⟨1, 0, 0⟩ : HeisenbergTwo), (⟨0, 1, 0⟩ : HeisenbergTwo)⁆ = ⟨0, 0, 1⟩ := by
      rw [commutatorElement_def]
      ext <;> simp only [Heisenberg.mul_left, add_zero, Heisenberg.inv_left,
        ZMod.neg_eq_self_mod_two, neg_zero, Heisenberg.mul_right, zero_add, Heisenberg.inv_right,
        Heisenberg.mul_value, AddMonoidHom.coe_mul, AddMonoidHom.coe_mulLeft, mul_one, mul_zero,
        Heisenberg.inv_value, add_eq_left]
      all_goals decide

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
