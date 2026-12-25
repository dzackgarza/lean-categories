module

public import LeanCategories.Algebra.RouteAnswers.Basic

@[expose] public section

/-!
# Parallel routes of rings and algebras

The comparison does not change an element.
-/

namespace LeanCategories.Algebra

open CategoryTheory LeanCategories.Modules

/-- The comparison does not change an element. -/
theorem algebraAdditiveGroupComparison_hom_app (R : CommRingCat.{0}) (A : AlgCat.{0} R) (x : A) :
    ((algebraAdditiveGroupComparison R).hom.app A).hom x = x := by
  rfl

end LeanCategories.Algebra
