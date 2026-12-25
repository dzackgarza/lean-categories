module

public import LeanCategories.Modules.IndexedFrames.Basic

@[expose] public section

/-!
# Modules with a chosen basis on any index type, and the module of polynomials

The vector of the basis with the number i is X^i.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The vector of the basis with the number i is X^i. -/
theorem basedPolynomial_frame (R : Type) [Ring R] (i : ℕ) :
    (basedPolynomial R).obj.hom (Finsupp.single i 1) = (Polynomial.X : Polynomial R) ^ i := by
  change (Polynomial.basisMonomials R).repr.symm (Finsupp.single i 1) = (Polynomial.X : Polynomial R) ^ i
  simp [Polynomial.coe_basisMonomials, Finsupp.linearCombination_apply,
    Polynomial.monomial_one_right_eq_X_pow]

end LeanCategories.Modules
