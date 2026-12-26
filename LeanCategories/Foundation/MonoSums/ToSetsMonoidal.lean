module

public import LeanCategories.Foundation.MonoSums.Basic
public import Mathlib.CategoryTheory.Limits.Types.Coproducts
public import Mathlib.CategoryTheory.Monoidal.OfHasFiniteProducts
public import Mathlib.CategoryTheory.Monoidal.Widesubcategory
public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSums.MonomorphismsIsStableUnderBraiding

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The inclusion of sets with injective maps into sets is strong monoidal for the disjoint union, and
its comparison maps are identities.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits MonoidalCategory

attribute [local instance] monoidalOfHasFiniteCoproducts symmetricOfHasFiniteCoproducts

/-- The inclusion of sets with injective maps into sets is strong monoidal for the disjoint union,
and its comparison maps are identities. -/
@[instance_reducible]
noncomputable def toSetsMonoidal : toSets.{u}.Monoidal :=
  Functor.CoreMonoidal.toMonoidal
    { εIso := Iso.refl _
      μIso := fun _ _ => Iso.refl _
      μIso_hom_natural_left := by
        intros; simp
      μIso_hom_natural_right := by
        intros; simp
      associativity := by
        intros; simp
      left_unitality := by
        intros; simp
      right_unitality := by
        intros; simp
    }

end LeanCategories.Foundation.MonoSets
