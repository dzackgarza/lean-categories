/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NumberSystems
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets

@[expose] public section

/-!
# Rational approximations of a complex number

The input is a complex number `z` and a rational number `ε > 0`. An approximation is a pair
`((a, b), δ)` of a point of `ℚ²` and a rational number `δ` with `0 < δ ≤ ε` and
`|z - (a + b i)| < δ`. Every input has an approximation with `δ = ε`.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.ComplexApproximation

open Foundation.PowerSets Foundation.Objects NumberSystems

/-- The complex number `a + b i` of a point `(a, b)` of `ℚ²`. -/
noncomputable def gaussian (a b : ℚ) : ℂ := ⟨a, b⟩

/-- The inputs `(z, ε)`. -/
abbrev inputs : SetsCat.{0} := ℂ × {ε : ℚ // 0 < ε}

/-- The condition on `((a, b), δ)` for the input `(z, ε)`. -/
def IsApproximation (z : ℂ) (ε a b δ : ℚ) : Prop := 0 < δ ∧ δ ≤ ε ∧ ‖z - gaussian a b‖ < δ

/-- The tuples `((z, ε), ((a, b), δ))` of an input and an approximation. -/
abbrev approximations : SetsCat.{0} :=
  {t : (ℂ × {ε : ℚ // 0 < ε}) × ((ℚ × ℚ) × ℚ) //
    IsApproximation t.1.1 t.1.2 t.2.1.1 t.2.1.2 t.2.2}

/-- The input of an approximation. -/
def input : approximations ⟶ inputs := TypeCat.ofHom fun t => t.val.1

/-- The value `a + b i ∈ ℂ` of an approximation. -/
noncomputable def value : approximations ⟶ complexes :=
  TypeCat.ofHom fun t => gaussian t.val.2.1.1 t.val.2.1.2

/-- The tuple of an input and an approximation, with the proof of the condition. -/
def admit (z : ℂ) (ε : {ε : ℚ // 0 < ε}) (a b δ : ℚ) (h : IsApproximation z ε a b δ) :
    fin 1 ⟶ approximations :=
  TypeCat.ofHom fun _ => ⟨((z, ε), ((a, b), δ)), h⟩

/-- Every input has an approximation with `δ = ε`. -/
theorem exists_approximation (z : ℂ) (ε : ℚ) (h : 0 < ε) :
    ∃ a b : ℚ, IsApproximation z ε a b ε := by
  have hε : (0 : ℝ) < ε := by exact_mod_cast h
  obtain ⟨a, h₁, h₂⟩ := exists_rat_btwn (show z.re - ε / 2 < z.re + ε / 2 by linarith)
  obtain ⟨b, h₃, h₄⟩ := exists_rat_btwn (show z.im - ε / 2 < z.im + ε / 2 by linarith)
  refine ⟨a, b, h, le_refl ε, ?_⟩
  have hr : |(z - gaussian a b).re| < ε / 2 := by
    rw [Complex.sub_re]
    refine abs_sub_lt_iff.2 ⟨?_, ?_⟩
    · change z.re - a < _
      linarith
    · change (a : ℝ) - z.re < _
      linarith
  have hi : |(z - gaussian a b).im| < ε / 2 := by
    rw [Complex.sub_im]
    refine abs_sub_lt_iff.2 ⟨?_, ?_⟩
    · change z.im - b < _
      linarith
    · change (b : ℝ) - z.im < _
      linarith
  have := Complex.norm_le_abs_re_add_abs_im (z - gaussian a b)
  linarith

/-- The map to the inputs is surjective. -/
theorem input_surjective : Function.Surjective input := by
  rintro ⟨z, ε, h⟩
  obtain ⟨a, b, ha⟩ := exists_approximation z ε h
  exact ⟨⟨((z, ⟨ε, h⟩), ((a, b), ε)), ha⟩, rfl⟩

/-- Both coordinates of an approximation approximate the coordinates of `z`. -/
theorem coordinates_lt {z : ℂ} {ε a b δ : ℚ} (h : IsApproximation z ε a b δ) :
    |z.re - a| < δ ∧ |z.im - b| < δ := by
  exact ⟨lt_of_le_of_lt (Complex.abs_re_le_norm (z - gaussian a b)) h.2.2,
    lt_of_le_of_lt (Complex.abs_im_le_norm (z - gaussian a b)) h.2.2⟩

/-- For `z = 1 + i` the point (1, 1) is admissible with `δ = ε = 1/10`. -/
theorem one_add_I_approximation :
    IsApproximation (1 + Complex.I) (1 / 10) 1 1 (1 / 10) := by
  refine ⟨by norm_num, le_refl _, ?_⟩
  have e : (1 + Complex.I - gaussian 1 1 : ℂ) = 0 := by
    apply Complex.ext <;> simp [gaussian]
  rw [e, norm_zero]
  norm_num

/-- For `z = 1 + i` and `ε = 1/2` the point (1, 0) is refused for every `δ`: its distance is 1. -/
theorem one_add_I_refused (δ : ℚ) : ¬ IsApproximation (1 + Complex.I) (1 / 2) 1 0 δ := by
  rintro ⟨-, h₁, h₂⟩
  have e : (1 + Complex.I - gaussian 1 0 : ℂ) = Complex.I := by
    apply Complex.ext <;> simp [gaussian]
  rw [e, Complex.norm_I] at h₂
  have h₃ : (δ : ℝ) ≤ (1 / 2 : ℚ) := by exact_mod_cast h₁
  push_cast at h₃
  linarith

end CasCatalogue.Algebra.ComplexApproximation
