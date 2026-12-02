module

public import LeanCategories.Lattices.Valued.FoldingFixedLattice
public import LeanCategories.Lattices.Valued.RootSystem

/-! # Reflectivity criteria for fixed-lattice vectors -/


@[expose] public section

open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

variable {L : FiniteProjectiveLatticeCat ℤ ℤ}

/-- **A vector of square `−2` is reflective**, in any integral lattice: `−2 ∣ 2 · ⟨x, y⟩`. -/
theorem isReflectiveRoot_of_pairing_self_eq_neg_two {x : L.obj.obj.carrier}
    (h : L.obj.obj.pairing x x = -2) : IsReflectiveRoot L.obj x := by
  refine ⟨?_, ?_⟩
  · change IsRegular (L.obj.obj.pairing x x)
    rw [h]
    exact IsRegular.of_ne_zero (by norm_num)
  · intro y
    change L.obj.obj.pairing x x ∣ 2 * L.obj.obj.pairing x y
    rw [h]
    exact ⟨-(L.obj.obj.pairing x y), by ring⟩


/-- **On square `−4`, reflectivity is evenness of all pairings.** `−4 ∣ 2⟨x,y⟩` holds exactly when
`⟨x, y⟩` is even, so the `(−4)`-roots of `L` are its `(−4)`-vectors in `2L^∨`. -/
theorem isReflectiveRoot_iff_two_dvd_pairing {x : L.obj.obj.carrier}
    (h : L.obj.obj.pairing x x = -4) :
    IsReflectiveRoot L.obj x ↔ ∀ y, (2 : ℤ) ∣ L.obj.obj.pairing x y := by
  constructor
  · intro hx y
    have hd := hx.dvd_two_mul y
    change L.obj.obj.pairing x x ∣ 2 * L.obj.obj.pairing x y at hd
    rw [h] at hd
    obtain ⟨k, hk⟩ := hd
    exact ⟨-k, by linarith⟩
  · intro h2
    refine ⟨?_, ?_⟩
    · change IsRegular (L.obj.obj.pairing x x)
      rw [h]
      exact IsRegular.of_ne_zero (by norm_num)
    · intro y
      change L.obj.obj.pairing x x ∣ 2 * L.obj.obj.pairing x y
      rw [h]
      obtain ⟨k, hk⟩ := h2 y
      exact ⟨-k, by rw [hk]; ring⟩


end LeanCategories.Lattices.Valued
