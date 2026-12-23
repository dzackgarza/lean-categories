# Native contribution-alignment audit — run 8f69691a / feature-001-t031-issue-187

## Verdict: `tasks_appended`

The complete contribution is not yet aligned. Two corrections are required:

1. Concrete finite index shapes are not validated completely: a `Discrete (Fin 3)` alias is refused with correct names but accepted with no names, and the same fall-through admits other unrecognized concrete finite shapes without a naming obligation.
2. The new committed negative tests use the prohibited ad-hoc `try`/`catch` plus diagnostic-substring assertion pattern instead of a structured expected-failure contract.

The current ten persisted registry rows are otherwise populated correctly, the wrapped-`Fin` repair is genuine, and the committed-tree build/probe evidence is valid. Those facts do not close the violations below.

---

## Required corrections

### T031-ALIGN-01 — finite-index validation is fail-open for aliases and unsupported concrete finite shapes

**Governing sources.**

- `specs/001-catalogue-inputs-for-the-cas/spec.md:490-495`, FR-014: every registered finite limit/colimit shape must name every object; `Fin n` uses `0, …, n-1`.
- `specs/001-catalogue-inputs-for-the-cas/tasks.md:91-94`, T031: add `LimitEntry.objectNames` and fill every finite registered row, with the new registry tests.
- `specs/001-catalogue-inputs-for-the-cas/data-model.md:19`: each declared name denotes an object of the shape and labels are distinct.
- `LeanCategories/Catalogue/Registry/Entry.lean:103-107`: the new field's own contract says registration checks eligibility and completeness.
- `frontier-simplify-review`, portable defect class 2: absence/empty input must not silently become success.

**Source evidence.**

- `Semantic.lean:2093-2135` dispatches `Discrete PEmpty` and `Discrete (Fin n)` syntactically. The walking shapes use definitional equality, but the `PEmpty` and `Fin` branches do not normalize the index first.
- The fall-through at `Semantic.lean:2134-2135` rejects only a **nonempty** `objectNames`. An empty field therefore means acceptance, not evidence that the concrete shape is nonfinite or has no naming obligation.
- `Semantic.lean:2222-2226` calls this validator for every limit row. `Semantic.lean:3127-3129` reaches declaration validation before `modifyEnv` at `:3183`; `normalized_registry` goes through `addSemanticEntryChecked` at `:3187-3208`. Thus this is a real public-registration defect, not dead helper behavior.

**Direct supplied reproduction inspected.** `.tmp/T031Reprobe.lean:14-18` declares `AliasIndex := Discrete (Fin 3)` and a real `LimitCone` over that index. At `:125-140`, it tests the same row with correct labels `0,1,2` and with no labels. `.tmp-t031-review-reprobe.log:23-24` records:

```text
PROBE: alias index, named = refused: limit probe.alias: no finite object naming scheme is registered for this index type
PROBE: alias index, bare = accepted with no names
```

The alias is definitionally `Discrete (Fin 3)`, so this is simultaneously a false rejection of a valid complete naming and a false acceptance of an incomplete finite row. The same source path admits any other unrecognized concrete finite index with the default empty field; no extra speculative runtime case is needed to establish that causal branch.

**Why this is an acceptance violation, not merely a future robustness idea.** The public validator currently certifies a concrete finite `Fin` presentation with no names, contrary to FR-014 and the field's registration contract. The original authorization's instruction not to invent pushout/n-ary production rows does not permit a validator to admit malformed rows. A regression fixture does not require adding either kind of production row.

**Smallest required correction.** Normalize the index before every shape dispatch (including the `PEmpty` and `Fin` tests), so valid aliases follow the ordinary finite checks. Do not use `objectNames.isEmpty` as evidence that an unrecognized concrete index needs no naming scheme: when the index is concretely finite, either validate a complete scheme for it or refuse registration explicitly; preserve valid genuinely nonfinite rows. Add public-boundary regressions proving that the named alias is accepted and the bare alias is refused, and cover the unrecognized-finite fall-through with a behavior assertion. Re-run the existing focused test selector and Catalogue closure on the repaired committed tree, preserving red/green evidence. No new production limit row is required.

### T031-ALIGN-02 — new expected-failure assertions use banned exception/string matching

**Governing sources.**

