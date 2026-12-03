# Contribution-alignment audit, iteration 3 — T031 / issue #187

**Verdict: `tasks_appended`.**

The immediate prior blocker is closed: instance-free concrete finite types can no longer pass unnamed, and the previous wrapped-`Fin`, alias/Bool, and test-quality defects remain closed. The final committed-tree evidence is valid. One separate acceptance defect remains in the repaired validator: **a valid zero-object `Discrete Empty` row with no names is rejected**. This is a reachable public-boundary counterexample in the same finite-shape contract, not a request for an invented production row.

## 1. Blocking finding T031-FINAL-01: zero-object shapes other than `PEmpty`/`Fin 0` are refused

### Governing contract

- `specs/001-catalogue-inputs-for-the-cas/spec.md:490-495` (FR-014) requires a name for each object of every registered finite limit/colimit shape. For a zero-object shape this requirement is satisfied by zero names.
- `specs/001-catalogue-inputs-for-the-cas/tasks.md:91-94` assigns that field and its real registry tests to T031.
- `LeanCategories/Catalogue/Registry/Entry.lean:103-107` explicitly says `objectNames` is **“Empty for zero-object shapes”** and that registration checks eligibility and completeness.
- `data-model.md:19` requires each declared name to denote an object of the shape. An empty array vacuously meets that condition for an empty index.
- Frontier source-first/sibling review requires checking the zero case and parallel representations, not only the selected `PEmpty` fixture.

### Reachable counterexample

The following is a real declaration at the same public registration boundary as the committed fixtures (shown here as the minimal regression, not executed by this read-only auditor):

```lean
noncomputable def emptyLimit (F : Discrete Empty ⥤ Type) : LimitCone F :=
  Limits.Registration.setsDiagramLimit F

let row : LimitEntry :=
  { id := ⟨"lim.shape_name_tests.empty"⟩, category := CategoryId.sets
    shape := "empty", declaration := ``emptyLimit }
-- Expected: addSemanticEntryCheckedResult (.limit row) returns .ok (), with no names required.
```

Mathematically `Empty` has no objects; Mathlib provides `Empty.instIsEmpty : IsEmpty Empty` at `.lake/packages/mathlib/Mathlib/Basic/IsEmpty/Defs.lean:29-34`. The declaration has exactly the same form as the accepted `aliasedEmptyLimit` fixture at `LimitShapeNameTests.lean:52-57`, substituting the standard `Empty` type for `PEmpty`.

The final `validateLimitObjectNamesResult` nevertheless rejects it:

1. `Semantic.lean:2157-2161` handles only an index with metavariables; `Discrete Empty` is static.
2. `Semantic.lean:2162-2166` accepts zero names only when the normalized base is exactly `PEmpty`.
3. The walking-shape branches do not match, and `Semantic.lean:2193-2198` handles only `Discrete (Fin n)` (which covers `Fin 0`, not `Empty`).
4. If `Finite (Discrete Empty)` synthesizes, `Semantic.lean:2199-2201` returns `finiteShapeWithoutNamingScheme`. If it does not synthesize, `Empty` has no sound `Infinite` witness, so `Semantic.lean:2203-2212` reaches the same error. There is no successful third alternative.

Thus the actual public result is `.error (.finiteShapeWithoutNamingScheme row.id)`, although the empty naming field is complete. This is a false rejection of valid mathematics introduced/retained by the naming validator. It does not weaken the useful fail-closed rule: an `IsEmpty` witness proves the exceptional zero-object case, while an arbitrary finite two-element type still has no naming scheme and must be refused.

### Smallest correction

Reuse the carrier/base dispatch already used for `Infinite` at `Semantic.lean:2203-2207`, and before the generic `Finite` refusal add an `IsEmpty carrier` branch. On success, call `validateExpectedLimitObjectNamesResult e index #[]` and return. That both accepts the valid empty row and rejects any supplied label with the structured `wrongObjectCount actual 0` outcome. Leave the current `Finite` and `Infinite` branches unchanged.

Add at the real `addSemanticEntryCheckedResult` boundary:

- a bare `Discrete Empty` row expecting `.ok ()`;
- the same row with one label expecting `.error (.wrongObjectCount id 1 0)` and the correct row ID.

Preserve a before-repair red run (the first case fails for the owned reason) and post-repair green using the existing focused `LimitShapeNameTests.lean` selector, plus the committed-tree Catalogue closure. No new production row, new search, whole-library gate, or schema change is needed.

The final green log `build-logs/69745dbd99dc-20261203T041537.285079998Z.log:1349,3516-3519` proves the existing suite, but it contains no `Empty` regression and therefore cannot close this counterexample.

## 2. The immediate prior no-instance blocker is genuinely closed

The final control flow at `Semantic.lean:2155-2212` was checked branch by branch:

