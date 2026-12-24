/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Limits.Preserves.Filtered
public import Mathlib.CategoryTheory.Limits.Shapes.Pullback.Cospan
public import Mathlib.CategoryTheory.Limits.Shapes.Equalizers
public import Mathlib.CategoryTheory.Limits.Types.Pullbacks
public import Mathlib.CategoryTheory.Limits.Types.Equalizers
public import Mathlib.CategoryTheory.Limits.Types.Filtered
public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Prove which limits and colimits the functor to sets preserves

The statement `instance : PreservesLimitsOfShape WalkingParallelPair toSets.{u}`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits

instance : PreservesLimitsOfShape WalkingParallelPair toSets.{u} := by
  constructor
  have h : ∀ {X Y : MonoSetCat.{u}} (f g : X ⟶ Y),
      PreservesLimit (parallelPair f g) toSets.{u} := by
    intro X Y f g
    let E : Type u := {x : X.obj // f.hom x = g.hom x}
    let ι : of E ⟶ X :=
      ⟨TypeCat.ofHom Subtype.val, (mono_iff_injective _).mpr Subtype.val_injective⟩
    have w : ι ≫ f = ι ≫ g := by
      apply WideSubcategory.hom_ext
      ext x
      exact x.property
    let t : Fork f g := Fork.ofι ι w
    have ht : IsLimit t := by
      apply Fork.IsLimit.mk' t
      intro s
      let s' : Fork (toSets.map f) (toSets.map g) :=
        Fork.ofι s.ι.hom (congrArg (fun k : s.pt ⟶ Y => k.hom) s.condition)
      let e : Fork (toSets.map f) (toSets.map g) :=
        (Types.equalizerLimit (g := toSets.map f) (h := toSets.map g)).cone
      have he : IsLimit e :=
        (Types.equalizerLimit (g := toSets.map f) (h := toSets.map g)).isLimit
      let l : s'.pt ⟶ e.pt := he.lift s'
      have hfac : l ≫ e.ι = s.ι.hom := he.fac s' WalkingParallelPair.zero
      have hl : Function.Injective l := by
        intro x y hxy
        apply (mono_iff_injective _).mp s.ι.property
        exact (ConcreteCategory.congr_hom hfac x).symm.trans
          ((congrArg e.ι hxy).trans (ConcreteCategory.congr_hom hfac y))
      let l' : s.pt ⟶ t.pt := ⟨l, (mono_iff_injective l).mpr hl⟩
      refine ⟨l', ?_, ?_⟩
      · apply WideSubcategory.hom_ext
        change l ≫ e.ι = s.ι.hom
        exact hfac
      · intro m hm
        apply WideSubcategory.hom_ext
        apply Fork.IsLimit.hom_ext he
        change m.hom ≫ e.ι = l ≫ e.ι
        have hm' : m.hom ≫ e.ι = s.ι.hom := by
          exact congrArg InducedWideCategory.Hom.hom hm
        exact hm'.trans hfac.symm
    have hmap :
        IsLimit (toSets.mapCone (Fork.ofι ι w)) ≃
          IsLimit (Fork.ofι (toSets.map ι)
            (by simp only [← toSets.map_comp, w]) : Fork (toSets.map f) (toSets.map g)) :=
      (IsLimit.postcomposeHomEquiv (diagramIsoParallelPair _) _).symm.trans
        (IsLimit.equivIsoLimit (Fork.ext (Iso.refl _) (by
          simp only [Iso.refl_hom, Category.id_comp]
          change toSets.map ι = toSets.map ι ≫ eqToHom (by rfl)
          simp only [eqToHom_refl, Category.comp_id])))
    apply preservesLimit_of_preserves_limit_cone ht
    change IsLimit (toSets.mapCone (Fork.ofι ι w))
    refine hmap.symm ?_
    exact (Types.equalizerLimit (g := toSets.map f) (h := toSets.map g)).isLimit
  intro K
  let _ : PreservesLimit
      (parallelPair (K.map WalkingParallelPairHom.left) (K.map WalkingParallelPairHom.right))
      toSets.{u} :=
    h (K.map WalkingParallelPairHom.left) (K.map WalkingParallelPairHom.right)
  exact preservesLimit_of_iso_diagram toSets.{u} (diagramIsoParallelPair K).symm

end LeanCategories.Foundation.MonoSets
