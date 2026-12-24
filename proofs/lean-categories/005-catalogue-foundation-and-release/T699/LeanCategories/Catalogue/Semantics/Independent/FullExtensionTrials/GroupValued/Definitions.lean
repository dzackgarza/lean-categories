/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Group.Hom.Basic
public import Mathlib.Algebra.Group.Prod
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Tactic.Abel

@[expose] public section

/-!
# The Heisenberg group of a bilinear map

For abelian groups `A`, `B`, `C` and a bilinear map `β : A × B → C` the Heisenberg group is the set
`A × B × C` with `(a, b, c) (a', b', c') = (a + a', b + b', c + c' + β(a, b'))`. The unit is
`(0, 0, 0)` and the inverse of `(a, b, c)` is `(-a, -b, -c + β(a, b))`.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.GroupValued

/-- The elements `(a, b, c)` of the Heisenberg group of `β`. -/
@[ext]
structure Heisenberg {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup C] (β : A →+ B →+ C) where
  /-- The component in `A`. -/
  left : A
  /-- The component in `B`. -/
  right : B
  /-- The component in `C`. -/
  value : C

namespace Heisenberg

variable {A : Type u} {B : Type v} {C : Type w} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
  {β : A →+ B →+ C}

instance : Mul (Heisenberg β) where
  mul x y := ⟨x.left + y.left, x.right + y.right, x.value + y.value + β x.left y.right⟩

instance : One (Heisenberg β) where
  one := ⟨0, 0, 0⟩

instance : Inv (Heisenberg β) where
  inv x := ⟨-x.left, -x.right, -x.value + β x.left x.right⟩

@[simp] theorem mul_left (x y : Heisenberg β) : (x * y).left = x.left + y.left := rfl

@[simp] theorem mul_right (x y : Heisenberg β) : (x * y).right = x.right + y.right := rfl

@[simp] theorem mul_value (x y : Heisenberg β) :
    (x * y).value = x.value + y.value + β x.left y.right := rfl

@[simp] theorem one_left : (1 : Heisenberg β).left = 0 := rfl

@[simp] theorem one_right : (1 : Heisenberg β).right = 0 := rfl

@[simp] theorem one_value : (1 : Heisenberg β).value = 0 := rfl

@[simp] theorem inv_left (x : Heisenberg β) : x⁻¹.left = -x.left := rfl

@[simp] theorem inv_right (x : Heisenberg β) : x⁻¹.right = -x.right := rfl

@[simp] theorem inv_value (x : Heisenberg β) : x⁻¹.value = -x.value + β x.left x.right := rfl

/-- The multiplication is associative. -/
theorem assoc_law (x y z : Heisenberg β) : x * y * z = x * (y * z) := by --P
  ext <;> simp <;> abel
--E

/-- The element `(0, 0, 0)` is a unit on the left. -/
theorem one_law (x : Heisenberg β) : 1 * x = x := by --P
  ext <;> simp
--E

/-- The element `(-a, -b, -c + β(a, b))` is an inverse on the left. -/
theorem inv_law (x : Heisenberg β) : x⁻¹ * x = 1 := by --P
  ext <;> simp
--E

/-- The Heisenberg group of `β`. -/
instance : Group (Heisenberg β) := Group.ofLeftAxioms assoc_law one_law inv_law

/-- The inclusion `C → H(β)`, `c ↦ (0, 0, c)`. -/
def inclusion (β : A →+ B →+ C) : Multiplicative C →* Heisenberg β where
  toFun c := ⟨0, 0, c.toAdd⟩
  map_one' := rfl
  map_mul' := by --P
    intro c d
    ext <;> simp
  --E

/-- The projection `H(β) → A × B`, `(a, b, c) ↦ (a, b)`. -/
def projection (β : A →+ B →+ C) : Heisenberg β →* Multiplicative (A × B) where
  toFun x := Multiplicative.ofAdd (x.left, x.right)
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The underlying set of `H(β)` is `A × B × C`. -/
def equivProd (β : A →+ B →+ C) : Heisenberg β ≃ A × B × C where
  toFun x := (x.left, x.right, x.value)
  invFun p := ⟨p.1, p.2.1, p.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

end Heisenberg

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
