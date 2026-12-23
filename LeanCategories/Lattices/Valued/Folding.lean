/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.FoldingRoots

public import LeanCategories.Lattices.Valued.VinbergE10Chamber
public import LeanCategories.Lattices.Valued.OrthogonalGroup
public import LeanCategories.Lattices.Valued.Sublattice
public import Mathlib.LinearAlgebra.FixedSubmodule

/-!
# Folding a Lorentzian chamber along an involution (`#116`)

For an even lattice `M` of signature `(1, n)` with a chamber `C(R)` of `W(M)` (`#23`,
`WeylChambers.lean`) and an involutive isometry `σ` of `M`, this file defines the **fixed
sublattice** `M^σ`, the **folded vector** of a lattice vector, the **folded root set** and its
**Coxeter diagram**, and proves the **folding theorem**: inside the invariant part of the real
form, the folded roots cut out exactly the trace of the chamber `C(R)`.

The direction of the construction is the source's: **invariants**, not coinvariants. Alexeev,
Engel, Garza and Schaffler, *Compact moduli of Enriques surfaces of degree 2*, Nagoya Math. J. 259
(2025), arXiv:2312.03638v2, §3.7:

* Definition 3.3 (printed p. 11): for a lattice `Λ` with an involution `I` and `α ∈ Λ`, the
  folded vector is `α^I = α` if `I α = α` and `α^I = α + I α` otherwise. It is a vector of
  `Λ^{I=1}`, the *fixed* (invariant) sublattice — `foldedVector_mem_fixed` — and it depends only
  on the `I`-orbit of `α` (`foldedVector_invariant`), which is what makes the folded diagram
  smaller than the diagram it comes from.
* Lemma 3.4 (printed pp. 11–12): for the involution `I = -I_En` on `T_dP`, a root `α` of `T_dP`
  with `α_I² < 0` folds to a root of the invariant lattice `T_dP^{I=1} = T_En`. The arithmetic of
  its proof is the identity `α_I² = 2 α² + 2 α · I α` (`pairing_folded_self_of_not_fixed`,
  `pairing_folded_self_of_fixed`), and it is the case analysis of `pairing_folded_self_of_not_fixed`
  that decides which roots survive the folding.
* Definition 3.7 (printed p. 12): the folded diagram `G^J` has the vertices `α^J` for the roots
  `α` of `G` for which `α^J` is again a root of `Λ^{J=1}`. `foldedRootImage` is the image of the
  root set under folding and `foldedRootSet` is Definition 3.7's set: the image members that have
  negative square and integral reflection on `M^σ`, i.e. the folds that are roots of `M^σ`.
  `foldedDiagramOfRoots` is the diagram of that set — indexed by the surviving folds, so it drops
  the non-root folds and needs no negative-square hypothesis; `foldedCoxeterDiagram` is the same
  construction on a family whose folds all survive.
* Lemma 3.8 (printed p. 12): "Let `C` be a chamber for the action of `W(Γ_dP,e)` on the positive
  cone `C(T_dP)` whose intersection with `T_En` has maximal dimension. Then `C^J := C ∩ T_En ⊗ R`
  is a fundamental chamber for `W(Γ_{En,2,e})` and its Coxeter diagram is the folded diagram."
  The proof is two lines and is exactly what is formalized here: "the intersection of the
  positive cone `C(T_En)` with `α^⊥` is the same as with `α_J^⊥`". That is
  `mem_weylChamberCone_folded_iff` and `mem_rootInteriorCone_folded_iff` — the folded roots cut
  out, in the invariant part `M^σ ⊗ ℝ` (`realFormFixedPart`) of the real form, the trace of the
  cone cut out by `R` — and
  `chamberOf_folded_trace`, which identifies that trace with the chamber of any of its points by
  `IsChamberWithWalls.chamberOf_eq` (`#23`).

## What is *not* here, and why

