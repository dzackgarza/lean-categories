module

public import LeanCategories.Algebra.PolynomialFree.Basic

@[expose] public section

/-!
# The polynomial ring as the free commutative algebra on one element

The equivalence commutes with maps of algebras.
-/

namespace LeanCategories.Algebra

/-- The equivalence commutes with maps of algebras. -/
theorem polynomialHomEquiv_natural (K : Type) [CommRing K] {A B : Type} [Ring A] [Ring B]
    [Algebra K A] [Algebra K B] (g : A →ₐ[K] B) (φ : Polynomial K →ₐ[K] A) :
    polynomialHomEquiv K B (g.comp φ) = g (polynomialHomEquiv K A φ) := by
  rfl

end LeanCategories.Algebra
