/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GroupValued.Definitions

@[expose] public section

/-!
# The Heisenberg group is functorial

Let `β : A × B → C` and `β' : A' × B' → C'` be bilinear maps of abelian groups. Homomorphisms `f : A
→ A'`, `g : B → B'` and `h : C → C'` with `h (β(a, b)) = β'(f a, g b)` give the homomorphism `(a, b,
c) ↦ (f a, g b, h c)` of the Heisenberg groups. Identities and composites are preserved, and the
inclusion of `C` and the projection to `A × B` are natural.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.GroupValued

/-- The homomorphism `(a, b, c) ↦ (f a, g b, h c)`. -/
def Heisenberg.map {A B C A' B' C' : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    [AddCommGroup A'] [AddCommGroup B'] [AddCommGroup C'] {β : A →+ B →+ C} {β' : A' →+ B' →+ C'}
    (f : A →+ A') (g : B →+ B') (h : C →+ C') (H : ∀ a b, h (β a b) = β' (f a) (g b)) :
    Heisenberg β →* Heisenberg β' where
  toFun x := ⟨f x.left, g x.right, h x.value⟩
  map_one' := by
    ext <;> simp
  map_mul' := by
    intro x y
    ext <;> simp [H]

/-- The identities give the identity. -/
theorem Heisenberg.map_id {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    (β : A →+ B →+ C) :
    Heisenberg.map (AddMonoidHom.id A) (AddMonoidHom.id B) (AddMonoidHom.id C) (fun _ _ => rfl) =
      MonoidHom.id (Heisenberg β) := by
  rfl

/-- The composites give the composite. -/
theorem Heisenberg.map_comp {A B C A' B' C' A'' B'' C'' : Type*} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup C] [AddCommGroup A'] [AddCommGroup B'] [AddCommGroup C'] [AddCommGroup A'']
    [AddCommGroup B''] [AddCommGroup C''] {β : A →+ B →+ C} {β' : A' →+ B' →+ C'}
    {β'' : A'' →+ B'' →+ C''} (f : A →+ A') (g : B →+ B') (h : C →+ C')
    (H : ∀ a b, h (β a b) = β' (f a) (g b)) (f' : A' →+ A'') (g' : B' →+ B'') (h' : C' →+ C'')
    (H' : ∀ a b, h' (β' a b) = β'' (f' a) (g' b)) :
    Heisenberg.map (f'.comp f) (g'.comp g) (h'.comp h)
        (fun a b => (congrArg h' (H a b)).trans (H' (f a) (g b))) =
      (Heisenberg.map f' g' h' H').comp (Heisenberg.map f g h H) := by
  rfl

/-- The inclusion `C → H(β)` is natural. -/
theorem Heisenberg.map_inclusion {A B C A' B' C' : Type*} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup C] [AddCommGroup A'] [AddCommGroup B'] [AddCommGroup C'] {β : A →+ B →+ C}
    {β' : A' →+ B' →+ C'} (f : A →+ A') (g : B →+ B') (h : C →+ C')
    (H : ∀ a b, h (β a b) = β' (f a) (g b)) (c : C) :
    Heisenberg.map f g h H (Heisenberg.inclusion β (Multiplicative.ofAdd c)) =
      Heisenberg.inclusion β' (Multiplicative.ofAdd (h c)) := by
  ext
  · exact map_zero f
  · exact map_zero g
  · rfl

/-- The projection `H(β) → A × B` is natural. -/
theorem Heisenberg.projection_map {A B C A' B' C' : Type*} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup C] [AddCommGroup A'] [AddCommGroup B'] [AddCommGroup C'] {β : A →+ B →+ C}
    {β' : A' →+ B' →+ C'} (f : A →+ A') (g : B →+ B') (h : C →+ C')
    (H : ∀ a b, h (β a b) = β' (f a) (g b)) (x : Heisenberg β) :
    Heisenberg.projection β' (Heisenberg.map f g h H x) =
      Multiplicative.ofAdd (f (Heisenberg.projection β x).toAdd.1,
        g (Heisenberg.projection β x).toAdd.2) := by
  rfl

end CasCatalogue.Independent.FullExtensionTrials.GroupValued
