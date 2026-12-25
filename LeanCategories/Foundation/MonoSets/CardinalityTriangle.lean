module

public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective
public import Mathlib.CategoryTheory.Core

@[expose] public section

/-!
# Define the category of sets and injective maps with its first functors

The cardinality of a set agrees with its cardinality as an object of the category of sets with
injective maps.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The cardinality of a set agrees with its cardinality as an object of the category of sets with
injective maps. -/
noncomputable def cardinalityTriangle : coreToMono ⋙ toCardinalities ≅
    LeanCategories.Foundation.cardinality ⋙ Discrete.functor id :=
  NatIso.ofComponents (fun _ => Iso.refl _) (by
    intros
    exact Subsingleton.elim _ _
    )

end LeanCategories.Foundation.MonoSets
