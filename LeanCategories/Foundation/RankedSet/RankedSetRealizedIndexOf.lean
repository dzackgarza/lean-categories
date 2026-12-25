/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.realized_indexOf`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.realized_indexOf (E : RankedSet) (x : E.carrier) : E.realized (E.indexOf x) := by
  obtain ⟨_, shape, ranking⟩ := E
  cases shape with
  | finite n => exact (ranking.rank x).isLt
  | omega => trivial

end LeanCategories.Foundation
