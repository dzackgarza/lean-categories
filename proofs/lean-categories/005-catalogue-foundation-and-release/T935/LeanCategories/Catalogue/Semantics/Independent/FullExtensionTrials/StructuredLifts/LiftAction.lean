/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.StructuredLifts.Definitions

@[expose] public section

/-!
# The action of homomorphisms on lifts

Let `k : X → E` be a lift of `h : X → B` through `q : E → B`. A homomorphism `g : E → E'` over `B`
sends `k` to the lift `g ∘ k` through `q'`, and a homomorphism `r : X' → X` sends `k` to the lift `k
∘ r` of `h ∘ r`. The two actions respect identities and composites, they commute, and they respect
the differences of lifts.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.StructuredLifts

variable {X X' X'' E E' E'' B : Type*} [AddCommGroup X] [AddCommGroup X'] [AddCommGroup X'']
  [AddCommGroup E] [AddCommGroup E'] [AddCommGroup E''] [AddCommGroup B] {q : E →+ B} {q' : E' →+ B}
  {q'' : E'' →+ B} {h : X →+ B}

/-- The lift `g ∘ k` for a homomorphism `g` over `B`. -/
def Lift.push (g : E →+ E') (hg : q'.comp g = q) (k : Lift q h) : Lift q' h :=
  ⟨g.comp k.val, by
    rw [← AddMonoidHom.comp_assoc, hg, k.property]
  ⟩

/-- The lift `k ∘ r` of `h ∘ r`. -/
def Lift.restrict (r : X' →+ X) (k : Lift q h) : Lift q (h.comp r) :=
  ⟨k.val.comp r, by
    rw [← AddMonoidHom.comp_assoc, k.property]
  ⟩

/-- The identity of `E` acts as the identity. -/
theorem Lift.push_id (k : Lift q h) :
    Lift.push (AddMonoidHom.id E) (AddMonoidHom.comp_id q) k = k := by
  rfl

/-- A composite over `B` acts as the composite. -/
theorem Lift.push_comp (g : E →+ E') (hg : q'.comp g = q) (g' : E' →+ E'') (hg' : q''.comp g' = q')
    (k : Lift q h) :
    Lift.push (g'.comp g) (by rw [← AddMonoidHom.comp_assoc, hg', hg]) k =
      Lift.push g' hg' (Lift.push g hg k) := by
  rfl

/-- The identity of `X` acts as the identity. -/
theorem Lift.restrict_id (k : Lift q h) : (Lift.restrict (AddMonoidHom.id X) k).val = k.val := by
  rfl

/-- A composite `X'' → X' → X` acts as the composite. -/
theorem Lift.restrict_comp (r : X' →+ X) (r' : X'' →+ X') (k : Lift q h) :
    (Lift.restrict (r.comp r') k).val = (Lift.restrict r' (Lift.restrict r k)).val := by
  rfl

/-- The two actions commute. -/
theorem Lift.push_restrict (g : E →+ E') (hg : q'.comp g = q) (r : X' →+ X) (k : Lift q h) :
    Lift.push g hg (Lift.restrict r k) = Lift.restrict r (Lift.push g hg k) := by
  rfl

/-- The difference of `g ∘ k` and `g ∘ l` is `g` of the difference of `k` and `l`. -/
theorem Lift.difference_push (g : E →+ E') (hg : q'.comp g = q) (k l : Lift q h) (x : X) :
    (difference (Lift.push g hg k) (Lift.push g hg l) x : E') = g (difference k l x : E) := by
  exact (map_sub g (k.val x) (l.val x)).symm

/-- The difference of `k ∘ r` and `l ∘ r` is the difference of `k` and `l` after `r`. -/
theorem Lift.difference_restrict (r : X' →+ X) (k l : Lift q h) :
    difference (Lift.restrict r k) (Lift.restrict r l) = (difference k l).comp r := by
  rfl

end CasCatalogue.Independent.FullExtensionTrials.StructuredLifts
