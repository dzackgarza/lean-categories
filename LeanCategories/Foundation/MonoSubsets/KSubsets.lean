/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSubsets.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective
public import LeanCategories.Foundation.MonoSubsets.MapInjective

@[expose] public section

/-!
# Subsets of fixed size, partial inverses and counts of injections

The functor that sends a set to its subsets with `k` elements. No set is assumed finite.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The functor that sends a set to its subsets with `k` elements. No set is assumed finite. -/
def kSubsets (k : ℕ) : MonoSetCat.{u} ⥤ MonoSetCat.{u} where
  obj X := of (Set.powersetCard X.obj k)
  map f := injection (Set.powersetCard.map k (toEmbedding f)) (map_injective k f)
  map_id _ := by
    apply WideSubcategory.hom_ext
    apply TypeCat.homEquiv.injective
    funext s
    apply Subtype.ext
    exact Finset.map_refl
  map_comp _ _ := by
    rename_i f g
    apply WideSubcategory.hom_ext
    apply TypeCat.homEquiv.injective
    funext s
    apply Subtype.ext
    simpa [Set.powersetCard.map, toEmbedding, injection, Function.Embedding.trans,
      Function.comp_def, CategoryTheory.hom_comp] using
        (Finset.map_map (toEmbedding f) (toEmbedding g) s.val).symm

end LeanCategories.Foundation.MonoSets
