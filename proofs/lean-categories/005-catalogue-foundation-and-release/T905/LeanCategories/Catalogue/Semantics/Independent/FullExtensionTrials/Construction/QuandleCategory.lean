/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Quandle
public import Mathlib.CategoryTheory.Types.Basic

@[expose] public section

/-!
# The category of quandles and its functor to sets

The objects are the quandles and the morphisms are the maps with `f (x ◃ y) = f x ◃ f y`. The
functor `underlying` to sets forgets the operation. It is faithful, and it reflects isomorphisms.
-/

universe u

open CategoryTheory Quandles

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

/-- A quandle with its underlying set. -/
structure QuandleCat : Type (u + 1) where
  /-- The underlying set. -/
  carrier : Type u
  /-- The operations. -/
  [str : Quandle carrier]

attribute [instance] QuandleCat.str

namespace QuandleCat

/-- A morphism of quandles. -/
@[ext]
structure Hom (Q R : QuandleCat.{u}) where
  /-- The map with `f (x ◃ y) = f x ◃ f y`. -/
  hom : Q.carrier →◃ R.carrier

instance : Category.{u} QuandleCat.{u} where
  Hom := Hom
  id Q := ⟨ShelfHom.id Q.carrier⟩
  comp f g := ⟨g.hom.comp f.hom⟩

/-- The functor to sets that forgets the operation. -/
def underlying : QuandleCat.{u} ⥤ Type u where
  obj Q := Q.carrier
  map f := ↾(f.hom : _ → _)
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- A morphism of quandles is determined by its map of sets. -/
theorem underlying_faithful : underlying.{u}.Faithful := by
  constructor
  intro Q R f g h
  apply Hom.ext
  apply DFunLike.ext
  intro x
  exact ConcreteCategory.congr_hom h x

/-- The inverse map of a bijective morphism is a morphism. -/
def isoOfBijective {Q R : QuandleCat.{u}} (f : Q ⟶ R) (e : Q.carrier ≃ R.carrier)
    (he : ∀ x, f.hom x = e x) : Q ≅ R where
  hom := f
  inv := ⟨⟨e.symm, by
    intro x y
    apply e.injective
    rw [e.apply_symm_apply, ← he, ShelfHom.map_act, he, he, e.apply_symm_apply,
      e.apply_symm_apply]
  ⟩⟩
  hom_inv_id := by
    apply Hom.ext
    apply DFunLike.ext
    intro x
    change e.symm (f.hom x) = x
    rw [he, e.symm_apply_apply]
  inv_hom_id := by
    apply Hom.ext
    apply DFunLike.ext
    intro x
    change f.hom (e.symm x) = x
    rw [he, e.apply_symm_apply]

/-- If the underlying map of a morphism is bijective, the morphism is an
isomorphism. -/
theorem underlying_reflectsIsomorphisms : underlying.{u}.ReflectsIsomorphisms := by
  constructor
  intro Q R f h
  have : IsIso (underlying.map f) := h
  exact (isoOfBijective f (asIso (underlying.map f)).toEquiv fun _ => rfl).isIso_hom

end QuandleCat

end CasCatalogue.Independent.FullExtensionTrials.Construction
