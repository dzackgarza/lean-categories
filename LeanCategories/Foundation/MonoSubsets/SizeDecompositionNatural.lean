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

The decomposition of the finite subsets by size commutes with injections.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The decomposition of the finite subsets by size commutes with injections. -/
theorem sizeDecomposition_natural {X Y : MonoSetCat.{u}} (f : X ⟶ Y) (p : Σ k, Set.powersetCard
    X.obj k) :
    sizeDecomposition Y.obj ⟨p.1, Set.powersetCard.map p.1 (toEmbedding f) p.2⟩ =
      (sizeDecomposition X.obj p).map (toEmbedding f) := by
  rfl

end LeanCategories.Foundation.MonoSets
