# Problem

- Scope: exactly `CuspPlaneLineCorrespondence.lean` and `MatrixElements.lean` at origin/main `d42cd094ebb6f924eeb1794da51eee5c13fbb55d`, Mathlib `e5c22707fb09aec4979c1180a35373a7ad3c365a`, Lean 4.37.0-rc1.
- Worktree HEAD at intake was the preserved red checkpoint `b759180beb3eb925d0337ac1d947e040d10427fb`; both owned source files were unchanged from origin/main. Other modified and untracked files belong to other workers.
- Expected: unchanged `planeMatrixEquiv`, `planeMatrixEquiv_apply_coe`, and `rank_map` declarations elaborate with the standard axiom closure.
- Actual: CI 46478100682 fails at `MatrixElements.lean:134` and `CuspPlaneLineCorrespondence.lean:717-722`.
- Governing requirement: feature 002 research D24 and task T131; a current-Mathlib break is repaired in source without changing the mathematical statements.

# Reproduction

- `.tmp/cusp-matrix-unfixed-MatrixElements-red.log` reproduces the CI diagnostic through direct elaboration under `flock .tmp/lean.lock`: `unfold Module.finrank` has no occurrence after `Matrix.rank` expands to `Cardinal.toNat cRank`.
- `.tmp/cusp-matrix-unfixed-CuspPlaneLineCorrespondence-red.log` reproduces all three CI diagnostics through direct elaboration under the same lock: the `ZSMul.toSMul`/`LinearMap.instSMul` mismatch at the equivalence and the two failed coerced-matrix reductions.
- Initial dependency failures were setup failures, not red regressions. Building `PolynomialElements` and `CuspPlaneIncidence` under the lock allowed both unchanged targets to reach the original errors.

# Public Contracts

- `Matrix.rank A` is `A.cRank.toNat`; `Matrix.finrank_range_mulVecLin A` identifies `Module.finrank R A.mulVecLin.range` with `A.rank` (`Mathlib/LinearAlgebra/Matrix/Rank.lean:131-150`).
- `rank_eq_of_equiv_equiv` gives cardinal rank equality for additively equivalent modules over bijectively identified semirings (`Mathlib/LinearAlgebra/Dimension/Basic.lean:245-249`).
- `LinearMap.toMatrixAlgEquiv_apply` computes entries through basis representation (`Mathlib/LinearAlgebra/Matrix/ToLin.lean:877-879`).
- Public documentation checked: <https://leanprover-community.github.io/mathlib4_docs/Mathlib/LinearAlgebra/Matrix/Rank.html> and <https://leanprover-community.github.io/mathlib4_docs/Mathlib/LinearAlgebra/Matrix/ToLin.html>.
- Reuse searches: `.tmp/cusp-matrix-corpus-search.log`; the repair will reuse the named public lemmas rather than introduce mathematical declarations.

# Repair Boundaries

- Matrix: rewrite both ranks as finite dimensions of the two column ranges, apply `rank_eq_of_equiv_equiv` to the existing `rangeEquiv e M`, then take `Cardinal.toNat`. Do not unfold `Module.finrank` before establishing that expression.
- Cusp: preserve the exact `generalLinearEquiv.symm.trans (Units.mapEquiv ...)` object. Pin the two scalar actions used by `AlgEquiv.toMulEquiv`; if coercion reduction still fails, prove the entry equality with the public `toMatrixAlgEquiv_apply` and `toMatrix_apply` APIs.

# Acceptance

- Reproduce both original diagnostics before editing implementation.
- Preserve every definition, equivalence, orbit-code construction, and theorem statement.
- Complete direct elaboration of both files, their combined Lake target build, and axiom reports for the three declarations and consumed public declarations.
- Commit only the red evidence boundary. No green commit, push, issue mutation, or self-acceptance.
