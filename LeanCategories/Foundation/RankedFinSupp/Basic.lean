module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Order

@[expose] public section

/-!
# Ranking the finitely supported functions on ℕ by prime factorization

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Finitely supported functions ℕ → E.carrier, where `zero` plays the role of 0. -/
abbrev RankedSet.FinSuppCarrier (E : RankedSet) (zero : E.carrier) : Type :=
  letI : Zero E.carrier := ⟨zero⟩
  ℕ →₀ E.carrier

/-- The position of a finitely supported function: one less than the product of the powers of the
`i`-th prime by the position of the value at `i`. -/
noncomputable def RankedSet.finSuppRank (E : RankedSet) (zero : E.carrier)
    (f : E.FinSuppCarrier zero) : ℕ :=
  letI : Zero E.carrier := ⟨zero⟩
  (∏ i ∈ f.support, (Nat.nth Nat.Prime i) ^ (E.indexOf (f i))) - 1

/-- The function whose value at `i` has as position the exponent of the `i`-th prime in `m + 1`. -/
noncomputable def RankedSet.finSuppUnrank (E : RankedSet) (hE : E.shape = .omega)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) (m : ℕ) : E.FinSuppCarrier zero :=
  letI : Zero E.carrier := ⟨zero⟩
  ((m + 1).factorization.comapDomain (Nat.nth Nat.Prime)
    (Nat.nth_injective Nat.infinite_setOfPred_prime).injOn).mapRange
    (fun k => E.nth k (by simp [RankedSet.realized, hE])) (by
      obtain ⟨X, s, r⟩ := E
      cases hE
      exact (congrArg r.rank.symm h0).symm.trans (r.rank.symm_apply_apply zero))

end LeanCategories.Foundation
