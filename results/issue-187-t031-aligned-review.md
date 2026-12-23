# Contribution-alignment audit, iteration 4 — T031 / issue #187

**Verdict: `aligned`.**

Native owner-sdd run `8f69691a`, work unit `feature-001-t031-issue-187`. Worktree
`/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt001-t031`;
start `37be45cc96b97c378dcb317053217d216778bd34`; final HEAD
`fdf7b16325d71f6ce74aa2b689fdd7498b1f8414` (`git rev-parse HEAD`, verified). Read-only: I ran no
Lean, build, test, cache, install, hook, publish, workflow advance or delegation, and I changed no
tracked file.

The only blocking finding of the immediate prior audit (**T031-FINAL-01**) is closed by a surgical
repair with a same-bytes red run and a committed-tree green. Every earlier finding
(T031-ALIGN-01, T031-ALIGN-02, T031-RE-01) remains closed, no new violation was reachable, and the
full test-quality and Frontier reviews pass. Remaining items are nonblocking and are listed
separately in §10.

## 1. Exact contribution, worktree and state

- `git rev-list --count 37be45cc..fdf7b163` = **19 attributable commits**, all reviewed:
  `68efb390` feat (schema, first validator, eight named rows, test module, imports, focused
  evidence) · `688b175d` closure evidence · `39df9a99` wrapped-`Fin` regression + red ·
  `07a9cebd` unwrapped-`Fin` repair + green · `24d0ef61` closure · `8c8e454a` report + premature
  T031 check · `584dea85` findings + T031 uncheck · `d5309c80` typed-error rewrite + green ·
  `a19ad8f8` alias/Bool/`PEmpty`/`Nat` regressions + red · `9a7bae37` normalization/`Finite` repair
  + green · `391c9905` closure · `0ed1535c` re-review report · `270b2d23` instance-free `Two`
  regression + red · `69745dbd` `Infinite`-witness repair + green · `464966a7` closure ·
  `22036a6b` empty-shape report · `f2032a0d` `Empty` regressions + red · `d0a0f81f` `IsEmpty`
  repair + green · `fdf7b163` final committed-tree closure.
- Net changed paths: **7 Lean files** (`All.lean`, `Catalogue.lean`,
  `Registry/Entry.lean`, `Registry/LimitShapeNameTests.lean`, `Registry/Semantic.lean`,
  `Semantics/Foundation/Terminals.lean`, `Semantics/Limits/Registration.lean`), **16 committed
  `build-timings/` log/TSV pairs**, 4 retained `results/` reports. No change to `specs/`, `tests/`,
  `justfile`, `scripts/`, `.github/` (`git diff --stat` on each is empty).
- State: 0 staged paths, 0 unstaged tracked paths. 30 untracked files are exactly 15
  `build-timings/` pairs (13 at the starting revision `37be45cc`, one at `39df9a99`, one at
  `584dea85`). They are preserved, not attributed, not treated as evidence.
- T031 is `[ ]` (`specs/001-…/tasks.md:91`); T030 is `[X]` and unchanged; the only `tasks.md`
  edits in the range are `8c8e454a` checking T031 and `584dea85` unchecking it (net zero).
  T004/Phase 3 untouched. Issue **#187 is open** (live GitHub API read at 2026-12-03T04:39Z:
  `"state":"open"`, `updated_at 2026-12-03T02:35:50Z`, 2 comments; body and both comments read).
  No publication was attempted from this worktree.

## 2. The closed blocking finding (T031-FINAL-01)

**Claim:** a real zero-object `emptyLimit (F : Discrete Empty ⥤ Type)` with the correct empty
`objectNames` was refused.

**Why it was necessarily refused before the fix (my own derivation, from pinned sources).**
`Empty` and `PEmpty` are distinct inductives (`Init/Prelude.lean:298`, `:308`), so the hardcoded
`base.isConstOf ``PEmpty` branch could never cover `Empty`. `Fintype Empty` exists
(`Mathlib/Data/Fintype/OfMap.lean:100`) and `Finite (Discrete α)` follows from `Finite α`
(`Mathlib/CategoryTheory/FinCategory/Basic.lean:37`), so `Finite (Discrete Empty)` synthesizes and
the old `Finite` branch at the then-line 2199 returned `finiteShapeWithoutNamingScheme`. `Empty` has
no `Infinite` witness, so the old fall-through gave the same error. There was no successful third
alternative.

