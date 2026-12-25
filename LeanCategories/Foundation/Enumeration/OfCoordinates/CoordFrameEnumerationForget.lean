module

public import LeanCategories.Modules.FrameComparison.Basic
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import LeanCategories.Foundation.RankedTransport.Basic
public import LeanCategories.Foundation.RankedPower.Diagonal.DiagonalRank

@[expose] public section

/-!
# The enumeration of a module with a chosen basis

Without the enumeration the result is the underlying set of the module: the two forgetful routes
to sets are equal.
-/

namespace LeanCategories.Modules

open CategoryTheory LeanCategories.Foundation

/-- The composite of two independent facts: the elements of a module with a chosen basis are the
tuples of coefficients, and an enumeration of the coefficients enumerates the tuples. It is defined
on all linear maps, because a morphism of enumerated sets is any function. It does not keep
positions: v ↦ -v on ℤ¹ sends position 1 to position 2. -/
noncomputable def Coord.frameEnumeration (R : Type) [Ring R] (n : ℕ)
    (s : SelectedOrderType) (ρ : RankingData R s.Index) :
    Coord R (Fin n) ⥤ EnumeratedSetCat.{0} where
  obj X := (((RankedSet.mk R s ρ).power n).transport (basedCarrier X)).toEnumerated
  map f := EnumeratedSetCat.homOfFun f.hom

/-- Without the enumeration the result is the underlying set of the module: the two forgetful routes
to sets are equal. -/
theorem Coord.frameEnumeration_forget (R : Type) [Ring R] (n : ℕ) (s : SelectedOrderType)
    (ρ : RankingData R s.Index) :
    Coord.frameEnumeration R n s ρ ⋙ EnumeratedSetCat.forget
      = Coord.forget R (Fin n) ⋙ CategoryTheory.forget (ModuleCat R) := by
  rfl

end LeanCategories.Modules
