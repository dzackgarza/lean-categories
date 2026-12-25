module

public import LeanCategories.Foundation.Tuples.Basic

@[expose] public section

/-!
# Tuples of elements of a set

Two tuples with equal components are equal.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Two tuples with equal components are equal. -/
theorem tuples_ext {X : Type u} {n : ℕ} {s t : tuples X n}
    (h : ∀ i, tupleComponent i s = tupleComponent i t) : s = t := by
  exact funext h

end LeanCategories.Foundation
