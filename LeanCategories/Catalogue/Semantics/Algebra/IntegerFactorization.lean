/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.UniqueFactorization
public import Mathlib.RingTheory.Int.Basic
public import Mathlib.RingTheory.PrincipalIdealDomain

@[expose] public section

/-!
# Factorizations of integers

Over `ℤ` the normalized elements are the numbers `n ≥ 0` and the units are 1 and -1. The
factorization of a negative number has the unit -1.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.IntegerFactorization

open UniqueFactorization NamedCommutativeRings

/-- The ring `ℤ` of the catalogue is a domain. -/
instance : IsDomain integers := inferInstanceAs (IsDomain ℤ)

/-- The normalization of `ℤ`, with the numbers `n ≥ 0` as normalized elements. -/
instance : NormalizationMonoid integers := inferInstanceAs (NormalizationMonoid ℤ)

/-- The ring `ℤ` of the catalogue is a unique factorization domain. -/
instance : UniqueFactorizationMonoid integers := inferInstanceAs (UniqueFactorizationMonoid ℤ)

/-- The unit of `n` is 1 for `n > 0` and -1 for `n < 0`. -/
theorem factorization_unit (n : ℤ) (h : n ≠ 0) :
    (factorization integers ⟨n, h⟩).1 = if 0 < n then (1 : ℤˣ) else -1 := by
  set d := factorization integers ⟨n, h⟩ with hd
  have e : ((d.1 : ℤˣ) : ℤ) * (d.2 : Multiset ℤ).prod = n :=
    congrArg (fun f : nonzeroElements integers ⟶ _ => f ⟨n, h⟩) (factorization_product integers)
  have hp : 0 ≤ (d.2 : Multiset ℤ).prod := by
    refine Multiset.prod_nonneg fun p hps => ?_
    have := (factorization_factors integers ⟨n, h⟩ p hps).2
    exact Int.nonneg_of_normalize_eq_self this
  rcases Int.units_eq_one_or d.1 with hu | hu
  · have hu' : ((d.1 : ℤˣ) : ℤ) = 1 := congrArg Units.val hu
    rw [hu', one_mul] at e
    rw [ite_eq_left (lt_of_le_of_ne (e ▸ hp) h.symm)]
    exact hu
  · have hu' : ((d.1 : ℤˣ) : ℤ) = -1 := congrArg Units.val hu
    rw [hu'] at e
    rw [ite_eq_right (not_lt.2 (by linarith))]
    exact hu

/-- `-12 = -1 * (2 * 2 * 3)`. -/
theorem factorization_neg_twelve :
    factorization integers ⟨(-12 : ℤ), by decide⟩ = ((-1 : ℤˣ), ({2, 2, 3} : Multiset ℤ)) := by
  refine factorization_unique integers _ _ ?_ ?_
  · change ((-1 : ℤˣ) : ℤ) * ({2, 2, 3} : Multiset ℤ).prod = -12
    decide
  · intro p hp
    have hp' : p ∈ ({2, 2, 3} : Multiset ℤ) := hp
    simp only [Multiset.insert_eq_cons, Multiset.mem_cons, Multiset.mem_singleton] at hp'
    rcases hp' with h | h | h <;> subst h
    · exact ⟨Int.prime_two.irreducible, Int.normalize_of_nonneg (by decide)⟩
    · exact ⟨Int.prime_two.irreducible, Int.normalize_of_nonneg (by decide)⟩
    · exact ⟨Int.prime_three.irreducible, Int.normalize_of_nonneg (by decide)⟩

end CasCatalogue.Algebra.IntegerFactorization
