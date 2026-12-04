# Independent read-only re-review — native owner-sdd 9f56becf / T030 #187 (corrected record)

verdict: tasks_appended

Reviewed head: `9bb2cf10c88a3213217862d96837ab26eba817c4`.
Starting revision: `c98f0b8225b683cf93afb44876b81510fa3ad10f`.
First reviewed commit: `4c70d5683d19381fef11d5061080c8d85b9f5f57`.
Worktree: `.scratch/wt001-t030`. Pinned Mathlib: `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`.
I am a fresh non-author reviewer. I made no repository, issue, workflow or external edits and
started no other workflow or audit.

## Findings, ordered by severity

### 1. BLOCKER (unchanged, still open) — the required record is not in issue #187

`specs/001-catalogue-inputs-for-the-cas/tasks.md:17-20` makes `gh issue view <issue> --comments`
the check of a search task and requires the record to name each query, each surface and each hit;
`tasks.md:88` assigns that obligation to T030 and it remains `- [ ]`. `plan.md:86-89` puts the
record in the issue; constitution M8 (`.specify/memory/constitution.md:119-120`) says "The search
record must be reproducible. Its place is ... the owning issue for any other work"; `AGENTS.md:8`
("The issue body and comments hold the current plan, tasks, progress and evidence") and
`AGENTS.md:420` agree. The contribution states the non-delivery itself at
`results/issue-187-search.md:7-12` and records zero comments and no write mechanism at `:150-155`.

Evidence: the last read of `GET /repos/dzackgarza/lean-categories/issues/187/comments?per_page=100`
returned `[]` with `comments: 0` at 2026-12-02T23:04:34Z, and `gh auth status` exited 1
unauthenticated (`results/issue-187-review-1.md:15`, reused, not rerun). Run `9f56becf` is `paused`
at the `execute` gate (`.specify/workflows/runs/9f56becf/state.json`), consistent with `:156-157`.

**Correction:** through an authorized issue-write path, publish the corrected complete record as a
comment on #187 and verify that exact comment with `gh issue view 187 --comments`. Until then leave
T030 unchecked and do not start T031.

### 2. Prior finding 2 — RESOLVED by exclusion, not by rewording (verified)

`git show 9bb2cf10 -- results/issue-187-search.md` is exactly two hunks. (i) The bounded conclusion
at `:26-31` now reads "No reusable registry-level `objectNames` field appeared in the searched
local/corpus slices", dropping the earlier "or supplementary web slices" and "or package", so no
web outcome supports the conclusion. (ii) The whole supplementary table is deleted and replaced by
`:144-146`: "Earlier exploratory web searches whose literal provider query strings were not
retained are **excluded from this search record**. Neither their hits nor their misses support any
statement in the bounded conclusion." The platform section was renumbered 6 → 5. A grep for
`linkup|ceramic|zulip|web search|supplementary` over the current file returns only `:144`. No
unlogged hit or miss survives in any evidence section or in the conclusion. The permitted
correction path (exclude rather than rerun) is satisfied, so resolving it required no repeated
search. Sections 1–4, all Loogle rows, the official anchors and the whole appendix are byte
identical to `4c70d568` — the diff touches nothing else.

### 3. MINOR — the `#check Fan.proj` cell labelled "Exact result" is an abbreviation of the retained output

`results/issue-187-search.md:60` records
`{β : Type w} {C : Type u} [Category C] {f : β → C} (p : Fan f) (j : β) : p.pt ⟶ f j`.
The retained `.tmp-t030-search/find.log:32-33` actually prints
`CategoryTheory.Limits.Fan.proj.{w, v, u} {β : Type w} {C : Type u} [Category.{v, u} C] {f : β → C}
(p : Fan f) (j : β) : p.pt ⟶ f j`. The elided universe annotation and the weakened
`[Category C]` are not false — the statement is the same — but the column says "Exact result".
**Correction:** quote the log verbatim, or mark the cell condensed. This is cosmetic and does not
affect the owner identification, which the source line, Loogle and the corpus `Fan.proj` hit each
establish independently.

### 4. MINOR — the publication-status read is not self-dating

`results/issue-187-search.md:7-9` says the connected-repository read "still returned an empty list"
without naming the endpoint or time; the only retained record of that read is
`results/issue-187-review-1.md:15`. **Correction:** state the surface and UTC timestamp in the
record so the status claim is self-contained. Do not re-read merely to refresh it.

### 5. OBSERVATION (no correction required) — broader-ecosystem coverage after the exclusion

After the removal, no exploratory web surface is named; the broader-ecosystem leg rests on the
§4 rows (LeanSearch 405/500s, Reservoir 404), which are correctly presented as service outcomes and
not as empty mathematical results. `docs/agents/reuse-gate.md` states "An API outage never counts as
evidence for `unmatched`" and requires varying the query rather than treating one zero string as
exhaustion; the record does both, and draws no `unmatched`, package-absence or global-nonexistence
conclusion. M8's "several formulations" is met reproducibly on Mathlib and the corpus
(`Limits.Fan.proj` 0 hits beside `Fan.proj` 104 hits). Do not re-add unverifiable outcomes to buy
nominal surface coverage.

