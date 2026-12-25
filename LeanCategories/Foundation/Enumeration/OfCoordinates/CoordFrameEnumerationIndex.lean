module

public import LeanCategories.Modules.FrameComparison.Basic
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank
public import LeanCategories.Foundation.Enumeration.OfCoordinates.CoordFrameEnumerationForget

@[expose] public section

/-!
# The enumeration of a module with a chosen basis

The position of an element is the position of its tuple of coordinates.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The position of an element is the position of its tuple of coordinates. -/
theorem Coord.frameEnumeration_index (R : Type) [Ring R] (n : ℕ) (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (X : Coord R (Fin n)) (v : X.carrierObj) :
    (EnumeratedSetCat.indexMap ((Coord.frameEnumeration R n s ρ).obj X)).hom v
      = ((RankedSet.mk R s ρ).power n).indexOf (basedCarrier X v) := by
  change (EnumeratedSetCat.indexMap
      (((RankedSet.mk R s ρ).power n).transport (basedCarrier X)).toEnumerated).hom v = _
  rw [EnumeratedSetCat.indexMap_apply]
  obtain ⟨_carrier, shape, _ranking⟩ := ((RankedSet.mk R s ρ).power n : RankedSet)
  cases shape with
  | finite _m => exact RankingData.toEncodableFin_encode _ v
  | omega => exact RankingData.toEncodableNat_encode _ v

end LeanCategories.Modules
