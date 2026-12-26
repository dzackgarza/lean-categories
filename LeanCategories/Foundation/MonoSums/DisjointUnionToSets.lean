module

public import LeanCategories.Foundation.MonoSums.Basic
public import Mathlib.CategoryTheory.Limits.Types.Coproducts
public import Mathlib.CategoryTheory.Monoidal.OfHasFiniteProducts
public import Mathlib.CategoryTheory.Monoidal.Widesubcategory
public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSums.DisjointUnion

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The disjoint union of sets with injective maps goes to the disjoint union of sets, by the identity
function at every pair.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits MonoidalCategory

/-- The disjoint union of sets with injective maps goes to the disjoint union of sets, by the
identity function at every pair. -/
def disjointUnionToSets : disjointUnion ⋙ toSets ≅ (toSets.prod toSets) ⋙ setsDisjointUnion :=
  NatIso.ofComponents (fun _ => Iso.refl _) (by
    intros
    rfl
    )

end LeanCategories.Foundation.MonoSets
