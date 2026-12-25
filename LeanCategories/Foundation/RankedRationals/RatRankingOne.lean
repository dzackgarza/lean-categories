module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff
public import LeanCategories.Foundation.RankedRationals.InfiniteIsRatCode

@[expose] public section

/-!
# The ranking of the rationals

1 has position 3.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- 1 has position 3. -/
theorem ratRanking_one : ratRanking.rank 1 = 3 := by
  decide +kernel

end LeanCategories.Foundation
