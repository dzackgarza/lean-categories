/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GenericOperation.Definitions
public import Mathlib.GroupTheory.GroupAction.CardCommute
public import Mathlib.Algebra.Group.Subgroup.Finite

@[expose] public section

/-!
# The number of commuting pairs

The number of the commuting pairs of a group is the number of the conjugacy classes times the order
of the group. For an abelian group it is the square of the order. Isomorphic groups have equally
many commuting pairs, and a subgroup of a finite group has at most as many as the group.
-/

universe u v

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The number of commuting pairs is the number of conjugacy classes times the order. -/
theorem card_commutingPairs (G : Type u) [Group G] :
    Nat.card (CommutingPairs G) = Nat.card (ConjClasses G) * Nat.card G := by
  exact card_comm_eq_card_conjClasses_mul_card G

/-- For an abelian group the number of commuting pairs is the square of the order. -/
theorem card_commutingPairs_of_comm (G : Type u) [Group G] (h : ∀ x y : G, x * y = y * x) :
    Nat.card (CommutingPairs G) = Nat.card G ^ 2 := by
  rw [Nat.card_congr (Equiv.subtypeUnivEquiv fun p : G × G => h p.1 p.2), Nat.card_prod, sq]

/-- An isomorphism of groups gives a bijection of the commuting pairs. -/
def CommutingPairs.equivOfMulEquiv {G : Type u} {H : Type v} [Group G] [Group H] (e : G ≃* H) :
    CommutingPairs G ≃ CommutingPairs H where
  toFun := CommutingPairs.map e.toMonoidHom
  invFun := CommutingPairs.map e.symm.toMonoidHom
  left_inv := by
    intro p
    apply Subtype.ext
    simp [CommutingPairs.map]
  right_inv := by
    intro p
    apply Subtype.ext
    simp [CommutingPairs.map]

/-- A subgroup of a finite group has at most as many commuting pairs as the group. -/
theorem card_commutingPairs_subgroup_le (G : Type u) [Group G] [Finite G] (H : Subgroup G) :
    Nat.card (CommutingPairs H) ≤ Nat.card (CommutingPairs G) := by
  exact Nat.card_le_card_of_injective _ (CommutingPairs.map_injective H.subtype_injective)

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
