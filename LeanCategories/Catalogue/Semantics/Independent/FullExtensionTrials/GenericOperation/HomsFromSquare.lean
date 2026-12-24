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
  ⟨(f (Multiplicative.ofAdd 1, 1), f (1, Multiplicative.ofAdd 1)), by
    rw [← map_mul, ← map_mul]
    rfl
  ⟩

/-- The homomorphism `(m, n) ↦ g ^ m * h ^ n` of a commuting pair `(g, h)`. -/
def homOfPair {G : Type u} [Group G] (p : {p : G × G // p.1 * p.2 = p.2 * p.1}) :
    Multiplicative ℤ × Multiplicative ℤ →* G where
  toFun := fun z => p.val.1 ^ z.1.toAdd * p.val.2 ^ z.2.toAdd
  map_one' := by
    simp
  map_mul' := by
    intro z w
    have h : Commute p.val.1 p.val.2 := p.property
    simp only [Prod.fst_mul, Prod.snd_mul, toAdd_mul, zpow_add]
    calc
      (p.val.1 ^ z.1.toAdd * p.val.1 ^ w.1.toAdd) *
          (p.val.2 ^ z.2.toAdd * p.val.2 ^ w.2.toAdd) =
          p.val.1 ^ z.1.toAdd * (p.val.1 ^ w.1.toAdd * p.val.2 ^ z.2.toAdd) *
            p.val.2 ^ w.2.toAdd := by simp only [mul_assoc]
      _ = p.val.1 ^ z.1.toAdd * (p.val.2 ^ z.2.toAdd * p.val.1 ^ w.1.toAdd) *
            p.val.2 ^ w.2.toAdd := by rw [(h.zpow_zpow _ _).eq]
      _ = (p.val.1 ^ z.1.toAdd * p.val.2 ^ z.2.toAdd) *
            (p.val.1 ^ w.1.toAdd * p.val.2 ^ w.2.toAdd) := by simp only [mul_assoc]

/-- Homomorphisms from ℤ² to `G` correspond to the commuting pairs of `G`. -/
def homEquivPairs (G : Type u) [Group G] :
    (Multiplicative ℤ × Multiplicative ℤ →* G) ≃ {p : G × G // p.1 * p.2 = p.2 * p.1} where
  toFun := pairOfHom
  invFun := homOfPair
  left_inv := by
    intro f
    apply MonoidHom.ext
    intro z
    change f _ ^ z.1.toAdd * f _ ^ z.2.toAdd = f z
    rw [← map_zpow, ← map_zpow, ← map_mul]
    congr 1
    ext <;> apply Multiplicative.toAdd.injective <;> simp
  right_inv := by
    intro p
    ext <;> simp [pairOfHom, homOfPair]

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
