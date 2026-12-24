/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Presentations.Coordinates
public import Mathlib.GroupTheory.Index

@[expose] public section

/-!
# The image of the directed comparison

The homomorphism `ℤ[u]/(u² - 8) → ℤ[x]/(x² - 2)`, `u ↦ 2x`, is injective. Its image is the set of
the `a + b x` with `b` even. The image has the index 2, and `x` does not lie in it.
-/

open Polynomial

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- Every element of `ℤ[u]/(u² - 8)` is `a + b u` for a pair of integers `(a, b)`. -/
theorem exists_coordinates_rootEight (w : RootEight) :
    ∃ a b : ℤ, w = (a : RootEight) + (b : RootEight) * u := by
  have hu : u ^ 2 = 8 := by
    have h := AdjoinRoot.eval₂_root (X ^ 2 - 8 : ℤ[X])
    simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_ofNat] at h
    simpa [u, sub_eq_zero] using h
  have h8 : (X ^ 2 - 8 : ℤ[X]).eval₂ (algebraMap ℤ (ℤ√8)) Zsqrtd.sqrtd = 0 := by
    simp only [eval₂_sub, eval₂_pow, eval₂_X, eval₂_ofNat]
    decide
  let f : RootEight →+* ℤ√8 := AdjoinRoot.lift _ _ h8
  let g : ℤ√8 →+* RootEight := Zsqrtd.lift ⟨u, by rw [← sq, hu]; norm_num⟩
  have h : g.comp f = RingHom.id RootEight := by
    refine AdjoinRoot.ringHom_ext (RingHom.ext_int _ _) ?_
    change g (f u) = u
    rw [show f u = Zsqrtd.sqrtd from AdjoinRoot.lift_root h8]
    simp [g]
  exact ⟨(f w).re, (f w).im, (DFunLike.congr_fun h w).symm⟩

/-- The value at `a + b u` is `a + 2 b x`. -/
theorem directed_apply (a b : ℤ) :
    directed ((a : RootEight) + (b : RootEight) * u) =
      (a : RootTwo) + ((2 * b : ℤ) : RootTwo) * x := by
  rw [map_add, map_mul, directed_u, map_intCast, map_intCast]
  push_cast
  ring

/-- The directed comparison is injective. -/
theorem directed_injective : Function.Injective directed := by
  intro v w h
  obtain ⟨a, b, rfl⟩ := exists_coordinates_rootEight v
  obtain ⟨c, d, rfl⟩ := exists_coordinates_rootEight w
  rw [directed_apply, directed_apply] at h
  have h1 := congrArg toZsqrtd h
  rw [toZsqrtd_apply, toZsqrtd_apply] at h1
  have h2 : a = c := congrArg Zsqrtd.re h1
  have h3 : 2 * b = 2 * d := congrArg Zsqrtd.im h1
  have h4 : b = d := by omega
  rw [h2, h4]

/-- The element `a + b x` lies in the image if and only if `b` is even. -/
theorem mem_range_directed_iff (a b : ℤ) :
    (a : RootTwo) + (b : RootTwo) * x ∈ directed.range ↔ 2 ∣ b := by
  constructor
  · rintro ⟨w, h⟩
    obtain ⟨c, d, rfl⟩ := exists_coordinates_rootEight w
    rw [directed_apply] at h
    have h1 := congrArg toZsqrtd h
    rw [toZsqrtd_apply, toZsqrtd_apply] at h1
    exact ⟨d, (congrArg Zsqrtd.im h1).symm⟩
  · rintro ⟨c, rfl⟩
    exact ⟨_, directed_apply a c⟩

/-- The element `x` does not lie in the image. -/
theorem x_notMem_range_directed : x ∉ directed.range := by
  have h := mem_range_directed_iff 0 1
  simp only [Int.cast_zero, Int.cast_one, one_mul, zero_add] at h
  rw [h]
  decide

/-- The image has the index 2 in the additive group of `ℤ[x]/(x² - 2)`. -/
theorem index_range_directed : directed.range.toAddSubgroup.index = 2 := by
  rw [AddSubgroup.index_eq_two_iff]
  refine ⟨x, fun z => ?_⟩
  obtain ⟨⟨a, b⟩, rfl, -⟩ := existsUnique_coordinates z
  have h1 := mem_range_directed_iff a b
  have h2 := mem_range_directed_iff a (b + 1)
  have e : (a : RootTwo) + (b : RootTwo) * x + x = a + ((b + 1 : ℤ) : RootTwo) * x := by
    push_cast
    ring
  change Xor (_ ∈ directed.range) (_ ∈ directed.range)
  dsimp only
  rw [e, h1, h2]
  unfold Xor
  omega

end CasCatalogue.Independent.FullExtensionTrials.Presentations
