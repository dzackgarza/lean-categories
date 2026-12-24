/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.CategoryTheory.Types.Basic
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Set.Card
public import Mathlib.SetTheory.Cardinal.Finite

@[expose] public section

/-!
# The image factorization of a map of sets

A map `f : X → Y` is the composite of the surjection `X → f(X)` and the inclusion `f(X) → Y`. The
first is an epimorphism and the second a monomorphism of sets.
-/

open CategoryTheory

namespace LeanCategories.Foundation

universe u

variable {X Y : Type u} (f : X ⟶ Y)

/-- The image of a map of sets. -/
def ImageSet : Type u := Set.range f

/-- The map to the image. -/
def toImage : X ⟶ ImageSet f := TypeCat.ofHom fun x => ⟨f x, x, rfl⟩

/-- The inclusion of the image. -/
def imageInclusion : ImageSet f ⟶ Y := TypeCat.ofHom fun y => y.val

/-- The map is the composite of the map to its image and the inclusion. -/
theorem toImage_comp_imageInclusion : toImage f ≫ imageInclusion f = f := by
  rfl

/-- The map to the image is an epimorphism. -/
instance toImage_epi : Epi (toImage f) := by
  refine (epi_iff_surjective _).2 ?_
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

/-- The inclusion of the image is a monomorphism. -/
instance imageInclusion_mono : Mono (imageInclusion f) := by
  exact (mono_iff_injective _).2 Subtype.val_injective

/-- The set of values of the inclusion of the image is the image of the whole set. -/
theorem range_imageInclusion : Set.range (imageInclusion f) = f '' Set.univ := by
  rw [Set.image_univ]
  exact Subtype.range_val

/-- The image of the empty set is empty. -/
theorem imageSet_isEmpty [IsEmpty X] : IsEmpty (ImageSet f) := by
  exact ⟨fun y => isEmptyElim y.property.choose⟩

/-- The map of `{0, 1, 2}` to itself with values 0, 0, 1. -/
def twoValues : Fin 3 ⟶ Fin 3 := TypeCat.ofHom ![0, 0, 1]

/-- The image of the map with values 0, 0, 1 has two elements. -/
theorem card_imageSet_twoValues : Nat.card (ImageSet twoValues) = 2 := by
  have h : (Set.range twoValues : Set (Fin 3)) = {0, 1} := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      obtain rfl | rfl | rfl : x = 0 ∨ x = 1 ∨ x = 2 := by
        revert x; decide
      · exact Or.inl rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
    · rintro (rfl | rfl)
      · exact ⟨(0 : Fin 3), rfl⟩
      · exact ⟨(2 : Fin 3), rfl⟩
  change Nat.card (Set.range twoValues : Set (Fin 3)) = 2
  rw [h, Nat.card_coe_set_eq, Set.ncard_pair (by decide)]

end LeanCategories.Foundation
