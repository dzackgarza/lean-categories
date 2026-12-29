# Implementation Plan: The foundational corpus programme

**Branch**: `002-foundational-corpus-sweeps` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/002-foundational-corpus-sweeps/spec.md`

Revision of record: `fc549baa`. The decisions D1–D25 are in [research.md](research.md); the
record formats in [data-model.md](data-model.md); the unit populations in [units.md](units.md);
the validation runs in [quickstart.md](quickstart.md).

## Summary

The seventeen sources supply definitions, constructions and theorems that a reader can use at
their mathematical owners. Sweep I identified the units. The remaining sweeps identify
existing declarations, construct the missing objects, compare their definitions with the
source and prove the remaining statements. The [ordered plan](plan.json) names each result,
the evidence that demonstrates it and the tasks needed to obtain it. [tasks.md](tasks.md)
shows the same order with progress and evidence.

A theorem belongs with the lemmas it needs. For example, the group actions at a Coble
cusp determine the orbit count, while the vanishing of Tor characterizes torsion-free
abelian groups. Each has its own hypotheses, examples and acceptance check. When a
construction requires a theorem, that proof belongs with the construction (D2). The book
uses the same owners and source comparisons as the textbook results (D25).

## Technical Context

**Language/Version**: Lean 4, toolchain of `lean-toolchain`
**Primary Dependencies**: Mathlib (`rev = "master"`, locked in `lake-manifest.json`), BrauerGroup (absorbed as the `BrauerGroup` lean_lib, D24)
**Storage**: Lean source under `LeanCategories/`; the corpus record under `corpus/` (Markdown, parsed by the tools of D21)
**Testing**: tier-1 elaboration of each changed module; the selector commands of [data-model.md](data-model.md); `just test` at milestones; CI `just test-ci`
**Target Platform**: Linux, research image `ghcr.io/dzackgarza/sage:develop` (constitution E5)
**Project Type**: Lean library (formal mathematics and its source record)
**Performance Goals**: tier-1 loop of each change under 300 s (constitution E1, E4)
**Constraints**: one Lean process through the machine-wide admission mechanism (see E10); no `sorry`, no project axiom (M3); source statements read from the live library (D16)
**Scale/Scope**: 17 sources; 19,004 catalogue units at `fc549baa`: 5,054 definitional and 15,363 with theorem content, of which 1,413 mixed units count in both

## Constitution Check

| Article | Check for this feature | Status |
| --- | --- | --- |
| M1 | Every definition and theorem is mathematics of this repository, from its source | pass: inputs are the catalogues, the sources and this repository |
| M2 | Each acceptance compares the declaration with the source clause read on the page | Contracts D, R, T; D16, D17 |
| M3 | No `sorry`, no project axiom; `just test` at milestones | Contracts C, D and T; T086 |
| M4 | Each definition at its generating category; inheritance by structural functors | Contract D |
| M5 | Total operations on their domains; numerals as universal images | Contract D (LC-14, LC-15, LC-18) |
| M6 | Typed identity; comparison cells; chosen structure as data | Contract D |
| M7 | Registry rows name the corpus declaration | FR-024; Contract D |
| M8 | Search record before authoring, in the mapping row | Search before authoring; D4 |
| M9 | Consumer requests taken in first | the milestones on consumer requests: T004–T008 (D9), T112–T125, T136, T137 (D23), T132, T133 (D24) |
| M10 | Independent review; content changes go to the mathematician | Contract R; D17 |
| M11 | Definition-first Spec Kit order across features; issues and TODO.md order nothing | D1, D11, D25; constitution 4.0.0 |
| M12 | Issues in COMPLAINTS.md; workarounds with the five fields of LC-12 | FR-020; every contract |
| M13 | No artifact certifies itself; a worker's report is evidence only | Contract R |
| E1, E4 | Tier 1 per change, under 300 s; long runs at milestones | Checks of this repository |
| E2 | Tests through the public declarations; no stand-in rows | Contracts D, T |
| E5 | One platform: Linux and the research image | Technical Context |
| E3 | Policy corrections show a defective contribution beside its replacement | T003 |
| E6, E7 | Durable logs and timing records | feature 001 T002, T003; `scripts/build-timing.sh` |
| E8 | Optimization only from a timing triage table | D14 |
| E10 | One Lean process; forward history; state inside the repository | Checks of this repository |

Gate result: pass. No violation is justified in Complexity Tracking.

## Checks of this repository

| Tier | Command | Source |
| --- | --- | --- |
| Tier 1 | `just loop <modules>` (feature 001 T001, which comes first) for each changed module and each module that imports it in the change | constitution E1; `TODO.md`, "One Lean process" |
| Selector | `just foundational-frontier`; `python3 scripts/foundational_definition_index.py`; `python3 scripts/stub_population.py`; `python3 scripts/output_check.py` before each new unit | [data-model.md](data-model.md) |
| Commit | `just test-commit` (the shared check of the files that are not Lean, and the compilation of the staged Lean modules within its time limit) | `justfile`; D15 |
| Push | `test-push` (`lean-no-sorry`) | `justfile`; D15 |
| Full gate | `just test` (build, `lean-no-sorry`, vacuity audit, Mathlib lint audit, unused-variable check, axiom audit) | `justfile`; constitution M3 |
| CI | `just test-ci` on push | `.github/workflows/ci.yml` |

Before any Lean process: `pgrep -a -x 'lean|lake'` prints nothing, and `free -m` shows room for one
process (AGENTS.md, "One Lean process at a time"). A wait on a long process checks that the
process is alive (LC-08).

## Repository-wide execution order

Use the [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md)
for version and scope order, then the ordered milestones and tasks of the owning plan.
Record progress only at the owning task. Set `.specify/feature.json` to its feature.
A milestone identifier stays with its outcome when other outcomes move. Follow the
stored sequence, including interleaved identifiers.

| Version | Owning plans and their work |
| --- | --- |
| 1 | [010](../010-public-api-functorial-transport/tasks.md) for transport of the public interface and [011](../011-rankings-and-frames/tasks.md) for rankings and frames |
| 2 | [001](../001-catalogue-inputs-for-the-cas/tasks.md) and [005](../005-catalogue-foundation-and-release/tasks.md) supply catalogue foundations. This feature’s v2.19 compiles the library. [009](../009-algebraic-category-catalogue/tasks.md) owns the algebraic categories and [015](../015-version-2/tasks.md) their version 2 interfaces and applications. |
| 3 | [001](../001-catalogue-inputs-for-the-cas/tasks.md), [007](../007-scheme-and-stack-geometry/tasks.md) for schemes and stacks, [009](../009-algebraic-category-catalogue/tasks.md), [005](../005-catalogue-foundation-and-release/tasks.md) and [016](../016-version-3/tasks.md) |
| 4 | [001](../001-catalogue-inputs-for-the-cas/tasks.md), [003](../003-arithmetic-lattice-foundations/tasks.md) for arithmetic lattices, the lattice case of [005](../005-catalogue-foundation-and-release/tasks.md), and [017](../017-version-4/tasks.md) |
| 5 | [018](../018-version-5/tasks.md) and [001](../001-catalogue-inputs-for-the-cas/tasks.md) for the category families, this feature for the corpus, [004](../004-abelian-projectivity/tasks.md) for projectivity, [006](../006-reflection-and-toric-geometry/tasks.md) for reflections and toric geometry, [008](../008-manifolds-hodge-and-periods/tasks.md) for periods and [005](../005-catalogue-foundation-and-release/tasks.md) for the catalogue comparisons |

### CAS-directed precedence

Start with the public interface in [010](../010-public-api-functorial-transport/spec.md)
and the declarations it requires, then the inputs to versions 2 through 4. Use the
[owner map](../010-public-api-functorial-transport/downstream-owners.md) for downstream
assignments. Resolve an open prerequisite at its owner and return to the consuming task.
The version 5 corpus sweep is independent of the CAS input schedule.

Apply M11 across the plans. Construct the definitions before their independent theorems.
The statements required by a construction or a current M9 consumer follow their own
dependencies (D2, D4, D11). A task may use an earlier result. Concurrent work requires
the later task to identify all such uses and those results to be available. Search
Mathlib, `LeanCategories/` and the [category interfaces](../012-category-interfaces/spec.md)
before authoring. Reuse an earlier declaration directly, by a comparison theorem or by an
abbreviation.

The discriminant comparison in T112 uses 003 T508. T107 uses the completed arithmetic
theory of 003 T049. The Hartshorne and Beauville constructions use 007 T003 and T501 for
varieties, curves and surfaces, and 007 T006 for blowups. Feature 004 takes the complex
analytic models from T125 and T552. Its theta and torus comparisons use the original
Peters–Sterk and Beauville declarations. T111 checks them together with the analytic
functor of T554. For the source convention E and library form b use E = −b, so
E(ix,x) = b(x,ix). Feature 004 owns the projectivity theorem.

## The sweeps and their order

| Result | Tasks and evidence |
| --- | --- |
| A client can import every module and compare a source with its Lean types | v2.19 and v5.100. Inspect `LeanCategories/All.lean` and the build log, then use `python3 scripts/corpus_unit.py ID`, `just _corpus-task ID` and `just _corpus-milestone 'LABEL'`. |
| Consumers can use the requested lattice, polytope, Lie, Tor and manifold constructions | T004–T008, T112–T125, T132, T133, T136 and T137 with their supporting tasks. Compare the public declarations with the requests in `COMPLAINTS.md` and close the corresponding entries. |
| A definition constructs the specified object from its inputs | Sweep III starts from the 125 conditional descriptions and the 35 open definition units. Check the constructors, their necessary proofs, the FC16 mapping at T087 and the Definitions cells. `python3 scripts/stub_population.py` must print no rows. |
| Each definition has a unique owner and the exact source meaning | T068 and its related ownership checks compare candidate imports. The `Compared` tasks starting at T069 cover all 5,054 definitions. Corrections include dependent proofs. T086 confirms all seventeen Definitions cells and records Milestone 2 of the corpus. |
| A reader can trace book labels to the declared mathematical objects | T134 and the `Book` and `Book-definitions` tasks record provenance and construct the missing definitions for FR-027. |
| A reader can find the declaration or the reason a Kerodon statement remains open | Sweep II finishes the 6,812 missing FC17 mapping rows from T088 through T089. Compare the stable tags, declarations and recorded searches. |
| Source theorems apply with their precise hypotheses | The construction tasks require 199 of the 12,952 open theorem units. Sweep IV supplies the remaining 12,753, starting at T090. Check each source against its complete population at its final result. |
| The book’s geometric and arithmetic assertions can be used with their recorded assumptions | T135 proves the Coble boundary intersection formulas. The `Book-theorems` tasks reuse these and other proofs, preserve conjectures as propositions and identify outstanding source questions. |
| The projectivity example uses the same owners as the library | From T107 through T111, resolve every duplicate, misplaced declaration, lint and structural finding. Check the Riemann form specialization and run `just test`. |

Within a sweep the recorded prerequisites determine readiness. The D12 source order
breaks ties. It is the order of the [catalogue table](#source-catalogues) below.
The source ledger alone closes its cells (Contract C). The recorded source populations
refer to the revision of record. Regenerate the frontier when the records change.

### Task execution and evidence

Read [the repository rules](../../AGENTS.md) and
[corpus-execution.md](../../docs/agents/corpus-execution.md) first. Apply the
[contract](#unit-contracts) for each task. Run `python3 scripts/output_check.py` before
starting a new corpus task. Check each file with `lake lean FILE`, run `just test-commit`
before the task commit and `just test` for every milestone. Each task has its own
commit and budget. On exhausting a budget, retain the completed work and assign the
remaining units and paths to a new task directly after it. Use the next available ID,
preserve the dependencies, recheck both budgets and regenerate the task view.

Paths are relative to the repository root. `Declarations:` and instructions to build a
named object identify the intended Lean names. Follow the namespace of the directory below
`LeanCategories/`. Import new modules in `LeanCategories/All.lean`. For a task with an
individual record under `records/units/`, its dependent integration task adds the import.
Exclude `sorry`, project axioms and `native_decide`. For an incorrect source claim give
the corrected statement in Lean, the reason in the row and the original claim and
counterexample in `COMPLAINTS.md`.

A unit ID such as `FC01-C07-U013` names a source, chapter and unit. For Kerodon the
stable tag, available under `https://kerodon.net/tag/`, identifies the statement.
`Units:` lists delivered units. `Unit-part:` leaves a unit open with
`[proof-part: Name, …]` until its proof is complete. `Compared:` and `Compared-final:`
use inclusive ranges of definitions in catalogue order, including the nonnumeric
order of Kerodon tags. Resolve discrepancies in the relevant outcome. The
`Compared-final:` checks retain their named ranges across outcomes and require
`[compared: REV]` on every row. A `[mismatch: …]` reopens the affected work.

