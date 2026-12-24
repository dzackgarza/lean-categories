/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.Presentations.Definitions

@[expose] public section

/-!
# The two presentations give isomorphic rings

The maps `x ↦ y - 1` and `y ↦ x + 1` are inverse to each other. The isomorphism sends `1 + x` to
`y`.
-/

open Polynomial

namespace CasCatalogue.Independent.FullExtensionTrials.Presentations

/-- First `x ↦ y - 1`, then `y ↦ x + 1`, is the identity of `ℤ[x]/(x² - 2)`. -/
theorem backward_comp_forward : backward.comp forward = RingHom.id RootTwo := by --P
  refine AdjoinRoot.ringHom_ext (RingHom.ext_int _ _) ?_
  change backward (forward x) = x
  simp
--E

/-- First `y ↦ x + 1`, then `x ↦ y - 1`, is the identity of `ℤ[y]/(y² - 2y - 1)`. -/
theorem forward_comp_backward : forward.comp backward = RingHom.id Shifted := by --P
  refine AdjoinRoot.ringHom_ext (RingHom.ext_int _ _) ?_
  change forward (backward y) = y
  simp
--E

/-- The isomorphism `ℤ[x]/(x² - 2) ≃ ℤ[y]/(y² - 2y - 1)`, `x ↦ y - 1`. -/
noncomputable def comparison : RootTwo ≃+* Shifted :=
  RingEquiv.ofRingHom forward backward forward_comp_backward backward_comp_forward

@[simp] theorem comparison_apply (z : RootTwo) : comparison z = forward z := rfl

/-- The isomorphism sends `a + b x` to `(a - b) + b y`. -/
theorem comparison_coordinates (a b : ℤ) :
    comparison ((a : RootTwo) + (b : RootTwo) * x) =
      ((a - b : ℤ) : Shifted) + (b : Shifted) * y := by --P
  rw [comparison_apply, map_add, map_mul, forward_x, map_intCast, map_intCast]
  push_cast
  ring
--E

/-- The isomorphism sends `1 + x` to `y`. -/
theorem comparison_one_add_x : comparison (1 + x) = y := by --P
  rw [comparison_apply, map_add, map_one, forward_x]
  ring
--E

end CasCatalogue.Independent.FullExtensionTrials.Presentations
