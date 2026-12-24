/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.indexOf_nth`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.indexOf_nth (E : RankedSet) (k : ℕ) (h : E.realized k) : E.indexOf (E.nth k h) = k
    := by
  rcases E with ⟨carrier, shape, ranking⟩
  cases shape with
  | finite n =>
      exact congrArg Fin.val (ranking.rank.apply_symm_apply ⟨k, h⟩)
  | omega =>
      exact ranking.rank.apply_symm_apply k

end LeanCategories.Foundation
