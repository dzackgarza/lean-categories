module

public import LeanCategories.Foundation.RankedFinSupp.Basic
public import LeanCategories.Foundation.RankedFinSupp.RankedSetFinSuppRankUnrank
public import LeanCategories.Foundation.RankedFinSupp.RankedSetFinSuppUnrankRank

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The position plus one is a product of prime powers.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The position plus one is a product of prime powers. -/
theorem RankedSet.finSupp_indexOf (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) (f : (E.finSupp hE zero h0).carrier) :
    letI : Zero E.carrier := ⟨zero⟩
    (E.finSupp hE zero h0).indexOf f + 1 = Finsupp.prod f fun i x => Nat.nth Nat.Prime i ^ E.indexOf
        x := by
  classical
  let _ : Zero E.carrier := ⟨zero⟩
  change (∏ i ∈ f.support, Nat.nth Nat.Prime i ^ E.indexOf (f i)) - 1 + 1 =
    Finsupp.prod f fun i x => Nat.nth Nat.Prime i ^ E.indexOf x
  have hprime (i : ℕ) : (Nat.nth Nat.Prime i).Prime :=
    Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime i
  have hpos : 0 < ∏ i ∈ f.support, Nat.nth Nat.Prime i ^ E.indexOf (f i) := by
    induction f.support using Finset.induction_on with
    | empty => simp
    | insert a s ha ih =>
      rw [Finset.prod_insert ha]
      exact mul_pos (pow_pos (hprime a).pos _) ih
  rw [Nat.sub_add_cancel (Nat.succ_le_of_lt hpos)]
  rfl

end LeanCategories.Foundation
