/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.PolynomialRootMultiplicity
public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.Algebra.Polynomial.Derivative

@[expose] public section

/-!
# Roots over rings with zero divisors

Over `ℤ/8` the polynomial `x² - 1` of degree 2 has the four roots 1, 3, 5 and 7, and each has
multiplicity 1. Over `ℚ × ℚ` the polynomial `(1, 0) x` has the infinitely many roots `(0, b)`.
-/

open CategoryTheory Polynomial

namespace CasCatalogue.Algebra.PolynomialRootExamples

open Polynomials PolynomialRootMultiplicity NamedCommutativeRings

/-- The polynomial `x² - 1` over `ℤ/8` is not 0. -/
theorem residueQuadratic_ne_zero : (X ^ 2 - 1 : Polynomial (ZMod 8)) ≠ 0 := by
  intro h
  have h0 := congrArg (fun p : Polynomial (ZMod 8) => p.eval 0) h
  simp only [eval_sub, eval_pow, eval_X, eval_one, eval_zero] at h0
  exact absurd h0 (by decide)

/-- The polynomial `x² - 1` over `ℤ/8`. -/
noncomputable def residueQuadratic : nonzeroPolynomials (integersMod 8) :=
  ⟨X ^ 2 - 1, residueQuadratic_ne_zero⟩

/-- Its roots are 1, 3, 5 and 7. -/
theorem residueQuadratic_roots :
    (rootSupport (integersMod 8) residueQuadratic : Set (ZMod 8)) = {1, 3, 5, 7} := by
  ext a
  have h : ∀ a : ZMod 8, a ^ 2 - 1 = 0 ↔ a = 1 ∨ a = 3 ∨ a = 5 ∨ a = 7 := by decide
  change (X ^ 2 - 1 : Polynomial (ZMod 8)).eval a = 0 ↔ _
  rw [eval_sub, eval_pow, eval_X, eval_one, h]
  rfl

/-- Each of the four roots has multiplicity 1. -/
theorem residueQuadratic_multiplicity (a : ZMod 8) (h : a ∈ ({1, 3, 5, 7} : Set (ZMod 8))) :
    rootMultiplicity (integersMod 8) (residueQuadratic, a) = 1 := by
  apply le_antisymm
  · by_contra hc
    have h2 : 2 ≤ rootMultiplicity (integersMod 8) (residueQuadratic, a) := not_le.1 hc
    obtain ⟨q, hq⟩ : (X - C a) ^ 2 ∣ (X ^ 2 - 1 : Polynomial (ZMod 8)) :=
      (le_rootMultiplicity_iff (integersMod 8) residueQuadratic a 2).1 h2
    have hd := congrArg (fun p : Polynomial (ZMod 8) => p.derivative.eval a) hq
    simp only [derivative_sub, derivative_pow, Nat.cast_ofNat, Nat.add_one_sub_one, pow_one,
      derivative_X, mul_one, derivative_one, sub_zero, eval_mul, eval_C, eval_X, derivative_mul,
      derivative_C, eval_add, eval_sub, sub_self, mul_zero, zero_mul, eval_pow, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero] at hd
    have hn : ∀ a : ZMod 8, a = 1 ∨ a = 3 ∨ a = 5 ∨ a = 7 → 2 * a ≠ 0 := by decide
    exact hn a h hd
  · refine (mem_rootSupport_iff (integersMod 8) residueQuadratic a).1 ?_
    rw [residueQuadratic_roots]
    exact h

/-- The commutative ring `ℚ × ℚ`. -/
abbrev rationalPairs : CommRingCat.{0} := CommRingCat.of (ℚ × ℚ)

/-- The polynomial `(1, 0) x` over `ℚ × ℚ` is not 0. -/
theorem pairLinear_ne_zero : (C (1, 0) * X : Polynomial (ℚ × ℚ)) ≠ 0 := by
  intro h
  have h1 := congrArg (fun p : Polynomial (ℚ × ℚ) => p.coeff 1) h
  simp [Prod.ext_iff] at h1

/-- The polynomial `(1, 0) x` over `ℚ × ℚ`. -/
noncomputable def pairLinear : nonzeroPolynomials rationalPairs :=
  ⟨C (1, 0) * X, pairLinear_ne_zero⟩

/-- Its roots are the pairs `(0, b)`. -/
theorem pairLinear_roots :
    (rootSupport rationalPairs pairLinear : Set (ℚ × ℚ)) = {a | a.1 = 0} := by
  ext a
  change (C (1, 0) * X : Polynomial (ℚ × ℚ)).eval a = 0 ↔ a.1 = 0
  rw [eval_mul, eval_C, eval_X, Prod.ext_iff]
  simp

/-- Its set of roots is infinite, so it is not in the domain of the finite set of roots. -/
theorem pairLinear_refused : ¬ (rootSupport rationalPairs pairLinear : Set (ℚ × ℚ)).Finite := by
  rw [pairLinear_roots]
  intro h
  have hi : Function.Injective fun b : ℚ => ((0, b) : ℚ × ℚ) := fun b c h =>
    (Prod.ext_iff.1 h).2
  exact Set.infinite_range_of_injective hi (h.subset (by rintro _ ⟨b, rfl⟩; rfl))

end CasCatalogue.Algebra.PolynomialRootExamples
