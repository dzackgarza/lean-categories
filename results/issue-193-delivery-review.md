# Independent contribution-alignment audit — lean-categories #193 / feature 001 T004

**Verdict: `aligned`**

**Reviewed worktree:** `/workspace/nucleus/work/projects/p-b8a63f25e3c743acb3bfd41079547810/repo/.scratch/wt001-t004`
**Final revision:** `a881c204a61a77af9f70dee599e42ed4e140f194`
**Actual starting revision:** `08dea73bf4b39398d1e4fad285d6d6a81e5a607d`
**Native run / work unit:** `f8afdd17` / `feature-001-t004-issue-193`
**Task scope audited:** feature 001 T004 only — the #193 reuse-search record and its publication. T005 is not done and remains unchecked. No declarations, no Lean change, no new/broad build, no second search suite.
**Reviewer role:** member `m1`, swarm `smx75jus8`; read-only. This audit did not edit the worktree, issue, run or task list, did not publish, did not advance any workflow, and did not delegate an audit.

## 1. What is in the contribution

`git log 08dea73b..HEAD` has exactly the five attributable commits:

| Commit | Content |
| --- | --- |
| `fe587d82b7b5cf0d8df09046ae1bb607c5dd9b35` | adds `results/issue-193-search.md` (907 lines / 44,686 bytes) |
| `6fb0dc32a3aadbc3ed8c5b3d5d67c6e62949b4f5` | corrects the record (F1/F2/F3/F5/F6) and adds `results/issue-193-review-1.md` |
| `f6755d7e82b49cfe0c8263c541ab673dd15fad6a` | removes the leftover contradictory natural-power clause |
| `1c8b3fb00b3571296cca26c2a2085bfc5b641f13` | adds `results/issue-193-review-2.md` (aligned affected re-review) |
| `a881c204a61a77af9f70dee599e42ed4e140f194` | changes only the T004 checkbox in `specs/001-catalogue-inputs-for-the-cas/tasks.md` |

`git diff --name-status 08dea73b HEAD`: `A results/issue-193-review-1.md`, `A results/issue-193-review-2.md`, `A results/issue-193-search.md`, `M specs/001-catalogue-inputs-for-the-cas/tasks.md`. No `.lean` path appears in the range. `a881c204` is exactly `1 insertion, 1 deletion` in `tasks.md`, `- [ ] T004` → `- [X] T004`; `- [ ] T005` is untouched.

`git status --porcelain=v1 --untracked-files=all` is empty: there are no staged, unstaged or untracked tracked-content changes. The only ignored artifacts are `.tmp-t004-search/` (`.gitignore` rule `.tmp-*`), the native run state and its lock.

The record and both reviews are at their existing owners (`results/`); the earlier reviews are byte-identical to their member copies: review 1 = `.ultramath/smx73oqsy/m1/review.md` (SHA-256 `a0c3b40f68ab08e93dd1a7f830d48a8ea59809da327e90f61c7b1b97d7f9a82f`), review 2 = `.ultramath/smx74fsfd/m1/review.md` (SHA-256 `a5963776e155c79734bf3174b5436ecb5d2a08db96b6784f1a89b0cc89f2be1a`). The record blob is byte-identical from `f6755d7e` (reviewed head of review 2) through HEAD; `1c8b3fb0` only adds the review file, and `a881c204` only the checkbox.

## 2. Required-source fidelity (independently checked in the pinned Mathlib)

