/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Quandle
public import Mathlib.GroupTheory.Perm.Fin

@[expose] public section

/-!
# The conjugation quandle as a functor on groups

The conjugation quandle of a group has the operation `x ◃ y = x * y * x⁻¹`. A homomorphism of groups
gives a morphism of quandles. The identity, the composites and the underlying maps are preserved.
There are morphisms of quandles between groups that are not homomorphisms.
-/

universe u v w

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

open Quandles

/-- The identity gives the identity. -/
theorem conjMap_id (G : Type u) [Group G] :
    Quandle.Conj.map (MonoidHom.id G) = ShelfHom.id (Quandle.Conj G) := by
  rfl

/-- A composite gives the composite. -/
theorem conjMap_comp {G : Type u} {H : Type v} {K : Type w} [Group G] [Group H] [Group K]
    (g : H →* K) (f : G →* H) :
    Quandle.Conj.map (g.comp f) = (Quandle.Conj.map g).comp (Quandle.Conj.map f) := by
  rfl

/-- Two homomorphisms with the same morphism of quandles are equal. -/
theorem conjMap_injective (G : Type u) (H : Type v) [Group G] [Group H] :
    Function.Injective
      (Quandle.Conj.map : (G →* H) → (Quandle.Conj G →◃ Quandle.Conj H)) := by
  intro f g h
  exact MonoidHom.ext fun x => congrFun (congrArg ShelfHom.toFun h) x

/-- The element `y` is fixed by `x ◃ −` if and only if `x` and `y` commute. -/
theorem conj_act_eq_self_iff {G : Type u} [Group G] (x y : Quandle.Conj G) :
    x ◃ y = y ↔ (x * y : G) = (y * x : G) := by
  rw [Quandle.conj_act_eq_conj, mul_inv_eq_iff_eq_mul]

/-- In the symmetric group on 3 points the exchange of 0 and 1 sends the exchange of 1 and 2 to the
exchange of 0 and 2. -/
theorem conj_act_swap_three :
    (Equiv.swap 0 1 : Quandle.Conj (Equiv.Perm (Fin 3))) ◃ Equiv.swap 1 2 =
      (Equiv.swap 0 2 : Equiv.Perm (Fin 3)) := by
  rw [Quandle.conj_act_eq_conj]
  decide

/-- The constant map with the value `h` is a morphism of conjugation quandles. For `h ≠ 1` it does
not come from a homomorphism. -/
theorem conjMap_not_surjective (G : Type u) (H : Type v) [Group G] [Group H] [Nontrivial H] :
    ¬ Function.Surjective
      (Quandle.Conj.map : (G →* H) → (Quandle.Conj G →◃ Quandle.Conj H)) := by
  intro h
  obtain ⟨c, hc⟩ := exists_ne (1 : H)
  obtain ⟨f, hf⟩ := h ⟨fun _ => c, fun {_ _} => (Quandle.fix (x := (c : Quandle.Conj H))).symm⟩
  exact hc ((congrFun (congrArg ShelfHom.toFun hf) 1).symm.trans f.map_one)

end CasCatalogue.Independent.FullExtensionTrials.Construction
