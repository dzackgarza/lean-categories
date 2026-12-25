module

public import LeanCategories.Modules.IndexedFrames.Basic
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import LeanCategories.Foundation.RankedTransport.Basic
public import
    LeanCategories.Foundation.Enumeration.OfSparseCoordinates.CoordSparseFrameEnumerationForget

@[expose] public section

/-!
# The enumeration of a module with a chosen basis on the natural numbers

The position of an element is the position of its family of coordinates.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The position of an element is the position of its family of coordinates. -/
theorem Coord.sparseFrameEnumeration_index (R : Type) [Ring R] (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (h0 : (RankedSet.mk R s ρ).indexOf 0 = 0)
    (X : Coord R ℕ) (v : X.carrierObj) :
    (EnumeratedSetCat.indexMap ((Coord.sparseFrameEnumeration R s ρ h0).obj X)).hom v
      = (sparseCoefficients R s ρ h0).indexOf (indexedBasedCarrier X v) := by
  have indexOf_eq_indexMap (E : RankedSet) (x : E.carrier) :
      (EnumeratedSetCat.indexMap E.toEnumerated).hom x = E.indexOf x := by
    obtain ⟨_carrier, shape, _ranking⟩ := E
    cases shape with
    | finite _m => exact RankingData.toEncodableFin_encode _ x
    | omega => exact RankingData.toEncodableNat_encode _ x
  exact indexOf_eq_indexMap
    ((sparseCoefficients R s ρ h0).transport (indexedBasedCarrier X)) v

end LeanCategories.Modules
