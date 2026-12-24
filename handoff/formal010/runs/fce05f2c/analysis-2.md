Verdict: no finding holds the loop open

# Specification Analysis Report: analysis 2 (check of the repair), run fce05f2c, feature 010

## Scope and limits

- Reviewed: `git -C /home/claude/lc-land diff c7b864b9 -- specs/010-public-api-functorial-transport` (4 files: `tasks.md`, `records/v1.3.md`, `plan.md`, `spec.md`; 65 insertions, 64 deletions; uncommitted in the working tree, HEAD c7b864b9).
- Read: `request.md`, `analysis-1.md`, `debt-notes.md` of the run; runbook `/root/ai/spec-kit/workflows/README.md` at ai 2a8371d ("Review findings", "Execution order check", "Native Git checkpoints"); severity rules of `speckit-analyze` (`/home/claude/dzackgarza/ai/opencode/skills/speckit-analyze/SKILL.md`, section 5); allocator source `/root/ai/spec-kit/workflows/formal/Tasks.lean` and `SpeckitAllocate.lean`.
- Other repositories: the clones of analysis 1 in `/tmp/an1` (ai-review-ci 8630094, lean-cas-dsl-leaf-contracts 8dfd505, cas-dsl ab9209b). Not fetched again; their state after those revisions is unknown.
- No Lean or Lake process was started. Nothing in a repository was changed. The only write is this file.
- Not done: the cycle computation over all 11,948 tasks of analysis 1 was not repeated. The cycle check below covers the two exchanged units, their prerequisites and their declared consumers.

## Earlier CRITICAL and HIGH findings

Analysis 1 has no CRITICAL finding and one HIGH finding.

| ID | Status | Evidence |
| --- | --- | --- |
| F1 (T040 before T011) | **Corrected** | Premise reassessed and upheld; the repair applies the stated correction in all four places. See below. |

**Premise of F1, reassessed.**

1. Request, quoted: "Then T011, then T040 (milestone v1.3b)." The order is the owner's coordinator's assignment, not an assumption of analysis 1.
2. The allocator does not skip a blocked head. `offered` in `formal/Tasks.lean` keeps a unit only when `leads head unit.1 && (blockers edges complete unit.1).isEmpty`: the unit must be the first unfinished one and have no open prerequisite. `SpeckitAllocate.lean:68` refuses any other binding ("Bind exactly the first unfinished committed unit"). The runbook phrase "first ready unit" therefore does not mean that T011 could have been bound past an unready T040.
3. T040 has the prerequisite `dzackgarza/lean-cas-dsl-leaf-contracts#16:T023`; in the clone at 8dfd505, T023 is open with prerequisites T020, T022, T011, and T011 there needs T034 and T035, all open.
4. T011 uses nothing of T040: its record reads `lean-toolchain` and `lake-manifest.json` of this repository and never `docs/toolchain.md`; no edge is declared between the two.
5. Necessity and cost: the correction is an exchange of two list positions. It adds no task, gate or mechanism. The simpler baseline (leave the order) fails the request, so the finding was warranted.

**The repair against the stated correction.**

| Place | Stated correction | In the diff |
| --- | --- | --- |
| `tasks.md` units | T011 Unit 13, `order = 12`; T040 Unit 14, `order = 13`; both in v1.3b | Done. The T040 block is moved unchanged; in T011 only `order` changes. Prerequisites, requirements, acceptance, paths and budgets are identical to c7b864b9. Units 1 to 20 are numbered without a gap and T020 keeps `order = 14`. |
| `records/v1.3.md` | Section T011 before section T040 | Done; the T040 section is moved with identical text. |
| `plan.md` milestone table | T011 before T040 | Done (rows exchanged, text unchanged). |
| `spec.md:581` | T011 before T040 | Done; the description of the row is reworded to follow the same order. |
| `tasks.md` header | Add the push at the end of a run's assignment | Done. It agrees with the runbook, "Native Git checkpoints": "When the unit completes its milestone, or the run's assignment ends, the graph pushes." `git config speckit.nativeGit` is `true` in this checkout. |

The repair also applies F3 and F4 (debt, short edits, as the "Next actions" of analysis 1 allowed). Both were checked for introduced defects:

