module

public import LeanCategories.Modules.FrameComparison.Basic
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank
public import LeanCategories.Foundation.Enumeration.OfCoordinates.CoordFrameEnumerationIndex

@[expose] public section

/-!
# The enumeration of a module with a chosen basis

The element at a position is the element whose coordinates are the tuple at this position.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The element at a position is the element whose coordinates are the tuple at this position. -/
theorem Coord.frameEnumeration_nth (R : Type) [Ring R] (n : ℕ) (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (X : Coord R (Fin n)) (k : ℕ)
    (h : ((RankedSet.mk R s ρ).power n).realized k) :
    (((RankedSet.mk R s ρ).power n).transport (basedCarrier X)).nth k h
      = (basedCarrier X).symm (((RankedSet.mk R s ρ).power n).nth k h) := by
  have nth_transport (E : RankedSet) {Z : Type} (e : Z ≃ E.carrier) (j : ℕ)
      (hj : E.realized j) :
      (E.transport e).nth j hj = e.symm (E.nth j hj) := by
    rcases E with ⟨carrier, shape, ranking⟩
    cases shape <;> rfl
  exact nth_transport ((RankedSet.mk R s ρ).power n) (basedCarrier X) k h

end LeanCategories.Modules
