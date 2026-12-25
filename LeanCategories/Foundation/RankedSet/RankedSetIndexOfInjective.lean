/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.indexOf_injective`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.indexOf_injective (E : RankedSet) : Function.Injective E.indexOf := by
  rcases E with ⟨X, shape, ranking⟩
  cases shape with
  | finite n =>
    intro x y h
    apply ranking.rank.injective
    exact Fin.ext h
  | omega =>
    intro x y h
    exact ranking.rank.injective h

end LeanCategories.Foundation
