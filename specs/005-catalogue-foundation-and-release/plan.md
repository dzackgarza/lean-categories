# Implementation Plan: Classifier foundation, proof-carrying registry and catalogue release

> **Task numbers.** A task number of this feature that is not in [tasks.md](tasks.md) is a former task. [replaced-tasks.md](replaced-tasks.md) states which items of the category catalogue hold its content and in which scope they are done, or its successor. The order and the number of the tasks are those of [tasks.md](tasks.md) and not those of this document.

**Branch**: `005-catalogue-foundation-and-release` (work lands on `main`) | **Date**: 2026-11-25 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/005-catalogue-foundation-and-release/spec.md`

Revision of record: `a3a66fba`. Decisions D1–D17 are in [research.md](research.md); the schema
additions in [data-model.md](data-model.md); the validation runs in [quickstart.md](quickstart.md).
Paths are relative to `LeanCategories/`. `Reg/` is `Catalogue/Registry/`. `Sem/` is
`Catalogue/Semantics/`.

## Summary

The feature makes the registry's foundation mathematical and releases it. In task order: the
classifier, its reindexing universal property and the algebraic testbed; proof-carrying rows and
generic evaluation; typed constructors and families; operations and methods as checked functors;
the standard categorical vocabulary; the vertical slices; the export and the Foundation 0.1
release; the Lattice arithmetic 0.2 release; the certification of the complete catalogue; the
publication to Prove2Me.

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

## Phases and order

| Phase of tasks.md | Content | Requirements | Gate to leave |
| --- | --- | --- | --- |
| 1 | classifiers | FR-001–FR-006 | test modules green |
| 2 | proof-carrying registry | FR-007–FR-010 | every snapshot row evaluates with its witness |
| 3 | constructors and families | FR-011–FR-013 | test module green |
| 4 | operations and methods | FR-014, FR-015 | test module green |
| 5 | standard vocabulary | FR-016, FR-017 | test module green |
| 6 | vertical slices | FR-018 | slice module green |
| 7 | export and releases | FR-019–FR-021 | release tags reproduce |
| 8 | certification, publication, milestone | FR-022, FR-023 | coverage report complete; publication run |

The feature executes in the repository-wide definition-first Spec Kit order (constitution M11). Its tasks
name the 001 tasks whose rows they extend as inputs.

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

The prerequisites of the present tasks are in the `tasks.md` files; [declaration-dependencies.dot](../010-public-api-functorial-transport/declaration-dependencies.dot) shows the former plan. The constructors and actions of ordinary complexes supply the inputs of the stable comparison, and their release includes that comparison. All retained version reductions participate in the full adequacy conjunction without delaying the finite core. No task is complete from a conditional theorem with missing instances or from an ordinary homotopy-category comparison alone. Final publication uses the existing fresh RegistryConsumer with its actual compatible compiler/dependency tuple.

## Original full independent mathematical contributions

Tasks T373–T391 receive the full post-core independently chosen extension work from CAS FR-012/015/023/024/031/032, original T078–T082 and final T108. Their exact original sources, author-input separation, fixed whole-family obligations and future Lean check targets are in [the task section](tasks.md). The existing finite feature010 trials and149 category-version comparisons remain complete separate obligations.

CAS T178 first delivers and qualifies the entire applicable pre-extension V1 baseline B from the actual compatible tuple, T052/T053/T054 corpus/results and Notebook002 T006's installed17 assertions, at least four real-engine workflows across three mathematical areas and complete lifecycle. It owns any remaining required generic baseline reading/dispatch/retention/meaning work before freezing; no unnamed partially completed T003 or all149-release prerequisite is introduced. It does not claim the yet-unchosen independent E trials passed. Each of the tasks T373 to T390 begins only after this completed freeze. The units T693 to T717 and T902 to T936 do not wait for it: each is one new file over Mathlib and files of other units, with its statements given in [records/units](records/units/), and adds no row to the registry and no import to `LeanCategories/All.lean`; so the baseline does not change by them. Native090 consumes the paired fully proved/public mathematical API. Full formal T391 and complete native090 contributions then feed CAS T177's actual original trials, Notebook002 T007, and final CAS T055/T056 assessment. Producers never wait for their own assessment.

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
| Whole formal release and fresh RegistryConsumer | | All nine complete paired releases | T391 |

The actual fresh construction and generic-operation authors are distinct. The mathematics of the nine examples is fixed in the tasks, and the definitions and names of the parts over Mathlib are fixed in the records of the units. The authors of T373 to T390 fix the categories, functors, dependent signatures and whole-domain statements after B, before proof/native implementation. Definitions stay at the generating mathematical owners. The named FullExtensionTrials statement/proof modules import those owners and the existing exact typed registry, with ordinary checked Lean computation bodies and all object/map/continuation laws. They create no execution language, secondary operation registry or optional law field.

CAS's future tests/checked/FullExtensionAcceptance.lean owns the complete baseline/trial execution. Existing scripts/ci_kernel_candidate.py retains its real tuple/API/profile preparation role. Only the independently authorized additive/replacement delta E changes during a frozen trial; the released baseline and old consumer remain unchanged. All original positive/negative/ambiguity and subsequent-use requirements remain. Final T108 may reuse earlier trial evidence only with every relevant source/hypothesis and independence unchanged; an affected generic repair fails the old candidate and requires the original forward repair/refreeze/fresh-choice/rerun. This preserves both original trial delivery and final assessment without an unconditional duplicate case inventory.
