/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Algebra.Rat
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Basic.Real.Basic

@[expose] public section

/-!
# Real roots given by a rational polynomial and an interval

A triple `(p, a, b)` with `p ∈ ℚ[X]` and `a, b ∈ ℚ` isolates a root when `p ≠ 0`, `a < b` and `p`
has exactly one real root in the open interval `(a, b)`. Such a triple names this real number.
-/

open Polynomial

namespace LeanCategories.Algebra

/-- `(p, a, b)` isolates a root: `p ≠ 0`, `a < b`, and `p` has exactly one real root in the open
interval `(a, b)`. The root may be multiple, and `a` or `b` may be a root. -/
def IsolatesRealRoot (p : ℚ[X]) (a b : ℚ) : Prop :=
  p ≠ 0 ∧ a < b ∧ ∃! x : ℝ, x ∈ Set.Ioo (a : ℝ) b ∧ aeval x p = 0

/-- The triples `(p, a, b)` that isolate a real root. -/
abbrev IsolatedRealRoot : Type :=
  {t : ℚ[X] × ℚ × ℚ // IsolatesRealRoot t.1 t.2.1 t.2.2}

namespace IsolatedRealRoot

/-- The root that the triple isolates. -/
noncomputable def value (t : IsolatedRealRoot) : ℝ :=
  t.property.2.2.choose

/-- The value lies in the interval. -/
theorem value_mem (t : IsolatedRealRoot) : t.value ∈ Set.Ioo (t.val.2.1 : ℝ) t.val.2.2 := by --[
  exact t.property.2.2.choose_spec.1.1
--]

/-- The value is a root of the polynomial. -/
theorem aeval_value (t : IsolatedRealRoot) : aeval t.value t.val.1 = 0 := by --[
  exact t.property.2.2.choose_spec.1.2
--]

/-- A root of the polynomial in the interval is the value of the triple. -/
theorem eq_value (t : IsolatedRealRoot) {x : ℝ} (hx : x ∈ Set.Ioo (t.val.2.1 : ℝ) t.val.2.2)
    (h : aeval x t.val.1 = 0) : x = t.value := by --[
  exact t.property.2.2.choose_spec.2 x ⟨hx, h⟩
--]

/-- Two triples whose conditions hold at one number `x` have the same value. The polynomials and
the intervals may differ. -/
theorem value_eq_value (s t : IsolatedRealRoot) {x : ℝ}
    (hs : x ∈ Set.Ioo (s.val.2.1 : ℝ) s.val.2.2) (hs' : aeval x s.val.1 = 0)
    (ht : x ∈ Set.Ioo (t.val.2.1 : ℝ) t.val.2.2) (ht' : aeval x t.val.1 = 0) :
    s.value = t.value := by --[
  exact (s.eq_value hs hs').symm.trans (t.eq_value ht ht')
--]

end IsolatedRealRoot

/-- The zero polynomial is refused. -/
theorem not_isolatesRealRoot_zero (a b : ℚ) : ¬ IsolatesRealRoot 0 a b := by --[
  exact fun h => h.1 rfl
--]

/-- Bounds that are not in increasing order are refused. -/
theorem not_isolatesRealRoot_of_le (p : ℚ[X]) {a b : ℚ} (h : b ≤ a) : ¬ IsolatesRealRoot p a b := by --[
  exact fun h' => absurd h'.2.1 (not_lt.mpr h)
--]

end LeanCategories.Algebra
