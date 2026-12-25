module

public import LeanCategories.Foundation.RankedFinSupp.Basic
public import LeanCategories.Foundation.RankedFinSupp.RankedSetFinSuppRankUnrank

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The function at the position of `f` is `f`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The function at the position of `f` is `f`. -/
theorem RankedSet.finSupp_unrank_rank (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) (f : E.FinSuppCarrier zero) :
    E.finSuppUnrank hE zero h0 (E.finSuppRank zero f) = f := by
  classical
  let _ : Zero E.carrier := ⟨zero⟩
  have hprime (i : ℕ) : (Nat.nth Nat.Prime i).Prime :=
    Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime i
  have hnth (x : E.carrier) :
      E.nth (E.indexOf x) (by simp [RankedSet.realized, hE]) = x := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact r.rank.symm_apply_apply x
  let g : ℕ →₀ ℕ := (f.mapRange E.indexOf h0).embDomain
    ⟨Nat.nth Nat.Prime, Nat.nth_injective Nat.infinite_setOfPred_prime⟩
  have hgprime (p : ℕ) (hp : p ∈ g.support) : p.Prime := by
    dsimp [g] at hp
    obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hp
    exact hprime i
  have hmap : g.prod (fun p k => p ^ k) =
      f.prod (fun i x => Nat.nth Nat.Prime i ^ E.indexOf x) := by
    dsimp [g]
    rw [Finsupp.prod_embDomain]
    rw [Finsupp.prod_mapRange_index (fun i => by rw [pow_zero])]
    rfl
  have hprod : E.finSuppRank zero f + 1 = g.prod (fun p k => p ^ k) := by
    change (∏ i ∈ f.support, Nat.nth Nat.Prime i ^ E.indexOf (f i)) - 1 + 1 = _
    have hpos : 0 < ∏ i ∈ f.support, Nat.nth Nat.Prime i ^ E.indexOf (f i) := by
      induction f.support using Finset.induction_on with
      | empty => simp
      | insert a s ha ih =>
        rw [Finset.prod_insert ha]
        exact mul_pos (pow_pos (hprime a).pos _) ih
    rw [Nat.sub_add_cancel (Nat.succ_le_of_lt hpos)]
    exact hmap.symm
  have hfact : (g.prod (fun p k => p ^ k)).factorization = g := by
    ext q
    rw [Finsupp.prod, Nat.factorization_prod_apply (fun p hp =>
      pow_ne_zero _ (hgprime p hp).ne_zero)]
    calc
      (∑ p ∈ g.support, (p ^ g p).factorization q) =
          ∑ p ∈ g.support, Finsupp.single p (g p) q := by
        apply Finset.sum_congr rfl
        intro p hp
        rw [Nat.Prime.factorization_pow (hgprime p hp)]
      _ = g q := by
        by_cases hq : q ∈ g.support
        · rw [Finset.sum_eq_single q]
          · exact Finsupp.single_eq_same
          · intro p hp hpq
            exact Finsupp.single_eq_of_ne hpq.symm
          · intro h
            exact (h hq).elim
        · rw [Finsupp.notMem_support_iff.mp hq]
          apply Finset.sum_eq_zero
          intro p hp
          exact Finsupp.single_eq_of_ne (fun h => hq (h ▸ hp))
  ext i
  have heval : (E.finSuppRank zero f + 1).factorization (Nat.nth Nat.Prime i) =
      E.indexOf (f i) := by
    rw [hprod, hfact]
    dsimp [g]
    rw [show Nat.nth Nat.Prime i =
      (⟨Nat.nth Nat.Prime, Nat.nth_injective Nat.infinite_setOfPred_prime⟩ : ℕ ↪ ℕ) i from rfl]
    rw [Finsupp.embDomain_apply_self]
    rfl
  change E.nth ((E.finSuppRank zero f + 1).factorization (Nat.nth Nat.Prime i)) _ = f i
  simpa only [heval] using hnth (f i)

/-- The finitely supported functions on ℕ as a ranked set. The value `zero` has position 0, because
all but finitely many exponents of a number are 0. The set `E` is denumerable, because every
exponent occurs. -/
noncomputable abbrev RankedSet.finSupp (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) : RankedSet :=
  ⟨E.FinSuppCarrier zero, .omega, ⟨E.finSuppRank zero, E.finSuppUnrank hE zero h0,
    E.finSupp_unrank_rank hE zero h0, E.finSupp_rank_unrank hE zero h0⟩⟩

/-- The finitely supported functions whose base point is the element at position 0. -/
noncomputable def RankedSet.finSuppStd (E : RankedSet) (hE : E.shape = .omega) : RankedSet :=
  E.finSupp hE (E.nth 0 (by simp [RankedSet.realized, hE])) (by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact r.rank.apply_symm_apply (0 : ℕ))

end LeanCategories.Foundation