`IsChamberWithWalls M^σ ...` as a statement about the invariant lattice *as an object of the
category* needs the root system of `M^σ` itself: the fields `roots_mem` (every folded root is a
reflective root of `M^σ` of negative square) and `interior_regular` (the folded interior cone
meets no mirror of a negative reflective root of `M^σ`) are not consequences of folding. In the
source they are Lemma 3.4's converse — "Vice versa, all roots of `T_En` are of these three
types" — proved there by the classification of `(-2)`- and `(-4)`-vectors in `T_En` up to
`Γ_En`. Folding alone gives the wall correspondence proved below; without a root computation for
the invariant lattice the predicate cannot be discharged, so it is not stated vacuously here.

## References

* V. Alexeev, P. Engel, D. Z. Garza, L. Schaffler, *Compact moduli of Enriques surfaces with a
  numerical polarization of degree 2*, Nagoya Math. J. 259 (2025), arXiv:2312.03638v2, §3.7
  (Definition 3.3, Lemmas 3.4, 3.8, Definition 3.7, printed pp. 11–12).
* E. B. Vinberg, *The groups of unit elements of certain quadratic forms*, Mat. Sb. 87 (1972), §1.
* N. Bourbaki, *Lie Groups and Lie Algebras*, Ch. V §1, for chambers and their walls.

## LC-09 record

Searched (this repository, and the Mathlib source at `/opt/mathlib` at the pinned head) for a
folding construction, an invariant-sublattice construction and a folded Coxeter diagram before
writing any declaration: `rg -n -i "fold|involution"` over `LeanCategories/` (hits:
`Sublattice.lean`'s `IsPrimitiveSubmodule`/`saturation`, `Gluing/Overlattice*`'s involutions of
glued lattices, and `LocalHomologyCoveringData`-style `Data` files with no relation to folding; no
folded vector, no folded diagram, no invariant sublattice of an isometry exists in the
repository); `rg "realFormOrthogonalHom|orthogonalGroupBaseChangeHom"` (the scalar-extension
homomorphism `LatticeCone.realFormOrthogonalHom`, used for the invariant part of the real form);
`rg "foldedVector|foldedRootSet|foldedCoxeterDiagram"` (no hits in this repository or Mathlib);
`rg "formedSublattice|orthogonalSubmodule"` (`Sublattice.formedSublattice` is the existing
submodule-with-restricted-form constructor, reused for the invariant sublattice);
Mathlib `rg "IsReflective|CoxeterMatrix|IsCoxeter"` (the combinatorial `CoxeterMatrix` at
`Mathlib/GroupTheory/Coxeter/Matrix.lean:69`, which carries no geometric chamber, and
`LinearMap.IsReflective`, already the base of `RootSystem.IsReflectiveRoot`). Nothing in
Mathlib or in the corpus supplies a folding of a reflection-group chamber along an involution,
so nothing is ported and the statements below are proved directly from the pairing.
-/

@[expose] public section

open QuadraticMap
open LeanCategories.Algebra
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

variable {L : FiniteProjectiveLatticeCat ℤ ℤ}

/-! ## Pairings with the folded vector

The three cases of AEGS Definition 3.3, each a two-line computation in the source
("the computation of the folded Coxeter diagram is immediate", Lemmas 3.9, 3.10). -/

