module

public import LeanCategories.Algebra.RouteAnswers.Basic

@[expose] public section

/-!
# Parallel routes of rings and algebras

The additive and the multiplicative semigroup of rings are not naturally isomorphic.
-/

namespace LeanCategories.Algebra

open CategoryTheory LeanCategories.Modules

/-- The additive and the multiplicative semigroup of rings are not naturally isomorphic. -/
theorem rings_semigroup_routes_not_iso : IsEmpty (ringsAdditiveSemigroup ≅
    ringsMultiplicativeSemigroup) := by
  refine ⟨fun i => ?_⟩
  let e : ℤ ≃* Multiplicative ℤ :=
    CategoryTheory.Iso.semigrpIsoToMulEquiv (i.symm.app (RingCat.of ℤ))
  have h (y : ℤ) : (e 0).toAdd = (e 0).toAdd + (e y).toAdd := by
    have hy := congrArg Multiplicative.toAdd (e.map_mul 0 y)
    simpa only [zero_mul, toAdd_mul] using hy
  have hy (y : ℤ) : (e y).toAdd = 0 := by
    have h' : (e 0).toAdd + 0 = (e 0).toAdd + (e y).toAdd := by
      simpa only [add_zero] using h y
    exact (add_left_cancel h').symm
  have h10 : (1 : ℤ) = 0 := by
    apply e.injective
    apply Multiplicative.ext
    rw [hy 1, hy 0]
  exact one_ne_zero h10

end LeanCategories.Algebra
