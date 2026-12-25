module

public import LeanCategories.Foundation.RankedRationals.Basic
public import LeanCategories.Foundation.RankedRationals.EncodeRat

@[expose] public section

/-!
# The ranking of the rationals

Mathlib decodes exactly the codes.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Mathlib decodes exactly the codes. -/
theorem decode₂_rat_isSome (c : ℕ) : (Encodable.decode₂ ℚ c).isSome ↔ IsRatCode c := by
  rw [Option.isSome_iff_ne_none, Encodable.decode₂_ne_none_iff]
  change (∃ q : ℚ, Encodable.encode q = c) ↔ IsRatCode c
  constructor
  · rintro ⟨q, hq⟩
    rw [encode_rat, ratCode] at hq
    rw [← hq, IsRatCode, Nat.unpair_pair]
    exact ⟨q.den_pos, by simpa using q.reduced⟩
  · rintro ⟨hpos, hcop⟩
    let n : ℤ := Equiv.intEquivNat.symm (Nat.unpair c).1
    let d : ℕ := (Nat.unpair c).2
    have hd : d ≠ 0 := Nat.pos_iff_ne_zero.mp hpos
    refine ⟨Rat.mk' n d hd hcop, ?_⟩
    rw [encode_rat, ratCode]
    dsimp only [n, d]
    rw [Equiv.apply_symm_apply]
    exact Nat.pair_unpair c

end LeanCategories.Foundation
