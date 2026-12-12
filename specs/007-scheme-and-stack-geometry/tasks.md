# Tasks: Scheme and stack geometry

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[quickstart.md](quickstart.md)

**Tests**: each task's check is the tier-1 elaboration of its modules and the theorems it names;
the milestone runs `just test`. Each task applies Contract O of feature 003.

Paths are relative to `LeanCategories/`.

## Format: `[ID] [P?] [Story] Description`

`[P]` marks a task whose drafting can run beside its neighbours; Lean checks run one at a time
(constitution E10). Inputs from other features are cited as "002 Tnnn".

## Execution order

Use the [repository-wide Spec Kit execution order](../002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
under constitution M11. The task IDs here are the implementation units and their checkboxes
own completion. The phase headings group related requirements, not a competing scheduler.
Do the exact prerequisites of the selected task first, in their owning features. Definitions
precede independent proof work, including across features. Immediate intake retains the feature’s source and review obligations (M9).

## Phase 1: Sources

- [ ] T001 Read through the live library (the `zotero` skill, `health()` first) the definitions
  of research D3, D4, D7 and D8: the Stacks Project definitions of a variety, an algebraic space,
  an algebraic stack and a Deligne–Mumford stack; Kollár–Mori §2.3; Kollár, *Singularities of the
  MMP*, §5; Kollár, *Families of Varieties of General Type*, the chapters on stable families;
  arXiv:2312.03638 §§5, 7. Record each item key, tag and locator in #38 or #39, and run the search
  of constitution M8 for every notion of FR-001–FR-014. A source that the library does not hold
  is added to it first (002 research D16).

## Phase 2: Schemes (US1, #38)

- [ ] T002 [US1] FR-001: register $\mathbf{Sch}_{/S}$ with base change and the morphism properties
  of FR-001 as Mathlib `MorphismProperty`s with their stability theorems. Files:
  `AlgebraicGeometry/Scheme/`, `Catalogue/Semantics/Algebra/Schemes.lean`. Inputs: T001, 001 T023
  (slices and Spec), 001 T046 ($\mathbf{Sch} \to \mathbf{Top}$).
  Check: a new `AlgebraicGeometry/Scheme/MorphismPropertyTests.lean`.
- [ ] T003 [US1] FR-002: varieties by D3, their dimension, and curves and surfaces as values of
  one family of proper varieties; compare `Schemes/Varieties.lean` and
  `AlgebraicGeometry/ClassicalVariety.lean` with D3 and keep one owner. Inputs: T002. Decision: D3.
  Check: $\mathbb P^1_k$ is a curve and $\mathbb P^2_k$ a surface; $\operatorname{Spec} k[x]/(x^2)$
  is not a variety.
- [ ] T004 [US1] FR-003: coherent sheaves, reflexive sheaves as the isomorphism locus of
  $F \to F^{\vee\vee}$ and reflexive powers. Files: `AlgebraicGeometry/Modules/`. Inputs: T002.
  Check: a new `AlgebraicGeometry/Modules/ReflexiveTests.lean`.
- [ ] T005 [US1] FR-003: Weil and Cartier divisors, $\mathbb Q$-divisors, the class group, the
  Picard group, the canonical and dualizing sheaves and the demi-normal data of D4, at the corpus
  owners. Files: `Schemes/Divisors.lean`, `Schemes/WeilDivisorClassGroupData.lean`. Inputs: T004,
  002 T029, 002 T030. Decision: D4. Check: $\operatorname{Cl}(\mathbb P^n_k) \cong \mathbb Z$.
- [ ] T006 [US1] FR-004: the blowup of a scheme along a closed subscheme with its universal
  property. Files: a new `AlgebraicGeometry/Blowup.lean`. Inputs: T002. Check: the blowup of
  $\mathbb A^2_k$ at the origin and its universal property.
- [ ] T007 [US1] FR-004: cyclic covers with their governing algebra and root datum, finite
  quotients with their action, minimal resolutions of rational double points with their
  minimality, and covers and families as arrow-category loci. Files: a new
  `AlgebraicGeometry/Covers.lean`, `AlgebraicGeometry/Blowup.lean`. Inputs: T005, T006. Check:
  the double cover of $\mathbb P^1_k$ branched at two points.

## Phase 3: Stacks (US2, #39)

- [ ] T008 [US2] FR-005: categories fibred in groupoids over $\mathbf{Sch}_{/S}$, descent data,
  prestacks and stacks for the fppf topology. Files: a new `AlgebraicGeometry/Stacks/Basic.lean`.
  Inputs: T002. Decision: D5. Check: the stack of quasi-coherent sheaves satisfies descent.
- [ ] T009 [US2] FR-006: algebraic spaces, algebraic and Deligne–Mumford stacks, representable
  morphisms, diagonals, atlases and the fully faithful chain of FR-006. Files: a new
  `AlgebraicGeometry/Stacks/Algebraic.lean`. Inputs: T008. Decision: D6. Check: a scheme is an
  algebraic space through the embedding; a coarse moduli space is not taken to be a variety.
- [ ] T010 [US2] FR-007: group objects and actions, torsors, $BG$ and $[X/G]$ with their stack
  conditions and the coarse orbit sheaf. Files: a new `AlgebraicGeometry/Stacks/Quotient.lean`.
  Inputs: T009. Check: $[\operatorname{Spec} k / G]$ is $BG$ for a finite group $G$.
  Acceptance also includes the geometric torsor transport and inverse comparisons, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T011 [US2] FR-008: moduli problems, fine moduli objects and coarse moduli spaces. Files: a
  new `AlgebraicGeometry/Stacks/Moduli.lean`. Inputs: T009. Check: the moduli problem of
  $G$-torsors is the stack $BG$, which has no fine moduli scheme for a nontrivial finite $G$.
- [ ] T012 [US2] FR-009: square-zero extensions, deformation groupoids, the cotangent complex and
  the two deformation problems of D9 through the transitivity triangle. Files: a new
  `AlgebraicGeometry/Deformation.lean`, `CategoryTheory/Deformation.lean`. Inputs: T002.
  Decision: D9. Check: the tangent space of $\operatorname{Spec} k[x]$ at the origin is $k$.

## Phase 4: Pairs and the KSBA stack (US3, #39, #9)

- [ ] T013 [US3] FR-010: log pairs, discrepancies on divisorial valuations, and the classes of
  D7. Files: a new `AlgebraicGeometry/Pairs/Singularities.lean`. Inputs: T005, T006. Decision: D7.
  Check: an $A_1$ surface singularity is canonical; a pair whose $K_X + \Delta$ is not
  $\mathbb Q$-Cartier is refused.
- [ ] T014 [US3] FR-011: stable pairs and stable families with Kollár's condition. Files: a new
  `AlgebraicGeometry/Pairs/Stable.lean`. Inputs: T013. Decision: D7. Check: a smooth curve of
  genus $2$ with $\Delta = 0$ is stable; $\mathbb P^1$ with $\Delta = 0$ is not.
- [ ] T015 [US3] FR-012: the KSBA moduli fibred category and its stack condition. Files: a new
  `AlgebraicGeometry/Pairs/KSBA.lean`. Inputs: T008, T014. Decisions: D2, D8. Check: tier 1 with
  the descent theorem.
- [ ] T016 [US3] FR-013: the Coble instance predicate. Files: `AlgebraicGeometry/Pairs/KSBA.lean`.
  Inputs: T015, T001. Decision: D8. Check: the invariants are those read from the source.

## Phase 5: Stable curves (US4, #39)

- [ ] T017 [P] [US4] FR-014: stable marked graphs, isomorphisms, contractions and the
  specialization poset. Files: a new `Combinatorics/StableGraph.lean`. Check: the four stable
  graphs of $\overline{\mathcal M}_{0,4}$ and their poset.
- [ ] T018 [US4] FR-014: the moduli fibred category $\overline{\mathcal M}_{g,n}$ of stable curves
  and its stack condition; the dual-graph map to the poset of T017. Files: a new
  `AlgebraicGeometry/Stacks/StableCurves.lean`. Inputs: T008, T017. Decision: D2. Check: tier 1.

## Phase 6: Registry and milestone

- [ ] T019 FR-015: registry rows for the categories of this feature with their structural
  functors; update the "Lean realization status" paragraphs of `FOUNDATIONS.md` Part VII that the
  feature changes. Files: `Catalogue/Semantics/Algebra/Schemes.lean`, a new
  `Catalogue/Semantics/Algebra/Stacks.lean`. Inputs: T002–T018. Check:
  `Catalogue/Registry/SnapshotTests.lean` lists the rows.
- [ ] T020 Milestone: every requirement holds, the success-criteria table is measured at the
  milestone revision, and `just test` passes. Performs no other work.

## Dependencies & Execution Order

- T001 first. T002 needs 001 T023 and 001 T046 and precedes Phases 2–5. T005 needs 002 T029 and
  002 T030. T008 before T009–T011, T015, T018.
- T013 needs T005, T006; T014 needs T013; T015 needs T008, T014; T016 needs T015.
- T019 after T002–T018; T020 last.

## Public API substeps for CAS-directed owner tasks

[Feature 010](../010-public-api-functorial-transport/spec.md) establishes the core
mechanism first. The [complete domain map](../010-public-api-functorial-transport/downstream-owners.md)
names which category versions consume the tasks below. For each named unchecked
task, the numbered substeps below are part of its full acceptance. Its original
checkbox owns its whole scope; the exact domain children below own their named releases. These substeps do not replace its earlier
requirements. Previously checked tasks referenced by the map remain unchanged:
they contribute only their actual published results, and do not discharge new
domain expansion owned by an unchecked task.

For each version, use its complete linked domain and public-signature request,
including later expansions. Independently establish the mathematics from this
repository, Mathlib and cited sources. A consumer request is not evidence of a
theorem. A separate formal implementer is assigned here and returns the exact
commit, declarations, checks and release pin. For cas-dsl-directed work these
later substeps follow cas-dsl T172; the exact finite prerequisite is instead
owned by feature 010 T001–T012.

Each decomposition ends with a checked export at the public mathematical owner.
Constructor inputs have public producers; object and arrow expressions use only
their declared source API; laws and comparisons hold on the full domain; positive
and separating cases use the actual public declarations. Constructor history,
packets, inherited layout and backend results provide no mathematical structure.

| Task | Substep 1: constructors and inputs | Substep 2: actual map action | Substep 3: laws and publication |
| --- | --- | --- | --- |
| T002 | Actual base-scheme structure arrows, ring maps, localization and affine presentation inputs. | Spec actions, base-change/pushout maps, fibre-product projections and universal factors. | Prove variance, commuting-triangle and universal equations, including nilpotent and selected-prime cases. |
| T003 | Actual scheme/property restrictions and dimension inputs. | The declared invariant and restriction maps. | Prove comparisons on the exact domain; reduction cannot silently replace the requested scheme. |
| T004 | Coherent module/sheaf presentations and actual base/stalk inputs. | Induced stalk/module maps and local-freeness/Fitting comparisons. | Prove the prescribed sheaf and module laws through public ring/module APIs. |

## Exact domain delivery children

Each of the following children has its own complete dependent mathematical
statement, receiving module and exact prerequisite edges. The [fixed API
obligations](../010-public-api-functorial-transport/api-obligations.md) enumerate
all619 original public rows and expand the actual types, equations, universal
properties, selected-model comparisons and admission conditions. The complete
version domains are preserved in [downstream-owners.md](../010-public-api-functorial-transport/downstream-owners.md).
The previous three check names are fixed finite products of every enumerated
Axx.values, Axx.actions and Axx.laws member; they no longer leave proposition
selection to an implementer. Bind the accepted mathematical statement pin and
these exact members before proof or executable implementation allocation.

Follow [the declaration dependency DOT](../010-public-api-functorial-transport/declaration-dependencies.dot).
Pinned existing declarations are usable mathematical inputs, not unfinished
whole-category releases. A new row's checked-body/admission publication is owned
by its exact action/release children, except the specifically shared complete
narrow producers in [declaration-producers.md](../010-public-api-functorial-transport/declaration-producers.md).
Historical cross-category mentions in the domain are source requirements, not
extra whole-version blocking edges. The listed exact declarations and task
edges replace the former implicit “co-develop” scheduling instruction. No
coordinator is required to discover missing intermediate ownership while executing.

Each literal Unit is one attributable commit. A constructor child includes all
laws needed to type its actual objects, homomorphisms and input values. Actions
include all laws needed to type their lawful functors/cones/mediators. The final
child retains every remaining comparison, universal property, negative admission
and complete publication requirement. Distinct prerequisite sets are allocated
as these separate units, so a narrow input can precede an unrelated later
algorithm without closing the whole version. All three children and every
cumulative per-port obligation remain necessary for full version completion.
Only an expressly required per-port extension widens a domain; a later carrier
class does not extend every earlier operation. Whole-source transport still
requires every called operation to be guaranteed on every admitted source input.

Every unit uses its exact authenticated task assignment under feature010
[Owner task dispatch](../010-public-api-functorial-transport/plan.md#owner-task-dispatch),
with the actual mathematical statement/proof workflow. The private unit check
is `just test-commit`; the complete-version outgoing-ref check is `just test-push`.
Focused Lean commands run through the admitted `just test-file` producer and
required independent kernel replay; no new runner, signature/body registry or
status ledger is introduced. New definitions update existing M9/M11 definition,
corpus and All.lean references. Exact typed public identities and checked Lean
bodies remain authoritative; no Name/type/provider heuristic or private native
constructor recipe supplies an operation.

### Unit 021: T021

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [036-schemes version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Schemes.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T021 Deliver every fixed public input/object/constructor result of `036-schemes@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Schemes.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 022: T022

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [036-schemes version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Schemes.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T021](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T022 Deliver every fixed action/map/mediator/component of `036-schemes@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Schemes.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 023: T023

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [036-schemes version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Schemes.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T022](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T023 Prove every fixed remaining law/comparison/admission and publish the whole `036-schemes@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Schemes.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T046; native `036-schemes` T001, T002, T003. Milestone requires T021, T022, T023 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 024: T024

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [036-schemes version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Schemes.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [007 T021](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T024 Deliver every fixed public input/object/constructor result of `036-schemes@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Schemes.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 025: T025

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [036-schemes version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Schemes.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T024](../007-scheme-and-stack-geometry/tasks.md); [007 T022](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T025 Deliver every fixed action/map/mediator/component of `036-schemes@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Schemes.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 026: T026

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [036-schemes version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#036-schemes-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Schemes.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T025](../007-scheme-and-stack-geometry/tasks.md); [007 T023](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T026 Prove every fixed remaining law/comparison/admission and publish the whole `036-schemes@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Schemes.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T113; native `036-schemes` T004, T005, T006. Milestone requires T024, T025, T026 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 027: T027

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [037-schemes-over-ring version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T027 Deliver every fixed public input/object/constructor result of `037-schemes-over-ring@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 028: T028

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [037-schemes-over-ring version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T027](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T028 Deliver every fixed action/map/mediator/component of `037-schemes-over-ring@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 029: T029

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [037-schemes-over-ring version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T028](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T029 Prove every fixed remaining law/comparison/admission and publish the whole `037-schemes-over-ring@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T047; native `037-schemes-over-ring` T001, T002, T003. Milestone requires T027, T028, T029 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 030: T030

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [037-schemes-over-ring version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [007 T027](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T030 Deliver every fixed public input/object/constructor result of `037-schemes-over-ring@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 031: T031

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [037-schemes-over-ring version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T030](../007-scheme-and-stack-geometry/tasks.md); [007 T028](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T031 Deliver every fixed action/map/mediator/component of `037-schemes-over-ring@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 032: T032

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Binding scope:** [037-schemes-over-ring version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#037-schemes-over-ring-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [007 T031](../007-scheme-and-stack-geometry/tasks.md); [007 T029](../007-scheme-and-stack-geometry/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T032 Prove every fixed remaining law/comparison/admission and publish the whole `037-schemes-over-ring@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T114; native `037-schemes-over-ring` T004, T005, T006. Milestone requires T030, T031, T032 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Parent completion and domain children

The named parent retains all its original requirements and depends on the
relevant mathematical output of these children before its full checkbox closes.
A child may finish first; that does not claim the broader parent is complete.
Previously checked parent evidence is reused only as recorded and gains no new
acceptance requirement or implied completion.

| Original unchecked parent | Exact domain deliveries contributing to its scope |
| --- | --- |
| T002 | [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T111, T112, T113](../009-algebraic-category-catalogue/tasks.md); [007 T021, T022, T023](../007-scheme-and-stack-geometry/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [007 T027, T028, T029](../007-scheme-and-stack-geometry/tasks.md); [007 T030, T031, T032](../007-scheme-and-stack-geometry/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
| T003 | [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [007 T021, T022, T023](../007-scheme-and-stack-geometry/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md) |
| T004 | [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
