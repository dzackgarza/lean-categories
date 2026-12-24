/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NamedCommutativeRings
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets
public import Mathlib.RingTheory.UniqueFactorizationDomain.FactorSet
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Polynomial.UniqueFactorization

@[expose] public section

/-!
# The greatest common divisor as a class of associated elements

In a unique factorization domain `R` the classes of associated elements are ordered by divisibility.
The greatest common divisor of `a` and `b` is the meet of their classes. The class of 0 is the
greatest class. For a principal ideal domain, and not in general, it is the class of the generators
of the ideal `(a, b)`.
-/

open CategoryTheory Polynomial

namespace CasCatalogue.Algebra.GreatestCommonDivisor

open Foundation.PowerSets NamedCommutativeRings

/-- The set of the classes of associated elements of `R`. -/
abbrev classes (R : CommRingCat.{0}) : SetsCat.{0} := Associates R

/-- The class of an element. -/
def classOf (R : CommRingCat.{0}) : (R : SetsCat.{0}) ⟶ classes R := TypeCat.ofHom Associates.mk

/-- The greatest common divisor `R × R → R / Rˣ` of a unique factorization domain. -/
noncomputable def gcdClass (R : CommRingCat.{0}) [IsDomain R] [UniqueFactorizationMonoid R] :
    (R × R : SetsCat.{0}) ⟶ classes R :=
  TypeCat.ofHom fun p => Associates.mk p.1 ⊓ Associates.mk p.2

/-- The class of `d` is the greatest common divisor of `a` and `b` exactly when `d` divides `a` and
`b` and every common divisor of `a` and `b` divides `d`. -/
theorem gcdClass_eq_iff (R : CommRingCat.{0}) [IsDomain R] [UniqueFactorizationMonoid R]
    (a b d : R) :
    gcdClass R (a, b) = classOf R d ↔
      (d ∣ a ∧ d ∣ b) ∧ ∀ e : R, e ∣ a → e ∣ b → e ∣ d := by
  change Associates.mk a ⊓ Associates.mk b = Associates.mk d ↔ _
  constructor
  · intro h
    refine ⟨⟨?_, ?_⟩, fun e ha hb => ?_⟩
    · exact Associates.mk_le_mk_iff_dvd.1 (h ▸ inf_le_left)
    · exact Associates.mk_le_mk_iff_dvd.1 (h ▸ inf_le_right)
    · refine Associates.mk_le_mk_iff_dvd.1 (h ▸ le_inf ?_ ?_)
      · exact Associates.mk_le_mk_iff_dvd.2 ha
      · exact Associates.mk_le_mk_iff_dvd.2 hb
  · rintro ⟨⟨ha, hb⟩, h⟩
    refine le_antisymm ?_ (le_inf (Associates.mk_le_mk_iff_dvd.2 ha)
      (Associates.mk_le_mk_iff_dvd.2 hb))
    obtain ⟨e, he⟩ := Associates.mk_surjective (Associates.mk a ⊓ Associates.mk b)
    rw [← he]
    refine Associates.mk_le_mk_iff_dvd.2 (h e ?_ ?_)
    · exact Associates.mk_le_mk_iff_dvd.1 (he ▸ inf_le_left)
    · exact Associates.mk_le_mk_iff_dvd.1 (he ▸ inf_le_right)

/-- The class of 0 is the greatest class, so the greatest common divisor of 0 and `b` is `b`. -/
theorem gcdClass_zero (R : CommRingCat.{0}) [IsDomain R] [UniqueFactorizationMonoid R]
    (b : R) : gcdClass R (0, b) = classOf R b := by
  exact (gcdClass_eq_iff R 0 b b).2 ⟨⟨dvd_zero b, dvd_refl b⟩, fun e _ h => h⟩

/-- The multiplicity of `p` in the greatest common divisor is the minimum of the multiplicities. -/
theorem emultiplicity_gcdClass (R : CommRingCat.{0}) [IsDomain R] [UniqueFactorizationMonoid R]
    (a b d p : R) (h : gcdClass R (a, b) = classOf R d) :
    emultiplicity p d = min (emultiplicity p a) (emultiplicity p b) := by
  obtain ⟨⟨ha, hb⟩, hd⟩ := (gcdClass_eq_iff R a b d).1 h
  apply le_antisymm
  · exact le_min (emultiplicity_le_emultiplicity_of_dvd_right ha)
      (emultiplicity_le_emultiplicity_of_dvd_right hb)
  · rcases le_total (emultiplicity p a) (emultiplicity p b) with hab | hab
    · rw [min_eq_left hab]
      exact emultiplicity_le_emultiplicity_iff.2 fun n hn =>
        hd _ hn (emultiplicity_le_emultiplicity_iff.1 hab n hn)
    · rw [min_eq_right hab]
      exact emultiplicity_le_emultiplicity_iff.2 fun n hn =>
        hd _ (emultiplicity_le_emultiplicity_iff.1 hab n hn) hn

