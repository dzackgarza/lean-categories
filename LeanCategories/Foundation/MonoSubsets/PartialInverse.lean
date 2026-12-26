/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The functor that sends an injection to its partial inverse in the category of partial functions.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The membership criterion for the partial inverse of an embedding. -/
private theorem dagger_mem {X Y : Type u} (f : X ↪ Y) {x : X} {y : Y} :
    x ∈ dagger f y ↔ f x = y := by
  show (∃ h : ∃ x', f x' = y, h.choose = x) ↔ f x = y
  constructor
  · rintro ⟨h, rfl⟩
    exact h.choose_spec
  · intro h
    refine ⟨⟨x, h⟩, f.injective ?_⟩
    exact (Exists.choose_spec (⟨x, h⟩ : ∃ x', f x' = y)).trans h.symm

/-- The functor that sends an injection to its partial inverse in the category of partial functions.
-/
noncomputable def partialInverse : MonoSetCat.{u} ⥤ PartialFun.{u}ᵒᵖ where
  obj X := Opposite.op (PartialFun.of X.obj)
  map f := Quiver.Hom.op (dagger (toEmbedding f))
  map_id _ := by
    rename_i X
    have hstep : ∀ x : X.obj, toEmbedding (𝟙 X) x = x := fun _ => rfl
    apply Quiver.Hom.unop_ext
    show dagger (toEmbedding (𝟙 X)) = PFun.id X.obj
    apply PFun.ext
    intro y x
    rw [dagger_mem, PFun.id_apply, Part.mem_some_iff, hstep]
  map_comp _ _ := by
    rename_i f g
    apply Quiver.Hom.unop_ext
    show dagger (toEmbedding (f ≫ g)) = (dagger (toEmbedding f)).comp (dagger (toEmbedding g))
    apply PFun.ext
    intro z x
    rw [PFun.comp_apply]
    constructor
    · intro hx
      rw [dagger_mem, show (toEmbedding (f ≫ g)) x = (toEmbedding g) ((toEmbedding f) x) from rfl] at hx
      exact Part.mem_bind_iff.mpr ⟨(toEmbedding f) x, (dagger_mem _).mpr hx, (dagger_mem _).mpr rfl⟩
    · intro hx
      obtain ⟨y, hy, hxy⟩ := Part.mem_bind_iff.mp hx
      have hy' := (dagger_mem _).mp hy
      have hxy' := (dagger_mem _).mp hxy
      rw [dagger_mem, show (toEmbedding (f ≫ g)) x = (toEmbedding g) ((toEmbedding f) x) from rfl, hxy']
      exact hy'

end LeanCategories.Foundation.MonoSets
