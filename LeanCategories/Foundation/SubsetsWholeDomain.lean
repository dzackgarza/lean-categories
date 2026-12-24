/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.Subsets

@[expose] public section

/-!
# The whole subset and the domain of a subset

`wholeSubset` sends a set `X` to the subset `X ⊆ X`, `subsetCarrier` sends a subset `A ⊆ X` to
`A`. The composite `X ↦ (X ⊆ X) ↦ X` is the identity of the category of sets. The other composite
sends `A ⊆ X` to `A ⊆ A` and forgets the ambient set, so it is not isomorphic to the identity.
-/

open CategoryTheory

namespace LeanCategories.Foundation

universe u

/-- The domain of the whole subset of `X` is `X`, naturally, with the identities as components. -/
def wholeSubsetCompCarrier : wholeSubset.{u} ⋙ subsetCarrier.{u} ≅ 𝟭 (Type u) :=
  NatIso.ofComponents (fun X => Iso.refl X) (by
    intro X Y f
    rfl
    )

/-- The comparison is the identity at every set. -/
theorem wholeSubsetCompCarrier_hom_app (X : Type u) :
    wholeSubsetCompCarrier.hom.app X = 𝟙 X := by
  rfl

/-- The subset `∅ ⊆ {0}` in the universe `u`. -/
def emptySubsetOfPoint : Subsets.{u} :=
  ⟨Arrow.mk (TypeCat.ofHom (PEmpty.elim : PEmpty.{u + 1} → PUnit.{u + 1})), by
    exact (mono_iff_injective _).2 fun x => x.elim
    ⟩

/-- `A ⊆ X ↦ A ⊆ A` does not fix `∅ ⊆ {0}` up to isomorphism: the ambient set becomes empty. -/
theorem isEmpty_whole_carrier_emptySubsetOfPoint :
    IsEmpty ((subsetCarrier.{u} ⋙ wholeSubset.{u}).obj emptySubsetOfPoint ≅
      emptySubsetOfPoint) := by
  refine ⟨fun e => ?_⟩
  exact PEmpty.elim (((isMonoArrow (Type u)).ι ⋙ Arrow.rightFunc).map e.inv PUnit.unit)

/-- The composite `A ⊆ X ↦ A ⊆ A` is not isomorphic to the identity of the category of subsets. -/
theorem isEmpty_carrier_comp_whole_iso_id :
    IsEmpty (subsetCarrier.{u} ⋙ wholeSubset.{u} ≅ 𝟭 Subsets.{u}) := by
  exact ⟨fun e => isEmpty_whole_carrier_emptySubsetOfPoint.false (e.app emptySubsetOfPoint)⟩

end LeanCategories.Foundation