- Aliases are normalized using `whnf` under `.all` before `PEmpty` and `Fin` dispatch; the walking shapes use definitional equality.
- Every recognized walking shape returns only after exact count/label/declaration validation (`2103-2117`).
- Static `Discrete (Fin n)` returns only after exact count, bound, unwrapped declaration type, and actual finite value checks (`2125-2147`). No `Fin n` unnamed fall-through remains.
- For any other index, successful `Finite` synthesis returns `finiteShapeWithoutNamingScheme`, even with empty or nonempty names (`2199-2201`).
- Otherwise, only a synthesized `Infinite` witness permits an unnamed otherwise-unrecognized static shape. For `Discrete T`, the witness is synthesized on the normalized base `T`, correctly avoiding the absent `Infinite (Discrete Nat)` instance (`2203-2211`). A nonempty array on an infinite index is `unsupportedNamingScheme`.
- Failure of both syntheses is now also `finiteShapeWithoutNamingScheme` (`2212`), not success.

Consequently:

| Input class | Final outcome | Assessment |
| --- | --- | --- |
| correctly named `Discrete (Fin 3)` and its alias | accepted after all three actual values validate | closed |
| bare aliased `Fin 3` | `wrongObjectCount 0 3` | closed |
| bare/named `Discrete Bool` | `finiteShapeWithoutNamingScheme` | closed |
| bare/named instance-free `TwoObjectIndex` | `finiteShapeWithoutNamingScheme` | closed |
| generic arbitrary-`J` rows | empty allowed; nonempty `nonStaticIndex` | preserved |
| bare `Discrete Nat` | accepted via `Infinite Nat` on the base | preserved |
| partially named `Discrete Nat` | `unsupportedNamingScheme` | preserved |
| bare `Discrete Empty` | `finiteShapeWithoutNamingScheme` | **incorrect; finding above** |

Requiring `Infinite` for an otherwise unknown static shape is a sound fail-closed contract. `Infinite α` is defined by `¬Finite α` (`Mathlib/Basic/Finite/Defs.lean:132-166`), so success is positive evidence that the finite naming obligation does not apply; failure to synthesize `Finite` is not positive evidence of infinitude. This may conservatively reject a nonfinite type lacking an instance, but it does not falsely admit a finite row. It also does not demand an arbitrary enumeration for `TwoObjectIndex`; both its bare and deliberately named forms are refused, as the contract intends.

`addSemanticEntryCheckedResult` validates `.limit` naming before `persistSemanticEntry` (`Semantic.lean:3268-3278`), and `validateLimit` repeats the check at `2303-2308`. The only normal write into `semanticExt` occurs afterward at `3264`; `normalized_registry` goes through the exception-based wrapper at `3281-3298`. The two arbitrary-`J` production rows therefore survive without allowing a static unnamed finite row to persist.

## 3. Earlier defects and test-quality review

### Wrapped `Fin`, outside names, and real mathematical oracle

- `LimitShapeNameTests.lean:103-117` resolves the written `one` through the production pullback row, builds the actual `setsPullback` cone, and compares its leg at that written resolution with its leg at Mathlib's `WalkingCospan.one`. This is a real cone-leg equality, not string storage.
- `:119-136` checks `Fan.proj left` against `Cone.π.app (Discrete.mk WalkingPair.left)` on the real product; `:138-163` performs the corresponding real `Fin 3` value check at index `2`.
- Pinned Mathlib independently defines `Fan.proj p j := p.π.app (Discrete.mk j)` at `.lake/packages/mathlib/Mathlib/CategoryTheory/Limits/Shapes/Products.lean:68-74`, and `Discrete` is intentionally a wrapper, not a synonym, at `CategoryTheory/Discrete/Basic.lean:48-58`. These are independent mathematical oracles for the unwrapped/wrapped distinction.
- `:196-205` rejects the pre-wrapped `wrappedZero : Discrete (Fin 3)` through the public registration path with `.wrappedFiniteObject id "0"`. `:185-194` separately rejects a wrong real finite value. `:165-183` checks exact structured unknown-label and outside-object refusals, including payloads and row identity.

### Structured failure contract

The final test file contains no `try`, `catch`, exception stringification, `splitOn`, diagnostic-message predicate, mock, skip, or masked assertion. The previous four ad-hoc cases are now typed `ExceptT` matches on `resolveLimitObjectNameResult` and `addSemanticEntryCheckedResult`. `.error _` alternatives throw a test error rather than accepting a default, and string literals inside constructors such as `.unknownLabel id "outside"` are structured payloads, not diagnostic text matching.

Positive registration controls cover a valid finite row, alias, empty alias, and `Nat`; negative controls assert exact structured count/value/wrapper/finite/infinite outcomes. The assertions distinguish wrong implementations at real public/production boundaries and use representative finite, nonfinite, empty, and custom types. No test was deleted or merged, so the cleanup decision table/mutation batch is not triggered; the four rewrites preserve and strengthen the original proof burden, with red/green evidence.

