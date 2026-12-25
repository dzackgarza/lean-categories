module

public import LeanCategories.Modules.IndexedFrames.Basic
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import LeanCategories.Foundation.RankedTransport.Basic
public import
    LeanCategories.Foundation.Enumeration.OfSparseCoordinates.CoordSparseFrameEnumerationForget

@[expose] public section

/-!
# The enumeration of a module with a chosen basis on the natural numbers

The element at a position is the element whose coordinates are the family at this position.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The element at a position is the element whose coordinates are the family at this position. -/
theorem Coord.sparseFrameEnumeration_nth (R : Type) [Ring R] (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (h0 : (RankedSet.mk R s ρ).indexOf 0 = 0)
    (X : Coord R ℕ) (k : ℕ) (h : (sparseCoefficients R s ρ h0).realized k) :
    ((sparseCoefficients R s ρ h0).transport (indexedBasedCarrier X)).nth k
        h
      = (indexedBasedCarrier X).symm ((sparseCoefficients R s ρ h0).nth k h) := by
  have nth_transport (E : RankedSet) {Z : Type} (e : Z ≃ E.carrier) (j : ℕ)
      (hj : E.realized j) :
      (E.transport e).nth j hj = e.symm (E.nth j hj) := by
    rcases E with ⟨carrier, shape, ranking⟩
    cases shape <;> rfl
  exact nth_transport (sparseCoefficients R s ρ h0) (indexedBasedCarrier X) k h

end LeanCategories.Modules
