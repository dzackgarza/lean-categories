/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.GroupTheory.Subgroup.Center

@[expose] public section

/-!
# Transport of central elements of order at most two

An isomorphism of groups `e : G ≃* H` sends `Z(G)[2] = {z ∈ Z(G) : z ^ 2 = 1}` bijectively to
`Z(H)[2]`. The bijections respect identities and composites.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement

/-- An isomorphism sends a central element of order at most two to one. -/
theorem map_centralInvolution {G : Type u} {H : Type v} [Group G] [Group H] (e : G ≃* H) {z : G}
    (hz : z ∈ Subgroup.center G ∧ z ^ 2 = 1) :
    e z ∈ Subgroup.center H ∧ e z ^ 2 = 1 := by
      obtain ⟨hzc, hz2⟩ := hz
      refine ⟨?_, ?_⟩
      · rw [Subgroup.mem_center_iff] at hzc ⊢
        intro h
        obtain ⟨g, rfl⟩ := e.surjective h
        rw [← e.map_mul, ← e.map_mul, hzc g]
      · have hsq : e z ^ 2 = e (z ^ 2) := by rw [pow_two, ← e.map_mul, pow_two]
        rw [hsq, hz2, e.map_one]

/-- The bijection `Z(G)[2] ≃ Z(H)[2]` of an isomorphism `e : G ≃* H`. -/
def transport {G : Type u} {H : Type v} [Group G] [Group H] (e : G ≃* H) :
    {z : G // z ∈ Subgroup.center G ∧ z ^ 2 = 1} ≃
      {z : H // z ∈ Subgroup.center H ∧ z ^ 2 = 1} where
  toFun z := ⟨e z.val, map_centralInvolution e z.property⟩
  invFun z := ⟨e.symm z.val, map_centralInvolution e.symm z.property⟩
  left_inv := by
    intro z
    apply Subtype.ext
    exact e.symm_apply_apply z.val
  right_inv := by
    intro z
    apply Subtype.ext
    exact e.apply_symm_apply z.val

/-- The identity gives the identity. -/
theorem transport_refl {G : Type u} [Group G] :
    transport (MulEquiv.refl G) = Equiv.refl _ := by
      rfl

/-- A composite gives the composite. -/
theorem transport_trans {G : Type u} {H : Type v} {K : Type w} [Group G] [Group H] [Group K]
    (e : G ≃* H) (f : H ≃* K) :
    transport (e.trans f) = (transport e).trans (transport f) := by
      rfl

end CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement
