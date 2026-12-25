module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The quarter turn differs from its negative, so the Gaussian integers have two actions on ℤ².
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The quarter turn differs from its negative, so the Gaussian integers have two actions on ℤ². -/
theorem quarterTurn_ne_neg : quarterTurn ≠ -quarterTurn := by
  intro h
  have h1 := congrArg (fun f : AddMonoid.End (ℤ × ℤ) => f (1, 0)) h
  change (0, 1) = -(0, 1) at h1
  norm_num at h1

end LeanCategories.Modules
