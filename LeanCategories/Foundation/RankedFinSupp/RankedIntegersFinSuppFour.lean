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
  have h0 : (-1 : ℤ) ≠ 0 := by norm_num
  have h : rankedIntegers.indexOf (-1 : ℤ) = 1 := rfl
  unfold RankedSet.finSuppRank
  simp only [Finsupp.support_single 2 h0, Finset.prod_singleton, Finsupp.single_eq_same, h,
    Nat.nth_prime_two_eq_five, pow_one]

end LeanCategories.Foundation
