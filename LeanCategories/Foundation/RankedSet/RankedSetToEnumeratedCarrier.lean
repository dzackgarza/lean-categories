/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.toEnumerated_carrier`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.toEnumerated_carrier (E : RankedSet) : E.toEnumerated.carrier = E.carrier := by
  rfl

end LeanCategories.Foundation
