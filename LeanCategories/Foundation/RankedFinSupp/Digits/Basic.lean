module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.RankedSet.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Nth
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Order
public import LeanCategories.Foundation.RankedFinSupp.Basic
public import Mathlib.Data.Nat.Digits.Defs

@[expose] public section

/-!
# Ranking the finitely supported functions with values in a finite set by digits

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The position of `f`: the number with the digits `E.indexOf (f i)` in base `b`. -/
def RankedSet.finSuppDigitRank (E : RankedSet) (b : ℕ) (zero : E.carrier) (f : E.FinSuppCarrier
    zero) : ℕ :=
  letI : Zero E.carrier := ⟨zero⟩
  ∑ i ∈ f.support, E.indexOf (f i) * b ^ i

/-- The function whose value at `i` has as position the `i`-th digit of `m` in base `b`. -/
def RankedSet.finSuppDigitUnrank (E : RankedSet) {b : ℕ} (hE : E.shape = .finite b) (zero :
    E.carrier)
    (h0 : E.indexOf zero = 0) (m : ℕ) : E.FinSuppCarrier zero :=
  letI : Zero E.carrier := ⟨zero⟩
  have hb : 0 < b := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    exact (r.rank zero).pos
  have hr (k : ℕ) : E.realized k ↔ k < b := by simp [RankedSet.realized, hE]
  have hz (k : ℕ) (h : E.realized k) : E.nth k h = zero ↔ k = 0 := by
    obtain ⟨X, s, r⟩ := E
    cases hE
    refine (r.rank.symm_apply_eq).trans ⟨fun e => (congrArg Fin.val e).trans h0, ?_⟩
    exact fun e => Fin.ext (e.trans h0.symm)
  { support := {i ∈ Finset.range m | m / b ^ i % b ≠ 0}
    toFun := fun i => E.nth (m / b ^ i % b) ((hr _).2 (Nat.mod_lt _ hb))
    mem_support_toFun := fun i => by
      rw [Finset.mem_filter, Finset.mem_range]
      refine ⟨fun h e => h.2 ((hz _ _).1 e), fun h => ?_⟩
      have h1 : m / b ^ i % b ≠ 0 := fun e => h ((hz _ _).2 e)
      refine ⟨?_, h1⟩
      have h2 : 1 < b := by
        by_contra hc
        obtain rfl : b = 1 := by omega
        exact h1 (Nat.mod_one _)
      have h3 : m / b ^ i ≠ 0 := fun e => h1 (by simp [e])
      exact (Nat.lt_pow_self h2).trans_le (Nat.div_ne_zero_iff.1 h3).2 }

/-- The order type of the finitely supported functions on ℕ. -/
def finSuppShape : SelectedOrderType → SelectedOrderType
  | .finite b => if b ≤ 1 then .finite 1 else .omega
  | .omega => .omega

end LeanCategories.Foundation
