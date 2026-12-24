/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Presentations.Isomorphism
public import Mathlib.NumberTheory.Zsqrtd.Basic

@[expose] public section

/-!
# The coordinates in the two presentations

Every element of `ℤ[x]/(x² - 2)` is `a + b x` for exactly one pair of integers `(a, b)`, and every
element of `ℤ[y]/(y² - 2y - 1)` is `c + d y` for exactly one pair `(c, d)`. The first statement
follows from the isomorphism `x ↦ √2` with the ring `ℤ√2` of Mathlib, whose elements are pairs.
-/

open Polynomial

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- The element `√2` of `ℤ√2` is a root of `x² - 2`. -/
theorem sqrtd_relation :
    (X ^ 2 - 2 : ℤ[X]).eval₂ (algebraMap ℤ (ℤ√2)) Zsqrtd.sqrtd = 0 := by
  simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_ofNat]
  decide

/-- The homomorphism `x ↦ √2`. -/
noncomputable def toZsqrtd : RootTwo →+* ℤ√2 :=
  AdjoinRoot.lift (algebraMap ℤ (ℤ√2)) Zsqrtd.sqrtd sqrtd_relation

/-- The homomorphism `a + b √2 ↦ a + b x`. -/
noncomputable def ofZsqrtd : ℤ√2 →+* RootTwo :=
  Zsqrtd.lift ⟨x, by
    rw [← sq, x_sq]
    norm_num
  ⟩

/-- The value of the first homomorphism at `a + b x`. -/
theorem toZsqrtd_apply (a b : ℤ) : toZsqrtd ((a : RootTwo) + (b : RootTwo) * x) = ⟨a, b⟩ := by
  have hx : toZsqrtd x = Zsqrtd.sqrtd := AdjoinRoot.lift_root sqrtd_relation
  rw [map_add, map_mul, hx, map_intCast, map_intCast]
  ext <;> simp

/-- The value of the second homomorphism at `a + b √2`. -/
theorem ofZsqrtd_apply (z : ℤ√2) : ofZsqrtd z = (z.re : RootTwo) + (z.im : RootTwo) * x := by
  rfl

/-- The two homomorphisms are inverse to each other. -/
theorem ofZsqrtd_toZsqrtd (z : RootTwo) : ofZsqrtd (toZsqrtd z) = z := by
  have h : ofZsqrtd.comp toZsqrtd = RingHom.id RootTwo := by
    refine AdjoinRoot.ringHom_ext (RingHom.ext_int _ _) ?_
    change ofZsqrtd (toZsqrtd x) = x
    rw [show toZsqrtd x = Zsqrtd.sqrtd from AdjoinRoot.lift_root sqrtd_relation, ofZsqrtd_apply]
    simp
  exact DFunLike.congr_fun h z

/-- Every element of `ℤ[x]/(x² - 2)` is `a + b x` for exactly one pair `(a, b)`. -/
theorem existsUnique_coordinates (z : RootTwo) :
    ∃! p : ℤ × ℤ, z = (p.1 : RootTwo) + (p.2 : RootTwo) * x := by
  refine ⟨((toZsqrtd z).re, (toZsqrtd z).im), (ofZsqrtd_toZsqrtd z).symm, ?_⟩
  rintro ⟨a, b⟩ rfl
  rw [toZsqrtd_apply]

/-- Every element of `ℤ[y]/(y² - 2y - 1)` is `c + d y` for exactly one pair `(c, d)`. -/
theorem existsUnique_coordinates_shifted (z : Shifted) :
    ∃! p : ℤ × ℤ, z = (p.1 : Shifted) + (p.2 : Shifted) * y := by
  obtain ⟨w, rfl⟩ := comparison.surjective z
  obtain ⟨⟨a, b⟩, rfl, hu⟩ := existsUnique_coordinates w
  refine ⟨(a - b, b), comparison_coordinates a b, ?_⟩
  rintro ⟨c, d⟩ h
  have h1 : comparison ((c + d : ℤ) + (d : RootTwo) * x) = (c : Shifted) + (d : Shifted) * y := by
    rw [comparison_coordinates, add_sub_cancel_right]
  have h2 := hu (c + d, d) (comparison.injective (h.trans h1.symm))
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h2
  simp

end CasCatalogue.Independent.FullExtensionTrials.Presentations
