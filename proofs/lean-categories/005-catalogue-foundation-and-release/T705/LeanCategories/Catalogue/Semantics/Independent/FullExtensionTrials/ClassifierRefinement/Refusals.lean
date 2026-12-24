/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.GroupTheory.Perm.Fin
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.Data.ZMod.Basic

@[expose] public section

/-!
# Elements that are refused, and a homomorphism that is refused

No transposition of 3 points is central. The double of 1 in ℤ/4 is not 0. The trivial endomorphism
of ℤ/2 does not send 1 to 1; hence the functor that forgets a chosen central element is not full.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement

/-- A transposition of 3 points is not central. -/
theorem swap_not_mem_center (i j : Fin 3) (h : i ≠ j) :
    Equiv.swap i j ∉ Subgroup.center (Equiv.Perm (Fin 3)) := by --P
  revert i j
  decide
--E

/-- The square of the generator of ℤ/4, written multiplicatively, is not the unit. -/
theorem generator_four_sq_ne_one : (Multiplicative.ofAdd (1 : ZMod 4)) ^ 2 ≠ 1 := by --P
  decide
--E

/-- The trivial endomorphism of ℤ/2 does not fix the generator. -/
theorem trivial_endomorphism_moves_generator :
    (1 : Multiplicative (ZMod 2) →* Multiplicative (ZMod 2)) (Multiplicative.ofAdd (1 : ZMod 2)) ≠
      Multiplicative.ofAdd (1 : ZMod 2) := by --P
  decide
--E

end CasCatalogue.Independent.FullExtensionTrials.ClassifierRefinement