### Theorem tasks

1. Run `python3 scripts/corpus_unit.py ID`. Use its complete statement and read the
   admitted source at its locator via `corpus/foundational-source-corpus.md` when an
   extract is abbreviated or damaged. Check prerequisite statements in proof order.
2. State each assertion over the declarations of its mapping rows, preserving the
   hypotheses, conventions and conclusion. Removing a redundant hypothesis requires
   a proof independent of it. State examples about the named objects, exercises as the
   claims to be proved and the mathematical content of remarks and equations.
3. Obtain the independent statement comparison of Contract R before proving the result.
   For `mathlib`, `package-import` or `project-existing` use the named declaration in
   the notation of the source. For `reference-port` port the proof with its revision
   and licence. For an unmatched or missing route complete the prescribed search, then
   prove the result by the source argument.
4. Put the locator in the theorem’s doc comment. Append `[proved-by: Name, …]` and
   the marker required by Contract T. Regenerate `just foundational-frontier` in the
   same commit. In a two-part proof, record the proved lemmas under `[proof-part: …]`
   and finish the theorem in the second task of the same outcome.
5. Compare a retired Kerodon tag with the current statement and its history. An exact
   match uses the current theorem. A distinct assertion needs its own proof. Follow
   incomplete redirects to the old text and record a missing or incorrect statement
   under LC-05. Keep its obligation open until the source and proof are established.

