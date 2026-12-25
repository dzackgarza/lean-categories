module

public import LeanCategories.Foundation.RankedRationals.Basic

@[expose] public section

/-!
# The ranking of the rationals

The condition `IsRatCode` describes exactly the codes.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The condition `IsRatCode` describes exactly the codes. -/
theorem isRatCode_iff (c : ℕ) : IsRatCode c ↔ ∃ q : ℚ, ratCode q = c := by
  constructor
  · intro h
    refine ⟨Rat.mk' (Equiv.intEquivNat.symm (Nat.unpair c).1) (Nat.unpair c).2
      (Nat.ne_of_gt h.1) h.2, ?_⟩
    show Nat.pair (Equiv.intEquivNat (Equiv.intEquivNat.symm (Nat.unpair c).1)) (Nat.unpair c).2 = c
    rw [Equiv.apply_symm_apply]
    exact Nat.pair_unpair c
  · rintro ⟨q, rfl⟩
    have hc : ratCode q = Nat.pair (Equiv.intEquivNat q.num) q.den := rfl
    refine ⟨?_, ?_⟩
    · show 0 < (Nat.unpair (ratCode q)).2
      rw [hc, Nat.unpair_pair]
      exact q.den_pos
    · show (Equiv.intEquivNat.symm (Nat.unpair (ratCode q)).1).natAbs.Coprime
        (Nat.unpair (ratCode q)).2
      rw [hc, Nat.unpair_pair]
      show (Equiv.intEquivNat.symm (Equiv.intEquivNat q.num)).natAbs.Coprime q.den
      rw [Equiv.symm_apply_apply]
      exact q.reduced

end LeanCategories.Foundation
