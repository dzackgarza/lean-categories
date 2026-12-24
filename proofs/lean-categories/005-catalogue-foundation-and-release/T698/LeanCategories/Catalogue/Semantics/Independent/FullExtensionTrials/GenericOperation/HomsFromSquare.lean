/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Group.Commute.Hom
public import Mathlib.Algebra.Group.Prod
public import Mathlib.Data.Int.Cast.Lemmas

@[expose] public section

/-!
# Commuting pairs as homomorphisms from ℤ²

A homomorphism from ℤ² to a group `G` is determined by the images of `(1, 0)` and `(0, 1)`, which
commute, and every commuting pair occurs. The group ℤ² is written `Multiplicative ℤ ×
Multiplicative ℤ`.
-/

universe u

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The pair of the images of `(1, 0)` and `(0, 1)`. -/
def pairOfHom {G : Type u} [Group G] (f : Multiplicative ℤ × Multiplicative ℤ →* G) :
    {p : G × G // p.1 * p.2 = p.2 * p.1} :=
  ⟨(f (Multiplicative.ofAdd 1, 1), f (1, Multiplicative.ofAdd 1)), by --P
    rw [← map_mul, ← map_mul]
    rfl
  --E
  ⟩

/-- The homomorphism `(m, n) ↦ g ^ m * h ^ n` of a commuting pair `(g, h)`. -/
def homOfPair {G : Type u} [Group G] (p : {p : G × G // p.1 * p.2 = p.2 * p.1}) :
    Multiplicative ℤ × Multiplicative ℤ →* G where
  toFun := fun z => p.val.1 ^ z.1.toAdd * p.val.2 ^ z.2.toAdd
  map_one' := by --P
    simp
  --E
  map_mul' := by --P
    intro x y
    have h : Commute p.val.1 p.val.2 := p.property
    simp only [Prod.fst_mul, Prod.snd_mul, toAdd_mul, zpow_add]
    rw [mul_assoc, mul_assoc, ← mul_assoc (p.val.1 ^ y.1.toAdd), (h.zpow_zpow _ _).eq, mul_assoc]
  --E

/-- Homomorphisms from ℤ² to `G` correspond to the commuting pairs of `G`. -/
def homEquivPairs (G : Type u) [Group G] :
    (Multiplicative ℤ × Multiplicative ℤ →* G) ≃ {p : G × G // p.1 * p.2 = p.2 * p.1} where
  toFun := pairOfHom
  invFun := homOfPair
  left_inv := by --P
    intro f
    refine MonoidHom.ext fun z => ?_
    change f _ ^ z.1.toAdd * f _ ^ z.2.toAdd = f z
    rw [← map_zpow, ← map_zpow, ← map_mul]
    congr 1
    ext <;> apply Multiplicative.toAdd.injective <;> simp
  --E
  right_inv := by --P
    intro p
    ext <;> simp [pairOfHom, homOfPair]
  --E

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
