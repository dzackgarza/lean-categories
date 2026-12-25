module

public import LeanCategories.Foundation.MonoSets.Basic
public import LeanCategories.Foundation.MonoSets.HomInjective
public import Mathlib.CategoryTheory.Core

@[expose] public section

/-!
# Define the category of sets and injective maps with its first functors

The groupoid of sets is the core of the category of sets with injective maps: the functor to the
core is the one that `coreToMono` gives, its inverse is the inclusion into sets on isomorphisms,
and unit and counit are identities.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

/-- The groupoid of sets is the core of the category of sets with injective maps: the functor to the
core is the one that `coreToMono` gives, its inverse is the inclusion into sets on isomorphisms, and
unit and counit are identities. -/
def coreMonoEquivalence : Core (Type u) ≌ Core MonoSetCat.{u} where
  functor := Core.functorToCore coreToMono
  inverse := toSets.core
  unitIso := NatIso.ofComponents (fun _ => Iso.refl _) (by
    intros; rfl
    )
  counitIso := NatIso.ofComponents (fun _ => Iso.refl _) (by
    intros; rfl
    )
  functor_unitIso_comp _ := by
    rfl

end LeanCategories.Foundation.MonoSets
