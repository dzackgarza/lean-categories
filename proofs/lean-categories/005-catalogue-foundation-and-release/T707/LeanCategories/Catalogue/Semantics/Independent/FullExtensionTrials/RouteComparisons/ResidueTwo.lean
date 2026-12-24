/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Semantics.Independent.FullExtensionTrials.RouteComparisons.Component
public import Mathlib.Data.ZMod.Basic

@[expose] public section

/-!
# Three different comparisons at ℤ/2

Under the unit matrix, the exchange `s = (0, 1; 1, 0)` and the shear `t = (1, 1; 0, 1)` the
element `(0, 1)` of `ℤ/2 × ℤ/2` goes to `(0, 1)`, `(1, 0)` and `(1, 1)`. The two composites of `s`
and `t` differ. The matrix `(1, 1; 0, 0)` gives a map that is not injective.
-/

namespace CasCatalogue.Independent.FullExtensionTrials.RouteComparisons

/-- The matrix that exchanges the two members. -/
def exchange : Matrix (Fin 2) (Fin 2) ℤ := !![0, 1; 1, 0]

/-- The matrix `(1, 1; 0, 1)`. -/
def shear : Matrix (Fin 2) (Fin 2) ℤ := !![1, 1; 0, 1]

/-- The unit matrix fixes `(0, 1)`. -/
theorem combine_one_two : combine 1 ((0, 1) : ZMod 2 × ZMod 2) = (0, 1) := by --P
  decide
--E

/-- The exchange sends `(0, 1)` to `(1, 0)`. -/
theorem combine_exchange_two : combine exchange ((0, 1) : ZMod 2 × ZMod 2) = (1, 0) := by --P
  decide
--E

/-- The shear sends `(0, 1)` to `(1, 1)`. -/
theorem combine_shear_two : combine shear ((0, 1) : ZMod 2 × ZMod 2) = (1, 1) := by --P
  decide
--E

/-- First the shear and then the exchange: `(0, 1)` goes to `(1, 1)`. -/
theorem combine_exchange_shear_two :
    combine exchange (combine shear ((0, 1) : ZMod 2 × ZMod 2)) = (1, 1) := by --P
  decide
--E

/-- First the exchange and then the shear: `(0, 1)` goes to `(1, 0)`. -/
theorem combine_shear_exchange_two :
    combine shear (combine exchange ((0, 1) : ZMod 2 × ZMod 2)) = (1, 0) := by --P
  decide
--E

/-- The map of the matrix `(1, 1; 0, 0)` is not injective at ℤ/2. -/
theorem combine_singular_two :
    ¬ Function.Injective (combine !![1, 1; 0, 0] : ZMod 2 × ZMod 2 → ZMod 2 × ZMod 2) := by --P
  decide
--E

end CasCatalogue.Independent.FullExtensionTrials.RouteComparisons
