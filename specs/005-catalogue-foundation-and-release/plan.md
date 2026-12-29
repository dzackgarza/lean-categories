# Implementation Plan: Classifier foundation, proof-carrying registry and catalogue release

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The [structured plan](plan.json) orders the tasks shown in [tasks.md](tasks.md).

**Branch**: `005-catalogue-foundation-and-release` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/005-catalogue-foundation-and-release/spec.md`

Revision of record: `a3a66fba`. Decisions D1–D17 are in [research.md](research.md); the schema
additions in [data-model.md](data-model.md); the validation runs in [quickstart.md](quickstart.md).
Paths are relative to `LeanCategories/`. `Reg/` is `Catalogue/Registry/`. `Sem/` is
`Catalogue/Semantics/`.

## Summary

A client can read a registered expression, check its meaning and use the same
operations on new mathematical objects. A separate Lean package demonstrates
the released interface at the agreed revision. The independent examples test
how the registry extends. The higher comparisons prove when it agrees with
the ordinary interpretation on the nerve.

## Technical Context

**Language/Version**: Lean 4, toolchain of `lean-toolchain`
**Primary Dependencies**: Mathlib (`rev = "master"`, locked in `lake-manifest.json`)
**Storage**: Lean source; registry rows through `normalized_registry`; release JSON and DOT
generated from `RegistrySnapshot`
**Testing**: Lean test modules (`Reg/*Tests.lean`, `Sem/*Tests.lean`, `CategoryTheory/OneCat/*Tests.lean`) with `example`, `#guard_msgs` and theorems; `just test` at the milestone
**Target Platform**: Linux, research image `ghcr.io/dzackgarza/sage:develop` (constitution E5)
**Project Type**: Lean library (formal mathematics and its registry)
**Performance Goals**: tier-1 loop of each task under 300 s (constitution E1, E4)
**Constraints**: one Lean process through the machine-wide admission mechanism (see E10); no `sorry`, no project axiom (M3)
**Scale/Scope**: 10 issues; 24 requirements; the tasks and their budgets are in [tasks.md](tasks.md)

## Constitution Check

| Article | Check for this feature | Status |
| --- | --- | --- |
| M1 | Every classifier, row, constructor, family, operation and method is mathematics of this repository | pass |
| M2 | Each statement is read from FOUNDATIONS or its cited source | Contract F |
| M3 | No `sorry`, no axiom; `just test` at the milestone | Contract F; T026 |
| M4 | Operations at their generating category; public composition along structural functors | FR-014, FR-015 |
| M5 | Total operations; numerals as universal images | FR-014 |
| M6 | Comparison cells are data; chosen structure never from existence | FR-003, FR-008, FR-015 |
| M7 | One field per meaning; the export comes from the registry | data-model.md; FR-010, FR-019 |
| M8 | Search before authoring, recorded in the issue | Contract F, step 2 |
| M9 | Consumer requests of the kernel are tasks of feature 001, not of this feature | Assumptions |
| M10 | Independent review of each change | Contract F, step 7 |
| M11 | Repository-wide definition-first Spec Kit order (002 tasks.md) | Execution order |
| M12, M13 | Records under LC-05, LC-11, LC-12; no artifact certifies itself | Contract F |
| E1–E10 | Tier-1 loop, logs and timing of feature 001 T001–T003; one Lean process | Checks |

Gate result: pass. No violation is justified in Complexity Tracking.

## Checks of this repository

The tiers, commands and preconditions are those of feature 001
([plan.md](../001-catalogue-inputs-for-the-cas/plan.md#checks-of-this-repository)): tier 1 is
`just loop <modules>`, the recipe of 001 T001, which comes first;
the full gate is `just test`.

## Current source state

Observed at `a3a66fba` by module listing and name search. Each task starts from the source at
its own revision (Contract F, step 3).

| Item | In the source | Missing |
| --- | --- | --- |
| classifier | `CategoryTheory/OneCat/Classifier.lean` (`Classifier` over `ObjCat`, `PropertyClassifier` with `full`, `faithful`) | ambient interface; repleteness; abbreviation form |
| reindexing | `CategoryTheory/OneCat/{Reindex,CategoricalPullback}.lean` (`reindex`, `ReindexIdIso`, `ReindexCompIso` as structures) | universal property, identity, composition and pasting as theorems; actual 2-cells |
| operation and extension classifiers | none found by name | `Op_n`, diagram-extension classifiers, matching hook |
| algebraic testbed | `Algebra/Concrete/Magmas.lean` (`UnitalMagmaWithInv`) | $E_1$ grounding; role equivalences; inverse classifier on monoids |
| registry rows | `Catalogue/{Syntax,Interpretation,Realization}.lean`, `Reg/{Entry,Semantic,Snapshot}.lean` | denotation witness per row; generic evaluator; `canonicalize`; total and leg in `ClassifierEntry` |
| constructors | `Catalogue/Constructors.lean`, `Sem/ConstructorRegistration.lean` | typed signatures with morphism actions and evaluators |
| families | `CategoryFamilyEntry`; `cat.modules_r`, `cat.modules_total`, `cat.modules_over_rings_ext` | left, right, bi-, graded modules, vector spaces, algebra and ring ideals |
| cardinality | `fun.sets.cardinality`, `meth.cardinality` | the core functor form and its restriction; index; transporters |
| vocabulary | `AdjunctionEntry` (`left`, `right`, `declaration`); `CategoryTheory/Adjunction/Mates.lean` | unit, counit, triangles in the row; localizations; free-algebra rows; monoid-algebra recognition |
| slices | `obj.bil_wform.root_lattice_a_discriminant`, `mor.sets.matrix_det`, `op.enumerated_sets.ranked.nth` | the slice test modules |
| export and release | `Integration/RegistryConsumer/`; `Reg/Snapshot.lean` | JSON and DOT generation; release tags |
| publication | `scripts/publish_prove2me.py`, `scripts/extract_cards.py`, `Tools/ReferenceGraph.lean` | the cards beyond the emitted ones; the published run |

## Unit contract

**Contract F (foundation task).** For each requirement of the task:

1. Read the FOUNDATIONS anchor that the requirement cites and the Mathlib owner that the issue's
   reuse comment names, at the task revision.
2. Run the search of constitution M8 (Mathlib, the formalization corpus, the broader ecosystem)
   and record it in the owning issue.
3. Record which parts are present at the task revision (by declaration) and which are not.
4. Write each missing part at its generating owner (M4), with actual data for every comparison
   (M6) and no new field for a meaning that a field holds (M7).
5. Add the test module that the task names, with a positive example and a separating example
   drawn from the issue or the source.
6. Check: tier 1 on the changed modules and the test module; new modules in
   `LeanCategories/All.lean`; when a declaration realizes a corpus unit, its mapping row with
   `[realized]` and the regenerated definition index and frontier in the same commit
   (constitution M11).
7. Review: an author who did not write the change compares it with the source (M10).

## Outcomes and input order

[plan.json](plan.json) records the prerequisites, estimates and acceptance
command for each outcome. [tasks.md](tasks.md) shows the tasks and evidence.
Compare each result with its requirements in [spec.md](spec.md) and its
declarations in [data-model.md](data-model.md).

| Milestones | Mathematical result or client capability |
| --- | --- |
| v0.2, v2.8, v2.9 | The classifier fibres and reindexing laws (FR-001–FR-006) support checked denotations (FR-007–FR-010). The client applies constructors, families and methods only at the declared types (FR-011–FR-015). |
| v2.25 | Units, counits and triangle identities determine the adjunctions. Check both adjoints of restriction of scalars and recognize stacks by the unit of stackification. |
| v2.700 | Free constructions and monoid algebras give functorial tensor, symmetric, exterior and divided powers. The ranks of the four squares separate them. Together with v2.25 this covers FR-016 and FR-017. |
| v2.701 | Covers, bases and coordinates map to augmented objects. The two worked examples recover intrinsic invariants from the registered operations in different presentations (FR-018). |
| v2.26, v2.27, v2.28, v2.49 | Apply predicates, finite folds and normalized divisibility, monomorphisms and slices, and the real order interface from a separate package. Each interface includes objects, actions and its laws. |
| v3.109 | Rebuild Foundation 0.1 from the tag, trace the exported identifiers and compare the coverage report against the catalogue (FR-019–FR-022). Include the numeral, constructor and chosen-data results of feature 001. |
| v3.700 | On Prove2Me a dependent theorem can import a published definition. T025 covers the entire path from preparing the environment to an idempotent public run (FR-023). |
| v3.110, v3.701–v3.708, v3.111 | Each independent example below has its own construction, laws and registered use. Together they give one theorem and an unchanged old client alongside a client exercising all nine new operations. |
| v4.700 | The Lattice arithmetic 0.2 consumer computes the discriminant group of A₂ from the installed tag. T023 packages the results of [feature 003](../003-arithmetic-lattice-foundations/plan.md) T009, T012 and T525 (research D13). |
| v5.498–v5.503 | Construct the higher model, homotopy fibres, interpretation and classifiers, then prove the selected comparisons for derived categories. |
| v5.504–v5.513, v5.700–v5.707 | Each comparison covers every version of a family of related operations. Test what is preserved, such as the selected enumeration of a countable set or a compatible group action on a module. |
| v5.514 | Apply compositional adequacy to all 149 versions and use the comparison for modules followed by sets in the separate client. |

### Application and proof conventions

The paths in the plan start at the repository root. Read the named sources,
reuse declarations from the pinned Mathlib and the library, and extend the
existing tests when part of the result already exists. A declaration shared
with [feature 012](../012-category-interfaces/spec.md) has a single owner.
Check each changed Lean file with `just test-file FILE`, then the staged work
with `just test-commit`. Run the acceptance command in the milestone.

In `CasCatalogue.CategoryVersionChecks`, put the propositions in
`Statements.lean`, the data in `Constructors.lean`, maps in `Actions.lean` and
laws and the consumer application in `Release.lean`. Publish each derived
operation through `normalized_computation_derivation`. For
`SelectedMonoArrows` check the input of the finite limits and images of sets
in [feature 001](../001-catalogue-inputs-for-the-cas/tasks.md).
In `SelectedRealOrderInputs`, `Isolates(p,a,b)` requires a nonzero rational
polynomial and rational a < b with exactly one real root in (a,b). It permits
multiple roots and roots at the endpoints.

The agent classes in [plan.json](plan.json) apply within the formalization
role. Changes to `Registry/Semantic.lean` and `Interpretation.lean` in v2.8
and v2.9 require the frontier class. The same holds for T022, T023, T025,
the higher model and the first comparison of each category. Assign the
independent trials to authors who have not worked on the registry.

## Project Structure

### Documentation (this feature)

```text
specs/005-catalogue-foundation-and-release/
├── spec.md
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── checklists/requirements.md
└── tasks.md
```

### Source Code (repository root)

```text
LeanCategories/
├── CategoryTheory/OneCat/   # classifier, reindexing, pullback, ambient interface
├── Catalogue/               # syntax, interpretation, registry, semantics
├── Algebra/Concrete/        # algebraic testbed
├── Tools/                   # export, reference graph
└── All.lean
Integration/RegistryConsumer/
scripts/                     # publish_prove2me.py, extract_cards.py, export
```

**Structure Decision**: the existing layout. The classifier interfaces stay in
`CategoryTheory/OneCat/`; registry schema in `Catalogue/Registry/`.

## Complexity Tracking

No constitution violation needs justification.


## Complete higher receiving implementation

Use the existing compatible Mathlib simplicial-set/quasi-category definitions and prove the missing concrete model, classifier, nerve, stable realization and compositional comparison facts in `LeanCategories/CategoryTheory/Higher/` and `Catalogue/Higher/`. The exact dependent obligations and source/reuse decision are [higher-obligations.md](higher-obligations.md); task T204–T209 implements them with the existing mathematical workflows and Lean check boundary. The incompatible InfinityCosmos package is source evidence, not an undeclared dependency. Keep the existing syntax, interpretation and registry as the single publication mechanism.

The prerequisites are in [plan.json](plan.json). [declaration-dependencies.dot](../010-public-api-functorial-transport/declaration-dependencies.dot) shows the former plan. The constructors and actions of ordinary complexes supply the inputs of the stable comparison, and their release includes that comparison. All retained version reductions participate in the full adequacy conjunction without delaying the finite core. No task is complete from a conditional theorem with missing instances or from an ordinary homotopy-category comparison alone. Final publication uses the existing fresh RegistryConsumer with its actual compatible compiler/dependency tuple.

## Original full independent mathematical contributions

Tasks T373–T391 receive the full post-core independently chosen extension work from CAS FR-012/015/023/024/031/032, original T078–T082 and final T108. Their exact original sources, author-input separation, fixed whole-family obligations and future Lean check targets are in [the task section](tasks.md). The finite trials of feature 010 and all 149 category-version comparisons retain their own acceptance criteria.

[CAS feature 003](https://github.com/dzackgarza/cas-dsl/issues/31) T178 first delivers and qualifies the entire applicable pre-extension V1 baseline B from the actual compatible tuple, T052/T053/T054 corpus/results and the 17 installed assertions of Notebook 002 T006, at least four real-engine workflows across three mathematical areas and complete lifecycle. It owns any remaining required generic baseline reading/dispatch/retention/meaning work before freezing; no unnamed partially completed T003 or 149-version prerequisite is introduced. It does not claim the yet-unchosen independent E trials passed. Each of the tasks T373 to T390 begins only after this completed freeze. The units T693 to T717 and T902 to T936 do not wait for it: each is one new file over Mathlib and files of other units, with its statements given in [records/units](records/units/), and adds no row to the registry and no import to `LeanCategories/All.lean`; so the baseline does not change by them. Native 090 consumes the paired fully proved/public mathematical API. Full formal T391 and complete native 090 contributions then feed CAS T177's actual original trials, Notebook 002 T007, and final CAS T055/T056 assessment. Producers never wait for their own assessment.

| Mathematical contribution | Units over Mathlib | Definitions and precise statement | Complete proof/public API |
| --- | --- | --- | --- |
| New constructions with all applicable old operations | T693, T694, T695, T902 to T906 | T373 | T374 |
| A new generic operation on existing objects | T696, T697, T698, T907 to T912 | T375 | T376 |
| Complete group-valued constructions | T699, T700, T701, T702, T913, T914, T915 | T377 | T378 |
| Classifiers and evidence-based refinements | T703, T704, T705, T916 to T919 | T379 | T380 |
| Competing routes and selected comparison data | T706, T707, T920 | T381 | T382 |
| Reindexing with its original variance and coherence | T716, T717, T921 to T925 | T383 | T384 |
| Independently supplied nonidentity presentations | T708, T709, T710, T926 to T930 | T385 | T386 |
| Dependent binders and admission | T711, T712, T713, T931, T932, T933 | T387 | T388 |
| Complete structured results and lift continuations | T714, T715, T934, T935, T936 | T389 | T390 |
| Joint theorem and fresh RegistryConsumer | | All nine complete paired releases | T391 and T616 |

The construction and generic-operation authors are distinct. The records in `records/units/` fix the permitted paths. Each unit imports only Mathlib and files of its directory. T391 adds `Release.lean` to `LeanCategories/All.lean`, which brings all nine directories into the library. The mathematics of the nine examples is fixed in the tasks, and the definitions and names of the parts over Mathlib are fixed in the records of the units. The authors of T373 to T390 fix the categories, functors, dependent signatures and whole-domain statements after B, before proof/native implementation. Definitions stay at the generating mathematical owners. The named FullExtensionTrials statement/proof modules import those owners and the existing exact typed registry, with ordinary checked Lean computation bodies and all object/map/continuation laws. They create no execution language, secondary operation registry or optional law field.

CAS's future tests/checked/FullExtensionAcceptance.lean owns the complete baseline/trial execution. Existing scripts/ci_kernel_candidate.py retains its real tuple/API/profile preparation role. Only the independently authorized additive/replacement delta E changes during a frozen trial; the released baseline and old consumer remain unchanged. All original positive/negative/ambiguity and subsequent-use requirements remain. Final T108 may reuse earlier trial evidence only with every relevant source/hypothesis and independence unchanged; an affected generic repair fails the old candidate and requires the original forward repair/refreeze/fresh-choice/rerun. This preserves both original trial delivery and final assessment without an unconditional duplicate case inventory.
