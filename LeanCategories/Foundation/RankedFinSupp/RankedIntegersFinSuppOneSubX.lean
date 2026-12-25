module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_one_sub_x`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_one_sub_x :
    rankedIntegers.finSuppRank 0 (Finsupp.single 0 1 + Finsupp.single 1 (-1)) = 11 := by
  rw [RankedSet.finSuppRank,
    Finsupp.support_single_add_single (f₁ := (0 : ℕ)) (f₂ := (1 : ℕ)) (by decide) (by decide)
      (by decide),
    Finset.prod_pair (by decide : (0 : ℕ) ≠ 1)]
  have hf0 : ((Finsupp.single (0 : ℕ) (1 : ℤ) + Finsupp.single 1 (-1 : ℤ)) : ℕ →₀ ℤ) 0 = 1 := by
    rw [Finsupp.add_apply, Finsupp.single_apply, Finsupp.single_apply]
    decide
  have hf1 : ((Finsupp.single (0 : ℕ) (1 : ℤ) + Finsupp.single 1 (-1 : ℤ)) : ℕ →₀ ℤ) 1 = -1 := by
    rw [Finsupp.add_apply, Finsupp.single_apply, Finsupp.single_apply]
    decide
  have h1 : rankedIntegers.indexOf (1 : ℤ) = 2 := by decide
  have h2 : rankedIntegers.indexOf (-1 : ℤ) = 1 := by decide
  rw [hf0, hf1, Nat.nth_prime_zero_eq_two, Nat.nth_prime_one_eq_three, h1, h2]
  decide

end LeanCategories.Foundation
