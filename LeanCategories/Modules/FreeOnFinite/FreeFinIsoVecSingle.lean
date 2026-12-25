module

public import LeanCategories.Modules.FreeOnFinite.Basic

@[expose] public section

/-!
# The free module on a finite set and the module of functions

The isomorphism sends the generator with the number i to eᵢ.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The isomorphism sends the generator with the number i to eᵢ. -/
theorem freeFinIsoVec_single (R : Type) [Ring R] (n : ℕ) (i : Fin n) :
    (freeFinIsoVec R n).hom (Finsupp.single i 1) = Pi.single i 1 := by
  ext j
  simp [freeFinIsoVec, Finsupp.single_eq_pi_single]

end LeanCategories.Modules
