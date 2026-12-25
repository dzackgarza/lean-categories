module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_two`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_two : rankedIntegers.finSuppRank 0 (Finsupp.single 1 (-1)) = 2 := by
  have h0 : (-1 : ℤ) ≠ 0 := by norm_num
  unfold RankedSet.finSuppRank RankedSet.indexOf
  simp only [Finsupp.support_single 1 h0, Finset.prod_singleton, Finsupp.single_eq_same, h0]
  have h : rankedIntegers.ranking.rank (-1 : ℤ) = 1 := rfl
  simp only [h, Nat.nth_prime_one_eq_three, pow_one]
  decide

end LeanCategories.Foundation
