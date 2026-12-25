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

Taking the image commutes with every injection of the target.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- Taking the image commutes with every injection of the target. -/
theorem image_natural (k) {X Y : MonoSetCat.{u}} (f : X ⟶ Y) (g : Fin k ↪ X.obj) :
    Set.powersetCard.map k (toEmbedding f) (image k g) = image k (g.trans (toEmbedding f)) := by
  apply Subtype.ext
  simp [image, Set.powersetCard.ofFinEmb, Set.powersetCard.map, Finset.map_map]

end LeanCategories.Foundation.MonoSets
