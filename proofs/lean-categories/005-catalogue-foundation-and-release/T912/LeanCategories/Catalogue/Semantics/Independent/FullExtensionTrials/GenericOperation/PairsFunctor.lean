/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.GenericOperation.Definitions
public import Mathlib.Algebra.Category.Grp.Basic

@[expose] public section

/-!
# The functor of commuting pairs

The set of commuting pairs is a functor `C` from groups to sets. Its members are the pairs on which
the two maps `(g, h) ↦ g h` and `(g, h) ↦ h g` from `G × G` to `G` agree: a map of sets to `G × G`
whose composites with these two maps are equal is in exactly one way a map to `C(G)`.
-/

universe u

open CategoryTheory

namespace CasCatalogue.Independent.FullExtensionTrials.GenericOperation

/-- The functor that sends a group to its set of commuting pairs. -/
def commutingPairs : GrpCat.{u} ⥤ Type u where
  obj G := CommutingPairs G
  map f := ↾(CommutingPairs.map f.hom)
  map_id := by
    intros
    rfl
  map_comp := by
    intros
    rfl

/-- The functor sends the pair `(g, h)` to `(f g, f h)`. -/
theorem commutingPairs_map_apply {G H : GrpCat.{u}} (f : G ⟶ H) (p : CommutingPairs G) :
    (commutingPairs.map f p).val = (f.hom p.val.1, f.hom p.val.2) := by
  rfl

/-- The functor sends an injective homomorphism to an injective map. -/
theorem commutingPairs_map_injective {G H : GrpCat.{u}} (f : G ⟶ H)
    (hf : Function.Injective f.hom) : Function.Injective (commutingPairs.map f) := by
  exact CommutingPairs.map_injective hf

/-- The universal property of the set on which `(g, h) ↦ g h` and `(g, h) ↦ h g` agree. -/
theorem commutingPairs_existsUnique_lift {G : GrpCat.{u}} {T : Type u} (t : T → G × G)
    (ht : (fun p : G × G => p.1 * p.2) ∘ t = (fun p : G × G => p.2 * p.1) ∘ t) :
    ∃! s : T → CommutingPairs G, Subtype.val ∘ s = t := by
  refine ⟨fun x => ⟨t x, congrFun ht x⟩, rfl, ?_⟩
  intro s hs
  funext x
  exact Subtype.ext (congrFun hs x)

end CasCatalogue.Independent.FullExtensionTrials.GenericOperation
