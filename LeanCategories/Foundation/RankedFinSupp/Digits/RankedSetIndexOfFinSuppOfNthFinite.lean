module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitUnrankRank
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitRankUnrank

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The statement `RankedSet.indexOf_finSuppOf_nth_finite`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.indexOf_finSuppOf_nth_finite (E : RankedSet) {b : ℕ} (hE : E.shape = .finite b)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) (m : ℕ)
    (h : (E.finSuppOf zero h0).realized m) (i : ℕ) :
    E.indexOf ((E.finSuppOf zero h0).nth m h i) = m / b ^ i % b := by
  have hb : 0 < b := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact (r.rank zero).pos
  have hreal (k : ℕ) : E.realized k ↔ k < b := by simp [RankedSet.realized, hE]
  have hnth (k : ℕ) (hk : k < b) (h : E.realized k) : E.indexOf (E.nth k h) = k := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact congrArg Fin.val (r.rank.apply_symm_apply ⟨k, hk⟩)
  have hval : (E.finSuppOf zero h0).nth m h i =
      E.nth (m / b ^ i % b) ((hreal _).2 (Nat.mod_lt _ hb)) := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    by_cases hb1 : b ≤ 1
    · have hb_eq : b = 1 := by
        have := (r.rank zero).isLt
        omega
      subst b
      have hm : m = 0 := by
        have hm : m < 1 := by
          simpa [RankedSet.realized, finSuppShape] using h
        omega
      subst m
      change (RankedSet.finSuppDigitUnrank ⟨X, .finite 1, r⟩ rfl zero h0 0) i = _
      rfl
    · obtain ⟨n, rfl⟩ : ∃ n, b = n + 2 := ⟨b - 2, by omega⟩
      change (RankedSet.finSuppDigitUnrank ⟨X, .finite (n + 2), r⟩ rfl zero h0 m) i = _
      rfl
  rw [hval]
  exact hnth _ (Nat.mod_lt _ hb) _

end LeanCategories.Foundation
