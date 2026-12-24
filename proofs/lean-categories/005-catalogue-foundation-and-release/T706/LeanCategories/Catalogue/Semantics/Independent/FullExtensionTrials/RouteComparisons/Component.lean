/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Matrix.Mul
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Algebra.Module.Basic
public import Mathlib.Algebra.Group.Prod
public import Mathlib.Tactic.Abel

@[expose] public section

/-!
# The map of pairs that is given by an integral 2 × 2 matrix

For an abelian group `A` and a matrix `M = (m, n; k, l)` over ℤ let `combine M (a, b) = (m a + n
b, k a + l b)`. The map is natural in `A`, the unit matrix gives the identity, and a product of
matrices gives the composite.
-/

universe u v

namespace CasCatalogue.Independent.FullExtensionTrials.RouteComparisons

/-- The map `(a, b) ↦ (m a + n b, k a + l b)` for `M = (m, n; k, l)`. -/
def combine {A : Type u} [AddCommGroup A] (M : Matrix (Fin 2) (Fin 2) ℤ) (p : A × A) : A × A :=
  (M 0 0 • p.1 + M 0 1 • p.2, M 1 0 • p.1 + M 1 1 • p.2)

/-- The map is natural for homomorphisms of abelian groups. -/
theorem combine_natural {A : Type u} {B : Type v} [AddCommGroup A] [AddCommGroup B] (f : A →+ B)
    (M : Matrix (Fin 2) (Fin 2) ℤ) (p : A × A) :
    combine M (f p.1, f p.2) = (f (combine M p).1, f (combine M p).2) := by --P
  simp [combine]
--E

/-- The unit matrix gives the identity. -/
theorem combine_one {A : Type u} [AddCommGroup A] (p : A × A) :
    combine (1 : Matrix (Fin 2) (Fin 2) ℤ) p = p := by --P
  simp [combine]
--E

/-- The product of two matrices gives the composite of the two maps. -/
theorem combine_mul {A : Type u} [AddCommGroup A] (M N : Matrix (Fin 2) (Fin 2) ℤ) (p : A × A) :
    combine (M * N) p = combine M (combine N p) := by --P
  simp only [combine, Matrix.mul_apply, Fin.sum_univ_two, add_smul, mul_smul, smul_add]
  ext <;> dsimp only <;> abel
--E

/-- If `N * M = 1` and `M * N = 1`, the maps of `M` and `N` are inverse bijections. -/
def combineEquiv {A : Type u} [AddCommGroup A] (M N : Matrix (Fin 2) (Fin 2) ℤ) (h : N * M = 1)
    (h' : M * N = 1) : A × A ≃ A × A where
  toFun := combine M
  invFun := combine N
  left_inv := by --P
    intro p
    rw [← combine_mul, h, combine_one]
  --E
  right_inv := by --P
    intro p
    rw [← combine_mul, h', combine_one]
  --E

end CasCatalogue.Independent.FullExtensionTrials.RouteComparisons
