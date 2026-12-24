/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.Polynomials
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets
public import Mathlib.Algebra.Polynomial.Div

@[expose] public section

/-!
# The multiplicity of a root over a commutative ring

Let `p ≠ 0` be a polynomial over a commutative ring `R` and `a ∈ R`. The multiplicity of `a` is the
greatest `k` such that `(x - a) ^ k` divides `p`. The roots of `p` are the elements of multiplicity
at least 1. Over a ring with zero divisors `p` can have infinitely many roots, so finiteness is a
condition, which is part of the domain of the later operations.
-/

open CategoryTheory Polynomial

namespace CasCatalogue.Algebra.PolynomialRootMultiplicity

open Foundation.PowerSets Foundation.Objects Polynomials

/-- The multiplicity of `a` as a root of `p`, for a pair `(p, a)` with `p ≠ 0`. -/
noncomputable def rootMultiplicity (R : CommRingCat.{0}) :
    (nonzeroPolynomials R × R : SetsCat.{0}) ⟶ naturals :=
  TypeCat.ofHom fun q => q.1.val.rootMultiplicity q.2

/-- The set of the roots of `p ≠ 0`. -/
def rootSupport (R : CommRingCat.{0}) : nonzeroPolynomials R ⟶ powerSet R :=
  TypeCat.ofHom fun p => {a | p.val.eval a = 0}

/-- The number `k` is at most the multiplicity exactly when `(x - a) ^ k` divides `p`. -/
theorem le_rootMultiplicity_iff (R : CommRingCat.{0}) (p : nonzeroPolynomials R) (a : R) (k : ℕ) :
    k ≤ rootMultiplicity R (p, a) ↔ (X - C a) ^ k ∣ p.val := by
  exact Polynomial.le_rootMultiplicity_iff p.property

/-- The roots are the elements of multiplicity at least 1. -/
theorem mem_rootSupport_iff (R : CommRingCat.{0}) (p : nonzeroPolynomials R) (a : R) :
    a ∈ (rootSupport R p : Set R) ↔ 1 ≤ rootMultiplicity R (p, a) := by
  exact (Polynomial.rootMultiplicity_pos p.property).symm

/-- The pairs of a polynomial `p ≠ 0` and a proof that it has finitely many roots. -/
abbrev finiteRootPolynomials (R : CommRingCat.{0}) : SetsCat.{0} :=
  {p : nonzeroPolynomials R // {a : R | p.val.eval a = 0}.Finite}

/-- The inclusion into the nonzero polynomials. -/
def finiteRootPolynomialsInclusion (R : CommRingCat.{0}) :
    finiteRootPolynomials R ⟶ nonzeroPolynomials R :=
  TypeCat.ofHom Subtype.val

/-- The polynomial `p`, with the proofs that `p ≠ 0` and that its set of roots is finite. -/
def admitFiniteRoot (R : CommRingCat.{0}) (p : Polynomial R) (h : p ≠ 0)
    (hf : {a : R | p.eval a = 0}.Finite) : fin 1 ⟶ finiteRootPolynomials R :=
  TypeCat.ofHom fun _ => ⟨⟨p, h⟩, hf⟩

/-- The finite set of the roots. -/
noncomputable def finiteRoots (R : CommRingCat.{0}) :
    finiteRootPolynomials R ⟶ Foundation.FiniteSubsets.finiteSubsets R :=
  TypeCat.ofHom fun p => p.property.toFinset

/-- The elements of the finite set are the roots. -/
theorem mem_finiteRoots (R : CommRingCat.{0}) (p : finiteRootPolynomials R) (a : R) :
    a ∈ (finiteRoots R p : Finset R) ↔ p.val.val.eval a = 0 := by
  exact p.property.mem_toFinset

/-- Over an integral domain every polynomial `p ≠ 0` has finitely many roots. -/
theorem finite_of_isDomain (R : CommRingCat.{0}) [IsDomain R] (p : nonzeroPolynomials R) :
    {a : R | p.val.eval a = 0}.Finite := by
  exact Foundation.FiniteSubsets.finite_polynomial_zeros p.val p.property

/-- Over an integral domain the finite set of the roots is the registered one. -/
theorem finiteRoots_eq_roots (R : CommRingCat.{0}) [IsDomain R] (p : nonzeroPolynomials R) :
    finiteRoots R ⟨p, finite_of_isDomain R p⟩ = roots R p := by
  ext a
  exact (mem_finiteRoots R ⟨p, finite_of_isDomain R p⟩ a).trans (mem_roots R p a).symm

end CasCatalogue.Algebra.PolynomialRootMultiplicity