**The repair** (`d0a0f81f`, 8 insertions / 4 deletions, `Semantic.lean` only) moves the
carrier computation up and inserts, *before* the generic `Finite` refusal:

```lean
2205  -- Zero objects require exactly zero names, including `Empty` and aliases of empty types.
2206  if (← synthInstance? (← mkAppM ``IsEmpty #[carrier])).isSome then
2207    validateExpectedLimitObjectNamesResult e index #[]
2208    return
```

The placement is load-bearing, not cosmetic: because `Finite (Discrete Empty)` synthesizes, an
`IsEmpty` branch placed after line 2209 would still refuse `Empty`. The evidence now shows
`Empty.instIsEmpty` (`Mathlib/Basic/IsEmpty/Defs.lean:33`) discharging the branch.

**Red/green, on byte-identical test bodies.** `f2032a0d` adds the two regressions and nothing else
(`git diff 22036a6b f2032a0d --name-only` = the test file only, +25 lines); `git diff f2032a0d
fdf7b163 -- LeanCategories/` = `Semantic.lean` only (the 8-line fix), so the red run's test bytes
**are** the final test bytes.

- Red: `build-timings/22036a6bd107-20261203T043310.235806200Z.log` (durable copy
  `build-logs/…same run…log`), same `LimitShapeNameTests.lean` selector, `Build completed
  successfully (5605 jobs)` then `:254:0: error: registration refused the empty naming field on
  Empty` and `:263:0: error: the extra Empty label returned the wrong structured failure`,
  `exit status 1`. Exactly the two intended reasons, both owned by the defect. Its TSV is the
  header only — no fabricated timings.
- Same-selector green: `build-timings/f2032a0d9b9c-20261203T043438.000392352Z.log`, `exit status 0`,
  10 timed jobs, no `error:` line.
- Committed-tree closure at the final revision: `build-timings/d0a0f81ff244-20261203T043511.746135589Z.log`,
  input `LeanCategories/Catalogue.lean`, `⚠ [5649/5724] Built
  LeanCategories.Catalogue.Registry.LimitShapeNameTests (2.1s)` (fresh build, not a replay),
  `Build completed successfully (7863 jobs)`, `exit status 0`; TSV line 17 is that 2.1 s row.

The durable `build-logs/` copies are **ignored** (`gitignore:4`), so the committed run record is
the `build-timings/*.log`; for every pair I diffed, the two differ only in the three
`build-timing:` routing lines, and both carry command, revision, toolchain `v4.37.0-rc1`, Mathlib
`7b706cc6…`, input, diagnostics and status.

## 3. Final dispatch, verified branch by branch (`Semantic.lean` at HEAD)

`validateLimitObjectNamesResult` (`2149-2216`), reached from `validateLimit` (`2311`) and from the
single registry write path `addSemanticEntryCheckedResult` (`3272-3282`) before
`persistSemanticEntry`:

| # | line | branch | result | evidence |
|---|---|---|---|---|
| 1 | 2157 | `whnf (limitShapeIndex e)` | aliases normalized under `.all` | alias rows |
| 2 | 2158-2161 | index has mvar | empty names only, else `nonStaticIndex` | census loop on both generic rows |
| 3 | 2162-2166 | `Discrete` + base `PEmpty` | exactly zero names | `alias_empty` / `alias_empty_extra` |
| 4 | 2168-2172 | `Discrete WalkingPair` | `left`,`right` | products / coproduct |
| 5 | 2174-2178 | `WalkingCospan` | `left`,`right`,`one` | pullback |
| 6 | 2181-2185 | `WalkingSpan` | `zero`,`left`,`right` | registered rows: none; branch present |
| 7 | 2188-2192 | `WalkingParallelPair` | `zero`,`one` | kernel / cokernel |
| 8 | 2193-2198 | `Discrete (Fin n)`, no mvar | exactly `0…n-1`, by value | `Fin 3` case |
| 9 | 2199-2204 | carrier = base of `Discrete`, else index | evidence carrier | `Empty`, `Nat` |
| 10 | 2206-2208 | `IsEmpty carrier` | exactly zero names | **`Empty` accept / `wrongObjectCount 1 0`** |
| 11 | 2209-2211 | `Finite index` | `finiteShapeWithoutNamingScheme` | bare/named `Bool` |
| 12 | 2212-2215 | `Infinite carrier` | empty names required, part-filled `unsupportedNamingScheme` | `Nat` bare / partial |
| 13 | 2216 | undecided | `finiteShapeWithoutNamingScheme` | instance-free `Two` |

