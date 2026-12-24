/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Modules.Bilinear.Valued.Fixed

@[expose] public section

/-!
# The quotient of a formed module with the same values

Let `b : M × M → W` be a bilinear map and `N ⊆ M` a submodule. The form descends to `M / N` with
the same values exactly when `N` is contained in the left radical and in the right radical. Then
the projection is a formed map, and every formed map that vanishes on `N` factors through it in
exactly one way.
-/

open CategoryTheory

namespace LeanCategories.Modules.Bilinear.Valued.BilinModuleCat

universe u

variable {R : Type u} [CommRing R] {W : Type u} [AddCommGroup W] [Module R W]
  (L : BilinModuleCat R W) (N : Submodule R L.carrier)

/-- The form descends to the quotient exactly when the submodule lies in both radicals. -/
theorem exists_descended_form_iff :
    (∃ B : LinearMap.BilinMap R (L.carrier ⧸ N) W,
      ∀ x y : L.carrier, B (N.mkQ x) (N.mkQ y) = L.pairing x y) ↔
      N ≤ L.leftRadical ∧ N ≤ L.rightRadical := by
  constructor
  · rintro ⟨B, hB⟩
    have h0 : ∀ n ∈ N, N.mkQ n = 0 := fun n hn => (Submodule.Quotient.mk_eq_zero N).2 hn
    constructor
    · intro n hn
      refine LinearMap.mem_ker.2 (LinearMap.ext fun y => ?_)
      change L.pairing n y = 0
      rw [← hB, h0 n hn, map_zero, LinearMap.zero_apply]
    · intro n hn
      refine LinearMap.mem_ker.2 (LinearMap.ext fun x => ?_)
      change L.pairing x n = 0
      rw [← hB, h0 n hn, map_zero]
  · rintro ⟨hl, hr⟩
    exact ⟨L.bilinMap.liftQ₂ N N hl hr, fun _ _ => rfl⟩

variable {N} (hl : N ≤ L.leftRadical) (hr : N ≤ L.rightRadical)

/-- The quotient of a formed module by a submodule of both radicals. -/
def quotientForm : BilinModuleCat R W :=
  ofBilinMap (L.bilinMap.liftQ₂ N N hl hr)

/-- The projection to the quotient, as a formed map. -/
def quotientProjection : L ⟶ L.quotientForm hl hr :=
  homMk N.mkQ (by
    intro x y
    rfl
    )

/-- A formed map that vanishes on the submodule factors through the projection in exactly one
way. -/
theorem quotientProjection_factor {T : BilinModuleCat R W} (g : L ⟶ T)
    (hg : ∀ n ∈ N, underlyingMap g n = 0) :
    ∃! h : L.quotientForm hl hr ⟶ T, L.quotientProjection hl hr ≫ h = g := by
  have hN : N ≤ LinearMap.ker (underlyingMap g) := fun n hn => LinearMap.mem_ker.2 (hg n hn)
  have ext_hom : ∀ {A B : BilinModuleCat R W} (p q : A ⟶ B),
      underlyingMap p = underlyingMap q → p = q := by
    intro A B p q h
    apply Quiver.Hom.unop_inj
    apply Functor.Elements.hom_ext
    apply Quiver.Hom.unop_inj
    exact ModuleCat.hom_ext h
  refine ⟨homMk (N.liftQ (underlyingMap g) hN) ?_, ?_, ?_⟩
  · intro x y
    induction x using Submodule.Quotient.induction_on with
    | _ x =>
      induction y using Submodule.Quotient.induction_on with
      | _ y => exact map_pairing g x y
  · exact ext_hom _ _ (LinearMap.ext fun _ => rfl)
  · intro h hh
    refine ext_hom _ _ (LinearMap.ext fun x => ?_)
    induction x using Submodule.Quotient.induction_on with
    | _ x => exact LinearMap.congr_fun (congrArg underlyingMap hh) x

end LeanCategories.Modules.Bilinear.Valued.BilinModuleCat
