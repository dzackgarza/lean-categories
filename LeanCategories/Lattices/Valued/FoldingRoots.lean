module

public import LeanCategories.Lattices.Valued.OrthogonalGroup
public import LeanCategories.Lattices.Valued.RootCoxeterDiagram

/-! # Fixed vectors and folded-root sets of a lattice involution -/


@[expose] public section

open LeanCategories.Algebra
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

variable {L : FiniteProjectiveLatticeCat ℤ ℤ}

/-! ## The invariant part of an involution -/

/-- The action of an isometry on the carrier, as a `ℤ`-linear map. -/
noncomputable def isometryLinearMap (g : OrthogonalGroup L.obj) :
    L.obj.obj.carrier →ₗ[ℤ] L.obj.obj.carrier :=
  (g.1 : L.obj.obj.carrier ≃ₗ[ℤ] L.obj.obj.carrier).toLinearMap

@[simp] theorem isometryLinearMap_apply (g : OrthogonalGroup L.obj)
    (x : L.obj.obj.carrier) : isometryLinearMap g x = g.1 x := rfl

/-- **The fixed sublattice** `M^σ`: the invariant part of the lattice under an involution. It is
the kernel of `σ - 1`, hence saturated: `M^σ` contains no vector whose nonzero multiple it
contains. -/
noncomputable def involutionFixedSubmodule (g : OrthogonalGroup L.obj) :
    Submodule ℤ L.obj.obj.carrier :=
  LinearMap.ker (isometryLinearMap g - 1)

theorem mem_involutionFixedSubmodule_iff (g : OrthogonalGroup L.obj)
    {x : L.obj.obj.carrier} : x ∈ involutionFixedSubmodule g ↔ g.1 x = x := by
  rw [involutionFixedSubmodule, LinearMap.mem_ker]
  change isometryLinearMap g x - x = 0 ↔ g.1 x = x
  rw [isometryLinearMap_apply, sub_eq_zero]

/-- **The folded vector** (AEGS Definition 3.3): `α^I = α` if `α` is fixed by the involution and
`α^I = α + I α` otherwise. -/
noncomputable def foldedVector (g : OrthogonalGroup L.obj) (x : L.obj.obj.carrier) :
    L.obj.obj.carrier := by
  classical
  exact if g.1 x = x then x else x + g.1 x

theorem foldedVector_of_fixed (g : OrthogonalGroup L.obj) {x : L.obj.obj.carrier}
    (hx : g.1 x = x) : foldedVector g x = x := by
  classical exact ite_eq_left hx

theorem foldedVector_of_not_fixed (g : OrthogonalGroup L.obj) {x : L.obj.obj.carrier}
    (hx : g.1 x ≠ x) : foldedVector g x = x + g.1 x := by
  classical exact ite_eq_right hx