Reachability and non-bypassability: `persistSemanticEntry` is `private` (`3212`) with exactly one
call site (`3282`), after the naming check; `Snapshot.lean:37-38` states the in-repo invariant that
`addSemanticEntryChecked` through `normalized_registry` is the only write path. The test rows prove
the naming validator never consults the free-form `e.shape` string — they use `"empty"`,
`"finite"`, `"two"`, `"natural_numbers"` and are accepted or refused purely on the declaration's
index. That is class-1 "self-asserted authority" closed.

## 4. Independent sibling and refutation sweep (my own, not copied)

Candidates for the same cause "a zero-object index is refused" and their outcome:

- `Discrete Empty` — accepted via `IsEmpty Empty` (fixed, tested).
- `Discrete PEmpty`, `Discrete (Fin 0)` — `PEmpty` branch, and the `Fin` branch with `n = 0`
  (empty `List.range`, size 0). `Fin.isEmpty`/`Fin.isEmpty'` exist
  (`Basic/IsEmpty/Defs.lean:42,45`) so the branch or the `IsEmpty` fallback both accept.
- `Discrete (ULift Empty)`, `Discrete (PLift Empty)` — `IsEmpty` instances
  (`Mathlib/Data/ULift.lean:41,93`), so accepted through the same branch. **Refuted as a
  counterexample.**
- `Discrete (Empty ⊕ Empty)`, `Discrete (Empty × Bool)`, subtypes and quotients of `Empty`,
  `Sigma` over `Empty` — `IsEmpty` instances exist (`Basic/IsEmpty/Defs.lean:58-92`); accepted.
- A user-defined empty inductive with no `IsEmpty`/`Finite`/`Infinite` instance → line 2216. This
  is the documented fail-closed bucket, identical to the `TwoObjectIndex` contract; it is a
  deliberate evidence requirement, not the arbitrary `PEmpty`-only asymmetry that the prior
  finding identified. **Not a violation.**
- `Discrete Bool`, `Discrete TwoObjectIndex` (bare and named) — `IsEmpty` absent, `Finite` present
  or undecided → `finiteShapeWithoutNamingScheme`. The same final build contains these four cases,
  so the `Empty` acceptance demonstrably did not reopen them.
- Non-`Discrete` static indices (a walking shape) — matched by `isDefEq` before the carrier
  branches. `WalkingCospan` is an `abbrev` (`Cospan.lean:48-49`), so `whnf` yields
  `WidePullbackShape WalkingPair`; the `isDefEq`-based branch still matches, which the pullback
  row's own registration at build time proves.
- Colimit direction: the validator never reads `e.colimit`; one resolver serves both directions,
  and `limitShapeIndex` selects `ColimitCocone` by the flag, so no equivalent-path divergence can
  arise. Both colimit rows validate during the build.

No reachable counterexample remains for the accepted/refused contract, so no `tasks_appended`
basis exists.

## 5. Registered-row census and name correctness

Ten `normalized_registry .limit` rows exist (grep over `LeanCategories/`), matching the independently
produced probe `.tmp-t031-review-reprobe.log` (`PROBE: registered limit rows = 10`):

| row | file:line | index | names |
|---|---|---|---|
| `lim.sets.diagram` | `Registration.lean:359-361` | generic `J` | 0 (correct) |
| `colim.sets.diagram` | `:363-365` | generic `J` | 0 (correct) |
| `lim.sets.pullback` | `:397-405` | `WalkingCospan` | `left`,`right`,`one` |
| `lim.sets.product` | `:407-414` | `Discrete WalkingPair` | `left`,`right` |
| `lim.modules.product` | `:416-423` | `Discrete WalkingPair` | `left`,`right` |
| `colim.sets.coproduct` | `:425-432` | `Discrete WalkingPair` | `left`,`right` |
| `colim.bil_w_form.cokernel` | `:434-441` | `WalkingParallelPair` | `zero`,`one` |
| `lim.groups.kernel` | `:443-450` | `WalkingParallelPair` | `zero`,`one` |
| `lim.groups.product` | `:452-459` | `Discrete WalkingPair` | `left`,`right` |
| `lim.sets.terminal` | `Terminals.lean:59-63` | `Discrete PEmpty` (`Functor.empty`, `PEmpty.lean:55`) | 0 |

