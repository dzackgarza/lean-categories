# Specification Analysis Report: analysis 1, run fce05f2c, feature 010

**Verdict.** One HIGH finding holds the loop open (F1). It is a short edit of the planning files. There is no CRITICAL finding. Six findings (F2 to F7) are debt. No finding changes a mathematical statement, a public name or a test, and none prevents the binding of T042, T001 to T008, T024 or T025.

**F1 in one sentence.** The request says "Then T011, then T040"; `tasks.md` has T040 before T011, and the workflow binds units only in list order, so T011 would wait for four open tasks of lean-cas-dsl-leaf-contracts that it does not use.

## Scope, hooks and limits

- **Analysed revision:** `/home/claude/lc-land` at 3ca972f8, clean before and after. Feature 010 is identical at `origin/main` c7b864b9.
- **Authority:** `/home/claude/lc-land/.specify/workflows/runs/fce05f2c/request.md`, the sealed commission e4b0e87f, constitution 5.2.0, `AGENTS.md`, and the runbook `~/ai/spec-kit/workflows/README.md` (ai 2a8371d).
- **Artifacts:** `spec.md`, `plan.md`, `tasks.md`, `records/`, `interface.md`, `core-obligations.md`, `computation-derivations.md`, `research.md`, `debt.md`, the checklist, and the reviews and `debt-notes.md` of this run.
- **Hooks:** none to run. lean-categories has no `.specify/extensions.yml`; `~/ai/.specify/extensions.yml` has `hooks: {}`; frontier-simplify registers no `before_analyze` or `after_analyze` hook.
- **Prerequisite script:** `~/ai/scripts/speckit-prerequisites` fails without `.specify/feature.json`. With `SPECIFY_FEATURE_DIRECTORY` set to the feature it passes.
- **Other repositories,** as clones of their `main`: ai-review-ci 8630094, lean-cas-dsl-leaf-contracts 8dfd505, cas-dsl ab9209b, lean-cas-dsl-leaves 74653ad, lean-jupyter-kernel 1cfe03d.
- **Not checked:** compilation at the present pin. No Lean or Lake process was started. The branch `origin/handoff/formal010-v2` (b64aaa0b) was read as feasibility evidence only; its proofs were not checked.
- **Side effect outside the repository:** clones and three graph scripts in `/tmp/an1`.

## Findings

Holding requires two yes answers (runbook, "Review findings"), severity CRITICAL or HIGH, and a remedy by an artifact edit.

| ID | Category | Severity | Location(s) | Summary | Recommendation | Class |
| --- | --- | --- | --- | --- | --- | --- |
| F1 | Inconsistency, execution order | HIGH | `tasks.md` Units 13 and 14 (`order` 12 and 13); `records/v1.3.md:577` and `:620`; `plan.md:91-92`; `spec.md:581` | T040 stands before T011, against the request. T011 cannot be bound until T040 and its external provider land. | Exchange the two units; see "F1 in detail". | **Holding** |
| F2 | Inconsistency | MEDIUM | `plan.md`, "Owner task dispatch"; `core-obligations.md:5-7` | Both name the `research-plan` and `research-task` route for the mathematical tasks. The sealed commission assigns them to `owner-sdd`, which has no separate statement stage. | State in both places that commission e4b0e87f runs T001 to T008, T024, T025 and T011 through `owner-sdd`, with the statements fixed by `interface.md` and `core-obligations.md`. | Debt |
| F3 | Inconsistency | MEDIUM | `records/v1.3.md:27` and `:29` | The declaration audit is required only until ai-review-ci 005 T009 is published, but "Time" relies on that audit to build the library before the 120-second commit check. | In "Time", say that the library is built, or the audit run, before each commit check, also after T009 is published. | Debt |
| F4 | Inconsistency | LOW | `records/v1.3.md:25`; `plan.md:125-126` | The two texts give different and inaccurate reasons for the edge from T042 to T001. The edge itself is used: T042 item 6 stops `scripts/reference_graph.lean` from rewriting a tracked file. | Give this one reason in both places. | Debt |
| F5 | Inconsistency | MEDIUM | `spec.md`, FR-011; `records/v1.3.md`, T042 | FR-011 says that the push check compiles "every module that imports one of them, directly or through other modules". The record leaves out `Integration/RegistryConsumer/RegistryConsumer.lean` with a `Not checked` line. | Name this exception in FR-011: `just test-registry-consumer` checks that package. | Debt |
| F6 | Inconsistency | LOW | `debt.md`, second row; `records/v1.3.md:43`, T042 | Both say that the shared push tier exits 0 on a Lean `No result`. Since ai-review-ci fac7edf it refuses. | Delete the sentence in the record. Change the `debt.md` row only when ai#209 permits edits there. | Debt |
| F7 | Underspecification | LOW | `records/v1.3.md`, T024 item 4 | T024 adds `TransportNameProbes.lean` and has `LeanCategories/All.lean` in its paths, but does not say whether the new module is imported there. | Add one sentence that decides it, and say that the executable root `SnapshotMain` is not imported. | Debt |

