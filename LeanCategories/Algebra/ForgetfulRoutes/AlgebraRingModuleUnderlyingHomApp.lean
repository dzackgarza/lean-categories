module

public import LeanCategories.Algebra.ForgetfulRoutes.Basic

@[expose] public section

/-!
# Forgetful routes from rings and algebras to sets

The components of the comparison are identities.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The components of the comparison are identities. -/
theorem algebraRingModuleUnderlying_hom_app (R : CommRingCat.{u}) (A : AlgCat.{u} R) (a : A) :
    (algebraRingModuleUnderlying R).hom.app A a = a := by
  rfl

end LeanCategories.Algebra
