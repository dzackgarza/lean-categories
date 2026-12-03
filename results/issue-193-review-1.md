# Independent content audit — lean-categories #193 / feature 001 T004

**Auditor:** member m1, swarm `smx73oqsy`; read-only review.
**Reviewed commit:** `fe587d82b7b5cf0d8df09046ae1bb607c5dd9b35` (`docs: record magma operation reuse search`),
parent `08dea73bf4b39398d1e4fad285d6d6a81e5a607d` (the stated starting revision).
**Reviewed artifact:** `.scratch/wt001-t004/results/issue-193-search.md` (907 lines, 44,686 bytes).
**Original authorization:** T004 only, under lean-categories#193, native run `f8afdd17`, work unit
`feature-001-t004-issue-193`; no T005 declaration, no broad Lean build, no publication in this review.

**Verdict on content alignment: `tasks_appended`.**
The record's substantive conclusion and almost all of its evidence check out, but two exact pinned-source
line citations are wrong and must be corrected before this can be published as the substantive T004 record:
`MagmaCat.of` is cited at `Semigrp/Basic.lean:65-66`, which is the `CoeSort` instance, and `AddMonoid` is
cited at `Algebra/Group/Monoid.lean:356-362`, which is `NSMul`. Details, with minimal corrections, are in
§5. Remote/publication status is separate and is reported in §6: the commit is not on any remote ref and
the record is not in issue #193, so T004's "record in the issue" acceptance is not yet discharged.

---

## 1. What was reviewed, and what was read

Reviewed contribution (git, software-independent checks):

- `git rev-parse HEAD` = `fe587d82b7b5cf0d8df09046ae1bb607c5dd9b35`; `HEAD^` = `08dea73b…`; the only commit
  in `08dea73b..HEAD` is `fe587d82`.
- `git show --stat HEAD` and `git diff --stat 08dea73b HEAD`: one file changed, `results/issue-193-search.md`
  (+907). No Lean file, no task file, no registry file, no issue text.
- `git status --porcelain=v1 --untracked-files=all` in `.scratch/wt001-t004`: empty. `.tmp-t004-search/`
  is ignored by `.gitignore:3` (`.tmp-*`). No staged, unstaged or untracked changes to tracked content.
- `specs/001-catalogue-inputs-for-the-cas/tasks.md` at HEAD: T004 and T005 are both `- [ ]` (lines 98 and
  100). No T005 edit exists in the commit or the working tree.
- The T005 implementation obligation (magma/additive-magma operation rows, refines rows, the
  structural chain, the cell, etc.) is untouched; the record explicitly says so (record lines 8–10), and
  the tree confirms it.

Documents read for the governing obligations:

- root `AGENTS.md` (evidence model, "Definitions are constructed, not deferred", reuse gate pointers,
  output-check instruction), `INTENT.md`, `.specify/memory/constitution.md` M8 (search before authoring) and
  M11 (definition-first Spec Kit execution), `docs/agents/reuse-gate.md`,
  `docs/agents/corpus-execution.md` (the `scripts/output_check.py` rule).
