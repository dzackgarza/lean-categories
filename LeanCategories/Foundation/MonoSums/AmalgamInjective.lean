/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSums.Basic

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The statement `amalgam_injective`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

theorem amalgam_injective {X Y Z P : Type u} {f : Z ⟶ X} {g : Z ⟶ Y} {i : X ⟶ P} {j : Y ⟶ P}
    (H : IsPushout f g i j) (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective i ∧ Function.Injective j := by
  classical
  -- If a cocone into `W` has an injective left leg `a`, the left leg of the pushout square is
  -- injective: the descended map composed with it is `a`.
  have leg (X' Y' P' W : Type u) (f' : Z ⟶ X') (g' : Z ⟶ Y') (i' : X' ⟶ P') (j' : Y' ⟶ P')
      (H' : IsPushout f' g' i' j') (a : X' → W) (b : Y' → W) (hab : ∀ z, a (f' z) = b (g' z))
      (ha : Function.Injective a) : Function.Injective i' := by
    intro x x' hxx
    have hw : f' ≫ TypeCat.ofHom a = g' ≫ TypeCat.ofHom b := CategoryTheory.ConcreteCategory.hom_ext _ _ hab
    have h1 : i' ≫ H'.desc (TypeCat.ofHom a) (TypeCat.ofHom b) hw = TypeCat.ofHom a :=
      H'.inl_desc _ _ hw
    have hd : (H'.desc (TypeCat.ofHom a) (TypeCat.ofHom b) hw) ((i' : X' → P') x) =
        (H'.desc (TypeCat.ofHom a) (TypeCat.ofHom b) hw) ((i' : X' → P') x') := congrArg _ hxx
    rw [← CategoryTheory.comp_apply i' (H'.desc _ _ hw) x,
      ← CategoryTheory.comp_apply i' (H'.desc _ _ hw) x', h1] at hd
    exact ha hd
  -- For the left leg, extend `Sum.inl ∘ f` along `g`, sending the range of `g` in `Y` to the range
  -- of `f` in `X ⊕ Y` and every other `y` to `Sum.inr y`; for the right leg, extend `Sum.inr ∘ g`
  -- along `f`, sending the range of `f` in `X` to the range of `g` in `X ⊕ Y` and every other
  -- `x` to `Sum.inl x`.
  refine ⟨?_, ?_⟩
  · refine leg X Y P (X ⊕ Y) f g i j H Sum.inl
      (Function.extend (g : Z → Y) (fun z => Sum.inl ((f : Z → X) z)) Sum.inr) ?_ Sum.inl_injective
    exact fun z =>
      (Function.Injective.extend_apply hg (fun z => Sum.inl ((f : Z → X) z)) Sum.inr z).symm
  · refine leg Y X P (X ⊕ Y) g f j i H.flip Sum.inr
      (Function.extend (f : Z → X) (fun z => Sum.inr ((g : Z → Y) z)) Sum.inl) ?_ Sum.inr_injective
    exact fun z =>
      (Function.Injective.extend_apply hf (fun z => Sum.inr ((g : Z → Y) z)) Sum.inl z).symm

end LeanCategories.Foundation.MonoSets
