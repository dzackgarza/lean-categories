module

public import LeanCategories.Algebra.ForgetfulRoutes.Basic

@[expose] public section

/-!
# Forgetful routes from rings and algebras to sets

The set of an algebra is the set of its ring.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The set of an algebra is the set of its ring. -/
theorem algToSet_ring (R : CommRingCat.{u}) :
    forget₂ (AlgCat.{u} R) RingCat.{u} ⋙ forget RingCat.{u} = forget (AlgCat.{u} R) := by
  exact HasForget₂.forget_comp

end LeanCategories.Algebra
