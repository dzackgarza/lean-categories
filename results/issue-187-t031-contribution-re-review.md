# Contribution re-audit — T031 / issue #187 (native owner-sdd run `8f69691a`, execution/alignment iteration 2, work unit `feature-001-t031-issue-187`)

## Verdict

**`tasks_appended`.**

The complete attributable contribution from `37be45cc96b97c378dcb317053217d216778bd34` to
`391c9905e154a4634a909ebb404534735d3515b3` meets the named authorization in
`specs/001-catalogue-inputs-for-the-cas/tasks.md:91-95` and most of FR-014
(`specs/001-catalogue-inputs-for-the-cas/spec.md:490-495`). The second prior finding is closed, and
the first is closed for every index whose finiteness the environment can establish. One structural
fall-through from the first finding remains and is reported as **T031-RE-01** below: a static,
concretely finite index type with no synthesizable `Finite` instance (and no `Infinite` witness) is
still accepted with an empty `objectNames`. The smallest correction is feasible within T031's
files and is given in §4; it does not require a new production row or a schema change. I return
`tasks_appended` for that unresolved obligation. I do not waive it: a concretely finite row can
still be registered unnamed.

What is closed and verified:

1. The `Discrete (Fin 3)` alias is accepted when correctly named and refused when bare;
   `Discrete PEmpty` aliases are normalized; `Discrete Bool` is refused bare and named; `Discrete
   Nat` is still accepted bare and still refuses partial names. These are the prior finding's
   named witnesses, with a real red/green pair.
2. The four prohibited ad-hoc `try`/`catch` + diagnostic-substring assertions are gone from
   `LimitShapeNameTests.lean`; they are replaced by structured `LimitObjectNameError` matches at the
   actual resolver and public-registration boundary, with type, payload and row identity checked.
   No `try`, `catch`, `splitOn`, `toString`, `toMessageData` or message-text predicate remains in
   that test file.

The remaining defect is the undecided class, not the alias/Bool witnesses: the validator treats
“no `Finite` instance” as “no finite presentation”, so a custom finite type such as
`inductive Two | a | b` is accepted unnamed. That is the same causal shape the prior finding
identified, narrowed but not closed. §4 gives the reachable witness and the correction.

I read the governing sources, the whole attributable diff, the current source, both prior reports
and the evidence logs myself. I did not adopt any prior verdict or author claim as a conclusion.

---

## 1. Exact scope, worktree and state

- Worktree: `/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt001-t031`
  (linked worktree `wt001-t031`).
- Starting revision: `37be45cc96b97c378dcb317053217d216778bd34` (verified ancestor of HEAD).
- Final HEAD on disk: `391c9905e154a4634a909ebb404534735d3515b3`.
- Attributable commits, oldest first (verified with `git log`):
  1. `68efb390` `feat: name finite limit shape objects`
  2. `688b175d` `test: record finite shape elaboration closure`
  3. `39df9a99` `test: expose wrapped finite object admission`
  4. `07a9cebd` `fix: enforce unwrapped finite object names`
  5. `24d0ef61` `test: record repaired finite shape catalogue closure`
  6. `8c8e454a` `docs: record aligned T031 delivery review`
  7. `584dea85` `docs: record T031 contribution alignment findings`
  8. `d5309c80` `refactor: return structured limit naming failures`
  9. `a19ad8f8` `test: expose unnamed finite index admission`
  10. `9a7bae37` `fix: close finite shape naming fallthrough`
  11. `391c9905` `test: record finite shape validation closure`
- Changed paths across the range (29): exactly seven Lean paths
  (`LeanCategories/All.lean`, `LeanCategories/Catalogue.lean`,
  `LeanCategories/Catalogue/Registry/Entry.lean`,
  `LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean` (new),
  `LeanCategories/Catalogue/Registry/Semantic.lean`,
  `LeanCategories/Catalogue/Semantics/Foundation/Terminals.lean`,
  `LeanCategories/Catalogue/Semantics/Limits/Registration.lean`), ten committed
  `build-timings/*.log|*.tsv` pairs, the two retained T031 reports in `results/`, and the
  `tasks.md` T031 checkbox churn.
