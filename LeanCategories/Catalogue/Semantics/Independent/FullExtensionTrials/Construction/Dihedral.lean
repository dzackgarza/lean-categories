/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.Algebra.Quandle
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Ring

@[expose] public section

/-!
# Endomorphisms of the dihedral quandle of ℤ/3

In the dihedral quandle of ℤ/n the operation is `x ◃ y = 2 * x - y`. The affine maps
`x ↦ a * x + b` respect it. For `n = 3` there are no other endomorphisms, so there are 9.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.Construction

open Quandles

/-- The affine map `x ↦ a * x + b` as an endomorphism of the dihedral quandle of ℤ/n. -/
def affine (n : ℕ) (a b : ZMod n) : Quandle.Dihedral n →◃ Quandle.Dihedral n where
  toFun := (fun x => a * x + b : ZMod n → ZMod n)
  map_act' := by
    intro (x : ZMod n) (y : ZMod n)
    change a * (2 * x - y) + b = 2 * (a * x + b) - (a * y + b)
    ring

/-- Every endomorphism of the dihedral quandle of ℤ/3 is affine, for exactly one pair `(a, b)`. -/
theorem dihedral_three_affine (f : Quandle.Dihedral 3 →◃ Quandle.Dihedral 3) :
    ∃! p : ZMod 3 × ZMod 3, f = affine 3 p.1 p.2 := by
      have h : ∀ g : ZMod 3 → ZMod 3,
          (∀ x y, g (2 * x - y) = 2 * g x - g y) →
          ∃ p : ZMod 3 × ZMod 3,
            (∀ x, g x = p.1 * x + p.2) ∧
            ∀ r : ZMod 3 × ZMod 3, (∀ x, g x = r.1 * x + r.2) → r = p := by
        decide
      obtain ⟨p, hp, huniq⟩ := h (fun x => f x) (fun x y => f.map_act (x := x) (y := y))
      refine ⟨p, ?_, ?_⟩
      · apply DFunLike.ext
        intro x
        exact hp x
      · intro r hr
        apply huniq r
        intro x
        exact DFunLike.congr_fun hr x

/-- The dihedral quandle of ℤ/3 has 9 endomorphisms. -/
theorem card_dihedral_three_endomorphisms :
    Nat.card (Quandle.Dihedral 3 →◃ Quandle.Dihedral 3) = 9 := by
      have hbij : Function.Bijective (fun p : ZMod 3 × ZMod 3 => affine 3 p.1 p.2) := by
        rw [Function.bijective_iff_existsUnique]
        intro f
        obtain ⟨p, hp, huniq⟩ := dihedral_three_affine f
        refine ⟨p, hp.symm, ?_⟩
        intro q hq
        exact huniq q hq.symm
      let e := Equiv.ofBijective (fun p : ZMod 3 × ZMod 3 => affine 3 p.1 p.2) hbij
      calc
        Nat.card (Quandle.Dihedral 3 →◃ Quandle.Dihedral 3) =
            Nat.card (ZMod 3 × ZMod 3) := Nat.card_congr e.symm
        _ = Fintype.card (ZMod 3 × ZMod 3) := Nat.card_eq_fintype_card
        _ = 9 := by decide

end CasCatalogue.Independent.FullExtensionTrials.Construction