Every name is Mathlib's constructor name, as FR-014 (`spec.md:490-495`) and D11
(`research.md:94-98`) require; the field's contract is `data-model.md:19` ("each name denotes an
object of the shape; names distinct") and `contracts/registry-additions.md:17`. Distinctness and
completeness are enforced jointly: the array size must equal the object count and each expected
label must resolve to the expected declaration, so a duplicate or extra label is refused by count
or `missingLabel`. Because each row's `normalized_registry` call runs this validator, the passing
build is itself proof that all eight named rows and the two zero-name rows are correct.

## 6. Test-quality review (full `test-guidelines`, policy index, cleanup reference)

Test module `Registry/LimitShapeNameTests.lean` (341 lines). Audit by case:

| lines | claim | class |
|---|---|---|
| 101-105 | every registered row validates (10 rows, incl. generic and zero-object) | owned substantive |
| 107-121 | the pullback leg at written `one` **is** the leg at `WalkingCospan.one` on the real `setsPullback` cone | owned substantive (T031 acceptance) |
| 123-140 | `Fan.proj left` = cone leg at `Discrete.mk WalkingPair.left` (`Fan.proj` is `π.app (Discrete.mk j)`, `Products.lean:73-74`) | owned substantive, independent oracle |
| 142-167 | `Fin 3` name `2` resolves to `Fin.mk 3 2` and `Fan.proj 2` = cone leg (valid last index `n-1`) | owned substantive |
| 169-175 | unknown label → `.unknownLabel id "outside"` with row identity | owned substantive |
| 177-187 | extra object at the public boundary → `.wrongObjectCount 4 3` (T031 acceptance) | owned substantive |
| 189-198 | valid label bound to the wrong value → `.wrongFiniteObject "1"` | owned substantive |
| 200-209 | pre-wrapped declaration → `.wrappedFiniteObject "0"` | owned substantive |
| 211-219 | fully named alias of `Fin 3` accepted | boundary |
| 221-230 | bare alias refused, `.wrongObjectCount 0 3` | owned substantive |
| 232-251 | alias `PEmpty` accepted; label refused `.wrongObjectCount 1 0` | owned substantive |
| 253-260 | **`Discrete Empty` accepted with no names** | owned substantive (regression) |
| 262-272 | **label on `Empty` → `.wrongObjectCount 1 0`** | owned substantive (regression) |
| 274-295 | `Bool` bare and named → `finiteShapeWithoutNamingScheme` | owned substantive |
| 297-318 | instance-free `Two` bare and named → `finiteShapeWithoutNamingScheme` | owned substantive |
| 320-339 | `Nat` bare accepted; partial names → `unsupportedNamingScheme` | owned substantive |

No case is redundant, dependency-owned, type-system-only or private trivia; no mock, skip, xfail,
`#guard_msgs`, `native_decide`, `sorry`; **no `try`/`catch` and no message-substring assertion**
(grep for `\btry\b|\bcatch\b|contains|splitOn|startsWith` returns nothing). Failures are asserted as
typed `Except` values with payload and row identity, so a wrong-but-differently-worded error still
fails. Positive controls (`.ok ()`) cannot be satisfied by a permissive validator because the same
suite's four refusal families would then fail; the negative controls cannot be satisfied by a
reject-everything validator because of the acceptance controls. The `empty`/`empty_extra` pair are
regressions for an *observed* defect and assert the correct positive behaviour, not the absence of
the old bug (`[LA-ABSENCE-PROOF]` not triggered).

Red/green: every regression has a red that fails for its owned reason, and the final module is
green on the committed tree. The four rewrite commits (`07a9cebd`, `d5309c80`) strengthened rather
than weakened assertions (added the `Fan.proj` leg check, row-identity checks, a positive control,
and split the conflated wrong-value/wrapped-declaration diagnostics); no test was deleted or
merged, so the cleanup decision table and mutation batch are not triggered. Higher tiers (`just
test`, CI) are the feature milestone's, not T031's; tier 1 here is the focused module plus the
Catalogue closure, both present.

## 7. Frontier review (all three skills)

**Classification.** Product: the `objectNames` field and `objectName?` (`Entry.lean:103-107`,
`119-125`), `LimitObjectNameError`, `limitObjectExpression`, the resolver/validators
(`Semantic.lean:2035-2220`), the eight row name tables, and the behavioural test module. Machinery
(required evidence, not new authorization): the committed run records and the four `results/`
reports. The diff introduces **no** workflow tool, gate, approval, readiness validator, dependency,
CI change or spec edit; `constitution M7` explicitly assigns schema and validators to this
repository as "an implementation means of the mathematics", and FR-014 makes the names a MUST, so
the validator is product behaviour, not an invented gate.

