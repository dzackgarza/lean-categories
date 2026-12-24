/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.Algebras
public import LeanCategories.Catalogue.Semantics.Algebra.Calculus
public import Mathlib.RingTheory.PowerSeries.Trunc
public import Mathlib.RingTheory.PowerSeries.Ideal
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.Polynomial.Basic

@[expose] public section

/-!
# Truncation of power series

For a commutative ring `R` and `n ∈ ℕ` the truncation is the quotient map of `R`-algebras
`R[[t]] → R[[t]] / (tⁿ)`. Two series have the same truncation exactly when their coefficients below
`n` agree. Every class contains exactly one polynomial of degree less than `n`.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.PowerSeriesTruncation

/-- The `R`-algebra `R[[t]]`. -/
noncomputable def powerSeriesAlgebra (R : CommRingCat.{0}) : Algebras.algebrasCategory R :=
  Algebras.scalarAlgebra R (CommRingCat.of (PowerSeries R)) (CommRingCat.ofHom PowerSeries.C)

/-- The ideal `(tⁿ)` of `R[[t]]`. -/
noncomputable abbrev orderIdeal (R : CommRingCat.{0}) (n : ℕ) : Ideal (PowerSeries R) :=
  Ideal.span {PowerSeries.X ^ n}

/-- The `R`-algebra `R[[t]] / (tⁿ)`. -/
noncomputable def truncatedAlgebra (R : CommRingCat.{0}) (n : ℕ) : Algebras.algebrasCategory R :=
  Algebras.scalarAlgebra R (CommRingCat.of (PowerSeries R ⧸ orderIdeal R n))
    (CommRingCat.ofHom ((Ideal.Quotient.mk (orderIdeal R n)).comp PowerSeries.C))

/-- The truncation `R[[t]] → R[[t]] / (tⁿ)`, a map of `R`-algebras. -/
noncomputable def truncation (R : CommRingCat.{0}) (n : ℕ) :
    powerSeriesAlgebra R ⟶ truncatedAlgebra R n :=
  Under.homMk (CommRingCat.ofHom (Ideal.Quotient.mk (orderIdeal R n))) rfl

/-- The class of a series in `R[[t]] / (tⁿ)`. -/
noncomputable abbrev classOf (R : CommRingCat.{0}) (n : ℕ) (f : PowerSeries R) :
    PowerSeries R ⧸ orderIdeal R n :=
  (truncation R n).right.hom f

/-- Two series have the same truncation exactly when their coefficients below `n` agree. -/
theorem classOf_eq_iff (R : CommRingCat.{0}) (n : ℕ) (f g : PowerSeries R) :
    classOf R n f = classOf R n g ↔
      ∀ k < n, PowerSeries.coeff k f = PowerSeries.coeff k g := by
  refine (Ideal.Quotient.eq (I := orderIdeal R n)).trans ?_
  rw [Ideal.mem_span_singleton, PowerSeries.X_pow_dvd_iff]
  simp only [map_sub, sub_eq_zero]

/-- The class of a polynomial of degree less than `n`, as a map of `R`-modules. -/
noncomputable def polynomialClass (R : CommRingCat.{0}) (n : ℕ) :
    Polynomial.degreeLT R n →ₗ[R] PowerSeries R ⧸ orderIdeal R n :=
  ((Ideal.Quotient.mkₐ R (orderIdeal R n)).toLinearMap ∘ₗ
    (Polynomial.coeToPowerSeries.algHom R).toLinearMap) ∘ₗ (Polynomial.degreeLT R n).subtype

/-- The map to the classes is the inclusion of the polynomials followed by the truncation. -/
theorem polynomialClass_apply (R : CommRingCat.{0}) (n : ℕ) (p : Polynomial.degreeLT R n) :
    polynomialClass R n p = classOf R n (p.val : PowerSeries R) := by
  change Ideal.Quotient.mk _ (Polynomial.coeToPowerSeries.algHom R p.val) = _
  rw [Polynomial.coeToPowerSeries.algHom_apply]
  simp
  rfl

/-- Every class contains exactly one polynomial of degree less than `n`. -/
theorem polynomialClass_bijective (R : CommRingCat.{0}) (n : ℕ) :
    Function.Bijective (polynomialClass R n) := by
  constructor
  · intro p q h
    rw [polynomialClass_apply, polynomialClass_apply, classOf_eq_iff] at h
    apply Subtype.ext
    ext k
    by_cases hk : k < n
    · simpa using h k hk
    · have hp := Polynomial.mem_degreeLT.1 p.property
      have hq := Polynomial.mem_degreeLT.1 q.property
      have hn : (n : WithBot ℕ) ≤ k := by exact_mod_cast not_lt.1 hk
      rw [Polynomial.coeff_eq_zero_of_degree_lt (hp.trans_le hn),
        Polynomial.coeff_eq_zero_of_degree_lt (hq.trans_le hn)]
  · intro c
    obtain ⟨f, rfl⟩ := Ideal.Quotient.mk_surjective c
    refine ⟨⟨PowerSeries.trunc n f,
      Polynomial.mem_degreeLT.2 (PowerSeries.degree_trunc_lt f n)⟩, ?_⟩
    rw [polynomialClass_apply]
    refine (classOf_eq_iff R n _ f).2 fun k hk => ?_
    rw [Polynomial.coeff_coe, PowerSeries.coeff_trunc]
    simp [hk]

/-- The class of `∑ (k + 1) t ^ k` for `n = 3` is the class of `1 + 2 t + 3 t²`. -/
theorem classOf_arithmetic (R : CommRingCat.{0}) :
    classOf R 3 (PowerSeries.mk fun k => ((k + 1 : ℕ) : R)) =
      classOf R 3 (1 + 2 * PowerSeries.X + 3 * PowerSeries.X ^ 2) := by
  refine (classOf_eq_iff R 3 _ _).2 fun k hk => ?_
  have h2 : (2 : PowerSeries R) = PowerSeries.C (2 : R) := (map_ofNat PowerSeries.C 2).symm
  have h3 : (3 : PowerSeries R) = PowerSeries.C (3 : R) := (map_ofNat PowerSeries.C 3).symm
  rw [h2, h3]
  interval_cases k <;>
    simp [PowerSeries.coeff_one] <;> norm_num

/-- For `n = 0` the truncated algebra is the zero ring. -/
theorem truncated_zero (R : CommRingCat.{0}) :
    Subsingleton (PowerSeries R ⧸ orderIdeal R 0) := by
  refine Ideal.Quotient.subsingleton_iff.2 ?_
  rw [orderIdeal, pow_zero, Ideal.span_singleton_one]

end CasCatalogue.Algebra.PowerSeriesTruncation
