module

public import LeanCategories.Foundation.RankedFinSupp.Basic

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The position of the function at position `m` is `m`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The position of the function at position `m` is `m`. -/
theorem RankedSet.finSupp_rank_unrank (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) (m : ℕ) :
    E.finSuppRank zero (E.finSuppUnrank hE zero h0 m) = m := by
  classical
  let _ : Zero E.carrier := ⟨zero⟩
  have hnth (k : ℕ) :
      E.indexOf (E.nth k (by simp [RankedSet.realized, hE])) = k := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact r.rank.apply_symm_apply k
  have hmap :
      (E.finSuppUnrank hE zero h0 m).prod
          (fun i x => Nat.nth Nat.Prime i ^ E.indexOf x) =
        ((m + 1).factorization.comapDomain (Nat.nth Nat.Prime)
          (Nat.nth_injective Nat.infinite_setOfPred_prime).injOn).prod
          (fun i k => Nat.nth Nat.Prime i ^ k) := by
    rw [RankedSet.finSuppUnrank]
    rw [Finsupp.prod_mapRange_index (fun i => by
      change Nat.nth Nat.Prime i ^ E.indexOf zero = 1
      rw [h0, pow_zero])]
    apply Finsupp.prod_congr
    intro i hi
    rw [hnth]
  have hbij : Set.BijOn (Nat.nth Nat.Prime)
      (Nat.nth Nat.Prime ⁻¹' ↑(m + 1).factorization.support)
      ↑(m + 1).factorization.support := by
    refine Set.BijOn.mk (fun _ hi => hi)
      (Nat.nth_injective Nat.infinite_setOfPred_prime).injOn ?_
    intro p hp
    have hpp : p.Prime := Nat.prime_of_mem_primeFactors (by
      simpa only [Nat.support_factorization, Finset.mem_coe] using hp)
    refine ⟨Nat.count Nat.Prime p, ?_, Nat.nth_count hpp⟩
    change Nat.nth Nat.Prime (Nat.count Nat.Prime p) ∈ (m + 1).factorization.support
    rw [Nat.nth_count hpp]
    simpa only [Finset.mem_coe] using hp
  have hcomap :
      ((m + 1).factorization.comapDomain (Nat.nth Nat.Prime)
        (Nat.nth_injective Nat.infinite_setOfPred_prime).injOn).prod
        (fun i k => Nat.nth Nat.Prime i ^ k) = m + 1 := by
    calc
      _ = (m + 1).factorization.prod (fun p k => p ^ k) := by
        simpa only [Function.comp_def] using
          (Finsupp.prod_comapDomain (Nat.nth Nat.Prime) (m + 1).factorization
            (fun p k => p ^ k) hbij)
      _ = m + 1 := Nat.prod_factorization_pow_eq_self (by simp)
  change (E.finSuppUnrank hE zero h0 m).prod
    (fun i x => Nat.nth Nat.Prime i ^ E.indexOf x) - 1 = m
  rw [hmap, hcomap]
  simp

end LeanCategories.Foundation