theorem pairing_isometry_left (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    {x : L.obj.obj.carrier} (hx : g.1 x = x) (y : L.obj.obj.carrier) :
    L.obj.obj.pairing x (g.1 y) = L.obj.obj.pairing x y := by
  have h := g.property x (g.1 y)
  rw [hx, isometry_apply_apply g hg y] at h
  exact h.symm

theorem pairing_isometry_right (g : OrthogonalGroup L.obj)
    {y : L.obj.obj.carrier} (hy : g.1 y = y) (x : L.obj.obj.carrier) :
    L.obj.obj.pairing (g.1 x) y = L.obj.obj.pairing x y := by
  have h := g.property x y
  rw [hy] at h
  exact h

/-- AEGS Lemma 3.4's identity `α_I² = 2 α² + 2 α · I α`, in the non-fixed case. -/
theorem pairing_folded_self_of_not_fixed (g : OrthogonalGroup L.obj)
    {x : L.obj.obj.carrier} (hx : g.1 x ≠ x) :
    L.obj.obj.pairing (foldedVector g x) (foldedVector g x) =
      2 * L.obj.obj.pairing x x + 2 * L.obj.obj.pairing x (g.1 x) := by
  rw [foldedVector_of_not_fixed g hx]
  have hsymm : L.obj.obj.pairing (g.1 x) x = L.obj.obj.pairing x (g.1 x) :=
    L.obj.property.2 _ _
  rw [BilinModuleCat.pairing_add_left, BilinModuleCat.pairing_add_right,
    BilinModuleCat.pairing_add_right, hsymm, g.property x x]
  ring

theorem pairing_folded_self_of_fixed (g : OrthogonalGroup L.obj)
    {x : L.obj.obj.carrier} (hx : g.1 x = x) :
    L.obj.obj.pairing (foldedVector g x) (foldedVector g x) = L.obj.obj.pairing x x := by
  rw [foldedVector_of_fixed g hx]

theorem pairing_folded_folded_of_not_fixed (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    {x : L.obj.obj.carrier} (hx : g.1 x ≠ x) {y : L.obj.obj.carrier} (hy : g.1 y ≠ y) :
    L.obj.obj.pairing (foldedVector g x) (foldedVector g y) =
      2 * L.obj.obj.pairing x y + 2 * L.obj.obj.pairing x (g.1 y) := by
  have hxy : L.obj.obj.pairing (g.1 x) y = L.obj.obj.pairing x (g.1 y) := by
    have h := g.property (g.1 x) y
    rw [isometry_apply_apply g hg] at h
    exact h.symm
  have hss : L.obj.obj.pairing (g.1 x) (g.1 y) = L.obj.obj.pairing x y := g.property x y
  rw [foldedVector_of_not_fixed g hx, foldedVector_of_not_fixed g hy,
    BilinModuleCat.pairing_add_left, BilinModuleCat.pairing_add_right,
    BilinModuleCat.pairing_add_right, hxy, hss]
  ring

theorem pairing_fixed_folded_of_fixed (g : OrthogonalGroup L.obj)
    {x : L.obj.obj.carrier} (_hx : x ∈ involutionFixedSubmodule g) {y : L.obj.obj.carrier}
    (hy : g.1 y = y) :
    L.obj.obj.pairing x (foldedVector g y) = L.obj.obj.pairing x y := by
  rw [foldedVector_of_fixed g hy]

theorem pairing_fixed_folded_of_not_fixed (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    {x : L.obj.obj.carrier} (hx : x ∈ involutionFixedSubmodule g) {y : L.obj.obj.carrier}
    (hy : g.1 y ≠ y) :
    L.obj.obj.pairing x (foldedVector g y) = 2 * L.obj.obj.pairing x y := by
  rw [mem_involutionFixedSubmodule_iff] at hx
  rw [foldedVector_of_not_fixed g hy, BilinModuleCat.pairing_add_right,
    pairing_isometry_left g hg hx y]
  ring

/-! ## The invariant part of the real form -/

/-- The image of the invariant sublattice in the real form. This is *not* the invariant part
`M^σ ⊗ ℝ` — that is `realFormFixedPart` below, and `realFormFixedImage_subset_fixedPart` relates
the two; the cone theorems of this file are stated for the fixed part. -/
noncomputable def realFormFixedImage (g : OrthogonalGroup L.obj) :
    Set (realForm L).obj.carrier :=
  Set.range fun v : involutionFixedSubmodule g => toRealForm L (v : L.obj.obj.carrier)

theorem mem_realFormFixedImage_iff (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} :
    z ∈ realFormFixedImage g ↔ ∃ v : involutionFixedSubmodule g,
      toRealForm L (v : L.obj.obj.carrier) = z :=
  Iff.rfl

/-- **The invariant part of the real form** `M^σ ⊗ ℝ`, as the fixed locus of the involution — not
merely the image of the fixed lattice. This is the object the folding theorem is about: the
chamber of `W(M)` is traced in `M^σ ⊗ ℝ`, and `realFormFixedImage_subset_fixedPart` relates the
two readings. -/
noncomputable def realFormFixedPart (g : OrthogonalGroup L.obj) :
    Submodule ℝ (realForm L).obj.carrier :=
  (realFormOrthogonalHom L g).fixedSubmodule

theorem mem_realFormFixedPart_iff (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} :
    z ∈ realFormFixedPart g ↔ realFormOrthogonalHom L g z = z :=
  LinearMap.mem_fixedSubmodule_iff

/-- The image of the fixed lattice lies in the fixed locus of the real form. -/
theorem realFormFixedImage_subset_fixedPart (g : OrthogonalGroup L.obj) :
    realFormFixedImage g ⊆ realFormFixedPart g := by
  rintro z ⟨v, rfl⟩
  exact (mem_realFormFixedPart_iff g).mpr (by
    change realFormOrthogonalHom L g (toRealForm L (v : L.obj.obj.carrier)) = toRealForm L ↑v
    rw [realFormOrthogonalHom_toRealForm, (mem_involutionFixedSubmodule_iff g).mp v.2])

/-- **A point of the fixed locus pairs with the image of a fixed lattice vector as with the
vector itself.** This is what lets the pairing lemmas below be stated for every point of
`M^σ ⊗ ℝ` instead of for the image of the fixed lattice: `σ` preserves the pairing, and it fixes
`z`. -/
theorem realForm_pairing_isometry_left_of_mem_fixedPart (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} (hz : z ∈ realFormFixedPart g) (y : L.obj.obj.carrier) :
    (realForm L).obj.pairing z (toRealForm L (g.1 y))
      = (realForm L).obj.pairing z (toRealForm L y) := by
  have h := realFormIsometry_pairing L g z (toRealForm L y)
  rw [mem_realFormFixedPart_iff] at hz
  rw [hz, realFormOrthogonalHom_toRealForm] at h
  exact h

/-- AEGS Lemma 3.8's "the intersection of the positive cone with `α^⊥` is the same as with
`α_J^⊥`", in the fixed case, for every point of `M^σ ⊗ ℝ`. -/
theorem realForm_pairing_folded_of_fixed_part (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} (_hz : z ∈ realFormFixedPart g)
    {y : L.obj.obj.carrier} (hy : g.1 y = y) :
    (realForm L).obj.pairing z (toRealForm L (foldedVector g y))
      = (realForm L).obj.pairing z (toRealForm L y) := by
  rw [foldedVector_of_fixed g hy]

/-- The same in the non-fixed case: the fold pairs by twice the root. -/
theorem realForm_pairing_folded_of_not_fixed_part (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} (hz : z ∈ realFormFixedPart g)
    {y : L.obj.obj.carrier} (hy : g.1 y ≠ y) :
    (realForm L).obj.pairing z (toRealForm L (foldedVector g y))
      = 2 * (realForm L).obj.pairing z (toRealForm L y) := by
  rw [foldedVector_of_not_fixed g hy, toRealForm_add, BilinModuleCat.pairing_add_right,
    realForm_pairing_isometry_left_of_mem_fixedPart g hz y]
  ring

/-- **The folded mirror is the mirror**, for every point of `M^σ ⊗ ℝ`. -/
theorem realForm_pairing_folded_eq_zero_iff_part (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} (hz : z ∈ realFormFixedPart g) (y : L.obj.obj.carrier) :
    (realForm L).obj.pairing z (toRealForm L (foldedVector g y)) = 0 ↔
      (realForm L).obj.pairing z (toRealForm L y) = 0 := by
  by_cases hy : g.1 y = y
  · rw [realForm_pairing_folded_of_fixed_part g hz hy]
  · rw [realForm_pairing_folded_of_not_fixed_part g hz hy, mul_eq_zero]
    constructor
    · rintro (h | h)
      · exact absurd h (by norm_num)
      · exact h
    · exact Or.inr

theorem realForm_pairing_folded_nonneg_iff_part (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} (hz : z ∈ realFormFixedPart g) (y : L.obj.obj.carrier) :
    0 ≤ (realForm L).obj.pairing z (toRealForm L (foldedVector g y)) ↔
      0 ≤ (realForm L).obj.pairing z (toRealForm L y) := by
  by_cases hy : g.1 y = y
  · rw [realForm_pairing_folded_of_fixed_part g hz hy]
  · rw [realForm_pairing_folded_of_not_fixed_part g hz hy]
    constructor <;> intro h <;> linarith

theorem realForm_pairing_folded_pos_iff_part (g : OrthogonalGroup L.obj)
    {z : (realForm L).obj.carrier} (hz : z ∈ realFormFixedPart g) (y : L.obj.obj.carrier) :
    0 < (realForm L).obj.pairing z (toRealForm L (foldedVector g y)) ↔
      0 < (realForm L).obj.pairing z (toRealForm L y) := by
  by_cases hy : g.1 y = y
  · rw [realForm_pairing_folded_of_fixed_part g hz hy]
  · rw [realForm_pairing_folded_of_not_fixed_part g hz hy]
    constructor <;> intro h <;> linarith

/-- The pairing of an invariant vector with the fold is the pairing with the root: this is the
step "the intersection of the positive cone with `α^⊥` is the same as with `α_J^⊥`" of AEGS
Lemma 3.8, in the fixed case. -/
theorem realForm_pairing_folded_of_fixed (g : OrthogonalGroup L.obj)
    (v : involutionFixedSubmodule g) {y : L.obj.obj.carrier} (hy : g.1 y = y) :
    (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier))
        (toRealForm L (foldedVector g y))
      = (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier)) (toRealForm L y) := by
  rw [foldedVector_of_fixed g hy]

/-- The same in the non-fixed case: the fold pairs by twice the root, which is why the *mirror*
and the two sides of the mirror are unchanged by folding and the edge weights of the folded
diagram are the normalized squares of `foldedVector`. -/
theorem realForm_pairing_folded_of_not_fixed (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    (v : involutionFixedSubmodule g) {y : L.obj.obj.carrier} (hy : g.1 y ≠ y) :
    (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier))
        (toRealForm L (foldedVector g y))
      = 2 * (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier)) (toRealForm L y) := by
  rw [foldedVector_of_not_fixed g hy, toRealForm_add, BilinModuleCat.pairing_add_right,
    realFormPairing_toRealForm, realFormPairing_toRealForm]
  rw [show (L.obj.obj.pairing (v : L.obj.obj.carrier) (g.1 y) : ℝ)
      = (L.obj.obj.pairing (v : L.obj.obj.carrier) y : ℝ) from by
    rw [pairing_isometry_left g hg ((mem_involutionFixedSubmodule_iff g).mp v.2) y]]
  ring

