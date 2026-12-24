/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.nth_injective`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.nth_injective (E : RankedSet) {j k : ℕ} (hj : E.realized j) (hk : E.realized k)
    (h : E.nth j hj = E.nth k hk) : j = k := by
  cases E with
  | mk carrier shape ranking =>
    cases shape with
    | finite n =>
      simp only [RankedSet.nth] at h
      have hh := ranking.rank.symm.injective h
      exact congrArg Fin.val hh
    | omega =>
      simp only [RankedSet.nth] at h
      exact ranking.rank.symm.injective h

end LeanCategories.Foundation
