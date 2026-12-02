# Independent read-only audit — native owner-sdd 9f56becf / T030 #187

verdict: tasks_appended

Reviewed head: `4c70d5683d19381fef11d5061080c8d85b9f5f57`.
Reviewed report SHA-256: `cd593773157ca0789e42ece4dd64da6722382849860c3a138b7c4d854733294c`.
I am a fresh non-author reviewer. I made no repository, issue, workflow, or external edits.

## Findings, ordered by severity

### 1. BLOCKER — the required record is not in issue #187

`specs/001-catalogue-inputs-for-the-cas/tasks.md:17-20` makes `gh issue view <issue> --comments` the search-task check, and `tasks.md:88` assigns that obligation to T030. `plan.md:84-89` likewise requires the record in the issue. The contribution calls itself only a local issue-comment candidate and admits non-delivery at `results/issue-187-search.md:7-12,160-167`.

Independently, the GitHub read-only API returned `[]` from `GET /repos/dzackgarza/lean-categories/issues/187/comments?per_page=100` at 2026-12-02T23:04:34Z; the issue itself reported `comments: 0`. `gh auth status` exited 1 as unauthenticated, and `gh issue view 187 --comments` exited 4 requesting authentication. Thus both actual publication and executable acceptance remain unmet.

**Correction:** through an authorized issue-write path, publish the corrected complete search record as a comment on #187, establish the required `gh` read access, and verify that exact comment with `gh issue view 187 --comments`. Leave T030 unchecked and do not start T031 until this passes.

### 2. MAJOR — supplementary searches are not reproducible under M8

Constitution M8 (`.specify/memory/constitution.md:112-122`) requires a reproducible record; `tasks.md:17-18` requires every query, surface, and hit. The report explicitly says at `results/issue-187-search.md:144-146` that literal provider query strings were not retained, while `:148-154` records Linkup/Ceramic/web/Zulip/Reservoir outcomes including negative outcomes. The bounded conclusion at `:26-28` also includes supplementary web slices in its observation. The disclosure is honest and the report does not use these as global nonexistence evidence, but it does not supply the missing queries or make those searches reproducible.

**Correction:** recover or rerun those searches and record each literal provider query, surface/date, and exact hit/outcome, retaining raw evidence. Until then, keep them only as explicitly non-evidential handoff notes and do not use their negative outcomes in the bounded conclusion. This finding does not undermine the positive declaration-owner results, which are independently reproducible from sections 1–4.

## Evidence personally checked

- Ran `git show --stat --oneline 4c70d568`, the complete base-to-head diff/log, name checks, staged/unstaged diffs, and status. The only attributable change is new `results/issue-187-search.md` (289 lines). HEAD remains the reviewed SHA, tracked state is clean, and ignored scratch is preserved. No `LimitEntry.objectNames`, catalogue row, issue-tree, task-file, T031, or Lean source change exists.
- Read the specified repository/global governing files, full US3 acceptance/plan/research/task/data-model/contract sources, workflow Review procedure, test-guidelines plus policy-index/proof rules, and all three Frontier skills. No product test or red/green obligation applies to this prose-only research contribution; no T031 test obligation was invented.
- Confirmed the Mathlib checkout is exactly `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`. Read owner lines: `WalkingPair.lean:36-39` (`left/right`), `Cospan.lean:44-64` (cospan and generated span labels), `Equalizers.lean:62-65` (`zero/one`), and `Products.lean:68-74` (`Fan.proj`). Starting-revision `git grep` found no `objectNames` in `LeanCategories/`.
- Read `commands.tsv`, `summary.tsv`, `Find.lean`, and `find.log`. Replayed the probe with the pinned Lean 4.37.0-rc1: exit 0 and the same constructor/projection output and two warnings. An initial ambient-Lean-4.33.1 attempt was an invalid environment and failed on an incompatible olean header; the exact required toolchain passed without file changes.
- Programmatically compared all eight corpus JSON files against the report: counts match; all 100 returned entries match repository, path, order, and every `BestLineMatch`; all responses have `Crashes: 0`. Decoded relevant hits, including the exact `Products.lean:73` owner. Confirmed literal `Limits.Fan.proj=0/0/0`, successful `Fan.proj=104/20/20`, and both bounded `objectNames` misses. The added `Fan.proj` invocation's absence from the original TSV is explicitly disclosed.
- Fetched all 11 official declaration anchors: HTTP 200 with the claimed constructors/owners. Live docs name a newer source revision, as the report warns. Replayed all six Loogle queries: unqualified `WalkingPair` gives `unknown identifier` plus the qualified suggestion; qualified counts are exactly 1,938, 756, 427, 1,283, and 32, with the claimed hits.
- Replayed service outcomes: LeanSearch GET gives 405; all six documented POST queries give 500 `Internal Server Error`; Reservoir GET gives 404. They are correctly presented as unavailable/bounded, not zero-result mathematical searches.

## Separate assessments

**(a) Local technical/content quality:** The declaration owners, literal-vs-short-query distinction, bounded misses, appendix, official links, and unavailable-service treatment are accurate. No bounded miss is inflated into global nonexistence. The positive reuse conclusion is well supported. The record nevertheless has the supplementary-query reproducibility defect above, so its description as a “complete issue-comment candidate” is not yet justified. The single artifact adds no unnecessary gate, schema, tooling, or T031 machinery under the Frontier criteria.

**(b) T030 acceptance/publication:** **Unmet.** A correct local candidate is not the required issue comment, and the issue still has zero comments.

## Remaining prerequisites and review freshness

Resolve finding 2, publish the resulting complete record on #187, and obtain the real `gh issue view 187 --comments` acceptance evidence. Then obtain independent re-review of the changed record and actual publication through the existing run. This audit is fresh only for the reviewed bytes and requirements above; changes to the report/comment or other relevant inputs require affected re-review before delivery. A new turn alone would not invalidate unchanged evidence.