- F4, new reason for the edge T042 to T001 (`records/v1.3.md:25`, `plan.md:125`): "the commit check of T001 elaborates `scripts/reference_graph.lean` … and before item 6 of T042 this rewrites a tracked file". Consistent with the sources: the commit tier compiles "the staged Lean files and their direct importers" (ai-review-ci `README.md:323`); T001 has `LeanCategories/Catalogue.lean` and `LeanCategories/All.lean` in its paths; `scripts/reference_graph.lean` imports both directly; item 6 of T042 is the one that stops the write. Record and plan now give the same reason.
- F3, "Time" paragraph: "the library is built before it, by the audit of the preceding paragraph or by `lake build`, also after ai-review-ci 005 T009 is published". No rule forbids it; the same record already prescribes `lake build` before a check (T042, Accept), and `AGENTS.md` regulates when a `lake build` may start, not whether.

## Execution order check (T011, T040 and their consumers)

Walked in the order the allocator selects: … T025 (Unit 12), T011 (Unit 13), T040 (Unit 14), T020 (Unit 15).

| Unit | Declared prerequisites | Capability used, and its provider | State |
| --- | --- | --- | --- |
| T011 | T001 to T008, T024, T025 | The pushed revision of v1.3a that `lake update lean_categories` pins: pushed after T025, the last task of v1.3a. `cas-catalogue-snapshot`: T024. `PublicTransportChecks.lean` with the eight checks and `coreMaps`: T004 to T008, T025. `ComputationProbes.lean`: present, changed by T001. `just test-push` with the nested package reported as `Not checked`: T042. | All providers are earlier in the list. Open external tasks before it: 1 (ai-review-ci 005 T009, through T024), as analysis 1 computed. |
| T040 | leaf-contracts 002 T023 | Its acceptance compares `lean-toolchain` and the Mathlib revision with `main` of that repository, which T023 changes. Edge used. The text of `docs/toolchain.md` says that the pair also holds for `Integration/RegistryConsumer`; T011 makes that true and now lands first. | Waits for T023 and its three open local prerequisites. Nothing of 010 is behind that chain: T023 needs T020, T022, T011 of its own feature only. |

Consumers:

| Consumer | Declares | Needs T040? | Effect of the exchange |
| --- | --- | --- | --- |
| leaf-contracts 002 T021 | T023, T011 (local), lean-categories#264:T011 | No | Its 010 prerequisite no longer stands behind T040. |
| cas-dsl 001, two tasks (lines 194 and 235 of its `tasks.md`) | lean-categories#264:T011 | No | The same. |
| lean-categories 011, first unit | lean-categories#264:T011 | No | The same. |
| 010 T020 | T011, lean-categories#276:T016 | No | Position unchanged: it stood after both units before the repair and stands after both now. |
| any task | lean-categories#264:T040 | none found in the clones | T040 has no declared consumer. |

Cycle check with list order counted as an edge: 010 T011 → 010 T040 (list), leaf T023 → 010 T040, leaf T023 → leaf T021 (list and declared), 010 T011 → leaf T021. No path returns to its start. No provider is missing, and no declared prerequisite of the two units is unused.

## Contradictions introduced by the repair

| ID | Source (quoted sentence, rule ID or policy code) | Location | Finding | Outcome | Consequence | Class | Correction |
| --- | --- | --- | --- | --- | --- | --- | --- |
| N1 (LOW, Inconsistency) | Request: "Decisions come from the specifications." | `tasks.md:3` against `records/v1.3.md:25` | The new header sentence says that the workflow also pushes when a run's assignment ends before the last task of a milestone. The record, on a line that the repair edited, still says "The branch is pushed once, after the last task of the milestone." The record holds T011, which is now pushed before the last task of v1.3b. | No. The workflow owns the push (runbook, "Native Git checkpoints"); no implementer pushes under either sentence. | No. Nothing that is built, tested or done changes. | Debt | In the record: "The branch is pushed after the last task of the milestone, or when the assignment of a run ends before it (`tasks.md`, header)." One sentence; no review follows. |

No other contradiction was found in the diff. The Deliverable line of milestone v1.3b in `tasks.md` still names `docs/toolchain.md` before the package; it states contents, not an order, and is not a finding.

## Conclusion

F1 is corrected. The repair introduces one debt finding (N1) and no holding finding. No finding holds the loop open.
