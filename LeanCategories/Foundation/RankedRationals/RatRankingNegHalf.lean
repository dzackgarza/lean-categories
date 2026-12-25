module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff
public import LeanCategories.Foundation.RankedRationals.InfiniteIsRatCode

@[expose] public section

/-!
# The ranking of the rationals

-1/2 has position 2.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- -1/2 has position 2. -/
theorem ratRanking_neg_half : ratRanking.rank (-1/2) = 2 := by
  decide +kernel

end LeanCategories.Foundation
