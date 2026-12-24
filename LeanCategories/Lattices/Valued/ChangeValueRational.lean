/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.ChangeValue
public import LeanCategories.Lattices.Valued.Standard
public import LeanCategories.Modules.Quadratic.Valued.ChangeValue
public import Mathlib.Algebra.Module.Rat

@[expose] public section

/-!
# The change of values from the integers to the rationals

Along the inclusion `ℤ → ℚ` the integral form `2 x y` on `ℤ` becomes a form with values in `ℚ` on
the same module `ℤ`. Its value at `(1, 1)` is the rational number 2. The module does not become
`ℚ`: a change of values is not a change of the ring. The value `1 / 2` is not taken.
-/

open CategoryTheory
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

/-- The inclusion of `ℤ` in `ℚ` as a morphism of `ℤ`-modules. -/
def intToRat : ModuleCat.of ℤ ℤ ⟶ ModuleCat.of ℤ ℚ :=
  ModuleCat.ofHom (Algebra.linearMap ℤ ℚ)

/-- The form `2 x y` on `ℤ`, as a bilinear form with values in `ℤ`. -/
def twiceProduct : BilinModuleCat ℤ ℤ :=
  BilinModuleCat.ofBilinMap (2 • LinearMap.mul ℤ ℤ)

/-- The form `2 x y` with values in `ℚ` is `(x, y) ↦ (2 x y : ℚ)` on the integers. -/
theorem changeValue_twiceProduct_pairing (x y : ℤ) :
    ((Modules.Bilinear.Valued.changeValue ℤ ℤ intToRat.hom).obj twiceProduct).pairing x y =
      2 * (x : ℚ) * y := by
  change (((2 • LinearMap.mul ℤ ℤ) x y : ℤ) : ℚ) = _
  simp [mul_assoc]

/-- The value of the changed form at `(1, 1)` is 2. -/
theorem changeValue_twiceProduct_one_one :
    ((Modules.Bilinear.Valued.changeValue ℤ ℤ intToRat.hom).obj twiceProduct).pairing
      (1 : ℤ) (1 : ℤ) = (2 : ℚ) := by
  rw [changeValue_twiceProduct_pairing]
  norm_num

/-- No pair of integers has the value `1 / 2`. -/
theorem changeValue_twiceProduct_ne_half (x y : ℤ) :
    ((Modules.Bilinear.Valued.changeValue ℤ ℤ intToRat.hom).obj twiceProduct).pairing x y ≠
      (1 / 2 : ℚ) := by
  rw [changeValue_twiceProduct_pairing]
  intro h
  have h2 : ((4 * (x * y) : ℤ) : ℚ) = ((1 : ℤ) : ℚ) := by
    push_cast
    linarith
  have h3 : 4 * (x * y) = 1 := Int.cast_injective h2
  omega

/-- The lattice `ℤ` with the form `2 x y`, with values in `ℚ`, has the value 2 at the basis
vector. -/
theorem changeValue_rankOneLattice_two :
    ((changeValue ℤ ℤ intToRat.hom).obj (rankOneLattice 2)).obj.pairing
      (Pi.single 0 1 : Fin 1 → ℤ) (Pi.single 0 1 : Fin 1 → ℤ) = (2 : ℚ) := by
  change (((rankOneLattice 2).obj.pairing (Pi.single 0 1 : Fin 1 → ℤ)
    (Pi.single 0 1 : Fin 1 → ℤ) : ℤ) : ℚ) = 2
  rw [rankOneLattice_pairing]
  simp

/-- The quadratic form `2 x²` on `ℤ`, with values in `ℚ`, has the value `2 x²` at `x`. -/
theorem changeValue_quadratic_twice_square (x : ℤ) :
    ((Modules.Quadratic.Valued.changeValue ℤ ℤ intToRat.hom).obj
      (Modules.Quadratic.Valued.QuadModuleCat.ofQuadraticMap (2 • QuadraticMap.sq))).form x =
        2 * (x : ℚ) ^ 2 := by
  change (((2 • QuadraticMap.sq : QuadraticMap ℤ ℤ ℤ) x : ℤ) : ℚ) = _
  simp [pow_two]

end LeanCategories.Lattices.Valued
