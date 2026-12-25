module

public import LeanCategories.Modules.FreeOnFinite.Basic

@[expose] public section

/-!
# The free module on a finite set and the module of functions

The standard basis of Rⁿ is the one that the isomorphism gives.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The standard basis of Rⁿ is the one that the isomorphism gives. -/
theorem basedVec_eq_ofIso (R : Type) [Ring R] (n : ℕ) :
    (Coord.fromBasedModule R (Fin n)).obj (basedVec R n) = Coord.ofIso R (Fin n) (freeFinIsoVec R n)
        := by
  rfl

end LeanCategories.Modules
