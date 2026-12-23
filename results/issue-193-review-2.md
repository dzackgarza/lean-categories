# Affected independent re-review — #193 / T004 reuse search

**Reviewer:** member `m1`, swarm `smx74fsfd` (read-only).
**Reviewed worktree:** `/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt001-t004`.
**Reviewed HEAD:** `f6755d7e82b49cfe0c8263c541ab673dd15fad6a`.
**Starting revision:** `08dea73bf4b39398d1e4fad285d6d6a81e5a607d`.
**Original authorization:** T004 only, native run `f8afdd17`; no T005 declaration and no broad build.

## Verdict: `aligned`

The corrected record is substantively complete and accurate enough to publish. Both original blocking findings and all requested minor clarifications are closed, the correction introduced no remaining duplication or wrong pinned-source line, and the unchanged evidence still supports the first review's verified conclusions. Publication/delivery status is separate and was not checked or treated as a content defect.

## 1. Sources and scope reviewed

I read the retained first review (`results/issue-193-review-1.md`, also `.ultramath/smx73oqsy/m1/review.md`), the full current `results/issue-193-search.md`, and both complete correction diffs/commit messages. I personally checked the affected declarations in the pinned Mathlib checkout at `../wt001-t031/.lake/packages/mathlib`; its HEAD is `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, matching `lake-manifest.json`. `lean-toolchain` remains `leanprover/lean4:v4.37.0-rc1`.

Governing material read: T004/T005 and their phase boundary in `tasks.md`; plan row #193, Search before authoring, and FR-001 implementation rows; spec FR-001; research D1; the issue #193 body and Expected Behavior from its public HTML page; constitution M8/M11; `docs/agents/reuse-gate.md`; CONTRIBUTING LC-09/LC-19; the workflow's full Contribution alignment, Focused feedback and evidence reuse, and Review procedure sections; and the current three Frontier skills plus the retained audit log. The issue body still contains the older structural-functor sentence, while its Expected Behavior expressly says that no route gives additive structure multiplicative names or vice versa.

This was an affected re-review, not a new search suite. No Lean build, dependency update, issue/task edit, workflow advance, publication, remote-status check, or delegation was performed.

## 2. Requested correction checks

### F1 — closed: `MagmaCat.of`

- Current record line 47 cites `Algebra/Category/Semigrp/Basic.lean:71` for `of`.
- In the pinned source, lines 63–66 are the `@[to_additive]` `CoeSort` instance, whereas line 71 is exactly `abbrev of (M : Type u) [Mul M] : MagmaCat := ⟨M⟩`.
- No stale `:65-66` citation remains in the current record.

### F2 — closed: distinct `NSMul` and `AddMonoid` owners

- Current record line 55 says `NSMul` is at `Algebra/Group/Monoid.lean:356-359` and `AddMonoid` at `:376-380`.
- Pinned source lines 356–359 are exactly `class NSMul` and its `nsmul` field. Lines 361–362 instead begin the `NPow` documentation. Lines 376–380 are exactly `class AddMonoid`, its `NSMul` extension, and the two scaling laws.
- The same pinned source has `NPow.npow` at 364–366, `Monoid`/`npowRecAuto` at 386–392, and `npow_eq_pow` with additive translation `nsmul_eq_smul` at 397–399, agreeing with the rest of the row.
- The current row contains no stale `:356-362`. Commit `f6755d7e` also removed the redundant intermediate clause introduced briefly by `6fb0dc32`; there is no remaining duplicated owner claim.

### F3 — closed: explicit `AddMagmaCat`, generation relationship correctly located

- Current record line 48 says `AddMagmaCat` is declared explicitly at `Semigrp/Basic.lean:44-47` and places `@[to_additive]` on `MagmaCat` at line 50.
- Those are the exact pinned declarations: the additive structure and its `[str : Add carrier]` field are written at 44–47; the attribute at 50 precedes the separately written `MagmaCat` structure at 51–54.
- The old `:44-49` range and the claim that the additive structure itself was generated are gone.

### F4 — closed: traceable commits, preserved history

The full commit messages, not merely their subject lines, contain:

- `6fb0dc32a3aadbc3ed8c5b3d5d67c6e62949b4f5`: `Record: results/issue-193-search.md (feature 001 T004, #193).` It also names the retained review path.
- `f6755d7e82b49cfe0c8263c541ab673dd15fad6a`: `Record: results/issue-193-search.md (T004, #193).`

The parent chain is `08dea73b -> fe587d82 -> 6fb0dc32 -> f6755d7e`. The originally reviewed `fe587d82b7b5cf0d8df09046ae1bb607c5dd9b35` remains an ancestor and its record blob is still 907 lines/44,686 bytes, exactly as the first review recorded. Thus the corrections were appended without rewriting that reviewed history.

The retained first review is byte-identical to `.ultramath/smx73oqsy/m1/review.md` (SHA-256 `a0c3b40f68ab08e93dd1a7f830d48a8ea59809da327e90f61c7b1b97d7f9a82f`).

### F5 — closed: issue-description conflict expressly resolved under binding semantics

- Record lines 71–74 now explicitly identify the older issue-description sentence calling `AddGrpCat.toGrp` structural and state that binding D1, FR-001 and T005 require `fun.additive_groups.to_groups` to be non-structural because this route renames addition as multiplication.
- D1 (`research.md:9-17`), FR-001 (`spec.md:402-403`), T005 (`tasks.md:100-114`), and the plan (`plan.md:157-160`) all require precisely that non-structural semantics. No governing requirement was changed by this contribution.
- The pinned `EquivalenceGroupAddGroup.lean:52-57` defines `toGrp` using `Multiplicative X`; `groupAddGroupEquivalence` at 75–79 makes it the inverse functor of the categorical equivalence. The record's reuse conclusion therefore remains mathematically and contractually aligned.

### F6 — closed: index evidence distinguished from capped returned files

- Record lines 123–127 state that `MatchCount`/`FileCount` cover the complete index and at most 20 files are returned. The affected rows now distinguish index-level owners from their capped lists: `MonCat` (135), `Mul` (138), `Add` (139), and `AddSemigroup` (146).
- The `Magma` row (145) now calls TypeTopology an **index-level** reference and points to `MagmaCat` for the returned file. This is accurate: the capped `Magma` response contains no TypeTopology file, while the `MagmaCat` response contains both `source/Categories/Examples/Magma.lagda` and `source/Categories/AW-MSciProject.lagda`.
- My raw-response comparison confirmed that the capped `MonCat` list lacks `MonCat/Basic.lean`, the `Mul` and `Add` lists contain uses rather than the declaration files, and the `AddSemigroup` list likewise does not establish the source owner. Pinned source/Loogle evidence, not those capped lists, establishes the owners.
- Both formal-conjectures mentions now name `FormalConjectures/Paper/MonochromaticQuantumGraph.lean` (record lines 166 and 185). The official raw source exists at that path and declares its general operations under `[Semiring α]`; it is an application, not an alternative magma owner.

## 3. Unchanged evidence rechecked

- **Corpus:** a read-only Python comparison of every raw response, `corpus-summary.json`, `corpus-commands.tsv`, the record table, and the appendix found no discrepancy. All 23 literal commands and table rows agree with raw `MatchCount`, `FileCount`, and returned counts. All 23 appendix sections contain exactly the same 289 ordered repository/path/language entries as the raw `Files` arrays. The cap-versus-index distinctions above come directly from this comparison.
- **Formal-conjectures refinements:** raw `fc-1`, `fc-2`, `fc-3` results remain respectively 0/0, 2/2, and 0/0. The two returned files are exactly `FormalConjecturesForMathlib/NumberTheory/AntichainPowers.lean` and `FormalConjecturesForMathlib.lean`. The retained source snapshot names 2,221 documents indexed at `2026-12-03T05:00:12.302558195Z`, and the refinement JSONs postdate the full-corpus pass.
- **Loogle:** all 14 retained HTML responses exist, have summary `curl_status` 0, and match the record's counts/unknown-identifier outcomes. Every summarized sample hit was found in its HTML after standard HTML-entity decoding. The footer identifies Loogle `9f11169` serving Mathlib `24cdd2a3bf355b889ca11132165e97681ef7252f`. The namespace and `npow`/`Monoid.npow` refinements remain honestly characterized.
- **`#find`/`#check`:** I inspected `Find.lean` and `find.log` plus the first reviewer's preserved replay artifacts rather than starting another Lean run. The replay source is byte-identical to the retained probe; its 25 substantive output lines are identical to `find.log` after removing linter-warning blocks, and replay stderr is empty. The preserved no-`Adjunctions` run has exactly the two named unknown-constant errors. This supports the prior exit-0 replay finding without rerunning it here.
- **Output guard:** the read-only `python3 scripts/output_check.py` check printed `0 of 20 recent commits realized a definition (0%)` and listed all three T004 commits as `no realization`. It exits 1 by design after printing the guard instruction; this is the guard result described in the record, not a failed Lean/test run.
- **Frontier evidence:** the successful retained `frontier-before-implement.log` was inspected. This Markdown-only correction adds no machinery, gate, validator, test, fixture, or process artifact. No test-guidelines/setup investigation or broad acceptance run is needed for these edits.

## 4. Contribution boundary and regression check

`git status --porcelain=v1 --untracked-files=all` is empty. The complete diff from the stated starting revision to reviewed HEAD contains only:

- `results/issue-193-search.md`
- `results/issue-193-review-1.md`

There is no diff under `LeanCategories` or in the owning tasks file; T004 and T005 remain unchecked, and no T005 declaration or implementation was introduced. The first correction changes only the record and adds the retained review; the second changes only the record. Inspecting every changed citation and prose hunk found no new wrong line, stale owner range, duplicated natural-power sentence, or unrelated requirement change.

**Final verdict: `aligned`.** The record is ready as substantive T004 content. This verdict neither asserts nor requires prior publication; delivery/publication remains a separate workflow obligation.

Report absolute path: `/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.ultramath/smx74fsfd/m1/review.md`.
