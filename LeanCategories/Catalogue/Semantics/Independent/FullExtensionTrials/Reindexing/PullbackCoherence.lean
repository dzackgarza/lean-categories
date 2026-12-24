/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Reindexing.PullbackFunctor

@[expose] public section

/-!
# The coherence laws of the pullback of double covers

The isomorphisms for the identity and for composites satisfy the two triangle equations, one for
each side on which the identity stands, and the equation for three composable maps.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.Reindexing

namespace DoubleCover

/-- The triangle equation for `f ∘ id`: the composite of `(f ∘ id)* E → id* f* E → f* E` is the
identity. -/
theorem pullbackComp_id_right {B B' : Type u} (f : B' → B) (E : DoubleCover B) :
    pullbackCompHom f id E ≫ pullbackIdHom ((pullbackFunctor f).obj E) =
      𝟙 ((pullbackFunctor f).obj E) := by
  rfl

/-- The triangle equation for `id ∘ f`: the composite of `(id ∘ f)* E → f* id* E → f* E` is the
identity. -/
theorem pullbackComp_id_left {B B' : Type u} (f : B' → B) (E : DoubleCover B) :
    pullbackCompHom id f E ≫ (pullbackFunctor f).map (pullbackIdHom E) =
      𝟙 ((pullbackFunctor f).obj E) := by
  rfl

/-- The equation for three maps: the two composites from `(h ∘ g ∘ f)* E` to `f* g* h* E` are
equal. -/
theorem pullbackComp_assoc {B₀ B₁ B₂ B₃ : Type u} (h : B₁ → B₀) (g : B₂ → B₁) (f : B₃ → B₂)
    (E : DoubleCover B₀) :
    pullbackCompHom (h ∘ g) f E ≫ (pullbackFunctor f).map (pullbackCompHom h g E) =
      pullbackCompHom h (g ∘ f) E ≫ pullbackCompHom g f ((pullbackFunctor h).obj E) := by
  rfl

end DoubleCover

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
