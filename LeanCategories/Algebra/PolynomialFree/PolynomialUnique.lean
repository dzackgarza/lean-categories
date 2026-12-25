module

public import LeanCategories.Algebra.PolynomialFree.Basic

@[expose] public section

/-!
# The polynomial ring as the free commutative algebra on one element

A commutative algebra with an element that has this property is K[x], in one way.
-/

namespace LeanCategories.Algebra

/-- A commutative algebra with an element that has this property is K[x], in one way. -/
theorem polynomial_unique (K : Type) [CommRing K] (P : Type) [CommRing P] [Algebra K P] (t : P)
    (h : ∀ (A : Type) [CommRing A] [Algebra K A], Function.Bijective fun φ : P →ₐ[K] A => φ t) :
    ∃! e : Polynomial K ≃ₐ[K] P, e Polynomial.X = t := by
  obtain ⟨φ, hφ⟩ := (h (Polynomial K)).2 Polynomial.X
  have h₁ : (Polynomial.aeval t).comp φ = AlgHom.id K P := by
    apply (h P).1
    simp [hφ]
  have h₂ : φ.comp (Polynomial.aeval t) = AlgHom.id K (Polynomial K) := by
    apply Polynomial.algHom_ext
    simp [hφ]
  refine ⟨AlgEquiv.ofAlgHom (Polynomial.aeval t) φ h₁ h₂, Polynomial.aeval_X t, ?_⟩
  intro e' he'
  apply AlgEquiv.coe_toAlgHom_injective
  apply Polynomial.algHom_ext
  simpa using he'

end LeanCategories.Algebra
