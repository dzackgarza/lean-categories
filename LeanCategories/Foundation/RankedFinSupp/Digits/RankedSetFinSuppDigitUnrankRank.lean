module

public import LeanCategories.Foundation.RankedFinSupp.Digits.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The function at the position of `f` is `f`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The function at the position of `f` is `f`. -/
theorem RankedSet.finSuppDigit_unrank_rank (E : RankedSet) {b : ℕ} (hE : E.shape = .finite b)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) (f : E.FinSuppCarrier zero) :
    E.finSuppDigitUnrank hE zero h0 (E.finSuppDigitRank b zero f) = f := by
  let _ : Zero E.carrier := ⟨zero⟩
  have hreal (k : ℕ) : E.realized k ↔ k < b := by simp [RankedSet.realized, hE]
  have hb : 0 < b := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    have := (r.rank zero).isLt
    omega
  have hb1 : 1 ≤ b := hb
  have hlt (x : E.carrier) : E.indexOf x < b := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact (r.rank x).isLt
  have hnth (k : ℕ) (hk : k < b) (x : E.carrier) (hx : E.indexOf x = k) :
      E.nth k ((hreal k).2 hk) = x := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    simp only [RankedSet.indexOf] at hx
    exact (congrArg r.rank.symm (Fin.ext (a := ⟨k, hk⟩) hx.symm)).trans (r.rank.symm_apply_apply x)
  -- The sum of the digits below position `j` is at most `b ^ j - 1`.
  have hgeom (j : ℕ) : (∑ i ∈ Finset.range j, (b - 1) * b ^ i) + 1 = b ^ j := by
    induction j with
    | zero => simp
    | succ j ih =>
        rw [Finset.sum_range_succ, pow_succ]
        calc ((∑ i ∈ Finset.range j, (b - 1) * b ^ i) + (b - 1) * b ^ j) + 1
            = ((∑ i ∈ Finset.range j, (b - 1) * b ^ i) + 1) + (b - 1) * b ^ j := by ring
          _ = b ^ j + (b - 1) * b ^ j := by rw [ih]
          _ = (b - 1 + 1) * b ^ j := by ring
          _ = b ^ j * b := by rw [Nat.sub_add_cancel hb1]; ring
  -- The `j`-th digit of the position of `f` is the position of `f j`.
  have hdigit (j : ℕ) : E.finSuppDigitRank b zero f / b ^ j % b = E.indexOf (f j) := by
    set lo := ∑ i ∈ Finset.filter (fun i => i < j) f.support, E.indexOf (f i) * b ^ i with hlo_def
    set hi := ∑ i ∈ Finset.filter (fun i => ¬ i = j) (Finset.filter (fun i => ¬ i < j) f.support),
        E.indexOf (f i) * b ^ (i - (j + 1)) with hhi_def
    have hpow : 0 < b ^ j := pow_pos hb j
    -- The digits below `j` add up to less than `b ^ j`.
    have hlo : lo < b ^ j := by
      have h1 : ∀ i ∈ Finset.filter (fun i => i < j) f.support,
          E.indexOf (f i) * b ^ i ≤ (b - 1) * b ^ i := by
        intro i _
        exact Nat.mul_le_mul_right _ (by have := hlt (f i); omega)
      rw [hlo_def]
      calc _ ≤ ∑ i ∈ Finset.filter (fun i => i < j) f.support, (b - 1) * b ^ i :=
            Finset.sum_le_sum h1
        _ ≤ ∑ i ∈ Finset.range j, (b - 1) * b ^ i := by
            apply Finset.sum_le_sum_of_subset
            intro i hi
            exact Finset.mem_range.2 (Finset.mem_filter.1 hi).2
        _ = b ^ j - 1 := by rw [← hgeom j]; omega
        _ < b ^ j := by omega
    -- The digit at `j` is the position of `f j`, also when `j` is not in the support of `f`.
    have hmid : ∑ i ∈ Finset.filter (fun i => i = j) (Finset.filter (fun i => ¬ i < j) f.support),
        E.indexOf (f i) * b ^ i = E.indexOf (f j) * b ^ j := by
      refine Finset.sum_eq_single j (fun i hi hne => ?_) ?_
      · exact absurd (Finset.mem_filter.1 hi).2 hne
      · intro hj
        have hfj : f j = 0 := by
          apply Finsupp.notMem_support_iff.1
          intro hjs
          apply hj
          simp only [Finset.mem_filter]
          exact ⟨⟨hjs, Nat.lt_irrefl j⟩, trivial⟩
        have h0j : E.indexOf (f j) = 0 := by
          rw [hfj]
          show E.indexOf zero = 0
          exact h0
        rw [h0j, Nat.zero_mul]
    -- The digits above `j` add up to a multiple of `b ^ (j + 1)`.
    have hhigh : ∑ i ∈ Finset.filter (fun i => ¬ i = j) (Finset.filter (fun i => ¬ i < j)
        f.support), E.indexOf (f i) * b ^ i = b ^ (j + 1) * hi := by
      rw [hhi_def, Finset.mul_sum]
      refine Finset.sum_congr rfl fun i hi => ?_
      have hi' := Finset.mem_filter.1 hi
      have hi'' := Finset.mem_filter.1 hi'.1
      rw [← pow_sub_mul_pow b (show j + 1 ≤ i by omega)]
      ring
    -- The position of `f`, split at `j`.
    have h1 : ∑ i ∈ f.support, E.indexOf (f i) * b ^ i
        = lo + ∑ i ∈ Finset.filter (fun i => ¬ i < j) f.support, E.indexOf (f i) * b ^ i := by
      rw [hlo_def]
      exact (Finset.sum_filter_add_sum_filter_not f.support (fun i => i < j)
        (fun i => E.indexOf (f i) * b ^ i)).symm
    have h2 : ∑ i ∈ Finset.filter (fun i => ¬ i < j) f.support, E.indexOf (f i) * b ^ i
        = (∑ i ∈ Finset.filter (fun i => i = j) (Finset.filter (fun i => ¬ i < j) f.support),
            E.indexOf (f i) * b ^ i) +
          ∑ i ∈ Finset.filter (fun i => ¬ i = j) (Finset.filter (fun i => ¬ i < j) f.support),
            E.indexOf (f i) * b ^ i :=
      (Finset.sum_filter_add_sum_filter_not (Finset.filter (fun i => ¬ i < j) f.support)
        (fun i => i = j) (fun i => E.indexOf (f i) * b ^ i)).symm
    have hsplit : E.finSuppDigitRank b zero f
        = lo + (E.indexOf (f j) * b ^ j + b ^ (j + 1) * hi) := by
      show (∑ i ∈ f.support, E.indexOf (f i) * b ^ i) = _
      rw [h1, h2, hmid, hhigh]
    have hEq : lo + (E.indexOf (f j) * b ^ j + b ^ j * b * hi)
        = lo + b ^ j * (E.indexOf (f j) + b * hi) := by ring
    rw [hsplit, pow_succ, hEq, Nat.add_mul_div_left lo _ hpow]
    calc (lo / b ^ j + (E.indexOf (f j) + b * hi)) % b
        = (E.indexOf (f j) + b * hi) % b := by rw [Nat.div_eq_of_lt hlo, zero_add]
      _ = E.indexOf (f j) := by rw [Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (hlt (f j))]
  apply Finsupp.ext
  intro i
  show E.nth (E.finSuppDigitRank b zero f / b ^ i % b) _ = f i
  simp only [hdigit i]
  exact hnth _ (hlt (f i)) _ rfl

end LeanCategories.Foundation
