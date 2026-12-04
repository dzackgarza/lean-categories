# Independent read-only affected re-review — native owner-sdd 9f56becf / T030 #187 (correction at 46175713)

verdict: tasks_appended

Reviewed head: `46175713d1beee695b99f4cf69f6f64ccf554663` (short `46175713`).
Starting revision: `c98f0b8225b683cf93afb44876b81510fa3ad10f`.
Worktree: `.scratch/wt001-t030`. Branch `wt001-t030`. Pinned Mathlib:
`7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (re-checked from the checkout).
Prior audits reused: `4c70d5683d19381fef11d5061080c8d85b9f5f57` (`results/issue-187-review-1.md`) and
`9bb2cf10c88a3213217862d96837ab26eba817c4` (`results/issue-187-review-2.md`).
I am a fresh non-author reviewer. I made no repository, issue, workflow or external edits, ran no
service, `gh`, web, LeanSearch, Reservoir or GitHub call, and started no other workflow or review.
The only thing I wrote is this audit file, in my own swarm directory.

## Findings, ordered by severity

### 1. BLOCKER (unchanged, still open) — the required record is still not in issue #187

`specs/001-catalogue-inputs-for-the-cas/tasks.md:17-20` makes `gh issue view <issue> --comments`
the check of a search task and requires the record to name each query, each surface and each hit
(constitution M8); `tasks.md:88` assigns that obligation to T030 and it is still `- [ ]`.
`plan.md:86-87` puts the record in the issue; constitution M8 at
`.specify/memory/constitution.md:119-120` ("The search record must be reproducible. Its place is the
mapping row for a corpus unit, and the owning issue for any other work"); `AGENTS.md:8` ("The issue
body and comments hold the current plan, tasks, progress and evidence") and `AGENTS.md:420` agree.
The record states its own non-delivery at `results/issue-187-search.md:7-12` and records no
issue-write path at `:151-158`.

Evidence (not rerun, per the review bounds): the connected comment-list read
`GET https://api.github.com/repos/dzackgarza/lean-categories/issues/187/comments?per_page=100`
returned `[]` at `2026-12-02T23:24:07Z`, after the independently audited read of the same endpoint
that returned `[]` with `comments: 0` at 2026-12-02T23:04:34Z (`results/issue-187-review-1.md:15`),
and `gh auth status` exited 1 unauthenticated. Run `9f56becf` is still `paused` at the `execute`
gate (`.specify/workflows/runs/9f56becf/state.json`, mtime 2026-12-02 22:37, unchanged), consistent
with `results/issue-187-search.md:156-157`.

**Correction:** through an authorized issue-write path, publish the corrected complete record as a
comment on #187 and verify that exact comment with `gh issue view 187 --comments`. Until then leave
T030 unchecked (`tasks.md:88`) and do not start T031 (`tasks.md:89`). No local artifact, commit or
review can supply the absent comment, and this audit does not attempt to.

### 2. Prior review-2 finding 3 (MINOR) — RESOLVED, verified byte-exact

`results/issue-187-search.md:61` now reads
`| \`#check Fan.proj\` | Log output: \`CategoryTheory.Limits.Fan.proj.{w, v, u} {β : Type w}
{C : Type u} [Category.{v, u} C] {f : β → C} (p : Fan f) (j : β) :\`<br>\`  p.pt ⟶ f j\`. |`
(the two code spans are shown joined by `<br>`; the sentence period is outside the second span).
I parsed the cell and compared it with the retained log: the two code spans are exactly the
`CategoryTheory.Limits.Fan.proj…` signature line of `.tmp-t030-search/find.log:32` and its
continuation `.tmp-t030-search/find.log:33`, including the `.{w, v, u}` universe list,
`[Category.{v, u} C]` and the two leading spaces before `p.pt ⟶ f j`. The universe annotation is no
longer elided, `[Category C]` is no longer weakened, and the `Log output:` prefix labels the source
in the "Exact result" column. The cosmetic defect is gone; the owner identification is unchanged
and still independently supported by the source line, Loogle and the corpus `Fan.proj` hit.

### 3. Prior review-2 finding 4 (MINOR) — RESOLVED, verified

`results/issue-187-search.md:7-10` now names the exact surface, as a link to
`https://api.github.com/repos/dzackgarza/lean-categories/issues/187/comments?per_page=100`, and
states `returned \`[]\` at \`2026-12-02T23:24:07Z\``. The publication-status claim is now
self-contained, self-dating and reproducible by re-issuing that exact GET, which is what the prior
finding asked for. It is not a search outcome and does not re-enter the M8 record.

### 4. OBSERVATION (no correction required) — the status read is attested, not archived

