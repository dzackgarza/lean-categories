/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.GroupTheory.Perm.Fin
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# Commuting pairs in the symmetric group on 3 points

The symmetric group on 3 points has 6 elements and 3 conjugacy classes, so it has 6 * 3 = 18
pairs `(g, h)` with `g * h = h * g`.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- There are 18 commuting pairs in the symmetric group on 3 points. -/
theorem card_commutingPairs_perm_three :
    Nat.card {p : Equiv.Perm (Fin 3) × Equiv.Perm (Fin 3) // p.1 * p.2 = p.2 * p.1} = 18 := by --P
  rw [Nat.card_eq_fintype_card]
  decide
--E

/-- The 3-cycle `0 ↦ 1 ↦ 2 ↦ 0` and the exchange of 0 and 1 are not a commuting pair. -/
theorem finRotate_swap_not_commute :
    finRotate 3 * Equiv.swap (0 : Fin 3) 1 ≠ Equiv.swap (0 : Fin 3) 1 * finRotate 3 := by --P
  decide
--E

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