### Research book selectors

Use the catalogue and digest of [FR-027](spec.md#functional-requirements). T134
assigns a number to each of the 2,053 headings in file order. `Book:` uses those
numbers. `Book-definitions:` uses the 570 ordinals for definitions, constructions and
notation. `Book-theorems:` uses the 1,483 ordinals for the remaining kinds. A
comma-separated list of inclusive ranges selects the exact entries for a result.
Use `--entry N` with the original heading number. Follow citations to their owners
before relying on them, including citations outside the selected topic. Preserve
the evidence, conditions and ambiguity of each claim. T135 supplies
`prop:coble-boundary-intersections` for the corresponding theorem selector.

Across each selector family, check that every ordinal occurs once. At the end of
each family repeat the complete source checks. Review mixed entries clause by clause,
with the construction preceding its independent assertions. Record conjectures as
`Prop`-valued definitions and conditional theorems with their actual assumptions.

### Source requests and their tasks

The node names in [TODO.md](../../TODO.md) and the entries in
[COMPLAINTS.md](../../COMPLAINTS.md) identify the work. The supporting tasks for
each result appear with it in the [ordered plan](plan.json).

| Node or entry | Responsible tasks |
| --- | --- |
| `realization-stub-audit` | T009–T028 and the associated constructors. T011, T015, T017, T019, T023, T025 and T028 check their integration. |
| `fc06-definitions`, `fc11-definitions`, `fc12-definitions`, `fc16-definitions`, `small-reference-ports` | T029–T067 and their prerequisite constructions |
| `audit-authored-definitions` | T068 and its ownership checks |
| `definition-source-conformance` | T069–T085 start the comparisons for each source. Follow each `Compared:` range through its corrections. |
| `definition-realization-convergence`, `definitions` | T086 |
| Mapping of FC16 and FC17 | T087, T088 and the remaining mapping tasks through T089 |
| `theorems`, `lower-ramification-owner` | T090–T106 start the theorem work for each source. The remaining proofs and the checks of the Theorems cells follow their assigned outcomes. |
| `orthogonal-group-direct-sum-structure` | T004–T008 |
| `arithmetic-lattice-foundations` | T107 and [003](../003-arithmetic-lattice-foundations/tasks.md) |
| `refactor-audit`, `lint-paydown`, `bloat-audit-loop` | T108, T109 and T110 respectively |
| `abelian-projectivity` | T111 checks the inputs used in [004](../004-abelian-projectivity/tasks.md) |
| Formalization requests | T112–T125, T136 and T137 |
| Library checks, contribution rules and tools | T001–T003, T126–T131, T365–T367, T508–T510 and T4411–T4413 |
| #89 and #178 | T132 and T133 respectively |
| #226 | T134, T135 and the three families of book selectors |
| `computational-core` | [001](../001-catalogue-inputs-for-the-cas/tasks.md) |

## Source catalogues

| Source | Catalogue | Source mapping record | Owner directories of its realizations |
| --- | --- | --- | --- |
| FC01 Dummit–Foote | `corpus/foundational-corpus-units-fc01-dummit-foote.md` | `corpus/foundational-corpus-mapping-fc01-dummit-foote.md` | `Algebra/`, `Modules/`, `LinearAlgebra/` |
| FC02 Munkres | `...-fc02-munkres.md` | `...-mapping-fc02-munkres.md` | `Topology/` |
| FC03 Riehl | `...-fc03-riehl-category-theory-in-context.md` | `...-mapping-fc03-riehl-category-theory-in-context.md` | `CategoryTheory/`, `ForMathlib/` |
| FC04 Atiyah–Macdonald | `...-fc04-atiyah-macdonald.md` | `...-mapping-fc04-atiyah-macdonald.md` | `RingTheory/`, `Modules/` |
| FC05 Weibel | `...-fc05-weibel.md` | `...-mapping-fc05-weibel.md` | `Homological/` |
| FC13 Matsumura | `...-fc13-matsumura.md` | `...-mapping-fc13-matsumura.md` | `RingTheory/` |
| FC06 Hartshorne | `...-fc06-hartshorne.md` | `...-mapping-fc06-hartshorne.md` | `Schemes/`, `AlgebraicGeometry/`, `Homological/` |
| FC07 Hatcher | `...-fc07-hatcher.md` | `...-mapping-fc07-hatcher.md` | `Topology/`, `Homological/` |
| FC08 Lee | `...-fc08-lee.md` | `...-mapping-fc08-lee.md` | `Geometry/`, `Analysis/` |
| FC09 Neukirch | `...-fc09-neukirch.md` | `...-mapping-fc09-neukirch.md` | `Algebra/`, `RingTheory/` |
| FC10 Serre | `...-fc10-serre-local-fields.md` | `...-mapping-fc10-serre-local-fields.md` | `Algebra/`, `RingTheory/`, `Homological/` |
| FC11 Peters–Sterk | `...-fc11-peters-sterk.md` | `...-mapping-fc11-peters-sterk.md` | `Lattices/`, `Modules/Bilinear/`, `Modules/Quadratic/`, `Geometry/` |
| FC12 Beauville | `...-fc12-beauville.md` | `...-mapping-fc12-beauville.md` | `Schemes/`, `AlgebraicGeometry/`, `Geometry/` |
| FC14 Humphreys, Lie algebras | `...-fc14-humphreys.md` | `...-mapping-fc14-humphreys.md` | `Algebra/` (Lie theory), `Exceptional/` |
| FC15 Humphreys, Coxeter groups | `...-fc15-humphreys-reflection-groups-and-coxeter-groups.md` | `...-mapping-fc15-humphreys-reflection-groups-and-coxeter-groups.md` | `Algebra/`, `Combinatorics/` |
| FC16 Humphreys, algebraic groups | `...-fc16-humphreys-linear-algebraic-groups.md` | `...-mapping-fc16-humphreys-linear-algebraic-groups.md` | `AlgebraicGeometry/`, `Schemes/` |
| FC17 Kerodon | `...-fc17-kerodon.md` (from `corpus/kerodon-source-units.json`) | `...-mapping-fc17-kerodon.md` | `CategoryTheory/`, `ForMathlib/` |

The per-unit rows of a source are in its chapter and appendix files under `corpus/`, which the
source mapping record links. The owner directory of a new declaration follows M4: the lowest
mathematical owner, not the source. The directories above are the owners of the existing
realizations of each source, as named in the mapping rows.

## Search before authoring

Every definition, every theorem and every lemma inside a proof is searched before it is written
(constitution M8, LC-09). The record is written in the unit's mapping row; the commit cites it.

1. Read the candidate census of the definition index (`search_key`, `mapping_hint`) and the row.
2. Search pinned Mathlib (`.lake/packages/mathlib/Mathlib`), current upstream Mathlib and its open
   pull requests, under the source name, its synonyms, the dual notion, the expected declaration
   name and type shape.
3. Search the live Formalization Corpus API:
   `python scripts/formalization_corpus.py search '<query>'` under each formulation;
   `python scripts/formalization_corpus.py batch` for a batch; refine with `repo:` and `file:` only
   after the broad query.
4. Search Loogle, LeanSearch, the Mathlib documentation, Reservoir, GitHub code search across Lean
   repositories, the proof-assistant repositories that the corpus indexes, `formal-conjectures`,
   the locally mirrored reference corpora, and the formalization source atlas
   (`corpus/lean-formalization-source-atlas-and-research-log.md`).
5. Open each plausible candidate at its revision and compare its inputs, outputs, hypotheses and
   generality with the source clause (corpus-acceptance.md, "Accept a mapping against the whole
   source obligation").
6. Record the date, the object sought, the queries, the surfaces, the revisions, the candidates
   and the reason each fails. Set `[negative-search-complete]` after the bounded pass and
   `[residue-search-audited]` after the open-ended pass. A surface that the worker cannot reach is
   not counted as searched.
7. A substantial support layer of a construction gets its own search (FR-011).

## Unit contracts

The tasks name these contracts instead of repeating them.

**Contract S (stub audit row).** Open the declaration that the row names. If a `def`, `abbrev`,
`structure`, `class`, `inductive` or `instance` that is not a predicate constructs the row's
object from the source's inputs, append `[construction-confirmed: Namespace.decl]`. If the object
is a parameter, a hypothesis, a candidate, an `Is…Data` predicate or the graph of a supplied map,
build the object under Contract D and confirm it in the commit that lands the construction. A
rebuild of a row of a ticked source follows D6. Check: the row is absent from
`python3 scripts/stub_population.py`; tier 1 on each changed module.

**Contract D (definition unit).** Read the source clause from the library (D16) and the row, and
write the source record of mathematical-simplicity.md, "Source the definition before proving its
theorems", in the row. Split
the definitional clause from the result clauses. For `reference-port`, port the recorded reference
with its provenance; for `package-import`, import the package; for `unmatched`
`[residue-search-audited]`, author. For an actual M9 consumer prerequisite, complete the same
unit-local M8/LC-09 search and source comparison immediately, recording the actual positive
route or the audited negative row; do not await any unrelated corpus residue audit (FR-005). Place the declaration at its generating category (M4); obtain
richer cases by structural functors; take each object in the category that carries its structure
(LC-13); keep every operation total on its domain (LC-14). Include the proofs that the
construction's own data needs (D2); make no result a prerequisite (D3). Search each reusable
support layer first (FR-011). State the source's convention and compare it with a FOUNDATIONS
convention where they differ (D17). Run the wrong-model test and one positive and one separating
example from the source where present, otherwise examples derived from its
clauses as specified in US3 (mathematical-simplicity.md). Add new modules to `LeanCategories/All.lean`.
Append `[realized]` to the verdict, keep the route and any existing `[residue-search-audited]` marker, and record the
clause comparison. A registry row of `LeanCategories/Catalogue/` for the same object names this
declaration (M7); a second declaration of the same object is a duplicate owner (D19). Regenerate
the definition index and the frontier in the same commit. Check:
tier 1; `just foundational-frontier` exits 0; the unit leaves the pending population; the axiom
audit admits only standard axioms at the next full gate. Review: Contract R.

**Contract C (closure of a cell).** Return to the complete unit population of the source for the
sweep. For each unit with content of the sweep, name the evidence that discharges it (the
realizing declaration, or for Mapping the route and comparison or the scoped search). Check that
no known invalid mapping or definition remains in the source. Tick the cell in
`corpus/foundational-corpus-status.md` in the commit that carries the last unit of the source;
regenerate the frontier in that commit.

**Contract R (review).** A reviewer who did not write the change compares the source clause with
the declaration: data, constructors, fields, hypotheses, quantified parameters, variance,
universes and generality, quotient or representative data, notation. The reviewer reads the
meaning of each project-owned premise, checks the positive and separating examples
of US3 and applies the unfolding and theorem-survival tests of
mathematical-simplicity.md. A mismatch removes `[realized]`, is recorded under LC-05,
and reopens the owner and every dependent realization (corpus-acceptance.md, "Repair the defeated
assumption"). A change of mathematical content goes to the mathematician (M10).

**Contract M (mapping row).** Read the unit's source statement and write one row in the chapter
file of the unit: route class, provenance, comparison of the whole source obligation with the
candidate declarations, or the scoped dated search. Check: the row parses (the generator exits 0)
and the unit leaves the missing population.

**Contract T (theorem unit).** If an ordinary corpus route is `unmatched` without `[residue-search-audited]`, run
the search (D4) first. Actual M9 prerequisites retain the required M8 search and source
comparison without waiting for unrelated corpus milestones or residue audits (FR-005, FR-016). Write the Lean statement with the source's exact hypotheses and conclusion
over the corpus definitions; record it in the row; have it reviewed (Contract R, statement only)
before proof work (D13). Reuse a `mathlib`, `project-existing` or `package-import` proof; port a
`reference-port` proof with provenance; else prove. Never change a completed definition to make a
proof easier; never add an axiom, a theorem-shaped field or a stronger definition. Append
`[realized]` to a theorem-only row, or `[theorems-realized]` to a mixed row
while retaining its `[definition-only]` classification and definition evidence.
Check: tier 1; the unit leaves the pending population; the axiom audit at
the next full gate.

## How the frontier is regenerated

`just foundational-frontier` runs `python3 scripts/foundational_frontier.py > FOUNDATIONAL_FRONTIER.md`.
The generator parses the ledger, every mapping row under `corpus/` and every catalogue, validates
the phase classification, and writes for each unticked ledger cell its delivered and pending
counts and its next five ready units (`--limit N` shows more on standard output). It never ticks a
cell. `python3 scripts/foundational_definition_index.py` writes `FOUNDATIONAL_DEFINITIONS.tsv`.
Both regenerate in the commit that changes the mapping state (FR-018). At `fc549baa` the generator
failed on three rows (units.md, "Scheduler defects"); they are repaired, and task T001 adds the
regression test. A failure of the
generator is repaired first, before the next unit is selected (corpus-execution.md, "Repair the
scheduler").

### Munkres unit boundaries

The [Munkres catalogue](../../corpus/foundational-corpus-units-fc02-munkres.md)
uses level-three headings through `FC02-C07-U045` and 314 level-four unit headings
thereafter. A reader that stops only at the next level-three heading assigns the
last statement, Theorem 85.3, to Ascoli’s theorem. T508 checks each locator and
statement separately. T1117 proves both parts of Theorem 47.1 under
`FC02-C07-U045`. T1938 proves the finite-index rank formula under its own
locator `FC02-C14-U028` as an application of the basis of a graph.

The [recorded population](units.md) counts 530 FC02 units. On repairing the
scheduler under FR-019, reconcile all 844 headings with their mapping rows. Check
each newly visible definition and theorem against its declaration and recorded
evidence. Assign any open work to its mathematical outcome within the task and
milestone budgets, before closing the corresponding cell. Reuse the proof of the
index formula and require it for the FC02 Theorems cell when its unit enters the
frontier.

## Files that stay as tool data

The table of [D21](research.md#d21-files-that-stay-as-tool-data) lists the inputs and outputs of
the tools. They keep their place and format. `TODO.md` is not tool data; it is the record of the
closed DAG nodes and of the earlier sweep passes, and it points to this task list as the work
order. No tool input moves, so no task moves one.

## Project Structure

### Documentation (this feature)

```text
specs/002-foundational-corpus-sweeps/
├── spec.md              # requirements, user stories, success criteria
├── plan.md              # this file
├── research.md          # decisions D1–D25 with their sources
├── data-model.md        # formats of the corpus record
├── quickstart.md        # validation runs
├── units.md             # unit populations at fc549baa
├── checklists/
│   └── requirements.md  # spec quality checklist
├── plan.json            # ordered milestones, units and tasks
└── tasks.md             # generated task view with progress
```

### Source Code (repository root)

```text
corpus/                  # catalogues, mapping rows, manifest, ledger (tool data, D21)
LeanCategories/          # realizations at their mathematical owners; All.lean imports every module
scripts/                 # frontier, definition index, candidates, stub population, output check
tests/                   # scheduler regression tests (owner surface, FR-019)
FOUNDATIONAL_FRONTIER.md
FOUNDATIONAL_DEFINITIONS.tsv
```

**Structure Decision**: no new directory. Every realization goes to the owner that M4 selects;
every record change goes to the existing row of its unit.

## Complexity Tracking

No constitution violation needs justification.
