/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.RingTheory.UniqueFactorizationDomain.Basic

@[expose] public section

/-!
# Irreducible elements of a commutative ring

An element is irreducible when it is not a unit and every factorization of it has a unit as a
factor. In a unique factorization domain the irreducible elements are the prime elements. The
polynomial `x² + 1` is irreducible in `ℤ[x]`, and `x² - 1` is not.
-/

open CategoryTheory Polynomial

namespace CasCatalogue.Algebra.IrreducibleElements

open Foundation.PowerSets NamedCommutativeRings

/-- The predicate "`x` is irreducible" on the elements of `R`. -/
def isIrreducible (R : CommRingCat.{0}) : (R : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun x => Irreducible x

/-- The two conditions of the definition. -/
theorem isIrreducible_iff (R : CommRingCat.{0}) (x : R) :
    isIrreducible R x ↔ ¬ IsUnit x ∧ ∀ a b : R, x = a * b → IsUnit a ∨ IsUnit b := by
  exact irreducible_iff

/-- In a unique factorization domain the irreducible elements are the prime elements. -/
theorem isIrreducible_iff_prime (R : CommRingCat.{0}) [IsDomain R] [UniqueFactorizationMonoid R]
    (x : R) : isIrreducible R x ↔ Prime x := by
  exact UniqueFactorizationMonoid.irreducible_iff_prime

/-- The polynomial `x² + 1` is irreducible in `ℤ[x]`. -/
theorem square_add_one :
    isIrreducible (CommRingCat.of (Polynomial integers)) (X ^ 2 + 1 : Polynomial ℤ) := by
  have hd : (X ^ 2 + 1 : Polynomial ℤ).natDegree = 2 := by compute_degree!
  have hm : (X ^ 2 + 1 : Polynomial ℤ).Monic := by monicity!
  change Irreducible (X ^ 2 + 1 : Polynomial ℤ)
  rw [hm.irreducible_iff_roots_eq_zero_of_degree_le_three (by omega) (by omega)]
  refine Multiset.eq_zero_of_forall_notMem fun a ha => ?_
  have h := (Polynomial.mem_roots'.1 ha).2
  simp only [IsRoot, eval_add, eval_pow, eval_X, eval_one] at h
  nlinarith [sq_nonneg a]

/-- The polynomial `x² - 1 = (x - 1)(x + 1)` is not irreducible in `ℤ[x]`. -/
theorem square_sub_one :
    ¬ isIrreducible (CommRingCat.of (Polynomial integers)) (X ^ 2 - 1 : Polynomial ℤ) := by
  intro h
  have h' : Irreducible (X ^ 2 - 1 : Polynomial ℤ) := h
  have e : (X ^ 2 - 1 : Polynomial ℤ) = (X - C 1) * (X + C 1) := by
    simp only [map_one]
    ring
  rcases h'.isUnit_or_isUnit e with hu | hu
  · exact Polynomial.not_isUnit_X_sub_C 1 hu
  · have : (X + C 1 : Polynomial ℤ) = X - C (-1) := by simp
    exact Polynomial.not_isUnit_X_sub_C (-1) (this ▸ hu)

/-- Over `ℂ` the polynomial `x² + 1 = (x - i)(x + i)` is not irreducible. -/
theorem square_add_one_complexes :
    ¬ isIrreducible (CommRingCat.of (Polynomial complexes)) (X ^ 2 + 1 : Polynomial ℂ) := by
  intro h
  have h' : Irreducible (X ^ 2 + 1 : Polynomial ℂ) := h
  have e : (X ^ 2 + 1 : Polynomial ℂ) = (X - C Complex.I) * (X - C (-Complex.I)) := by
    have hI : (C Complex.I * C Complex.I : Polynomial ℂ) = -1 := by
      rw [← C_mul, Complex.I_mul_I]
      simp
    rw [C_neg]
    linear_combination hI
  rcases h'.isUnit_or_isUnit e with hu | hu <;> exact Polynomial.not_isUnit_X_sub_C _ hu

end CasCatalogue.Algebra.IrreducibleElements
