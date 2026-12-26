/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSums.Basic

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The statement `amalgam_not_pushout`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

theorem amalgam_not_pushout : ¬ ∀ {X Y Z P : MonoSetCat.{0}} {f : Z ⟶ X} {g : Z ⟶ Y} {i : X ⟶ P} {j
    : Y ⟶ P},
    IsPushout f.hom g.hom i.hom j.hom → IsPushout f g i j := by
  intro H
  let f : of (PEmpty.{1}) ⟶ of (Fin 1) :=
    ⟨Limits.Types.isInitialPEmpty.to (Fin 1),
      (mono_iff_injective _).mpr (fun x => x.elim)⟩
  let g : of (PEmpty.{1}) ⟶ of (Fin 1) :=
    ⟨Limits.Types.isInitialPEmpty.to (Fin 1),
      (mono_iff_injective _).mpr (fun x => x.elim)⟩
  let i : of (Fin 1) ⟶ of (Fin 1 ⊕ Fin 1) :=
    injection Sum.inl Sum.inl_injective
  let j : of (Fin 1) ⟶ of (Fin 1 ⊕ Fin 1) :=
    injection Sum.inr Sum.inr_injective
  have hType : IsPushout f.hom g.hom i.hom j.hom := by
    simpa [f, g, i, j, injection] using
      (IsPushout.of_is_coproduct'
        (Limits.Types.binaryCoproductColimit (Fin 1) (Fin 1))
        (Limits.Types.isInitialPEmpty.{0}))
  have hMono : IsPushout f g i j := H hType
  have hw : f ≫ 𝟙 (of (Fin 1)) = g ≫ 𝟙 (of (Fin 1)) := by
    apply WideSubcategory.hom_ext
    apply ConcreteCategory.hom_ext
    intro x
    exact x.elim
  obtain ⟨d, hi, hj⟩ := hMono.exists_desc (𝟙 (of (Fin 1))) (𝟙 (of (Fin 1))) hw
  have hi0 := congrArg (fun k : of (Fin 1) ⟶ of (Fin 1) => k.hom 0) hi
  have hj0 := congrArg (fun k : of (Fin 1) ⟶ of (Fin 1) => k.hom 0) hj
  have hd : Function.Injective d.hom := (mono_iff_injective d.hom).mp d.property
  have hi0' : d.hom (Sum.inl (0 : Fin 1)) = 0 := by
    simpa [i, injection, CategoryTheory.comp_apply] using hi0
  have hj0' : d.hom (Sum.inr (0 : Fin 1)) = 0 := by
    simpa [j, injection, CategoryTheory.comp_apply] using hj0
  have heq : (Sum.inl (0 : Fin 1) : Fin 1 ⊕ Fin 1) = Sum.inr (0 : Fin 1) :=
    hd (hi0'.trans hj0'.symm)
  exact Sum.inl_ne_inr heq

end LeanCategories.Foundation.MonoSets
