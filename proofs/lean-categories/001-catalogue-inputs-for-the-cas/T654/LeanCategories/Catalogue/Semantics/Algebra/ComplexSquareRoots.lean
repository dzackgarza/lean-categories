/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NumberSystems
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Analysis.RCLike.Sqrt

@[expose] public section

/-!
# The two complex square roots

The radical of a complex number `z` is the multiset of the roots of `x² - z`. It has two elements,
`w` and `-w`. The principal square root is the root `w` with `Re w > 0`, or `Re w = 0` and
`Im w ≥ 0`. The first is a multiset and the second a number, so neither replaces the other.
-/

open CategoryTheory Polynomial

namespace CasCatalogue.Algebra.ComplexSquareRoots

open Foundation.PowerSets NumberSystems

/-- The half plane that contains exactly one of `w` and `-w`: `Re w > 0`, or `Re w = 0` and
`Im w ≥ 0`. -/
def IsPrincipal (w : ℂ) : Prop := 0 < w.re ∨ w.re = 0 ∧ 0 ≤ w.im

/-- The principal square root. -/
noncomputable def complexSqrt : complexes ⟶ complexes := TypeCat.ofHom Complex.sqrt

/-- The multiset of the roots of `x² - z`. -/
noncomputable def complexRadical : complexes ⟶ (Multiset ℂ : SetsCat.{0}) :=
  TypeCat.ofHom fun z : ℂ => (X ^ 2 - C z).roots

/-- The square of the principal square root of `z` is `z`. -/
theorem complexSqrt_sq (z : ℂ) : (complexSqrt z : ℂ) ^ 2 = z := by
  have h := Complex.cpow_nat_inv_pow z (n := 2) two_ne_zero
  exact_mod_cast h

/-- The principal square root lies in the half plane. -/
theorem complexSqrt_isPrincipal (z : ℂ) : IsPrincipal (complexSqrt z) := by
  have h : (complexSqrt z : ℂ) = _ := Complex.sqrt_eq_real_add_ite (a := z)
  have hr : (complexSqrt z : ℂ).re = Real.sqrt ((‖z‖ + z.re) / 2) := by
    rw [h]
    split_ifs <;> simp
  have hz := abs_le.1 (Complex.abs_re_le_norm z)
  by_cases hi : 0 ≤ z.im
  · have hm : (complexSqrt z : ℂ).im = Real.sqrt ((‖z‖ - z.re) / 2) := by
      rw [h, ite_eq_left hi]
      simp
    rcases (Real.sqrt_nonneg ((‖z‖ + z.re) / 2)).lt_or_eq with hp | hp
    · exact Or.inl (hr ▸ hp)
    · exact Or.inr ⟨hr.trans hp.symm, hm ▸ Real.sqrt_nonneg _⟩
  · left
    rw [hr]
    apply Real.sqrt_pos.2
    have hlt : |z.re| < ‖z‖ := Complex.abs_re_lt_norm.2 (ne_of_lt (not_le.1 hi))
    have := (abs_lt.1 hlt).1
    linarith

/-- The principal square root is the only square root of `z` in the half plane. -/
theorem complexSqrt_unique (z w : ℂ) (h : w ^ 2 = z) (hw : IsPrincipal w) : complexSqrt z = w := by
  have h₁ : (complexSqrt z : ℂ) ^ 2 = w ^ 2 := (complexSqrt_sq z).trans h.symm
  rcases sq_eq_sq_iff_eq_or_eq_neg.1 h₁ with h₂ | h₂
  · exact h₂
  · have hp := complexSqrt_isPrincipal z
    rw [h₂] at hp
    have h0 : w = 0 := by
      rcases hp with a | ⟨a, b⟩ <;> rcases hw with c | ⟨c, d⟩ <;>
        simp only [Complex.neg_re, Complex.neg_im] at *
      · linarith
      · linarith
      · linarith
      · exact Complex.ext c (le_antisymm (by rw [Complex.zero_im]; linarith) d)
    exact h₂.trans (by rw [h0, neg_zero])

/-- For a square root `w` of `z` the radical of `z` is the multiset `{w, -w}`. -/
theorem complexRadical_eq (z w : ℂ) (h : w ^ 2 = z) :
    complexRadical z = ({w, -w} : Multiset ℂ) := by
  have e : (X ^ 2 - C z : Polynomial ℂ) =
      (Multiset.map (fun a => X - C a) ({w, -w} : Multiset ℂ)).prod := by
    subst h
    simp
    ring
  exact (congrArg Polynomial.roots e).trans (Polynomial.roots_multiset_prod_X_sub_C _)

/-- The radical always has two elements, counted with multiplicity. -/
theorem card_complexRadical (z : ℂ) : (complexRadical z : Multiset ℂ).card = 2 := by
  rw [complexRadical_eq z (complexSqrt z) (complexSqrt_sq z)]
  rfl

/-- The radical has two different elements exactly for `z ≠ 0`. -/
theorem nodup_complexRadical_iff (z : ℂ) : (complexRadical z : Multiset ℂ).Nodup ↔ z ≠ 0 := by
  have hs := complexSqrt_sq z
  rw [complexRadical_eq z (complexSqrt z) hs]
  generalize (complexSqrt z : ℂ) = w at hs
  subst hs
  rw [Multiset.insert_eq_cons, Multiset.nodup_cons]
  simp only [Multiset.mem_singleton, Multiset.nodup_singleton, and_true]
  rw [not_iff_not]
  constructor
  · intro h
    have : w = 0 := by linear_combination h / 2
    rw [this]
    norm_num
  · intro h
    rw [pow_eq_zero_iff two_ne_zero] at h
    rw [h, neg_zero]

/-- The radical of -4 is `{2i, -2i}` and its principal square root is `2i`. -/
theorem values_neg_four :
    complexRadical (-4 : ℂ) = ({2 * Complex.I, -(2 * Complex.I)} : Multiset ℂ) ∧
      complexSqrt (-4 : ℂ) = 2 * Complex.I := by
  have h : (2 * Complex.I) ^ 2 = (-4 : ℂ) := by
    rw [mul_pow, Complex.I_sq]
    norm_num
  exact ⟨complexRadical_eq _ _ h, complexSqrt_unique _ _ h (Or.inr (by simp))⟩

/-- The radical of 0 is 0 with multiplicity 2. -/
theorem complexRadical_zero : complexRadical (0 : ℂ) = ({0, 0} : Multiset ℂ) := by
  have h := complexRadical_eq 0 0 (by norm_num)
  rwa [neg_zero] at h

end CasCatalogue.Algebra.ComplexSquareRoots
