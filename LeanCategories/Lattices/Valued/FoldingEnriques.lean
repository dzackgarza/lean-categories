/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Lattices.Valued.FoldingEnriquesLattice

public import LeanCategories.Lattices.Valued.Folding
public import LeanCategories.Lattices.Valued.Standard
public import Mathlib.Data.Matrix.Basis

/-!
# Folding `T_dP` to `T_En`: the worked instance of AEGS §3.7

Alexeev, Engel, Garza and Schaffler, *Compact moduli of Enriques surfaces of degree 2*,
Nagoya Math. J. 259 (2025), arXiv:2312.03638v2, §3.7 (printed pp. 11–12), work with the lattice

`T_dP = U ⊕ U(2) ⊕ E₈ ⊕ E₈`, of rank `20` and signature `(2,18)`,

and the involution `I = -I_En` of it whose invariant part is the lattice `T_En = U ⊕ U(2) ⊕ E₈(2)`
(their Lemma 3.4: "Consider the lattice `T_dP` with the involution `I := -I_En …`, so that
`T_dP^{I=1} = T_En`"). This file builds that lattice from the block Gram matrix
(`tdpBlockGram`, `tdpLattice`), the involution as an element of the orthogonal group
(`tdpIsometry`, `tdpIsometry_mul_self`), and proves the two statements of the source that the
five folded diagrams of §3.8 rest on:

* `tdpIsometry_fixed_iff`: the invariant sublattice is the locus `e' = -e` of the two `E₈` blocks,
  i.e. `U ⊕ U(2) ⊕ Δ⁻(E₈)`, which is `U(2) ⊕ E₈(2)` up to the diagonal — the source's
  `T_dP^{I=1} = T_En`.
* `tdp_pairing_involution_self`: the source's displayed identity in the proof of Lemma 3.4,
  `α · I α = α² − (e + e')²`.
* `tdp_fold_square_of_orthogonal`: the case (3) conclusion of Lemma 3.4 — a vector of square `-2`
  orthogonal to its image has folded square `-4`, so it folds to a root of `T_En` and not of
  `T_dP`; it is the arithmetic that tells the five folded diagrams of the source which vertices
  survive the folding (`foldedRootSet` drops the ones whose fold vanishes).

The folded *diagrams* themselves (Figures 7, 8 of the source; Sterk's diagrams) are printed as
pictures and their nineteen- and twenty-two-vertex input diagrams are not tabulated in the text,
so only the folding arithmetic that produces them is formalized here; see the module docstring of
`Folding.lean` for the chamber-level theorem that the diagrams then feed.

## References

* V. Alexeev, P. Engel, D. Z. Garza, L. Schaffler, *Compact moduli of Enriques surfaces with a
  numerical polarization of degree 2*, Nagoya Math. J. 259 (2025), §3.7, Lemma 3.4 (printed
  pp. 11–12) and (4), the relation in `U ⊕ E₈²` (printed p. 11).
* E. B. Vinberg, *The groups of unit elements of certain quadratic forms*, Mat. Sb. 87 (1972), §1.

## LC-09 record

Searched the repository and Mathlib at the pinned head for the block lattices and for a matrix
splitting lemma before writing anything: `rg "hyperbolicPlaneGramMatrix|e8GramMatrix"` (both in
`Lattices/Valued/Standard.lean`, with `hyperbolicPlaneGramMatrix_isSymm`, `e8GramMatrix_isSymm`,
`e8GramMatrix_det`); `rg "toBilin'_fromBlocks|toBilin'_apply"` (no block-splitting lemma for
`Matrix.toBilin'` exists in Mathlib or here, so `toBilin'_fromBlocks_zero_apply` is proved
below); `rg "enriques|folding"` over `LeanCategories/` (nothing); `corpus/ambiguity-resolution-
source-map-for-issues-1-and-4.md` §I (the source ruling: "ADE->BC foldings via involutions",
invariants not coinvariants).
-/

@[expose] public section

open Matrix
open LeanCategories.Modules.Bilinear.Valued

namespace LeanCategories.Lattices.Valued

/-- The involution `I = -I_En` of `T_dP` as an element of the orthogonal group. -/
noncomputable def tdpIsometry : OrthogonalGroup tdpFiniteLattice.obj :=
  ⟨tdpSwapSignEquiv, tdpSwapSign_pairing⟩

@[simp] theorem tdpIsometry_apply (x : tdpFiniteLattice.obj.obj.carrier) :
    tdpIsometry.1 x = tdpSwapSign x := rfl

theorem tdpIsometry_mul_self : tdpIsometry * tdpIsometry = 1 := by
  apply Subtype.ext
  ext x
  change tdpSwapSign (tdpSwapSign x) = x
  exact tdpSwapSign_involutive x

/-! ## The invariant sublattice `T_En` and the arithmetic of AEGS Lemma 3.4 -/

/-- The `U ⊕ U(2)` part of a vector of `T_dP`. -/
abbrev tdpFirst (x : TdpIndex → ℤ) : Fin 2 ⊕ Fin 2 → ℤ := fun c => x (Sum.inl c)

/-- The first `E₈` block of a vector of `T_dP`. -/
abbrev tdpE8First (x : TdpIndex → ℤ) : Fin 8 → ℤ := fun j => x (Sum.inr (Sum.inl j))

/-- The second `E₈` block of a vector of `T_dP`. -/
abbrev tdpE8Second (x : TdpIndex → ℤ) : Fin 8 → ℤ := fun j => x (Sum.inr (Sum.inr j))

/-- **`T_dP^{I=1} = T_En`** (AEGS Lemma 3.4), function form: the vectors fixed by `I` are the
locus `e' = -e` on the two `E₈` blocks. -/
theorem tdpSwapSign_fixed_iff (x : TdpIndex → ℤ) :
    tdpSwapSign x = x ↔ ∀ j, x (Sum.inr (Sum.inr j)) = -x (Sum.inr (Sum.inl j)) := by
  constructor
  · intro h j
    have h1 : -x (Sum.inr (Sum.inr j)) = x (Sum.inr (Sum.inl j)) := by
      have hc := congrFun h (Sum.inr (Sum.inl j))
      rwa [tdpSwapSign_inr_inl] at hc
    exact (neg_eq_iff_eq_neg).mp h1
  · intro h
    funext c
    rcases c with c | j | j
    · rfl
    · rw [tdpSwapSign_inr_inl, h j, neg_neg]
    · rw [tdpSwapSign_inr_inr, h j]

/-- **`T_dP^{I=1} = T_En`**: the invariant sublattice of `I = -I_En` is `U ⊕ U(2) ⊕ Δ⁻(E₈)`,
i.e. `U(2) ⊕ E₈(2)` — the fixed locus of the two `E₈` blocks is their anti-diagonal. -/
theorem tdpIsometry_fixed_iff (x : tdpFiniteLattice.obj.obj.carrier) :
    x ∈ involutionFixedSubmodule (L := tdpFiniteLattice) tdpIsometry ↔
      ∀ j, x (Sum.inr (Sum.inr j)) = -x (Sum.inr (Sum.inl j)) := by
  rw [mem_involutionFixedSubmodule_iff, tdpIsometry_apply]
  exact tdpSwapSign_fixed_iff x

/-- The folded vector `α + I α` of a non-fixed vector lies in the invariant sublattice. -/
theorem tdpSwapSign_fold_fixed (x : TdpIndex → ℤ) :
    tdpSwapSign (x + tdpSwapSign x) = x + tdpSwapSign x := by
  funext c
  rcases c with c | (i | i) | (j | j) <;>
    simp [Pi.add_apply]

/-- **AEGS Lemma 3.4's identity** `α · I α = α² − (e + e')²`. -/
theorem tdp_pairing_involution_self (x : TdpIndex → ℤ) :
    Matrix.toBilin' tdpBlockGram x (tdpSwapSign x)
      = Matrix.toBilin' tdpBlockGram x x
        - Matrix.toBilin' e8GramMatrix (tdpE8First x + tdpE8Second x)
            (tdpE8First x + tdpE8Second x) := by
  simp only [tdpBlockGram, tdpU2Gram, tdpE8Gram, toBilin'_fromBlocks_zero_apply,
    tdpSwapSign_inl, tdpSwapSign_inr_inl, tdpSwapSign_inr_inr, toBilin'_neg_fun_right,
    toBilin'_add_left, toBilin'_add_right]
  rw [show Matrix.toBilin' e8GramMatrix (fun i => x (Sum.inr (Sum.inr i)))
        (fun i => x (Sum.inr (Sum.inl i)))
      = Matrix.toBilin' e8GramMatrix (fun i => x (Sum.inr (Sum.inl i)))
        (fun i => x (Sum.inr (Sum.inr i))) from
    toBilin'_symm e8GramMatrix e8GramMatrix_isSymm _ _]
  ring

/-- **AEGS Lemma 3.4, case (3)**: a vector of square `-2` orthogonal to its image folds to a
vector of square `-4` in the invariant sublattice `T_En` — a root of `T_En` that is not a root of
`T_dP`. The folded vector is `α + I α` (AEGS Definition 3.3), and it is `I`-fixed
(`tdpSwapSign_fold_fixed`). -/
theorem tdp_fold_square_of_orthogonal (x : TdpIndex → ℤ)
    (h2 : Matrix.toBilin' tdpBlockGram x x = -2)
    (h0 : Matrix.toBilin' tdpBlockGram x (tdpSwapSign x) = 0) :
    Matrix.toBilin' tdpBlockGram (x + tdpSwapSign x) (x + tdpSwapSign x) = -4 := by
  have hexp : Matrix.toBilin' tdpBlockGram (x + tdpSwapSign x) (x + tdpSwapSign x)
      = Matrix.toBilin' tdpBlockGram x x
        + 2 * Matrix.toBilin' tdpBlockGram x (tdpSwapSign x)
        + Matrix.toBilin' tdpBlockGram (tdpSwapSign x) (tdpSwapSign x) := by
    rw [toBilin'_add_left, toBilin'_add_right, toBilin'_add_right,
      toBilin'_symm tdpBlockGram tdpBlockGram_isSymm (tdpSwapSign x) x]
    ring
  have hiso : Matrix.toBilin' tdpBlockGram (tdpSwapSign x) (tdpSwapSign x)
      = Matrix.toBilin' tdpBlockGram x x := tdpSwapSign_pairing x x
  rw [hexp, hiso, h2, h0]
  ring

end LeanCategories.Lattices.Valued
