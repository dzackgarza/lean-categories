# Tasks: The algebraic categories of the catalogue

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[quickstart.md](quickstart.md)

**Tests**: required. Each task's acceptance is assertions in the named test module, through the
registered declarations (constitution E2). Each task applies Contract F of feature 005.

Paths are relative to `LeanCategories/`. `Sem/` is `Catalogue/Semantics/`.

## Format: `[ID] [P?] [Story] Description`

`[P]` marks a task whose drafting can run beside its neighbours; Lean checks run one at a time
(constitution E10). Inputs from other features are cited as "005 Tnnn".

## Execution order

Use the [repository-wide Spec Kit execution order](../002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
under constitution M11. The task IDs here are the implementation units and their checkboxes
own completion. The phase headings group related requirements, not a competing scheduler.
Do the exact prerequisites of the selected task first, in their owning features. Definitions
precede independent proof work, including across features. Each task records its search at its issue first (Contract F).

## Phase 1: Rings (US1, US2, #55, #102)

- [ ] T001 [US1] #55 FR-001: register integral domains, UFDs with a chosen normalization, PIDs and
  Euclidean domains with their structural functors, the category of elements of the underlying
  set of UFDs and the objects $\mathbb Z$, $\mathbb Z[x]$, $\mathbb Q[x]$, $\mathbb C[x]$. Files:
  a new `Sem/Algebra/DivisibilityTower.lean`, `Algebra/Euclidean.lean`. Decision: D2. Acceptance
  in a new `Sem/Algebra/DivisibilityTowerTests.lean`: $\mathbb Z$ reaches UFDs through the
  functors; $\mathbb Z[x]$ is a UFD and is refused as a PID by $(2, x)$.
- [ ] T002 [US2] #102 FR-004: the quotient $R/I$ as a constructor with its universal property and
  the round trip $I \mapsto \ker(R \to R/I)$; fractional ideals as $R$-submodules of
  $\operatorname{Frac}(R)$ with their product and invertibility. Files: `Algebra/{Ideals,FractionalIdeals}.lean`,
  `Sem/Modules/Operations.lean`. Acceptance in a new `Sem/Algebra/RingConstructionTests.lean`:
  $\mathbb Z/(2)$ has the universal property; $\tfrac12\mathbb Z$ is invertible with inverse
  $2\mathbb Z$.
- [ ] T003 [US2] #102 FR-004: localization of rings and modules with their universal properties,
  the $I$-adic completion functor and the regular-module section. Files: a new
  `Sem/Algebra/Localization.lean`, `Sem/Modules/CatalogueRegistration.lean`. Acceptance in
  `Sem/Algebra/RingConstructionTests.lean`: $\mathbb Z_{(p)}$ is the localization at $p$; $\mathbb Z$
  is an object of $\operatorname{Mod}(\mathbb Z)$ through the section.

## Phase 2: Modules (US5, #101)

- [ ] T004 [US5] #101 FR-002: certified free-plus-torsion modules over an integral domain with the
  forgetful functor and direct sums. Files: a new `Modules/FreeTorsionSplitting.lean`. Decision:
  D3. Acceptance in a new `Modules/FreeTorsionSplittingTests.lean`: $\mathbb Z^2 \oplus \mathbb Z/6$
  is certified; the ideal $(2, 1 + \sqrt{-5})$ of $\mathbb Z[\sqrt{-5}]$ has no certificate with
  $T = 0$.
- [ ] T005 [US5] #101 FR-003: the theorem of each operation of FR-003 with its hypotheses and
  output splitting. Files: `Modules/FreeTorsionSplitting.lean`. Inputs: T004. Acceptance in
  `Modules/FreeTorsionSplittingTests.lean`: over a PID kernels and cokernels of maps of finitely
  generated modules return splittings; over $\mathbb Z[\sqrt{-5}]$ a kernel without one is exhibited.

## Phase 3: Groups (US3, #103, #104, #106)

- [ ] T006 [US3] #103 FR-005: groups and abelian groups, $G$-sets with their permutation
  representations, presented groups with their comparison maps, and $\operatorname{Aut}_{\mathcal C}$
  through the generic construction of feature 001 FR-051. Files: `Algebra/GroupTheory.lean`, a new
  `Sem/Algebra/GroupActions.lean`. Inputs: 001 T086. Acceptance in a new
  `Sem/Algebra/GroupTests.lean`: the permutation representation of $\mathbf{Sym}(3)$ on
  $\{1, 2, 3\}$; $\langle a \mid a^n \rangle \cong \mathbb Z/n$.
  Acceptance also includes the equivariant action on orbits and fixed points, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T007 [US3] #103 FR-005: invariant factors of finite abelian groups as an invariant on the core
  with the chosen decomposition. Files: `Algebra/FiniteAbelian.lean`. Decision: D4. Acceptance in
  `Sem/Algebra/GroupTests.lean`: $\mathbb Z/4 \times \mathbb Z/6$ has invariant factors $(2, 12)$.
- [ ] T008 [US3] #104 FR-006: $G$-modules, invariants, coinvariants, their adjunctions and the
  saturation theorem. Files: a new `Modules/GroupModules.lean`. Decision: D5. Acceptance in a new
  `Modules/GroupModulesTests.lean`: the swap on $\mathbb Z^2$ has invariants the diagonal and
  coinvariants $\mathbb Z$.
  Acceptance also includes the invariant/coinvariant restriction and descent and their adjunctions, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T009 [US3] #106 FR-007: finitely generated groups, the subgroup constructions, the Schreier
  theorem and generating families as `choice` operations. Files: `Algebra/GroupGeneration.lean`,
  `Sem/Algebra/GroupActions.lean`. Inputs: 001 T037. Acceptance in `Sem/Algebra/GroupTests.lean`:
  the commutator subgroup of the free group on two letters is not finitely generated; an index-$2$
  subgroup of that free group is free of rank $3$.

## Phase 4: Complexes and algebras (US4, #107, #108)

- [ ] T010 [US4] #107 FR-008: register the category of chain complexes of $R$-modules, chain maps,
  homotopies, cones, shifts, truncations, tensor and Hom complexes, the homology functors and the
  long exact sequence at their FC05 owners. Files: `Homological/`, a new
  `Sem/Modules/Complexes.lean`. Decision: D6. Acceptance in a new `Sem/Modules/ComplexesTests.lean`:
  a differential with $d^2 \neq 0$ is refused; the sequence of $0 \to \mathbb Z \xrightarrow{2} \mathbb Z \to \mathbb Z/2 \to 0$.
  Acceptance also includes the signed tensor and actual cycle/boundary/class maps, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T011 [US4] #107 FR-008: register singular, group, sheaf and de Rham cohomology as composites
  through complexes and homology, at their corpus owners. Files: `Sem/Modules/Complexes.lean`.
  Inputs: T010. Acceptance in `Sem/Modules/ComplexesTests.lean`: each cohomology row is a composite
  that names the homology functor.
  Acceptance also includes the induced cohomology maps, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T012 [US4] #108 FR-009: graded and differential graded algebras, Lie algebras, Clifford and
  exterior algebras and the cohomology ring. Files: `Algebra/GradedAntiderivation.lean`, a new
  `Sem/Algebra/GradedAlgebras.lean`. Inputs: 005 T017. Decision: D7. Acceptance in a new
  `Sem/Algebra/GradedAlgebrasTests.lean`: the Clifford algebra of $x^2 + y^2$ over $\mathbb R$ has
  its universal property; a degree-zero differential is refused.
  Acceptance also includes the selected graded components and filtration-quotient maps, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).

## Phase 5: Registry and milestone

- [ ] T013 FR-010: every category of this feature has its registry row with its structural
  functors; update the FOUNDATIONS "Lean realization status" paragraphs that the feature changes.
  Inputs: T001–T012. Acceptance in `Catalogue/Registry/SnapshotTests.lean`: the rows are listed and
  reach `cat.sets`.