The pre-existing `try`/`catch` helper in `Semantics/Limits/Registration.lean` was not introduced or changed by this contribution and is not evidence for the new tests.

## 4. Evidence inspected and evidence-reuse decision

### Latest no-instance red/green and final committed closure

- **Committed red:** `build-logs/0ed1535c76e0-20261203T041410.032643818Z.log:1-6,1278-1283` uses the exact `LimitShapeNameTests.lean` selector and exits 1 for exactly the two intended reasons at `1280-1281`: unnamed instance-free `Two` accepted and named instance-free `Two` returning the wrong structured error. Its TSV has only the header (zero timed module jobs). The 5605 dependency jobs are not a semantic success substitute; elaboration is red.
- **Same-selector post-repair green:** `build-logs/270b2d23aede-20261203T041503.502027117Z.log:1-6,1281-1284` exits 0 with no errors and ten timed jobs. Its recorded revision is the pre-repair test commit, so it is working-source green evidence, not relied on alone as a committed-fix-tree proof.
- **Final committed-tree closure:** `build-logs/69745dbd99dc-20261203T041537.285079998Z.log:1349,3516-3519` freshly builds `LimitShapeNameTests` in 2.6 s, completes 7863 jobs, directly elaborates `LeanCategories/Catalogue.lean`, and exits 0. `rg` finds no `error:` line. The sibling TSV has 90 timed rows and the test's 2.600-second row. `69745dbd..464966a7` changes only that timing pair; all Lean bytes are unchanged. The test bytes are unchanged from `270b2d23` through final HEAD.
- The durable `build-logs` copies and tracked `build-timings` copies are not byte-identical, but direct diffs show only the three routing/accounting lines for durable log, timing log, and timed-job count. All commands, revisions, diagnostics, job results, and statuses agree.

### Earlier evidence validly reused

The wrapped-`Fin` red (`688b175d…025425`, one intended error), working-source green (`39df9a99…025616`), and committed Catalogue green (`07a9cebd…030104`, 3.6 s fresh test, 7863 jobs, status 0) remain applicable to unchanged wrapped-declaration behavior. The alias/Bool red (`d5309c80…034722`, five intended failures), working-source green (`a19ad8f8…034814`), and committed Catalogue green (`9a7bae37…034917`, 2.3 s fresh test, status 0) likewise remain applicable, strengthened rather than invalidated by the later no-instance change.

I inspected all 13 attributable log/TSV pairs: initial focused and changed-module runs (status 0), initial Catalogue closure (status 0, test 2.5 s), the three repair rounds above, the typed-result focused green (`584dea85…034510`), and both final no-instance records. Their headers consistently identify revision, toolchain `v4.37.0-rc1`, Mathlib `7b706cc6…`, host and input; red TSVs correctly contain no fabricated module timings. Final lint output has nonfatal empty-line warnings at test lines 102, 118, 137, 164, 172, 184, 195 and a long-line warning at 196.

`.tmp-t031-axioms.log` was rerun after the repair and lists only `propext`, `Classical.choice`, and `Quot.sound` for every probed declaration (only `propext` for finite literals). Added-line inspection finds no new `sorry`, `admit`, project `axiom`, or `native_decide`; `native_decide` occurrences on the attributable Lean paths are 14 at both endpoints.

`.tmp-t031-frontier-converge-3.log` names the exact final revision `464966a7`, so its measurement is reusable: 52,494 machinery LOC to 278,848 product LOC; 12 of 4,113 commits match the loop-subject heuristic; 17 self-refusal subjects. I did not reinterpret the heuristic as proof that those commits shipped nothing.

## 5. Complete contribution and scope review

I verified the exact HEAD and ancestry and reviewed all 15 attributable commits:

1. `68efb390` schema, initial validator/rows/tests/imports and initial focused evidence.
2. `688b175d` changed-module and Catalogue evidence.
3. `39df9a99` wrapped-`Fin` regression and committed red.
4. `07a9cebd` unwrapped-`Fin` repair and working-source green.
5. `24d0ef61` committed-tree repaired Catalogue evidence.
6. `8c8e454a` initial aligned report and temporary T031 check.
7. `584dea85` first contribution findings and restoration of `[ ] T031`.
8. `d5309c80` typed `LimitObjectNameError`/registration rewrite and focused green.
9. `a19ad8f8` alias/Bool/empty/Nat regressions and committed red.
10. `9a7bae37` normalization/`Finite` repair and working-source green.
11. `391c9905` committed-tree finite-shape closure.
12. `0ed1535c` retained instance-free fail-open re-review.
13. `270b2d23` instance-free `Two` regression and committed red.
14. `69745dbd` `Infinite`-witness repair and same-selector green.
15. `464966a7` final committed-tree closure evidence.

