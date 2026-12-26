module

public import LeanCategories.Foundation.MonoSums.Basic
public import Mathlib.CategoryTheory.Limits.Types.Coproducts
public import Mathlib.CategoryTheory.Monoidal.OfHasFiniteProducts
public import Mathlib.CategoryTheory.Monoidal.Widesubcategory
public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSums.DisjointUnion
public import LeanCategories.Foundation.MonoSums.MonomorphismsIsStableUnderBraiding

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The monoidal product of sets with injective maps is their disjoint union, by Mathlib's comparison
of the chosen coproduct with the sum type.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits MonoidalCategory

attribute [local instance] monoidalOfHasFiniteCoproducts symmetricOfHasFiniteCoproducts

/-- The monoidal product of sets with injective maps is their disjoint union, by Mathlib's
comparison of the chosen coproduct with the sum type. -/
noncomputable def tensorIso (X Y : MonoSetCat.{u}) : X ⊗ Y ≅ disjointUnion.obj (X, Y) :=
  WideSubcategory.isoMk (Limits.Types.binaryCoproductIso X.obj Y.obj) (by
    exact (mono_iff_injective _).mpr
      (Limits.Types.binaryCoproductIso X.obj Y.obj).toEquiv.injective
    ) (by
    exact (mono_iff_injective _).mpr
      (Limits.Types.binaryCoproductIso X.obj Y.obj).symm.toEquiv.injective
    )

end LeanCategories.Foundation.MonoSets