**Measurement, reused at the exact final revision.** `.tmp-t031-frontier-converge-4.log`:
`measured at fdf7b163`; ceremony ratio `58845 machinery LOC : 278877 product LOC`; candidate loop
commits `12 of 4117 (0.3%)` (subject-line heuristic, not a claim that they shipped nothing);
`17` self-refusal subjects; churn top-20 contains no T031 file; worst loop day is one commit. The
rise from `converge-3` (`52494`, at `464966a7`) is the three added evidence logs
(3516 + 1281 + 1280 lines) counted as machinery, not new tooling.

**Source-first defect/refutation.** I derived the pre-fix refusal from the pinned instances rather
than from the report, verified the correction at its actual site, and ran the sibling sweep in §4.
No metatest, no pinned count, no circular rule was added; the checks assert registry behaviour, not
document form. Candidate simplifications I considered and did not require: collapsing the two
shapes into a general "labels of the index" function (FR-014/D11 fix Mathlib constructor names per
shape; a general enumeration is exactly what the #187 analysis says must not be guessed), and
dropping the `Infinite` evidence requirement (that would restore the fail-open path T031-ALIGN-01
was about).

## 8. Evidence reuse decision

Reused, because the tested code, tests, fixtures and requirements are unchanged for the behaviour
they cover: wrapped-`Fin` red `688b175d…025425` (fails: "the public registration path accepted a
pre-wrapped finite object") / green `39df9a99…025616`; alias/`Bool` red `d5309c80…034722` / green
`a19ad8f8…034814`; instance-free `Two` red `0ed1535c…041410` (fails on exactly the two intended
`Two` cases) / green `270b2d23…041503`; committed closures `07a9cebd…030104`, `9a7bae37…034917`,
`69745dbd…041537`. Caveat recorded: the wrapped-`Fin` test body was rewritten after its red, so
that red proves the defect and not the final assertion text; the final text is proven by the final
green.

Not reused: the untracked `39df9a99…025528` run (red for the test's own stale expectation, not the
defect) and the untracked `584dea85…034403` run (`error: build failed`); neither is evidence and
neither is attributed. The 13 untracked starting-revision pairs are unrelated to this contribution.

Axioms: `.tmp-t031-axioms.log` (written 2026-12-03T04:35:06Z, after `d0a0f81f`) reports only
`propext`, `Classical.choice`, `Quot.sound` for every probed declaration, including
`validateLimitObjectNamesResult`, `resolveLimitObjectName`, `addSemanticEntryCheckedResult`; the
finite literals carry `propext` only. No added line contains `sorry`, `admit`, `axiom`,
`native_decide`, `set_option` or `implemented_by`; `native_decide` (18) and `sorry` (16) counts in
`LeanCategories/` are identical at `37be45cc`, `464966a7` and `fdf7b163`.

## 9. Scope and prohibitions checked

T031 only: the schema field, its filling on the ten existing rows, the resolver, and the test module
with the pullback-`one` leg identity and outside-name refusal. No T004/Phase 3 work, no new
production row (census still ten), no pushout/n-ary row, no spec/task edit, no issue mutation, no
publication, no repair by this auditor. T030 unchanged, #187 left open, T031 left unchecked.

## 10. Nonblocking notes (not acceptance blockers)

1. **Dead exception wrappers.** `validateExpectedLimitObjectNames` (`Semantic.lean:2114-2117`) and
   `validateFinObjectNames` (`2145-2147`) have no caller; their docstrings say "retained for
   `validateLimit`", which calls neither (`2311` calls `validateLimitObjectNames`). Removal or real
   reuse is cleanup; the behaviour is unaffected.
2. **Diagnostic asymmetry.** `wrongFiniteObject` carries no `actual`/`expected` payload while
   `wrongDeclaration` does (`2051-2055`). Rejection is correct and structured.
3. **Residual coverage relative to FR-014's general wording.** No second `Fin` arity, no
   out-of-range `Fin` label equal to `n`, and no colimit-injection identity are asserted. The
   behaviour is correct (one shared resolver; out-of-range names fail the count check, exercised on
   the cospan; `validateLimit` checks both colimit rows' direction), and T031's named acceptance is
   the pullback leg. The #187 specification-analysis recommendation for a parameter-dependent
   `Fin n` family remains open issue work: no parameterized row is registered, and inventing one is
   outside this authorization.
4. **Field-docstring precision.** `Entry.lean:105-106` ("Empty for zero-object shapes and for shapes
   with no declared finite presentation") can be read as licence to leave a concrete finite shape
   unnamed; `Semantic.lean:2211` refuses that. No contradiction in an actual row.
5. **Fail-closed on undecided shapes.** A nonfinite static index without an `Infinite` instance is
   refused (`2216`). Documented and deliberate; the alternative reopens the fail-open defect.
6. **Historical checkbox.** `8c8e454a` checked T031 with a then-"aligned" report; `584dea85`
   unchecked it. Net zero, and the retained first-round report is superseded by the three later
   `results/` reports; neither checkbox is evidence.
7. **Evidence copies.** `build-logs/` is git-ignored, so the durable copies I quote are worktree
   files; the committed run record for each is the byte-comparable `build-timings/<run>.log`.
8. **Higher tiers.** Full `just test`/CI not run; T031's tier-1 obligation is met and the milestone
   owns the rest.
9. **Lint.** The test module has nonfatal `emptyLine` warnings (106, 122, 141, 168, 176, 188, 199)
   and one long line (200).

## 11. Governing material I personally read

- The complete `Contribution alignment` section of `ai/spec-kit/workflows/README.md` from line 233:
  independent execution, focused feedback and evidence reuse, `Review procedure` steps 1-5,
  delivery conditions, autonomous-decision/blocker rules.
- Root `AGENTS.md` (593 lines) in full, including the evidence model, "Who writes here", the
  reasoning traps, and the §10 alignment lens; `CONTRIBUTING.md` (323 lines) in full (LC-01…LC-21);
  `INTENT.md`'s ownership sections; `docs/agents/reuse-gate.md` (operational gate).
- `.specify/memory/constitution.md`: M1-M13 and E1-E10 in full (M7 registry ownership, M8 search
  record, M9 authorship, M10 review, M11 definition-first, M12 workarounds, M13 evidence; E1 test
  tiers, E2 test design, E6/E7 logging and timing, E10 process invariants).
- Feature 001: `spec.md` FR-014 and the census context, `plan.md` (search row #187 and the FR-014
  plan entry), `tasks.md` T030/T031 and Phase 3, `data-model.md:19`, `checklists/requirements.md`,
  `contracts/registry-additions.md:17`, `research.md` D11.
- Live issue #187 through the public GitHub API: body, labels/state, and both comments (the
  published T030 search record and the `LC-187-PARAMETRIC-SHAPE-01` specification-analysis report).
- `test-guidelines/SKILL.md` in full, `policy-index/SKILL.md`,
  `test-guidelines/references/test-cleanup.md` (decision table and gates), and the applicable
  policy references invoked by them.
- All three Frontier skills in full: `frontier-simplify`, `frontier-simplify-audit`,
  `frontier-simplify-review` (finder/refuter/reproducer, contract-not-cases, sibling sweep).
- The full source under review at HEAD, the four retained `results/` reports (as leads only), the
  three build logs/TSVs quoted, the 16 committed timing pairs at header level, and the pinned
  Mathlib declarations cited above.

**Limitation.** I executed nothing, so behavioural claims rest on the committed run records (job
counts, diagnostics, exit status), the exact committed test bodies, and the pinned Mathlib source,
not on my own run. I did not read all 2,076 lines of `docs/agents/mathematical-simplicity.md` or all
1,729 lines of `INTENT.md`; the applicable ownership, reuse and alignment sections are reproduced
in `AGENTS.md` §10 and were read. That limitation does not touch a T031 obligation.

## 12. Conclusion

Return **`aligned`**. T031-FINAL-01 is closed with a same-bytes red, a same-selector green and a
fresh committed-tree closure; the prior three findings remain closed; the registered-row,
resolver, structured-error, red/green, sibling and Frontier obligations all hold; scope, T030, #187
and T031's unchecked state are intact. The notes in §10 are cleanup and coverage observations for
what follows, not conditions on this acceptance.

This audit ran no Lean, build, test, cache, installation, hook, publish, workflow advance,
issue/task mutation, repair or delegated review. The only artifact I wrote is this report in the
independent member directory.
