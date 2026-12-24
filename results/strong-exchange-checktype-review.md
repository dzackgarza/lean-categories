# Independent StrongExchange `checkType` repair review

**Verdict: aligned.**

Native Spec Kit run reviewed: `4e5321ef`. This was a fresh non-author, inspection-only review. I did not execute Lean, builds, tests, linters, workflow commands, or gates, and did not modify the reviewed worktree. I read the complete workflow contribution-alignment/review procedure, the current constitution and applicable local contribution guidance, `test-guidelines` and its policy material, and the three current Frontier skills.

## Attribution and exact scope

- `git rev-parse HEAD` gives `1d32145c0fc321f2b1da3815cfda6f14518cdd1f`.
- The direct-parent chain is exactly
  `9aba4509ef74b10f4b6ae42ba6326e844616784f` →
  `ef725f6d5ac94fa5fe0e2631462d80c3179ee172` →
  `1d32145c0fc321f2b1da3815cfda6f14518cdd1f`.
- The worktree is clean, including untracked files. The complete base-to-HEAD changed-file list consists of the one production audit file, StrongExchange-only probe/log evidence, and the associated build-timing artifacts. There are no unrelated attributable paths.
- The entire attributable Lean-production diff is one insertion at `LeanCategories/Tools/MathlibLintAudit.lean:5`:

  ```lean
  meta import all LeanCategories.ForMathlib.Coxeter.StrongExchange
  ```

  There is no added `nolint`, attribute, option, theorem, ignore, skip, or linter removal. All 13 existing `#lint` invocations remain at lines 12–24.
- `LeanCategories/ForMathlib/Coxeter/StrongExchange.lean` has SHA-256 `e71a5b6c48c738caee7f85d6d3f49a091f1d4efc46b458d16f53f4decb229f99` both at base and at the reviewed worktree. The base-owner-to-source-probe diff contains only the linter import and the appended probe commands; the declaration source is unchanged.
- `LeanCategories/All.lean`, `lakefile.toml`, `lake-manifest.json`, and `lean-toolchain` are byte-identical to base. Every dependency checkout HEAD matches its manifest revision, including Batteries `6a50729ce4cb000220a8ef08a3c9be23ce530798`. The recorded toolchain remains `leanprover/lean4:v4.37.0-rc1` and Mathlib remains `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`.
- Only local branch `wt-strong-exchange-checktype-repair` contains HEAD; it is not contained in another local branch. I did not fetch or make a remote-publication claim.

## Diagnosis and technical justification

The actual owners are unchanged private definitions at `StrongExchange.lean:229–230` (`reflectionSwapFun`), `:294–295` (`reflectionSwapHom`), and `:299–300` (`reflectionParity`). Their displayed stored equations are precisely the defining equations: the involution coordinate update, the `cs.lift` homomorphism, and the second coordinate of the homomorphism applied to `(t, 0)`, respectively. No involution or parity map was reformulated.

The retained evidence distinguishes declaration, equation, and context correctly:

