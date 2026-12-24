/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.LinearAlgebra.QuadraticForm.Basic

@[expose] public section

/-!
# The diagonal of a bilinear map and the polarization of a quadratic map

For a bilinear map `b : M × M → W` the diagonal is `D b x = b (x, x)`, and for a quadratic map `q`
the polarization is `P q (x, y) = q (x + y) - q x - q y`. Both are natural in `W`. The composite
`P D b` is `b (x, y) + b (y, x)`, so it is `2 b` for a symmetric `b` and not in general, and
`D P q = 2 q`.
-/

namespace LeanCategories.Modules.Quadratic.Valued

universe u

variable {R M W W' : Type u} [CommRing R] [AddCommGroup M] [Module R M]
  [AddCommGroup W] [Module R W] [AddCommGroup W'] [Module R W']

/-- The diagonal is natural in the module of values. -/
theorem diagonal_natural (b : LinearMap.BilinMap R M W) (α : W →ₗ[R] W') :
    LinearMap.BilinMap.toQuadraticMap (b.compr₂ α) = α.compQuadraticMap b.toQuadraticMap := by
  ext x
  rfl

/-- The polarization is natural in the module of values. -/
theorem polarization_natural (q : QuadraticMap R M W) (α : W →ₗ[R] W') :
    (α.compQuadraticMap q).polarBilin = q.polarBilin.compr₂ α := by
  refine LinearMap.ext fun x => LinearMap.ext fun y => ?_
  change α (q (x + y)) - α (q x) - α (q y) = α (q (x + y) - q x - q y)
  rw [map_sub, map_sub]

/-- The polarization of the diagonal is `b (x, y) + b (y, x)`. -/
theorem polarization_diagonal (b : LinearMap.BilinMap R M W) (x y : M) :
    b.toQuadraticMap.polarBilin x y = b x y + b y x := by
  change b (x + y) (x + y) - b x x - b y y = _
  simp only [map_add, LinearMap.add_apply]
  abel

/-- For a symmetric bilinear map the polarization of the diagonal is twice the map. -/
theorem polarization_diagonal_of_symmetric (b : LinearMap.BilinMap R M W)
    (hb : ∀ x y, b x y = b y x) (x y : M) :
    b.toQuadraticMap.polarBilin x y = (2 : R) • b x y := by
  rw [polarization_diagonal, ← hb x y, two_smul]

/-- The diagonal of the polarization is twice the quadratic map. -/
theorem diagonal_polarization (q : QuadraticMap R M W) (x : M) :
    q.polarBilin.toQuadraticMap x = (2 : R) • q x := by
  change q (x + x) - q x - q x = _
  have h : q (x + x) = ((2 : R) * 2) • q x := by
    rw [← two_smul R x, QuadraticMap.map_smul]
  rw [h, mul_smul, two_smul R ((2 : R) • q x), two_smul]
  abel

/-- The bilinear map `x₁ y₂` on `ℤ × ℤ`. -/
def firstTimesSecond : LinearMap.BilinMap ℤ (ℤ × ℤ) ℤ :=
  (LinearMap.mul ℤ ℤ).compl₁₂ (LinearMap.fst ℤ ℤ ℤ) (LinearMap.snd ℤ ℤ ℤ)

/-- The polarization of the diagonal of `x₁ y₂` is not twice the map: at the two basis vectors it
is 1, and twice the map is 2. -/
theorem firstTimesSecond_polarization :
    firstTimesSecond.toQuadraticMap.polarBilin (1, 0) (0, 1) = 1 ∧
      2 * firstTimesSecond (1, 0) (0, 1) = 2 := by
  rw [polarization_diagonal]
  exact ⟨rfl, rfl⟩

end LeanCategories.Modules.Quadratic.Valued
