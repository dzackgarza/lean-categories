module

public import LeanCategories.Algebra.RouteAnswers.Basic

@[expose] public section

/-!
# Parallel routes of rings and algebras

No bijection of the integers sends products to sums.
-/

namespace LeanCategories.Algebra

open CategoryTheory LeanCategories.Modules

/-- No bijection of the integers sends products to sums. -/
theorem int_mul_magma_not_iso_add : IsEmpty {e : ℤ ≃ ℤ // ∀ x y, e (x * y) = e x + e y} := by
  refine ⟨fun ⟨e, h⟩ => ?_⟩
  have h10 : e 1 = 0 := by
    have h0 := h 1 0
    rw [mul_zero] at h0
    omega
  have h00 : e 0 = 0 := by
    have h0 := h 0 0
    rw [mul_zero] at h0
    omega
  have h01 : (0 : ℤ) = 1 := e.injective (by rw [h00, h10])
  omega

end LeanCategories.Algebra
