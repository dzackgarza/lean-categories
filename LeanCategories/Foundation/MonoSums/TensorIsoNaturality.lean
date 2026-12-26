module

public import LeanCategories.Foundation.MonoSums.Basic
public import Mathlib.CategoryTheory.Limits.Types.Coproducts
public import Mathlib.CategoryTheory.Monoidal.OfHasFiniteProducts
public import Mathlib.CategoryTheory.Monoidal.Widesubcategory
public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSums.DisjointUnion
public import LeanCategories.Foundation.MonoSums.MonomorphismsIsStableUnderBraiding
public import LeanCategories.Foundation.MonoSums.TensorIso

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The comparison of the monoidal product with the disjoint union is natural in both sets.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits MonoidalCategory

attribute [local instance] monoidalOfHasFiniteCoproducts symmetricOfHasFiniteCoproducts

/-- The comparison of the monoidal product with the disjoint union is natural in both sets. -/
theorem tensorIso_naturality {X X' Y Y' : MonoSetCat.{u}} (f : X ⟶ X') (g : Y ⟶ Y') :
    (f ⊗ₘ g) ≫ (tensorIso X' Y').hom =
      (tensorIso X Y).hom ≫ disjointUnion.map (Prod.mkHom f g) := by
  ext1
  change Limits.coprod.map f.hom g.hom ≫
      (Limits.Types.binaryCoproductIso X'.obj Y'.obj).hom =
    (Limits.Types.binaryCoproductIso X.obj Y.obj).hom ≫
      TypeCat.ofHom (Sum.map f.hom g.hom)
  apply Limits.coprod.hom_ext <;> ext x <;> simp

end LeanCategories.Foundation.MonoSets