- `test-guidelines/SKILL.md:238`, **Strict Prohibitions**, **NO STRING MATCHING**: tests must not assert on error-message strings; expected errors must be checked by structured error type/contract.
- The same skill's **Try/Catch Ban** at `:381-397`: expected failures must use structured test-framework mechanisms or structured error values, not ad-hoc `try`/`catch` branches.
- `policy-index/references/test-proof-rules.md:48-66,104`, **TRY-CATCH-BAN** and **LA-STRING**: these are prohibited proof shapes, not neutral style preferences.
- The native `Contribution alignment` review procedure explicitly makes this test-quality review an acceptance obligation.

**Evidence.** `LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean` uses the following patterns in the new committed test:

- `:132-139`: catch the outside-name resolver exception, stringify it, and accept it when `splitOn "is not declared for this shape"` finds text.
- `:145-154`: catch a public-registration exception and match `objectNames has 4 entries, expected 3`.
- `:160-168`: catch the wrong-value exception and match `unwrapped Fin object`.
- `:174-182`: catch the wrapped-`Fin` exception and match the same string.

These assertions do reach the real boundary and the supplied red log demonstrates the wrapped-`Fin` defect. That does not make the prohibited proof shape compliant: diagnostic wording is not the structured public error contract and the catches can turn a thrown branch into the test's own success path.

**Smallest required correction.** Rewrite the four expected-failure cases using the repository's structured compile-failure/test mechanism at the same resolver and `addSemanticEntryChecked` boundary, without manual `try`/`catch` or text predicates. If the reason for refusal must be distinguished, expose/check structured error values rather than message substrings. Keep the existing positive controls and the discriminating wrapped-`Fin` regression, and preserve fresh red/green output for the rewritten tests. This is a test-local correction; it does not require a broader whole-suite run beyond T031's specified closure.

---

## What is correct and should be retained

### Schema, lookup, and public persistence

- `Entry.lean:98-125` adds `objectNames : Array (String × Lean.Name) := #[]` and label lookup by `findSome?`, not array position. The field is before `colimit`, and all existing record syntax remains source-compatible through its default.
- `Semantic.lean:2038-2054` places an unwrapped object into the actual index, adding `Discrete.mk` only when required. `resolveLimitObjectName` refuses a metavariable index and an undeclared written name.
- The repair at `Semantic.lean:2073-2088` constructs the base declaration of each numeric label and compares it definitionally with the actual `Fin.mk i` object. This rejects both a wrong unwrapped value and an already `Discrete`-wrapped declaration. The ordinary cone/cocone resolver still supplies `Discrete.mk` where appropriate.
- The public registration sequence is sound: `validateLimit` calls the naming validator; `persistSemanticEntry` validates before persistence; the only normal writer is `addSemanticEntryChecked`, used by `normalized_registry`.

### Complete current row census

The independent probe reports exactly ten persisted rows and name counts at `.tmp-t031-review-reprobe.log:10-22`. Static source comparison agrees:

| Row | Direction/index | Names |
|---|---|---:|
| `lim.sets.terminal` | limit, `Discrete PEmpty` | 0 (explicit `#[]`) |
| `lim.sets.diagram` | limit, arbitrary `J` | 0 (generic, not a finite presentation) |
| `colim.sets.diagram` | colimit, arbitrary `J` | 0 (generic, not a finite presentation) |
| `lim.sets.pullback` | limit, `WalkingCospan` | `left`, `right`, `one` |
| `lim.sets.product` | limit, `Discrete WalkingPair` | `left`, `right` |
| `lim.modules.product` | limit, `Discrete WalkingPair` | `left`, `right` |
| `colim.sets.coproduct` | colimit, `Discrete WalkingPair` | `left`, `right` |
| `colim.bil_w_form.cokernel` | colimit, `WalkingParallelPair` | `zero`, `one` |
| `lim.groups.kernel` | limit, `WalkingParallelPair` | `zero`, `one` |
| `lim.groups.product` | limit, `Discrete WalkingPair` | `left`, `right` |

`Registration.lean:359-459` contains the two generic and seven named finite rows; `Terminals.lean:59-63` contains the explicit-empty terminal. The two arbitrary-`J` rows are not concrete finite rows, so their empty default does not itself require inventing an n-ary row. No pushout or n-ary production row was added. Direction flags and declarations are unchanged except for `objectNames` fields.

