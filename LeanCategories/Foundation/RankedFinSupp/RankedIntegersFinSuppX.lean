module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_x`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_x : rankedIntegers.finSuppRank 0 (Finsupp.single 1 1) = 8 := by
  rw [RankedSet.finSuppRank]
  change (Finsupp.single (1 : ℕ) (1 : ℤ)).prod
    (fun i x => Nat.nth Nat.Prime i ^ rankedIntegers.indexOf x) - 1 = 8
  rw [Finsupp.prod_single_index (by decide), Nat.nth_prime_one_eq_three]
  decide

end LeanCategories.Foundation
