/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NumberSystems
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets

@[expose] public section

/-!
# Rational approximations of a real number

The input is a real number `x` and a rational number `ε > 0`. An approximation is a pair of rational
numbers `(a, δ)` with `0 < δ ≤ ε` and `|x - a| < δ`. Every input has an approximation with `δ = ε`.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.RealApproximation

open Foundation.PowerSets Foundation.Objects NumberSystems NamedRings

/-- The positive rational numbers. -/
abbrev positiveRationals : SetsCat.{0} := {ε : ℚ // 0 < ε}

/-- The inputs `(x, ε)`. -/
abbrev inputs : SetsCat.{0} := ℝ × {ε : ℚ // 0 < ε}

/-- The condition on `(a, δ)` for the input `(x, ε)`. -/
def IsApproximation (x : ℝ) (ε a δ : ℚ) : Prop := 0 < δ ∧ δ ≤ ε ∧ |x - a| < δ

/-- The tuples `((x, ε), (a, δ))` of an input and an approximation. -/
abbrev approximations : SetsCat.{0} :=
  {t : (ℝ × {ε : ℚ // 0 < ε}) × (ℚ × ℚ) // IsApproximation t.1.1 t.1.2 t.2.1 t.2.2}

/-- The input of an approximation. -/
def input : approximations ⟶ inputs := TypeCat.ofHom fun t => t.val.1

/-- The rational number `a` of an approximation. -/
def value : approximations ⟶ rationals := TypeCat.ofHom fun t => t.val.2.1

/-- The tuple of an input and an approximation, with the proof of the condition. -/
def admit (x : ℝ) (ε : {ε : ℚ // 0 < ε}) (a δ : ℚ) (h : IsApproximation x ε a δ) :
    fin 1 ⟶ approximations :=
  TypeCat.ofHom fun _ => ⟨((x, ε), (a, δ)), h⟩

/-- Every input has an approximation with `δ = ε`. -/
theorem exists_approximation (x : ℝ) (ε : ℚ) (h : 0 < ε) : ∃ a : ℚ, IsApproximation x ε a ε := by
  have hε : (0 : ℝ) < ε := by exact_mod_cast h
  obtain ⟨a, h₁, h₂⟩ := exists_rat_btwn (show x - ε < x + ε by linarith)
  exact ⟨a, h, le_refl ε, abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩⟩

/-- The map to the inputs is surjective. -/
theorem input_surjective : Function.Surjective input := by
  rintro ⟨x, ε, h⟩
  obtain ⟨a, ha⟩ := exists_approximation x ε h
  exact ⟨⟨((x, ⟨ε, h⟩), (a, ε)), ha⟩, rfl⟩

/-- For two approximations `(a, δ)` and `(b, η)` of the same `x` one has `|a - b| < δ + η`. -/
theorem distance_lt {x : ℝ} {ε a δ b η : ℚ} (h : IsApproximation x ε a δ)
    (k : IsApproximation x ε b η) : |a - b| < δ + η := by
  have h₁ := abs_sub_lt_iff.1 h.2.2
  have k₁ := abs_sub_lt_iff.1 k.2.2
  have e : |(a : ℝ) - b| < δ + η := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
  exact_mod_cast e

/-- Both 1414/1000 and 1415/1000 approximate `√2` with error below 1/1000. -/
theorem sqrt_two_approximations :
    IsApproximation (Real.sqrt 2) (1 / 1000) (1414 / 1000) (1 / 1000) ∧
      IsApproximation (Real.sqrt 2) (1 / 1000) (1415 / 1000) (1 / 1000) := by
  have h₁ : (1414 / 1000 : ℝ) < Real.sqrt 2 := Real.lt_sqrt_of_sq_lt (by norm_num)
  have h₂ : Real.sqrt 2 < 1415 / 1000 := (Real.sqrt_lt' (by norm_num)).2 (by norm_num)
  refine ⟨⟨by norm_num, le_refl _, ?_⟩, ⟨by norm_num, le_refl _, ?_⟩⟩ <;>
    refine abs_sub_lt_iff.2 ⟨?_, ?_⟩ <;> push_cast <;> linarith

/-- For `√2` and `ε = 1/10` the number 1 is refused for every `δ`, and `δ = 1/5` is refused for
every `a`. -/
theorem sqrt_two_refusals :
    (∀ δ, ¬ IsApproximation (Real.sqrt 2) (1 / 10) 1 δ) ∧
      ∀ a, ¬ IsApproximation (Real.sqrt 2) (1 / 10) a (1 / 5) := by
  refine ⟨fun δ h => ?_, fun a h => ?_⟩
  · have h₁ : (14 / 10 : ℝ) < Real.sqrt 2 := Real.lt_sqrt_of_sq_lt (by norm_num)
    have h₂ := (abs_sub_lt_iff.1 h.2.2).1
    have h₃ : (δ : ℝ) ≤ (1 / 10 : ℚ) := by exact_mod_cast h.2.1
    push_cast at h₂ h₃
    linarith
  · have h₁ := h.2.1
    norm_num at h₁

end CasCatalogue.Algebra.RealApproximation
