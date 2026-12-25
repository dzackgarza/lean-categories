module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff
public import LeanCategories.Foundation.RankedRationals.InfiniteIsRatCode

@[expose] public section

/-!
# The ranking of the rationals

1/2 has position 4.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- 1/2 has position 4. -/
theorem ratRanking_half : ratRanking.rank (1/2) = 4 := by
  decide +kernel

end LeanCategories.Foundation