## Evidence personally checked

- **Scope.** `git diff --stat --name-status c98f0b82..9bb2cf10` gives exactly two added files:
  `results/issue-187-search.md` (279 lines) and `results/issue-187-review-1.md` (43 lines).
  `git log --oneline --all` on those paths returns only `4c70d568` and `9bb2cf10`; the range is two
  commits. `git diff c98f0b82 9bb2cf10 -- scripts/ .specify/ specs/ LeanCategories/` is empty. No
  `LimitEntry.objectNames`, registry row, issue-tree, task-file, T031 or Lean-source change exists.
  HEAD is `9bb2cf10`; `git status --porcelain -uall` is empty, staged and unstaged diffs are empty,
  and ignored `.tmp-t030-search/` is preserved. Branch `wt001-t030` is `ahead 2` of `origin/main`,
  unpushed. Mathlib checkout is exactly the pinned `7b706cc6…`; `lean-toolchain` is
  `leanprover/lean4:v4.37.0-rc1`, matching `:37`.
- **Correction completeness.** Read the whole current record; the diff is the two hunks in finding
  2. Section headings are `1,2,3,4,5` at lines 35, 82, 111, 126, 142 — sequential after the
  renumbering. The appendix has five sections of 20 entries each.
- **Corpus fidelity.** Compared all eight raw JSONs in `.tmp-t030-search/` against the record
  programmatically: `MatchCount/FileCount/Returned` = 261/81/20, 319/82/20, 217/63/20, 667/151/20,
  0/0/0 (`Limits.Fan.proj`), 104/20/20 (`Fan.proj`), 0/0/0 (`objectNames`), 0/0/0
  (`LimitEntry.objectNames`); every response has `Crashes: 0`. All **100** appendix entries match
  repository, path, order and every `BestLineMatch` field exactly, and each "first returned file" in
  the table equals appendix entry 1. `commands.tsv` and `summary.tsv` hold seven queries and no
  `Fan.proj`, exactly as disclosed at `:107-110`; the standalone `corpus-Fan.proj.json` exists with
  the matching mtime.
- **`#find` / `#check` evidence.** Read `Find.lean` and `find.log`. The command order puts
  `#check Fan.proj` before `#find Fan.proj`, so the single `CategoryTheory.Limits.Fan.proj…`
  line is the `#check` result and `#find Fan.proj` printed no declaration list — matching `:60-61`.
  All four `#find` lists and all six `#check` results match the §1 table exactly, including
  `WalkingPair.ofNat`, `instInhabitedWalkingPair.default`, `WalkingParallelPair.ofNat` and the
  order of each list. Two warnings only, as stated at `:40-41`.
- **Mathlib owner lines.** `WalkingPair.lean:36-39` (`left`, `right`);
  `Cospan.lean:44-64` with `abbrev WalkingCospan` at 48-49, `.left` 52-54, `.right` 57-59, `.one`
  62-64, each inside a `@[to_dual …]` block, so `WalkingSpan` and its labels are generated and have
  no literal declaration (`Cospan.lean:94` consumes them); `Equalizers.lean:62-65` (`zero`, `one`);
  `Products.lean:73-74` `def Fan.proj … := p.π.app (Discrete.mk j)` in
  `namespace CategoryTheory.Limits`. `git grep objectNames c98f0b82 -- LeanCategories/` is empty.
  All five citations at `:50-63` are accurate.
- **Old review preserved byte-for-byte.** `results/issue-187-review-1.md` is byte-identical to
  `.ultramath/smx6q8hex/m1/audit.md` (`cmp` clean; both 6449 bytes, SHA-256
  `2b283d1e2aeb6b7cf4b1cdbe2ce072df9e12a4f75c318b6d5b43051f3f8af501`), and its self-reported
  "Reviewed report SHA-256 `cd593773157ca0789e42ece4dd64da6722382849860c3a138b7c4d854733294c`"
  equals `git show 4c70d568:results/issue-187-search.md | sha256sum`. The preserved audit is
  authentic and describes the pre-correction bytes, which is correct practice: the prior review was
  not rewritten to fit the correction.
