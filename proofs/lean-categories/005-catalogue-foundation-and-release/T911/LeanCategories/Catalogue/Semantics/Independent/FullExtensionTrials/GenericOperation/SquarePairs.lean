/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GenericOperation.Counting
public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GenericOperation.SquareForm

@[expose] public section

/-!
# The commuting pairs of the automorphisms of x² + y²

The group of the 8 automorphisms of `x² + y²` on ℤ² has 40 commuting pairs. Its subgroup of the
determinant 1 has 4 elements and is abelian, so it has 16. The stabilizer of `(1, 0)` has 2 elements
and is abelian, so it has 4.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The group of the 8 automorphisms has 40 commuting pairs. -/
theorem card_commutingPairs_squareGroup : Nat.card (CommutingPairs SquareGroup) = 40 := by
  have e : CommutingPairs SquareGroup ≃
      {p : squareMatrices × squareMatrices // p.1.val * p.2.val = p.2.val * p.1.val} :=
    ((Equiv.subtypeEquivRight mem_squareGroup_iff).prodCongr
      (Equiv.subtypeEquivRight mem_squareGroup_iff)).subtypeEquiv fun p => Subtype.ext_iff
  rw [Nat.card_congr e, Nat.card_eq_fintype_card]
  decide

/-- The rotations commute. -/
theorem rotations_comm (x y : rotations) : x * y = y * x := by
  have key : ∀ M ∈ squareMatrices, ∀ N ∈ squareMatrices, M.det = 1 → N.det = 1 →
      M * N = N * M := by decide
  exact Subtype.ext (Subtype.ext (key _ ((mem_squareGroup_iff _).mp x.val.property) _
    ((mem_squareGroup_iff _).mp y.val.property) x.property y.property))

/-- The group of the rotations has 16 commuting pairs. -/
theorem card_commutingPairs_rotations : Nat.card (CommutingPairs rotations) = 16 := by
  rw [card_commutingPairs_of_comm _ rotations_comm, card_rotations]
  rfl

/-- The stabilizer of `(1, 0)` has 4 commuting pairs. -/
theorem card_commutingPairs_fixFirst : Nat.card (CommutingPairs fixFirst) = 4 := by
  have key : ∀ M ∈ squareMatrices, ∀ N ∈ squareMatrices, Matrix.mulVec M ![1, 0] = ![1, 0] →
      Matrix.mulVec N ![1, 0] = ![1, 0] → M * N = N * M := by decide
  have comm : ∀ x y : fixFirst, x * y = y * x := fun x y =>
    Subtype.ext (Subtype.ext (key _ ((mem_squareGroup_iff _).mp x.val.property) _
      ((mem_squareGroup_iff _).mp y.val.property) x.property y.property))
  rw [card_commutingPairs_of_comm _ comm, card_fixFirst]
  rfl

/-- The group of the 8 automorphisms has 5 conjugacy classes. -/
theorem card_conjClasses_squareGroup : Nat.card (ConjClasses SquareGroup) = 5 := by
  have h := card_commutingPairs SquareGroup
  rw [card_commutingPairs_squareGroup, card_squareGroup] at h
  omega

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
