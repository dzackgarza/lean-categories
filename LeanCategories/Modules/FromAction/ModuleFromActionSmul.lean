module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The scalar multiplication of the module from an action is the action.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The scalar multiplication of the module from an action is the action. -/
theorem moduleFromAction_smul (R : Type) [Ring R] (A : Type) [AddCommGroup A]
    (ρ : R →+* AddMonoid.End A) (r : R) (a : A) :
    (show moduleFromAction R A ρ from r • (show moduleFromAction R A ρ from a)) = ρ r a := by
  rfl

end LeanCategories.Modules
