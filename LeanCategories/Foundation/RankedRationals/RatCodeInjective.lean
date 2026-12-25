module

public import LeanCategories.Foundation.RankedRationals.Basic

@[expose] public section

/-!
# The ranking of the rationals

Two rationals with the same code are equal.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Two rationals with the same code are equal. -/
theorem ratCode_injective : Function.Injective ratCode := by
  intro q r h
  simp only [ratCode, Nat.pair_eq_pair] at h
  exact Rat.ext (Equiv.intEquivNat.injective h.1) h.2

end LeanCategories.Foundation
