/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedSet.RankedSetCardEq

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.infinite`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.infinite (E : RankedSet) (h : E.shape = .omega) : Infinite E.carrier := by
  rcases E with ⟨carrier, shape, ranking⟩
  cases shape with
  | finite n => simp at h
  | omega => exact ranking.infinite_nat

end LeanCategories.Foundation
