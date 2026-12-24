/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import Mathlib.RingTheory.UniqueFactorizationDomain.NormalizedFactors

@[expose] public section

/-!
# Factorization in a unique factorization domain

Let `R` be a unique factorization domain with a normalization, which selects one element in each
class of associated elements. An element `a ≠ 0` is the product of a unit and of a multiset of
normalized irreducible elements, and both are determined by `a`.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.UniqueFactorization

open Foundation.PowerSets Foundation.Objects

/-- The set of the elements `a ≠ 0` of `R`. -/
abbrev nonzeroElements (R : CommRingCat.{0}) : SetsCat.{0} := {a : R // a ≠ 0}

/-- The inclusion of the nonzero elements. -/
def nonzeroElementsInclusion (R : CommRingCat.{0}) : nonzeroElements R ⟶ (R : SetsCat.{0}) :=
  TypeCat.ofHom Subtype.val

/-- The element `a`, with the proof that `a ≠ 0`. -/
def admitNonzero (R : CommRingCat.{0}) (a : R) (h : a ≠ 0) : fin 1 ⟶ nonzeroElements R :=
  TypeCat.ofHom fun _ => ⟨a, h⟩

/-- The pairs of a unit and a multiset of elements. -/
abbrev factorizationData (R : CommRingCat.{0}) : SetsCat.{0} := Rˣ × Multiset R

/-- The product of the unit and of the elements of the multiset. -/
def product (R : CommRingCat.{0}) : factorizationData R ⟶ (R : SetsCat.{0}) :=
  TypeCat.ofHom fun d => (d.1 : R) * d.2.prod

/-- The unit and the multiset of the normalized irreducible factors of `a ≠ 0`. -/
noncomputable def factorization (R : CommRingCat.{0}) [NormalizationMonoid R]
    [UniqueFactorizationMonoid R] :
    nonzeroElements R ⟶ factorizationData R :=
  TypeCat.ofHom fun a =>
    ⟨Classical.choose (UniqueFactorizationMonoid.prod_normalizedFactors a.property),
      UniqueFactorizationMonoid.normalizedFactors a.val⟩

/-- `a = u * ∏ p`, for the unit `u` and the factors `p` of `a`. -/
theorem factorization_product (R : CommRingCat.{0}) [NormalizationMonoid R]
    [UniqueFactorizationMonoid R] :
    factorization R ≫ product R = nonzeroElementsInclusion R := by
  ext a
  exact (mul_comm _ _).trans
    (Classical.choose_spec (UniqueFactorizationMonoid.prod_normalizedFactors a.property))

/-- Every factor is irreducible and normalized. -/
theorem factorization_factors (R : CommRingCat.{0}) [NormalizationMonoid R]
    [UniqueFactorizationMonoid R]
    (a : nonzeroElements R) (p : R) (h : p ∈ (factorization R a).2) :
    Irreducible p ∧ normalize p = p := by
  exact ⟨UniqueFactorizationMonoid.irreducible_of_normalized_factor p h,
    UniqueFactorizationMonoid.normalize_normalized_factor p h⟩

/-- The unit and the factors are unique. -/
theorem factorization_unique (R : CommRingCat.{0}) [NormalizationMonoid R]
    [UniqueFactorizationMonoid R]
    (a : nonzeroElements R) (d : factorizationData R)
    (hd : product R d = a.val) (hp : ∀ p ∈ d.2, Irreducible p ∧ normalize p = p) :
    factorization R a = d := by
  obtain ⟨u, s⟩ := d
  have e : (u : R) * s.prod = a.val := hd
  have hs : UniqueFactorizationMonoid.normalizedFactors a.val = s := by
    have h : Associated s.prod a.val := ⟨u, by rw [mul_comm, e]⟩
    rw [← h.normalizedFactors_eq,
      UniqueFactorizationMonoid.normalizedFactors_prod_eq s fun p hps => (hp p hps).1]
    exact (Multiset.map_congr rfl fun p hps => (hp p hps).2).trans (Multiset.map_id' s)
  have h₂ : (factorization R a).2 = s := hs
  refine Prod.ext (Units.ext ?_) h₂
  have h₁ : ((factorization R a).1 : R) * (factorization R a).2.prod = a.val :=
    congrArg (fun f : nonzeroElements R ⟶ (R : SetsCat.{0}) => f a) (factorization_product R)
  rw [h₂, ← e] at h₁
  refine mul_right_cancel₀ (fun h0 => a.property ?_) h₁
  rw [← e, h0, mul_zero]

/-- The factorization of 1 has the unit 1 and no factors. -/
theorem factorization_one (R : CommRingCat.{0}) [IsDomain R] [NormalizationMonoid R]
    [UniqueFactorizationMonoid R] : factorization R ⟨1, one_ne_zero⟩ = (1, 0) := by
  refine factorization_unique R _ _ ?_ fun p h => absurd h (Multiset.notMem_zero p)
  change ((1 : Rˣ) : R) * (0 : Multiset R).prod = 1
  simp

end CasCatalogue.Algebra.UniqueFactorization
