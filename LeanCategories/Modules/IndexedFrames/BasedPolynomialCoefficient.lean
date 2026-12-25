module

public import LeanCategories.Modules.IndexedFrames.Basic

@[expose] public section

/-!
# Modules with a chosen basis on any index type, and the module of polynomials

The coordinate of a polynomial with the number i is its coefficient of X^i.
-/

namespace LeanCategories.Modules

open CategoryTheory

/-- The coordinate of a polynomial with the number i is its coefficient of X^i. -/
theorem basedPolynomial_coefficient (R : Type) [Ring R] (p : Polynomial R) (i : ℕ) :
    indexedBasedCarrier ((Coord.fromBasedModule R ℕ).obj (basedPolynomial R)) p i = p.coeff i := by
  have happ : ∀ q : (ℕ →₀ R),
      (Coord.basisIso R ℕ ((Coord.fromBasedModule R ℕ).obj (basedPolynomial R))).toLinearEquiv q
        = (Polynomial.basisMonomials R).repr.symm q := by
    intro q
    rw [Coord.basisIso, CategoryTheory.Iso.toLinearEquiv_apply, CategoryTheory.asIso_hom]
    rfl
  have hs : (Coord.basisIso R ℕ ((Coord.fromBasedModule R ℕ).obj (basedPolynomial R))).toLinearEquiv
      ((Polynomial.basisMonomials R).repr p) = p := by
    rw [happ]
    exact (Polynomial.basisMonomials R).repr.symm_apply_apply p
  have h1 : ∀ j : ℕ, (Polynomial.basisMonomials R).repr p j
      = (Coord.basisIso R ℕ ((Coord.fromBasedModule R ℕ).obj (basedPolynomial R))).toLinearEquiv.symm p j := by
    have h2 := congrArg (fun q =>
      (Coord.basisIso R ℕ ((Coord.fromBasedModule R ℕ).obj (basedPolynomial R))).toLinearEquiv.symm q) hs
    simp only [LinearEquiv.symm_apply_apply] at h2
    intro j
    rw [h2]
  show (Coord.basisIso R ℕ ((Coord.fromBasedModule R ℕ).obj (basedPolynomial R))).toLinearEquiv.symm p i
    = p.coeff i
  rw [← h1 i]
  rfl

end LeanCategories.Modules
