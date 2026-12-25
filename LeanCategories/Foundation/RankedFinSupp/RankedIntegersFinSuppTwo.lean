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
  have h0 : (-1 : ℤ) ≠ 0 := by decide
  have hi : rankedIntegers.indexOf (-1 : ℤ) = 1 := rfl
  show (∏ i ∈ (Finsupp.single 1 (-1) : rankedIntegers.FinSuppCarrier 0).support,
      (Nat.nth Nat.Prime i) ^ rankedIntegers.indexOf ((Finsupp.single 1 (-1) :
        rankedIntegers.FinSuppCarrier 0) i)) - 1 = 2
  rw [Finsupp.support_single 1 h0, Finset.prod_singleton, Finsupp.single_eq_same, hi,
    Nat.nth_prime_one_eq_three]
  decide

end LeanCategories.Foundation
