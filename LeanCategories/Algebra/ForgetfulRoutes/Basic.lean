module

public import Mathlib.Algebra.Category.AlgCat.Basic
public import Mathlib.Algebra.Category.Grp.Basic
public import Mathlib.Algebra.Category.MonCat.Basic
public import LeanCategories.Algebra.Concrete.RingCarrierComparison
public import LeanCategories.Foundation.Tuples.Basic
public import LeanCategories.Algebra.PowerRing.Basic

@[expose] public section

/-!
# Forgetful routes from rings and algebras to sets

The definitions, without the statements about them.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The comparison between the route to sets through rings and the route through modules. The
additive and the multiplicative monoid of a ring are different, so there is no comparison between
the routes at monoids. -/
def algebraRingModuleUnderlying (R : CommRingCat.{u}) :
    forget₂ (AlgCat.{u} R) RingCat.{u} ⋙ forget RingCat.{u}
      ≅ forget₂ (AlgCat.{u} R) (ModuleCat.{u} R) ⋙ forget (ModuleCat.{u} R) := NatIso.ofComponents
          fun A => Iso.refl _

/-- The components of the ring comparison are identities. -/
theorem ringCarrierComparison_hom_app (A : RingCat.{u}) :
    ringCarrierComparison.hom.app A = 𝟙 (ringCarrierMultiplicative.obj A) := rfl

/-- The set of the module of the power algebra is the set of tuples. -/
theorem vectorModule_carrier (R : CommRingCat.{0}) (n : ℕ) :
    ((forget₂ (AlgCat R) (ModuleCat R)).obj (powerAlgebra R n) : Type) = tuples R n := rfl

end LeanCategories.Algebra
