/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Tactic.Ring

@[expose] public section

/-!
# The two polynomials modulo 7, and the two norm forms

Modulo 7 the roots of `x² - 2` are 3 and 4 and the roots of `y² - 2y - 1` are 4 and 5. The map `r
↦ r + 1` sends the first roots to the second. The substitution `c = a - b`, `d = b` sends the form
`c² + 2cd - d²` to `a² - 2b²`.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- The roots of `x² - 2` in ℤ/7 are 3 and 4. -/
theorem roots_first_seven (r : ZMod 7) : r ^ 2 - 2 = 0 ↔ r = 3 ∨ r = 4 := by --P
  revert r
  decide
--E

/-- The roots of `y² - 2y - 1` in ℤ/7 are 4 and 5. -/
theorem roots_second_seven (s : ZMod 7) : s ^ 2 - 2 * s - 1 = 0 ↔ s = 4 ∨ s = 5 := by --P
  revert s
  decide
--E

/-- In every commutative ring `r` is a root of `x² - 2` if and only if `r + 1` is a root of
`y² - 2y - 1`. -/
theorem root_iff_succ_root {R : Type*} [CommRing R] (r : R) :
    r ^ 2 - 2 = 0 ↔ (r + 1) ^ 2 - 2 * (r + 1) - 1 = 0 := by --P
  rw [show (r + 1) ^ 2 - 2 * (r + 1) - 1 = r ^ 2 - 2 by ring]
--E

/-- The form `c² + 2cd - d²` at `c = a - b`, `d = b` is `a² - 2b²`. -/
theorem normForms_agree (a b : ℤ) :
    (a - b) ^ 2 + 2 * (a - b) * b - b ^ 2 = a ^ 2 - 2 * b ^ 2 := by --P
  ring
--E

/-- Both forms have the value -1 at the elements `1 + x` and `y`, which correspond. -/
theorem normForms_unit :
    (1 : ℤ) ^ 2 - 2 * 1 ^ 2 = -1 ∧ (0 : ℤ) ^ 2 + 2 * 0 * 1 - 1 ^ 2 = -1 := by --P
  decide
--E

end CasCatalogue.Independent.FullExtensionTrials.Presentations
