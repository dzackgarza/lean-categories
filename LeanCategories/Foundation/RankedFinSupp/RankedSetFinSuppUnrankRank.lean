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
  letI : Zero E.carrier := ⟨zero⟩
  have hprime (i : ℕ) : (Nat.nth Nat.Prime i).Prime :=
    Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime i
  have hnth (x : E.carrier) :
      E.nth (E.indexOf x) (by simp [RankedSet.realized, hE]) = x := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact r.rank.symm_apply_apply x
  let g : ℕ →₀ ℕ := (f.mapRange E.indexOf h0).mapDomain (Nat.nth Nat.Prime)
  have hmap : g.prod (fun p k => p ^ k) =
      f.prod (fun i x => Nat.nth Nat.Prime i ^ E.indexOf x) := by
    dsimp [g]
    rw [Finsupp.prod_mapDomain_index_inj (Nat.nth_injective Nat.infinite_setOfPred_prime)]
    rw [Finsupp.prod_mapRange_index (fun i => by rw [pow_zero])]
  have hprod : E.finSuppRank zero f + 1 = g.prod (fun p k => p ^ k) := by
    change (∏ i ∈ f.support, Nat.nth Nat.Prime i ^ E.indexOf (f i)) - 1 + 1 = _
    rw [Nat.sub_add_cancel (Finset.prod_pos fun i _ => pow_pos (hprime i).pos _)]
    exact hmap.symm
  have hfact : (g.prod (fun p k => p ^ k)).factorization = g := by
    apply Nat.factorization_prod_pow_eq_self
    intro p hp
    have hp' : p ∈ Set.range (Nat.nth Nat.Prime) := by
      by_contra h
      have hgp : g p = 0 := by
        dsimp [g]
        exact Finsupp.mapDomain_of_notMem_range _ _ h
      exact (Finsupp.mem_support_iff.mp hp) hgp
    obtain ⟨i, rfl⟩ := hp'
    exact hprime i
  ext i
  have heval : (E.finSuppRank zero f + 1).factorization (Nat.nth Nat.Prime i) =
      E.indexOf (f i) := by
    rw [hprod, hfact]
    dsimp [g]
    rw [Finsupp.mapDomain_apply_of_injective (Nat.nth_injective Nat.infinite_setOfPred_prime)]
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
