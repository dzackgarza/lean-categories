module

public import LeanCategories.Algebra.ForgetfulRoutes.Basic

@[expose] public section

/-!
# Forgetful routes from rings and algebras to sets

The set of a ring is the set of its multiplicative monoid.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The set of a ring is the set of its multiplicative monoid. -/
theorem ringToSet_multiplicative :
    (forget₂ RingCat.{u} SemiRingCat.{u} ⋙ forget₂ SemiRingCat.{u} MonCat.{u}) ⋙ forget MonCat.{u}
      = forget RingCat.{u} := by
  rw [Functor.assoc, HasForget₂.forget_comp, HasForget₂.forget_comp]

end LeanCategories.Algebra
