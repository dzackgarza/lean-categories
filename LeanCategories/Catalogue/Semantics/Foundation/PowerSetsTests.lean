/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Foundation.PowerSets
public meta import LeanCategories.Catalogue.Registry.Semantic

@[expose] public section

open CategoryTheory

namespace CasCatalogue.Foundation.PowerSetsTests

open CasCatalogue.Foundation.PowerSets CasCatalogue.Foundation.Objects

/-- A family specialized to a fixed source cannot implement the general action. -/
def specializedDirectImage (X Y : Type) (_f : (X : Type) ⟶ (Y : Type)) :
    powerSet ℕ ⟶ powerSet Y := TypeCat.ofHom fun _ => ∅

/-- A generalized subset retains an arbitrary, possibly infinite, outer stage. -/
example (S X Y : Type) (A : (S : Type) ⟶ powerSet X)
    (f : (X : Type) ⟶ (Y : Type)) (s : S) (y : Y) :
    y ∈ (A ≫ directImage X Y f) s ↔ ∃ x, x ∈ A s ∧ f x = y :=
  directImage_at_stage S X Y A f s y

open Lean Meta in
run_meta do
  let state ← semanticState
  let some row := state.powerObjects.find? (·.id.raw == "pow.sets")
    | throwError "missing the selected powerset interface"
  validatePowerObject state row
  let expectRefusal (label : String) (name : Name) := do
    let rejected ← try
        validatePowerObject state { row with directImage := name }
        pure false
      catch _ => pure true
    unless rejected do throwError "accepted {label} as the whole direct-image action"
  expectRefusal "the global-image operation" ``image
  expectRefusal "a source specialized to the natural numbers" ``specializedDirectImage

  for bad in [{ row with image := row.extent },
      { row with inverseImage := row.image },
      { row with imagePreimageAdjunction := ``imageFactor_comp }] do
    let rejected ← try
        validatePowerObject state bad
        pure false
      catch _ => pure true
    unless rejected do throwError "accepted a wrong power-object signature"

/-- The two even-integer images agree by negation of the witness, without enumeration. -/
example :
    image ℤ ℤ (TypeCat.ofHom fun n => 2 * n) =
      image ℤ ℤ (TypeCat.ofHom fun n => -2 * n) := by
  apply ConcreteCategory.hom_ext
  intro t
  apply Set.ext
  intro z
  change (∃ n : ℤ, 2 * n = z) ↔ ∃ n : ℤ, -2 * n = z
  constructor <;> rintro ⟨n, hn⟩ <;> exact ⟨-n, by omega⟩

/-- The even and odd images differ at zero, using the generic image declaration. -/
example :
    image ℤ ℤ (TypeCat.ofHom fun n => 2 * n) ≠
      image ℤ ℤ (TypeCat.ofHom fun n => 2 * n + 1) := by
  intro h
  have hz : (0 : ℤ) ∈ image ℤ ℤ (TypeCat.ofHom fun n => 2 * n) point := ⟨0, rfl⟩
  rw [h] at hz
  obtain ⟨n, hn⟩ := hz
  change 2 * n + 1 = 0 at hn
  omega

end CasCatalogue.Foundation.PowerSetsTests