The timestamp now cited, `2026-12-02T23:24:07Z`, is a later read than the one the independent audit
recorded (`results/issue-187-review-1.md:15`, 23:04:34Z). Its raw response is not retained as a
repository artifact, so the header claim is reproducible-by-reissue but not traceable to an archived
byte like `find.log` is. This does not weaken the conclusion — the issue had zero comments at both
reads, T030 was never published, and `:151-152` independently records the empty comment list — and
review-2 asked only for surface plus time. If strict traceability is wanted at zero cost, cite the
already-audited 23:04:34Z read alongside the newer one. No new unlogged web outcome was introduced:
the §5 exclusion clause at `:145-147` still covers every exploratory web search whose literal
provider query string was not retained, and a grep for `linkup|ceramic|zulip|supplementary` over the
current record returns only that clause.

### 5. OBSERVATION (no correction required) — line references inside the preserved audits shifted by one

`results/issue-187-review-2.md` cites `results/issue-187-search.md:60` for the `#check` cell and
`:7-9` / `:150-155` for the publication text; after the added header line those sit at `:61`,
`:8-10` and `:151-158`. Both preserved audits self-date ("Reviewed head: `9bb2cf10…`", freshness
clause), so they describe the bytes they reviewed and no claim is stale. Nothing to correct; the
reviewer never rewrites a prior audit to fit a later correction, and here it correctly did not.

## Evidence personally checked

- **Scope.** HEAD resolves to `46175713d1beee695b99f4cf69f6f64ccf554663`. `git status
  --porcelain -uall` is empty, so there is no staged or unstaged change at all.
  `git diff --name-status c98f0b82..HEAD` is exactly three added files,
  `results/issue-187-search.md` (280 lines), `results/issue-187-review-1.md` (43) and
  `results/issue-187-review-2.md` (190); no other path changed, and `git ls-tree c98f0b82 results/`
  holds no `187` file, so there is no replaced predecessor.
  `git diff c98f0b82..HEAD -- LeanCategories/ specs/ .specify/ scripts/ lake-manifest.json
  lean-toolchain` is empty: no `LimitEntry.objectNames`, registry row, issue-tree, task-file, T031 or
  Lean-source change. `.tmp-t030-search/` is ignored (`.gitignore:3` `.tmp-*`) and preserved.
- **The affected correction is exactly two hunks.** `git diff 9bb2cf10..HEAD --
  results/issue-187-search.md` contains only (i) the publication-status sentence and (ii) the
  `#check Fan.proj` cell; commit `46175713` also adds `results/issue-187-review-2.md`. Nothing else
  in the record moved, so every §1–§4 row, the whole appendix and the §5 exclusions are the bytes
  review-2 verified.
- **Corpus intact, re-verified against the raw JSON myself.** `results/issue-187-search.md:96-104`
  still carries eight literal queries whose `MatchCount/FileCount/Returned` are
  261/81/20, 319/82/20, 217/63/20, 667/151/20, 0/0/0 (`Limits.Fan.proj`), 104/20/20 (`Fan.proj`),
  0/0/0 (`objectNames`), 0/0/0 (`LimitEntry.objectNames`); I recomputed each triple from the eight
  `.tmp-t030-search/corpus-*.json` files and all eight match, every response has `Crashes: 0`, and
  the three zero-hit responses really return zero files. The appendix still holds exactly **100**
  entries (20 per returned-file query); I compared every entry's `repository:path` and its full
  `BestLineMatch` set against the JSON in order and all 100 match. The disclosure at `:107-110`
  that `corpus-Fan.proj.json` post-dates `commands.tsv`/`summary.tsv` is still accurate.
- **`#check`/`#find` evidence.** `.tmp-t030-search/Find.lean` puts `#check Fan.proj` before
  `#find Fan.proj`, so the single `CategoryTheory.Limits.Fan.proj…` signature line in `find.log` is
  the `#check` result and `#find Fan.proj` printed no declaration list, matching `:61-62`. All
  fourteen declarations the §1 table claims (`WalkingPair.left/right/ofNat`,
  `instInhabitedWalkingPair.default`, `WalkingCospan.left/right/one`,
  `WalkingSpan.left/right/zero`, `WalkingParallelPair.zero/one/ofNat`,
  `instInhabitedWalkingParallelPair.default`) are present in the log, and the log has only the two
  stated linter warnings.
- **Mathlib owner lines, re-read at the pinned checkout.** `WalkingPair.lean:36-39` inductive with
  `left`, `right`; `Cospan.lean:44-64` `abbrev WalkingCospan := WidePullbackShape WalkingPair` at
  48-49 with `.left` 52-54, `.right` 57-59, `.one` 62-64 each inside a `@[to_dual …]` block, so
  `WalkingSpan` and its labels are generated; `Equalizers.lean:62-65` `zero`, `one`;
  `Products.lean:73-74` `def Fan.proj … := p.π.app (Discrete.mk j)` in
  `namespace CategoryTheory.Limits`. All five citations at `:50-63` are accurate.
