/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Reindexing.SectionCount
public import Mathlib.Data.Fin.VecNotation

@[expose] public section

/-!
# The map of sections of a pullback

For a surjective map `f : B' → B` the map from the sections of `E` to the sections of `f* E` is
injective. For the inclusion of one point into a set with 2 elements it is the map from 4 to 2
sections that forgets the value at the other point, so each fibre has 2 elements.
-/

universe u

namespace CasCatalogue.Independent.FullExtensionTrials.Reindexing

/-- For a surjective map the map of sections is injective. -/
theorem DoubleCover.pullbackSection_injective {B B' : Type u} (f : B' → B)
    (hf : Function.Surjective f) (E : DoubleCover B) :
    Function.Injective (E.pullbackSection f) := by
  intro s t h
  apply Subtype.ext
  funext b
  obtain ⟨b', rfl⟩ := hf b
  exact congrArg (fun r => (r.val b').val.2) h

/-- Two sections of `E` have the same image if and only if they agree on the image of `f`. -/
theorem DoubleCover.pullbackSection_eq_iff {B B' : Type u} (f : B' → B) (E : DoubleCover B)
    (s t : E.Sections) :
    E.pullbackSection f s = E.pullbackSection f t ↔ ∀ b', s.val (f b') = t.val (f b') := by
  constructor
  · intro h b'
    exact congrArg (fun r => (r.val b').val.2) h
  · intro h
    apply Subtype.ext
    funext b'
    exact Subtype.ext (Prod.ext rfl (h b'))

/-- The map of the values 0, 1, 1 from `Fin 3` to `Fin 2`. -/
def collapse : Fin 3 → Fin 2 := ![0, 1, 1]

/-- The map of sections of `collapse` is injective, from 4 to 8 sections. -/
theorem DoubleCover.pullbackSection_collapse (E : DoubleCover (Fin 2)) :
    Function.Injective (E.pullbackSection collapse) ∧ Nat.card E.Sections = 4 ∧
      Nat.card (E.pullback collapse).Sections = 8 := by
  exact ⟨E.pullbackSection_injective collapse (by decide), E.card_sections_two,
    E.card_sections_pullback collapse⟩

/-- For the inclusion of the point 0 into `Fin 2` each fibre of the map of sections has 2
elements. -/
theorem DoubleCover.card_fibre_pullbackSection (E : DoubleCover (Fin 2))
    (t : (E.pullback (fun _ : Fin 1 => (0 : Fin 2))).Sections) :
    Nat.card {s : E.Sections // E.pullbackSection (fun _ : Fin 1 => (0 : Fin 2)) s = t} = 2 := by
  have key : ∀ b : Fin 2, b = 0 ∨ b = 1 := by decide
  have h0 : E.proj (t.val 0).val.2 = 0 := (t.val 0).property.symm
  have e : {s : E.Sections // E.pullbackSection (fun _ : Fin 1 => (0 : Fin 2)) s = t} ≃
      {e : E.Total // E.proj e = 1} :=
    { toFun s := ⟨s.val.val 1, s.val.property 1⟩
      invFun e := ⟨⟨fun b => if b = 0 then (t.val 0).val.2 else e.val, by
          intro b
          rcases key b with rfl | rfl
          · exact h0
          · exact e.property⟩, by
        apply Subtype.ext
        funext b
        obtain rfl : b = 0 := Subsingleton.elim _ _
        refine Subtype.ext (Prod.ext ?_ rfl)
        exact (t.property 0).symm⟩
      left_inv := by
        rintro ⟨s, rfl⟩
        apply Subtype.ext
        apply Subtype.ext
        funext b
        rcases key b with rfl | rfl <;> rfl
      right_inv := by
        intro e
        rfl }
  rw [Nat.card_congr e, E.card_fibre]

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
