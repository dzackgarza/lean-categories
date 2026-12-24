module

public import Mathlib.CategoryTheory.Types.Basic
public import Mathlib.Data.Fin.Basic

@[expose] public section

/-!
# Tuples of elements of a set

The definitions, without the statements about them.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

abbrev tuples (X : Type u) (n : ℕ) : Type u := Fin n → X

def tupleComponent {X : Type u} {n : ℕ} (i : Fin n) : tuples X n → X := fun t => t i

/-- Apply a function in every component. -/
def tuplesMap {X Y : Type u} (n : ℕ) (f : X → Y) : tuples X n → tuples Y n := fun t i => f (t i)

/-- The power as a functor in the factor; its action on a function `f` is `tuplesMap n f`. -/
def tuplesFunctor (n : ℕ) : Type u ⥤ Type u where
  obj X := tuples X n
  map f := TypeCat.ofHom (tuplesMap n f)

instance tuplesZeroUnique (X : Type u) : Unique (tuples X 0) := inferInstanceAs (Unique (Fin 0 → X))

end LeanCategories.Foundation
