module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_four`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_four : rankedIntegers.finSuppRank 0 (Finsupp.single 2 (-1)) = 4 := by
  have h : rankedIntegers.indexOf (-1) = 1 := rfl
  simp [RankedSet.finSuppRank, h]

end LeanCategories.Foundation
