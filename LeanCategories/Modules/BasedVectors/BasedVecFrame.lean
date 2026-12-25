module

public import LeanCategories.Modules.BasedVectors.Basic

@[expose] public section

/-!
# The standard and the permuted basis of Rⁿ

The basis vector with the number i is eᵢ.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The basis vector with the number i is eᵢ. -/
theorem basedVec_frame (R : Type) [Ring R] (n : ℕ) (i : Fin n) :
    (basedVec R n).obj.hom (Finsupp.single i 1) = Pi.single i 1 := by
  change (Finsupp.linearEquivFunOnFinite R R (Fin n)) (Finsupp.single i 1) = Pi.single i 1
  exact Finsupp.linearEquivFunOnFinite_single R R (Fin n) i (1 : R)

end LeanCategories.Modules