1. `archives/results/StrongExchangeCheckTypeProbe.lean` appends the three literal `#check` commands and `#lint only checkType` to the unchanged owner copy. `results/strong-exchange-source-boundary.log:5–16` displays all three well-formed equations and reports zero errors; its metadata records terminal status 0. The ordinary unfixed `just loop StrongExchange.lean` baseline also has status 0.
2. The original aggregate-context probe differs from the repaired probe only by the new direct `import all`. `results/strong-exchange-checktype-red.log:12–20` is a genuine linter failure on exactly `reflectionParity.eq_1`, `reflectionSwapFun.eq_1`, and `reflectionSwapHom.eq_1`; its metadata and time record terminal status 1. It is not a missing-olean or helper invocation failure.
3. `results/strong-exchange-generated-inspection.log:12–45` enumerates the three actual stored `_private.LeanCategories.ForMathlib.Coxeter.StrongExchange.0...eq_1` declarations, all at module index 7709. `Lean.Meta.check` rejects each because its corresponding private owner is an unknown constant. This is not evidence of an ill-formed mathematical equation.
4. Batteries’ pinned `Batteries/Linter/Misc.lean:142–151` skips declarations recognized by `isAutoDecl`, then applies `isTypeCorrect` to the rest. `Batteries/Linter/Basic.lean:68–87` explains that private equation recognition depends on resolving the owning declaration and on `seesBodiesOf`; importing a definition without `import all` leaves such equations conservatively linted. Most decisively, `BatteriesTest/lint_privateEqnLemmasModule.lean:9–12` states that lint drivers import every module’s private data so these equations are recognized. The aggregate reaches StrongExchange indirectly through `All → Coxeter.Parabolic → StrongExchange` by ordinary public imports, so the direct audit-owned `import all` supplies the missing owner visibility at the correct boundary.
5. In the fixed context, `results/strong-exchange-inspection-green.log:12–30` enumerates the same three stored declarations and module index. Direct `Lean.Meta.check` prints `META.CHECK ACCEPTED` for each. The `AUTO` flag becoming true is therefore restoration of Batteries’ normal generated-equation classification, not the sole basis for green and not a suppression of an ill-typed declaration. The changed pretty-print aliases/ellipsis do not change the underlying stored declaration identities or their defining equations.

No required repair is hidden in the owner or toolchain: the owning source and its source-boundary equations already elaborate, while the failure mechanism is precisely the audit environment’s absent private-owner data. Changing the private mathematical definitions, editing Batteries, suppressing `checkType`, or updating dependencies would address the wrong layer. The one-line audit-context repair is the smallest root correction.

## Acceptance evidence and test quality

- The same aggregate focused selector changes from three errors in 18 + 2 declarations to zero errors in 41 + 41 declarations (`results/strong-exchange-probe-green.log:12–15`, status 0). The independent direct-import-only control also reports zero errors in 41 + 41 (`results/strong-exchange-imported-boundary.log:12–15`).
- The actual production file was run in place: `results/strong-exchange-audit-green-meta.log` records `just loop LeanCategories/Tools/MathlibLintAudit.lean` and terminal status 0. `results/strong-exchange-audit-green.log:48599–48650` contains 13 zero-error/“All linting checks passed” results, one for each actual source invocation. Library-wide `checkType` substantively covers 20,080 ordinary declarations plus 12,823 automatically generated ones; `:48652` and the time file record status 0, with 19.50 seconds elapsed.
- Green evidence was obtained on the implementation diff while its metadata named checkpoint `ef725f6d`, then that exact one-line diff was committed at `1d32145c`; there are no later Lean-source changes in the attributable chain. The retained current temporary aggregate and inspection probes are byte-identical to their committed green probe sources.
- `results/strong-exchange-module-green.log:1–14` and its metadata/time files record successful ordinary StrongExchange elaboration after the audit change, with 2,855 dependency jobs and status 0. Since no mathematical or declaration source changed, no new axiom check is needed for this import-only audit repair.
- The regression exercises the real audit import boundary, fails before the fix for the asserted reason, and passes afterward through both the focused selector and the actual audit program. The direct stored-equation checks prevent success-by-skip. No mock, fixture substitution, weakened assertion, or replacement of mathematical content is involved. Existing warnings in the logs are not silently converted into errors or used as the green claim.

### Corrections to supplied numerical prose (nonblocking)

Two numbers in the supplied summary are not what the artifacts say: there are **13**, not fourteen, actual linter calls and green results; and the actual audit dependency/build line reports **13,063 jobs**, not 6,461 (`results/strong-exchange-audit-green.log:48593`). These corrections do not alter the tested selector, source diff, diagnosis, or zero exit status, and require no production repair task.

## Remaining boundaries

This review does not claim a full-suite/CI run, a whole-main green, completion of publication, forward-merge into T005, or T005 delivery/acceptance. Those remain at their existing owner and milestone. No additional full phase gate, All rebuild, dependency update, mathematical reformulation, or unrelated test is required by this bounded contribution. Publication/forward-merge remains author-only, and final delivery must still recheck that this review and acceptance evidence cover the delivered result if integration changes relevant inputs.

aligned