- **Governing sources read directly.** `AGENTS.md` (mandatory workflow, the issue-as-evidence rule
  at :7-12, :112-171, :420), `docs/agents/reuse-gate.md` in full, `CONTRIBUTING.md` LC-09 (:97-110),
  `INTENT.md` structure plus the ownership/workflow/invariant sections (:1377-1520, :1636-1695),
  `.specify/memory/constitution.md` M8 (:112-122) and M10 (:146-153) with the full section list,
  `spec.md` FR-014 (:490-494) and the `cat.walking_pair` row (:775), `plan.md` "Search before
  authoring" (:84-89) and row #187 (:106), `research.md` D11 (:94-98), `tasks.md` (:17-20, :86-90),
  `data-model.md:19`, `contracts/registry-additions.md:17`, `ai/spec-kit/workflows/README.md`
  Contribution alignment and Review procedure (:233-402), `test-guidelines/SKILL.md` with its
  required policy index determined to be inapplicable (no test file is touched by the diff), and all
  three `frontier-*` skills. Row #187's five notions are exactly the five required and all five are
  literal corpus queries. No product-test, T031 or schema obligation was invented.
- **Run state.** `.specify/workflows/runs/9f56becf/{state.json,inputs.json,log.jsonl}`: run
  `9f56becf`, workflow `owner-sdd`, work unit `feature-001-t030-issue-187`, intake choice `research`,
  `frame-research` completed, `execute` paused; the `audit-contribution` gate offers
  `aligned`/`tasks_appended`. `:156-157` is accurate.

### Prior evidence reused without rerunning any service

Per the evidence bounds I made no LeanSearch, Reservoir, GitHub or broad web call, and no
`gh` command. I reuse the first review's recorded outcomes for the inputs that the correction does
not touch: the 11 official declaration anchors returning HTTP 200 with the claimed constructors and
owners (`review-1.md:34`); the six Loogle outcomes, unqualified `WalkingPair` → `unknown
identifier` with the qualified suggestion, and counts 1,938 / 756 / 427 / 1,283 / 32
(`review-1.md:35`); LeanSearch `GET` 405, the six documented `POST` queries 500 and Reservoir 404
(`review-1.md:36`); the pinned-toolchain replay of the probe at exit 0 (`review-1.md:32`); and the
empty issue-comment read with unauthenticated `gh` (`review-1.md:15`). Frontends/README and
`frontier-simplify-review` both permit reusing evidence while the tested inputs and the governing
requirements are unchanged. I did not rerun the `#find` probe myself; I verified the record's
claims against the retained `find.log`, which the prior reviewer replayed.

## Separate assessments

**(a) Corrected local record quality: aligned.** The record is now fully reproducible from the
repository: eight literal corpus queries with the exact command template and every raw response
retained, four Mathlib source citations, a retained disposable probe with its log, five Loogle
links with counts, and eleven official documentation anchors. All 100 returned corpus entries, all
eight counts, all four `#find` lists, all six `#check` results and every owner line are accurate
against the raw evidence. The literal `Limits.Fan.proj` zero is correctly explained as a
query-formulation miss sitting beside the successful `Fan.proj` query, and neither zero is used as
nonexistence evidence. The `objectNames` observation is now scoped to local/corpus slices only, and
the unavailable services are presented as service outcomes rather than empty results. Prior finding
2 is genuinely resolved by deletion and an explicit exclusion clause, not by rewording. Under
`frontier-simplify` the change adds no gate, validator, index, registry or companion document; it
deletes a section, and it follows the existing `results/issue-N-*.md` convention. Remaining defects
are cosmetic (findings 3 and 4) and do not touch the reuse conclusion.

**(b) T030 acceptance and publication: unmet.** The local file is a complete and self-contained
issue-comment candidate (`:7-12` says so explicitly), and that candidacy is now sound. It is still
not a comment. `tasks.md:17-20` requires `gh issue view 187 --comments` to show the record, M8
(`:119-120`) places it in the owning issue, and `AGENTS.md:8` makes the issue body and comments the
owner of plan, tasks, progress and evidence. Issue #187 had zero comments at the last read and no
write mechanism was found, so T030's checkbox correctly stays unchecked (`tasks.md:88`) and T031 is
correctly untouched (`tasks.md:89`). No local artifact, commit or review can satisfy the absent
comment, and this audit does not attempt to.

## Remaining prerequisite and review freshness

**Only the external issue-publication blocker remains.** The corrected record is aligned; the one
outstanding obligation is delivering it to #187 and obtaining the real `gh issue view 187 --comments`
acceptance. Concretely: obtain an authorized issue-write path, post `results/issue-187-search.md`
unchanged as the comment, confirm the comment with `gh issue view 187 --comments`, then tick T030
and re-review the posted comment's bytes; start T031 only after that. Because one governing
obligation is still unmet, the Review procedure's rule ("`aligned` only after all applicable
obligations are met") keeps the verdict at `tasks_appended` even though the local record is now
correct.

This audit is fresh for head `9bb2cf10` and for `results/issue-187-review-1.md` as committed. Any
change to `results/issue-187-search.md`, to the posted comment, or to the acceptance evidence
invalidates the affected part and requires affected re-review (Review procedure, step 5). A new
commit that only touches unrelated files, or a new chat turn, would not.
