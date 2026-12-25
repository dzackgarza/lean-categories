module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.RatCodeInjective
public import LeanCategories.Foundation.RankedRationals.IsRatCodeIff
public import LeanCategories.Foundation.RankedRationals.InfiniteIsRatCode

@[expose] public section

/-!
# The ranking of the rationals

The position of a rational is the number of codes below its code.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The position of a rational is the number of codes below its code. -/
theorem ratRanking_rank (q : ℚ) : ratRanking.rank q = Nat.count IsRatCode (ratCode q) := by
  rfl

end LeanCategories.Foundation
