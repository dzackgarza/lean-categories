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
  rw [RankedSet.finSuppRank]
  change (Finsupp.single (0 : ℕ) (1 : ℤ) + Finsupp.single (1 : ℕ) (-1 : ℤ)).prod
    (fun i x => Nat.nth Nat.Prime i ^ rankedIntegers.indexOf x) - 1 = 11
  have h1 : rankedIntegers.indexOf (1 : ℤ) = 2 := rfl
  have h2 : rankedIntegers.indexOf (-1 : ℤ) = 1 := rfl
  have hd : Disjoint (Finsupp.single (0 : ℕ) (1 : ℤ)).support
      (Finsupp.single (1 : ℕ) (-1 : ℤ)).support :=
    (Finsupp.support_single_disjoint (by norm_num) (by norm_num)).2 (by decide)
  rw [Finsupp.prod_add_index_of_disjoint hd]
  rw [Finsupp.prod_single_index (by decide), Finsupp.prod_single_index (by decide)]
  simp [h1, h2, Nat.nth_prime_zero_eq_two, Nat.nth_prime_one_eq_three]

end LeanCategories.Foundation
