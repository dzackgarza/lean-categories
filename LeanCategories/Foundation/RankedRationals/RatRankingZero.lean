module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff
public import LeanCategories.Foundation.RankedRationals.InfiniteIsRatCode

@[expose] public section

/-!
# The ranking of the rationals

0 has position 0.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- 0 has position 0. -/
theorem ratRanking_zero : ratRanking.rank 0 = 0 := by
  decide +kernel

end LeanCategories.Foundation