Pinned checkout `../wt001-t031/.lake/packages/mathlib`, HEAD `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, matching `lake-manifest.json`; `lean-toolchain` is `leanprover/lean4:v4.37.0-rc1`. I opened each declaration myself:

| Formulation / claim | Pinned result |
| --- | --- |
| `MagmaCat` | `Algebra/Category/Semigrp/Basic.lean:51-55`, `structure MagmaCat` with `[str : Mul carrier]` |
| `MagmaCat.of:71` | line 71 `abbrev of (M : Type u) [Mul M] : MagmaCat := ⟨M⟩`; 63–66 is the `CoeSort` instance, not `of` |
| `AddMagmaCat:44-47`, `to_additive` at `MagmaCat:50` | `structure AddMagmaCat` written at 44–47 with `[str : Add carrier]`; `@[to_additive]` at 50 precedes `structure MagmaCat` at 51 |
| `Semigrp:220-224`, `AddSemigrp:213-218` | carrier + `[str : Semigroup carrier]` / `[str : AddSemigroup carrier]` |
| `MonCat:46-50`, `AddMonCat:39-43` | carrier + `[str : Monoid carrier]` / `[str : AddMonoid carrier]` |
| `forget₂ SemiRingCat AddCommMonCat:161-165` | `instance hasForgetToAddCommMonCat` at 161, `f.hom.toAddMonoidHom` at 164; multiplicative sibling `hasForgetToMonCat` at 156–159 |
| `Mul`, `Add` | `MagmaCat.Hom` carries `A →ₙ* B` (`MulHom`), `AddMagmaCat.Hom` carries `A →ₙ+ B` (`AddHom`) |
| `NSMul:356-359` / `AddMonoid:376-380` | `class NSMul` and its `nsmul` field at 356–359; `class AddMonoid` at 376, laws 377–380 — the corrected citations are exact |
| `npow` | `class NPow` at 364 with `protected npow` at 366; `Monoid` at 386–392 with `npow := npowRecAuto` at 388; `npow_eq_pow` at 398–399; `nsmul_eq_smul` attribute/theorem at 397–399 |
| `Semigrp.hasForgetToMagmaCat:381-385` | exact; generated `AddSemigrp.hasForgetToAddMagmaCat` (seen in `find.log`) |
| `MonCat.hasForgetToSemigroup` at `MonCat/Adjunctions.lean:50-54` | exact; generated `AddMonCat.hasForgetToAddSemigroup` (seen in `find.log`) |
| Type tags | `Algebra/Group/TypeTags/Basic.lean:37-43` defines `Additive`/`Multiplicative`; `Multiplicative.monoid` at 270–273 transfers additive scaling to natural power |
| `AddGrpCat.toGrp` | `Algebra/Category/Grp/EquivalenceGroupAddGroup.lean:52-57`, `def toGrp` at 55 with `obj X := ↧(Multiplicative X)` at 56; `groupAddGroupEquivalence` at 75. This is the `X ↦ Multiplicative X` equivalence, not a structural forgetful functor — the non-structural D1/FR-001/T005 reading is correct |

All ten required plan formulations are present in the record's source matrix (§2, lines 46–55), Loogle matrix (§3) and corpus matrix (§4), with the documented namespace/implementation refinements `CategoryTheory.forget₂`, `npowRec` and `Monoid.npow`.

## 3. Corpus evidence: 23 rows and 289 returned files

I compared the record programmatically against the retained raw responses, not against the prior reviews:

- 23/23 `MatchCount` / `FileCount` / returned-count triples in the §4 table equal the raw `Result` values and `corpus-summary.json` (largest: `Mul` 34,158/5,367/20; `Add` 37,585/7,036/20; `npow` 5,330/1,030/20; `Monoid` 16,231/2,913/20).
- The appendix has 23 sections and exactly **289** returned files (sum of returned counts), in the same order and with the same `Repository:FileName [Language]` as the raw `Files` arrays; zero mismatches. Every section's `Raw response:` path names the actual file (`MagmaCat.json`, `02.json`–`23.json`).
- `corpus-commands.tsv` contains exactly the 23 literal commands in record order.
- The formal-conjectures refinements are 0/0 (`MagmaCat`), 2/2 (`npow`, exactly `FormalConjecturesForMathlib/NumberTheory/AntichainPowers.lean` and `FormalConjecturesForMathlib.lean`) and 0/0 (`semiring additive commutative monoid`); `formal-conjectures-sources.txt` names 2,221 documents indexed `2026-12-03T05:00:12.302558195Z`.
- The index-level qualifications are accurate: the capped returns for `MonCat`, `Mul`, `Add`, `AddSemigroup` do not contain the owner file, and the `Magma` return contains no TypeTopology file, while `MagmaCat` returns both TypeTopology magma files. The record now says so.

## 4. Loogle, `#find`/`#check` and external claims

- All 14 retained Loogle HTML responses exist; the recorded counts match the HTML text exactly: 40, 39, 45, 44, 264, 151, `Unknown identifier forget₂`, 4, 3,757, 3,778, `unknown identifier 'npow'`, `unknown identifier 'Monoid.npow'`, 9, 5,827. The footer names Loogle revision `9f11169` serving Mathlib `24cdd2a3bf355b889ca11132165e97681ef7252f`, as the record says; that is newer than the pin and is correctly not used as pinned evidence.
- `Find.lean` imports `Semigrp/Basic`, `MonCat/Basic`, `MonCat/Adjunctions`, `Ring/Basic`, `Algebra/Group/Monoid` and runs 10 `#find` and 13 `#check` commands. `find.log` has 25 substantive output lines, no error line, and contains every signature the record claims. The retained replay artifacts (`.ultramath/smx73oqsy/m1/replay/find.out`, `find.err`) are byte-identical to `find.log` after removing only the four `linter.hashCommand` warning blocks, with empty stderr; the no-`Adjunctions` replay (`noadj.out`) contains exactly the two named unknown-constant errors (`MonCat.hasForgetToSemigroup`, `AddMonCat.hasForgetToAddSemigroup`). The corrected probe therefore passes, and the record's account of the first failure is borne out. The log itself carries no exit-status line; the complete output and empty stderr are the retained proof.
- Independently fetched and checked the three specific external claims I could verify cheaply: TypeTopology `source/Categories/Examples/Magma.lagda` at `db22400…` constructs `MagmaWildCategory`/`MagmaPrecategory`/`MagmaCategory` with operation-preserving homomorphisms; UniMath `UniMath/Algebra/BinaryOperations.v` at `11e01f0…` defines `binop`, `setwithbinop`, `setwith2binop`, `isbinopfun`, `binopfun`, `isrigops`, `isringops`; `google-deepmind/formal-conjectures` `FormalConjectures/Paper/MonochromaticQuantumGraph.lean` exists at that path and works under `[Semiring α]`. The Ceramic/Linkup raw responses are not retained (only literal queries and prose outcomes), so I did not re-run those providers; that is a reproducibility limitation, and those rows are secondary to the pinned source.

