module

public import LeanCategories.Foundation.Tuples.Basic
public import LeanCategories.Foundation.Tuples.TuplesExt

@[expose] public section

/-!
# Tuples of elements of a set

Applying a function in every component and then reading one component is reading the component and
then applying the function.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Applying a function in every component and then reading one component is reading the component
and then applying the function. -/
theorem tupleComponent_map {X Y : Type u} (n : ℕ) (f : X → Y) (t : tuples X n) (i : Fin n) :
    tupleComponent i (tuplesMap n f t) = f (tupleComponent i t) := by
  rfl

end LeanCategories.Foundation