/-- In a principal ideal domain the greatest common divisors of `a` and `b` are the generators of
the ideal `(a, b)`. -/
theorem gcdClass_eq_iff_ideal (R : CommRingCat.{0}) [IsDomain R] [IsPrincipalIdealRing R]
    (a b d : R) :
    gcdClass R (a, b) = classOf R d ↔ Ideal.span {a, b} = Ideal.span {d} := by
  rw [gcdClass_eq_iff]
  constructor
  · rintro ⟨⟨ha, hb⟩, h⟩
    apply le_antisymm
    · rw [Ideal.span_le]
      rintro x (rfl | rfl)
      · exact Ideal.mem_span_singleton.2 ha
      · exact Ideal.mem_span_singleton.2 hb
    · obtain ⟨e, he⟩ := (IsPrincipalIdealRing.principal (Ideal.span {a, b})).principal
      have he' : Ideal.span {a, b} = Ideal.span {e} := he
      rw [he', Ideal.span_singleton_le_span_singleton]
      refine h e ?_ ?_
      · exact Ideal.mem_span_singleton.1 (he' ▸ Ideal.subset_span (by simp))
      · exact Ideal.mem_span_singleton.1 (he' ▸ Ideal.subset_span (by simp))
  · intro h
    refine ⟨⟨?_, ?_⟩, fun e ha hb => ?_⟩
    · exact Ideal.mem_span_singleton.1 (h ▸ Ideal.subset_span (by simp))
    · exact Ideal.mem_span_singleton.1 (h ▸ Ideal.subset_span (by simp))
    · rw [← Ideal.span_singleton_le_span_singleton, ← h, Ideal.span_le]
      rintro x (rfl | rfl)
      · exact Ideal.mem_span_singleton.2 ha
      · exact Ideal.mem_span_singleton.2 hb

/-- The ring `ℤ[x]`. -/
noncomputable abbrev integerPolynomials : CommRingCat.{0} := CommRingCat.of (Polynomial ℤ)

/-- In `ℤ[x]` the greatest common divisor of `x² - 1` and `x² - x` is the class of `x - 1`. -/
theorem gcdClass_quadratics :
    gcdClass integerPolynomials (X ^ 2 - 1, X ^ 2 - X) = classOf integerPolynomials (X - 1) := by
  refine (gcdClass_eq_iff integerPolynomials _ _ _).2 ⟨⟨⟨X + 1, ?_⟩, ⟨X, ?_⟩⟩, fun e ha hb => ?_⟩
  · ring
  · ring
  · have h := dvd_sub ha hb
    rwa [show (X ^ 2 - 1 - (X ^ 2 - X) : Polynomial ℤ) = X - 1 by ring] at h

/-- In `ℤ[x]` the greatest common divisor of 2 and `x` is the class of 1, and the ideal `(2, x)` is
not the unit ideal. -/
theorem gcdClass_two_variable :
    gcdClass integerPolynomials (2, X) = classOf integerPolynomials 1 ∧
      Ideal.span {(2 : Polynomial ℤ), X} ≠ ⊤ := by
  constructor
  · refine (gcdClass_eq_iff integerPolynomials _ _ _).2
      ⟨⟨one_dvd _, one_dvd _⟩, fun e ha hb => ?_⟩
    obtain ⟨f, hf⟩ : (e : Polynomial ℤ) ∣ X := hb
    have hX : (X : Polynomial ℤ) ∣ e * f := hf ▸ dvd_refl X
    rcases Polynomial.prime_X.dvd_or_dvd hX with h | ⟨g, hg⟩
    · have h2 : (X : Polynomial ℤ) ∣ 2 := h.trans ha
      have h0 := Polynomial.X_dvd_iff.1 h2
      rw [Polynomial.coeff_ofNat_zero] at h0
      exact absurd h0 (by decide)
    · refine ⟨g, mul_left_cancel₀ (Polynomial.X_ne_zero (R := ℤ)) ?_⟩
      calc X * 1 = e * f := by rw [mul_one, ← hf]
        _ = X * (e * g) := by rw [hg]; ring
  · intro h
    obtain ⟨a, b, hab⟩ := Ideal.mem_span_pair.1 ((Ideal.eq_top_iff_one _).1 h)
    have h0 := congrArg (fun p : Polynomial ℤ => p.eval 0) hab
    simp only [eval_add, eval_mul, eval_ofNat, eval_X, mul_zero, add_zero, eval_one] at h0
    omega

end CasCatalogue.Algebra.GreatestCommonDivisor