### Actual mathematical identities and finite cases

- The new test constructs a real `setsPullback` cone and compares `Cone.π.app` at the written `one` with the same cone's leg at `WalkingCospan.one` (`LimitShapeNameTests.lean:73-87`). The index oracle is Mathlib's constructor, not a copied string.
- It constructs a real binary product fan and checks `Fan.proj` against `Cone.π.app (Discrete.mk …)` (`:89-106`), and a concrete `Fin 3` fan identity at index `2` (`:108-130`). Pinned Mathlib `Products.lean:73-74` defines `Fan.proj p j` exactly as `p.π.app (Discrete.mk j)`, independently explaining the oracle.
- The probe verifies `Fin 0` acceptance only for the empty list, rejection of an extra label, valid `Fin 3`, wrong value, missing and duplicate labels, wrapped `WalkingPair`, and wrapped/unwrapped actual `Fan.proj` elaboration (`T031Reprobe.lean:46-156`).
- Unknown lookup, extra-label registration, wrong numeric value, and wrapped-`Fin` registration are all refused through production code. The duplicate/missing/extra count checks are complete for supported canonical shapes: expected labels and exact cardinality jointly exclude duplicates and extras.

---

## Test-quality and red/green review

I read the complete `test-guidelines/SKILL.md`, `policy-index/SKILL.md`, `policy-index/references/test-proof-rules.md`, `test-guidelines/references/test-cleanup.md`, and the applicable LLM test-review/debugging references, including testing failures, field observations, the review pattern catalog, and reality-grounded debugging. I applied their public-boundary, nontrivial-guarantee, independent-oracle, actual-defect, and red/green criteria. T031-ALIGN-02 records the prohibited mechanics found in the committed test.

### Substantive coverage that is valid

- The pullback assertion is a mathematical identity at a real production cone, not field storage or a mock.
- The public-registration negatives use actual `LimitEntry` rows and `addSemanticEntryChecked` under `withoutModifyingState`, not a copied validator or fake registry.
- The valid `Fin 3` control precedes the wrong-value/wrapped mutations, so the fixtures are otherwise well formed.
- No test was skipped, masked, mocked, or replaced by an import-only/no-throw check. No existing test was removed or merged as cleanup; therefore the mutation-cleanup batch procedure was not triggered. The repair changed one wrong-value expected diagnostic while adding a stricter guard; it did not delete the old wrong-value proof burden.
- The pre-existing negative registration checks in `Registration.lean:478-510` remain in place and were included in the successful Catalogue closure.

### Actual red/green evidence

- **Red:** `build-logs/688b175d9b62-20261203T025425.337686540Z.log:1-9,1275-1279` records the exact `LimitShapeNameTests.lean` selector, revision `688b175d`, and exit status 1 at `:64`: `the public registration path accepted a pre-wrapped finite object`. This is the owned defect, not a syntax/import error. Its sibling TSV has only the header because there were zero timed jobs.
- **Green working source:** `build-logs/39df9a9965c4-20261203T025616.714784093Z.log:1-9,1277-1282` runs the same selector and exits 0. Its header is deliberately pre-fix revision `39df9a99`; I credit it only as a working-source repair run, not as a committed-tree proof. The committed `39df9a99` test expects the absent guard, so this log cannot describe that unmodified commit.
- **Green committed tree:** `build-logs/07a9cebdbd67-20261203T030104.273875876Z.log:1-9,1410,3517-3520` has revision `07a9cebd`, input `LeanCategories/Catalogue.lean`, a fresh `LimitShapeNameTests` build of 3.6 s, `Build completed successfully (7863 jobs)`, and status 0. The sibling TSV has 90 timed module rows plus its header and includes that test build.
- **Independent probe:** `.tmp-t031-review-reprobe.log` ends in `PROBE OK` and contains the actual ten-row census, finite/alias refusals, and `Fan.proj` result. It corroborates the current repaired source and was inspected rather than rerun by me.
- `git diff 07a9cebd..8c8e454a -- LeanCategories` is empty, so adding the green log, retained review, and checkbox does not invalidate the committed-tree evidence.

