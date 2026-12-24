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

The statement `instance : PreservesFilteredColimits toSets.{u}`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits

instance : PreservesFilteredColimits toSets.{u} := by
  refine ⟨fun J _ _ => ⟨fun {K} => ?_⟩⟩
  let t : Cocone K :=
    { pt := of (colimit (K ⋙ toSets))
      ι :=
        { app := fun j =>
            ⟨colimit.ι (K ⋙ toSets) j, (mono_iff_injective _).mpr (by
              intro x y h
              obtain ⟨k, f, hf⟩ :=
                (Types.FilteredColimit.isColimit_eq_iff'
                  (colimit.isColimit (K ⋙ toSets)) x y).mp h
              exact (mono_iff_injective (K.map f).hom).mp (K.map f).property hf)⟩
          naturality := fun j k f =>
            WideSubcategory.hom_ext _ (colimit.w (K ⋙ toSets) f) } }
  have ht : IsColimit t :=
    { desc := fun s =>
        ⟨colimit.desc (K ⋙ toSets) (toSets.mapCocone s),
          (mono_iff_injective _).mpr (by
            intro x y h
            obtain ⟨j, x', y', hx, hy⟩ :=
              Types.FilteredColimit.jointly_surjective_of_isColimit₂
                (colimit.isColimit (K ⋙ toSets)) x y
            rw [← hx, ← hy] at h
            have hx' := ConcreteCategory.congr_hom
              (colimit.ι_desc (toSets.mapCocone s) j) x'
            have hy' := ConcreteCategory.congr_hom
              (colimit.ι_desc (toSets.mapCocone s) j) y'
            have e := (mono_iff_injective (s.ι.app j).hom).mp (s.ι.app j).property
              (hx'.symm.trans (h.trans hy'))
            rw [← e] at hy
            exact hx.symm.trans hy)⟩
      fac := fun s j =>
        WideSubcategory.hom_ext _ (colimit.ι_desc (toSets.mapCocone s) j)
      uniq := fun s m hm => by
        apply WideSubcategory.hom_ext
        apply (colimit.isColimit (K ⋙ toSets)).uniq (toSets.mapCocone s) m.hom
        intro j
        exact congrArg (fun f => f.hom) (hm j) }
  exact preservesColimit_of_preserves_colimit_cocone ht (by
    change IsColimit (colimit.cocone (K ⋙ toSets))
    exact colimit.isColimit _)

end LeanCategories.Foundation.MonoSets
