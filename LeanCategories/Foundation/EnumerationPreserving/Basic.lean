module

public import LeanCategories.Foundation.RankedSet.Basic
public import LeanCategories.Foundation.RankedSet.RankedSetRealizedIndexOf
public import LeanCategories.Foundation.RankedSet.RankedSetIndexOfNth
public import LeanCategories.Foundation.RankedSet.RankedSetMapNth
public import LeanCategories.Foundation.RankedSet.RankedSetIndexOfInjective
public import Mathlib.CategoryTheory.ObjectProperty.FullSubcategory

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- An enumerated set, as an object of the category whose maps preserve positions. -/
structure EPSet where
  ranked : RankedSet

/-- A map that preserves positions. -/
structure EPHom (X Y : EPSet) where
  toFun : X.ranked.carrier → Y.ranked.carrier
  indexOf_toFun : ∀ x, Y.ranked.indexOf (toFun x) = X.ranked.indexOf x

instance : Category EPSet where
  Hom X Y := EPHom X Y
  id X := ⟨id, fun _ => rfl⟩
  comp f g := ⟨g.toFun ∘ f.toFun, fun x => (g.indexOf_toFun _).trans (f.indexOf_toFun x)⟩

/-- The set of positions. A map sends each position to itself. -/
def EPSet.positions : EPSet ⥤ Type where
  obj X := {k // X.ranked.realized k}
  map {X Y} f := TypeCat.ofHom fun k => ⟨k.val, by
    have := RankedSet.realized_indexOf Y.ranked (f.toFun (X.ranked.nth k.val k.property))
    rwa [f.indexOf_toFun, RankedSet.indexOf_nth] at this⟩

/-- The set of elements. -/
def EPSet.carrier : EPSet ⥤ Type where
  obj X := X.ranked.carrier
  map f := TypeCat.ofHom f.toFun

/-- The element at a position, as a natural isomorphism from the positions to the elements. -/
def EPSet.nthIso : EPSet.positions ≅ EPSet.carrier :=
  NatIso.ofComponents (fun X =>
    { hom := TypeCat.ofHom fun k => X.ranked.nth k.val k.property
      inv := TypeCat.ofHom fun x => ⟨X.ranked.indexOf x, X.ranked.realized_indexOf x⟩
      hom_inv_id := by
        ext k
        exact Subtype.ext (X.ranked.indexOf_nth k.val k.property)
      inv_hom_id := by
        ext x
        exact X.ranked.indexOf_injective (X.ranked.indexOf_nth _ _) }) (by
    intro X Y f
    ext k
    obtain ⟨_, h⟩ := RankedSet.map_nth f.toFun f.indexOf_toFun k.val k.property
    exact h.symm)

/-- Forget that a map preserves positions. -/
def EPSet.toEnumerated : EPSet ⥤ EnumeratedSetCat.{0} where
  obj X := X.ranked.toEnumerated
  map f := EnumeratedSetCat.homOfFun f.toFun

/-- Whether the order type is finite. -/
def SelectedOrderType.isFinite : SelectedOrderType → Bool
  | .finite _ => true
  | .omega => false

/-- The objects with a finite order type. -/
def EPSet.finite : ObjectProperty EPSet := fun X => X.ranked.shape.isFinite = true

/-- The objects with the order type of ℕ. -/
def EPSet.infinite : ObjectProperty EPSet := fun X => X.ranked.shape.isFinite = false

/-- The integers in the order 0, −1, 1, −2, 2, …. -/
def EPSet.integers : EPSet := ⟨rankedIntegers⟩

/-- The numbers below n in increasing order. -/
def EPSet.fin (n : ℕ) : EPSet := ⟨rankedFinStd n⟩

end LeanCategories.Foundation
