module

public import LeanCategories.Algebra.PowerRing.Basic

@[expose] public section

/-!
# The power ring and the power algebra

The square of a nonzero commutative ring has zero divisors.
-/

namespace LeanCategories.Algebra

universe u

open CategoryTheory LeanCategories.Foundation

/-- The square of a nonzero commutative ring has zero divisors. -/
theorem powerRing_not_domain (R : CommRingCat.{0}) [Nontrivial R] : ¬ IsDomain (powerRing R 2) := by
  intro h
  have hdom : IsDomain (Fin 2 → R) := h
  have hmul : (![(1 : R), 0] : Fin 2 → R) * ![0, 1] = 0 := by
    ext i
    fin_cases i <;> simp
  rcases eq_zero_or_eq_zero_of_mul_eq_zero hmul with ha | hb
  · have h10 : (1 : R) = 0 := by
      simpa using congrArg (fun f : Fin 2 → R => f 0) ha
    exact one_ne_zero h10
  · have h10 : (1 : R) = 0 := by
      simpa using congrArg (fun f : Fin 2 → R => f 1) hb
    exact one_ne_zero h10

end LeanCategories.Algebra
