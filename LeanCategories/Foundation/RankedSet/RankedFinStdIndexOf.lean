/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `rankedFinStd_indexOf`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedFinStd_indexOf (n : ℕ) (i : Fin n) : (rankedFinStd n).indexOf i = i.val := by
  rfl

end LeanCategories.Foundation
