/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.PolynomialRootMultiplicity
public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.Algebra.Polynomial.Roots

@[expose] public section

/-!
# The multiset of the roots

For a polynomial with finitely many roots over a commutative ring the multiset of the roots contains
each root as often as its multiplicity. Over an integral domain it is Mathlib's multiset
`Polynomial.roots`.
-/

open CategoryTheory Polynomial

namespace CasCatalogue.Algebra.PolynomialRootMultisets

open Foundation.PowerSets Polynomials PolynomialRootMultiplicity NamedCommutativeRings

/-- The set of the finite multisets of elements of `R`. -/
abbrev multisets (R : CommRingCat.{0}) : SetsCat.{0} := Multiset R

/-- The multiset in which each root `a` occurs as often as its multiplicity. -/
noncomputable def rootMultiset (R : CommRingCat.{0}) : finiteRootPolynomials R ⟶ multisets R :=
  TypeCat.ofHom fun p =>
    ∑ a ∈ p.property.toFinset, Multiset.replicate (p.val.val.rootMultiplicity a) a

open Classical in
/-- The number of occurrences of `a` is the multiplicity of `a`. -/
theorem count_rootMultiset (R : CommRingCat.{0}) (p : finiteRootPolynomials R) (a : R) :
    (rootMultiset R p : Multiset R).count a = rootMultiplicity R (p.val, a) := by
  change Multiset.count a (∑ b ∈ p.property.toFinset,
    Multiset.replicate (p.val.val.rootMultiplicity b) b) = p.val.val.rootMultiplicity a
  rw [Multiset.count_sum']
  simp only [Multiset.count_replicate]
  rw [Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · symm
    exact Polynomial.rootMultiplicity_eq_zero fun hr => h (p.property.mem_toFinset.2 hr)

/-- The elements of the multiset are the roots. -/
theorem mem_rootMultiset (R : CommRingCat.{0}) (p : finiteRootPolynomials R) (a : R) :
    a ∈ (rootMultiset R p : Multiset R) ↔ p.val.val.eval a = 0 := by
  classical
  rw [← Multiset.one_le_count_iff_mem, count_rootMultiset]
  exact (mem_rootSupport_iff R p.val a).symm

/-- Over an integral domain the multiset is `Polynomial.roots`. -/
theorem rootMultiset_eq_roots (R : CommRingCat.{0}) [IsDomain R] (p : finiteRootPolynomials R) :
    rootMultiset R p = p.val.val.roots := by
  classical
  ext a
  rw [Polynomial.count_roots]
  exact count_rootMultiset R p a

/-- Over `ℚ` the polynomial `(x - 1)² (x + 2)` has the roots 1, 1 and -2. -/
theorem rootMultiset_cubic (p : finiteRootPolynomials rationals)
    (h : p.val.val = ((X - C 1) ^ 2 * (X + C 2) : Polynomial ℚ)) :
    rootMultiset rationals p = ({1, 1, -2} : Multiset ℚ) := by
  have : IsDomain rationals := inferInstanceAs (IsDomain ℚ)
  refine (rootMultiset_eq_roots rationals p).trans ?_
  refine (congrArg Polynomial.roots h).trans ?_
  have e : ((X - C 1) ^ 2 * (X + C 2) : Polynomial ℚ) =
      (Multiset.map (fun a => X - C a) ({1, 1, -2} : Multiset ℚ)).prod := by
    simp
    ring
  exact (congrArg Polynomial.roots e).trans (Polynomial.roots_multiset_prod_X_sub_C _)

/-- This multiset differs from the multiset of the set `{1, -2}` of the roots. -/
theorem cubic_multiset_ne_set : ({1, 1, -2} : Multiset ℚ) ≠ ({1, -2} : Finset ℚ).val := by
  decide

end CasCatalogue.Algebra.PolynomialRootMultisets
