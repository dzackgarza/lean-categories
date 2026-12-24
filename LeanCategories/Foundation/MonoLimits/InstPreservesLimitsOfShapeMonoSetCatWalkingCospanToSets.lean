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

The statement `instance : PreservesLimitsOfShape WalkingCospan toSets.{u}`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits

instance : PreservesLimitsOfShape WalkingCospan toSets.{u} where
  preservesLimit {K} :=
    { preserves := fun {c} hc => by
        refine (Types.isLimit_iff (toSets.mapCone c)).mpr ?_
        intro s hs
        let one : Type u := PUnit
        let scone : Cone K :=
          { pt := of one
            π :=
              { app := fun j =>
                  ⟨TypeCat.ofHom (fun _ : one => s j),
                    (mono_iff_injective _).mpr
                      (fun _ _ _ => Subsingleton.elim (α := one) _ _)⟩
                naturality := by
                  intro j j' f
                  apply WideSubcategory.hom_ext
                  apply ConcreteCategory.hom_ext
                  intro x
                  change s j' = (K.map f).hom (s j)
                  exact (hs f).symm } }
        let m : of one ⟶ c.pt := hc.lift scone
        let x : c.pt.obj := m.hom PUnit.unit
        have hfac : ∀ j, (c.π.app j).hom x = s j := by
          intro j
          have h := congrArg (fun f : of one ⟶ K.obj j => f.hom PUnit.unit) (hc.fac scone j)
          change (c.π.app j).hom x = s j at h
          exact h
        refine ⟨x, hfac, ?_⟩
        intro y hy
        let ny : of one ⟶ c.pt :=
          ⟨TypeCat.ofHom (fun _ : one => y),
            (mono_iff_injective _).mpr
              (fun _ _ _ => Subsingleton.elim (α := one) _ _)⟩
        have hny : ∀ j, ny ≫ c.π.app j = scone.π.app j := by
          intro j
          apply WideSubcategory.hom_ext
          apply ConcreteCategory.hom_ext
          intro u
          change (c.π.app j).hom y = s j
          exact hy j
        have heq := congrArg (fun f : of one ⟶ c.pt => f.hom PUnit.unit)
          (hc.uniq scone ny hny)
        change y = x at heq
        exact heq }

end LeanCategories.Foundation.MonoSets
