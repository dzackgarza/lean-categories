module

public import LeanCategories.Algebra.ForgetfulRoutes.Basic

@[expose] public section

/-!
# Forgetful routes from rings and algebras to sets

The set of an algebra is the set of its module.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The set of an algebra is the set of its module. -/
theorem algToSet_module (R : CommRingCat.{u}) :
    forget₂ (AlgCat.{u} R) (ModuleCat.{u} R) ⋙ forget (ModuleCat.{u} R) = forget (AlgCat.{u} R) :=
        by
  exact HasForget₂.forget_comp

end LeanCategories.Algebra
