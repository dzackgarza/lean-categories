module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_cubic`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_cubic :
    rankedIntegers.finSuppRank 0 (Finsupp.single 0 1 + Finsupp.single 3 2) = 9603 := by
  rw [RankedSet.finSuppRank,
    Finsupp.support_single_add_single (f₁ := (0 : ℕ)) (f₂ := (3 : ℕ)) (by decide) (by decide)
      (by decide),
    Finset.prod_pair (by decide : (0 : ℕ) ≠ 3)]
  simp only []
  have hf0 : ((Finsupp.single (0 : ℕ) (1 : ℤ) + Finsupp.single 3 (2 : ℤ)) : ℕ →₀ ℤ) 0 = 1 := by
    rw [add_apply, Finsupp.single_apply, Finsupp.single_apply]
    decide
  have hf3 : ((Finsupp.single (0 : ℕ) (1 : ℤ) + Finsupp.single 3 (2 : ℤ)) : ℕ →₀ ℤ) 3 = 2 := by
    rw [add_apply, Finsupp.single_apply, Finsupp.single_apply]
    decide
  have h1 : rankedIntegers.indexOf (1 : ℤ) = 2 := by decide
  have h2 : rankedIntegers.indexOf (2 : ℤ) = 4 := by decide
  rw [hf0, hf3, Nat.nth_prime_zero_eq_two, Nat.nth_prime_three_eq_seven, h1, h2]
  decide

end LeanCategories.Foundation
