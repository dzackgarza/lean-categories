import LeanCategories.All
import Mathlib.SetTheory.Cardinal.Rat

/-! Lean forms of the assertions of `tests/slice/countable-cardinals.cas`. The line before each
`example` quotes the assertion. -/

open Cardinal

-- assert |N| = ℵ₀
example : #ℕ = ℵ₀ := Cardinal.mk_nat
-- assert |Z| = ℵ₀
example : #ℤ = ℵ₀ := Cardinal.mk_int
-- assert |Q| = ℵ₀
example : #ℚ = ℵ₀ := Cardinal.mkRat
-- assert |Z| = |Q|
example : #ℤ = #ℚ := Cardinal.mk_int.trans Cardinal.mkRat.symm
-- assert |F| ≠ ℵ₀
example : #(Fin 3) ≠ ℵ₀ := by
  rw [Cardinal.mk_fin]; exact Cardinal.natCast_lt_aleph0.ne
