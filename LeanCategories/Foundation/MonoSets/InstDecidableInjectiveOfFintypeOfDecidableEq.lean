/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.MonoSets.Basic

@[expose] public section

/-!
# Sets and injective maps

The statement `instance [Fintype X] [DecidableEq X] [DecidableEq Y] (f : X → Y) : Decidable
(Function.Injective f)`.
-/

namespace LeanCategories.Foundation.MonoSets

universe u

open CategoryTheory

instance [Fintype X] [DecidableEq X] [DecidableEq Y] (f : X → Y) : Decidable (Function.Injective f)
    := by
  exact Fintype.decidableInjectiveFintype f

end LeanCategories.Foundation.MonoSets
