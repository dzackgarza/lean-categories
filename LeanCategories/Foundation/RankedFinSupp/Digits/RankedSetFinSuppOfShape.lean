module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitUnrankRank
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitRankUnrank
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppOfCarrier

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The statement `RankedSet.finSuppOf_shape`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.finSuppOf_shape (E : RankedSet) (zero : E.carrier) (h0 : E.indexOf zero = 0) :
    (E.finSuppOf zero h0).shape = finSuppShape E.shape := by
  rfl

end LeanCategories.Foundation
