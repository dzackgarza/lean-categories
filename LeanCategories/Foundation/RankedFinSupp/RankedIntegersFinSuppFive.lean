module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The statement `rankedIntegers_finSupp_five`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem rankedIntegers_finSupp_five : rankedIntegers.finSuppRank 0 (Finsupp.single 0 (-1) +
    Finsupp.single 1 (-1)) = 5 := by
  classical
  let _ : Zero ℤ := ⟨0⟩
  change (Finsupp.single 0 (-1) + Finsupp.single 1 (-1)).prod
    (fun i x => Nat.nth Nat.Prime i ^ rankedIntegers.indexOf x) - 1 = 5
  have h0 (i : ℕ) : Nat.nth Nat.Prime i ^ rankedIntegers.indexOf (0 : ℤ) = 1 := by
    rw [show rankedIntegers.indexOf (0 : ℤ) = 0 from rfl, pow_zero]
  have hd : Disjoint (Finsupp.single 0 (-1) : ℕ →₀ ℤ).support
      (Finsupp.single 1 (-1)).support :=
    (Finsupp.support_single_disjoint (b := (-1 : ℤ)) (b' := (-1 : ℤ))
      (i := 0) (j := 1) (by decide) (by decide)).mpr (by decide)
  rw [Finsupp.prod_add_index_of_disjoint hd,
    Finsupp.prod_single_index (h0 0), Finsupp.prod_single_index (h0 1)]
  rw [show rankedIntegers.indexOf (-1 : ℤ) = 1 from rfl,
    Nat.nth_prime_zero_eq_two, Nat.nth_prime_one_eq_three]
  decide

end LeanCategories.Foundation