### Source and score

| ID | Source | Outcome | Consequence |
| --- | --- | --- | --- |
| F1 | Request: "Then T011, then T040 (milestone v1.3b)." | **Yes.** The requested order cannot be executed: `speckit-flow bind` accepts only the first unfinished unit. | **Yes.** The binding order changes, and T011 no longer waits for four tasks in another repository. |
| F2 | Request: "Decisions come from the specifications." | No. The commission admits `owner-sdd`, and this run is already bound to it. | No. Only the description of the route is wrong. The runbook rule on a completed statement run applies "before `research-task` starts", which this run does not use. |
| F3 | Request: "one commit for each task, and the Inspect and Acceptance commands of the milestone passing" | No. T024 and T025 build `LeanCategories.All` in their own acceptance, through `lake exe cas-catalogue-snapshot`. For T001 to T008 the audit is still prescribed. | No. An implementer builds the library first under either reading. |
| F4 | Request: "T042 has its own run 2c793fb1 … which lands first." | No. The order is right. | No. Only the stated reason changes. |
| F5 | `spec.md`, FR-011 | No. T011's own recipe checks the package. | No. The record already decides the behaviour. |
| F6 | `records/v1.3.md`, T042 | No. T042's wrapper refuses a `No result` in either case. | No. Nothing that is built changes. |
| F7 | Constitution M9: "the import lines in `LeanCategories/All.lean` for the modules that it adds are part of its task" | No. T024 and T025 run the module directly, and the push tier compiles it. `ComputationProbes.lean` is a present probe that is not imported. | No. One import line, inside the declared paths. |

F7 is an omission in a record, not an instruction against M9, so it is not CRITICAL.

Already in `debt-notes.md`, and not reported again: D3, D4, S1, S2 and S3. F3 to F5 were first found in run 2c793fb1, analysis 3 (N1 to N3). That run disposed of them as `debt.md` rows, but neither `debt.md` at HEAD nor this run's notes hold them.

### F1 in detail

**Evidence**

1. The request orders "Then T011, then T040". The commission e4b0e87f says the same: "T011; T040 waits for lean-cas-dsl-leaf-contracts 002 T023 and is not in this assignment".
2. The allocator offers only the unit that leads the list: `offered` in `~/ai/spec-kit/workflows/formal/Tasks.lean:135-148`, `assignmentError` in `SpeckitOrder.lean:292` ("The first unfinished assignment is …, not …"), and `SpeckitAllocate.lean:66` ("Bind exactly the first unfinished committed unit").
3. T040 has the prerequisite lean-cas-dsl-leaf-contracts 002 T023. T023 is open and needs T011 of that feature, which needs T034 and T035. All four are open at 8dfd505.
4. T011 uses nothing of T040. It reads `lean-toolchain` and `lake-manifest.json` of this repository, not `docs/toolchain.md`. `tasks.md` declares no edge between the two.
5. T011 has open direct consumers in other repositories: cas-dsl 001 T202 and T203, and lean-cas-dsl-leaf-contracts 002 T021. No task declares T040 as a prerequisite.

| Order of the two units | Open external tasks before T011 | Open external tasks before T040 | Cycles in 11,948 tasks |
| --- | --- | --- | --- |
| Now: T040, T011 | 5: ai-review-ci 005 T009; leaf-contracts 002 T034, T035, T011, T023 | the same 5 | 0 |
| Corrected: T011, T040 | 1: ai-review-ci 005 T009 | the same 5 | 0 |