## 5. First-review findings: closure checked against the source, not against review 2

- **F1 closed**: `MagmaCat.of` now cites `:71` (record line 47); `:65-66` is the `CoeSort` instance.
- **F2 closed**: record line 55 now says `NSMul` at `:356-359` and `AddMonoid` at `:376-380`; the stale `:356-362` clause was removed by `f6755d7e` and no duplicate owner claim remains.
- **F3 closed**: record line 48 says `AddMagmaCat` is declared at `:44-47` and places `@[to_additive]` on `MagmaCat` at `:50`.
- **F4 closed at contribution level**: the two record-correcting commit messages both cite the record — `6fb0dc32` says `Record: results/issue-193-search.md (feature 001 T004, #193)` and names the retained review, `f6755d7e` says `Record: results/issue-193-search.md (T004, #193)`; the completion commit `a881c204` also cites the record and the published URL. This is the minimal correction review 1 specified (a follow-up/merge commit). The original `fe587d82` message itself has no body citation; that is the one residual traceability imprecision, resolved by the cited later commits, not a content defect.
- **F5 resolved by the permitted alternative**: record lines 71–74 explicitly identify the older issue-description sentence and state that D1/FR-001/T005 require `fun.additive_groups.to_groups` to be non-structural; the issue body itself was not rewritten, so its original requirements are preserved.
- **F6 closed**: the `MonCat`, `Mul`, `Add`, `AddSemigroup`, `Magma` rows now distinguish index-level evidence from the capped returned lists.
- **F7/F8** were notes with no required correction; the current wording remains acceptable ("output-check guard in AGENTS" is shorthand for the instruction in `docs/agents/corpus-execution.md:45`; `toGrp` as a categorical equivalence is accurate in substance).

## 6. Scope, guard and frontier evidence

- `python3 scripts/output_check.py` at HEAD prints `0 of 20 recent commits realized a definition (0%)`, lists all five T004 commits as `no realization`, and exits 1 by design after printing the guard instruction. This matches the record's statement and confirms no declaration was introduced.
- The T004/T005 boundary holds: the record states it supplies only T004's prerequisite and does not implement T005; the tree contains no T005 source change; T005 is unchecked.
- Frontier audit hook evidence is retained at both required points: `frontier-before-implement.log` measured at `08dea73b` and `frontier-before-converge.log` at `a881c204`; the only delta is the added documentation lines. No gate, validator, registry, test, fixture or process machinery was introduced. The contribution is the M8/T004-required record and its review evidence, so it is not the ceremony/machinery failure the audit exists to catch.
- `test-guidelines` is available at the specified path (`$HOME/.local/share/uv/tools/ai-review-ci/lib/python3.14/site-packages/automated_reviews/resources/skills/test-guidelines/SKILL.md`); I read it in full and loaded `policy-index/SKILL.md` plus the applicable proof/anti-speculation references (`test-proof-rules.md`, `policies.md` records `NO_UNVERIFIED_CONVENTION_CLAIMS`, `NO_COMPLIANCE_MAXIMALISM`). This contribution adds or changes no test, test helper, fixture or test configuration, so the test-quality review has no subject; the only executable artifact is the `#find`/`#check` search probe, not a test in the suite. I also read all three Frontier skills (`frontier-simplify`, `frontier-simplify-audit`, `frontier-simplify-review`) and applied their source-first defect/refutation method; no surviving defect follows from it.

## 7. Publication acceptance (independently read from the live public API)

I fetched `https://api.github.com/repos/dzackgarza/lean-categories/issues/comments/7369403504` read-only (no upload, no search). The API returns:

