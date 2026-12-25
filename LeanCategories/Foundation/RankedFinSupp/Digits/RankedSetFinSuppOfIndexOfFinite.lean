module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitUnrankRank
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitRankUnrank

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The statement `RankedSet.finSuppOf_indexOf_finite`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.finSuppOf_indexOf_finite (E : RankedSet) {b : ℕ} (hE : E.shape = .finite b)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) (f : E.FinSuppCarrier zero) :
    (E.finSuppOf zero h0).indexOf f = E.finSuppDigitRank b zero f := by
  obtain ⟨X, s, r⟩ := E
  have hs : s = .finite b := hE
  subst hs
  simp only [RankedSet.indexOf] at h0 ⊢
  simp only [finSuppShape]
  split
  · rename_i hb
    have hb0 := (r.rank zero).isLt
    have hb1 : b = 1 := by omega
    subst hb1
    have hzero : ∀ x : X, (r.rank x).val = 0 := fun x => Nat.le_zero.1 (Nat.le_of_lt_succ (r.rank x).isLt)
    refine Eq.trans (show _ = (0 : ℕ) from rfl) ?_.symm
    simp only [RankedSet.finSuppDigitRank, RankedSet.indexOf]
    exact (Finset.sum_eq_zero fun i _ => by rw [hzero, Nat.zero_mul]).symm
  · rename_i hb
    obtain ⟨c, rfl⟩ : ∃ c, b = Nat.succ (Nat.succ c) := ⟨b - 2, by omega⟩
    rfl

end LeanCategories.Foundation
