module

public import LeanCategories.Algebra.ForgetfulRoutes.Basic

@[expose] public section

/-!
# Forgetful routes from rings and algebras to sets

The set of a ring is the set of its additive group.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The set of a ring is the set of its additive group. -/
theorem ringToSet_additive :
    forget₂ RingCat.{u} AddCommGrpCat.{u} ⋙ forget AddCommGrpCat.{u} = forget RingCat.{u} := by
  exact HasForget₂.forget_comp

end LeanCategories.Algebra
