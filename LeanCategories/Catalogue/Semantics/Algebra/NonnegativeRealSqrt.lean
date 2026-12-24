/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Algebra.NumberSystems
public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets

@[expose] public section

/-!
# The square root of a nonnegative real number

The square root is a map from the set of the nonnegative real numbers to itself. It is the inverse
of squaring. The registered total map `ℝ → ℝ`, which sends negative numbers to 0, restricts to it.
-/

open CategoryTheory

namespace CasCatalogue.Algebra.NonnegativeRealSqrt

open Foundation.PowerSets Foundation.Objects NumberSystems

/-- The set `{x ∈ ℝ : 0 ≤ x}`. -/
abbrev nonnegativeReals : SetsCat.{0} := {x : ℝ // 0 ≤ x}

/-- The inclusion into `ℝ`. -/
def nonnegativeRealsInclusion : nonnegativeReals ⟶ reals := TypeCat.ofHom Subtype.val

/-- The inclusion is a monomorphism. -/
theorem nonnegativeRealsInclusion_mono : Mono nonnegativeRealsInclusion := by
  exact mono_of_injective _ Subtype.val_injective

/-- The nonnegative real number `x`, with the proof that `0 ≤ x`. -/
def admitNonnegativeReal (x : ℝ) (h : 0 ≤ x) : fin 1 ⟶ nonnegativeReals :=
  TypeCat.ofHom fun _ => ⟨x, h⟩

/-- The square root of the nonnegative real numbers. -/
noncomputable def radical : nonnegativeReals ⟶ nonnegativeReals :=
  TypeCat.ofHom fun x => ⟨Real.sqrt x.val, Real.sqrt_nonneg x.val⟩

/-- Squaring on the nonnegative real numbers. -/
noncomputable def square : nonnegativeReals ⟶ nonnegativeReals :=
  TypeCat.ofHom fun x => ⟨x.val ^ 2, sq_nonneg x.val⟩

/-- `(√x)² = x`. -/
theorem radical_square : radical ≫ square = 𝟙 nonnegativeReals := by
  ext x
  exact Real.sq_sqrt x.property

/-- `√(x²) = x`. -/
theorem square_radical : square ≫ radical = 𝟙 nonnegativeReals := by
  ext x
  exact Real.sqrt_sq x.property

/-- For `x ≥ 0` there is exactly one `y ≥ 0` with `y² = x`; it is `√x`. -/
theorem existsUnique_square_eq (x : nonnegativeReals) :
    ∃! y : nonnegativeReals, y.val ^ 2 = x.val := by
  refine ⟨radical x, Real.sq_sqrt x.property, fun y h => ?_⟩
  exact Subtype.ext ((Real.sqrt_eq_iff_eq_sq x.property y.property).2 h.symm).symm

/-- The registered total square root `ℝ → ℝ` restricts to the square root. -/
theorem sqrt_restriction :
    nonnegativeRealsInclusion ≫ sqrt = radical ≫ nonnegativeRealsInclusion := by
  rfl

/-- `√4 = 2`. -/
theorem radical_four :
    radical ⟨4, by norm_num⟩ = (⟨2, by norm_num⟩ : nonnegativeReals) := by
  apply Subtype.ext
  change Real.sqrt 4 = 2
  rw [show (4 : ℝ) = 2 ^ 2 by norm_num]
  exact Real.sqrt_sq (by norm_num)

/-- The number -4 is not nonnegative, and the total map sends it to 0. Its square is 0 and not -4,
so the equation `(√x)² = x` fails for the total map. -/
theorem negative_four_refused :
    ¬ (0 : ℝ) ≤ -4 ∧ sqrt (-4 : ℝ) = (0 : ℝ) ∧ (Real.sqrt (-4)) ^ 2 ≠ -4 := by
  have h : Real.sqrt (-4) = 0 := Real.sqrt_eq_zero_of_nonpos (by norm_num)
  refine ⟨by norm_num, h, ?_⟩
  rw [h]
  norm_num

end CasCatalogue.Algebra.NonnegativeRealSqrt
