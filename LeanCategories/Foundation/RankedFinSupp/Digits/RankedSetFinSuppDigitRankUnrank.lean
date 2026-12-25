module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic
public import LeanCategories.Foundation.RankedFinSupp.RankedSetFinSuppUnrankRank
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitUnrankRank

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The position of the function at position `m` is `m`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The position of the function at position `m` is `m`. -/
theorem RankedSet.finSuppDigit_rank_unrank (E : RankedSet) {b : ℕ} (hE : E.shape = .finite b) (hb :
    2 ≤ b)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) (m : ℕ) :
    E.finSuppDigitRank b zero (E.finSuppDigitUnrank hE zero h0 m) = m := by
  classical
  let _ : Zero E.carrier := ⟨zero⟩
  have hreal (k : ℕ) : E.realized k ↔ k < b := by simp [RankedSet.realized, hE]
  have hnth (k : ℕ) (hk : k < b) (h : E.realized k) : E.indexOf (E.nth k h) = k := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact congrArg Fin.val (r.rank.apply_symm_apply ⟨k, hk⟩)
  have hsum : ∀ m N : ℕ, m ≤ N →
      (∑ i ∈ Finset.range N, (m / b ^ i % b) * b ^ i) = m := by
    intro m
    induction m using Nat.strong_induction_on with
    | ind m ih =>
      intro N hN
      by_cases hm : m = 0
      · subst m
        simp
      · have hmpos : 0 < m := Nat.pos_of_ne_zero hm
        have hNpos : 0 < N := hmpos.trans_le hN
        obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hNpos)
        have hshift (k : ℕ) : m / b ^ (k + 1) % b = (m / b) / b ^ k % b := by
          rw [Nat.div_div_eq_div_mul, ← pow_succ']
        have hterm (k : ℕ) : (m / b ^ (k + 1) % b) * b ^ (k + 1) =
            b * (((m / b) / b ^ k % b) * b ^ k) := by
          rw [hshift, pow_succ']
          ring
        have hshiftSum :
            (∑ k ∈ Finset.range n, (m / b ^ (k + 1) % b) * b ^ (k + 1)) =
              b * ∑ k ∈ Finset.range n, ((m / b) / b ^ k % b) * b ^ k := by
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl fun k _ => hterm k
        have hq : m / b < m := Nat.div_lt_self hmpos (by omega)
        rw [Finset.sum_range_succ', hshiftSum,
          ih (m / b) hq n (Nat.lt_succ_iff.mp (hq.trans_le hN)),
          pow_zero, Nat.div_one, mul_one]
        simpa [Nat.mul_comm] using Nat.div_add_mod m b
  change (∑ i ∈ (E.finSuppDigitUnrank hE zero h0 m).support,
    E.indexOf ((E.finSuppDigitUnrank hE zero h0 m) i) * b ^ i) = m
  simp only [RankedSet.finSuppDigitUnrank]
  rw [Finset.sum_filter]
  calc
    (∑ i ∈ Finset.range m,
        if m / b ^ i % b ≠ 0 then
          E.indexOf (E.nth (m / b ^ i % b) _) * b ^ i else 0) =
        ∑ i ∈ Finset.range m, (m / b ^ i % b) * b ^ i := by
      apply Finset.sum_congr rfl
      intro i hi
      by_cases hd : m / b ^ i % b = 0
      · simp [hd]
      · rw [ite_eq_left hd, hnth _ (Nat.mod_lt _ (by omega))]
    _ = m := hsum m m le_rfl

/-- The ranked set of finitely supported functions ℕ → E, for every ranked set with a base point at
position 0: by digits when E is finite, by prime exponents when E is denumerable. -/
noncomputable abbrev RankedSet.finSuppOf (E : RankedSet) (zero : E.carrier) (h0 : E.indexOf zero =
    0) : RankedSet :=
  ⟨E.FinSuppCarrier zero, finSuppShape E.shape,
    match hE : E.shape with
    | .omega => ⟨E.finSuppRank zero, E.finSuppUnrank hE zero h0,
        E.finSupp_unrank_rank hE zero h0, E.finSupp_rank_unrank hE zero h0⟩
    | .finite b =>
      if hb : b ≤ 1 then
        cast (congrArg (fun s : SelectedOrderType => RankingData (E.FinSuppCarrier zero) s.Index)
            (ite_eq_left hb).symm)
          (⟨fun _ => (0 : Fin 1), fun _ => E.finSuppDigitUnrank hE zero h0 0, fun _ => by
              have hs : Subsingleton E.shape.Index := by
                rw [hE]
                exact Fin.subsingleton_iff_le_one.2 hb
              have hc : Subsingleton E.carrier := E.ranking.rank.injective.subsingleton
              let _ : Zero E.carrier := ⟨zero⟩
              exact Finsupp.ext fun _ => Subsingleton.elim _ _, fun _ => Subsingleton.elim _ _⟩ :
            RankingData (E.FinSuppCarrier zero) (Fin 1))
      else
        cast (congrArg (fun s : SelectedOrderType => RankingData (E.FinSuppCarrier zero) s.Index)
            (ite_eq_right hb).symm)
          (⟨E.finSuppDigitRank b zero, E.finSuppDigitUnrank hE zero h0,
            E.finSuppDigit_unrank_rank hE zero h0,
            E.finSuppDigit_rank_unrank hE (by omega) zero h0⟩ :
            RankingData (E.FinSuppCarrier zero) ℕ)⟩

end LeanCategories.Foundation
