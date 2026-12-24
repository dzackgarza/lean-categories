/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `instance : RankedSet.enumeratedFunctor.Faithful`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

instance : RankedSet.enumeratedFunctor.Faithful := by
  exact inferInstanceAs (inducedFunctor RankedSet.toEnumerated).Faithful

end LeanCategories.Foundation
