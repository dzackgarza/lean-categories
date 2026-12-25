module

public import LeanCategories.Foundation.RankedRationals.Basic

@[expose] public section

/-!
# The ranking of the rationals

The code is the one of Mathlib.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- The code is the one of Mathlib. -/
theorem encode_rat (q : ℚ) : Encodable.encode q = ratCode q := by
  rfl

end LeanCategories.Foundation
