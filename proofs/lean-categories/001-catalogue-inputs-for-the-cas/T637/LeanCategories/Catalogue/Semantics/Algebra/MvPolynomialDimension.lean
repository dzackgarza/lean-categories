/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.RingTheory.KrullDimension.PID
public import Mathlib.RingTheory.KrullDimension.Field
public import Mathlib.RingTheory.KrullDimension.Polynomial

@[expose] public section

/-!
# The Krull dimension of polynomial rings

For a noetherian commutative ring `R` the Krull dimension of `R[x₀, …, xₙ₋₁]` is `dim R + n`. The
values are those of the registered map `dimension`: `ℚ[x, y]` has dimension 2 and `ℤ[x, y]` has
dimension 3.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.MvPolynomialDimension

open Foundation.Objects MvPolynomials

/-- `dim R[x₀, …, xₙ₋₁] = dim R + n` for a noetherian commutative ring `R`. -/
theorem dimension_mvPolynomial (n : ℕ) (R : CommRingCat.{0}) [IsNoetherianRing R] (t : fin 1) :
    dimension (CommRingCat.of (MvPolynomial (Fin n) R)) t = dimension R t + (n : WithBot ℕ∞) := by
  refine (MvPolynomial.ringKrullDim_of_isNoetherianRing_of_finite (ι := Fin n) (R := R)).trans ?_
  rw [Nat.card_eq_fintype_card, Fintype.card_fin]
  rfl

/-- `dim ℚ[x, y] = 2`. -/
theorem dimension_rational_two (t : fin 1) :
    dimension (CommRingCat.of (MvPolynomial (Fin 2) NamedCommutativeRings.rationals)) t =
      naturalsDimensions 2 := by
  have : IsNoetherianRing NamedCommutativeRings.rationals := inferInstanceAs (IsNoetherianRing ℚ)
  refine (dimension_mvPolynomial 2 NamedCommutativeRings.rationals t).trans ?_
  have h : dimension NamedCommutativeRings.rationals t = 0 := ringKrullDim_eq_zero_of_field ℚ
  rw [h, zero_add]
  rfl

/-- `dim ℤ[x, y] = 3`. -/
theorem dimension_integer_two (t : fin 1) :
    dimension (CommRingCat.of (MvPolynomial (Fin 2) NamedCommutativeRings.integers)) t =
      naturalsDimensions 3 := by
  have : IsNoetherianRing NamedCommutativeRings.integers := inferInstanceAs (IsNoetherianRing ℤ)
  refine (dimension_mvPolynomial 2 NamedCommutativeRings.integers t).trans ?_
  have h : dimension NamedCommutativeRings.integers t = 1 :=
    IsPrincipalIdealRing.ringKrullDim_eq_one ℤ Int.not_isField
  rw [h]
  rfl

end CasCatalogue.Algebra.MvPolynomialDimension
