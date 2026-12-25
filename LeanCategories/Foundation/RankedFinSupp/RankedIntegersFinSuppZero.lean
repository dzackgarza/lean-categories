module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_zero`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_zero : rankedIntegers.finSuppRank 0 0 = 0 := by
  simp [RankedSet.finSuppRank]

end LeanCategories.Foundation
