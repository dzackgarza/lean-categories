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
  have hpos : 0 < ∏ i ∈ f.support, Nat.nth Nat.Prime i ^ E.indexOf (f i) := by
    apply Finset.prod_pos
    intro i hi
    exact pow_pos (Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime i).pos _
  rw [Nat.sub_add_cancel (Nat.succ_le_of_lt hpos)]
  rfl

end LeanCategories.Foundation
