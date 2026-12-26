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

The unit of the monoidal structure on sets with injective maps is an initial object.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory Limits MonoidalCategory

attribute [local instance] monoidalOfHasFiniteCoproducts symmetricOfHasFiniteCoproducts

/-- The unit of the monoidal structure on sets with injective maps is an initial object. -/
noncomputable def unitIsInitial : Limits.IsInitial (𝟙_ MonoSetCat.{u}) := by
  have hempty : IsEmpty (Limits.initial (Type u)) :=
    Function.isEmpty (Limits.initialIsInitial.to PEmpty)
  refine Limits.IsInitial.ofUniqueHom (fun Y => ⟨Limits.initial.to Y.obj, ?_⟩) ?_
  · exact (mono_iff_injective _).mpr fun a _ _ => (hempty.false a).elim
  · intro Y m
    apply WideSubcategory.hom_ext
    apply ConcreteCategory.hom_ext
    intro x
    exact (hempty.false x).elim

end LeanCategories.Foundation.MonoSets
