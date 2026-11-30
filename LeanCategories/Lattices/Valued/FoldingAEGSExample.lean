/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.FoldingTdpE8DiagramAtDefinition37
public import LeanCategories.Lattices.Valued.FoldingTdpE8NoFoldDropped

/-!
# The published folded diagram of AEGS25 Figure 7 (cusp 2) (`#116`, T003)

A worked declaration from a published folded diagram: AEGS Lemma 3.9 and **Figure 7, "Folded
diagram for cusp 2"** (V. Alexeev, P. Engel, D. Z. Garza, L. Schaffler, *Compact moduli of
Enriques surfaces of degree 2*, Nagoya Math. J. 259 (2025), arXiv:2312.03638v2, **printed
pp. 593–594**; the ambient diagram is Figure 5's `(18,0,0)₁ = U ⊕ E₈²` and its relation (3.3),
**printed pp. 591–592**).

The published statement is Lemma 3.9: on `T_dP = (18,0,0)₁` consider the reflection
`J : α_k ↦ α_{20-k}` about the vertical line; then `T_dP^{J=1} ≃ U ⊕ E₈(2)` and the folded diagram
is Figure 7. In the block model of `FoldingEnriques.lean` (`Folding.lean`'s `involutionFixedSubmodule`,
`foldedVector`, `foldedRootSet` are Definition 3.3 and Definition 3.7 verbatim):

* `tdpFoldedE8Diagram` (`FoldingDiagram.lean`) is the `E₈`-block half of Figure 7: the eight folds
  `α_k + J α_k` of the eight `E₈` simple roots, whose Gram matrix is `2 · e8GramMatrix`;
* `tdpFoldedE8Diagram_edges_foldedRootSet` (`FoldingTdpE8DiagramAtDefinition37.lean`) identifies it
  with Definition 3.7's object, the diagram indexed by the surviving folds in `foldedRootSet`;
* `chamberOf_folded_trace_tdpE8` (`FoldingTdpE8NoFoldDropped.lean`) is Lemma 3.8's conclusion at
  that object, with **no** "no fold is dropped" hypothesis: the folded roots cut out, in the
  invariant part of the real form, exactly the trace of the ambient chamber cone.

The declaration here, `tdpFoldedE8Diagram_edges_cases`, computes that `E₈(2)` subdiagram: every
edge weight is `1` on the diagonal, `1/4` on an `E₈` edge and `0` on an orthogonal pair. The full
published diagram is completed by the companion quotient module.

## Rank bookkeeping: which lattice Figure 7 is about

AEGS Lemma 3.9 lives on `Tbar_dP = (18,0,0)₁ = U ⊕ E₈²`, of **rank 18**, and folds it to
`Tbar_En = U ⊕ E₈(2)`, of **rank 10**. The block model of `FoldingEnriques.lean` is *not* that
lattice: `T_dP = U ⊥ U(2) ⊥ E₈²` has rank 20, and its invariant lattice under `I = -I_En` has rank
12, `U ⊥ U(2) ⊥ Δ⁻E₈`. The two are related by AEGS Definition 3.5 (**printed p. 593**), the
quotient by a primitive isotropic vector `e`: for `e'` the isotropic vector of the `U(2)` summand,
`e'^⊥ ∩ U(2) = ℤ e'`, so `e'^⊥/e' = U ⊥ E₈² = Tbar_dP`, and on the fixed side `U ⊥ E₈(2) =
Tbar_En`; note `div(e') = 2`. The arithmetic closes: 20 − 2 = 18 and 12 − 2 = 10, the deleted
summand being `U(2)`.

So the folds of the eight `E₈` simple roots are a sub-diagram of Figure 7, not Figure 7. The
companion module `FoldingAEGSCuspQuotient.lean` constructs Definition 3.5's actual quotient and
completes the diagram. There `α_10` is the fixed white `(−2)` vertex and `α_9 + α_11` is the tenth
folded wall, of square `−4`; it is not undetermined. The isotropic relation vector `v` of (3.3) is
not a wall vertex: it is used to identify the fixed lattice with `U ⊕ E₈(2)`. In particular,
`α_10` is not isolated: its pairing with `α_1 + α_19` is `2`, giving the printed double edge.

## What this file does *not* claim

The chamber theorem of task T002 in its `IsChamberWithWalls` form (`FoldingChamberOfWallData.lean`,
`isChamberWithWalls_invariant_of_wall_data`) asks, beyond the diagram-level hypotheses discharged
here, for `hamb`: every negative reflective root of the ambient lattice is a `ℤ`-combination of the
walls with all coefficients of one sign (Vinberg's one-sign expansion). At the `E₈` block of
`T_dP` that hypothesis is **false**, and `FoldingTdpE8NotAChamber.lean` proves it
(`tdpURoot_not_combination`): the `(-2)`-root of the `U` summand is orthogonal to all eight
folded walls, so it is a `ℤ`-combination of them only with all coefficients zero. Lemma 3.9's
Figure 7 is the *whole* fixed lattice `U ⊕ E₈(2)`, with the two additional wall orbits `α_10` and
`α_9 + α_11`. The relation vector `v` is an isotropic lattice generator, not a third wall. The
companion module tabulates all of these roots from the two affine `E₉` halves. Nevertheless, the
`IsChamberWithWalls` form
is not instantiated at this diagram, and this file does not claim it. The complete quotient and
Coxeter diagram are in `FoldingAEGSCuspQuotient.lean`; constructing all ten walls still does not
prove `hsub` or the full 19-wall `hamb`, and no such chamber instantiation is claimed there either.

## References

* V. Alexeev, P. Engel, D. Z. Garza, L. Schaffler, Nagoya Math. J. 259 (2025), arXiv:2312.03638v2,
  §3.5 (relation (3.3), printed pp. 591–592), §3.7 (Definition 3.3, Lemma 3.4, Definition 3.7,
  Lemma 3.8, printed pp. 592–593), §3.8 (Lemma 3.9 and Figure 7, printed pp. 593–594).

## LC-09 record

`rg -n "tdpFoldedE8Diagram|Figure 7"` over `LeanCategories/` finds the diagram object, its edge
formula and the two identification theorems reused here, and no file citing Figure 7 as the
published example; `rg -n "edges_cases|finset.*edges"` finds no case analysis of a folded diagram's
edge weights. Mathlib at the pinned head has no folded diagram (see the LC-09 record of
`Folding.lean`). Nothing to port; the case analysis is `fin_cases` on the `E₈` Gram matrix.
-/

@[expose] public section

open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

/-- **The `E₈(2)` subdiagram of AEGS25 Figure 7 has only the `E₈(2)` weights**: `1` on the
diagonal, `1/4` across an `E₈` edge and `0` across an orthogonal pair. The full ten-vertex diagram,
including the additional white-black double edge, is computed in `FoldingAEGSCuspQuotient`. -/
theorem tdpFoldedE8Diagram_edges_cases (i j : Fin 8) :
    tdpFoldedE8Diagram.edges i j = 1 ∨ tdpFoldedE8Diagram.edges i j = 1 / 4 ∨
      tdpFoldedE8Diagram.edges i j = 0 := by
  rw [tdpFoldedE8Diagram_edges_formula, e8GramMatrix_eq]
  fin_cases i <;> fin_cases j <;>
    simp only [Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one] <;>
    norm_num

end LeanCategories.Lattices.Valued
