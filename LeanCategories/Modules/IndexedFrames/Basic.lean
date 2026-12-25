module

public import LeanCategories.Modules.FrameComparison.Basic
public import Mathlib.LinearAlgebra.Finsupp.Pi
public import Mathlib.Algebra.Polynomial.Basis
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Finiteness.Basic

@[expose] public section

/-!
# Modules with a chosen basis on any index type, and the module of polynomials

The definitions, without the statements about them.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The polynomials over R with the basis 1, X, X², …, indexed by ℕ. -/
noncomputable def basedPolynomial (R : Type) [Ring R] : BasedModule R ℕ :=
  ⟨StructuredArrow.mk (Polynomial.basisMonomials R).repr.symm.toModuleIso.hom,
    (Polynomial.basisMonomials R).repr.symm.toModuleIso.isIso_hom⟩

/-- The module of this basis is R[X]. -/
theorem basedPolynomial_forget (R : Type) [Ring R] :
    (BasedModule.forget R ℕ).obj (basedPolynomial R) = ModuleCat.of R (Polynomial R) := rfl

/-- R[X] is not finitely generated for a ring R that is not zero: the polynomials in the span of
finitely many polynomials have bounded degree. So a module with a chosen basis need not be finitely
generated. -/
theorem basedPolynomial_not_finite (R : Type) [Ring R] [Nontrivial R] :
    ¬ Module.Finite R (Polynomial R) := Polynomial.not_finite

/-- The elements of a module with a chosen basis are the families of coefficients with finite
support, for every index type. -/
noncomputable def indexedBasedCarrier {R : Type} [Ring R] {I : Type} (X : Coord R I) :
    X.carrierObj ≃ (I →₀ R) :=
  (Coord.basisIso R I X).toLinearEquiv.symm.toEquiv

end LeanCategories.Modules
