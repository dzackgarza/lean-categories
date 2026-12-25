module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_one`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_one : rankedIntegers.finSuppRank 0 (Finsupp.single 0 (-1)) = 1 := by
  have h : rankedIntegers.indexOf (-1) = 1 := rfl
  simp [RankedSet.finSuppRank, h]

end LeanCategories.Foundation
