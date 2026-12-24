/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.Perm.Fin
public import Mathlib.GroupTheory.Subgroup.Center

@[expose] public section

/-!
# Central elements of order at most two in four finite groups

For a group `G` let `Z(G)[2]` be the set of the `z` in the centre with `z ^ 2 = 1`. It has 2
elements for the quaternion group with 8 elements, 2 for the dihedral group with 8 elements, 4 for
`(ℤ/2) × (ℤ/2)` and 1 for the symmetric group on 3 points. In Mathlib the first two groups are
`QuaternionGroup 2` and `DihedralGroup 4`.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement

/-- The quaternion group with 8 elements has 2 central elements of order at most two. -/
theorem card_centralInvolutions_quaternion :
    Nat.card {z : QuaternionGroup 2 //
      z ∈ Subgroup.center (QuaternionGroup 2) ∧ z ^ 2 = 1} = 2 := by --P
  rw [Nat.card_eq_fintype_card]
  decide
--E

/-- The dihedral group with 8 elements has 2 central elements of order at most two. -/
theorem card_centralInvolutions_dihedral :
    Nat.card {z : DihedralGroup 4 //
      z ∈ Subgroup.center (DihedralGroup 4) ∧ z ^ 2 = 1} = 2 := by --P
  rw [Nat.card_eq_fintype_card]
  decide
--E

/-- The group `(ℤ/2) × (ℤ/2)` has 4 central elements of order at most two. -/
theorem card_centralInvolutions_klein :
    Nat.card {z : Multiplicative (ZMod 2 × ZMod 2) //
      z ∈ Subgroup.center (Multiplicative (ZMod 2 × ZMod 2)) ∧ z ^ 2 = 1} = 4 := by --P
  rw [Nat.card_eq_fintype_card]
  decide
--E

/-- The symmetric group on 3 points has 1 central element of order at most two. -/
theorem card_centralInvolutions_perm_three :
    Nat.card {z : Equiv.Perm (Fin 3) //
      z ∈ Subgroup.center (Equiv.Perm (Fin 3)) ∧ z ^ 2 = 1} = 1 := by --P
  rw [Nat.card_eq_fintype_card]
  decide
--E

end CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement
