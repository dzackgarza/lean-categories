/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.Cardinality
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets

@[expose] public section

/-!
# Powers of cardinals

For cardinals `κ` and `μ` the power `κ ^ μ` is the cardinal of the set of maps `Y → X` with
`|X| = κ` and `|Y| = μ`. The power set of `A` has the cardinal `2 ^ |A|`, which is greater than
`|A|`.
-/

open CategoryTheory

namespace CasCatalogue.Foundation.CardinalPower

open Cardinality PowerSets

universe u

/-- The power `κ ^ μ` of two objects of the category of cardinals. -/
noncomputable def power (κ μ : cardinalsCategory.{u}) : cardinalsCategory.{u} :=
  ⟨κ.as ^ μ.as⟩

/-- The cardinal of the set of maps `Y → X` is `|X| ^ |Y|`. -/
theorem power_cardinality (X Y : Type u) :
    power (setsCardinality.obj ⟨X⟩) (setsCardinality.obj ⟨Y⟩) =
      setsCardinality.obj ⟨Y → X⟩ := by
  exact Discrete.ext (Cardinal.power_def X Y)

/-- On finite cardinals the power is that of the natural numbers, and `0 ^ 0 = 1`. -/
theorem power_finite (m n : ℕ) :
    power (CardinalLiteral.finite m).denote (CardinalLiteral.finite n).denote =
      (CardinalLiteral.finite (m ^ n)).denote := by
  apply Discrete.ext
  simp [power]

/-- `κ ^ (μ + ν) = κ ^ μ * κ ^ ν`. -/
theorem power_sum (κ μ ν : cardinalsCategory.{u}) :
    (power κ ⟨μ.as + ν.as⟩).as = (power κ μ).as * (power κ ν).as := by
  exact Cardinal.power_add ..

/-- `(κ ^ μ) ^ ν = κ ^ (μ * ν)`. -/
theorem power_power (κ μ ν : cardinalsCategory.{u}) :
    power (power κ μ) ν = power κ ⟨μ.as * ν.as⟩ := by
  exact Discrete.ext Cardinal.power_mul.symm

/-- The power set of `A` has the cardinal `2 ^ |A|`. -/
theorem cardinality_powerSet (A : Type) :
    setsCardinality.obj ⟨powerSet A⟩ =
      power (CardinalLiteral.finite 2).denote (setsCardinality.obj ⟨A⟩) := by
  apply Discrete.ext
  simp [power, setsCardinality, Cardinal.mk_set]

/-- The power set of a set with three elements has eight elements. -/
theorem cardinality_powerSet_three (A : Type)
    (h : setsCardinality.obj ⟨A⟩ = (CardinalLiteral.finite 3).denote) :
    setsCardinality.obj ⟨powerSet A⟩ = (CardinalLiteral.finite 8).denote := by
  rw [cardinality_powerSet, h, power_finite]
  rfl

/-- The cardinal of the power set of `A` is greater than the cardinal of `A`. -/
theorem cardinality_lt_powerSet (A : Type) :
    (setsCardinality.obj ⟨A⟩).as < (setsCardinality.obj ⟨powerSet A⟩).as := by
  have h := congrArg Discrete.as (cardinality_powerSet A)
  rw [h]
  simpa [power] using Cardinal.cantor (setsCardinality.obj ⟨A⟩).as

/-- The power set of `ℕ` has more than `ℵ₀` elements. -/
theorem aleph0_lt_powerSet_naturals :
    CardinalLiteral.aleph0.denote.as < (setsCardinality.obj ⟨powerSet ℕ⟩).as := by
  have h := cardinality_lt_powerSet ℕ
  have e : (setsCardinality.obj ⟨ℕ⟩).as = CardinalLiteral.aleph0.denote.as := Cardinal.mk_nat
  exact e ▸ h

end CasCatalogue.Foundation.CardinalPower
