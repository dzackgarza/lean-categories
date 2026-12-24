/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.StructuredLifts.Definitions
public import Mathlib.Algebra.Group.Prod

@[expose] public section

/-!
# The pullback of a homomorphism and the lifts as its sections

For homomorphisms `q : E → B` and `h : X → B` of abelian groups the pullback is the group `P` of the
pairs `(x, e)` with `h x = q e`. A pair of homomorphisms `s : T → X`, `t : T → E` with `h ∘ s = q ∘
t` gives exactly one homomorphism `T → P`. The lifts of `h` through `q` correspond to the sections
of the projection `P → X`.
-/

universe u v w t

namespace CasCatalogue.Independent.FullExtensionTrials.StructuredLifts

variable {X : Type u} {E : Type v} {B : Type w} {T : Type t} [AddCommGroup X] [AddCommGroup E]
  [AddCommGroup B] [AddCommGroup T]

/-- The group of the pairs `(x, e)` with `h x = q e`. -/
def Pullback (q : E →+ B) (h : X →+ B) : AddSubgroup (X × E) :=
  (h.comp (AddMonoidHom.fst X E)).eqLocus (q.comp (AddMonoidHom.snd X E))

/-- The condition of the members of the pullback. -/
theorem mem_pullback (q : E →+ B) (h : X →+ B) (p : X × E) :
    p ∈ Pullback q h ↔ h p.1 = q p.2 := by
  rfl

/-- The projection `(x, e) ↦ x`. -/
def pullbackFst (q : E →+ B) (h : X →+ B) : Pullback q h →+ X :=
  (AddMonoidHom.fst X E).comp (Pullback q h).subtype

/-- The projection `(x, e) ↦ e`. -/
def pullbackSnd (q : E →+ B) (h : X →+ B) : Pullback q h →+ E :=
  (AddMonoidHom.snd X E).comp (Pullback q h).subtype

/-- The square of the two projections commutes. -/
theorem pullback_square (q : E →+ B) (h : X →+ B) :
    h.comp (pullbackFst q h) = q.comp (pullbackSnd q h) := by
  exact AddMonoidHom.ext fun p => p.property

/-- The mediator `x ↦ (s x, t x)`. -/
def mediator (q : E →+ B) (h : X →+ B) (s : T →+ X) (t : T →+ E) (H : h.comp s = q.comp t) :
    T →+ Pullback q h :=
  (s.prod t).codRestrict (Pullback q h) (by
    intro x
    exact DFunLike.congr_fun H x
  )

/-- The mediator is the only homomorphism with the two given composites. -/
theorem existsUnique_mediator (q : E →+ B) (h : X →+ B) (s : T →+ X) (t : T →+ E)
    (H : h.comp s = q.comp t) :
    ∃! m : T →+ Pullback q h, (pullbackFst q h).comp m = s ∧ (pullbackSnd q h).comp m = t := by
  refine ⟨mediator q h s t H, ⟨rfl, rfl⟩, ?_⟩
  rintro m ⟨rfl, rfl⟩
  rfl

/-- The lifts of `h` through `q` correspond to the sections of the projection `P → X`. -/
def liftEquivSections (q : E →+ B) (h : X →+ B) :
    Lift q h ≃ {s : X →+ Pullback q h // (pullbackFst q h).comp s = AddMonoidHom.id X} where
  toFun k := ⟨mediator q h (AddMonoidHom.id X) k.val (by
      exact k.property.symm
    ), by
      rfl
    ⟩
  invFun s := ⟨(pullbackSnd q h).comp s.val, by
    rw [← AddMonoidHom.comp_assoc, ← pullback_square, AddMonoidHom.comp_assoc, s.property,
      AddMonoidHom.comp_id]
  ⟩
  left_inv := by
    intro k
    rfl
  right_inv := by
    rintro ⟨s, hs⟩
    apply Subtype.ext
    ext x
    · exact (DFunLike.congr_fun hs x).symm
    · rfl

end CasCatalogue.Independent.FullExtensionTrials.StructuredLifts
