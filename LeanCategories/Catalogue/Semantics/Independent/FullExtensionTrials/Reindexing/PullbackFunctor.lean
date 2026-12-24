/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Reindexing.CoverIsomorphisms

@[expose] public section

/-!
# The pullback functor of double covers

A map of sets `f : B' → B` gives a functor `f*` from the double covers of `B` to those of `B'`. The
functor takes the chosen pullback of an object, and it sends a morphism `m` to `(b', e) ↦ (b', m
e)`. For the identity there is the natural isomorphism `(b, e) ↦ e`, and for a composite the natural
isomorphism `(b'', e) ↦ (b'', (f b'', e))`.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.Reindexing

namespace DoubleCover

/-- The functor `f*` of a map `f : B' → B`. -/
def pullbackFunctor {B B' : Type u} (f : B' → B) : DoubleCover B ⥤ DoubleCover B' where
  obj E := E.pullback f
  map {E F} m := ⟨fun p => ⟨(p.val.1, m.toFun p.val.2), by
      exact p.property.trans (m.proj_toFun p.val.2).symm
    ⟩, fun _ => rfl, by
      intro p
      exact Subtype.ext (Prod.ext rfl (m.toFun_swap p.val.2))
    ⟩
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The morphism `(b, e) ↦ e` from the pullback along the identity. -/
def pullbackIdHom {B : Type u} (E : DoubleCover B) : (pullbackFunctor (id : B → B)).obj E ⟶ E :=
  ⟨fun p => p.val.2, fun p => p.property.symm, fun _ => rfl⟩

/-- The morphism `(b'', e) ↦ (b'', (f b'', e))` from the pullback along `g ∘ f`. -/
def pullbackCompHom {B B' B'' : Type u} (g : B' → B) (f : B'' → B') (E : DoubleCover B) :
    (pullbackFunctor (g ∘ f)).obj E ⟶ (pullbackFunctor f).obj ((pullbackFunctor g).obj E) :=
  ⟨fun p => ⟨(p.val.1, ⟨(f p.val.1, p.val.2), p.property⟩), rfl⟩, fun _ => rfl, fun _ => rfl⟩

/-- The natural isomorphism of the pullback functor of the identity with the identity. -/
noncomputable def pullbackId (B : Type u) :
    pullbackFunctor (id : B → B) ≅ 𝟭 (DoubleCover B) :=
  NatIso.ofComponents (fun E => Groupoid.isoEquivHom _ _ |>.symm (pullbackIdHom E)) (by
    intros
    rfl
  )

/-- The natural isomorphism of the pullback functor of `g ∘ f` with the composite of the pullback
functor of `g` and the pullback functor of `f`. -/
noncomputable def pullbackComp {B B' B'' : Type u} (g : B' → B) (f : B'' → B') :
    pullbackFunctor (g ∘ f) ≅ pullbackFunctor g ⋙ pullbackFunctor f :=
  NatIso.ofComponents (fun E => Groupoid.isoEquivHom _ _ |>.symm (pullbackCompHom g f E)) (by
    intros
    rfl
  )

/-- The component of the first isomorphism is `(b, e) ↦ e`. -/
theorem pullbackId_hom_app {B : Type u} (E : DoubleCover B) :
    (pullbackId B).hom.app E = pullbackIdHom E := by
  rfl

/-- The component of the second isomorphism is `(b'', e) ↦ (b'', (f b'', e))`. -/
theorem pullbackComp_hom_app {B B' B'' : Type u} (g : B' → B) (f : B'' → B') (E : DoubleCover B) :
    (pullbackComp g f).hom.app E = pullbackCompHom g f E := by
  rfl

end DoubleCover

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
