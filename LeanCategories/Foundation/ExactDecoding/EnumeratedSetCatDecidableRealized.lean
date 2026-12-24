/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.Sets

@[expose] public section

/-!
# Define realized positions by the exact partial inverse of the encoding

The statement `EnumeratedSetCat.decidableRealized`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

instance EnumeratedSetCat.decidableRealized (X : EnumeratedSetCat.{0}) (m : ℕ) :
    Decidable (@Encodable.decode₂ X.carrier X.enumeration m).isSome := by
  infer_instance

end LeanCategories.Foundation
