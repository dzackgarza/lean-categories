/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Construction.Dihedral

@[expose] public section

/-!
# The monoid of the affine maps of ℤ/n

The composite of `x ↦ a * x + b` after `x ↦ c * x + d` is `x ↦ a * c * x + (a * d + b)`. The pairs
`(a, b)` with this product form a monoid, and a pair is determined by its map.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

open Quandles

/-- The pair `(1, 0)` gives the identity. -/
theorem affine_one_zero (n : ℕ) : affine n 1 0 = ShelfHom.id (Quandle.Dihedral n) := by
  apply DFunLike.ext
  intro (x : ZMod n)
  change 1 * x + 0 = x
  ring

/-- The composite of the maps of `(a, b)` and `(c, d)` is the map of `(a * c, a * d + b)`. -/
theorem affine_comp (n : ℕ) (a b c d : ZMod n) :
    (affine n a b).comp (affine n c d) = affine n (a * c) (a * d + b) := by
  apply DFunLike.ext
  intro (x : ZMod n)
  change a * (c * x + d) + b = a * c * x + (a * d + b)
  ring

/-- Two pairs with the same map are equal. -/
theorem affine_injective (n : ℕ) (a b c d : ZMod n) (h : affine n a b = affine n c d) :
    a = c ∧ b = d := by
  have h0 : a * 0 + b = c * 0 + d := DFunLike.congr_fun h (0 : ZMod n)
  have h1 : a * 1 + b = c * 1 + d := DFunLike.congr_fun h (1 : ZMod n)
  have hb : b = d := by simpa using h0
  subst hb
  exact ⟨by simpa using h1, rfl⟩

/-- The pairs `(a, b)` that stand for the maps `x ↦ a * x + b` of ℤ/n. -/
@[ext]
structure AffinePair (n : ℕ) where
  /-- The factor `a`. -/
  factor : ZMod n
  /-- The summand `b`. -/
  shift : ZMod n

/-- The product `(a, b) * (c, d) = (a * c, a * d + b)` with the unit `(1, 0)`. -/
instance (n : ℕ) : Monoid (AffinePair n) where
  one := ⟨1, 0⟩
  mul p q := ⟨p.factor * q.factor, p.factor * q.shift + p.shift⟩
  one_mul := by
    rintro ⟨a, b⟩
    exact AffinePair.ext (one_mul a) (by change 1 * b + 0 = b; ring)
  mul_one := by
    rintro ⟨a, b⟩
    exact AffinePair.ext (mul_one a) (by change a * 0 + b = b; ring)
  mul_assoc := by
    rintro ⟨a, b⟩ ⟨c, d⟩ ⟨e, f⟩
    refine AffinePair.ext (mul_assoc a c e) ?_
    change a * c * f + (a * d + b) = a * (c * f + d) + b
    ring

/-- The product of pairs acts as the composite of the maps. -/
theorem affine_mul (n : ℕ) (p q : AffinePair n) :
    affine n (p * q).factor (p * q).shift =
      (affine n p.factor p.shift).comp (affine n q.factor q.shift) := by
  exact (affine_comp n _ _ _ _).symm

end CasCatalogue.Independent.FullExtensionTrials.Construction
