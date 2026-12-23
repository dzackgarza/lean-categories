# Independent contribution review — #244 focused AEGS elaboration

**Reviewed commit:** `c901ef2cd0a06dcc1756977581c54d7d732c92a4`
**Parent/base:** `58a9383e7132f854c55297bb9e6714b2d4c2dd44`

I verified that the candidate's parent is exactly the requested base and reviewed the complete 47-file diff, the changed source/configuration, the feature 006 acceptance plan, and every supplied evidence artifact. The worktree still has only its pre-existing untracked `.tmp/lean.lock` and `.tmp/modular-focused-elaboration/`; I did not alter source, run a workflow, or run full-library QC.

## Blocking engineering finding

### E1 — An added duplicate doc-comment opener breaks `WeylChambers` integration

**Site:** `LeanCategories/Lattices/Valued/WeylChambers.lean:763-769` (and final integration through `LeanCategories/All.lean:444`).

The candidate adds line 763 immediately before the pre-existing identical line 764:

```lean
/-- The finite ℤ-basis of the carrier of `L`, as data: the chosen basis of the free
/-- The finite ℤ-basis of the carrier of `L`, as data: the chosen basis of the free
ℤ-module `L.obj.obj.carrier`, reindexed over `Fin n`, `n` the rank. ...
...
noncomputable def carrierFinBasis := ...
```

Lean documentation comments use nested block-comment delimiters. Thus the second `/--` does not start a separate comment: it increments the nesting depth opened by the first. The close at line 768 only returns to depth 1. My delimiter scan from line 763 to EOF ends at depth 1, and the candidate full-file balance is 1 versus 0 at the base. This is the same nested behavior implemented by Lean's `finishCommentBlock` (`Lean/Parser/Basic.lean:537-560`). The result is an unterminated comment rather than harmless repeated prose, so this module no longer parses. This is an introduced, unrelated integration regression, not one of the explicitly allowed fixed-coordinate proof errors. The narrow successful AEGS closure does not import `WeylChambers`, which is why its logs cannot expose this defect.

**Required correction/evidence:** remove the added duplicate opener at line 763, preserving the original declaration documentation, then record a focused `just test-file LeanCategories/Lattices/Valued/WeylChambers.lean` result under the locked 60-second default after its actual dependencies are prepared. It must show that this parser regression is gone without substituting a different toolchain. Final integration remains the unchanged `just test` / `just test-ci` route.

## Checks that support the focused elaboration contribution

- **Declaration and statement preservation:** independent text comparison found contiguous exact moved spans of 426, 677, and 420 lines for `FoldingAEGSCuspQuotientBase`, `FoldingAEGSWalls`, and `FoldingAEGSFixedLattice` from the original quotient (including shared boundary lines). The lower extracted owners also retain exact source spans. Every original declaration name extracted from the nine modified former owners remains present in that owner's new public-import closure. No declaration statement, fixed basis order, or Gram entry was edited.
- **Regression meaning:** `FoldingAEGSCuspQuotientFixedTests.lean` is byte-identical at base and candidate: 1,638 bytes, SHA-256 `6b2745b636a0bc7acdeee794dd32c724033e8672842a491aaac981f455c0834f`. The central-pairing and Gram regression files differ only in their first import line; every assertion byte is unchanged. Those imports now name `FoldingAEGSWalls`, the actual owner of all declarations used by those tests. The tests still assert two explicit pairings and the 100-entry Gram relation respectively.
- **Actual narrower graph:** independently parsed project imports reproduce exactly 92 project modules at the base and 50 at the candidate starting from `FoldingAEGSCuspQuotient`, with every recorded edge matching. The base closure includes bare `Mathlib` through `VinbergE10Roots`; the candidate closure does not. This supports a real dependency reduction rather than a report-only split.
- **Lake and integration wiring:** `lakefile.toml:28-42` adds exactly four roots, and all four root modules exist. `defaultTargets` remains `['LeanCategories']`, and the existing `LeanCategories` target is unchanged. `justfile:75-89` leaves `test` and `test-ci` unchanged. `LeanCategories/All.lean:514-515` still imports both the compatibility quotient and fixed regression, so focused elaboration does not replace final integration. All 16 wall and 15 final `#print axioms` names resolve to declarations in the new owners.
- **Focused recipe:** `justfile:55-73` accepts one repository-relative Lean source, serializes with `.tmp/lean.lock`, applies a 60-second default bound, and invokes `scripts/build-timing.sh` on precisely `+<module>`. That script tees the complete Lake output and exits with Lake's status; errors are not filtered or converted to success.
- **Runtime green evidence:** the retained logs show quotient base success in 2.16 s, walls success in 24.77 s (23.0 s module elaboration), central-pairing regression success in 4.77 s, and Gram regression success in 6.48 s. The wall axiom target succeeds in 1.77 s and prints 16 reports, each with exactly `[propext, Classical.choice, Quot.sound]`.
- **Reuse evidence:** initial/no-op/doc-edit fixed-target logs return in 43.72/43.33/41.52 s. The no-op and doc-edit logs each show the fixed target being attempted while 30 dependency jobs are replayed and no module is reported `Built`. The six-line error-position shift independently reflects the documented source edit. All three stable-dependency TSVs are byte-identical. I also compared every one of the nine live `.olean` files to its row: SHA-256, size, device, inode, and nanosecond mtime all match exactly. All 17 evidence entries match the uncompressed byte counts and SHA-256 values in `manifest.json`.
- **No proof shortcut:** no `sorry`, project axiom, `native_decide`, or new diagnostic-suppression option occurs in the added mathematical modules.

## Allowed remaining mathematical errors (not engineering findings)

The fixed-coordinate logs consistently contain the allowed `Trans Eq Eq ?m` calc error and three deterministic heartbeat failures. At the final source they are `FoldingAEGSFixedLattice.lean:278`, `:369`, `:385`, and `:418`. The unchanged fixed regression returns the same prerequisite errors in 41.72 s, and the final axiom target returns them in 38.52 s without falsely emitting a report. These are preserved proof obligations and satisfy the requested quick, correct red behavior; they are distinct from E1.

## Independent execution limits

I started no Lean process and no full-library QC. The evidence above comes from independent source, graph, checksum, metadata, and complete-log inspection. The currently available unconfigured `lake` reports Lean 4.33.1 while the candidate pins 4.37.0-rc1 and the expected per-project `~/.elan` is empty, so I did not substitute a different toolchain for an acceptance run. A fresh post-correction focused run is specifically required for E1.

tasks_appended
