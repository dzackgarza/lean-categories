module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The square of the quarter turn is multiplication by -1.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The square of the quarter turn is multiplication by -1. -/
theorem quarterTurn_sq : quarterTurn * quarterTurn = -1 := by
  apply AddMonoid.End.ext
  intro v
  cases v with
  | mk a b =>
    change quarterTurn (quarterTurn (a, b)) = -(a, b)
    rfl

end LeanCategories.Modules