The net changed paths are seven Lean files, 13 timing pairs, three retained reports, and no net `tasks.md` change. The two task-checkbox commits cancel; final T031 remains `[ ]`. T030 and its task/delivery artifacts are unchanged. T004/T005 remain unchecked and no Phase 3 file changed. No production limit row was added: the census remains ten rows (two arbitrary-`J`, terminal, and seven named finite rows). Issue #187 was read live through the public GitHub API, including its full body and both comments, and is **open**.

There are zero staged and zero unstaged tracked paths. The 30 untracked files are exactly 15 timing pairs (13 starting-revision pairs plus `39df9a99…025528` and `584dea85…034403`), treated only as unrelated pre-existing/untracked evidence and excluded from attribution. The failed `034403` record is not accepted as behavioral evidence.

## 6. Governing material personally read

- Entire workflow `Contribution alignment` at line 233 onward, including independent execution, evidence reuse, all five review steps, and delivery conditions.
- Full root `AGENTS.md`, `CONTRIBUTING.md`, `.specify/memory/constitution.md`, and `INTENT.md`; `docs/agents/reuse-gate.md`; applicable mathematical-simplicity source/advice and self-sealing addenda. No nested `AGENTS.md` exists.
- Full feature-001 `spec.md`, `plan.md`, `tasks.md`, `data-model.md`, `contracts/registry-additions.md`, `research.md`, checklist and quickstart.
- Live issue #187 and both comments. The parametric-`Fin` comment was evaluated as evidence, not as permission to expand the fixed task or invent production rows. This audit certifies the registered-row/static-shape contract; it does not claim a broader parameter-dependent naming family has been designed. That remains open issue work if the owner wants it.
- Full `test-guidelines/SKILL.md`, `policy-index/SKILL.md`, `test-proof-rules.md`, `test-cleanup.md`, `error-handling-as-control-flow.md`, and applicable policy/red-flag records; I also consulted the LLM test-review material.
- All three complete Frontier skills: `frontier-simplify`, `frontier-simplify-audit`, and `frontier-simplify-review`.
- All three retained prior T031 reports, treated only as leads/evidence and independently rechecked against source/logs.

## 7. Frontier and process simplification

Product is the registry field, resolver/validator, real rows, and behavioral cone/fan/registration tests. Timing and review records are required evidence, not new authorization machinery. The new checks caught actual product defects and are not metatests on document format or frozen counts. No workflow tool, approval gate, readiness validator, new dependency, or invented process was introduced.

The repair sequence does involve repeated validator edits, but the red logs demonstrate distinct actual defects rather than a validator synchronizing with itself. The empty-shape finding is a direct sibling defect of the new fallback, not a request for another process layer. `validateExpectedLimitObjectNames` and `validateFinObjectNames` have no callers despite docstrings saying they are retained for `validateLimit`; deleting these dead wrappers is a nonblocking simplification candidate. `resolveLimitObjectName` is different: it is the public consumer operation and is exercised by real leg identities.

## 8. Nonblocking observations

1. **Dead exception wrappers:** `Semantic.lean:2114-2117` and `2145-2147` are uncalled and their stated `validateLimit` caller does not exist. Removal or genuine reuse is cleanup, not an acceptance correction.
2. **Redundant defensive comparison:** `Semantic.lean:2140-2143` cannot fail after `actualBase` is definitionally equal to `expectedBase`; it is harmless, not wrong.
3. **Colimit leg coverage:** registration validates both colimit rows and `limitShapeIndex` selects `ColimitCocone` from the direction flag, but no direct colimit injection identity is asserted. No direction defect was found, and T031's explicit dynamic acceptance is the pullback leg.
4. **Parameterized finite-family scope:** no parameterized production finite presentation is registered. The broader issue-comment recommendation for a parameter-dependent `Fin n` family is not silently certified by the static `Fin 3` fixture; keep #187 open for any separately authorized follow-up.
5. **Style:** final empty-line/long-line warnings are nonfatal and do not affect the semantic verdict.

## Conclusion

Return `tasks_appended` for **T031-FINAL-01** only. The no-instance fail-open and all previously identified test-quality violations are closed, and the committed red/green/final closure evidence is sound. Acceptance remains blocked because a real zero-object `Discrete Empty` row with the correct empty naming field is rejected at the public boundary. Apply the small `IsEmpty` carrier branch and its focused red/green regression; do not add production rows, rerun searches, alter T030/T004, close #187, or check T031 until that evidence exists.

This audit ran no Lean, build, test, cache, installation, hook, publish, workflow advance, issue/task mutation, repair, or delegated review. The only written artifact is this report in the independent member directory.
