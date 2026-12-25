/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.indexOf_eq_indexMap`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.indexOf_eq_indexMap (E : RankedSet) (x : E.carrier) :
    (EnumeratedSetCat.indexMap E.toEnumerated).hom x = E.indexOf x := by
  rcases E with ⟨carrier, shape, ranking⟩
  cases shape with
  | finite n =>
      exact RankingData.toEncodableFin_encode ranking x
  | omega =>
      exact RankingData.toEncodableNat_encode ranking x

end LeanCategories.Foundation