- [ ] T014 Milestone: every requirement holds, the success-criteria table is measured at the
  milestone revision, and `just test` passes. Performs no other work.

## Dependencies & Execution Order

- T001 first (001 T068 takes it at once). T004 before T005. T006 needs 001 T086; T009 needs
  001 T037; T012 needs 005 T017. T013 after T001–T012; T014 last.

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

### T001: Ring property domains

1. Expose ring/property constructors and chosen normalization where required, with public operations and inclusions.

2. Construct structural actions from actual ring homomorphisms and source hypotheses; properties do not propagate along arbitrary functors.

3. Prove refinement/comparison and separating non-PID/noncommutative cases; give requested finite-field and division-algebra presentations their actual declarations.

### T002: Ideal and quotient constructors

1. Expose ideal, generated-ideal, fractional-ideal and quotient constructors from ring/module maps and public generating-family operations.

2. Construct inclusion, projection, factorization, extension/contraction and induced quotient maps through universal APIs.

3. Prove kernel/quotient and universal comparisons, preserve ambient and relations, and distinguish a chosen family from its generated ideal.

### T003: Localization and scalar-dependent ring constructions

1. Expose the original ring map, denominator/multiplicative-set inputs, regular-module section and requested completed/presented rings.

2. Construct localization factors, coefficient maps and base-change/pushout maps from supplied maps and equations.

3. Prove universal/compatibility laws including zero divisors, nilpotent denominators and actual contracted primes; neither a fraction field nor a reduction silently replaces the ring.

### T004: Modules and selected presentations

1. Expose modules, finite generating covers, relation maps and actual selected free-plus-torsion data on their declared domain; preserve finitely presented integral torsion and mixed modules.

2. Construct direct sums, tensor/Hom/evaluation and ordinary subobject/quotient operations from public maps, with selected comparisons.

3. Prove presentation/domain comparisons; finite generation does not supply a basis, and PID decomposition is not asserted over arbitrary domains.

### T005: Closure and decomposition laws

1. State exact hypotheses for each output decomposition and rank/annihilator/Fitting-ideal observation.

2. Construct kernel, image, cokernel, coimage, torsion and torsion-free quotient maps and the specified Smith/decomposition comparisons.

3. Prove closure and universal/induced-map laws on requested integral or polynomial-coefficient domains, preserving counterexamples outside the hypotheses.

### T006: Groups, actions and abelianization

1. Expose groups, abelian groups, actions and selected presentations through public multiplication, inverse, homomorphism and generator interfaces.

2. Construct free/forgetful and abelianization maps, products/equalizers/pullbacks/coequalizers, permutation actions, orbit/fixed-point maps and torsor comparisons from generating operations.

3. Prove universal, equivariance, identity/composition and comparison laws including non-epi maps and point-dependent torsor identifications; transitivity alone is not a torsor criterion.

### T007: Abelian decompositions

1. Expose actual finite/finitely generated abelian-group domains and selected invariant-factor decompositions.

2. Construct comparison and induced maps for requested cyclic sums rather than replacing groups by invariant lists.

3. Prove inverse, direct-sum and invariant equations and export the full selected output; invariants alone are not isomorphisms.

### T008: Group modules

1. Expose the selected group action on the actual module, including torsion modules, with public group and linear-map APIs.

2. Construct invariant inclusions, coinvariant projections, restrictions/descents and the two adjunctions' units/counits.

3. Prove equivariance, relation compatibility, inverse-transpose and triangle equations; preserve the actual scalar module and action.

### T009: Subgroups, cosets and selected generation

1. Expose subgroups, selected generators, normal quotients and coset objects on their actual finite/free/supported domains.

2. Construct inclusions, preimages, kernels, projections, action maps and left/right/double-coset comparisons from supplied homomorphisms.

3. Prove factorization, normality, comparison and stated generation theorems without promising arbitrary finitely presented group algorithms.

### T010: Complexes and derived observations

1. Expose actual bounded complex, differential, chain-map and augmentation constructors, including nonfree finitely presented integral terms and relations.

2. Construct cycles, boundaries, class maps, cones, shifts, tensor/Hom complexes and induced homology maps through module APIs.

3. Prove differential/chain-map equations, signed tensor laws and required homological comparisons; Tor/Ext retain their actual models and induced maps.

### T011: Cohomology as a composition

1. Expose the source category and actual complex-valued construction of each requested cohomology.

2. Compose object and map actions with homology, retaining the selected model comparison.

3. Prove functor and comparison laws at exact hypotheses; a name or numerical observation does not supply the induced map.

### T012: Grading, filtration, parity and algebras

1. Expose components, filtration inclusions and algebra/module structure through public constructors, including nonsplit integral filtrations and torsion graded pieces.

2. Construct associated-graded quotient maps, graded tensor maps, super symmetries and requested tensor/exterior/symmetric/Clifford/algebra maps at their owners.

3. Prove grading, signed compatibility, filtration descent and universal laws including characteristic two; a compatible basis or split flag requires its actual hypothesis.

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

