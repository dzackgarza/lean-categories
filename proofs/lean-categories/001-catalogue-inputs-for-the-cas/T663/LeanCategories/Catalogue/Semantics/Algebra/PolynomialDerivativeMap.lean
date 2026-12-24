/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.Differentials
public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import Mathlib.Algebra.Polynomial.Derivative

@[expose] public section

/-!
# The derivative of polynomials as a map of modules

For a commutative ring `R` the derivative `R[x] → R[x]` is a map of `R`-modules. Over a domain of
characteristic 0 its kernel is the set of the constants. Over `ℤ/2` it also contains `x²`. The
derivative is not a map of rings.
-/

open CategoryTheory Polynomial

namespace CasCatalogue.Algebra.PolynomialDerivativeMap

open NamedCommutativeRings

/-- The `R`-module `R[x]`. -/
noncomputable def polynomialModule (R : CommRingCat.{0}) : ModuleCat.{0} R :=
  ModuleCat.of R (Polynomial R)

/-- The derivative as a map of `R`-modules. -/
noncomputable def derivativeMap (R : CommRingCat.{0}) : polynomialModule R ⟶ polynomialModule R :=
  ModuleCat.ofHom Polynomial.derivative

/-- The underlying map of sets is the registered derivative. -/
theorem derivativeMap_underlying (R : CommRingCat.{0}) :
    (forget (ModuleCat.{0} R)).map (derivativeMap R) = Differentials.derivative R := by
  rfl

/-- Over a domain of characteristic 0 the kernel is the set of the constants. -/
theorem mem_ker_derivativeMap_iff (R : CommRingCat.{0}) [IsDomain R] [CharZero R]
    (p : Polynomial R) :
    p ∈ LinearMap.ker (derivativeMap R).hom ↔ ∃ c : R, p = C c := by
  change derivative p = 0 ↔ _
  constructor
  · intro h
    exact ⟨p.coeff 0, eq_C_of_natDegree_eq_zero (derivative_eq_zero.1 h)⟩
  · rintro ⟨c, rfl⟩
    exact derivative_C

/-- Over `ℤ/2` the polynomial `x²` is in the kernel, and it is not a constant. -/
theorem residue_two_kernel :
    (X ^ 2 : Polynomial (ZMod 2)) ∈ LinearMap.ker (derivativeMap (integersMod 2)).hom ∧
      ∀ c : ZMod 2, (X ^ 2 : Polynomial (ZMod 2)) ≠ C c := by
  constructor
  · change derivative (X ^ 2 : Polynomial (ZMod 2)) = 0
    have h2 : (2 : ZMod 2) = 0 := by decide
    rw [derivative_X_pow]
    simp [h2]
  · intro c h
    have h1 := congrArg (fun p : Polynomial (ZMod 2) => p.coeff 2) h
    simp at h1

/-- The derivative is the only map of `R`-modules that sends `x ^ n` to `n x ^ (n - 1)`. -/
theorem existsUnique_derivativeMap (R : CommRingCat.{0}) :
    ∃! f : polynomialModule R ⟶ polynomialModule R,
      ∀ n : ℕ, f.hom (X ^ n : Polynomial R) = (n • X ^ (n - 1) : Polynomial R) := by
  refine ⟨derivativeMap R, fun n => ?_, fun g hg => ?_⟩
  · refine (derivative_X_pow n).trans ?_
    rw [nsmul_eq_mul, C_eq_natCast]
  · apply ModuleCat.hom_ext
    refine Polynomial.lhom_ext' fun n => LinearMap.ext_ring ?_
    change g.hom (monomial n 1) = derivative (monomial n 1)
    rw [← X_pow_eq_monomial]
    refine (hg n).trans ((derivative_X_pow n).trans ?_).symm
    rw [nsmul_eq_mul, C_eq_natCast]

/-- Over a ring `R ≠ 0` no map of rings has the values of the derivative. -/
theorem derivativeMap_not_ringHom (R : CommRingCat.{0}) [Nontrivial R] :
    ¬ ∃ g : Polynomial R →+* Polynomial R, ∀ p, g p = (derivativeMap R).hom p := by
  rintro ⟨g, hg⟩
  have h : (1 : Polynomial R) = derivative (1 : Polynomial R) := (map_one g).symm.trans (hg 1)
  rw [derivative_one] at h
  exact one_ne_zero h

end CasCatalogue.Algebra.PolynomialDerivativeMap
