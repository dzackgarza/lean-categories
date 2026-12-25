/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Foundation.RankedSet.Basic

@[expose] public section

/-!
# Define ranked sets, the standard finite one and the ranked integers

The statement `RankedSet.realized_iff`.
-/

namespace LeanCategories.Foundation

universe u

open CategoryTheory

theorem RankedSet.realized_iff (E : RankedSet) (k : ℕ) :
    E.realized k ↔ (@Encodable.decode₂ E.toEnumerated.carrier E.toEnumerated.enumeration k).isSome
        := by
  rcases E with ⟨X, shape, r⟩
  cases shape with
  | finite n =>
      change k < n ↔ (@Encodable.decode₂ X r.toEncodableFin k).isSome
      constructor
      · intro h
        have hd : @Encodable.decode₂ X r.toEncodableFin k = some (r.unrank ⟨k, h⟩) :=
          (@Encodable.decode₂_eq_some X r.toEncodableFin k (r.unrank ⟨k, h⟩)).mpr
            (r.toEncodableFin_encode_unrank ⟨k, h⟩)
        rw [hd]
        rfl
      · intro h
        by_contra hkn
        simp [Encodable.decode₂, r.toEncodableFin_decode_of_not_lt hkn] at h
  | omega =>
      change True ↔ (@Encodable.decode₂ X r.toEncodableNat k).isSome
      have hd : @Encodable.decode₂ X r.toEncodableNat k = some (r.unrank k) :=
        (@Encodable.decode₂_eq_some X r.toEncodableNat k (r.unrank k)).mpr
          (r.toEncodableNat_encode_unrank k)
      rw [hd]
      simp

end LeanCategories.Foundation
