/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import LeanCategories.Catalogue.Semantics.Algebra.Semirings
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets
public import Mathlib.RingTheory.Ideal.Prime
public import Mathlib.RingTheory.Int.Basic
public import Mathlib.Tactic.NormNum.Prime

@[expose] public section

/-!
# Prime elements of a commutative ring

An element `x` of a commutative ring `R` is prime when it is not 0, not a unit, and divides a
factor of every product `a * b` that it divides. Over `ℤ` this is the primality of the natural
number `|x|`.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.PrimeElements

open Foundation.PowerSets NamedCommutativeRings

/-- The predicate "`x` is prime" on the elements of `R`. -/
def isPrimeElement (R : CommRingCat.{0}) : (R : SetsCat.{0}) ⟶ omega :=
  TypeCat.ofHom fun x => Prime x

/-- The three conditions of the definition. -/
theorem isPrimeElement_iff (R : CommRingCat.{0}) (x : R) :
    isPrimeElement R x ↔ x ≠ 0 ∧ ¬ IsUnit x ∧ ∀ a b : R, x ∣ a * b → x ∣ a ∨ x ∣ b := by
  exact Iff.rfl

/-- For `x ≠ 0` the element is prime exactly when the ideal `(x)` is prime. -/
theorem isPrimeElement_iff_ideal (R : CommRingCat.{0}) (x : R) (h : x ≠ 0) :
    isPrimeElement R x ↔ (Ideal.span {x}).IsPrime := by
  exact (Ideal.span_singleton_prime h).symm

/-- The hypothesis `x ≠ 0` is needed: in `ℤ` the ideal `(0)` is prime and 0 is not prime. -/
theorem zero_ideal_prime :
    (Ideal.span {(0 : integers)}).IsPrime ∧ ¬ isPrimeElement integers (0 : ℤ) := by
  refine ⟨?_, fun h => h.ne_zero rfl⟩
  have h : (Ideal.span {(0 : ℤ)}).IsPrime := by
    rw [Ideal.span_singleton_eq_bot.2 rfl]
    exact Ideal.isPrime_bot
  exact h

/-- Over `ℤ` an element is prime exactly when its absolute value is a prime natural number. -/
theorem isPrimeElement_integers (n : ℤ) :
    isPrimeElement integers n ↔ Semirings.isPrime n.natAbs := by
  exact Int.prime_iff_natAbs_prime

/-- The predicate does not change on associated elements. -/
theorem isPrimeElement_associated (R : CommRingCat.{0}) {x y : R} (h : Associated x y) :
    isPrimeElement R x ↔ isPrimeElement R y := by
  exact h.prime_iff

/-- In `ℤ` the number -7 is prime, and 0, 1 and 6 are not. -/
theorem integer_values :
    isPrimeElement integers (-7 : ℤ) ∧ ¬ isPrimeElement integers (0 : ℤ) ∧
      ¬ isPrimeElement integers (1 : ℤ) ∧ ¬ isPrimeElement integers (6 : ℤ) := by
  have h (n : ℤ) : isPrimeElement integers n ↔ Nat.Prime n.natAbs := isPrimeElement_integers n
  rw [h, h, h, h]
  norm_num

/-- In the field `ℚ` no element is prime. -/
theorem rationals_none (x : ℚ) : ¬ isPrimeElement rationals x := by
  intro h
  have h' : Prime x := h
  exact h'.not_isUnit (IsUnit.mk0 x h'.ne_zero)

end CasCatalogue.Algebra.PrimeElements