- `html_url`: `https://github.com/dzackgarza/lean-categories/issues/193#issuecomment-7369403504`
- `created_at` = `updated_at` = `2026-12-03T06:03:16Z` (no later edit); author `dzackgarza`, association `OWNER`
- body: 46,039 characters; the first 627 characters are exactly the stated preamble — it begins “T004 reuse-search record, independently accepted at commit 1c8b3fb00b3571296cca26c2a2085bfc5b641f13”, states the conclusion (direct owners in the pinned Mathlib; extend the existing operation/refinement and forgetful-functor structure; additive and multiplicative routes distinct; the additive-group-to-group equivalence non-structural under FR-001/D1/T005), and names the aligned re-review at `results/issue-193-review-2.md`.
- body[627:] is the **complete** record: byte-identical to `results/issue-193-search.md` at HEAD (= at `1c8b3fb0`) except GitHub dropping the file's single trailing newline. The appendix and its last line are present; nothing is truncated. No later search-content edit exists (record blob unchanged since `f6755d7e`; publication commit `a881c204` changes only `tasks.md`).

Live issue #193 is `open`, has exactly 1 comment, and its body is unchanged from the original requirement (the older `AddGrpCat.toGrp` description sentence remains, with the record's explicit supersession note in the published comment; the issue's Expected Behavior “no route gives an additive structure the multiplicative names, or the reverse” is the binding requirement and is preserved). The URL in the `a881c204` commit body is exactly this comment URL. Publication acceptance therefore holds.

## 8. Differences from the prior reports

- Review 1 was written at `fe587d82` (907-line record) and returned `tasks_appended` for F1–F4; I checked those corrections against the pinned source myself, not by adopting review 2. Review 1 recorded `test-guidelines` as unavailable at a different path (`~/ai/opencode/skills/test-guidelines`); the path this task specifies is present, and I read it in full.
- Review 2 was an affected re-review at `f6755d7e` and covered the corrections plus unchanged corpus/Loogle/`#find` evidence; I re-ran the direct comparisons against the raw files rather than reading its conclusions: 23/23 rows, 289/289 appendix entries, 14/14 Loogle counts, and the probe replay bytes.
- Neither prior review checked the live publication; review 2 explicitly left publication separate, and review 1 saw 0 comments. I verified the comment by API read and compared its body to the file. Neither prior review is relied on for the verdict; they are retained evidence whose factual claims agree with my checks.

## 9. Non-blocking observations and limits

1. `fe587d82` itself has no body citation of `#193`/`results/issue-193-search.md`; the later record commits and the completion commit supply it (the correction review 1 accepted). No content or acceptance defect remains.
2. The raw search evidence (`.tmp-t004-search/`) is git-ignored and lives only in the worktree. The record is reproducible from the listed commands, the 23 raw responses, the corpus summary, the 14 Loogle HTML files and the `#find` log; the record itself contains every count and every returned file. This is a reproducibility limitation of retained raw bytes, not a false claim.
3. Ceramic/Linkup raw provider responses are not retained; only literal queries and outcomes. I verified the specific checkable external claims (TypeTopology, UniMath, formal-conjectures) and did not re-run the providers; the record does not treat those rows as proof.
4. The record's `NPow` range `:364-368` includes the following attribute line (the declaration is 364–366); the owner is correct and no wrong-owner citation remains.
5. No tests were introduced, so no test-quality finding applies; the probe is a search log, not a suite test, and the contribution runs no build or declaration gate.

## 10. What I did not do

No edit of the worktree, task list, issue or run; no Lean elaboration or build; no repeated corpus/Loogle/`#find` search; no re-upload or publication call; no workflow advance; no delegated audit. Worktree, issue and run remain exactly as found: HEAD `a881c204`, clean status, T004 `[X]`, T005 `[ ]`, native run `f8afdd17` paused at `audit-contribution` with `converge_result: converged` and no audit verdict recorded.

## 11. Acceptance basis

T004 (`specs/001-catalogue-inputs-for-the-cas/tasks.md:98-99`) requires the search of plan.md “Search before authoring” row #193 to be run and recorded in the issue, naming each query, each surface and each hit. The record does that: ten formulations across the pinned source, Loogle and the corpus; every corpus query with its exact command; every returned corpus file (289); every Loogle response retained with its count and namespace outcome; the `#find`/`#check` probe; bounded, dated negative observations; and a reuse conclusion that preserves D1, FR-001 and T005. It is in issue #193 as a complete published comment, the commit history cites it, and it stays inside the T004-only authorization with T005 untouched. All first-review findings are closed in the current content, the aligned re-review's reviewed bytes are unchanged, and the current publication acceptance is verified. The complete T004 contribution and the verified comment meet acceptance: **`aligned`**.
