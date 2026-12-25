/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.Sets
public import LeanCategories.Foundation.ExactDecoding.RankingDataToEncodableFinDecode₂OfLt
public import LeanCategories.Foundation.ExactDecoding.RankingDataToEncodableFinDecode₂IsSomeIff

@[expose] public section

/-!
# Define realized positions by the exact partial inverse of the encoding

The statement `RankingData.toEncodableNat_decode₂`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankingData.toEncodableNat_decode₂ {X : Type u} (r : RankingData X ℕ) (m : ℕ) :
    @Encodable.decode₂ X r.toEncodableNat m = some (r.unrank m) := by
  apply (@Encodable.decode₂_eq_some X r.toEncodableNat m (r.unrank m)).mpr
  simpa using RankingData.toEncodableNat_encode_unrank r m

end LeanCategories.Foundation
