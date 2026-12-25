module

public import LeanCategories.Modules.FromAction.Basic

@[expose] public section

/-!
# Modules from actions of a ring on an abelian group

The integers act on an abelian group in exactly one way.
-/

namespace LeanCategories.Modules

universe u

open CategoryTheory

/-- The integers act on an abelian group in exactly one way. -/
theorem integerAction_unique (A : Type) [AddCommGroup A] (ρ : ℤ →+* AddMonoid.End A) :
    ρ = integerAction A := by
  exact RingHom.ext_int ρ (integerAction A)

end LeanCategories.Modules