/-- **The folded mirror is the mirror**: an invariant vector pairs to zero with `α^I` exactly when
it pairs to zero with `α`. -/
theorem realForm_pairing_folded_eq_zero_iff (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    (v : involutionFixedSubmodule g) (y : L.obj.obj.carrier) :
    (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier))
        (toRealForm L (foldedVector g y)) = 0 ↔
      (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier)) (toRealForm L y) = 0 := by
  by_cases hy : g.1 y = y
  · rw [realForm_pairing_folded_of_fixed g v hy]
  · rw [realForm_pairing_folded_of_not_fixed g hg v hy, mul_eq_zero]
    constructor
    · rintro (h | h)
      · exact absurd h (by norm_num)
      · exact h
    · exact Or.inr

theorem realForm_pairing_folded_nonneg_iff (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    (v : involutionFixedSubmodule g) (y : L.obj.obj.carrier) :
    0 ≤ (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier))
        (toRealForm L (foldedVector g y)) ↔
      0 ≤ (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier)) (toRealForm L y) := by
  by_cases hy : g.1 y = y
  · rw [realForm_pairing_folded_of_fixed g v hy]
  · rw [realForm_pairing_folded_of_not_fixed g hg v hy]
    constructor <;> intro h <;> linarith

theorem realForm_pairing_folded_pos_iff (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    (v : involutionFixedSubmodule g) (y : L.obj.obj.carrier) :
    0 < (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier))
        (toRealForm L (foldedVector g y)) ↔
      0 < (realForm L).obj.pairing (toRealForm L (v : L.obj.obj.carrier)) (toRealForm L y) := by
  by_cases hy : g.1 y = y
  · rw [realForm_pairing_folded_of_fixed g v hy]
  · rw [realForm_pairing_folded_of_not_fixed g hg v hy]
    constructor <;> intro h <;> linarith

