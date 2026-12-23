/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.FoldingChamberOfDefinition37
public import LeanCategories.Lattices.Valued.FoldingWitness

/-!
# The folded-chamber theorem on its smallest inputs (`#116`, T002)

The check of feature 006's task T002: the end of the `#116` chain,
`isChamberWithWalls_invariant_of_foldedRootSet` (`FoldingChamberOfDefinition37.lean`), which is
AEGS Lemma 3.8 at Definition 3.7's object, is instantiated twice on the hyperbolic plane `U`,
whose negative reflective roots are classified (`u_reflective_neg_classification`).

* **Positive**: with the identity involution, every hypothesis of the end of the chain is
  discharged — `hw`, `hwv` (an interior vector of the folded cone), `hR`, `hneg` (the wall is a
  root of negative square), `hcase` (it is fixed), `hsq` (Lemma 3.4's converse, read in `M^σ`) and
  `hamb` (the one-sign expansion, here a one-line classification) — and the conclusion
  `u_wall_data_chamber` is `IsChamberWithWalls (M^σ) ... {e - f}` for the folded root set of
  Definition 3.7. This closes the chain at a concrete lattice: the same object that
  `FoldingWitness.lean` reaches by the older `of_chamber` route is reached here by the route whose
  hypotheses are diagram-level.

* **Separating**: the swap `e ↔ f` sends `e - f` to its negative and exchanges the two sides of
  the chamber. Its fold is `0`, so Definition 3.7's filter drops it:
  `uSwap_foldedRootSet_empty` proves the folded root set is empty, and
  `uSwap_not_mem_rootInteriorCone` proves no fixed real vector lies in the strict chamber interior.

## References

* V. Alexeev, P. Engel, D. Z. Garza, L. Schaffler, *Compact moduli of Enriques surfaces of degree
  2*, Nagoya Math. J. 259 (2025), arXiv:2312.03638v2, §3.7: Definition 3.3 (**printed p. 592**),
  Lemma 3.4 (**printed pp. 592–593**), Definition 3.7 (**printed p. 593**), Lemma 3.8 (**printed
  p. 593**).
* N. Bourbaki, *Lie Groups and Lie Algebras*, Ch. V §1, for chambers and their walls.

## LC-09 record

Searched before writing: `rg -n "wall_data|of_foldedRootSet"` over `LeanCategories/` finds the two
chamber theorems the tests instantiate and no previous instantiation of them at a concrete
lattice (the existing witnesses `u_witnessed`, `FoldingInvariantChamberTests.lean` and the `T_dP`
chain reach `IsChamberWithWalls` by `isChamberWithWalls_invariant_of_chamber` or carry the
hypotheses as binders); `rg -n "uSwap|swap" LeanCategories/Lattices/Valued/` finds no involution
of `U` other than the identity, so the separating one is built here; `rg -n "not_isChamberWithWalls
|IsChamberWithWalls.*empty"` finds no statement that an empty wall set fails to be a chamber.
Mathlib at the pinned head has no chamber of a hyperbolic lattice and no classification of the
reflective vectors of `U`. Nothing to port.
-/

@[expose] public section

set_option backward.isDefEq.respectTransparency false

open QuadraticMap
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

/-! ## The positive example: the end of the chain on the hyperbolic plane -/

/-- The one-root wall family of `U`, whose only wall is `e - f`. -/
def uWallFamily : Fin 1 → hyperbolicPlaneFiniteLattice.obj.obj.carrier := fun _ => uRoot

theorem uWallFamily_range : Set.range uWallFamily = {uRoot} := by
  ext x
  constructor
  · rintro ⟨i, rfl⟩
    exact Set.mem_singleton uRoot
  · intro hx
    have hx' : x = uRoot := hx
    subst hx'
    exact ⟨0, rfl⟩

theorem uRootFixed_neg_square :
    (invariantFixedLattice (L := hyperbolicPlaneFiniteLattice) (1 : OrthogonalGroup hyperbolicPlaneFiniteLattice.obj)).obj.obj.pairing
        (-uRootFixed) (-uRootFixed) = -2 := by
  rw [invariantFixedLattice_pairing]
  change hyperbolicPlaneFiniteLattice.obj.obj.pairing (-uRoot) (-uRoot) = -2
  rw [u_pairing_eq]
  norm_num [uRoot]

/-- **Vinberg's one-sign expansion at `U`**: every negative reflective root of `U` is `±(e - f)`,
which is a `ℤ`-multiple of the single wall with the coefficient of one sign. -/
theorem u_one_sign_expansion (ρ : hyperbolicPlaneFiniteLattice.obj.obj.carrier)
    (hρ : ρ ∈ negativeReflectiveRoots hyperbolicPlaneFiniteLattice) :
    ∃ c : Fin 1 → ℤ, ρ = ∑ i, c i • uWallFamily i ∧
      ((∀ i, 0 ≤ c i) ∨ ∀ i, c i ≤ 0) := by
  rcases u_reflective_neg_classification ρ hρ.1 hρ.2 with h | h
  · refine ⟨fun _ => 1, ?_, Or.inl (fun i => by fin_cases i; norm_num)⟩
    rw [Fin.sum_univ_one, h]
    simp [uWallFamily]
  · refine ⟨fun _ => -1, ?_, Or.inr (fun i => by fin_cases i; norm_num)⟩
    rw [Fin.sum_univ_one, h]
    simp [uWallFamily]

/-- **The chamber theorem at the end of the chain, fully discharged.** On the hyperbolic plane
with the identity involution — the only chamber-preserving involution of `U` — every hypothesis of
`isChamberWithWalls_invariant_of_foldedRootSet` is a theorem, and the conclusion is AEGS Lemma 3.8
at Definition 3.7's folded root set. -/
theorem u_wall_data_chamber :
    IsChamberWithWalls
      (invariantFixedLattice (L := hyperbolicPlaneFiniteLattice) (1 : OrthogonalGroup hyperbolicPlaneFiniteLattice.obj))
      (toRealForm _ uInteriorFixed) {uRootFixed} := by
  have h := isChamberWithWalls_invariant_of_foldedRootSet (L := hyperbolicPlaneFiniteLattice)
    (g := (1 : OrthogonalGroup hyperbolicPlaneFiniteLattice.obj)) (hg := by simp) (R := uWallFamily) (w := uInteriorFixed)
    (by
      rw [invariantFixedLattice_pairing]
      change 0 < hyperbolicPlaneFiniteLattice.obj.obj.pairing uInterior uInterior
      rw [uInterior_square]
      norm_num)
    (by
      intro i
      fin_cases i
      change 0 < hyperbolicPlaneFiniteLattice.obj.obj.pairing uInterior uRoot
      rw [uInterior_pairing_root]
      norm_num)
    (by
      intro i
      fin_cases i
      exact uRoot_reflective)
    (by
      intro i
      fin_cases i
      change hyperbolicPlaneFiniteLattice.obj.obj.pairing uRoot uRoot < 0
      rw [uRoot_square]
      norm_num)
    (by
      intro i
      left
      rfl)
    (by
      intro ρ hρ
      left
      rcases u_root_classification_fixed ρ hρ with h | h
      · rw [h]
        rw [invariantFixedLattice_pairing]
        change hyperbolicPlaneFiniteLattice.obj.obj.pairing uRoot uRoot = -2
        exact uRoot_square
      · rw [h]
        exact uRootFixed_neg_square)
    u_one_sign_expansion
  rw [uWallFamily_range, u_foldedRootSet_one] at h
  exact h

/-! ## The separating example: swapping the two isotropic basis vectors -/

/-- The transposition of the isotropic coordinates of `U`. -/
def uSwapVector (x : Fin 2 → ℤ) : Fin 2 → ℤ := ![x 1, x 0]

@[simp] theorem uSwapVector_zero (x : Fin 2 → ℤ) : uSwapVector x 0 = x 1 := rfl
@[simp] theorem uSwapVector_one (x : Fin 2 → ℤ) : uSwapVector x 1 = x 0 := rfl

/-- The coordinate transposition as a linear equivalence. -/
def uSwapLinearEquiv : (Fin 2 → ℤ) ≃ₗ[ℤ] (Fin 2 → ℤ) where
  toFun := uSwapVector
  invFun := uSwapVector
  left_inv x := by funext i; fin_cases i <;> rfl
  right_inv x := by funext i; fin_cases i <;> rfl
  map_add' x y := by funext i; fin_cases i <;> rfl
  map_smul' r x := by funext i; fin_cases i <;> rfl

/-- The transposition preserves the hyperbolic pairing. -/
theorem uSwapVector_pairing (x y : Fin 2 → ℤ) :
    hyperbolicPlaneFiniteLattice.obj.obj.pairing (uSwapVector x) (uSwapVector y) =
      hyperbolicPlaneFiniteLattice.obj.obj.pairing x y := by
  rw [u_pairing_eq', u_pairing_eq']
  simp only [uSwapVector_zero, uSwapVector_one]
  ring

/-- The separating involution `e ↔ f` of `U`. -/
def uSwapIsometry : OrthogonalGroup hyperbolicPlaneFiniteLattice.obj :=
  ⟨uSwapLinearEquiv, uSwapVector_pairing⟩

@[simp] theorem uSwapIsometry_apply (x : Fin 2 → ℤ) :
    uSwapIsometry.1 x = uSwapVector x := rfl

theorem uSwapIsometry_mul_self : uSwapIsometry * uSwapIsometry = 1 := by
  apply Subtype.ext
  ext x
  change uSwapVector (uSwapVector x) = x
  funext i
  fin_cases i <;> rfl

@[simp] theorem uSwapVector_uRoot : uSwapVector uRoot = -uRoot := by
  funext i
  fin_cases i <;> simp [uSwapVector]

theorem uRoot_ne_uSwapVector_uRoot : uSwapIsometry.1 uRoot ≠ uRoot := by
  intro h
  have h0 := congrFun h 0
  norm_num [uSwapVector] at h0

/-- The fold of `e - f` under the coordinate transposition is zero, not a root. -/
theorem uSwap_foldedRoot_eq_zero : foldedVector uSwapIsometry uRoot = 0 := by
  rw [foldedVector_of_not_fixed uSwapIsometry uRoot_ne_uSwapVector_uRoot]
  change uRoot + uSwapVector uRoot = 0
  rw [uSwapVector_uRoot]
  exact add_neg_cancel uRoot

/-- **The separating folded-root computation**: Definition 3.7 drops the zero fold, so the folded
root set of the transposition on the one-wall chamber of `U` is empty. -/
theorem uSwap_foldedRootSet_empty :
    foldedRootSet (L := hyperbolicPlaneFiniteLattice) uSwapIsometry {uRoot} = ∅ := by
  ext v
  simp only [Set.mem_empty_iff_false, iff_false]
  intro hv
  have hneg := foldedRootSet_negSquare (L := hyperbolicPlaneFiniteLattice)
    uSwapIsometry {uRoot} hv
  obtain ⟨r, hr, hfold⟩ := ((mem_foldedRootSet_iff uSwapIsometry {uRoot} v).mp hv).1
  rw [Set.mem_singleton_iff] at hr
  subst r
  rw [uSwap_foldedRoot_eq_zero] at hfold
  have hv0 : (v : hyperbolicPlaneFiniteLattice.obj.obj.carrier) = 0 := hfold.symm
  rw [hv0] at hneg
  simpa using hneg

/-- **Maximal dimension fails for the transposition.** A fixed real vector lies on the mirror of
`e - f`, so it cannot belong to the strict interior of the one-wall chamber. -/
theorem uSwap_not_mem_rootInteriorCone {z : (realForm hyperbolicPlaneFiniteLattice).obj.carrier}
    (hz : z ∈ realFormFixedPart uSwapIsometry) :
    z ∉ rootInteriorCone hyperbolicPlaneFiniteLattice
      (toRealForm hyperbolicPlaneFiniteLattice uInterior) {uRoot} := by
  intro hmem
  have hpair := realForm_pairing_isometry_left_of_mem_fixedPart
    (L := hyperbolicPlaneFiniteLattice) uSwapIsometry hz uRoot
  have hswap : uSwapIsometry.1 uRoot = -uRoot := uSwapVector_uRoot
  have hcoe : toRealForm hyperbolicPlaneFiniteLattice (uSwapIsometry.1 uRoot)
      = -toRealForm hyperbolicPlaneFiniteLattice
        (show hyperbolicPlaneFiniteLattice.obj.obj.carrier from uRoot) := by
    rw [hswap]
    change (1 : ℝ) ⊗ₜ[ℤ] (-(show hyperbolicPlaneFiniteLattice.obj.obj.carrier from uRoot))
      = -((1 : ℝ) ⊗ₜ[ℤ] (show hyperbolicPlaneFiniteLattice.obj.obj.carrier from uRoot))
    rw [TensorProduct.tmul_neg]
  rw [hcoe] at hpair
  have hneg : (realForm hyperbolicPlaneFiniteLattice).obj.pairing z
      (-toRealForm hyperbolicPlaneFiniteLattice
        (show hyperbolicPlaneFiniteLattice.obj.obj.carrier from uRoot))
      = -(realForm hyperbolicPlaneFiniteLattice).obj.pairing z
        (toRealForm hyperbolicPlaneFiniteLattice uRoot) :=
    LinearMap.map_neg (realFormPairingCurry hyperbolicPlaneFiniteLattice z) _
  rw [hneg] at hpair
  have hpos := hmem.2 uRoot (Set.mem_singleton uRoot)
  linarith

end LeanCategories.Lattices.Valued
