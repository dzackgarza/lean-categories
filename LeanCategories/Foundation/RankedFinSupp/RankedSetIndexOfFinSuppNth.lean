module

public import LeanCategories.Foundation.RankedFinSupp.Basic
public import LeanCategories.Foundation.RankedFinSupp.RankedSetFinSuppRankUnrank
public import LeanCategories.Foundation.RankedFinSupp.RankedSetFinSuppUnrankRank

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The position of a value of the function at position `m` is an exponent of `m + 1`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The position of a value of the function at position `m` is an exponent of `m + 1`. -/
theorem RankedSet.indexOf_finSupp_nth (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) (m : ℕ) (h : (E.finSupp hE zero h0).realized m) (i : ℕ) :
    letI : Zero E.carrier := ⟨zero⟩
    E.indexOf ((E.finSupp hE zero h0).nth m h i) = (m + 1).factorization (Nat.nth Nat.Prime i) := by
  classical
  let _ : Zero E.carrier := ⟨zero⟩
  have hnth (k : ℕ) :
      E.indexOf (E.nth k (by simp [RankedSet.realized, hE])) = k := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact r.rank.apply_symm_apply k
  have hval : (E.finSupp hE zero h0).nth m h i =
      E.nth ((m + 1).factorization (Nat.nth Nat.Prime i)) (by simp [RankedSet.realized, hE]) := by
    change (E.finSuppUnrank hE zero h0 m) i = _
    rw [RankedSet.finSuppUnrank]
    rw [Finsupp.mapRange_apply, Finsupp.comapDomain_apply]
  rw [hval, hnth]

end LeanCategories.Foundation