/-- An involution of the lattice is an involution of its carrier. -/
theorem isometry_apply_apply (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    (x : L.obj.obj.carrier) : g.1 (g.1 x) = x := by
  have hh : (g.1 : L.obj.obj.carrier ≃ₗ[ℤ] L.obj.obj.carrier) * g.1 = 1 := by
    simpa using congrArg (fun e : OrthogonalGroup L.obj =>
      (e.1 : L.obj.obj.carrier ≃ₗ[ℤ] L.obj.obj.carrier)) hg
  calc g.1 (g.1 x) = (g.1 * g.1) x := rfl
    _ = (1 : L.obj.obj.carrier ≃ₗ[ℤ] L.obj.obj.carrier) x := by rw [hh]
    _ = x := rfl

/-- **`α^I` lies in the invariant sublattice** (AEGS Definition 3.3, "we call the following
vector `α^I ∈ Λ^{I=1}`"). -/
theorem foldedVector_mem_fixed (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    (x : L.obj.obj.carrier) : foldedVector g x ∈ involutionFixedSubmodule g := by
  rw [mem_involutionFixedSubmodule_iff]
  by_cases hx : g.1 x = x
  · rw [foldedVector_of_fixed g hx]; exact hx
  · rw [foldedVector_of_not_fixed g hx, map_add, isometry_apply_apply g hg, add_comm]

/-- The folded vector depends only on the orbit of the involution: this is what makes the folded
diagram's vertex set the set of orbits. -/
theorem foldedVector_invariant (g : OrthogonalGroup L.obj) (hg : g * g = 1)
    (x : L.obj.obj.carrier) : foldedVector g (g.1 x) = foldedVector g x := by
  by_cases hx : g.1 x = x
  · rw [hx, foldedVector_of_fixed g hx]
  · have hx' : g.1 (g.1 x) ≠ g.1 x := by
      rw [isometry_apply_apply g hg]
      exact fun h => hx h.symm
    rw [foldedVector_of_not_fixed g hx', foldedVector_of_not_fixed g hx,
      isometry_apply_apply g hg, add_comm]


/-! ## The folded root set and its diagram -/

/-- The folded root family (AEGS Definition 3.7): the folded vectors of a root family. -/
noncomputable def foldedRootFamily (g : OrthogonalGroup L.obj) {ι : Type*}
    (r : ι → L.obj.obj.carrier) : ι → L.obj.obj.carrier :=
  fun i => foldedVector g (r i)

/-- The **image** of a root set under folding: the set of folded vectors `α^J`, `α ∈ R`. This is
not Definition 3.7's folded root set — it also contains the folds that are not roots of `M^σ`; that
filter is `foldedRootSet` below. -/
noncomputable def foldedRootImage (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier) :
    Set L.obj.obj.carrier :=
  foldedVector g '' R

/-- **Definition 3.7's folded root set** (AEGS printed p. 12): "the diagram with the vectors `α^J`
for the roots `α` in `G` for which the folded vectors `α^J` happen to be roots of `Λ^{J=1}`". The
three conditions are exactly "`α^J` is a root of `M^σ`": it is a fold of a root of `R`, it has
negative square, and its reflection is integral on `M^σ`. Nothing here is assumed — a fold that
fails the last two conditions is *dropped*, which is what makes the folded diagram smaller than the
diagram it comes from. -/
noncomputable def foldedRootSet (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier) :
    Set (involutionFixedSubmodule g) :=
  {v | (v : L.obj.obj.carrier) ∈ foldedRootImage g R ∧
    L.obj.obj.pairing (v : L.obj.obj.carrier) (v : L.obj.obj.carrier) < 0 ∧
    ∀ x : involutionFixedSubmodule g,
      L.obj.obj.pairing (v : L.obj.obj.carrier) (v : L.obj.obj.carrier) ∣
        2 * L.obj.obj.pairing (v : L.obj.obj.carrier) (x : L.obj.obj.carrier)}

theorem mem_foldedRootSet_iff (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier)
    (v : involutionFixedSubmodule g) :
    v ∈ foldedRootSet g R ↔
      (v : L.obj.obj.carrier) ∈ foldedRootImage g R ∧
        L.obj.obj.pairing (v : L.obj.obj.carrier) (v : L.obj.obj.carrier) < 0 ∧
        ∀ x : involutionFixedSubmodule g,
          L.obj.obj.pairing (v : L.obj.obj.carrier) (v : L.obj.obj.carrier) ∣
            2 * L.obj.obj.pairing (v : L.obj.obj.carrier) (x : L.obj.obj.carrier) :=
  Iff.rfl

/-- A folded root in the sense of Definition 3.7 is a vector of the folded image. -/
theorem foldedRootSet_subset_image (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier) :
    Set.range (fun v : {v // v ∈ foldedRootSet g R} => ((v.1 : involutionFixedSubmodule g) :
      L.obj.obj.carrier)) ⊆ foldedRootImage g R := by
  rintro x ⟨v, rfl⟩
  exact ((mem_foldedRootSet_iff g R v.1).mp v.2).1

/-- **The folded root set is a set of negative square vectors** — by construction, not by
hypothesis: this is the field of `IsChamberWithWalls` that folding does supply. -/
theorem foldedRootSet_negSquare (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier)
    {v : involutionFixedSubmodule g} (hv : v ∈ foldedRootSet g R) :
    L.obj.obj.pairing (v : L.obj.obj.carrier) (v : L.obj.obj.carrier) < 0 :=
  ((mem_foldedRootSet_iff g R v).mp hv).2.1

/-- The folded root set is a set of reflective vectors of `M^σ` — again by construction. -/
theorem foldedRootSet_isReflective (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier)
    {v : involutionFixedSubmodule g} (hv : v ∈ foldedRootSet g R) :
    ∀ x : involutionFixedSubmodule g,
      L.obj.obj.pairing (v : L.obj.obj.carrier) (v : L.obj.obj.carrier) ∣
        2 * L.obj.obj.pairing (v : L.obj.obj.carrier) (x : L.obj.obj.carrier) :=
  ((mem_foldedRootSet_iff g R v).mp hv).2.2

theorem foldedRootImage_range (g : OrthogonalGroup L.obj) {ι : Type*}
    (r : ι → L.obj.obj.carrier) :
    foldedRootImage g (Set.range r) = Set.range (foldedRootFamily g r) := by
  ext x
  constructor
  · rintro ⟨y, ⟨i, rfl⟩, rfl⟩
    exact ⟨i, rfl⟩
  · rintro ⟨i, rfl⟩
    exact ⟨r i, ⟨i, rfl⟩, rfl⟩

/-- **The folded Coxeter diagram of a root family with negative-square folds** (AEGS Definition
3.7 on a family whose folds all survive): the normalized pairing-square edge weights. The version
that needs no such hypothesis, because it is indexed by `foldedRootSet` itself, is
`foldedDiagramOfRoots` below. -/
noncomputable def foldedCoxeterDiagram (g : OrthogonalGroup L.obj) {ι : Type*}
    (r : ι → L.obj.obj.carrier)
    (hr : ∀ i, L.obj.obj.pairing (foldedRootFamily g r i) (foldedRootFamily g r i) < 0) :
    CoxeterDiagram ι :=
  coxeterDiagramOfRoots L (foldedRootFamily g r) hr

/-- **The folded diagram** (AEGS Definition 3.7): the Coxeter diagram of the folded root set, with
one vertex per surviving fold and the normalized pairing-square edge weights. Its index type is
`{v // v ∈ foldedRootSet g R}`, so the dropped folds are not vertices and **no** negative-square
hypothesis is needed: each vertex carries its own. -/
noncomputable def foldedDiagramOfRoots (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier) :
    CoxeterDiagram {v : involutionFixedSubmodule g // v ∈ foldedRootSet g R} :=
  coxeterDiagramOfRoots L
    (fun v => ((v.1 : involutionFixedSubmodule g) : L.obj.obj.carrier))
    (fun v => foldedRootSet_negSquare g R v.2)

theorem foldedDiagramOfRoots_edges (g : OrthogonalGroup L.obj) (R : Set L.obj.obj.carrier)
    (i j : {v : involutionFixedSubmodule g // v ∈ foldedRootSet g R}) :
    (foldedDiagramOfRoots g R).edges i j =
      coxeterDiagramOfRootsEdges L
        (fun v : {v // v ∈ foldedRootSet g R} =>
          ((v.1 : involutionFixedSubmodule g) : L.obj.obj.carrier)) i j :=
  rfl

theorem foldedCoxeterDiagram_edges (g : OrthogonalGroup L.obj) {ι : Type*}
    (r : ι → L.obj.obj.carrier)
    (hr : ∀ i, L.obj.obj.pairing (foldedRootFamily g r i) (foldedRootFamily g r i) < 0)
    (i j : ι) :
    (foldedCoxeterDiagram g r hr).edges i j = coxeterDiagramOfRootsEdges L
      (foldedRootFamily g r) i j :=
  rfl


end LeanCategories.Lattices.Valued