- **Prior review files unchanged.** `results/issue-187-review-1.md` is untouched since `9bb2cf10`
  and byte-identical to `.ultramath/smx6q8hex/m1/audit.md` (`cmp` clean, 6449 bytes,
  SHA-256 `2b283d1e2aeb6b7cf4b1cdbe2ce072df9e12a4f75c318b6d5b43051f3f8af501`), and its self-reported
  pre-correction report digest `cd593773157ca0789e42ece4dd64da6722382849860c3a138b7c4d854733294c`
  equals `git show 4c70d568:results/issue-187-search.md | sha256sum`.
  `results/issue-187-review-2.md` is byte-identical to `.ultramath/smx6qwzmy/m1/audit.md`
  (`cmp` clean, 14339 bytes, SHA-256
  `821e071715331aa2e8dc69b22cc66ba0b8250772416216ff908a615fe7b29a7c`), which is the required
  property: the prior audit was preserved, not rewritten.
- **Unchanged inputs still hold.** `lean-toolchain` is `leanprover/lean4:v4.37.0-rc1`, the Mathlib
  checkout is `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, `lake-manifest.json` and `lean-toolchain`
  are untouched in the range, and `tasks.md:88-89` still show T030 and T031 unchecked.
- **Governing sources read directly here.** `tasks.md:17-20`, `:86-90`; `plan.md:84-89`;
  `research.md:94-98` (D11: Mathlib's constructor names); `.specify/memory/constitution.md` M8
  `:112-122` and M10 `:146-153`; `AGENTS.md:8`, `:420`; `CONTRIBUTING.md` LC-09 `:97-110`;
  `ai/spec-kit/workflows/README.md` Contribution alignment `:233-262` and Review procedure
  `:302-392`, including "The reviewer returns `aligned` only after all applicable obligations are
  met" (`:380`). No product-test, schema, registry or T031 obligation applies to this prose-only
  research record; none was invented, and none of the prior failed approaches was repeated.

## Prior evidence reused without rerunning any service

Per the review bounds I made no LeanSearch, Reservoir, GitHub, `gh` or broad web call, and did not
rerun the Lean probe. I reuse the first audit's recorded outcomes for inputs this correction does
not touch: the 11 official declaration anchors returning HTTP 200 with the claimed constructors and
owners (`results/issue-187-review-1.md:34`); the six Loogle outcomes — unqualified `WalkingPair` →
`unknown identifier` with the qualified suggestion, and counts 1,938 / 756 / 427 / 1,283 / 32 —
(`:35`); LeanSearch `GET` 405, the six documented `POST` queries 500 and Reservoir 404 (`:36`); the
pinned-toolchain replay of the probe at exit 0 (`:32`); and the empty comment-list read with
unauthenticated `gh` (`:15`). Review 2's byte-level checks of the §1 source citations, the resolved
supplementary-search exclusion and the run state are reused for the unchanged bytes they cover.

## Separate assessments

**(a) Local record quality after the correction: aligned.** Both prior MINOR findings are fixed at
their source and neither fix touched anything else. The record is reproducible from the repository:
eight literal corpus queries with the exact command template and every raw response retained, four
Mathlib source citations I re-read at the pinned checkout, a retained disposable probe and its log
against which the corrected `#check` cell is now byte-exact, five Loogle links with counts, eleven
official documentation anchors, and a publication-status line that names its exact surface and time.
All 100 returned corpus entries, all eight count triples, all four `#find` lists, all six `#check`
results and every owner line are accurate. The literal `Limits.Fan.proj` zero remains correctly
explained as a query-formulation miss beside the successful `Fan.proj` query, and no zero is used as
nonexistence evidence. No new local defect was introduced; the only residue is the two observations
above, neither of which needs a correction, and which do not touch the reuse conclusion.

**(b) T030 acceptance and publication: unmet.** The local file is a complete, self-contained
issue-comment candidate, and that candidacy is sound. It is still not a comment: M8 places the
record in the owning issue, `tasks.md:17-20` makes `gh issue view 187 --comments` the check, and
`AGENTS.md:8` gives the issue body and comments ownership of plan, tasks, progress and evidence.
Issue #187 had zero comments at the last read and no write path was found, so T030's checkbox
correctly stays unchecked and T031 is correctly untouched.

## Verdict and review freshness

**verdict: tasks_appended.** The local record is now aligned and **only the external #187
publication remains**; because one governing obligation is still unmet, the Review procedure's rule
at `README.md:380` keeps the full-acceptance verdict at `tasks_appended` even though the local
artifact is correct.

Remaining prerequisite: obtain an authorized issue-write path, post `results/issue-187-search.md`
unchanged as the comment on #187, confirm it with `gh issue view 187 --comments`, then tick T030 and
re-review the posted bytes; start T031 only after that.

This audit is fresh for head `46175713d1beee695b99f4cf69f6f64ccf554663` and for
`results/issue-187-review-1.md` as committed. Any change to `results/issue-187-search.md`, to the
posted comment, or to the acceptance evidence invalidates the affected part and requires affected
re-review (Review procedure step 5). A new commit that only touches unrelated files, or a new chat
turn, would not.
