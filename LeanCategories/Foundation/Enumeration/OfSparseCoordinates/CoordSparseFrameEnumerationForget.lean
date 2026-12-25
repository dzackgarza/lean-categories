module

public import LeanCategories.Modules.IndexedFrames.Basic
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedFinSupp.Digits.RankedSetFinSuppDigitRankUnrank

@[expose] public section

/-!
# The enumeration of a module with a chosen basis on the natural numbers

Without the enumeration the result is the underlying set of the module.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The coefficients of `R` with their ranking, as a ranked set of finitely supported functions. -/
noncomputable abbrev sparseCoefficients (R : Type) [Ring R] (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (h0 : (RankedSet.mk R s ρ).indexOf 0 = 0) : RankedSet :=
  (RankedSet.mk R s ρ).finSuppOf 0 h0

/-- The composite of two independent facts: the elements of a module with a chosen basis on ℕ are
the finitely supported families of coefficients, and an enumeration of the coefficients enumerates
these families. It is defined on all linear maps, because a morphism of enumerated sets is any
function. -/
noncomputable def Coord.sparseFrameEnumeration (R : Type) [Ring R] (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (h0 : (RankedSet.mk R s ρ).indexOf 0 = 0) :
    Coord R ℕ ⥤ EnumeratedSetCat.{0} where
  obj X := ((sparseCoefficients R s ρ h0).transport (indexedBasedCarrier X)).toEnumerated
  map f := EnumeratedSetCat.homOfFun f.hom

/-- Without the enumeration the result is the underlying set of the module. -/
theorem Coord.sparseFrameEnumeration_forget (R : Type) [Ring R] (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (h0 : (RankedSet.mk R s ρ).indexOf 0 = 0) :
    Coord.sparseFrameEnumeration R s ρ h0 ⋙ EnumeratedSetCat.forget
      = Coord.forget R ℕ ⋙ CategoryTheory.forget (ModuleCat R) := by
  refine CategoryTheory.Functor.ext ?_ ?_
  · intro X
    rfl
  · intro X Y f
    rfl

end LeanCategories.Modules
