# Independent read-only mathematical review — #244 / 2cb978b1

**Reviewed SHA:** `2cb978b1cd4722dba0efb77ee4a5217bf529acff`.

**Scope and method:** reviewed the actual worktree source and contribution from `58a9383e`, with `d950545c` and `8515c801` history; AEGS v2 Definition 3.5, Lemma 3.9 and Figure 7; issue #244; proof and regression content; FE-01; import/export structure; and committed red/green evidence. No source edits, repairs, publication, workflow advancement, delegation, full QC, or new Lean replay. The worktree has no tracked changes; only the pre-existing untracked `.tmp/lean.lock` and `.tmp/modular-focused-elaboration/` remain.

## Findings

No unresolved mathematical or engineering finding.

### 1. Actual quotient, involution, complete walls

- `FoldingAEGSCuspQuotientBase.lean:92-140` constructs the genuine perpendicular/kernel quotient, not a block substitute. The coordinate representative and induced form are proved at `:154-225`; bijectivity is proved at `:240-339`. Its Gram is literally `U + E8^2` at `:139-140`.
- The induced involution is the reduction of the cusp-stabilizing isometry at `:355-426`; its action on classes and involution law are proved, not assumed.
- `FoldingAEGSWalls.lean:18-48` gives all 19 ambient roots with source-coordinate permutation `[2,1,3,4,5,6,7,8,0]`. The ten folds and every pairing are computed at `:277-420`; all diagram edge weights are at `:422-456`; exact folded-root-set equality is at `:664-691`.
- The unchanged central regression checks the contrasting values 2 and 0. `FoldingAEGSGramRegression.lean:7-24` independently asserts all 100 ordered Figure 7 pairings. Independent integer reconstruction from the source matrices matched all 100 entries, including `(alpha10, alpha9+alpha11)=2` and `(alpha10, alpha1+alpha19)=0`, and both relation identities.

### 2. Ten-element fixed basis and literal induced form

- The selected generators and their integral coordinates are at `FoldingAEGSFixedLattice.lean:27-98`. The ten generators are central `alpha10`, the relation vector, and the first eight folds, with the preserved `[1,0,2,3,4,5,6,7]` fold order.
- The coordinate matrices are both proved inverse at `:100-145`; expansion and generation are at `:147-329`; surjectivity and injectivity give a genuine linear equivalence at `:280-329`. The literal induced pairing is proved at `:332-421`, with full double-sum/scalar expansion at `:360-408`.
- Independent arithmetic matched the literal fixed Gram and both coordinate matrices exactly. The source-to-simple matrix has determinant `-1`, its inverse is the displayed coordinate matrix, and the fixed Gram has determinant `-256`, as expected for `U + E8(2)`. All ten generators satisfy the swap-sign fixedness equation. Thus the proof covers the full fixed lattice, not merely the index-two folded-root span.

### 3. New repairs and semantic/export preservation

- The quotient expansion at `FoldingAEGSFixedLattice.lean:259-278` now uses explicitly typed `Eq.trans` ending in `tdpCuspClassEquiv.apply_symm_apply`; its calc has the correct direction from the generator sum to the original class.
- Pair expansion at `:365-408` first distributes over left/right sums and then applies exact scalar laws in the same argument. No equality is reversed and no extra hypothesis is introduced.
- `Arithmetic.lean:109-127` holds exactly one copy each of `pairing_sum_left`, `pairing_sum_right`, and `pairing_sum_sum`; their declaration texts are byte-identical to those removed from `RootBase`. They remain publicly reachable through `RootSystem -> RootLattice -> SimplyLaced`, and `RootBase` elaborates. No instance was added or changed.
- A normalized source comparison found all 105 original quotient theorem signatures unchanged across the split modules. The fixed basis, generator order, Gram, coordinate matrices and all six regression assertion bodies are unchanged; the two other regressions changed only their first import. No `native_decide`, `sorry`, new axiom, diagnostic suppression, statement assumption, export, or integration-target change was found.
- Independent import traversal reproduced every edge and exactly 50 project modules. `lakefile.toml`, `justfile`, `LeanCategories.lean`, `LeanCategories/All.lean`, and final integration wiring are unchanged since `8515c801`.

### 4. FE-01 boundary

All six private bilinear helpers remain together at `FoldingEnriquesLattice.lean:37-66`. Their block consumers, projections, and public theorems are together at `:229-279`; each affected public declaration occurs exactly once. `tdpE8First` and `tdpE8Second` occur only at `:239-242`. The facade imports this owner at `FoldingEnriques.lean:7`. The six committed FE-01 green logs and 16 wall axiom reports remain valid, with no error diagnostics and only standard axioms.

### 5. Actual elaboration and red/green evidence

- Retained red logs show the old calc `Trans` failure and three scalar/sum heartbeat failures; the final logs build the same fixed module, byte-identical regression, and final axiom target successfully.
- `fixed-math-elaboration-success.log.gz`: fixed module built, exit 0, 38.71 s.
- `fixed-math-regression-success.log.gz`: FixedTests built, exit 0, 2.27 s.
- `rootbase-reexport-success.log.gz`: Arithmetic and RootBase built, exit 0, 10.39 s.
- `fixed-math-noop-success.log.gz`: fixed module and 30 dependency jobs replayed, no build, zero timed module jobs, exit 0 (about 1.18 s).
- `fixed-math-final-axioms-success.log.gz`: all 15 names exactly match `FoldingAEGSCuspQuotientAxioms.lean:13-27`, and each full report is exactly `[propext, Classical.choice, Quot.sound]`.
- All 44 manifest entries match their uncompressed byte counts and SHA-256 values. The seven final compressed artifacts are byte-identical to their corresponding raw `.tmp` files. The pinned executable reports Lean 4.37.0-rc1 and the reviewed fixed `.olean` embeds 4.37.0-rc1.
- A replay was unnecessary: these logs match the raw artifacts and the exact reviewed source, with no tracked source changes since the evidence commit.

## Missing evidence / boundary

No mathematical evidence is missing for this local acceptance checkpoint. No new full `just test`, full QC, or final CI result was run or reviewed, and none is claimed here. Final CI remains a separate publication/integration decision under the coordinator; unrelated `Algebra.Exact` and algebraic-geometry failures are not attributed to this unit. This is not a claim of unrelated-main green status.

**Verdict: aligned**