The wrapped-`Fin` regression therefore has a genuine same-selector red and green, with an independent committed-tree closure. Full `All` and `just test` were not run; T042 owns the whole-feature milestone and T031 does not require me to invent that gate.

---

## Frontier review

I read all three current skills in full: `frontier-simplify/SKILL.md`, `frontier-simplify-audit/SKILL.md`, and `frontier-simplify-review/SKILL.md`.

- Product is the schema/validator, real registry rows, and real cone/fan/public-registration behavior tests. Timing files and review records are support evidence.
- The reused `.tmp-t031-frontier-measure.log` was measured at `24d0ef61`: 37,969 machinery LOC to 278,628 product LOC; 12 candidate loop commits of 4,103 (0.3%, heuristic only); 17 refusal/blocking subject mentions. The recent log shows this contribution's commits are product changes, a red test, a repair, and required evidence—not repeated machinery synchronization. Only the retained report/checkbox were added after that measurement, so the product classification and measurement remain reusable.
- The new validators catch mathematical registration defects, and the test red log caught an actual wrapped-`Fin` defect. They are product checks, not a metatest on documentation or a frozen unrelated count.
- No audit ledger, additional process gate, approval hierarchy, or workflow tool was introduced by this contribution. I introduce none in this audit.
- I applied source-first refutation and sibling checks: walking shapes versus `Fin`/`PEmpty`, limit versus colimit, generic versus static, aliases versus wrapped declarations, missing/duplicate/extra labels, resolver versus public persistence, and valid rows versus near-miss mutations. T031-ALIGN-01 is the failure exposed by that sibling check.

---

## Reassessment of the four observations in `results/issue-187-t031-review.md`

1. **Diagnostic conflation (lines 175-180).** Wrong unwrapped values and wrapped declarations share one message. The implementation still rejects both, and the red log proves the wrapped case is discriminated from the pre-fix behavior. This is not itself an acceptance violation. The separate prohibited string-proof mechanics are recorded in T031-ALIGN-02.
2. **Dead second comparison (lines 181-182).** After `actualBase` is definitionally `expectedBase`, the resolved-object comparison is redundant. It is harmless defensive code and not an acceptance violation; no cleanup is required by this gate.
3. **Syntactic index dispatch (lines 183-189).** This **is** an acceptance violation for the reason developed in T031-ALIGN-01. The prior report's statement that no current row uses an alias does not make public acceptance of a concrete unnamed finite row compliant. I did not adopt its non-blocking classification.
4. **Resolver robustness outside registration (lines 190-193).** A hand-built, never-validated `LimitEntry` can make the low-level resolver return a pre-wrapped object. Persisted registry rows pass the base-type check before this resolver is used, and the direct `objectName?` field lookup intentionally performs no validation. This is not an additional current acceptance violation; the required production boundary is the checked registry path.
5. **Colimit coverage note (lines 194-197).** No colimit-leg identity is asserted, but `limitShapeIndex` selects `ColimitCocone` from the direction flag and both colimit rows use the same index resolver. Static inspection shows no direction reversal. T031's explicit dynamic acceptance is the pullback leg and outside-name refusal; lack of one additional dynamic colimit identity is not independently a blocker.

---

## Attribution, governing sources, and scope inspected

### Exact range and worktree state

Reviewed worktree: `/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt001-t031`.

Reviewed final HEAD: `8c8e454ae332a5178d95275cace29707f4a742e9` (verified on disk; starting revision `37be45cc96b97c378dcb317053217d216778bd34` is an ancestor of it).

Reviewed every attributable commit in that range:

1. `68efb3900577b0cfbb5c99ff1bf61903fb8328d9` — schema, validator, rows, initial tests/imports and initial timing.
2. `688b175d9b627069c5582d96a91a03554e904b87` — initial elaboration/closure evidence.
3. `39df9a9965c45722511602802b9f306fe6dbecde` — wrapped-`Fin` red regression and red log.
4. `07a9cebdbd674f2194d983d153b8aa9e59ee48fe` — unwrapped-`Fin` repair and working-source green log.
5. `24d0ef6139689056b7d57c585ad427f2fb06cb77` — committed-tree Catalogue evidence.
6. `8c8e454ae332a5178d95275cace29707f4a742e9` — retained aligned implementation re-review and the one-line T031 checkbox.

