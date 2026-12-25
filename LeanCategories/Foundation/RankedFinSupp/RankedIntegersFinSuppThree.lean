module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_three`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_three : rankedIntegers.finSuppRank 0 (Finsupp.single 0 1) = 3 := by
  rw [RankedSet.finSuppRank]
  change (Finsupp.single (0 : ℕ) (1 : ℤ)).prod
    (fun i x => Nat.nth Nat.Prime i ^ rankedIntegers.indexOf x) - 1 = 3
  rw [Finsupp.prod_single_index (by decide), Nat.nth_prime_zero_eq_two]
  decide

end LeanCategories.Foundation
