/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Data.Set.Basic
public import Mathlib.Tactic.Common

@[expose] public section

/-!
# Double covers of sets and their pullbacks

A double cover of a set `B` is a set `E` with a map `p : E → B` and an involution `τ` without
fixed point such that `p ∘ τ = p` and each fibre of `p` is one orbit of `τ`. For `f : B' → B` the
pullback is the set of the pairs `(b', e)` with `f b' = p e` and with the involution `(b', e) ↦
(b', τ e)`.
-/

universe u

namespace CasCatalogue.Independent.FullExtensionTrials.Reindexing

/-- A double cover of the set `B`. -/
structure DoubleCover (B : Type u) where
  /-- The total set. -/
  Total : Type u
  /-- The projection. -/
  proj : Total → B
  /-- The involution. -/
  swap : Total → Total
  /-- The involution is its own inverse. -/
  swap_swap : ∀ e, swap (swap e) = e
  /-- The involution has no fixed point. -/
  swap_ne : ∀ e, swap e ≠ e
  /-- The involution preserves the fibres. -/
  proj_swap : ∀ e, proj (swap e) = proj e
  /-- Every fibre has an element. -/
  exists_proj : ∀ b, ∃ e, proj e = b
  /-- Two elements of one fibre are equal or are exchanged by the involution. -/
  eq_or_eq_swap : ∀ e e', proj e = proj e' → e' = e ∨ e' = swap e

namespace DoubleCover

/-- The double cover `B × Bool → B` with the exchange of the two values. -/
def trivial (B : Type u) : DoubleCover B where
  Total := B × Bool
  proj e := e.1
  swap e := (e.1, !e.2)
  swap_swap := by
    rintro ⟨b, c⟩
    cases c <;> rfl
  swap_ne := by
    rintro ⟨b, c⟩
    cases c <;> simp
  proj_swap _ := rfl
  exists_proj b := ⟨(b, true), rfl⟩
  eq_or_eq_swap := by
    rintro ⟨b, c⟩ ⟨b', c'⟩ h
    subst h
    cases c <;> cases c' <;> simp

/-- The pullback of a double cover along `f : B' → B`. -/
def pullback {B B' : Type u} (f : B' → B) (E : DoubleCover B) : DoubleCover B' where
  Total := {p : B' × E.Total // f p.1 = E.proj p.2}
  proj p := p.val.1
  swap p := ⟨(p.val.1, E.swap p.val.2), p.property.trans (E.proj_swap p.val.2).symm⟩
  swap_swap := by
    rintro ⟨⟨b, e⟩, h⟩
    apply Subtype.ext
    exact Prod.ext_iff.mpr ⟨rfl, E.swap_swap e⟩
  swap_ne := by
    rintro ⟨⟨b, e⟩, h⟩ heq
    exact E.swap_ne e (Prod.ext_iff.mp (Subtype.ext_iff.mp heq)).2
  proj_swap _ := rfl
  exists_proj := by
    intro b
    obtain ⟨e, he⟩ := E.exists_proj (f b)
    exact ⟨⟨(b, e), he.symm⟩, rfl⟩
  eq_or_eq_swap := by
    rintro ⟨⟨b, e⟩, h⟩ ⟨⟨b', e'⟩, h'⟩ hpp
    subst hpp
    rcases E.eq_or_eq_swap e e' (h.symm.trans h') with h'' | h''
    · left
      apply Subtype.ext
      exact Prod.ext_iff.mpr ⟨rfl, h''⟩
    · right
      apply Subtype.ext
      exact Prod.ext_iff.mpr ⟨rfl, h''⟩

/-- The sections of a double cover. -/
def Sections {B : Type u} (E : DoubleCover B) : Type u :=
  {s : B → E.Total // ∀ b, E.proj (s b) = b}

/-- A section `s` of `E` gives the section `b' ↦ (b', s (f b'))` of the pullback. -/
def pullbackSection {B B' : Type u} (f : B' → B) (E : DoubleCover B) (s : E.Sections) :
    (E.pullback f).Sections :=
  ⟨fun b => ⟨(b, s.val (f b)), (s.property (f b)).symm⟩, fun _ => rfl⟩

end DoubleCover

end CasCatalogue.Independent.FullExtensionTrials.Reindexing
