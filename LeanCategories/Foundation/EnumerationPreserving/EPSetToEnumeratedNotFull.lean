module

public import LeanCategories.Foundation.EnumerationPreserving.Basic

@[expose] public section

/-!
# Enumerated sets with maps that preserve positions

Some map of enumerated sets does not preserve positions.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

/-- Some map of enumerated sets does not preserve positions. -/
theorem EPSet.toEnumerated_not_full : ¬ EPSet.toEnumerated.Full := by
  intro h
  let c : EPSet.toEnumerated.obj (EPSet.fin 2) ⟶ EPSet.toEnumerated.obj (EPSet.fin 2) :=
    EnumeratedSetCat.homOfFun (Equiv.swap (0 : Fin 2) 1)
  obtain ⟨f, hf⟩ := h.map_surjective c
  have h0 : f.toFun (0 : Fin 2) = (1 : Fin 2) := by
    have h' := congrArg (fun g : EPSet.toEnumerated.obj (EPSet.fin 2) ⟶
      EPSet.toEnumerated.obj (EPSet.fin 2) => g.hom (0 : Fin 2)) hf
    exact h'
  have hi := f.indexOf_toFun (0 : Fin 2)
  rw [h0] at hi
  exact (by decide : ¬ (1 : ℕ) = 0) hi

end LeanCategories.Foundation