/-! ## The folding theorem for chamber cones (AEGS Lemma 3.8) -/

/-- **The folded roots cut out the trace of the chamber cone**: inside the invariant part of the
real form, the cone of the folded root set is the trace of the cone of the root set. This is the
step "the intersection of the positive cone `C(T_En)` with `α^⊥` is the same as with `α_J^⊥`" of
AEGS Lemma 3.8, with no hypothesis beyond the involution and the isometry property. -/
theorem mem_weylChamberCone_folded_iff (g : OrthogonalGroup L.obj)
    (t : (realForm L).obj.carrier) {z : (realForm L).obj.carrier}
    (hz : z ∈ realFormFixedPart g) (R : Set L.obj.obj.carrier) :
    z ∈ weylChamberCone L t (foldedRootImage g R) ↔ z ∈ weylChamberCone L t R := by
  rw [mem_weylChamberCone_iff, mem_weylChamberCone_iff]
  constructor
  · rintro ⟨hu, hc⟩
    exact ⟨hu, fun r hr => (realForm_pairing_folded_nonneg_iff_part g hz r).mp
      (hc _ ⟨r, hr, rfl⟩)⟩
  · rintro ⟨hu, hc⟩
    refine ⟨hu, fun s hs => ?_⟩
    obtain ⟨r, hr, rfl⟩ := hs
    exact (realForm_pairing_folded_nonneg_iff_part g hz r).mpr (hc r hr)

