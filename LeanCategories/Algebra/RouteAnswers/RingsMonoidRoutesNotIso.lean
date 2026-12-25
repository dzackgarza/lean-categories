module

public import LeanCategories.Algebra.RouteAnswers.Basic

@[expose] public section

/-!
# Parallel routes of rings and algebras

The additive and the multiplicative monoid of rings are not naturally isomorphic.
-/

namespace LeanCategories.Algebra

open CategoryTheory LeanCategories.Modules

/-- The additive and the multiplicative monoid of rings are not naturally isomorphic. -/
theorem rings_monoid_routes_not_iso : IsEmpty (ringsAdditiveMonoid ≅ ringsMultiplicativeMonoid) :=
    by
  refine ⟨fun e => ?_⟩
  have key : ∀ b : ↥(ringsMultiplicativeMonoid.obj (RingCat.of ℤ)),
      ∃ c : ↥(ringsMultiplicativeMonoid.obj (RingCat.of ℤ)), b * c = 1 := by
    intro b
    have hfg : (e.hom.app (RingCat.of ℤ)).hom' ((e.inv.app (RingCat.of ℤ)).hom' b) = b := by
      have h := congrArg MonCat.Hom.hom' (e.inv_hom_id_app (RingCat.of ℤ))
      exact DFunLike.congr_fun h b
    have hinv : ∀ a : ↥(ringsAdditiveMonoid.obj (RingCat.of ℤ)),
        ∃ x : ↥(ringsAdditiveMonoid.obj (RingCat.of ℤ)), a * x = 1 := by
      intro a
      obtain ⟨y, hy⟩ : ∃ y : Multiplicative ℤ, (show Multiplicative ℤ from a) * y = 1 :=
        ⟨(show Multiplicative ℤ from a)⁻¹, mul_inv_cancel (show Multiplicative ℤ from a)⟩
      exact ⟨show ↥(ringsAdditiveMonoid.obj (RingCat.of ℤ)) from y, hy⟩
    obtain ⟨x, hx⟩ := hinv ((e.inv.app (RingCat.of ℤ)).hom' b)
    refine ⟨(e.hom.app (RingCat.of ℤ)).hom' x, ?_⟩
    have h := congrArg (e.hom.app (RingCat.of ℤ)).hom' hx
    rw [map_mul, map_one, hfg] at h
    exact h
  obtain ⟨c, hc⟩ := key (show ↥(ringsMultiplicativeMonoid.obj (RingCat.of ℤ)) from (2 : ℤ))
  have hc' : (2 : ℤ) * (show ℤ from c) = 1 := hc
  obtain ⟨k, hk⟩ : (2 : ℤ) ∣ 1 := ⟨show ℤ from c, hc'.symm⟩
  omega

end LeanCategories.Algebra