- `specs/001-catalogue-inputs-for-the-cas/plan.md` §"Search before authoring" (row #193: the ten
  formulations), `spec.md` FR-001 (#193), `tasks.md` T004/T005 and the Phase 3 boundary,
  `research.md` D1 (#193, including the non-structural decision for `AddGrp → Grp`).
- live issue #193 via GitHub API (read 2026-12-03T05:17Z): state `open`, 0 comments, the full body.
- `~/ai/spec-kit/workflows/README.md` (mandatory scope, contribution alignment, independent execution,
  review procedure, evidence reuse) and the current skills `frontier-simplify`,
  `frontier-simplify-audit`, `frontier-simplify-review`.
- `.tmp-t004-search/`: `Find.lean`, `find.log`, `corpus-commands.tsv`, `corpus-summary.json`, the 23 raw
  corpus JSONs, the 3 formal-conjectures raw JSONs and their query/sources files, the 14 Loogle HTML
  responses, `loogle-summary.json`, `frontier-before-implement.log`.
- pinned source at `../wt001-t031/.lake/packages/mathlib` (checkout `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`,
  matching `lake-manifest.json:8` and the header's pin; `lean-toolchain` is `leanprover/lean4:v4.37.0-rc1`).

The `test-guidelines` skill is an unresolvable symlink in this VM
(`~/ai/opencode/skills/test-guidelines -> /home/dzack/gitclones/automated-reviews-feedback/skills/test-guidelines`,
target absent). This contribution adds or changes no test, test helper, fixture or test configuration
(`git diff --stat` is one Markdown file), so the test-quality review has no subject; I instead inspected the
only executable evidence (the `Find.lean` probe) and replayed it, as recorded in §3. The Frontier audit and
review skills were read and applied; the record adds no new gate, validator, registry or process machinery,
so it is not the `ceremony`/`machinery` failure the audit exists to catch. It is the M8/T004-required search
record, not invented process.

---

## 2. Governing obligation (what T004 actually requires)

T004 (`specs/001-catalogue-inputs-for-the-cas/tasks.md:98-99`):

> run and record in the issue the search of plan.md "Search before authoring" (row #193).
> Acceptance: the record names each query, each surface and each hit.

`plan.md:84-93` requires the search under each formulation, over Mathlib (Loogle, `#find`, source tree) and
the broader ecosystem; row #193 lists exactly ten formulations:

`MagmaCat`, `AddMagmaCat`, `Semigrp`, `AddSemigrp`, `MonCat`, `AddMonCat`,
`forget₂ SemiRingCat AddCommMonCat`, `Mul`, `Add`, `npow`.

M8 adds that the record must be reproducible and that "the commit cites the record". D1 and FR-001 supply
the substantive constraints the reuse decision must preserve: one multiplication at magmas, one addition at
additive magmas, restrictions at richer categories with whole-family agreement, the structural chain
`AddMon → AddSemigrp → AddMagma → Set` and `SemiRing → AddCommMon`, and the decision that `AddGrp → Grp` is
**not** structural (FR-001: "MUST NOT be structural"; D1: "is not structural"; T005: "set
`fun.additive_groups.to_groups` non-structural"). The record may not implement these; it must find the
pinned owners that make them possible.

---

## 3. Claim-by-claim verification

### 3.1 Header, pins and boundary

| Claim (record line) | Result |
| --- | --- |
| Starting revision `08dea73bf4b39398d1e4fad285d6d6a81e5a607d` (3–4) | Correct (`HEAD^`). |
| Pinned Mathlib `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (4–5) | Correct (`lake-manifest.json:8`; sibling checkout hash; the probe replay uses it). |
| Toolchain Lean `4.37.0-rc1` (5) | Correct (`lean-toolchain`; `lean --version` of the elan v4.37.0-rc1 binary). |
| Search date 2026-12-03, run `f8afdd17`, work unit `feature-001-t004-issue-193` (6) | Correct (`.specify/workflows/runs/f8afdd17/inputs.json`; log timestamps 2026-12-03T04:59–05:14Z). |
| T004 only; no T005/registry edit (8–10) | Correct (one-file diff; T004/T005 unchecked; no Lean changes). |

### 3.2 Local source matrix and exact lines (record §2)

I opened each cited declaration in the pinned checkout. Required citations:

| Formulation | Record citation | Pinned source result |
| --- | --- | --- |
| `MagmaCat` | `Semigrp/Basic.lean:51-55` (47) | `structure MagmaCat` 51–54; correct start. |
| `AddMagmaCat` | `:44-49` (48) | `structure AddMagmaCat` 44–47; correct start. |
| `Semigrp` | `:220-224` (49) | `structure Semigrp` 220–223; correct start. |
| `AddSemigrp` | `:213-218` (50) | `structure AddSemigrp` 213–216; correct start. |
| `MonCat` | `MonCat/Basic.lean:46-50` (51) | `structure MonCat` 46–49; correct start. |
| `AddMonCat` | `:39-43` (52) | `structure AddMonCat` 39–42; correct start. |
| `forget₂ SemiRingCat AddCommMonCat` | `Ring/Basic.lean:161-165` (53) | `instance hasForgetToAddCommMonCat` 161–164; `f.hom.toAddMonoidHom` at 164; correct. |
| `Mul`, `Add` | `#check` forms (54) | `@Mul.mul` / `@Add.add` exactly as recorded (find.log; replayed). |
| `npow` | `Algebra/Group/Monoid.lean:364-368`; `Monoid` 386–392; `npow_eq_pow` 398–400; `AddMonoid`/`NSMul` 356–362 (55) | `NPow` 364–366; `Monoid` 387–392 with `npow := npowRecAuto` at 388; `npow_eq_pow` 398–399; **`NSMul` 356–359 but `AddMonoid` is at 376–380** — see finding F2. |

Additional structure comparisons:

| Claim (record lines) | Result |
| --- | --- |
| `Semigrp.hasForgetToMagmaCat` at `:381-385` (59) | Correct (instance 381–384; `@[to_additive]` at 380). |
| `MonCat.hasForgetToSemigroup` at `Adjunctions.lean:50-54` (61) | Correct (instance 50–53; `@[to_additive]` at 49). |
| `TypeTags/Basic.lean:37-43`; `Multiplicative.monoid` at `:270-273` (64–65) | Correct (defs 37–43; instance 270–273). |
| `AddGrpCat.toGrp` at `EquivalenceGroupAddGroup.lean:52-57` (67–68) | Correct (`def toGrp` 55–57; doc 52–54; `X ↦ ↧(Multiplicative X)` at 56; `groupAddGroupEquivalence` 75). |
| `MagmaCat` row's extra `of` at `:65-66` (47) | **Wrong**: 64–66 is `instance : CoeSort MagmaCat (Type u) := ⟨MagmaCat.carrier⟩`; `abbrev MagmaCat.of` is at 71 (`@[to_additive …]` at 70). See F1. |
| `AddMagmaCat` "generated via `@[to_additive]`" (48) | Imprecise: `AddMagmaCat` is written explicitly at 44; `@[to_additive]` is on `MagmaCat` at 50. See F3 (minor). |

### 3.3 `#find`/`#check` probe and status (record §2; `Find.lean`, `find.log`)

- `Find.lean` imports exactly `Semigrp/Basic`, `MonCat/Basic`, `MonCat/Adjunctions`, `Ring/Basic`,
  `Algebra/Group/Monoid`; it has 10 `#find` lines and 13 `#check` lines (record §2).
- I replayed the exact probe with the pinned toolchain and the pinned Mathlib build tree:
  `lean replay/Find.lean` → exit **0**, 25 stdout lines, empty stderr; the non-warning output is
  **byte-identical** to `find.log` after removing the `linter.hashCommand` warning lines. So the
  "corrected import / status 0" claim is verified, even though `find.log` itself does not contain an
  explicit exit-status line.
- I replayed the probe without the `MonCat/Adjunctions` import: it fails with exactly
  `Unknown constant 'MonCat.hasForgetToSemigroup'` and `Unknown constant 'AddMonCat.hasForgetToAddSemigroup'`,
  every other `#find`/`#check` still succeeds. This corroborates the record's "failed only because … not in
  scope" statement; the first failed log itself is not retained.
- The 13 signatures in `find.log` are the actual pinned signatures, including `MagmaCat.str`,
  `AddMagmaCat.str`, both semigroup and both monoid forgetful maps,
  `SemiRingCat.hasForgetToAddCommMonCat`, `@Mul.mul`, `@Add.add`, `@NPow.npow`, `@npowRec`,
  `@Monoid.toNPow`, `@AddMonoid.toNSMul`.
- Note: `#find` actually returns no hits for four of the ten lines (`CategoryTheory.forget₂ …`, `Mul`,
  `Add`, `npowRec`); the record does not claim it does, and its "all ten are present in the source, Loogle
  and corpus matrices" claim does not include the `#find` matrix. No absence-as-success defect.

### 3.4 Loogle (record §3; `loogle-summary.json`, `loogle/*.html`)

Fourteen HTTP queries, 14 full HTML files, `curl_status` 0; footer names Loogle revision `9f11169` and
Mathlib `24cdd2a3bf355b889ca11132165e97681ef7252f`. Counts in the record are exact:

`MagmaCat` 40, `AddMagmaCat` 39, `Semigrp` 45, `AddSemigrp` 44, `MonCat` 264, `AddMonCat` 151,
`forget₂ SemiRingCat AddCommMonCat` → `Unknown identifier 'forget₂'` with the suggested
`CategoryTheory.forget₂`, `CategoryTheory.forget₂ SemiRingCat AddCommMonCat` 4,
`Mul` 3,757, `Add` 3,778, `npow` → `unknown identifier 'npow'`, `Monoid.npow` → `unknown identifier
'Monoid.npow'`, `npowRec` 9, `Monoid` 5,827.

Sample-hit checks: `MagmaCat` includes the exact structure, `str`, `of`, and `Semigrp.hasForgetToMagmaCat`;
`AddMagmaCat` includes the exact additive structure and `AddSemigrp.hasForgetToAddMagmaCat`;
`CategoryTheory.forget₂ …` includes `SemiRingCat.forget₂_addCommMonCat_map` and the three limit-preservation
declarations; `Mul` includes `Mul`, `Mul.mul` and instances; `Add` includes `Add`, `Add.add` and instances;
`Monoid` includes `Monoid.toNPow`; `npowRec` includes the recursive implementation and lemmas. All correct.
The namespace refinements are correctly characterised as index/namespace outcomes, not missing functors.

### 3.5 Formalization corpus (record §4 and appendix; raw JSON vs summary vs record)

Programmatic comparison of the 23 raw JSON responses, `corpus-summary.json`, the record's §4 table and the
appendix:

- All 23 `MatchCount`/`FileCount`/returned-count triples in the table equal the raw API values and the
  summary. (Largest: `Mul` 34,158/5,367/20; `Add` 37,585/7,036/20; `npow` 5,330/1,030/20;
  `Monoid` 16,231/2,913/20; `Semiring additive commutative monoid` 6,554/129/1.)
- The appendix has 23 sections, 289 returned files in the same order and with the same repository/path as
  the raw `Files` arrays. No returned file is omitted. (The two Mizar entries have an empty `Language` in
  the API and are listed without a language tag; that is faithful, not a gap.)
- The raw chunks support the classifications: Mathlib `Semigrp/Basic.lean` is the exact owner for
  `MagmaCat`/`AddMagmaCat`; `MonCat/Basic.lean` for `AddMonCat`; `Ring/Basic.lean` for the semiring
  forgetful; `Algebra/Group/Monoid.lean` for `NPow`; etc. The record's two "dispatch consequences"
  (`MonCat/Adjunctions.lean` owns the monoid-to-semigroup maps; `Ring/Basic.lean` holds both forgetful
  projections) are correct.
- `corpus-commands.tsv` contains exactly the 23 commands in the record's order; the 23 raw responses are
  named `MagmaCat.json` then `02.json`–`23.json`, as the appendix states.
- Formal-conjectures refinements: `fc-1.json` 0/0, `fc-2.json` 2/2 with exactly
  `FormalConjecturesForMathlib/NumberTheory/AntichainPowers.lean` and `FormalConjecturesForMathlib.lean`,
  `fc-3.json` 0/0; `formal-conjectures-sources.txt` gives 2,221 documents indexed
  `2026-12-03T05:00:12.302558195Z`; the `fc-*.json` mtimes (05:06:46–50) are after the full-corpus pass
  (05:00:23–05:02:13), so "run only after the full-corpus pass" is true.
- The record's `MonochromaticQuantumGraph.lean` claim was checked live: the file is
  `FormalConjectures/Paper/MonochromaticQuantumGraph.lean` and uses `[Semiring α]` throughout; correct,
  though the record could name the path.

One scope observation, not a falsehood: several §4 cells describe the **complete index** ("Exact bundled
monoid", "Exact multiplication class", "Exact additive class") while the retained returned list for that
query does not contain the declaration itself (the appendix for `MonCat`, `Mul`, `Add`, `AddSemigroup`
contains uses, not the owner). The record does state that `FileCount` is the complete index and that at
most 20 files are returned, so this is a traceability nuance; the owners are independently established by
the source matrix and Loogle. The `Magma` cell's "and TypeTopology" is likewise index-level: a live filtered
query `Magma repo:martinescardo__TypeTopology` returns `source/Categories/Examples/Magma.lagda` (318
matches/16 files), but that file is not among the `Magma` query's 17 returned files; it is listed under
`MagmaCat`. Qualifying these as index-level (or citing the source line) would remove the ambiguity.

### 3.6 Broader ecosystem sources (record §5)

- TypeTopology `source/Categories/Examples/Magma.lagda` at the stated HEAD
  `db22400bcfd34948e7c366d74543845e6777c3d8`: verified by fetching the raw file. It defines
  `MagmaWildCategory`, `MagmaPrecategory`, `MagmaCategory`, and its homomorphisms are
  `Σ f, ((x y) → f (x · y) = f x * f y)`; the record's characterisation is exact.
- UniMath `UniMath/Algebra/BinaryOperations.v` at the stated HEAD
  `11e01f098e50285e9ec93fce1f09e57417342eec`: verified by fetching the raw file. It defines `binop X`,
  `setwithbinop`, `setwith2binop`, `isbinopfun`, `binopfun`, and the one- and two-operation law families
  (`isrigops`, `isringops`); the record's characterisation is exact.
- The Ceramic/Linkup rows retain literal queries and prose outcomes, not raw provider responses/URLs. The
  material is secondary to the pinned source and corpus; the only specific checkable claims I checked
  (official `AddGrpCat.toGrp` documentation at the same `24cdd2a3` revision; `MonCat.Colimits` showing the
  `npow` field and its two laws; `MonochromaticQuantumGraph.lean`) are correct. The absence of retained raw
  web responses is a reproducibility limitation, not a false hit.

### 3.7 Reuse decisions, additive/multiplicative separation, and unsupported assertions

- The ten owners exist in pinned Mathlib and are importable as the record says; the `HasForget₂` chain
  `SemiRingCat → AddCommMonCat → AddMonCat → AddSemigrp → AddMagmaCat` (with `AddCommMonCat.hasForgetToAddMonCat`
  generated at `MonCat/Basic.lean:397-398`) and the multiplicative siblings all exist.
- The record does **not** assert "Mathlib has no bundled unital-magma category"; that is D1's sentence, not
  the record's. No unsupported negative claim of that kind appears.
- "No external package is needed for these owners" is supported: every named owner is in the pinned Mathlib
  tree; the corpus/Loogle hits are references, and the record says so.
- `AddGrpCat.toGrp` is correctly described as `X ↦ Multiplicative X`, and its non-structural treatment
  agrees with **D1, spec FR-001 and T005**, which are the binding sources. The live issue body still carries
  the older sentence "`AddGrpCat.toGrp` is a structural functor"; that sentence conflicts with the issue's
  own Expected Behavior ("no route gives an additive structure the multiplicative names"), D1, FR-001 and
  T005. This is an issue-hygiene/publication matter, not a record defect: the record follows the governing
  decision. When the record is posted, the issue sentence should be reconciled or explicitly superseded.
- No absolute negative claim appears: the only two hits for "no formalization exists" are the record's own
  disclaimers (lines 37, 196). Good.

### 3.8 Output-check guard and T004 boundary

`python3 scripts/output_check.py` at HEAD prints `0 of 20 recent commits realized a definition (0%)`,
confirming the record's "previous 20 commits contained no realized definitions". The guard's instruction
("below half, stop selecting units …") lives in `docs/agents/corpus-execution.md:45`, which `AGENTS.md`
links to; the record's attribution "in AGENTS" is a shorthand. The record's reading—that T004 is the
reuse prerequisite, not another repair or theorem phase—is a judgement, not a false claim; the search is
M8-required and does not implement T005.

---

## 4. What is correct

The following all verified cleanly, in addition to the tables above: the pin/toolchain/starting revision;
the one-file, T005-free contribution; all ten formulations present in the source, Loogle and corpus
matrices; all 23 corpus counts and the complete 289-file appendix; the formal-conjectures refinements and
index snapshot; all 14 Loogle counts and namespace distinctions; the `#find`/`#check` signatures and the
exit-0 replay; the TypeTopology and UniMath source characterisations; the catalogue operation names
(`MonoidOperations.mul`, `AdditiveOperations.add`, `MonoidOperationAgreement.ring_mul`,
`.additive_port`); the non-structural `AddGrpCat.toGrp` conclusion; the absence of an absolute negative
claim; and the T004/T005 boundary.

---

## 5. Findings and minimal corrections

### F1 (blocking) — wrong line for `MagmaCat.of`

- Record: `results/issue-193-search.md:47` — "`Algebra/Category/Semigrp/Basic.lean:51-55`: carrier plus
  `[str : Mul carrier]`; `of` at `:65-66`."
- Pinned source: `Mathlib/Algebra/Category/Semigrp/Basic.lean:64-66` is
  `instance : CoeSort MagmaCat (Type u) := ⟨MagmaCat.carrier⟩`; `abbrev MagmaCat.of` is at **71**
  (`@[to_additive …]` at 70). The corpus `AddMagmaCat` response lists line 70, where `@[to_additive]`
  generates `AddMagmaCat.of`.
- Governing source: T004 acceptance ("names … each hit", `tasks.md:98-99`); M8 reproducibility.
- Minimal correction: change `of` at `:65-66` to `of` at `:71` (or `:70-71` if the attribute line is
  included, matching the record's other block ranges).

### F2 (blocking) — wrong line for `AddMonoid`

- Record: `results/issue-193-search.md:55` — "`AddMonoid` and `NSMul` are their parallel owners at
  `:356-362`."
- Pinned source: `Mathlib/Algebra/Group/Monoid.lean:356-359` is `class NSMul`; `class AddMonoid` is at
  **376-380** (doc comment at 375). 356–362 is `NSMul` plus the `NPow` doc comment.
- Governing source: T004 acceptance; M8 reproducibility; T005 will consume these owners.
- Minimal correction: replace with "`NSMul` at `:356-359` and `AddMonoid` at `:376-380`" (or `:375-380`
  including the doc comment).

### F3 (minor, correct in the same pass) — `AddMagmaCat` is declared, not generated

- Record: `results/issue-193-search.md:48` — "`AddMagmaCat` … carrier plus `[str : Add carrier]`;
  generated via `@[to_additive]`."
- Pinned source: `structure AddMagmaCat` is written explicitly at 44–47; the `@[to_additive]` is attached
  to `MagmaCat` at 50 (and the additive `of` is generated at 70). A toy `AddFoo` plus
  `@[to_additive] structure MulFoo` compiles under the pinned toolchain, showing the attribute uses an
  existing additive target rather than generating it.
- Governing source: same record accuracy obligation (T004 acceptance / M8).
- Minimal correction: "declared at `:44-47`; `@[to_additive]` on `MagmaCat` at `:50` declares the additive
  counterpart" (or simply drop "generated via").

### F4 (minor, M8 traceability) — commit message does not cite the record

- Commit `fe587d82` message: `docs: record magma operation reuse search`; no `#193`, no
  `results/issue-193-search.md`.
- M8 (`constitution.md`, "M8. Search before authoring"): "The commit cites the record."
- Minimal correction: on the publication/merge commit (or a follow-up commit), cite `#193` and
  `results/issue-193-search.md`. The record itself is self-identifying (header line 1 and run line 6), so
  this is traceability, not a content error.

### F5 (publication note) — live issue body conflicts with D1/FR-001/T005

- Live issue #193 still says "`AddGrpCat.toGrp` is a structural functor"; D1, FR-001 and T005 all require
  the opposite. The record sides with the governing decision.
- Not a record defect. Before/while publishing, reconcile that issue sentence (or add a one-line note that
  D1/FR-001/T005 supersede it). Do not change the issue in this review.

### F6 (note) — index-level vs returned-file evidence in §4

- `results/issue-193-search.md:131,134,135,142` describe "exact" owners for `MonCat`, `Mul`, `Add`,
  `AddSemigroup`; the returned-file appendix for those queries contains uses, not the declarations.
  The claims are true of the complete index (and of the source/Loogle matrices), and the record does say
  `FileCount` is the complete index; the same applies to "TypeTopology" in the `Magma` row (line 141),
  which is index-level (verified by a filtered query) but not among that row's 17 returned files.
- Minimal clarification: mark those cells "index-level" or cite the source line; no factual correction is
  required.

### F7 (note) — output-check attribution

- `results/issue-193-search.md:208` says "the output-check guard in AGENTS"; the instruction is in
  `docs/agents/corpus-execution.md:45`, reached from `AGENTS.md`. Shorthand; no correction required.

### F8 (note) — `toGrp` wording

- Record line 26/67 calls `AddGrpCat.toGrp` "an equivalence"; precisely it is the inverse functor of
  `groupAddGroupEquivalence` (`GrpCat ≌ AddGrpCat`), and it is an equivalence functor in its own right.
  No correction needed; "one half of the equivalence" would be more precise.

No other wrong source line, incomplete required query, or untraceable hit classification was found. The
two blocking findings are local, minimal edits; the substantive search content is otherwise valid.

---

## 6. Remote / publication status (separate from content alignment)

- Commit `fe587d82` is **not** on any remote ref. `git ls-remote omm` returns 49 refs; none contains
  `fe587d82`; remote `refs/heads/main` is `08dea73b` and there is no remote `wt001-t004` branch.
- Issue #193 is **open** and has **0 comments** (live API read 2026-12-03T05:17Z); the record has not been
  posted there. The T004 checkbox is still `- [ ]` in `tasks.md`; T005 is also `- [ ]`.
- Native run `f8afdd17` is `paused` at `execute` (state.json; log ends 2026-12-03T05:14:02Z). This review
  did not advance it, publish anything, edit the issue/tasks, or delegate.
- Therefore T004 as a whole is not yet delivered: publication (posting the corrected record in #193 and
  the required publication checks) remains to be done separately, after F1/F2/F3 and the M8 citation are
  corrected.

---

## 7. Coverage, limits and actions taken

Commands/checks run (read-only with respect to the reviewed worktree, issue and run):

- `git` inspection in `.scratch/wt001-t004`: log, status, diff, rev-parse, show, ls-remote.
- Python comparison of the 23 raw corpus JSON responses, `corpus-summary.json`, the record's §4 table and
  the appendix; inspection of the formal-conjectures raw files and sources list.
- `rg`/`sed` line checks in the pinned checkout `../wt001-t031/.lake/packages/mathlib` (pin
  `7b706cc…`).
- Replay of `.tmp-t004-search/Find.lean` with the elan v4.37.0-rc1 binary and the pinned Mathlib build:
  exit 0; output identical to `find.log` after removing the linter warnings; a no-`Adjunctions` replay
  reproduces exactly the two in-scope failures. Files are in `.ultramath/smx73oqsy/m1/replay/`.
- `python3 scripts/output_check.py` (0/20); one filtered corpus query to check the index-level TypeTopology
  claim; one raw-file fetch and one corpus query to check `MonochromaticQuantumGraph.lean`; raw
  GitHub fetches of TypeTopology, UniMath and Mathlib docs; GitHub API read of issue #193.
- No `lake build`, no cache/update, no broad Lean build, no file edit in the reviewed worktree, no issue
  or task edit, no publication, no workflow advance. Writes are confined to this member directory.

Limitations:

- `test-guidelines` is unavailable (broken symlink, see §1); the contribution adds no tests, so the
  applicable test-quality obligation is the probe evidence, which was replayed.
- The first failed `Find.lean` log is not retained; the failure was reconstructed by replay and is exactly
  the two identifiers the record names.
- Ceramic/Linkup raw responses are not retained; their rows are secondary provenance, and the specific
  checkable claims were verified. I did not re-run every provider query.
- `npowRecAuto` was verified in the pinned source (`Algebra/Group/Monoid.lean:324`) and in the replayed
  `#check` output; I did not fetch the large `Monoid.html` docs page.

**Final answer: `tasks_appended`** — correct F1 and F2 (and, in the same pass, F3 and F4), then re-run the
affected source-line checks and the publication step. The rest of the record's search content and evidence
is valid and reusable.
