/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.FoldingWitness

@[expose] public section

/-!
# Minus the identity preserves no chamber of the hyperbolic plane

The walls of a chamber are never closed under negation, because an interior point pairs
positively with each of them. On the hyperbolic plane a chamber has at least one wall, so
`-1` preserves no wall set.
-/

set_option backward.isDefEq.respectTransparency false

open QuadraticMap
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

/-- If `r` is a wall of a chamber, then `-r` is not a wall of the same chamber. -/
theorem IsChamberWithWalls.neg_not_mem {L : FiniteProjectiveLatticeCat ℤ ℤ}
    {t : (realForm L).obj.carrier} {R : Set L.obj.obj.carrier} (hR : IsChamberWithWalls L t R)
    {r : L.obj.obj.carrier} (hr : r ∈ R) : -r ∉ R := by
  intro hr'
  obtain ⟨z, hz⟩ := hR.interior_nonempty
  have h1 := hz.2 r hr
  have h2 := hz.2 (-r) hr'
  have h3 : toRealForm L (-r) = (-1 : ℝ) • toRealForm L r := by
    rw [← neg_one_zsmul, toRealForm_zsmul]; norm_num
  have h4 : (realForm L).obj.pairing z (toRealForm L (-r)) =
      -(realForm L).obj.pairing z (toRealForm L r) := by
    rw [h3]
    change (realForm L).obj.bilinMap z ((-1 : ℝ) • toRealForm L r) = _
    rw [map_smul, smul_eq_mul, neg_one_mul]
    rfl
  linarith

/-- A chamber of the hyperbolic plane has at least one wall: the mirror of `e - f` contains the
positive vector `e + f`. -/
theorem hyperbolicPlane_walls_nonempty
    {t : (realForm hyperbolicPlaneFiniteLattice).obj.carrier}
    (ht : 0 < realFormQuadratic hyperbolicPlaneFiniteLattice t)
    {R : Set hyperbolicPlaneFiniteLattice.obj.obj.carrier}
    (hR : IsChamberWithWalls hyperbolicPlaneFiniteLattice t R) : R.Nonempty := by
  by_contra hne
  rw [Set.not_nonempty_iff_eq_empty] at hne
  subst hne
  set z := toRealForm hyperbolicPlaneFiniteLattice (uE + uF) with hz
  have hQ : z ∈ positiveCone (realFormQuadratic hyperbolicPlaneFiniteLattice) := by
    change 0 < realFormQuadratic hyperbolicPlaneFiniteLattice z
    rw [hz, realFormQuadratic_toRealForm, u_pairing_eq]
    norm_num
  have hroot : uRoot ∈ negativeReflectiveRoots hyperbolicPlaneFiniteLattice :=
    ⟨uRoot_reflective, by rw [uRoot_square]; norm_num⟩
  have key : ∀ k : ℤ, (k : ℝ) • z ∉ rootInteriorCone hyperbolicPlaneFiniteLattice t ∅ := by
    intro k hk
    have h := ((mem_weylRegularLocus_iff (L := hyperbolicPlaneFiniteLattice) (t := t)
      (x := (k : ℝ) • z)).mp (hR.interior_regular hk)).2 uRoot hroot
    apply h
    rw [hz, ← toRealForm_zsmul, realFormPairing_toRealForm, u_pairing_eq]
    change (((k • (uE + uF)) 0 * uRoot 1 + (k • (uE + uF)) 1 * uRoot 0 : ℤ) : ℝ) = 0
    simp [Pi.smul_apply, Pi.add_apply]
  have hpos : sigPos (realFormQuadratic hyperbolicPlaneFiniteLattice) = 1 := by
    rw [realFormQuadratic_sigPos, hyperbolicPlane_integralSignature]
  rcases mem_upper_or_mem_lower _ hpos ht hQ with h | h
  · exact key 1 ⟨by simpa using h, by simp⟩
  · exact key (-1) ⟨by simpa using (neg_mem_upper_iff _ t z).mpr h, by simp⟩

/-- **Minus the identity preserves no chamber of the hyperbolic plane.** -/
theorem negId_preserves_no_chamber
    {t : (realForm hyperbolicPlaneFiniteLattice).obj.carrier}
    (ht : 0 < realFormQuadratic hyperbolicPlaneFiniteLattice t)
    {R : Set hyperbolicPlaneFiniteLattice.obj.obj.carrier}
    (hR : IsChamberWithWalls hyperbolicPlaneFiniteLattice t R) :
    (fun r : hyperbolicPlaneFiniteLattice.obj.obj.carrier => -r) '' R ≠ R := by
  intro h
  obtain ⟨r, hr⟩ := hyperbolicPlane_walls_nonempty ht hR
  exact hR.neg_not_mem hr (h ▸ ⟨r, hr, rfl⟩)

end LeanCategories.Lattices.Valued
