module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic
public import LeanCategories.Foundation.RankedFinSupp.RankedSetFinSuppUnrankRank
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitUnrankRank
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitRankUnrank

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The statement `RankedSet.finSuppOf_omega`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.finSuppOf_omega (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) : E.finSuppOf zero h0 = E.finSupp hE zero h0 := by
  obtain ⟨X, s, r⟩ := E
  cases hE
  rfl

end LeanCategories.Foundation