The complete Git changed-path list contains 21 paths: seven Lean source files, twelve committed timing log/TSV files, the retained review, and `tasks.md`. I also compared the pre-repair test/validator versions to detect masking or weakened assertions.

There are **no staged or unstaged tracked changes**. The only untracked entries are the 28 pre-existing `build-timings/*.log|*.tsv` files listed by status (13 starting-revision pairs and one `39df9a9965c4…025528` pair); I preserved them and did not attribute them to this contribution. I did not edit any audited file.

### Governing sources personally read

- The entire `Contribution alignment` section beginning at line 233 of `ai/spec-kit/workflows/README.md`, including independent execution, evidence reuse, and all five review-procedure steps.
- Worktree `AGENTS.md` (all 593 lines), `CONTRIBUTING.md` (all 323), `.specify/memory/constitution.md` (all 309), and the applicable repository guidance in `INTENT.md`, `docs/agents/reuse-gate.md`, `docs/agents/citation-sources.md`, and the definition/source-review portions of `docs/agents/mathematical-simplicity.md`. The only discovered `AGENTS.md` in the worktree is the root file; there is no nested override.
- In full: owning `spec.md`, `plan.md`, `tasks.md`, `data-model.md`, `contracts/registry-additions.md`, `research.md`, checklist, and quickstart for feature 001.
- Live issue #187 through the GitHub API: title, full body, both comments, and current state **open**. I inspected the complete T030 search and the later parametric-shape specification-analysis comment as evidence, not as authority to alter scope.
- The retained `results/issue-187-t031-review.md` (all 204 lines), without inheriting its verdict.
- Complete `test-guidelines`, policy index, test-proof rules, cleanup procedure, and applicable test-review/debugging references; complete Frontier simplify/audit/review skills.

### Product/test/dynamic evidence personally inspected

- The full attributable product diff and current source for `All.lean`, `Catalogue.lean`, `Entry.lean`, `Semantic.lean`, `LimitShapeNameTests.lean`, `Terminals.lean`, and `Registration.lean`.
- Public validation/persistence implementation through `Semantic.lean:3020-3209`, all current registry-limit declarations, affected existing registration negatives, and the actual Mathlib shape/Fan definitions cited by the tests.
- `.tmp/T031Reprobe.lean`, `.tmp-t031-review-reprobe.log`, `.tmp-t031-axioms.lean`, `.tmp-t031-axioms.log`, `.tmp-t031-frontier-measure.log`, and all 567 lines of `.tmp-t031-frontier-recent.log`.
- All six attributable timing log/TSV pairs: initial base-header focused run, initial multi-module run, initial Catalogue closure, wrapped-`Fin` red, repaired working-source green, and repaired committed-tree Catalogue closure. I inspected run/revision/toolchain/Mathlib/input, statuses, fresh test-build records, error lines, and timing details, including complete TSV contents where relevant.
- Axiom report: all listed new declarations depend only on `propext`, `Classical.choice`, and `Quot.sound` where applicable; `finZero/finOne/finTwo` report only `propext`. Added-line scanning finds no new `sorry`, `admit`, project `axiom`, or `native_decide`. In the attributable Lean paths, `native_decide` remains exactly 14 occurrences at base and HEAD.

### Explicit prohibitions checked

- T030 is checked and its substantive search was not altered; the only task-state change in this range is `[ ]` to `[X]` on T031 at `tasks.md:91`.
- T004 and T005 remain unchecked at `tasks.md:98-100`; no Phase 3 source was added.
- Issue #187 remains open. I did not close or modify it.
- No pushout or n-ary production row was invented; the ten persisted row IDs and directions remain aligned with the starting registry.
- No governing instruction was changed. The checkbox is authorized syntax only and was not treated as proof of completion.
- No publish, run advancement, issue/task mutation, build, Lean invocation, install, cache command, delegated audit, or file repair was performed by this auditor.

## Audit conclusion

The contribution must return to execution for T031-ALIGN-01 and T031-ALIGN-02. The existing wrapped-`Fin` repair and committed closure evidence should be retained and extended, not redone from scratch. Acceptance can be reconsidered after concrete finite shapes cannot pass unnamed through alias/unsupported dispatch, and the four expected-failure tests use structured proof mechanisms with fresh focused and Catalogue-closure evidence.
