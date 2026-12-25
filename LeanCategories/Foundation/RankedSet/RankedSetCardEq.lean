/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.card_eq`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.card_eq (E : RankedSet) {n : ℕ} (h : E.shape = .finite n) : Nat.card E.carrier = n
    := by
  rcases E with ⟨carrier, shape, ranking⟩
  cases shape with
  | finite m =>
    have hmn : m = n := SelectedOrderType.finite.inj h
    subst n
    exact ranking.natCard_fin
  | omega =>
    simp at h

end LeanCategories.Foundation