- Staged/unstaged state: **none** (`git diff --cached` and `git diff` empty). The only untracked
  entries are 30 `build-timings/*.log|*.tsv` files (15 pairs): 13 pairs at the starting revision,
  the `39df9a99…025528` pair, and the `584dea85…034403` pair from the first, failed compile
  attempt. They are pre-existing/untracked, not part of the attributable commits; I preserved them
  and attribute nothing to them. The failed `034403` log fails only on elaboration of `throw`/
  `throwThe` in `Semantic.lean` (`Unknown constant Lean.Exception.nonStaticIndex`, etc.); it is not
  a semantic result and is correctly not committed.
- The repository root worktree has unrelated modifications from other workers. I did not touch
  them and do not attribute them to this run.
- Process note: to read live issue #187 I fetched the public GitHub API body and wrote the JSON
  response to a temporary file in the worktree root for parsing, then removed it immediately. No
  audited file was edited; after removal the status is exactly the 30 untracked timing files and
  no tracked change. I ran no build, Lean, cache, install, test, publish, run-state, issue or task
  mutation.

## 2. Governing sources personally read

- `ai/spec-kit/workflows/README.md`: the entire `Contribution alignment` section from line 233 to
  its end (independent execution, focused feedback and evidence reuse, the five-step review
  procedure, test-quality and Frontier obligations, delivery), plus `Autonomous decisions and
  blockers` and `Constitution defaults`.
- Worktree `AGENTS.md` in full (593 lines), `CONTRIBUTING.md` in full (323 lines), and
  `.specify/memory/constitution.md` in full (309 lines), including articles M1-M13 and E1-E10.