The list order of every feature counts as an edge in this computation.

**Correction** (no prerequisite, statement, acceptance command or task ID changes)

- `tasks.md`: make T011 Unit 13 with `order = 12`, and T040 Unit 14 with `order = 13`, both still in milestone v1.3b.
- `records/v1.3.md`: put the section T011 before the section T040.
- `plan.md:91-92` and `spec.md:581`: list T011 before T040.
- `tasks.md`, header: it says that the repository is pushed after the last task of a milestone "and at no other point". The workflow also pushes when a run's assignment ends (runbook, "Native Git checkpoints"). Add that case, because T011 lands and is pushed while T040 is still open.

## Execution order check

**Method.** The units were walked in list order. Each prerequisite was resolved in the clones, followed transitively across features, and compared with the text and acceptance of its consumer. Feature 010 names no repository-wide order file, so the allocator uses the list of the feature alone.

**Graph.** 11,948 tasks and no cycle, also with the list order as edges. Five prerequisites elsewhere do not resolve: ai#50 T006, and cas-dsl#31 T055, T173, T178 and cas-dsl#33 T186. None is in the closure of a unit of 010. No unit of 010 has a prerequisite later in its own list.

### Units of the request

| Unit | Declared prerequisites | What the consumer uses | State |
| --- | --- | --- | --- |
| T042 | T041; ai-review-ci 005 T010 | Tests that compile at the pin; the tier's treatment of nested packages | Both done. Lands through run 2c793fb1. |
| T001 | T042 | A commit check that leaves tracked files unchanged | Waits for T042 only |
| T002 | T001 | Body machinery and the interface module | Internal, in order |
| T003 | T001 | The interface module; the one-point set | Internal, in order |
| T004 | T002, T003 | S(X,1) and S(f,1); the pointed constructors | Internal, in order |
| T005 | T003, T004 | U and the pointed maps; F, for the composite U∘F | Internal, in order |
| T006 | T001, T003 | Body machinery; the pointed constructors | Internal, in order |
| T007 | T002, T003 | K = S(1,1); the pointed constructors for E₀ and E₁ | Internal, in order |
| T008 | T004, T005, T006, T007 | Checks "stated with the public declarations of T001 to T007" | Internal, in order |
| T024 | T008; ai-review-ci 005 T009 | The rows that receive names; the output `linter.declaration.simpNF` in its acceptance | **T009 is open.** It is first in its list, and its prerequisites T003 and T013 are done. It must land before Unit 11 is bound. |
| T025 | T024, T042 | `TransportNameProbes.lean`; the push check of the milestone | Internal, in order |
| T011 | T001 to T008, T024, T025 | The pushed rows, bodies and snapshot | F1 |
| T040 | leaf-contracts 002 T023 | Its acceptance compares both toolchain files with that repository's `main` | Edge used. Four open tasks. |

Every prerequisite in this table is used, and each has a provider.

### Later units

"Open" is the number of open tasks in other features in the transitive closure of declared prerequisites. The rows marked * were counted with clones a few commits older.

| Units | Direct prerequisites in other features | Open |
| --- | --- | --- |
| T020 | lean-categories#276 T016 | 173 |
| T009, T021, T010, T608, T022, T012, T605 | cas-dsl#2 T168; T608 also #276 T012 | 205 |
| T023, T016, T606, T017, T607 | cas-dsl#2 T182 | 236 |
| T018 | ai#84 T004, done | 0 |
| T019, T014, T600, T601 | ai-review-ci#573 T009 | 7 |
| T015, T602, T603 | #248 T350, T360, T600 | 12 |
| T013, T604 | none direct | 217 |
| T026, T028, T029 | #275, #278, #276 T007 | 284, 280, 50 |
| T031, T032, T033 * | #278, #276 T007 | 375, 359, 391 |
| T030 * | #278, #279, #276 T007 | 75 |
| T034 * | #280, #276 T007 | 490 |

Each capability that these units name has a provider earlier in the order:

| Capability | Provider | Consumers |
| --- | --- | --- |
| `cas-catalogue-routes` | 013 T007 | T021, T010, T608, T022, T012, T017, T026, T034 |
| Obligations and `check_statement.py` | 013 T001, T002 | T608, T016, T017 |
| `check_additive.py` | T020 | T021, T012 |
| Snapshot executable | T024 | T020 |
| `test-registry-consumer` | T011 | T605 |
| Heads of bodies | T009 | T010, T017 |
| Checked definitions in the kernel | cas-dsl 001 T161, T509 | T009; T010 uses T509 |
| `timing-history` and the timing records | T019; T014, T018 | T013 |

No later unit has a missing provider or a cycle. The cross-feature edges from T020, T009 and T023 have their reasons in the records: the last change of a row kind, the kernel recorded before the diagonal is published, and the frozen core.

## Coverage summary

| Requirement | Has task | Task IDs | Notes |
| --- | --- | --- | --- |
| FR-001 | Yes | T001 to T008, T025, T011, T009, T010, T608, T012, T016, T606, T017 | |
| FR-002 | Yes | T001 to T003, T008, T024, T025, T011, T009, T012, T016, T606, T017, T029 | |
| FR-003 | Yes | T004 to T007, T010, T608, T012, T017 | |
| FR-004 | Yes | T002, T004 to T008, T011, T010, T608, T012, T016, T606, T017, T026, T028 to T034 | There is no T027 |
| FR-005 | Yes | T001 to T008, T025, T011, T010, T608, T012, T017 | |
| FR-006 | Yes | T001, T011, T020, T021, T022, T012, T023 | |
| FR-007 | Yes | T009, T012, T016, T606, T017 | |
| FR-008 | No task, by design | none | Met by the committed catalogue items and the `replaced-tasks.md` files of 001, 005 and 009, which exist. Outside the request. |
| FR-009 | Yes | T018, T019, T014, T600, T601, T015, T602, T603, T013, T604 | |
| FR-010 | Yes | T002, T004 to T008, T011, T009, T021, T010, T608, T022, T012, T605, T017, T607 | |
| FR-011 | Yes | T041, T042, T040, T011 | F5 |
| FR-012 | Yes | T024, T025 | |
| SC-001 to SC-005, SC-008 | Yes, through the FRs | the tasks of those FRs | Not listed as keys on tasks |
| SC-006 | No task, by design | none | Follows FR-008 |
| SC-007 | Yes, through FR-009 | the tasks of FR-009 | |
| SC-009 | Yes | T011, T605, T607 | |

**Request coverage.** Every task that the request names has a unit, a record and acceptance commands: T042, T001 to T008, T024, T025, T011 and T040. The Inspect and Acceptance commands of v1.3a use files that T025 and T024 create.

**`tasks.md` against the records.** Paths, budgets, requirements and prerequisites agree for all 45 tasks by script. Acceptance texts agree. The script also flagged 11 tasks that stand last before a milestone heading; for T025 the extra text is the next heading. The other ten have the same position and were not read one by one.

## Constitution alignment issues

There is no conflict with a MUST rule. F7 is an omission under M9. The independent review of definitions that M10 asks for falls to the contribution audit of `owner-sdd` in this run.

## Unmapped tasks

None. Each of the 45 tasks has a requirement and a record, and each record has a task.

## Metrics

| Metric | Value |
| --- | --- |
| Requirements | 21 (12 FR, 9 SC) |
| Tasks | 45 (1 done, 44 open) |
| Requirements with at least one task | 19 of 21 (90 %); FR-008 and SC-006 are met by committed documents |
| Ambiguity findings | 0 |
| Duplication findings | 0 |
| CRITICAL / HIGH / MEDIUM / LOW | 0 / 1 / 3 / 3 |
| Holding / debt | 1 / 6 |

## Next actions

1. Correct F1 at the planning files, then run the follow-up analysis on that edit.
2. Record F2 to F7 in `debt-notes.md` of this run, not in `debt.md`: the request says "No rows are added to debt.md of feature 010 until dzackgarza/ai#209 is fixed." F3 and F4 are one sentence each and can be corrected with F1.
3. Land T042 (run 2c793fb1) before T001 is bound.
4. Land ai-review-ci 005 T009 before T024 is bound. It is ready now.
