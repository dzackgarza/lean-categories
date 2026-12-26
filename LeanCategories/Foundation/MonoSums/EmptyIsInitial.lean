/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSums.Basic

@[expose] public section

/-!
# Define the disjoint union of injections and prove the coproduct counterexample

The statement `emptyIsInitial`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

def emptyIsInitial : Limits.IsInitial (of PEmpty.{u + 1}) := by
  refine Limits.IsInitial.ofUniqueHom (fun Y => ⟨TypeCat.ofHom fun x => x.elim, ?_⟩) ?_
  · exact (mono_iff_injective _).mpr fun x => x.elim
  · intro Y m
    apply WideSubcategory.hom_ext
    apply ConcreteCategory.hom_ext
    intro x
    exact x.elim

end LeanCategories.Foundation.MonoSets
