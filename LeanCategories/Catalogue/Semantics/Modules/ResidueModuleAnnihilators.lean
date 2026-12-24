/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Modules.IntegerResidueModules
public import LeanCategories.Modules.Annihilator
public import Mathlib.RingTheory.Ideal.Span

@[expose] public section

/-!
# The annihilator of the integer module of residues

The annihilator of the `ℤ`-module `ℤ/n` is the principal ideal `(n)`. The ideal does not determine
its generator: `(n) = (-n)`.
-/

open CategoryTheory

namespace CasCatalogue.Modules.ResidueModuleAnnihilators

open IntegerResidueModules

/-- The annihilator of the `ℤ`-module `ℤ/n` is `(n)`, for the annihilator functor on the core. -/
theorem annihilator_residueModule (n : ℕ) :
    ((LeanCategories.Modules.annihilatorFunctor ℤ).obj ⟨integerResidueModule n⟩).as =
      Ideal.span {(n : ℤ)} := by
  ext r
  refine Module.mem_annihilator.trans ?_
  rw [Ideal.mem_span_singleton]
  constructor
  · intro h
    have h1 : (r : ZMod n) * 1 = 0 := h (1 : ZMod n)
    rw [mul_one] at h1
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd r n).1 h1
  · intro h m
    change (r : ZMod n) * (show ZMod n from m) = 0
    rw [(ZMod.intCast_zmod_eq_zero_iff_dvd r n).2 h, zero_mul]

/-- Two integers generate the same ideal exactly when they are equal up to the sign. -/
theorem span_eq_span_iff (a b : ℤ) :
    Ideal.span {a} = Ideal.span {b} ↔ a = b ∨ a = -b := by
  rw [Ideal.span_singleton_eq_span_singleton, Int.associated_iff]

/-- The ideal (4) equals (-4), contains 12 and does not contain 6. -/
theorem ideal_four :
    Ideal.span {(4 : ℤ)} = Ideal.span {(-4 : ℤ)} ∧ (12 : ℤ) ∈ Ideal.span {(4 : ℤ)} ∧
      (6 : ℤ) ∉ Ideal.span {(4 : ℤ)} := by
  refine ⟨(span_eq_span_iff 4 (-4)).2 (Or.inr (by norm_num)), ?_, ?_⟩ <;>
    rw [Ideal.mem_span_singleton] <;> decide

/-- The module `ℤ/n` is 0 exactly for `n = 1`, and `ℤ/0` is `ℤ`. -/
theorem residueModule_small :
    Subsingleton (integerResidueModule 1) ∧
      Nonempty (integerResidueModule 0 ≅ CatalogueRegistration.regularModule (RingCat.of ℤ)) ∧
      ∀ n : ℕ, Subsingleton (integerResidueModule n) → n = 1 := by
  refine ⟨inferInstanceAs (Subsingleton (ZMod 1)), ⟨?_⟩, fun n h => ?_⟩
  · exact
      { hom := ModuleCat.ofHom (X := integerResidueModule 0) (Y := ℤ)
          { toFun := fun x => x
            map_add' := fun _ _ => rfl
            map_smul' := fun r x => congrArg (· * (show ℤ from x)) (Int.cast_id (n := r)) }
        inv := ModuleCat.ofHom (X := ℤ) (Y := integerResidueModule 0)
          { toFun := fun x => x
            map_add' := fun _ _ => rfl
            map_smul' := fun r x => congrArg (· * x) (Int.cast_id (n := r)).symm } }
  · have h' : Subsingleton (ZMod n) := h
    exact ZMod.subsingleton_iff.1 h'

end CasCatalogue.Modules.ResidueModuleAnnihilators
