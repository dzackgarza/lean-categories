/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.ExactDecoding.EnumeratedSetCatDecidableRealized

@[expose] public section

/-!
# Define realized positions by the exact partial inverse of the encoding

The statement `EnumeratedSetCat.realized_encode`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem EnumeratedSetCat.realized_encode (X : EnumeratedSetCat.{0}) (x : X.carrier) :
    (@Encodable.decode₂ X.carrier X.enumeration (X.enumeration.encode x)).isSome := by
  rw [@Encodable.decode₂_encode X.carrier X.enumeration x]
  rfl

end LeanCategories.Foundation
