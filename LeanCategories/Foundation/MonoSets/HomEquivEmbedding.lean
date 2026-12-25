module

public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective
public import Mathlib.CategoryTheory.Core

@[expose] public section

/-!
# Define the category of sets and injective maps with its first functors

The morphisms of the category of sets with injective maps are the embeddings: a morphism and its
embedding are the same function.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The morphisms of the category of sets with injective maps are the embeddings: a morphism and its
embedding are the same function. -/
def homEquivEmbedding (X Y : MonoSetCat.{u}) : (X ⟶ Y) ≃ (X.obj ↪ Y.obj) where
  toFun := toEmbedding
  invFun e := injection e e.injective
  left_inv _ := by
    rfl
  right_inv _ := by
    rfl

end LeanCategories.Foundation.MonoSets
