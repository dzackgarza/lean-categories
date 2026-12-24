/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.End

@[expose] public section

/-!
# The set of commuting pairs of a group

For a group `G` the set of commuting pairs is `{(g, h) : g * h = h * g}`. A homomorphism acts on
both members. An injective homomorphism `f : H → G` acts by an injection whose image is the set of
the commuting pairs of `G` with both members in the image of `f`.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The pairs `(g, h)` of elements of `G` with `g * h = h * g`. -/
abbrev CommutingPairs (G : Type u) [Group G] : Type u :=
  {p : G × G // p.1 * p.2 = p.2 * p.1}

/-- A homomorphism sends the commuting pair `(g, h)` to `(f g, f h)`. -/
def CommutingPairs.map {G : Type u} {H : Type v} [Group G] [Group H] (f : G →* H)
    (p : CommutingPairs G) : CommutingPairs H :=
  ⟨(f p.val.1, f p.val.2), by
    rw [← map_mul, ← map_mul, p.property]
  ⟩

/-- The identity acts as the identity. -/
theorem CommutingPairs.map_id {G : Type u} [Group G] (p : CommutingPairs G) :
    CommutingPairs.map (MonoidHom.id G) p = p := by
      rfl

/-- The action of a composite is the composite of the actions. -/
theorem CommutingPairs.map_comp {G : Type u} {H : Type v} {K : Type w} [Group G] [Group H] [Group K]
    (f : G →* H) (g : H →* K) (p : CommutingPairs G) :
    CommutingPairs.map (g.comp f) p = CommutingPairs.map g (CommutingPairs.map f p) := by
      rfl

/-- An injective homomorphism acts by an injection on commuting pairs. -/
theorem CommutingPairs.map_injective {G : Type u} {H : Type v} [Group G] [Group H] {f : G →* H}
    (hf : Function.Injective f) : Function.Injective (CommutingPairs.map f) := by
      intro p q h
      apply Subtype.ext
      apply Prod.ext
      · apply hf
        exact congrArg (fun r => r.val.1) h
      · apply hf
        exact congrArg (fun r => r.val.2) h

/-- For a subgroup `H` of `G` the image of the commuting pairs of `H` is the set of the commuting
pairs of `G` with both members in `H`. -/
theorem CommutingPairs.range_map_subtype {G : Type u} [Group G] (H : Subgroup G) :
    Set.range (CommutingPairs.map H.subtype) =
      {p : CommutingPairs G | p.val.1 ∈ H ∧ p.val.2 ∈ H} := by
        ext p
        constructor
        · rintro ⟨q, rfl⟩
          exact ⟨q.val.1.property, q.val.2.property⟩
        · rintro ⟨hg, hh⟩
          rcases p with ⟨⟨g, h⟩, hp⟩
          let g' : H := ⟨g, hg⟩
          let h' : H := ⟨h, hh⟩
          have hp' : g' * h' = h' * g' := Subtype.ext hp
          refine ⟨⟨(g', h'), hp'⟩, ?_⟩
          apply Subtype.ext
          rfl

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
