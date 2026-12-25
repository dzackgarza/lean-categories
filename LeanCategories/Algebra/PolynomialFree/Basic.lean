module

public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.MvPolynomial.Equiv

@[expose] public section

/-!
# The polynomial ring as the free commutative algebra on one element

The definitions, without the statements about them.
-/

namespace LeanCategories.Algebra

/-- A map of algebras from K[x] is the choice of one element. -/
noncomputable def polynomialHomEquiv (K : Type) [CommRing K] (A : Type) [Ring A] [Algebra K A] :
    (Polynomial K →ₐ[K] A) ≃ A where
  toFun φ := φ Polynomial.X
  invFun a := Polynomial.aeval a
  left_inv _ := Polynomial.algHom_ext (Polynomial.aeval_X _)
  right_inv a := Polynomial.aeval_X a

/-- The free commutative algebra on a set with one element is K[x]. -/
noncomputable def polynomialOneGenerator (K : Type) [CommRing K] : MvPolynomial Unit K ≃ₐ[K]
    Polynomial K :=
  MvPolynomial.uniqueAlgEquiv K Unit

end LeanCategories.Algebra