/-- The same for the interior cone. -/
theorem mem_rootInteriorCone_folded_iff (g : OrthogonalGroup L.obj)
    (t : (realForm L).obj.carrier) {z : (realForm L).obj.carrier}
    (hz : z ∈ realFormFixedPart g) (R : Set L.obj.obj.carrier) :
    z ∈ rootInteriorCone L t (foldedRootImage g R) ↔ z ∈ rootInteriorCone L t R := by
  rw [mem_rootInteriorCone_iff, mem_rootInteriorCone_iff]
  constructor
  · rintro ⟨hu, hc⟩
    exact ⟨hu, fun r hr => (realForm_pairing_folded_pos_iff_part g hz r).mp
      (hc _ ⟨r, hr, rfl⟩)⟩
  · rintro ⟨hu, hc⟩
    refine ⟨hu, fun s hs => ?_⟩
    obtain ⟨r, hr, rfl⟩ := hs
    exact (realForm_pairing_folded_pos_iff_part g hz r).mpr (hc r hr)

/-- **The folding theorem** (AEGS Lemma 3.8): let `R` be a wall set of a chamber of `W(M)`
(`IsChamberWithWalls`, `#23`) and `σ` an involution of `M`. Then, inside the invariant part of the
real form, the folded roots cut out exactly the chamber of any point of the interior cone of `R`:
the folded set is the wall set of that chamber of the invariant sublattice. -/
theorem chamberOf_folded_trace (g : OrthogonalGroup L.obj)
    (t : (realForm L).obj.carrier) (hpos : (integralSignature L).1 = 1)
    (ht : 0 < realFormQuadratic L t) (hR : IsChamberWithWalls L t R)
    {v : L.obj.obj.carrier} (hv : toRealForm L v ∈ rootInteriorCone L t R) :
    chamberOf L t (toRealForm L v) ∩ (realFormFixedPart g : Set (realForm L).obj.carrier) =
      rootInteriorCone L t (foldedRootImage g R) ∩
        (realFormFixedPart g : Set (realForm L).obj.carrier) := by
  rw [IsChamberWithWalls.chamberOf_eq L t hpos ht hR hv]
  ext w
  constructor
  · rintro ⟨hw, hz⟩
    exact ⟨(mem_rootInteriorCone_folded_iff g t hz R).mpr hw, hz⟩
  · rintro ⟨hw, hz⟩
    exact ⟨(mem_rootInteriorCone_folded_iff g t hz R).mp hw, hz⟩

end LeanCategories.Lattices.Valued