### Unit 015: T015

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [013-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Groups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A08. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T015 Deliver every fixed public input/object/constructor result of `013-groups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Groups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 016: T016

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [013-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Groups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T015](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T016 Deliver every fixed action/map/mediator/component of `013-groups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Groups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 017: T017

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [013-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Groups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T016](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T017 Prove every fixed remaining law/comparison/admission and publish the whole `013-groups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Groups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T020; native `013-groups` T001, T002, T003. Milestone requires T015, T016, T017 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 018: T018

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [013-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-1) and [fixed A01–A18 statements](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Groups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T015](../009-algebraic-category-catalogue/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A08. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T018 Deliver every fixed public input/object/constructor result of `013-groups@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Groups.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 019: T019

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [013-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-1) and [fixed A01–A18 statements](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Groups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T018](../009-algebraic-category-catalogue/tasks.md); [009 T016](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T019 Deliver every fixed action/map/mediator/component of `013-groups@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Groups.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 020: T020

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [013-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-1) and [fixed A01–A18 statements](../010-public-api-functorial-transport/api-obligations.md#013-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Groups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T019](../009-algebraic-category-catalogue/tasks.md); [009 T017](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T020 Prove every fixed remaining law/comparison/admission and publish the whole `013-groups@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Groups.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T106; native `013-groups` T004, T005, T006. Milestone requires T018, T019, T020 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 021: T021

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T021 Deliver every fixed public input/object/constructor result of `020-rings@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Rings.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 022: T022

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T021](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T022 Deliver every fixed action/map/mediator/component of `020-rings@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 023: T023

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T022](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T023 Prove every fixed remaining law/comparison/admission and publish the whole `020-rings@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T027; native `020-rings` T001, T002, T003. Milestone requires T021, T022, T023 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 024: T024

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-1) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T021](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T024 Deliver every fixed public input/object/constructor result of `020-rings@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Rings.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 025: T025

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-1) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T024](../009-algebraic-category-catalogue/tasks.md); [009 T022](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T025 Deliver every fixed action/map/mediator/component of `020-rings@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 026: T026

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-1) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T025](../009-algebraic-category-catalogue/tasks.md); [009 T023](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T026 Prove every fixed remaining law/comparison/admission and publish the whole `020-rings@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T043; native `020-rings` T004, T005, T006. Milestone requires T024, T025, T026 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 027: T027

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-2) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T024](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T027 Deliver every fixed public input/object/constructor result of `020-rings@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Rings.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 028: T028

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-2) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T027](../009-algebraic-category-catalogue/tasks.md); [009 T025](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T028 Deliver every fixed action/map/mediator/component of `020-rings@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 029: T029

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-2) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T028](../009-algebraic-category-catalogue/tasks.md); [009 T026](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T029 Prove every fixed remaining law/comparison/admission and publish the whole `020-rings@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T090; native `020-rings` T007, T008, T009. Milestone requires T027, T028, T029 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 030: T030

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-3) and [fixed A01–A17 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T027](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T030 Deliver every fixed public input/object/constructor result of `020-rings@3`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Rings.V3.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 031: T031

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-3) and [fixed A01–A17 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T030](../009-algebraic-category-catalogue/tasks.md); [009 T028](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T031 Deliver every fixed action/map/mediator/component of `020-rings@3`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V3.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 032: T032

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [020-rings version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-3) and [fixed A01–A17 statements](../010-public-api-functorial-transport/api-obligations.md#020-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Rings.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T031](../009-algebraic-category-catalogue/tasks.md); [009 T029](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T032 Prove every fixed remaining law/comparison/admission and publish the whole `020-rings@3` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Rings.V3.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T050; native `020-rings` T010, T011, T012. Milestone requires T030, T031, T032 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 033: T033

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T033 Deliver every fixed public input/object/constructor result of `022-commutative-rings@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 034: T034

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T033](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T034 Deliver every fixed action/map/mediator/component of `022-commutative-rings@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 035: T035

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T034](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T035 Prove every fixed remaining law/comparison/admission and publish the whole `022-commutative-rings@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T029; native `022-commutative-rings` T001, T002, T003. Milestone requires T033, T034, T035 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 036: T036

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T033](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T036 Deliver every fixed public input/object/constructor result of `022-commutative-rings@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 037: T037

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T036](../009-algebraic-category-catalogue/tasks.md); [009 T034](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T037 Deliver every fixed action/map/mediator/component of `022-commutative-rings@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 038: T038

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T037](../009-algebraic-category-catalogue/tasks.md); [009 T035](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T038 Prove every fixed remaining law/comparison/admission and publish the whole `022-commutative-rings@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T044; native `022-commutative-rings` T004, T005, T006. Milestone requires T036, T037, T038 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 039: T039

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-2) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T036](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T039 Deliver every fixed public input/object/constructor result of `022-commutative-rings@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 040: T040

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-2) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T039](../009-algebraic-category-catalogue/tasks.md); [009 T037](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T040 Deliver every fixed action/map/mediator/component of `022-commutative-rings@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 041: T041

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-2) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T040](../009-algebraic-category-catalogue/tasks.md); [009 T038](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T041 Prove every fixed remaining law/comparison/admission and publish the whole `022-commutative-rings@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T077; native `022-commutative-rings` T007, T008, T009. Milestone requires T039, T040, T041 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 042: T042

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-3) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T039](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T042 Deliver every fixed public input/object/constructor result of `022-commutative-rings@3`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 043: T043

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-3) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T042](../009-algebraic-category-catalogue/tasks.md); [009 T040](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T043 Deliver every fixed action/map/mediator/component of `022-commutative-rings@3`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 044: T044

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [022-commutative-rings version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-3) and [fixed A01–A15 statements](../010-public-api-functorial-transport/api-obligations.md#022-commutative-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T043](../009-algebraic-category-catalogue/tasks.md); [009 T041](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T044 Prove every fixed remaining law/comparison/admission and publish the whole `022-commutative-rings@3` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T116; native `022-commutative-rings` T010, T011, T012. Milestone requires T042, T043, T044 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 045: T045

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T045 Deliver every fixed public input/object/constructor result of `023-fields@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Fields.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 046: T046

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T045](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T046 Deliver every fixed action/map/mediator/component of `023-fields@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Fields.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 047: T047

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T046](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T047 Prove every fixed remaining law/comparison/admission and publish the whole `023-fields@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Fields.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T030; native `023-fields` T001, T002, T003. Milestone requires T045, T046, T047 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 048: T048

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T045](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T048 Deliver every fixed public input/object/constructor result of `023-fields@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Fields.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 049: T049

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T048](../009-algebraic-category-catalogue/tasks.md); [009 T046](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T049 Deliver every fixed action/map/mediator/component of `023-fields@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Fields.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 050: T050

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T049](../009-algebraic-category-catalogue/tasks.md); [009 T047](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T050 Prove every fixed remaining law/comparison/admission and publish the whole `023-fields@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Fields.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T071; native `023-fields` T004, T005, T006. Milestone requires T048, T049, T050 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 051: T051

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-2) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T048](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T051 Deliver every fixed public input/object/constructor result of `023-fields@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Fields.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 052: T052

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-2) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T051](../009-algebraic-category-catalogue/tasks.md); [009 T049](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T052 Deliver every fixed action/map/mediator/component of `023-fields@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Fields.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 053: T053

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [023-fields version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-2) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#023-fields-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Fields.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T052](../009-algebraic-category-catalogue/tasks.md); [009 T050](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T053 Prove every fixed remaining law/comparison/admission and publish the whole `023-fields@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Fields.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T083; native `023-fields` T007, T008, T009. Milestone requires T051, T052, T053 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 054: T054

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [024-core-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T054 Deliver every fixed public input/object/constructor result of `024-core-groups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreGroups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 055: T055

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [024-core-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T054](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T055 Deliver every fixed action/map/mediator/component of `024-core-groups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreGroups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 056: T056

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [024-core-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T055](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T056 Prove every fixed remaining law/comparison/admission and publish the whole `024-core-groups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreGroups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T031; native `024-core-groups` T001, T002, T003. Milestone requires T054, T055, T056 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 057: T057

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [024-core-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T054](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T057 Deliver every fixed public input/object/constructor result of `024-core-groups@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreGroups.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 058: T058

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [024-core-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T057](../009-algebraic-category-catalogue/tasks.md); [009 T055](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T058 Deliver every fixed action/map/mediator/component of `024-core-groups@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreGroups.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 059: T059

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [024-core-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#024-core-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T058](../009-algebraic-category-catalogue/tasks.md); [009 T056](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T059 Prove every fixed remaining law/comparison/admission and publish the whole `024-core-groups@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreGroups.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T107; native `024-core-groups` T004, T005, T006. Milestone requires T057, T058, T059 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 060: T060

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0) and [fixed A01–A19 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A06,A07,A08. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T060 Deliver every fixed public input/object/constructor result of `025-modules-r@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulesR.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 061: T061

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0) and [fixed A01–A19 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T060](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T061 Deliver every fixed action/map/mediator/component of `025-modules-r@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesR.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 062: T062

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0) and [fixed A01–A19 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T061](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T062 Prove every fixed remaining law/comparison/admission and publish the whole `025-modules-r@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesR.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T033; native `025-modules-r` T001, T002, T003. Milestone requires T060, T061, T062 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 063: T063

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-1) and [fixed A01–A27 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T060](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A06,A07,A08; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A22. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T063 Deliver every fixed public input/object/constructor result of `025-modules-r@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulesR.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 064: T064

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-1) and [fixed A01–A27 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T063](../009-algebraic-category-catalogue/tasks.md); [009 T061](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T064 Deliver every fixed action/map/mediator/component of `025-modules-r@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesR.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 065: T065

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-1) and [fixed A01–A27 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T064](../009-algebraic-category-catalogue/tasks.md); [009 T062](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T065 Prove every fixed remaining law/comparison/admission and publish the whole `025-modules-r@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesR.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T087; native `025-modules-r` T004, T005, T006. Milestone requires T063, T064, T065 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 066: T066

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-2) and [fixed A01–A29 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T063](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A06,A07,A08; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A22. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T066 Deliver every fixed public input/object/constructor result of `025-modules-r@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulesR.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 067: T067

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-2) and [fixed A01–A29 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T066](../009-algebraic-category-catalogue/tasks.md); [009 T064](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T067 Deliver every fixed action/map/mediator/component of `025-modules-r@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesR.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 068: T068

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [025-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-2) and [fixed A01–A29 statements](../010-public-api-functorial-transport/api-obligations.md#025-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T067](../009-algebraic-category-catalogue/tasks.md); [009 T065](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T068 Prove every fixed remaining law/comparison/admission and publish the whole `025-modules-r@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesR.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T117; native `025-modules-r` T007, T008, T009. Milestone requires T066, T067, T068 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 069: T069

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [026-modules-total version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T069 Deliver every fixed public input/object/constructor result of `026-modules-total@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 070: T070

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [026-modules-total version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T069](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T070 Deliver every fixed action/map/mediator/component of `026-modules-total@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 071: T071

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [026-modules-total version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T070](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T071 Prove every fixed remaining law/comparison/admission and publish the whole `026-modules-total@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T034; native `026-modules-total` T001, T002, T003. Milestone requires T069, T070, T071 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 072: T072

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [026-modules-total version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T069](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T072 Deliver every fixed public input/object/constructor result of `026-modules-total@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 073: T073

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [026-modules-total version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T072](../009-algebraic-category-catalogue/tasks.md); [009 T070](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T073 Deliver every fixed action/map/mediator/component of `026-modules-total@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 074: T074

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [026-modules-total version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#026-modules-total-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T073](../009-algebraic-category-catalogue/tasks.md); [009 T071](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T074 Prove every fixed remaining law/comparison/admission and publish the whole `026-modules-total@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T118; native `026-modules-total` T004, T005, T006. Milestone requires T072, T073, T074 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 075: T075

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A02,A03,A04,A05,A06,A07,A08,A09. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T075 Deliver every fixed public input/object/constructor result of `027-arrows-modules-r@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 076: T076

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T075](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T076 Deliver every fixed action/map/mediator/component of `027-arrows-modules-r@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 077: T077

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T076](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T077 Prove every fixed remaining law/comparison/admission and publish the whole `027-arrows-modules-r@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T035; native `027-arrows-modules-r` T001, T002, T003. Milestone requires T075, T076, T077 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 078: T078

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-1) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T075](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A02,A03,A04,A05,A06,A07,A08,A09. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T078 Deliver every fixed public input/object/constructor result of `027-arrows-modules-r@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 079: T079

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-1) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T078](../009-algebraic-category-catalogue/tasks.md); [009 T076](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T079 Deliver every fixed action/map/mediator/component of `027-arrows-modules-r@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 080: T080

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-1) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T079](../009-algebraic-category-catalogue/tasks.md); [009 T077](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T080 Prove every fixed remaining law/comparison/admission and publish the whole `027-arrows-modules-r@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T073; native `027-arrows-modules-r` T004, T005, T006. Milestone requires T078, T079, T080 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 081: T081

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-2) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T078](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A02,A03,A04,A05,A06,A07,A08,A09. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T081 Deliver every fixed public input/object/constructor result of `027-arrows-modules-r@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 082: T082

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-2) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T081](../009-algebraic-category-catalogue/tasks.md); [009 T079](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T082 Deliver every fixed action/map/mediator/component of `027-arrows-modules-r@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 083: T083

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [027-arrows-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-2) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#027-arrows-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T082](../009-algebraic-category-catalogue/tasks.md); [009 T080](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T083 Prove every fixed remaining law/comparison/admission and publish the whole `027-arrows-modules-r@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T119; native `027-arrows-modules-r` T007, T008, T009. Milestone requires T081, T082, T083 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 084: T084

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04,A05. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T084 Deliver every fixed public input/object/constructor result of `028-subobjects-modules-r@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 085: T085

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T084](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T085 Deliver every fixed action/map/mediator/component of `028-subobjects-modules-r@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 086: T086

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T085](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T086 Prove every fixed remaining law/comparison/admission and publish the whole `028-subobjects-modules-r@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T036; native `028-subobjects-modules-r` T001, T002, T003. Milestone requires T084, T085, T086 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 087: T087

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T084](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04,A05. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T087 Deliver every fixed public input/object/constructor result of `028-subobjects-modules-r@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 088: T088

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T087](../009-algebraic-category-catalogue/tasks.md); [009 T085](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T088 Deliver every fixed action/map/mediator/component of `028-subobjects-modules-r@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 089: T089

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T088](../009-algebraic-category-catalogue/tasks.md); [009 T086](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T089 Prove every fixed remaining law/comparison/admission and publish the whole `028-subobjects-modules-r@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T093; native `028-subobjects-modules-r` T004, T005, T006. Milestone requires T087, T088, T089 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 090: T090

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-2) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T087](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A01,A02,A03,A04,A05. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T090 Deliver every fixed public input/object/constructor result of `028-subobjects-modules-r@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 091: T091

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-2) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T090](../009-algebraic-category-catalogue/tasks.md); [009 T088](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T091 Deliver every fixed action/map/mediator/component of `028-subobjects-modules-r@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 092: T092

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [028-subobjects-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-2) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#028-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T091](../009-algebraic-category-catalogue/tasks.md); [009 T089](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T092 Prove every fixed remaining law/comparison/admission and publish the whole `028-subobjects-modules-r@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T120; native `028-subobjects-modules-r` T007, T008, T009. Milestone requires T090, T091, T092 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 093: T093

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [029-core-subobjects-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T179](../009-algebraic-category-catalogue/tasks.md) for A01,A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T093 Deliver every fixed public input/object/constructor result of `029-core-subobjects-modules-r@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 094: T094

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [029-core-subobjects-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T093](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T094 Deliver every fixed action/map/mediator/component of `029-core-subobjects-modules-r@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 095: T095

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [029-core-subobjects-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T094](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T095 Prove every fixed remaining law/comparison/admission and publish the whole `029-core-subobjects-modules-r@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T037; native `029-core-subobjects-modules-r` T001, T002, T003. Milestone requires T093, T094, T095 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 096: T096

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [029-core-subobjects-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T093](../009-algebraic-category-catalogue/tasks.md); [009 T179](../009-algebraic-category-catalogue/tasks.md) for A01,A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T096 Deliver every fixed public input/object/constructor result of `029-core-subobjects-modules-r@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 097: T097

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [029-core-subobjects-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T096](../009-algebraic-category-catalogue/tasks.md); [009 T094](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T097 Deliver every fixed action/map/mediator/component of `029-core-subobjects-modules-r@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 098: T098

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [029-core-subobjects-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-1) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#029-core-subobjects-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T097](../009-algebraic-category-catalogue/tasks.md); [009 T095](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T098 Prove every fixed remaining law/comparison/admission and publish the whole `029-core-subobjects-modules-r@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T080; native `029-core-subobjects-modules-r` T004, T005, T006. Milestone requires T096, T097, T098 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 099: T099

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T099 Deliver every fixed public input/object/constructor result of `030-core-modules-r@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 100: T100

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T099](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T100 Deliver every fixed action/map/mediator/component of `030-core-modules-r@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 101: T101

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T100](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T101 Prove every fixed remaining law/comparison/admission and publish the whole `030-core-modules-r@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T038; native `030-core-modules-r` T001, T002, T003. Milestone requires T099, T100, T101 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 102: T102

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T099](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T102 Deliver every fixed public input/object/constructor result of `030-core-modules-r@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 103: T103

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T102](../009-algebraic-category-catalogue/tasks.md); [009 T100](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T103 Deliver every fixed action/map/mediator/component of `030-core-modules-r@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 104: T104

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-1) and [fixed A01–A10 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T103](../009-algebraic-category-catalogue/tasks.md); [009 T101](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T104 Prove every fixed remaining law/comparison/admission and publish the whole `030-core-modules-r@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T078; native `030-core-modules-r` T004, T005, T006. Milestone requires T102, T103, T104 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 105: T105

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-2) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T102](../009-algebraic-category-catalogue/tasks.md); [009 T176](../009-algebraic-category-catalogue/tasks.md) for A01; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T105 Deliver every fixed public input/object/constructor result of `030-core-modules-r@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 106: T106

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-2) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T105](../009-algebraic-category-catalogue/tasks.md); [009 T103](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T106 Deliver every fixed action/map/mediator/component of `030-core-modules-r@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 107: T107

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [030-core-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-2) and [fixed A01–A12 statements](../010-public-api-functorial-transport/api-obligations.md#030-core-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T106](../009-algebraic-category-catalogue/tasks.md); [009 T104](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T107 Prove every fixed remaining law/comparison/admission and publish the whole `030-core-modules-r@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T121; native `030-core-modules-r` T007, T008, T009. Milestone requires T105, T106, T107 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 108: T108

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [035-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Algebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T108 Deliver every fixed public input/object/constructor result of `035-algebras@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Algebras.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 109: T109

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [035-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Algebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T108](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T109 Deliver every fixed action/map/mediator/component of `035-algebras@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Algebras.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 110: T110

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [035-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Algebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T109](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T110 Prove every fixed remaining law/comparison/admission and publish the whole `035-algebras@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Algebras.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T045; native `035-algebras` T001, T002, T003. Milestone requires T108, T109, T110 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 111: T111

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [035-algebras version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Algebras.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T108](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T111 Deliver every fixed public input/object/constructor result of `035-algebras@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Algebras.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 112: T112

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [035-algebras version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Algebras.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T111](../009-algebraic-category-catalogue/tasks.md); [009 T109](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T112 Deliver every fixed action/map/mediator/component of `035-algebras@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Algebras.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 113: T113

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [035-algebras version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#035-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Algebras.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T112](../009-algebraic-category-catalogue/tasks.md); [009 T110](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T113 Prove every fixed remaining law/comparison/admission and publish the whole `035-algebras@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Algebras.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T112; native `035-algebras` T004, T005, T006. Milestone requires T111, T112, T113 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 114: T114

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [039-arrows-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T114 Deliver every fixed public input/object/constructor result of `039-arrows-groups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 115: T115

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [039-arrows-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T114](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T115 Deliver every fixed action/map/mediator/component of `039-arrows-groups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 116: T116

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [039-arrows-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T115](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T116 Prove every fixed remaining law/comparison/admission and publish the whole `039-arrows-groups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T067; native `039-arrows-groups` T001, T002, T003. Milestone requires T114, T115, T116 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 117: T117

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [039-arrows-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T114](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T117 Deliver every fixed public input/object/constructor result of `039-arrows-groups@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 118: T118

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [039-arrows-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T117](../009-algebraic-category-catalogue/tasks.md); [009 T115](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T118 Deliver every fixed action/map/mediator/component of `039-arrows-groups@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 119: T119

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [039-arrows-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#039-arrows-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T118](../009-algebraic-category-catalogue/tasks.md); [009 T116](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T119 Prove every fixed remaining law/comparison/admission and publish the whole `039-arrows-groups@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T124; native `039-arrows-groups` T004, T005, T006. Milestone requires T117, T118, T119 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 120: T120

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [040-subobjects-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T120 Deliver every fixed public input/object/constructor result of `040-subobjects-groups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 121: T121

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [040-subobjects-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T120](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T121 Deliver every fixed action/map/mediator/component of `040-subobjects-groups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 122: T122

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [040-subobjects-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T121](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T122 Prove every fixed remaining law/comparison/admission and publish the whole `040-subobjects-groups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T068; native `040-subobjects-groups` T001, T002, T003. Milestone requires T120, T121, T122 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 123: T123

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [040-subobjects-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-1) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T120](../009-algebraic-category-catalogue/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T123 Deliver every fixed public input/object/constructor result of `040-subobjects-groups@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 124: T124

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [040-subobjects-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-1) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T123](../009-algebraic-category-catalogue/tasks.md); [009 T121](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T124 Deliver every fixed action/map/mediator/component of `040-subobjects-groups@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 125: T125

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [040-subobjects-groups version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-1) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#040-subobjects-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T124](../009-algebraic-category-catalogue/tasks.md); [009 T122](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T125 Prove every fixed remaining law/comparison/admission and publish the whole `040-subobjects-groups@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T108; native `040-subobjects-groups` T004, T005, T006. Milestone requires T123, T124, T125 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 126: T126

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [047-ideals-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IdealsR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T203](../005-catalogue-foundation-and-release/tasks.md) for A06,A07. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T126 Deliver every fixed public input/object/constructor result of `047-ideals-r@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.IdealsR.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 127: T127

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [047-ideals-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IdealsR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T126](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T127 Deliver every fixed action/map/mediator/component of `047-ideals-r@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.IdealsR.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 128: T128

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [047-ideals-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0) and [fixed A01–A13 statements](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IdealsR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T127](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T128 Prove every fixed remaining law/comparison/admission and publish the whole `047-ideals-r@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.IdealsR.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T063; native `047-ideals-r` T001, T002, T003. Milestone requires T126, T127, T128 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 129: T129

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [047-ideals-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-1) and [fixed A01–A18 statements](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IdealsR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T126](../009-algebraic-category-catalogue/tasks.md); [005 T203](../005-catalogue-foundation-and-release/tasks.md) for A06,A07. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T129 Deliver every fixed public input/object/constructor result of `047-ideals-r@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.IdealsR.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 130: T130

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [047-ideals-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-1) and [fixed A01–A18 statements](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IdealsR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T129](../009-algebraic-category-catalogue/tasks.md); [009 T127](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T130 Deliver every fixed action/map/mediator/component of `047-ideals-r@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.IdealsR.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 131: T131

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [047-ideals-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-1) and [fixed A01–A18 statements](../010-public-api-functorial-transport/api-obligations.md#047-ideals-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.IdealsR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T130](../009-algebraic-category-catalogue/tasks.md); [009 T128](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T131 Prove every fixed remaining law/comparison/admission and publish the whole `047-ideals-r@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.IdealsR.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T109; native `047-ideals-r` T004, T005, T006. Milestone requires T129, T130, T131 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 132: T132

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T132 Deliver every fixed public input/object/constructor result of `048-quotients-modules-r@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 133: T133

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T132](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T133 Deliver every fixed action/map/mediator/component of `048-quotients-modules-r@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 134: T134

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T133](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T134 Prove every fixed remaining law/comparison/admission and publish the whole `048-quotients-modules-r@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T064; native `048-quotients-modules-r` T001, T002, T003. Milestone requires T132, T133, T134 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 135: T135

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T132](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T135 Deliver every fixed public input/object/constructor result of `048-quotients-modules-r@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 136: T136

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T135](../009-algebraic-category-catalogue/tasks.md); [009 T133](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T136 Deliver every fixed action/map/mediator/component of `048-quotients-modules-r@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 137: T137

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T136](../009-algebraic-category-catalogue/tasks.md); [009 T134](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T137 Prove every fixed remaining law/comparison/admission and publish the whole `048-quotients-modules-r@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T089; native `048-quotients-modules-r` T004, T005, T006. Milestone requires T135, T136, T137 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 138: T138

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-2) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [009 T135](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T138 Deliver every fixed public input/object/constructor result of `048-quotients-modules-r@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 139: T139

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-2) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T138](../009-algebraic-category-catalogue/tasks.md); [009 T136](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T139 Deliver every fixed action/map/mediator/component of `048-quotients-modules-r@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 140: T140

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [048-quotients-modules-r version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-2) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#048-quotients-modules-r-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T139](../009-algebraic-category-catalogue/tasks.md); [009 T137](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T140 Prove every fixed remaining law/comparison/admission and publish the whole `048-quotients-modules-r@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T125; native `048-quotients-modules-r` T007, T008, T009. Milestone requires T138, T139, T140 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 141: T141

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [074-group-actions-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#074-group-actions-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T141 Deliver every fixed public input/object/constructor result of `074-group-actions-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 142: T142

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [074-group-actions-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#074-group-actions-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T141](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T142 Deliver every fixed action/map/mediator/component of `074-group-actions-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 143: T143

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [074-group-actions-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#074-group-actions-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#074-group-actions-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T142](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T143 Prove every fixed remaining law/comparison/admission and publish the whole `074-group-actions-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T142; native `074-group-actions-sets` T001, T002, T003. Milestone requires T141, T142, T143 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 144: T144

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [075-associative-unital-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#075-associative-unital-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T144 Deliver every fixed public input/object/constructor result of `075-associative-unital-algebras@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 145: T145

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [075-associative-unital-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#075-associative-unital-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T144](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T145 Deliver every fixed action/map/mediator/component of `075-associative-unital-algebras@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 146: T146

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [075-associative-unital-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#075-associative-unital-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#075-associative-unital-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T145](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T146 Prove every fixed remaining law/comparison/admission and publish the whole `075-associative-unital-algebras@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T143; native `075-associative-unital-algebras` T001, T002, T003. Milestone requires T144, T145, T146 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 147: T147

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [076-bialgebras-and-hopf-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#076-bialgebras-and-hopf-algebras-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T147 Deliver every fixed public input/object/constructor result of `076-bialgebras-and-hopf-algebras@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 148: T148

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [076-bialgebras-and-hopf-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#076-bialgebras-and-hopf-algebras-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T147](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T148 Deliver every fixed action/map/mediator/component of `076-bialgebras-and-hopf-algebras@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 149: T149

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [076-bialgebras-and-hopf-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#076-bialgebras-and-hopf-algebras-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#076-bialgebras-and-hopf-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T148](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T149 Prove every fixed remaining law/comparison/admission and publish the whole `076-bialgebras-and-hopf-algebras@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T144; native `076-bialgebras-and-hopf-algebras` T001, T002, T003. Milestone requires T147, T148, T149 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 150: T150

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [078-graded-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#078-graded-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GradedModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T150 Deliver every fixed public input/object/constructor result of `078-graded-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.GradedModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 151: T151

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [078-graded-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#078-graded-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GradedModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T150](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T151 Deliver every fixed action/map/mediator/component of `078-graded-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.GradedModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 152: T152

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [078-graded-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#078-graded-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#078-graded-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GradedModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T151](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T152 Prove every fixed remaining law/comparison/admission and publish the whole `078-graded-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.GradedModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T146; native `078-graded-modules` T001, T002, T003. Milestone requires T150, T151, T152 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 153: T153

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [079-filtered-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#079-filtered-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FilteredModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T153 Deliver every fixed public input/object/constructor result of `079-filtered-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FilteredModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 154: T154

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [079-filtered-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#079-filtered-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FilteredModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T153](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T154 Deliver every fixed action/map/mediator/component of `079-filtered-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FilteredModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 155: T155

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [079-filtered-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#079-filtered-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#079-filtered-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FilteredModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T154](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T155 Prove every fixed remaining law/comparison/admission and publish the whole `079-filtered-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FilteredModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T147; native `079-filtered-modules` T001, T002, T003. Milestone requires T153, T154, T155 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 156: T156

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [080-super-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#080-super-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SuperModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T156 Deliver every fixed public input/object/constructor result of `080-super-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SuperModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 157: T157

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [080-super-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#080-super-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SuperModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T156](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T157 Deliver every fixed action/map/mediator/component of `080-super-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SuperModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 158: T158

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [080-super-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#080-super-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#080-super-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SuperModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T157](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T158 Prove every fixed remaining law/comparison/admission and publish the whole `080-super-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SuperModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T148; native `080-super-modules` T001, T002, T003. Milestone requires T156, T157, T158 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 159: T159

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [081-complexes-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#081-complexes-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T159 Deliver every fixed public input/object/constructor result of `081-complexes-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 160: T160

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [081-complexes-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#081-complexes-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T159](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T160 Deliver every fixed action/map/mediator/component of `081-complexes-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 161: T161

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [081-complexes-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#081-complexes-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#081-complexes-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T160](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T161 Prove every fixed remaining law/comparison/admission and publish the whole `081-complexes-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T149; native `081-complexes-modules` T001, T002, T003. Milestone requires T159, T160, T161 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 162: T162

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [084-group-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#084-group-modules-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GroupModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T162 Deliver every fixed public input/object/constructor result of `084-group-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.GroupModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 163: T163

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [084-group-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#084-group-modules-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GroupModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T162](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T163 Deliver every fixed action/map/mediator/component of `084-group-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.GroupModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 164: T164

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [084-group-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#084-group-modules-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#084-group-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.GroupModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T163](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T164 Prove every fixed remaining law/comparison/admission and publish the whole `084-group-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.GroupModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T150; native `084-group-modules` T001, T002, T003. Milestone requires T162, T163, T164 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 165: T165

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [085-cyclic-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#085-cyclic-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CyclicModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T165 Deliver every fixed public input/object/constructor result of `085-cyclic-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CyclicModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 166: T166

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [085-cyclic-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#085-cyclic-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CyclicModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T165](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T166 Deliver every fixed action/map/mediator/component of `085-cyclic-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CyclicModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 167: T167

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [085-cyclic-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#085-cyclic-modules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#085-cyclic-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CyclicModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T166](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T167 Prove every fixed remaining law/comparison/admission and publish the whole `085-cyclic-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CyclicModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T154; native `085-cyclic-modules` T001, T002, T003. Milestone requires T165, T166, T167 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 168: T168

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [086-torsors version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#086-torsors-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Torsors.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T168 Deliver every fixed public input/object/constructor result of `086-torsors@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Torsors.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 169: T169

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [086-torsors version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#086-torsors-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Torsors.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T168](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T169 Deliver every fixed action/map/mediator/component of `086-torsors@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Torsors.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 170: T170

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [086-torsors version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#086-torsors-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#086-torsors-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Torsors.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T169](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T170 Prove every fixed remaining law/comparison/admission and publish the whole `086-torsors@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Torsors.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T155; native `086-torsors` T001, T002, T003. Milestone requires T168, T169, T170 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 171: T171

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [088-abelian-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#088-abelian-groups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T171 Deliver every fixed public input/object/constructor result of `088-abelian-groups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 172: T172

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [088-abelian-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#088-abelian-groups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T171](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T172 Deliver every fixed action/map/mediator/component of `088-abelian-groups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

### Unit 173: T173

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Binding scope:** [088-abelian-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#088-abelian-groups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#088-abelian-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [009 T172](../009-algebraic-category-catalogue/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T173 Prove every fixed remaining law/comparison/admission and publish the whole `088-abelian-groups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean` after the fixed statement module contains every required typed `.Axx` example and product. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T157; native `088-abelian-groups` T001, T002, T003. Milestone requires T171, T172, T173 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Parent completion and domain children

The named parent retains all its original requirements and depends on the
relevant mathematical output of these children before its full checkbox closes.
A child may finish first; that does not claim the broader parent is complete.
Previously checked parent evidence is reused only as recorded and gains no new
acceptance requirement or implied completion.

| Original unchecked parent | Exact domain deliveries contributing to its scope |
| --- | --- |
| T001 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T021, T022, T023](../009-algebraic-category-catalogue/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T033, T034, T035](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T045, T046, T047](../009-algebraic-category-catalogue/tasks.md); [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md); [005 T174, T175, T176](../005-catalogue-foundation-and-release/tasks.md) |
| T002 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T021, T022, T023](../009-algebraic-category-catalogue/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T033, T034, T035](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [009 T108, T109, T110](../009-algebraic-category-catalogue/tasks.md); [009 T111, T112, T113](../009-algebraic-category-catalogue/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [007 T030, T031, T032](../007-scheme-and-stack-geometry/tasks.md); [009 T126, T127, T128](../009-algebraic-category-catalogue/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
| T003 | [009 T021, T022, T023](../009-algebraic-category-catalogue/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T033, T034, T035](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [009 T108, T109, T110](../009-algebraic-category-catalogue/tasks.md); [009 T111, T112, T113](../009-algebraic-category-catalogue/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [007 T030, T031, T032](../007-scheme-and-stack-geometry/tasks.md); [009 T126, T127, T128](../009-algebraic-category-catalogue/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
| T004 | [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T075, T076, T077](../009-algebraic-category-catalogue/tasks.md); [009 T078, T079, T080](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md); [009 T084, T085, T086](../009-algebraic-category-catalogue/tasks.md); [009 T087, T088, T089](../009-algebraic-category-catalogue/tasks.md); [009 T090, T091, T092](../009-algebraic-category-catalogue/tasks.md); [009 T093, T094, T095](../009-algebraic-category-catalogue/tasks.md); [009 T096, T097, T098](../009-algebraic-category-catalogue/tasks.md); [009 T099, T100, T101](../009-algebraic-category-catalogue/tasks.md); [009 T102, T103, T104](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [009 T132, T133, T134](../009-algebraic-category-catalogue/tasks.md); [009 T135, T136, T137](../009-algebraic-category-catalogue/tasks.md); [009 T138, T139, T140](../009-algebraic-category-catalogue/tasks.md); [005 T120, T121, T122](../005-catalogue-foundation-and-release/tasks.md); [005 T123, T124, T125](../005-catalogue-foundation-and-release/tasks.md); [005 T126, T127, T128](../005-catalogue-foundation-and-release/tasks.md); [005 T129, T130, T131](../005-catalogue-foundation-and-release/tasks.md); [005 T144, T145, T146](../005-catalogue-foundation-and-release/tasks.md); [005 T147, T148, T149](../005-catalogue-foundation-and-release/tasks.md); [005 T150, T151, T152](../005-catalogue-foundation-and-release/tasks.md); [005 T180, T181, T182](../005-catalogue-foundation-and-release/tasks.md); [009 T144, T145, T146](../009-algebraic-category-catalogue/tasks.md); [009 T150, T151, T152](../009-algebraic-category-catalogue/tasks.md); [009 T153, T154, T155](../009-algebraic-category-catalogue/tasks.md); [009 T162, T163, T164](../009-algebraic-category-catalogue/tasks.md); [009 T165, T166, T167](../009-algebraic-category-catalogue/tasks.md) |
| T005 | [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T075, T076, T077](../009-algebraic-category-catalogue/tasks.md); [009 T078, T079, T080](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md); [009 T084, T085, T086](../009-algebraic-category-catalogue/tasks.md); [009 T087, T088, T089](../009-algebraic-category-catalogue/tasks.md); [009 T090, T091, T092](../009-algebraic-category-catalogue/tasks.md); [009 T093, T094, T095](../009-algebraic-category-catalogue/tasks.md); [009 T096, T097, T098](../009-algebraic-category-catalogue/tasks.md); [009 T099, T100, T101](../009-algebraic-category-catalogue/tasks.md); [009 T102, T103, T104](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [009 T132, T133, T134](../009-algebraic-category-catalogue/tasks.md); [009 T135, T136, T137](../009-algebraic-category-catalogue/tasks.md); [009 T138, T139, T140](../009-algebraic-category-catalogue/tasks.md); [005 T120, T121, T122](../005-catalogue-foundation-and-release/tasks.md); [005 T123, T124, T125](../005-catalogue-foundation-and-release/tasks.md); [005 T126, T127, T128](../005-catalogue-foundation-and-release/tasks.md); [005 T129, T130, T131](../005-catalogue-foundation-and-release/tasks.md); [005 T144, T145, T146](../005-catalogue-foundation-and-release/tasks.md); [005 T147, T148, T149](../005-catalogue-foundation-and-release/tasks.md); [005 T150, T151, T152](../005-catalogue-foundation-and-release/tasks.md); [005 T180, T181, T182](../005-catalogue-foundation-and-release/tasks.md); [009 T144, T145, T146](../009-algebraic-category-catalogue/tasks.md); [009 T150, T151, T152](../009-algebraic-category-catalogue/tasks.md); [009 T153, T154, T155](../009-algebraic-category-catalogue/tasks.md); [009 T162, T163, T164](../009-algebraic-category-catalogue/tasks.md); [009 T165, T166, T167](../009-algebraic-category-catalogue/tasks.md) |
| T006 | [005 T030, T031, T032](../005-catalogue-foundation-and-release/tasks.md); [005 T033, T034, T035](../005-catalogue-foundation-and-release/tasks.md); [009 T015, T016, T017](../009-algebraic-category-catalogue/tasks.md); [009 T018, T019, T020](../009-algebraic-category-catalogue/tasks.md); [005 T081, T082, T083](../005-catalogue-foundation-and-release/tasks.md); [009 T054, T055, T056](../009-algebraic-category-catalogue/tasks.md); [009 T057, T058, T059](../009-algebraic-category-catalogue/tasks.md); [009 T114, T115, T116](../009-algebraic-category-catalogue/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [009 T120, T121, T122](../009-algebraic-category-catalogue/tasks.md); [009 T123, T124, T125](../009-algebraic-category-catalogue/tasks.md); [009 T141, T142, T143](../009-algebraic-category-catalogue/tasks.md); [009 T168, T169, T170](../009-algebraic-category-catalogue/tasks.md); [009 T171, T172, T173](../009-algebraic-category-catalogue/tasks.md) |
| T007 | [009 T171, T172, T173](../009-algebraic-category-catalogue/tasks.md) |
| T008 | [009 T162, T163, T164](../009-algebraic-category-catalogue/tasks.md) |
| T009 | [009 T015, T016, T017](../009-algebraic-category-catalogue/tasks.md); [009 T018, T019, T020](../009-algebraic-category-catalogue/tasks.md); [009 T114, T115, T116](../009-algebraic-category-catalogue/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [009 T120, T121, T122](../009-algebraic-category-catalogue/tasks.md); [009 T123, T124, T125](../009-algebraic-category-catalogue/tasks.md) |
| T010 | [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md); [009 T090, T091, T092](../009-algebraic-category-catalogue/tasks.md); [009 T138, T139, T140](../009-algebraic-category-catalogue/tasks.md); [005 T123, T124, T125](../005-catalogue-foundation-and-release/tasks.md); [005 T129, T130, T131](../005-catalogue-foundation-and-release/tasks.md); [009 T159, T160, T161](../009-algebraic-category-catalogue/tasks.md) |
| T011 | [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md); [009 T138, T139, T140](../009-algebraic-category-catalogue/tasks.md); [009 T159, T160, T161](../009-algebraic-category-catalogue/tasks.md) |
| T012 | [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md); [009 T144, T145, T146](../009-algebraic-category-catalogue/tasks.md); [009 T147, T148, T149](../009-algebraic-category-catalogue/tasks.md); [009 T150, T151, T152](../009-algebraic-category-catalogue/tasks.md); [009 T153, T154, T155](../009-algebraic-category-catalogue/tasks.md); [009 T156, T157, T158](../009-algebraic-category-catalogue/tasks.md) |


## Complete selected declaration producers

### Unit 174: T174, T175, T176

Paths: LeanCategories/Modules/**, LeanCategories/Algebra/**, LeanCategories/Catalogue/Semantics/Modules/**, LeanCategories/Catalogue/Semantics/Algebra/**, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedLinearInputs.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete interface:** Elementary ring, group and module input/map APIs. Binding [typed statement and source families](../010-public-api-functorial-transport/declaration-producers.md#selected-linear-inputs); exact dependency edges are in [the declaration DOT](../010-public-api-functorial-transport/declaration-dependencies.dot). This release follows cas-dsl T172, never waits for the full consuming category version, and does not close one.

- [ ] T174 Deliver the complete lawful input/object interface: Reuse the actual ring/group objects and their public addition/product/unit/inverse/scalar parameters; no algebraic structure is inferred from a bare set. Regular(R) is the regular left module, V_n(R)=Fin n→R with pointwise structure. Module morphism object is M→ₗ[R]N, group morphism object G→*H, with their existing application/inclusion/admission/evidence fields. For a coefficient map q:R→S, restrictedRegular has action r•s=q(r)*s. Keep the selected scalar base in every dependent type. The exact public constructor address obj.modules_r.restricted_regular resolves to CasCatalogue.Modules.IntegerResidueModules.restrictedRegularModule : (R S : RingCat.{0}) → (q : R ⟶ S) → ModuleCat.{0} R, at Semantics/Modules/IntegerResidueModules.lean. Its action is r•s=q(r)*s, its reindexed map retains the same additive function, and the existing selected-coefficient comparison is required. In particular the supplied integer quotient at6 is retained; no free-module replacement is allowed.
  Exact domain: Arbitrary existing RingCat/CommRingCat and ModuleCat objects with their exact universes and lawful structures; actual GrpCat Hom objects. Computational admission is the exact scalar, finite coordinate and supplied linear/group-map domain required by Sets3 and the initial module rows, including zero-dimensional modules. This supplies no tensor/power, free-algebra or complete module-version algorithm. Acceptance: every dependent type/projection equation in `CasCatalogue.CategoryVersionChecks.SelectedLinearInputs.inputValues` from the bound fixed statement holds. Laws needed to type the actual values are included here. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedLinearInputs.lean`. Private unit check: `just test-commit`.

- [ ] T175 Deliver all public actions and checked bodies: zero_R,M(*)=0; scalarAction_R,M(r,x)=r•x. Linear application is f(x); inclusion into functions is injective and admission returns the same supplied function precisely with additivity/scalar preservation. The rectangular map for A:Matrix(Fin m,Fin n,R) sends v to A.mulVec v; square specialization agrees with matrixLinearMap. The row map at m=1 has the actual regular-module target, with rowLinearMap(v)=Σj A(0,j)*v(j), not an undeclared singleton-vector identification. Fibre inclusion/reindex/underlying/additive actions retain the actual maps. Publish the complete checked families and whole-family equalities to the pinned source.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedLinearInputs.lawfulActions` has every whole-family value/action equality in the bound statement, with actual identity/composition, preservation and comparison laws. Publish derived families through the existing normalized computation interface with exact references, not a new native recipe. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedLinearInputs.lean`. Private unit check: `just test-commit`.

- [ ] T176 Prove and publish the complete interface: For all f:M→ₗN and r,x, f(r•x)=r•f(x), f(x+y)=f(x)+f(y), application/identity/composition and extensionality hold. Require zero_natural, scalarAction_natural, scalarAction_reindex, matrixLinearMap_apply, rectangularLinearMap_apply, square_specialization, rowLinearMap_apply, and the vector module identification with both inverse maps. A supplied function violating additivity/scalar preservation or a group relator is excluded from admission. Source ring/group operations use their actual existing law-bearing declarations and exact typed public references; no full Groups/Rings/Modules release is a prerequisite merely to reuse these elementary families.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedLinearInputs.completePublication` contains all input/action fields, every displayed quantified law and admission/control clause, followed by fresh exact-reference application and checked-body consumption in Integration/RegistryConsumer at the actual compiler/revision tuple. No smaller example or declaration-name census is sufficient. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedLinearInputs.lean` and the existing fresh RegistryConsumer import. Private unit check: `just test-commit`.

Complete-interface milestone: all three children and the exact public release; private outgoing-ref check `just test-push`. The actual statements, source/command results and pins are retained in the existing native run.

### Unit 177: T177, T178, T179

Paths: LeanCategories/Modules/**, LeanCategories/LinearAlgebra/**, LeanCategories/Catalogue/Semantics/Modules/**, LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/Catalogue/Semantics/Algebra/RectangularLinearAlgebra.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedModuleConstructions.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete interface:** Selected module kernel, image, span and rank interfaces. Binding [typed statement and source families](../010-public-api-functorial-transport/declaration-producers.md#selected-module-constructions); exact dependency edges are in [the declaration DOT](../010-public-api-functorial-transport/declaration-dependencies.dot). This release follows cas-dsl T172, never waits for the full consuming category version, and does not close one.

- [ ] T177 Deliver the complete lawful input/object interface: For f:M→ₗ[R]N, Ker f is its actual kernel with inclusion, Im f its actual range submodule with inclusion and corestriction. For S:Set M, span_R(S)=Submodule.span R S. A selected module subobject retains its domain, ambient and inclusion. Rank returns Module.rank R of that actual domain in Discrete Cardinal; it is not the cardinality of the underlying set. Reuse both selected categorical kernel and linearKernel comparison endpoints.
  Exact domain: General existing ModuleCat kernels/images/submodules and core rank at their precise hypotheses; the computational restriction is the selected exact finite matrix/submodule domain from Sets3, including rational finite generating families. Preserve Nontrivial R for the current matrix natural-rank observation and the exact field hypothesis for current span dimension. No whole module tensor/Hom/power or presented-module programme is included. Acceptance: every dependent type/projection equation in `CasCatalogue.CategoryVersionChecks.SelectedModuleConstructions.inputValues` from the bound fixed statement holds. Laws needed to type the actual values are included here. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedModuleConstructions.lean`. Private unit check: `just test-commit`.

- [ ] T178 Deliver all public actions and checked bodies: Kernel map for a commuting square(a,b) satisfies i_g∘k=a∘i_f; image map satisfies j_g∘imMap=b∘j_f, with the actual range corestrictions. Induced span map is restriction of the supplied linear map into the target span. Matrix kernel predicate is A.mulVec(v)=0. Require generatedSubobject_range, generatedSubobject_le_iff, spanSubobject_range, subobjectInclusion and both selected-kernel comparison maps. The cardinal-valued matrix/span result is the composed public image/span→domain→core-rank action, not a new numerical proxy.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedModuleConstructions.lawfulActions` has every whole-family value/action equality in the bound statement, with actual identity/composition, preservation and comparison laws. Publish derived families through the existing normalized computation interface with exact references, not a new native recipe. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedModuleConstructions.lean`. Private unit check: `just test-commit`.

- [ ] T179 Prove and publish the complete interface: For all f,h with f∘h=0, there is a unique factor through the chosen kernel inclusion. Image corestriction is epi and its composite with inclusion is f; the selected maps satisfy their squares, identity/composition and the necessary uniqueness. For every S,N, span_R(S)≤N iff S⊆N. Require rank_matrixLinearMap and rank_cardinal_image at the source Nontrivial hypotheses, and finite span rank/dimension comparison at the actual field. Both kernel comparison composites are identity and commute with inclusion. Empty/zero-dimensional cases are included; rank or dimension equality alone never identifies selected subobjects. Publish all exact checked bodies and fresh typed reference applications.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedModuleConstructions.completePublication` contains all input/action fields, every displayed quantified law and admission/control clause, followed by fresh exact-reference application and checked-body consumption in Integration/RegistryConsumer at the actual compiler/revision tuple. No smaller example or declaration-name census is sufficient. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedModuleConstructions.lean` and the existing fresh RegistryConsumer import. Private unit check: `just test-commit`.

Complete-interface milestone: all three children and the exact public release; private outgoing-ref check `just test-push`. The actual statements, source/command results and pins are retained in the existing native run.