- Feature 001: `spec.md` (user stories, FR-014 and the requirement text around it, edge cases, key
  entities, success criteria, assumptions), `plan.md` (FR-014 row, search-before-authoring row
  #187, repository checks), `tasks.md` (format, execution order, Phase 1-3, T030 and T031),
  `data-model.md` in full, `contracts/registry-additions.md`, `research.md` D11.
- Live issue #187 through the public GitHub API: title, body, both comments, state **open**. The
  T030 search comment and the later specification-analysis comment were read as evidence, not as
  authority to expand T031. T030 remains `[X]` and its delivery records are unchanged in this
  range.
- `test-guidelines/SKILL.md` in full (1049 lines), `policy-index/SKILL.md`, the complete
  `test-proof-rules.md` (banned shapes, TRY-CATCH-BAN, LA-STRING, LA-ABSENCE-PROOF,
  LA-HELPER-BRANCH), `test-guidelines/references/test-cleanup.md` (decision table, rewrite/gate
  rules), and `policy-index/references/error-handling-as-control-flow.md`.
- All three Frontier skills in full: `frontier-simplify/SKILL.md`,
  `frontier-simplify-audit/SKILL.md`, `frontier-simplify-review/SKILL.md` (finder/refuter/
  reproducer discipline, contract-not-cases, source-first refutation, sibling checks).
- `INTENT.md` opening and "Current API ownership"; `docs/agents/reuse-gate.md` (the T030 search
  record is the LC-09/M8 input for the Mathlib labels). I did not read every line of the 1,729-line
  `INTENT.md` or the 2,076-line `mathematical-simplicity.md`; the applicable ownership, reuse and
  review sections were read. That limitation does not affect the T031 obligations checked here.

## 3. Authorization and acceptance mapping

T031 (`tasks.md:91-94`) authorizes: add `LimitEntry.objectNames`; fill it on every currently
registered finite limit/colimit row; and, in a new `Reg/LimitShapeNameTests.lean`, require that the
leg at `one` of a pullback is the leg at `WalkingCospan.one` and that a name outside the shape is
refused. FR-014 fixes the names: Mathlib's `WalkingPair`, `WalkingCospan`, `WalkingSpan`,
`WalkingParallelPair` constructors and `0, …, n-1` for `Fin n`. The data model requires each name to
denote an object of the shape and the names to be distinct
(`data-model.md:19`; `contracts/registry-additions.md:17`).

Implementation inspected at HEAD:

- `Entry.lean:100-107`: `objectNames : Array (String × Lean.Name) := #[]`, inserted before
  `colimit`, with the "before any `Discrete.mk` wrapping" contract; `Entry.lean:119-125`:
  `LimitEntry.objectName?` by label (`findSome?`), never by array position.
- `Semantic.lean:2036-2046`: `limitObjectExpression` place a declaration into the actual index,
  wrapping in `Discrete.mk` only when the declaration's type is not already the index.
- `Semantic.lean:2048-2079`: structured `LimitObjectNameError` (nine constructors) and its
  rendering; `2081-2086`: `liftLimitObjectNameResult`; `2088-2100`: structured and
  exception-based resolvers; `2102-2116`: walking-shape validators; `2118-2146`: numeric finite
  validators with the unwrapped-type check before the value check; `2153-2205`: the complete
  finite-shape validator and its exception wrapper; `2292-2296`: `validateLimit` calls the naming
  validator; `3257-3272`: `addSemanticEntryCheckedResult` validates `.limit` rows and
  `addSemanticEntryChecked` lifts the same result owner.
- Rows: `Terminals.lean:59-63` (terminal, explicit `#[]`); `Registration.lean:397-461` (pullback,
  product, modules product, coproduct, cokernel, groups kernel, groups product). The two generic
  `diagram` rows at `Registration.lean:359-365` remain `#[]`. Exactly ten `normalized_registry
  .limit` rows exist at HEAD; no row was added or removed.
- `LimitShapeNameTests.lean` (new, 285 lines), imported at `Catalogue.lean:24` and
  `All.lean:350`.

Row census (source, not a runtime probe): pullback 3 names; product 2; modules product 2;
coproduct 2; cokernel 2; groups kernel 2; groups product 2; terminal 0 explicit; two generic
diagram rows 0 (index is a metavariable, not a concrete finite shape). Every currently registered
finite row is named.

## 4. Prior finding 1 — finite fail-open — repair is partial (T031-RE-01)

**The defect.** The prior audit found that `validateLimitObjectNames` dispatched `Discrete PEmpty`
and `Discrete (Fin n)` syntactically without normalizing the index, and that its fall-through
rejected only a nonempty `objectNames`. A `Discrete (Fin 3)` written through an alias was therefore
refused with correct names and accepted with none; other unrecognized concrete finite shapes
(`Discrete Bool`) were accepted bare.

**The repair, read in the final source and the `9a7bae37` diff.** `validateLimitObjectNamesResult`
now:

- normalizes the index with `withTransparency .all <| whnf (← limitShapeIndex e)`
  (`Semantic.lean:2155-2156`), so `abbrev`/`def` aliases are seen through;
- normalizes the `Discrete` argument before the `PEmpty` test (`2158-2163`) and before the `Fin`
  test (`2190-2196`);
- keeps the walking-shape tests by `isDefEq` (aliases were already accepted there);
- after the recognized shapes, synthesizes `Finite index` and throws
  `finiteShapeWithoutNamingScheme` when it succeeds, **even when `objectNames` is empty**
  (`2198-2201`); only a non-provable-finite index with an empty field reaches the end, while a
  nonempty field on such an index gets `unsupportedNamingScheme` (`2202-2203`).

**Tests and behavior.** The eight independent `run_meta` blocks at
`LimitShapeNameTests.lean:199-283` cover:
`200` correctly named aliased `Fin 3` accepted; `210` bare aliased `Fin 3` refused with
`wrongObjectCount 0 3`; `221` empty aliased `PEmpty` accepted; `230` extra name on the aliased
`PEmpty` refused with `wrongObjectCount 1 0`; `242` bare `Discrete Bool` refused with
`finiteShapeWithoutNamingScheme`; `253` named `Discrete Bool` refused with the same constructor;
`265` bare `Discrete Nat` accepted; `274` partial names on `Discrete Nat` refused with
`unsupportedNamingScheme`. Earlier in the same module, `98-128` resolve the pullback and product
names against real cones/fans, `131-155` validate and register a real `Fin 3` row and check
`Fan.proj` at the actual `Fin 3` value, and `157-197` check the unknown label, extra name, wrong
value and wrapped declaration at the structured/public boundaries.

**Red/green evidence (re-read at both the durable and tracked copies).**

- Red: `build-logs/d5309c80c07b-20261203T034722.875348960Z.log` (tracked twin in
  `build-timings/`), revision `d5309c80`, input
  `LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean`, exit 1, exactly five `error:`
  lines at test lines 200, 210, 230, 242, 253 — the five intended cases, no compile/import
  failure. The line numbers and messages match the final committed test file.
- Green focused: `build-logs/a19ad8f8061f-20261203T034814.292450652Z.log`, same selector, exit 0,
  zero errors. Its `revision:` is `a19ad8f8`, the pre-fix test commit; the fix was in the working
  tree at that run. This is a working-source green, not a committed-fix-tree proof.
- Committed-tree green: `build-logs/9a7bae3722f4-20261203T034917.605252813Z.log` (tracked twin),
  revision `9a7bae37` (the fix commit), input `LeanCategories/Catalogue.lean`, fresh
  `Built LeanCategories.Catalogue.Registry.LimitShapeNameTests (2.3s)`, 7863 jobs, exit 0, zero
  errors. `9a7bae37..391c9905` changes only the two log/TSV files, so this is the final Lean tree.
  `git diff a19ad8f8..391c9905 -- …LimitShapeNameTests.lean` is empty, so the red and final green
  exercise the same test bytes.

I therefore credit the red on the pre-fix validator and the green on the committed fix, with the
focused green as supporting working-source evidence. The earlier wrapped-`Fin` red/green
(`688b175d` exit 1, `39df9a99` working-source exit 0, `07a9cebd` committed Catalogue closure 7863
jobs exit 0) is reused for the unchanged wrapped-declaration behavior; the final 9a7bae37 build
re-elaborates that same test module, so it remains valid.

**The remaining fall-through — T031-RE-01 (BLOCKER).** The post-fix dispatch still treats “no
synthesizable `Finite` instance” as “no finite presentation” and accepts an empty field. This is
reachable at the public boundary: a test-local `inductive Two | a | b` (no `Fintype`/`Finite`
instance), the real declaration `noncomputable def twoLimit (F : Discrete Two ⥤ Type) : LimitCone
F := setsDiagramLimit F`, and `addSemanticEntryCheckedResult (.limit { … objectNames := #[] })`
would return `.ok ()` and persist the row; `validateLimit` also passes it. `Two` is concretely finite
(two objects), so this is a surviving instance of the prior finding's “unknown-concrete-finite
fail-open”. `synthInstance? (Finite (Discrete Two))` fails, and there is no `Infinite` check.
No production row is involved; a test-local fixture suffices, exactly as the author's own
`boolFiniteLimit` fixture does for `Bool`. This is a static causal chain, not a run: I am
read-only and ran no Lean.

This is not a hypothetical future shape: the validator's public contract says registration checks
eligibility and completeness at one owner (`Entry.lean:100-107`), and FR-014's first sentence
requires every registered shape with finitely many objects to name each object. The current
validator accepts a row that violates both for a finite type it cannot prove finite.

**Smallest correction (feasible, within T031's files).** After the `Finite` refusal at
`Semantic.lean:2198-2201`, accept empty `objectNames` only for:

- a generic index (`index.hasExprMVar`, the existing early return at `2157-2161`);
- a recognized zero-object shape (`Discrete PEmpty`, the existing branch at `2162-2167`);
- a static index with an `Infinite` witness. For a `Discrete T` index check `Infinite T`; for a
  non-`Discrete` static index check `Infinite index`. If neither `Infinite` nor `Finite` is
  synthesizable, throw a structured failure (a new `LimitObjectNameError` constructor, or reuse
  `finiteShapeWithoutNamingScheme` with an updated message) instead of falling through to
  `unsupportedNamingScheme`/acceptance.

This preserves the `Nat` control (`Infinite ℕ` exists, so `Discrete Nat` is still accepted bare)
and the generic diagram rows (mvar early return). It refuses the undecided finite class
(`Discrete Two`) and is fail-closed for static nonfinite types without an `Infinite` instance; the
latter is a usability limitation to record on #187, not a reason to keep the finite acceptance.
It does not require a schema change, a production row, or an enumeration of arbitrary finite
types; it asks for the dual evidence witness that the registry already uses on the other side.
The `Infinite ℕ`/`Infinite`-instance modules may need an explicit import in `Semantic.lean` (a
one-line build change), and the author should verify the instance is in the acceptance module's
closure.
Add a red/green regression in `LimitShapeNameTests.lean` with a local finite type that has no
`Finite` instance (`Two` is the smallest), showing pre-fix `.ok` (red) and post-fix refusal
(green); keep the existing Bool/Nat/alias controls and rerun the focused selector and the
Catalogue closure. This is a normal next iteration, not an impossible completeness requirement:
the row is refused, not named.

I therefore return `tasks_appended` for T031-RE-01. The alias, `Bool`, `PEmpty`, `Fin n`, wrapped
and wrong-value witnesses are genuinely closed, and the test-quality finding is closed; the
undecided-finite fall-through is not.

## 5. Prior finding 2 — banned tests — actually closed

**The defect.** At `584dea85`/`d5309c80`'s parent, `LimitShapeNameTests.lean` had four negative
cases built with `try … catch e => … e.toMessageData.toString` followed by
`splitOn "is not declared for this shape"`, `splitOn "objectNames has 4 entries, expected 3"` and
`splitOn "unwrapped Fin object"` (the outside-label resolver, the extra-object registration, the
wrong-value registration and the wrapped-declaration registration). That is the banned
`[TRY-CATCH-BAN]` + `[PY-STRINGS]`/`[LA-STRING]` shape and does not assert a structured contract.

**The repair.** `d5309c80` rewrote all four at the same boundaries against the typed result:

- `LimitShapeNameTests.lean:157-163`: `(resolveLimitObjectNameResult pullback pullbackIndex
  "outside").run` matched as `.error (.unknownLabel id "outside")`, with the row identity checked.
- `166-175`: `(addSemanticEntryCheckedResult (.limit outsideRow)).run` matched as
  `.error (.wrongObjectCount id 4 3)`, with the row identity checked; `.ok` fails the test.
- `177-186`: `.error (.wrongFiniteObject id "1")`.
- `188-197`: `.error (.wrappedFiniteObject id "0")`.
- `130-138` also adds a positive public-registration check for the valid finite row, so the
  refactor did not only test failures.

`rg` over the final test file finds no `try`, `catch`, `splitOn`, `toString`, `toMessageData`,
`contains`, `startsWith` or `endsWith`; the only string literals are label data in the structured
constructors (`"outside"`, `"0"`, `"1"`) and the test's own failure diagnostics, not message
assertions. The four old assertions were replaced, not deleted; the guarantees are stronger
(type + payload + row identity) and the historical wrapped-`Fin` and wrong-value proofs remain.

Test-quality classification of the introduced/changed tests (test-guidelines Mode B):

- Owned substantive: every new `run_meta` exercises the real `LimitEntry`, the real resolver or
  the real `addSemanticEntryCheckedResult`/persist path under `withoutModifyingState`; the
  positives are real registrations; the negatives assert structured failure values.
- Real mathematical identities: the pullback leg at the written `one` is compared with the leg at
  `WalkingCospan.one` on the actual `setsPullback` cone (`98-109`); `Fan.proj left` is compared
  with `Cone.π.app (Discrete.mk left)` on the actual binary fan (`111-128`); the `Fin 3` fan
  identity at value `2` is compared with `Cone.π.app (Discrete.mk (2 : Fin 3))` (`148-155`). The
  oracle is Mathlib's own `Fan.proj` definition and the constructor, not a copied string.
- No mocks, stubs, spies, skipped/masked tests, existence-only or no-throw checks, no
  source-policing, no snapshot/golden comparison. The first `run_meta` (`89-93`) is a real
  regression guard over all ten registered rows; the `find?` failures are diagnostics, not the
  proof.
- Cleanup procedure: no test was deleted or merged; the four rewrites preserve and strengthen the
  proof burden; no mutation batch applies to Lean here. The hand red proof is the five-failure red
  log (each new negative failed before the fix for the intended behavior, not a syntax/import
  error) and the green committed-tree build.
- The pre-existing `rejects` helper in `Registration.lean:488-510` still uses its own
  `try … catch` to test `validateLimit` rejection. It is **pre-existing and unchanged** by this
  contribution (the diff only adds `objectNames` fields to the rows in that file). I record it as
  existing test-quality debt, not as an introduced violation; it is outside T031's attributable
  change and does not weaken the new test file.

## 6. Independent source-first checks and sibling sweep

I checked the following myself, from the source and the committed logs:

- Dispatch order: mvar index (empty allowed, names refused as `nonStaticIndex`) → `Discrete
  PEmpty` after `whnf` (empty only) → `Discrete WalkingPair` by defeq → `WalkingCospan` →
  `WalkingSpan` → `WalkingParallelPair` → `Discrete (Fin n)` after `whnf` with no mvar in `n` →
  `Finite` refusal → nonempty-name refusal. The `return`s are correctly scoped; `Discrete (Fin
  0)` reaches the `Fin` branch with `n = 0` and accepts only the empty array.
- Alias and transparency siblings: `abbrev`/`def` (including non-`reducible` defs) are unfolded by
  `TransparencyMode.all`; `opaque` definitions and finite types with no instance are the documented
  boundary discussed in §4. Wrapped declarations are rejected by the base-type check before the
  value check; a wrong unwrapped value is rejected by the value check; a different walking
  constructor is rejected by exact `Name` equality.
- Limits and colimits: `limitShapeIndex` selects `ColimitCocone` by `e.colimit`; all seven named
  rows (including the two colimit rows) have the correct index type and direction, and the census
  validates all ten rows. No direction reversal or colimit mislabeling found.
- Public persistence: `normalized_registry` → `addSemanticEntryChecked` →
  `addSemanticEntryCheckedResult` (structured naming check) → `persistSemanticEntry` →
  `validateSemanticEntryDeclaration`/`validateLimit` (exception-path re-check) → `modifyEnv`.
  There is no writer of the extension that bypasses the naming check; `persistSemanticEntry` is
  `private`, and `addSemanticEntryChecked` is the only normal writer.
- Schema siblings: the default `#[]` keeps existing record syntax source-compatible; `deriving
  Repr` and the snapshot/consumer paths build; no new row, declaration or operation was invented.
- Soundness/trust: no added `sorry`, `admit`, project `axiom` or `native_decide` in the added
  lines; `native_decide` occurrences are 18 at both base and HEAD. `.tmp-t031-axioms.log` (an
  untracked, gitignored probe at the fix head) lists 18 new declarations, all with only
  `propext`, `Classical.choice`, `Quot.sound` (the `finZero/finOne/finTwo` literals only
  `propext`). No `sorryAx`.
- Style: the final log carries only linter warnings, not errors: one new long line in
  `Semantic.lean:2135`, two long comment lines in the test (`188`, `192`), and
  `linter.style.emptyLine` warnings for the blank lines inside `run_meta` commands. These are
  nonfatal and do not affect acceptance.

## 7. Evidence reuse and its limits

- I re-read the actual red, focused-green, typed-green, wrapped-`Fin` and final-closure logs rather
  than only trusting the prior report; the headers, revisions, inputs, exit statuses and TSVs match
  the filenames and the claimed runs (red TSVs are header-only with zero timed jobs; the focused
  greens have ten timed jobs; the final closure TSV has 90 timed modules plus its header and the
  2.3 s `LimitShapeNameTests` row).
- The only evidence caveat is the one already noted: the focused green's `revision:` is the
  pre-fix test commit `a19ad8f8`, and the fix was uncommitted at that run. The committed-tree green
  is `9a7bae37`'s Catalogue closure, which re-elaborates the same test module; the test file is
  byte-identical between `a19ad8f8` and `391c9905`. The red run's test file was also uncommitted at
  run time, but its five failure lines match the committed test's line numbers and messages
  exactly, so it is the same regression.
- The rich fixed `A19ad8f8` green was not accepted as a substitute for a committed-fix run; the
  final root build supplies that. The `584dea85` green covers the typed-result refactor's own test
  rewrite; the new alias/Bool cases postdate it.
- `.tmp-t031-axioms.log` is not committed; it is working-tree evidence at the fix head. The
  committed-tree build plus the no-new-`sorry`/`axiom`/`native_decide` grep are independent of it.
  If durable axiom evidence at the final head is wanted, the author should commit/rerun the probe
  at `391c9905`; it is not required by T031's acceptance.
- Full `All` and `just test` were not run and are not required by T031: `tasks.md`'s check is
  `just loop` on the changed modules and the acceptance test module; the Catalogue closure (7863
  jobs) is the tier-1 closure and includes the fresh test module. Higher-tier/CI acceptance
  remains with the feature milestone (T042) and is not invented here.
- The specification-analysis comment on #187 (`LC-187-PARAMETRIC-SHAPE-01`, HIGH) recommends a
  parameterized family of `Fin n` labels and two arities. It is a recommendation, not an
  authorized task; T031's authorization is fixed and forbids inventing production rows. The
  current schema is one array per row, and no parameterized `Fin n` row is registered. I record the
  recommendation as an out-of-scope follow-up for the open #187; it is not a T031 acceptance
  failure.

## 8. Frontier review

I read all three Frontier skills and applied their criteria to the change, not only to the
repository.

- Product vs machinery: the product is the `objectNames` schema, the lookup/resolver, the
  finite-shape validators, the seven row values, and the real cone/fan/registration tests. The
  committed timing logs, the TSVs and the two retained review reports are the repository's required
  evidence (constitution E6/E7, review procedure), not product and not new ceremony. The change
  introduces no new workflow gate, approval hierarchy, readiness validator, ledger, traceability
  matrix or process document.
- The validator and tests are behavior checks on the mathematical registry, not metatests on
  documentation or a frozen unrelated count; they caught real defects (the wrapped-`Fin` and
  alias/Bool red logs). The `.tmp-t031-frontier-converge-2.log` measurement at `391c9905` reports
  45,847 machinery LOC to 278,806 product LOC and 12/4,109 (0.3%) candidate loop commits (subject
  heuristic); I did not re-derive those numbers. The eleven attributable commits are feature,
  red-test, fix, evidence and review records; none matches the loop-commit heuristic, and the
  churn top-20 is dominated by pre-existing repository-wide files, not this contribution.
- The one Frontier-style cleanup item I found is small: the exception wrappers
  `validateExpectedLimitObjectNames` (`Semantic.lean:2114-2116`) and `validateFinObjectNames`
  (`2145-2146`) have no callers; their docstrings say they are “retained for `validateLimit`”, but
  `validateLimit` calls `validateLimitObjectNames`, which calls the `…Result` versions. They are
  speculative API surface (and are probed by the axiom log). This is a nonblocking cleanup, not a
  correctness defect; the smallest correction is to delete the two wrappers and their axiom
  probes, or route a real exception caller through them. `resolveLimitObjectName` is different: it
  is the documented consumer API for ordinary cone/cocone legs (T308/T048), so its test-only use
  today is not evidence of dead code.
- Source-first refutation: I looked for an upstream guard that would make the alias/Bool defects
  unreachable (none: `limitShapeIndex` returns the declaration's actual index and the public
  writer is the only path), for a sibling shape that escapes (the `Discrete Two` case, reported
  above), and for a repair regression (the `Fin`/`PEmpty`/walking/generic/colimit siblings all
  pass the final build and the census). The refutation of the “no remaining finite acceptance”
  claim is exactly the `Two` witness; the refutation of the “over-strict rejection” claim is the
  Nat/generic acceptance, which the green test proves.

## 9. Observations (item 1 is the blocking finding; items 2-10 are nonblocking)

1. **T031-RE-01 (blocking, in §4)** — a concretely finite static index with no synthesizable
   `Finite` instance (e.g. a local `inductive Two`) is accepted with an empty `objectNames`;
   `Discrete Nat` (nonfinite) is correctly accepted, and names on it are refused. No currently
   registered row is affected, but the public validator accepts a finite row unnamed. The
   correction is the `Infinite`-witness rule in §4; it is not an impossible completeness
   requirement, and the Nat/generic rows remain preserved.
2. **Dead exception wrappers / inaccurate docstrings** — `validateExpectedLimitObjectNames` and
   `validateFinObjectNames` have no callers; their docstrings claim a `validateLimit` caller that
   does not exist. Delete them and the corresponding axiom probes, or use them.
3. **Redundant second comparison** — in `validateFinObjectNamesResult` (`2140-2143`), once
   `actualBase` is definitionally equal to `expectedBase`, the resolved `actual`/`expected`
   comparison cannot fail; it is harmless defensive code, not an acceptance issue.
4. **Colimit leg coverage** — the census validates the colimit rows' names, but no colimit
   injection/leg identity is asserted; only limit legs (pullback, binary product, finite fan) are.
   I found no direction defect: both colimit rows use the same resolver, and `limitShapeIndex`
   selects `ColimitCocone` from the flag. This is a small coverage gap, not an acceptance blocker
   for T031's named test.
5. **Pre-existing `try`/`catch` in `Registration.lean`** — the old `rejects` helper (lines
   ~488-510) uses `try … catch` to test `validateLimit`; it predates this contribution and is
   unchanged by it. Existing debt, not an introduced violation.
6. **Style warnings** — new long lines (`Semantic.lean:2135`, test `188`, `192`) and
   `linter.style.emptyLine` warnings in the test. Nonfatal; no acceptance effect.
7. **Evidence-head caveat** — the focused green is a working-source run at `a19ad8f8`; the
   committed-tree green is `9a7bae37`. I credited both, with the committed closure as primary.
   `.tmp-t031-axioms.log` is uncommitted.
8. **Higher-tier acceptance** — full `All`/`just test` not run, not required for T031; the
   feature/CI milestone owns it.
9. **Parametric `Fin n` recommendation** — the #187 specification-analysis comment is not an
   authorized T031 obligation; no parameterized family row exists. Out-of-scope follow-up; #187
   stays open.
10. **Untracked timing files** — 30 files, 15 pairs, including the failed `034403` first compile;
    preserved, not attributed, not committed.

## 10. Prohibitions and scope checked

- T030: `[X]`, its search record and delivery files are unchanged in the range; the only
  `tasks.md` edits are the T031 checkbox checked in `8c8e454a` and unchecked in `584dea85`
  (net unchanged), as the authorization allows. Neither checkbox is treated as evidence.
- T031: remains `[ ]`; this audit does not check it or advance state.
- T004 and Phase 3: unchanged and unchecked; no Phase 3 source, no pushout/n-ary production row,
  no invented row.
- Issue #187: still **open**; I did not close, comment or mutate it. The T030 published comment is
  present (verified through the live API) and the later spec-analysis comment is evidence only.
- No new `sorry`, `admit`, project `axiom` or `native_decide`; `native_decide` count unchanged at
  18. No new declaration rows. No change to any governing document beyond the authorized checkbox
  churn.
- Read-only role: I ran no build, Lean, cache, install, test, hook, publish, run-state advance,
  issue/task mutation or delegated audit. The only write was the temporary GitHub API response
  file mentioned in §1, removed immediately; the audited tree is otherwise untouched (30 untracked
  timing files, no tracked change).

## 11. Conclusion

The test-quality finding is closed, and the finite-shape finding is closed for every index with a
synthesizable `Finite` instance, including the named alias, `Bool`, `PEmpty`, `Fin n`, wrapped and
wrong-value witnesses. The named T031 acceptance (pullback `one` leg and outside-name refusal) is
met with real mathematical identities at the public boundary and real red/green evidence.

One obligation remains: **T031-RE-01**, the undecided-static-index fall-through in §4. A concrete
finite type with no `Finite` instance (`inductive Two`) is still accepted unnamed, and the smallest
feasible correction is the `Infinite`-witness rule that preserves the `Nat` control and the generic
rows while refusing the undecided class. I return **`tasks_appended`** for that finding. It is a
narrow correction in `Semantic.lean` and `LimitShapeNameTests.lean`, with a new red/green run and
the existing Catalogue closure; no schema change, production row or Phase 3 work is required. I
did not waive the surviving instance, and I did not require the impossible alternative of naming
the objects of an arbitrary finite type.
