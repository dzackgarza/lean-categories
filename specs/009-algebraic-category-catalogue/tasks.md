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

The following unchecked tasks are separately assignable mathematical interface
deliveries. They refine the broader owners named in
[the complete domain map](../010-public-api-functorial-transport/downstream-owners.md).
Use the exact authenticated assignments in
[Owner task dispatch](../010-public-api-functorial-transport/plan.md#owner-task-dispatch).
No old checkbox is reinterpreted as proving a new requirement. Every version has
three exact child IDs: public constructors/results; morphism and derived-body
actions with the laws needed for their types; and remaining laws, comparisons
and checked publication. All three share the complete version requirements,
preserving each port's actual admitted domain. A later version extends an earlier
port only where its specification explicitly requires that extension; admitting
more carrier objects does not extend every old port to those objects. The version
scope is the complete collection of these per-port obligations, not their
Cartesian product with all version carriers. In particular, a finite-only port
does not become available on arbitrary infinite sets. A transport C→D may use a
port only when its preconditions hold on every admitted input of C; otherwise
restrict its source to the corresponding declared subcategory. A partial-method
fallback cannot establish whole-source transport. The children form one tightly
coupled commit unit.
A version is complete only when all three children and every cumulative API row
satisfy acceptance on that row's precise admitted domain.
Derived interfaces use the existing normalized computation derivation publication:
the checked Lean body and whole-family proof are the executable source. Exact
ordered slots and registered public computational heads retain their owners;
the common consumer validates public-call closure and grounded availability.
Each address retains its exact tagged reference. A bare head requires unique
authoritative identity or an applicable upstream identity/comparison; unresolved
aliases use the existing exact-reference typed slots, including whole lawful
families where needed. Equal Names/types and provider order cannot choose an
address; an unaddressed ambiguity is rejected before native invocation.
Authority comes from the existing typed publication, not the number of currently
loaded matching Names; adding an alias cannot reinterpret a published call.
Required comparison components are genuine morphism families in their actual
target categories. Publish their exact existing-interface morphism references,
checked bodies and laws while retaining the owning cell; a derived constructor
path is not permission for native execution. A whole higher cell is not relabeled
as a morphism of the base category. The map/release children deliver any missing
component families before a consumer uses them.
A declaration name alone, a new bespoke leaf port or a second body registry does
not complete this obligation.

A child reuses the actual declarations of its listed owners. It does not import
an umbrella task's unrelated domain or scheduler dependencies. For example,
finite topology is independent of schemes; finite actions are independent of
arbitrary presented-group delivery; the selected module/power domains are
independent of a full non-PID splitting or Clifford/differential-graded programme.
Missing mathematical prerequisites are completed at their actual declaration
owner as part of the child's specified closure. Cross-category co-development
named in the map is coordinated at those exact receiving tasks, with their
actual public declarations shared; a mutually required declaration is not turned
into an impossible pair of whole-task completion prerequisites.

All these later CAS-directed tasks follow cas-dsl feature 001 T172. The small
pre-gate closure is owned separately by feature 010; reusing it does not close a
full category version. Each child requires a separately assigned implementer in
lean-categories, independent mathematical source/reuse review and required Lean
checks. The native implementer receives the resulting formal pin and public
declarations; native code and expected native answers do not define their meaning.

Each literal Unit below is one attributable commit. The private unit recipe is
`just test-commit`, applied to its actual staged scope through the existing hook.
The complete version release is that unit's milestone; its private push recipe
is `just test-push` through the actual outgoing-ref hook. These existing recipes
do not replace the task's mathematical acceptance or independent source review.
Commit/push identities and command results are recorded privately in the owning
native run, never as a replacement for delivered declarations. No new checker or
status ledger is introduced.

Every unit below also binds its actual focused Lean acceptance module and three
named assertion groups, with the complete source API rows numbered A01 onward.
These are planned source files/check declarations at the existing Catalogue
semantic-test boundary, not additional mathematical models or a registry of
signatures. Reuse the definitions and proofs at the listed mathematical owners.
At the mathematical statement stage, materialize the exact propositions and
dependent type assertions fixed by those rows in the named module; obtain the
required independent statement acceptance before allocating proof or executable
implementation work. The allocation names that module, its exact fully qualified
proposition/check, the row's complete source hypotheses and the accepted plan pin.
An assertion-group name is not itself a proposition: its members must have the
actual general Lean types fixed by the rows, including universe/domain conditions,
not a constant True, a declaration-existence test or an easier selected example.
The constructor group checks every row's public input telescope and prescribed
object/constructor values; the map group checks its actual law-bearing actions
and full-family derivation equality; the release group checks all remaining
equations, universal properties, naturality, comparisons and separating cases,
then resolves and applies the released exact references. The focused command
executes those checks in Lean. Preserve the complete admitted domain of each port.
These assertions are independent public semantic expectations, not a copy of
implementation internals. The existing commit/push hooks are additional gates.
Run each displayed Lean selector through the existing admitted producer, using
`just test-file <module>` or the already admitted equivalent; it is not permission
to start an unadmitted Lean process. Mathematical proof delivery also retains
independent kernel replay through native Lake's `--paranoid` option at the bound
target, as required by the statement/proof workflow. Any new declaration updates
its existing foundational-definition or corpus-mapping row and All.lean import;
these are the current M9/M11 obligations, not another inventory.

### Unit 15: T015, T016, T017

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.groups@0`.** Domain: Include abelianization for the selected finite and free group domains with its actual projection and functorial map.

Binding scope for every child: [all version-0 domain clauses and its 15 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`. Assertion members cover A01–A15 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T082, T086](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T017](../005-catalogue-foundation-and-release/tasks.md); [009 T006, T009](../009-algebraic-category-catalogue/tasks.md).

- [ ] T015 Complete every public object/result and constructor of `cat.groups@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Groups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T016 Complete the morphisms and derived public-call bodies of `cat.groups@0`.
  Use T015's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Groups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T017 Complete all remaining laws, comparisons and checked release of `cat.groups@0`.
  Require T015 and T016. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Groups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T020; lean-cas-dsl-leaves 013-groups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 18: T018, T019, T020

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.groups@1`.** Domain: Research #8 concrete group presentations and actions: subgroup generation, actual homomorphisms, action/orbit and stabilizer data, and selected coset/normal quotient operations on finite discriminant groups and the supported integral matrix groups. No arbitrary finitely presented group algorithms are assigned.

Binding scope for every child: [all version-1 domain clauses and its 18 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#013-groups-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`. Assertion members cover A01–A18 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T017](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T082, T086](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T017](../005-catalogue-foundation-and-release/tasks.md); [009 T006, T009](../009-algebraic-category-catalogue/tasks.md).

- [ ] T018 Complete every public object/result and constructor of `cat.groups@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Groups.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T019 Complete the morphisms and derived public-call bodies of `cat.groups@1`.
  Use T018's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Groups.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T020 Complete all remaining laws, comparisons and checked release of `cat.groups@1`.
  Require T018 and T019. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Groups.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Groups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T106; lean-cas-dsl-leaves 013-groups T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 21: T021, T022, T023

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.rings@0`.** Domain: Use the actual two selected operation roles, associative/unital coherent operations, distributivity and additive inverse data. Ordinary ring laws give the finite-fold realization. Arbitrary product-domain morphisms do not become variadic ring operations.

Binding scope for every child: [all version-0 domain clauses and its 8 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`. Assertion members cover A01–A08 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T064, T068, T069](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009](../005-catalogue-foundation-and-release/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T021 Complete every public object/result and constructor of `cat.rings@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T022 Complete the morphisms and derived public-call bodies of `cat.rings@0`.
  Use T021's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T023 Complete all remaining laws, comparisons and checked release of `cat.rings@0`.
  Require T021 and T022. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T027; lean-cas-dsl-leaves 020-rings T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 24: T024, T025, T026

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.rings@1`.** Domain: finite algebraic parents. Integer/rational univariate polynomial rings and the required finite residue-coefficient polynomial rings; square matrices of arbitrary admitted finite size over rationals and residue rings. Use obj.rings.polynomials, obj.rings.matrices and the actual coefficient and variable maps. Return actual parent, polynomial coefficients, matrix dimensions and entries. The selected matrix ring need not be commutative. Co-develop the exact Sets morphisms and ordinary module linear-map interfaces. Include all prior required polynomial/matrix constructions as their stated coefficient domains extend.

Binding scope for every child: [all version-1 domain clauses and its 12 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`. Assertion members cover A01–A12 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T023](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T021, T064, T068, T069, T070, T073](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009](../005-catalogue-foundation-and-release/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T024 Complete every public object/result and constructor of `cat.rings@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T025 Complete the morphisms and derived public-call bodies of `cat.rings@1`.
  Use T024's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T026 Complete all remaining laws, comparisons and checked release of `cat.rings@1`.
  Require T024 and T025. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T043; lean-cas-dsl-leaves 020-rings T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 27: T027, T028, T029

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.rings@2`.** Domain: exact algebraic real/complex coefficient domains. Extend the ring interface to the actual real/complex objects in NumberSystems with supported exact algebraic point representations (not a claim to implement all real or complex values), polynomials with exact algebraic coefficients, and required multivariate polynomial parents. Preserve selected coefficient inclusions and their actual induced maps. Co-develop the corresponding CommutativeRings/Fields and Sets arithmetic/root/comprehension domains. Analytic expressions are separate admitted symbolic representations, not arbitrary precision floating replacements for exact algebraic values.

Binding scope for every child: [all version-2 domain clauses and its 14 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`. Assertion members cover A01–A14 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T026](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T021, T064, T066, T067, T068, T069, T070, T073, T081](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009](../005-catalogue-foundation-and-release/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T027 Complete every public object/result and constructor of `cat.rings@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T028 Complete the morphisms and derived public-call bodies of `cat.rings@2`.
  Use T027's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T029 Complete all remaining laws, comparisons and checked release of `cat.rings@2`.
  Require T027 and T028. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T090; lean-cas-dsl-leaves 020-rings T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 30: T030, T031, T032

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.rings@3`.** Domain: formal series and quotients. The actual registered power-series rings over the selected integer, rational and real coefficient domains (Algebra/Calculus, Series and SuccessorSeries), with exact lazy coefficients, variable/constant maps and ring operations at the admitted representations. Establish the actual quotient by the ideal (t^n), its projection and the coefficientwise induced map along the admitted inclusions. Use the selected demanded coefficient and truncation interfaces of Sets@6, retaining the whole series and actual quotient value. Construction does not enumerate an infinite coefficient family.

Binding scope for every child: [all version-3 domain clauses and its 17 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#020-rings-version-3). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`. Assertion members cover A01–A17 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T029](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T021, T027, T064, T066, T067, T068, T069, T070, T071, T072, T073, T081](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009](../005-catalogue-foundation-and-release/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T030 Complete every public object/result and constructor of `cat.rings@3`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V3.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T031 Complete the morphisms and derived public-call bodies of `cat.rings@3`.
  Use T030's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V3.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T032 Complete all remaining laws, comparisons and checked release of `cat.rings@3`.
  Require T030 and T031. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Rings.V3.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Rings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T050; lean-cas-dsl-leaves 020-rings T010, T011, T012. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 33: T033, T034, T035

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.commutative_rings@0`.** Domain: For each selected R, use its actual ideal inclusion category and the regular-module image construction. The PID property is the full replete refinement of commutative rings with every ideal principal, not a chosen generator section. The selected family of ideal/presentation operations is specified at Ideals(R); ring quotient objects and quotient morphisms retain the actual ideal and ring homomorphism.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T064, T068, T069, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T033 Complete every public object/result and constructor of `cat.commutative_rings@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T034 Complete the morphisms and derived public-call bodies of `cat.commutative_rings@0`.
  Use T033's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T035 Complete all remaining laws, comparisons and checked release of `cat.commutative_rings@0`.
  Require T033 and T034. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T029; lean-cas-dsl-leaves 022-commutative-rings T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 36: T036, T037, T038

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.commutative_rings@1`.** Domain: Univariate polynomial algebras over the admitted exact Z/Q and residue coefficients, with actual constants/variable maps and selected changes of coefficients. Polynomials and PolynomialPresentations supply the declarations; their Sets-owned factorization and root maps retain admitted nonzero/monic hypotheses and complete outputs. Square matrix rings are not included as commutative parents.

Binding scope for every child: [all version-1 domain clauses and its 10 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`. Assertion members cover A01–A10 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T035](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T021, T064, T068, T069, T070, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T036 Complete every public object/result and constructor of `cat.commutative_rings@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T037 Complete the morphisms and derived public-call bodies of `cat.commutative_rings@1`.
  Use T036's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T038 Complete all remaining laws, comparisons and checked release of `cat.commutative_rings@1`.
  Require T036 and T037. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T044; lean-cas-dsl-leaves 022-commutative-rings T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 39: T039, T040, T041

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.commutative_rings@2`.** Domain: The actual real and complex commutative rings at their supported exact algebraic point domains and their selected polynomial rings, including multivariate polynomial rings with their variable and coefficient maps. Use NamedCommutativeRings' rational_real_coefficients, rational_complex_coefficients and real_complex_coefficients. Co-develop Rings@2 and Fields@2; preserve exact coefficients and induced maps into the chosen extension field. Extend to the formal power-series commutative ring/quotient parents of Rings@3 as required.

Binding scope for every child: [all version-2 domain clauses and its 14 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`. Assertion members cover A01–A14 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T038](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T021, T064, T066, T067, T068, T069, T070, T078, T081](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T039 Complete every public object/result and constructor of `cat.commutative_rings@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T040 Complete the morphisms and derived public-call bodies of `cat.commutative_rings@2`.
  Use T039's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T041 Complete all remaining laws, comparisons and checked release of `cat.commutative_rings@2`.
  Require T039 and T040. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T077; lean-cas-dsl-leaves 022-commutative-rings T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 42: T042, T043, T044

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.commutative_rings@3`.** Domain: The #7 and #9 dependencies extend the @0 universal construction to the selected polynomial and quotient domains, and the supplied primes and local maps. For a finitely presented ring R and one denominator a, R[t]/(at−1) realizes R[1/a] with its original map, also when a is a zero divisor. For any f:R→B with f(a) a unit, the unique factor sends t to its inverse. This follows from the polynomial and quotient universal properties. For finite denominators use one such relation per denominator. Keep the selected coefficient map k→R→R[1/a] when R is a k-algebra; a native coercion is not a substitute.

Binding scope for every child: [all version-3 domain clauses and its 15 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#022-commutative-rings-version-3). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`. Assertion members cover A01–A15 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T041](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T021, T064, T066, T067, T068, T069, T070, T078, T081](../001-catalogue-inputs-for-the-cas/tasks.md); [007 T002, T003](../007-scheme-and-stack-geometry/tasks.md); [009 T001, T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T042 Complete every public object/result and constructor of `cat.commutative_rings@3`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T043 Complete the morphisms and derived public-call bodies of `cat.commutative_rings@3`.
  Use T042's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T044 Complete all remaining laws, comparisons and checked release of `cat.commutative_rings@3`.
  Require T042 and T043. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeRings.V3.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T116; lean-cas-dsl-leaves 022-commutative-rings T010, T011, T012. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 45: T045, T046, T047

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.fields@0`.** Domain: The rational field and prime-residue fields with actual primality evidence (Fields, PrimeResidueFields and clf.commutative_rings.field). Exact addition/multiplication/inverses and division on admitted nonzero inputs; retain the corresponding ring, actual numerator/denominator and quotient/inclusion maps. A nonprime residue ring is not a field merely because a particular element is invertible.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T066, T067, T068, T069, T080](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T001](../009-algebraic-category-catalogue/tasks.md).

- [ ] T045 Complete every public object/result and constructor of `cat.fields@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T046 Complete the morphisms and derived public-call bodies of `cat.fields@0`.
  Use T045's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T047 Complete all remaining laws, comparisons and checked release of `cat.fields@0`.
  Require T045 and T046. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T030; lean-cas-dsl-leaves 023-fields T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 48: T048, T049, T050

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.fields@1`.** Domain: The selected distinct finite-field presentations F9x and F9y, actual generator images and nonidentity comparison maps, including both inverse compositions and coefficient compatibility. Use the existing registered presentation declarations; do not identify two fields or their generators solely by order. Include the finite-dimensional rational quadratic presentation ℚ(i) and its actual conjugation for the early handed-module workload. Do not require general algebraic embeddings or the full real/complex arithmetic of @2.

Binding scope for every child: [all version-1 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T047](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T066, T067, T068, T069, T080](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011](../005-catalogue-foundation-and-release/tasks.md); [009 T001, T012](../009-algebraic-category-catalogue/tasks.md).

- [ ] T048 Complete every public object/result and constructor of `cat.fields@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T049 Complete the morphisms and derived public-call bodies of `cat.fields@1`.
  Use T048's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T050 Complete all remaining laws, comparisons and checked release of `cat.fields@1`.
  Require T048 and T049. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T071; lean-cas-dsl-leaves 023-fields T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 51: T051, T052, T053

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.fields@2`.** Domain: The actual real and complex fields (obj.fields.reals/complexes), with supported exact algebraic points, selected inclusion and algebraic root/embedding data. Reuse exact algebraic arithmetic and actual unit/inverse and comparison interfaces. This is an executable domain inside R and C, not a claim that arbitrary reals/complexes admit finite exact representations or decidable equality. Symbolic analytic expressions use their separately admitted Sets interfaces.

Binding scope for every child: [all version-2 domain clauses and its 8 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#023-fields-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`. Assertion members cover A01–A08 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T050](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T066, T067, T068, T069, T080, T081](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011](../005-catalogue-foundation-and-release/tasks.md); [009 T001, T012](../009-algebraic-category-catalogue/tasks.md).

- [ ] T051 Complete every public object/result and constructor of `cat.fields@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T052 Complete the morphisms and derived public-call bodies of `cat.fields@2`.
  Use T051's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T053 Complete all remaining laws, comparisons and checked release of `cat.fields@2`.
  Require T051 and T052. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Fields.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Fields.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T083; lean-cas-dsl-leaves 023-fields T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 54: T054, T055, T056

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_groups@0`.** Domain: Formal interface required: Groups@0; actual group isomorphisms, inverse, automorphism object, conjugation and whole map action. Algebra/Automorphisms and AutomorphismArrows.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035, T086](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T013](../005-catalogue-foundation-and-release/tasks.md); [009 T006](../009-algebraic-category-catalogue/tasks.md).

- [ ] T054 Complete every public object/result and constructor of `cat.core_groups@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreGroups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T055 Complete the morphisms and derived public-call bodies of `cat.core_groups@0`.
  Use T054's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreGroups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T056 Complete all remaining laws, comparisons and checked release of `cat.core_groups@0`.
  Require T054 and T055. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreGroups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T031; lean-cas-dsl-leaves 024-core-groups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 57: T057, T058, T059

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_groups@1`.** Domain: The actual automorphism and induced group maps used by #8. In particular the orthogonal group and its image on the discriminant module, kernel and preimages are selected group computations, not arbitrary abstract automorphism enumeration.

Binding scope for every child: [all version-1 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#024-core-groups-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T056](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T086](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T007, T010, T054](../003-arithmetic-lattice-foundations/tasks.md); [005 T013](../005-catalogue-foundation-and-release/tasks.md); [009 T006](../009-algebraic-category-catalogue/tasks.md).

- [ ] T057 Complete every public object/result and constructor of `cat.core_groups@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreGroups.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T058 Complete the morphisms and derived public-call bodies of `cat.core_groups@1`.
  Use T057's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreGroups.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T059 Complete all remaining laws, comparisons and checked release of `cat.core_groups@1`.
  Require T057 and T058. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreGroups.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T107; lean-cas-dsl-leaves 024-core-groups T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 60: T060, T061, T062

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.modules_r@0`.** Domain: A finite family a:S→U(M) corresponds by the free-module adjunction to the actual linear map R^(S)→M. Its image is the generated submodule with its epi–mono factorization. A reverse choice of generators is the point of the actual FreeCover(R,S) fibre, not an inverse to the span operation. For finite S use the actual finite-support/product comparison. For M the regular module R, this is the ideal-generation interface. The intrinsic rank of a linear map is the cardinal rank of the domain of its actual image mono.

Binding scope for every child: [all version-0 domain clauses and its 19 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`. Assertion members cover A01–A19 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T064, T074, T075, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T015, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T060 Complete every public object/result and constructor of `cat.modules_r@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T061 Complete the morphisms and derived public-call bodies of `cat.modules_r@0`.
  Use T060's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T062 Complete all remaining laws, comparisons and checked release of `cat.modules_r@0`.
  Require T060 and T061. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T033; lean-cas-dsl-leaves 025-modules-r T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 63: T063, T064, T065

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.modules_r@1`.** Domain: All finitely presented ℤ-modules, with their selected finite generators and relation maps, including mixed free and torsion summands. Include actual Hom, tensor, dual/evaluation, torsion, torsion-free quotient, selected splitting, point annihilator, solutions and induced maps on subobjects/quotients. These are elementary module operations on the admitted integral domain, independent of later research consumers. Finite group actions on these modules use Fun(BG,Mod_R)@0 and the actual invariant/coinvariant maps; the ordinary presentation calculus does not require the action category as an input.

Binding scope for every child: [all version-1 domain clauses and its 27 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`. Assertion members cover A01–A27 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T062](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T064, T074, T075, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T015, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T063 Complete every public object/result and constructor of `cat.modules_r@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T064 Complete the morphisms and derived public-call bodies of `cat.modules_r@1`.
  Use T063's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T065 Complete all remaining laws, comparisons and checked release of `cat.modules_r@1`.
  Require T063 and T064. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T087; lean-cas-dsl-leaves 025-modules-r T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 66: T066, T067, T068

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.modules_r@2`.** Domain: Extend the ordinary presentation operations to the selected exact polynomial coefficient and polynomial-quotient rings needed by the original research consumers, with actual relation maps, chosen syzygies and their universal comparisons. Recover all original #7 finite integral Tor/Ext observations using the actual bounded-complex/resolution interface, and its admitted extensions for #9; the elementary finite integral tensor/Hom, torsion and action operations are already required at @1. Keep the actual derived model and its homology comparison. The complete requirements of #7–#9 remain unchanged, including their later localized and geometric domains.

Binding scope for every child: [all version-2 domain clauses and its 29 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#025-modules-r-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`. Assertion members cover A01–A29 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T065](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T064, T074, T075, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T015, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005, T010, T011](../009-algebraic-category-catalogue/tasks.md).

- [ ] T066 Complete every public object/result and constructor of `cat.modules_r@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T067 Complete the morphisms and derived public-call bodies of `cat.modules_r@2`.
  Use T066's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T068 Complete all remaining laws, comparisons and checked release of `cat.modules_r@2`.
  Require T066 and T067. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesR.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T117; lean-cas-dsl-leaves 025-modules-r T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 69: T069, T070, T071

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.modules_total@0`.** Domain: Total family of modules over the selected scalar parents of Modules@0, with actual selected base-ring homomorphisms. Use fun.modules.fibre_inclusion, fun.modules.additive_group, fun.modules.underlying, fun.modules.projection and fun.modules.reindex, and the registered cartesian actions. The underlying and base projection are explicit functors, not arbitrary inheritance paths. Reindexing along q: Z -> Z/n restricts the actual regular module and its actual linear map, with scalar action r*x = q(r)*x. Return the selected cartesian arrow and its base q, not just a new carrier. Preserve full map equality and continued application.

Binding scope for every child: [all version-0 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T056, T064](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T069 Complete every public object/result and constructor of `cat.modules_total@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T070 Complete the morphisms and derived public-call bodies of `cat.modules_total@0`.
  Use T069's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T071 Complete all remaining laws, comparisons and checked release of `cat.modules_total@0`.
  Require T069 and T070. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesTotal.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T034; lean-cas-dsl-leaves 026-modules-total T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 72: T072, T073, T074

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.modules_total@1`.** Domain: Extend the scalar-change adjunction of @0 to all admitted finite integral presentations, with actual q, extension of relation maps, restriction, both adjunctions and their unit/counit and transposes on the admitted domains. For the independent ℤ/4→Res(ℤ/2) map sending 1 to 1, retain the nonzero extension transpose and its inverse, both extension triangles and the coextension round trip of scalar-change-v1.cas. The transpose maps are compositions using the selected functor actions and unit/counit, not new primitive ports.

Binding scope for every child: [all version-1 domain clauses and its 8 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#026-modules-total-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`. Assertion members cover A01–A08 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T071](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T056, T064](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T072 Complete every public object/result and constructor of `cat.modules_total@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T073 Complete the morphisms and derived public-call bodies of `cat.modules_total@1`.
  Use T072's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T074 Complete all remaining laws, comparisons and checked release of `cat.modules_total@1`.
  Require T072 and T073. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesTotal.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesTotal.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T118; lean-cas-dsl-leaves 026-modules-total T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 75: T075, T076, T077

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_modules_r@0`.** Domain: Rank of the selected arrow is the composite through its actual image subobject, domain, core and the cardinal rank functor. This is a core invariant of arrows; it does not require that rank be monotone for arbitrary commutative squares. Use the same construction on the arrow obtained from a chosen matrix presentation, with the actual finite-cardinal comparison.

Binding scope for every child: [all version-0 domain clauses and its 9 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`. Assertion members cover A01–A09 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035, T074, T076](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T075 Complete every public object/result and constructor of `cat.arrows_modules_r@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T076 Complete the morphisms and derived public-call bodies of `cat.arrows_modules_r@0`.
  Use T075's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T077 Complete all remaining laws, comparisons and checked release of `cat.arrows_modules_r@0`.
  Require T075 and T076. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T035; lean-cas-dsl-leaves 027-arrows-modules-r T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 78: T078, T079, T080

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_modules_r@1`.** Domain: Extend all ordinary arrow and short-complex operations to finite integral presentations, retaining actual kernel, image, cokernel, coimage, homogeneous solution fibre and induced maps. The selected ℚ-linear polynomial derivative and its constants kernel remain the separate polynomial-module domain of Modules@1 when its derivative is available.

Binding scope for every child: [all version-1 domain clauses and its 12 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`. Assertion members cover A01–A12 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T077](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T074, T076](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T078 Complete every public object/result and constructor of `cat.arrows_modules_r@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T079 Complete the morphisms and derived public-call bodies of `cat.arrows_modules_r@1`.
  Use T078's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T080 Complete all remaining laws, comparisons and checked release of `cat.arrows_modules_r@1`.
  Require T078 and T079. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T073; lean-cas-dsl-leaves 027-arrows-modules-r T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 81: T081, T082, T083

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_modules_r@2`.** Domain: Extend the same selected arrow and short-complex interfaces to the polynomial coefficient domains of Modules@2 and to the original #7/#9 specified Tor/Ext and relation-map continuations. Their ordinary integral kernel/image/quotient computations are already required at @1; keep the actual resolution, homology object and induced maps in the later derived observations.

Binding scope for every child: [all version-2 domain clauses and its 13 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#027-arrows-modules-r-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`. Assertion members cover A01–A13 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T080](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T074, T076](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005, T010, T011](../009-algebraic-category-catalogue/tasks.md).

- [ ] T081 Complete every public object/result and constructor of `cat.arrows_modules_r@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T082 Complete the morphisms and derived public-call bodies of `cat.arrows_modules_r@2`.
  Use T081's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T083 Complete all remaining laws, comparisons and checked release of `cat.arrows_modules_r@2`.
  Require T081 and T082. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsModulesR.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T119; lean-cas-dsl-leaves 027-arrows-modules-r T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 84: T084, T085, T086

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_modules_r@0`.** Domain: Finite-dimensional rational subspaces as actual submodules with their inclusion into the selected ambient module; spans of arbitrary finite families, exact kernel/image from actual linear maps and selected maps between subobjects. Use obj.subobjects_modules.span, fun.subobjects_modules.inclusion/domain/forget, and the actual kernel/image inclusion and factorization maps. Compare subobjects in their actual ambient (basis change need not change the subobject). Use exact subspace membership, rank through Core(Subobjects) and the selected carrier/subset action; retain actual defining maps.

Binding scope for every child: [all version-0 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T074, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T084 Complete every public object/result and constructor of `cat.subobjects_modules_r@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T085 Complete the morphisms and derived public-call bodies of `cat.subobjects_modules_r@0`.
  Use T084's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T086 Complete all remaining laws, comparisons and checked release of `cat.subobjects_modules_r@0`.
  Require T084 and T085. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T036; lean-cas-dsl-leaves 028-subobjects-modules-r T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 87: T087, T088, T089

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_modules_r@1`.** Domain: All selected finite integral presentations and their submodule, torsion, invariant and coinvariant relation constructions with actual inclusions; include sum/intersection, map/comap, saturation in finite free ℤ-modules, membership/lifts, and chosen splitting comparisons. The ℚ-linear constants submodule is admitted with the polynomial-module domain of Modules@1. Compare actual integral submodules, not their rational spans.

Binding scope for every child: [all version-1 domain clauses and its 9 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`. Assertion members cover A01–A09 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T086](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T074, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T087 Complete every public object/result and constructor of `cat.subobjects_modules_r@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T088 Complete the morphisms and derived public-call bodies of `cat.subobjects_modules_r@1`.
  Use T087's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T089 Complete all remaining laws, comparisons and checked release of `cat.subobjects_modules_r@1`.
  Require T087 and T088. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T093; lean-cas-dsl-leaves 028-subobjects-modules-r T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 90: T090, T091, T092

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_modules_r@2`.** Domain: Extend to the actual selected polynomial-coefficient presentation submodules and their relation and cover maps, and retain the later #7/#8/#9 continuations at the declared domains. The ordinary finite integral submodule calculus and selected splitting belong to @1.

Binding scope for every child: [all version-2 domain clauses and its 10 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#028-subobjects-modules-r-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`. Assertion members cover A01–A10 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T089](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T074, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005, T010](../009-algebraic-category-catalogue/tasks.md).

- [ ] T090 Complete every public object/result and constructor of `cat.subobjects_modules_r@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T091 Complete the morphisms and derived public-call bodies of `cat.subobjects_modules_r@2`.
  Use T090's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T092 Complete all remaining laws, comparisons and checked release of `cat.subobjects_modules_r@2`.
  Require T090 and T091. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsModulesR.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T120; lean-cas-dsl-leaves 028-subobjects-modules-r T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 93: T093, T094, T095

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_subobjects_modules_r@0`.** Domain: Actual isomorphisms of selected rational finite-dimensional subobjects, with both inverse maps, their ambient/inclusion data and fun.subobjects_modules.rank: Core(Subobjects(Mod_R)) -> Cardinals. The dim method uses the actual rank value. Equality of ranks is not an isomorphism or equality of subobjects.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035, T074](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T013](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T093 Complete every public object/result and constructor of `cat.core_subobjects_modules_r@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T094 Complete the morphisms and derived public-call bodies of `cat.core_subobjects_modules_r@0`.
  Use T093's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T095 Complete all remaining laws, comparisons and checked release of `cat.core_subobjects_modules_r@0`.
  Require T093 and T094. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T037; lean-cas-dsl-leaves 029-core-subobjects-modules-r T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 96: T096, T097, T098

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_subobjects_modules_r@1`.** Domain: Extend the invariant and actual comparison actions to the selected integral and polynomial subobjects of Subobjects(Modules)@1. Retain their coefficient ring and submodule presentation. Use the declared module rank and actual comparison maps, not ranks of guessed carriers.

Binding scope for every child: [all version-1 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#029-core-subobjects-modules-r-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T095](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T074, T077](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T013](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T096 Complete every public object/result and constructor of `cat.core_subobjects_modules_r@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T097 Complete the morphisms and derived public-call bodies of `cat.core_subobjects_modules_r@1`.
  Use T096's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T098 Complete all remaining laws, comparisons and checked release of `cat.core_subobjects_modules_r@1`.
  Require T096 and T097. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsModulesR.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T080; lean-cas-dsl-leaves 029-core-subobjects-modules-r T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 99: T099, T100, T101

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_modules_r@0`.** Domain: Actual isomorphisms of the rational finite-dimensional, integer free and selected residue modules of Modules@0. Use fun.modules.rank: Core(Mod_R) -> Cardinals and fun.modules.annihilator: Core(Mod_R) -> Ideals(R) in Modules/Rank and Operations. Rank is the selected cardinal-valued Module.rank, equal to cardinality of a basis index set when the admitted basis/rank hypotheses apply. Matrix rank is its value on the domain of the actual image mono; finite natural dimension is the explicit finite-cardinal observation. Rank does not silently change codomain with the selected presentation; the restricted residue module over Z is torsion, not rank-one free.

Binding scope for every child: [all version-0 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035, T075](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T013](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T099 Complete every public object/result and constructor of `cat.core_modules_r@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T100 Complete the morphisms and derived public-call bodies of `cat.core_modules_r@0`.
  Use T099's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T101 Complete all remaining laws, comparisons and checked release of `cat.core_modules_r@0`.
  Require T099 and T100. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T038; lean-cas-dsl-leaves 030-core-modules-r T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 102: T102, T103, T104

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_modules_r@1`.** Domain: Finite integral presentations, including mixed free and torsion modules: rank, annihilator, torsion, actual normalized invariant-factor ideals, cardinality, actual Smith isomorphisms and selected comparison of endomorphisms. The polynomial module and derivative kernel use the same invariant functors when admitted. Neither a countable carrier nor a rank determines the annihilator or an isomorphism. Include Fitting ideals at this ordinary integral domain, not only when a later geometric consumer arrives.

Binding scope for every child: [all version-1 domain clauses and its 10 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`. Assertion members cover A01–A10 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T101](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T075](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T004](../003-arithmetic-lattice-foundations/tasks.md); [005 T013](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T102 Complete every public object/result and constructor of `cat.core_modules_r@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T103 Complete the morphisms and derived public-call bodies of `cat.core_modules_r@1`.
  Use T102's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T104 Complete all remaining laws, comparisons and checked release of `cat.core_modules_r@1`.
  Require T102 and T103. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T078; lean-cas-dsl-leaves 030-core-modules-r T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 105: T105, T106, T107

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_modules_r@2`.** Domain: Extend the invariant functors and their actual comparisons to the selected polynomial-coefficient presentations, including Fitting ideal transport, fibre dimension and local freeness of #9. Co-develop the needed selected ideal extension, scalar change and localization/residue maps, not the whole later geometric API. Smith comparisons apply only on admitted PID domains, never by passage to a fraction field to classify arbitrary polynomial modules. Preserve every original selected research invariant and actual isomorphism/decomposition map, using the elementary integral comparison already required at @1.

Binding scope for every child: [all version-2 domain clauses and its 12 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#030-core-modules-r-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`. Assertion members cover A01–A12 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T104](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T075](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T004](../003-arithmetic-lattice-foundations/tasks.md); [005 T013](../005-catalogue-foundation-and-release/tasks.md); [007 T004](../007-scheme-and-stack-geometry/tasks.md); [009 T002, T003, T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T105 Complete every public object/result and constructor of `cat.core_modules_r@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T106 Complete the morphisms and derived public-call bodies of `cat.core_modules_r@2`.
  Use T105's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T107 Complete all remaining laws, comparisons and checked release of `cat.core_modules_r@2`.
  Require T105 and T106. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreModulesR.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T121; lean-cas-dsl-leaves 030-core-modules-r T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 108: T108, T109, T110

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.algebras@0`.** Domain: The actual selected commutative base ring and structure map R -> A, initially the polynomial and multivariate polynomial algebras over Q and C required by the source, and the registered scalar-extension examples. Use obj.algebras.polynomials/mv_polynomials/scalar_extension and fun.algebras.forget in Algebra/Algebras, and the named coefficient-map algebras in NamedCommutativeRings. Formal placements are settled by their actual structure and need no invented computational call. When a computation demands the actual constants or coefficient maps, preserve the selected morphism and ring parent.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T021](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T108 Complete every public object/result and constructor of `cat.algebras@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Algebras.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T109 Complete the morphisms and derived public-call bodies of `cat.algebras@0`.
  Use T108's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Algebras.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T110 Complete all remaining laws, comparisons and checked release of `cat.algebras@0`.
  Require T108 and T109. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Algebras.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T045; lean-cas-dsl-leaves 035-algebras T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 111: T111, T112, T113

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.algebras@1`.** Domain: For arbitrary selected commutative R-algebra structure maps R→A and R→B on the admitted finite polynomial presentations, the pushout has both actual maps and their equality on R. For supplied maps to C agreeing on R, return the unique algebra map from the pushout; for unequal restrictions reject before descent. Base change must transport relation coefficients through the supplied base map and retain the quotient projection; no reduction, radicalization, or field-of-fractions coercion. The same selected pushout realizes the affine fibre product. In particular R=ℚ[t], A=ℚ[x] with t↦x², and S=ℚ with t↦0 give ℚ[x]/(x²), whereas t↦x gives ℚ[x]/(x).

Binding scope for every child: [all version-1 domain clauses and its 9 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#035-algebras-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`. Assertion members cover A01–A09 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T110](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T021](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T017](../005-catalogue-foundation-and-release/tasks.md); [007 T002](../007-scheme-and-stack-geometry/tasks.md); [009 T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T111 Complete every public object/result and constructor of `cat.algebras@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Algebras.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T112 Complete the morphisms and derived public-call bodies of `cat.algebras@1`.
  Use T111's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Algebras.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T113 Complete all remaining laws, comparisons and checked release of `cat.algebras@1`.
  Require T111 and T112. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Algebras.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Algebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T112; lean-cas-dsl-leaves 035-algebras T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 114: T114, T115, T116

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_groups@0`.** Domain: Formal interface required: Groups; the registered category of arrows of groups in Algebra/Subgroups.lean, actual homomorphism endpoints and commutative squares, fun.arrows_groups.kernel and meth.group_arrow_kernel. Return the actual subgroup and its inclusion, and the induced kernel map on a square, with its compatibility data.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035, T082](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T006, T009](../009-algebraic-category-catalogue/tasks.md).

- [ ] T114 Complete every public object/result and constructor of `cat.arrows_groups@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T115 Complete the morphisms and derived public-call bodies of `cat.arrows_groups@0`.
  Use T114's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T116 Complete all remaining laws, comparisons and checked release of `cat.arrows_groups@0`.
  Require T114 and T115. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T067; lean-cas-dsl-leaves 039-arrows-groups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 117: T117, T118, T119

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_groups@1`.** Domain: The homomorphisms induced on finite discriminant modules and supported integral matrix-group actions in #8. Supply kernel/image, normal quotient comparison and specified preimage operations; arbitrary infinite group homomorphism search is not admitted.

Binding scope for every child: [all version-1 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#039-arrows-groups-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T116](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T082](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T007, T010, T054](../003-arithmetic-lattice-foundations/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T006, T009](../009-algebraic-category-catalogue/tasks.md).

- [ ] T117 Complete every public object/result and constructor of `cat.arrows_groups@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T118 Complete the morphisms and derived public-call bodies of `cat.arrows_groups@1`.
  Use T117's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T119 Complete all remaining laws, comparisons and checked release of `cat.arrows_groups@1`.
  Require T117 and T118. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsGroups.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T124; lean-cas-dsl-leaves 039-arrows-groups T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 120: T120, T121, T122

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_groups@0`.** Domain: Formal interface required: Groups and Arrows(Groups); the registered subobject category in Algebra/Subgroups.lean, actual subgroup inclusion and ambient group, fun.subobjects_groups.domain and fun.subobjects_groups.inclusion. Implement the required existing subgroup computations, including cardinality, finiteness, abelianness and commutativity at the selected forms, using the supplied subgroup and inclusion. Execute the independent finite coset continuation: distinct left/right projections for a nonnormal subgroup, two double-coset classes of different sizes, the actual descents and nontrivial stabilizer; reject a group quotient by the nonnormal subgroup and a noninvariant factor.

Binding scope for every child: [all version-0 domain clauses and its 7 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`. Assertion members cover A01–A07 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T086](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T006, T009](../009-algebraic-category-catalogue/tasks.md).

- [ ] T120 Complete every public object/result and constructor of `cat.subobjects_groups@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T121 Complete the morphisms and derived public-call bodies of `cat.subobjects_groups@0`.
  Use T120's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T122 Complete all remaining laws, comparisons and checked release of `cat.subobjects_groups@0`.
  Require T120 and T121. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T068; lean-cas-dsl-leaves 040-subobjects-groups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 123: T123, T124, T125

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_groups@1`.** Domain: The #8 selected subgroup operations and action data for finite discriminant groups and the admitted integral matrix groups. The isotropic subgroup locus, actual orbit/stabilizer and selected coset comparisons arise from the stated gluing/cusp sources. No Sylow or composition-series census is an initial requirement.

Binding scope for every child: [all version-1 domain clauses and its 11 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#040-subobjects-groups-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`. Assertion members cover A01–A11 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T122](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T086](../001-catalogue-inputs-for-the-cas/tasks.md); [003 T007, T010, T054](../003-arithmetic-lattice-foundations/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T006, T009](../009-algebraic-category-catalogue/tasks.md).

- [ ] T123 Complete every public object/result and constructor of `cat.subobjects_groups@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T124 Complete the morphisms and derived public-call bodies of `cat.subobjects_groups@1`.
  Use T123's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T125 Complete all remaining laws, comparisons and checked release of `cat.subobjects_groups@1`.
  Require T123 and T124. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsGroups.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T108; lean-cas-dsl-leaves 040-subobjects-groups T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 126: T126, T127, T128

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.ideals_r@0`.** Domain: Start with the selected integer and finite residue rings, their ideals, normalized integer principal generators and arbitrary finite families of integer elements (including empty families, zero elements, permutations and repeats). Include the actual ideal from the restricted residue-module annihilator, ideal inclusion/equality, generated-ideal/free-cover interface, normalized generator choice and the selected extension/quotient maps. Use native Sage ideal routines and the actual free-module presentations; an integer generator may encode the ideal only through the declared mathematical representation.

Binding scope for every child: [all version-0 domain clauses and its 13 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`. Assertion members cover A01–A13 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T048, T068, T069, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T126 Complete every public object/result and constructor of `cat.ideals_r@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.IdealsR.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T127 Complete the morphisms and derived public-call bodies of `cat.ideals_r@0`.
  Use T126's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.IdealsR.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T128 Complete all remaining laws, comparisons and checked release of `cat.ideals_r@0`.
  Require T126 and T127. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.IdealsR.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T063; lean-cas-dsl-leaves 047-ideals-r T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 129: T129, T130, T131

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.ideals_r@1`.** Domain: The exact polynomial ideals of #9 and the selected polynomial presentations: membership/equality, quotient, generating relations, Gröbner reduction with selected order, actual maps used by affine equations, polynomial-map ideal contraction for the selected localizations, Jacobian and elimination/saturation constructions. A choice of generators does not change the ideal. No unsupported general primary decomposition promise.

Binding scope for every child: [all version-1 domain clauses and its 18 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#047-ideals-r-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`. Assertion members cover A01–A18 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T128](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T048, T068, T069, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [007 T002, T004](../007-scheme-and-stack-geometry/tasks.md); [009 T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T129 Complete every public object/result and constructor of `cat.ideals_r@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.IdealsR.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T130 Complete the morphisms and derived public-call bodies of `cat.ideals_r@1`.
  Use T129's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.IdealsR.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T131 Complete all remaining laws, comparisons and checked release of `cat.ideals_r@1`.
  Require T129 and T130. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.IdealsR.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IdealsR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T109; lean-cas-dsl-leaves 047-ideals-r T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 132: T132, T133, T134

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.quotients_modules_r@0`.** Domain: Modules/Operations: quotient category; fun.arrows_modules.cokernel, fun.arrows_modules.coimage, fun.quotients_modules.projection and codomain. Start with finite-dimensional rational modules and the named integer residue quotients ℤ↠ℤ/n, including n=1, with the actual rank-one cover and its mediator for a supplied generator (see CyclicModules@0); co-develop with module arrows/subobjects. Retain actual projection, source, codomain and induced maps.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T075, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T132 Complete every public object/result and constructor of `cat.quotients_modules_r@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T133 Complete the morphisms and derived public-call bodies of `cat.quotients_modules_r@0`.
  Use T132's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T134 Complete all remaining laws, comparisons and checked release of `cat.quotients_modules_r@0`.
  Require T132 and T133. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T064; lean-cas-dsl-leaves 048-quotients-modules-r T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 135: T135, T136, T137

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.quotients_modules_r@1`.** Domain: All selected finitely presented integral modules, including mixed free/torsion quotients and invariant/coinvariant projections, actual relation data, representatives and selected free sections of torsion-free quotients. Use actual quotient and descent, not a reconstructed finite group or arbitrary splitting. Retain the selected polynomial module quotient when its ℚ-linear maps are admitted.

Binding scope for every child: [all version-1 domain clauses and its 8 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`. Assertion members cover A01–A08 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T134](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T075, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T135 Complete every public object/result and constructor of `cat.quotients_modules_r@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T136 Complete the morphisms and derived public-call bodies of `cat.quotients_modules_r@1`.
  Use T135's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T137 Complete all remaining laws, comparisons and checked release of `cat.quotients_modules_r@1`.
  Require T135 and T136. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T089; lean-cas-dsl-leaves 048-quotients-modules-r T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 138: T138, T139, T140

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `cat.quotients_modules_r@2`.** Domain: Extend the ordinary quotient, relation and induced-map calculus to the admitted polynomial-coefficient presentations and later #7–#9 continuations. The mixed integral module and its ordinary torsion-free quotient, chosen splitting and coinvariant projection are already @1. The specified derived observations use their actual complexes.

Binding scope for every child: [all version-2 domain clauses and its 9 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#048-quotients-modules-r-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`. Assertion members cover A01–A09 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [009 T137](../009-algebraic-category-catalogue/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T075, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005, T010, T011](../009-algebraic-category-catalogue/tasks.md).

- [ ] T138 Complete every public object/result and constructor of `cat.quotients_modules_r@2`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T139 Complete the morphisms and derived public-call bodies of `cat.quotients_modules_r@2`.
  Use T138's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T140 Complete all remaining laws, comparisons and checked release of `cat.quotients_modules_r@2`.
  Require T138 and T139. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsModulesR.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsModulesR.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T125; lean-cas-dsl-leaves 048-quotients-modules-r T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 141: T141, T142, T143

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Fun(BG,Sets)@0`.** Domain: Finite G and finite X with a selected action, actual equivariant maps, finite orbits and stabilizers, and finite free/cofree constructions. Execute finite-action-restriction-v0.cas in addition to group-actions-v0.cas, including its nonabelian S₃ free/cofree unit, counit, actual transpose, triangle and map-action controls, and orbit/fixed induced-map controls. These require the existing native constructions without public enumeration admission; repair both identified native callers before the action version is complete.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#074-group-actions-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T013, T015](../005-catalogue-foundation-and-release/tasks.md); [009 T006](../009-algebraic-category-catalogue/tasks.md).

- [ ] T141 Complete every public object/result and constructor of `Fun(BG,Sets)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T142 Complete the morphisms and derived public-call bodies of `Fun(BG,Sets)@0`.
  Use T141's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T143 Complete all remaining laws, comparisons and checked release of `Fun(BG,Sets)@0`.
  Require T141 and T142. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.GroupActionsSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupActionsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T142; lean-cas-dsl-leaves 074-group-actions-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 144: T144, T145, T146

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `AlgAss(R)@0`.** Domain: Finite free algebras with supplied multiplication table, polynomial/free associative algebras on finite generators and finite homogeneous pieces of tensor/exterior/symmetric algebras. For the already admitted cyclic integral presentations (Modules@1), include the symmetric algebra quotient and its induced maps, and the actual divided-power relation quotient, homogeneous points/products and induced degree maps. Actual algebra maps and the selected coefficient structure. The finite-free subdomain is usable with Modules@0 before the integral extension is completed.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#075-associative-unital-algebras-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005, T012](../009-algebraic-category-catalogue/tasks.md).

- [ ] T144 Complete every public object/result and constructor of `AlgAss(R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T145 Complete the morphisms and derived public-call bodies of `AlgAss(R)@0`.
  Use T144's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T146 Complete all remaining laws, comparisons and checked release of `AlgAss(R)@0`.
  Require T144 and T145. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.AssociativeUnitalAlgebras.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AssociativeUnitalAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T143; lean-cas-dsl-leaves 075-associative-unital-algebras T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 147: T147, T148, T149

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Bialg(R)@0`.** Domain: Finite monoid and group algebras over ℤ, ℚ and admitted finite fields, including selected monoid/group morphisms and coefficient maps. Use the actual coefficient inclusion r↦r[1_M]. Linear extension of f sums coefficients over each target-label fibre, including noninjective f. Keep the actual tensor codomain and its map action, so coalgebra preservation means Δ_B F(f)=(F(f)⊗F(f))Δ_A and ε_B F(f)=ε_A, with the selected tensor comparisons. The group-like submonoid of a selected monoid algebra retains its inclusion, unit, counit and actual map on group-likes; both transposes are the generic adjunction compositions, not a second evaluator.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#076-bialgebras-and-hopf-algebras-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T017](../005-catalogue-foundation-and-release/tasks.md); [009 T012](../009-algebraic-category-catalogue/tasks.md).

- [ ] T147 Complete every public object/result and constructor of `Bialg(R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T148 Complete the morphisms and derived public-call bodies of `Bialg(R)@0`.
  Use T147's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T149 Complete all remaining laws, comparisons and checked release of `Bialg(R)@0`.
  Require T147 and T148. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.BialgebrasAndHopfAlgebras.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BialgebrasAndHopfAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T144; lean-cas-dsl-leaves 076-bialgebras-and-hopf-algebras T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 150: T150, T151, T152

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Graded(Mod_R)@0`.** Domain: Finite-support families of finite-dimensional field modules and finitely presented integral modules, including torsion pieces arising from Filtered(Mod_R)@0. Co-develop the latter with Modules@1 and its actual quotients; do not require a homogeneous free basis for a torsion piece. An index outside the displayed support has the zero module. The finite support of a family and the finite support of a point in a direct sum are distinct. In particular the tensor algebra on a nonzero finite free module over ℚ has nonzero pieces in unbounded degrees.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#078-graded-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [009 T004, T005, T012](../009-algebraic-category-catalogue/tasks.md).

- [ ] T150 Complete every public object/result and constructor of `Graded(Mod_R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.GradedModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T151 Complete the morphisms and derived public-call bodies of `Graded(Mod_R)@0`.
  Use T150's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.GradedModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T152 Complete all remaining laws, comparisons and checked release of `Graded(Mod_R)@0`.
  Require T150 and T151. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.GradedModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GradedModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T146; lean-cas-dsl-leaves 078-graded-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 153: T153, T154, T155

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Filtered(Mod_R)@0`.** Domain: Finite increasing filtrations by selected submodules of finite-dimensional vector spaces and finitely presented integral modules, including finite free ambients without compatible bases and nonsplit flags. Use the actual ordinary inclusion and quotient interfaces; a selected split-frame comparison is only available when supplied and admitted. In particular 2ℤ⊂ℤ and 4ℤ⊂ℤ have degree-one quotients ℤ/2 and ℤ/4. Doubling is filtered from the former to the latter, and the identity is filtered in the reverse direction but not in the forward direction. Their induced degree-one maps and composites are required by graded-filtered-v0.cas; reject the forward carrier identity.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#079-filtered-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [009 T004, T005, T012](../009-algebraic-category-catalogue/tasks.md).

- [ ] T153 Complete every public object/result and constructor of `Filtered(Mod_R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.FilteredModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T154 Complete the morphisms and derived public-call bodies of `Filtered(Mod_R)@0`.
  Use T153's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.FilteredModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T155 Complete all remaining laws, comparisons and checked release of `Filtered(Mod_R)@0`.
  Require T153 and T154. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.FilteredModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FilteredModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T147; lean-cas-dsl-leaves 079-filtered-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 156: T156, T157, T158

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Super(Mod_R)@0`.** Domain: Finite free modules with selected even and odd components over the admitted commutative rings (including ℤ/2), finite free superalgebras with actual multiplication, and exterior algebra with parity grading. Retain the selected module/algebra tensor maps, not merely their dimensions or signed basis products. The independent graded-filtered-v0.cas exercises the actual symmetry between the rank-one and rank-two exterior algebra tensors, both inverse composites, its naturality under even exterior extensions, characteristic-two exterior products, and the actual parity-module tensor with a nonzero even projection of an odd-odd pure tensor. Reject the protected parity-changing map.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#080-super-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T017](../005-catalogue-foundation-and-release/tasks.md); [009 T012](../009-algebraic-category-catalogue/tasks.md).

- [ ] T156 Complete every public object/result and constructor of `Super(Mod_R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SuperModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T157 Complete the morphisms and derived public-call bodies of `Super(Mod_R)@0`.
  Use T156's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SuperModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T158 Complete all remaining laws, comparisons and checked release of `Super(Mod_R)@0`.
  Require T156 and T157. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SuperModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SuperModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T148; lean-cas-dsl-leaves 080-super-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 159: T159, T160, T161

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Ch(Mod_R)@0`.** Domain: Bounded complexes of finite free modules over ℤ and admitted exact fields, and bounded complexes of finitely presented ℤ-modules (including nonfree terms, not only their resolutions). Include the selected finite integral free resolutions and their actual augmentation maps. Admit all differential and chain-map equations on the finite generators of the actual source terms; omitted degrees are zero. Admit a cycle by its kernel membership, not by a chosen representative of a quotient. Ordinary cochain comparison by index reversal retains degree and sign conventions.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#081-complexes-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [009 T010, T011](../009-algebraic-category-catalogue/tasks.md).

- [ ] T159 Complete every public object/result and constructor of `Ch(Mod_R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T160 Complete the morphisms and derived public-call bodies of `Ch(Mod_R)@0`.
  Use T159's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T161 Complete all remaining laws, comparisons and checked release of `Ch(Mod_R)@0`.
  Require T159 and T160. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.ComplexesModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T149; lean-cas-dsl-leaves 081-complexes-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 162: T162, T163, T164

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Fun(BG,Mod_R)@0`.** Domain: Finite groups acting on admitted finite free modules and all finitely presented integral modules, including torsion, with supplied exact generator-image action and relation compatibility. Use actual finite action maps, not generic representation classification. The independent fixture checks the integral permutation module and the sign action on ℤ/4 versus trivial action on ℤ/2, including the actual opposite invariant/coinvariant maps and adjunction round trips. The same fixture checks sign⊗sign and sign⊗trivial over ℤ, an actual negation tensor map, the transported action and doubling arrow along ℤ→𝔽₂, and the noninvertible invariant base-change factor.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#084-group-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [009 T004, T005, T008](../009-algebraic-category-catalogue/tasks.md).

- [ ] T162 Complete every public object/result and constructor of `Fun(BG,Mod_R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.GroupModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T163 Complete the morphisms and derived public-call bodies of `Fun(BG,Mod_R)@0`.
  Use T162's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.GroupModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T164 Complete all remaining laws, comparisons and checked release of `Fun(BG,Mod_R)@0`.
  Require T162 and T163. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.GroupModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/GroupModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T150; lean-cas-dsl-leaves 084-group-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 165: T165, T166, T167

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `CyclicModules(R)@0`.** Domain: The named integer residue modules, including modulus 1, and the ordinary regular/free rank-one and zero modules over the admitted rings. Retain their actual carrier maps and cyclicity evidence. No algorithm for deciding cyclicity of arbitrary modules is asserted.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#085-cyclic-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T075, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T165 Complete every public object/result and constructor of `CyclicModules(R)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.CyclicModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T166 Complete the morphisms and derived public-call bodies of `CyclicModules(R)@0`.
  Use T165's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.CyclicModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T167 Complete all remaining laws, comparisons and checked release of `CyclicModules(R)@0`.
  Require T165 and T166. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.CyclicModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CyclicModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T154; lean-cas-dsl-leaves 085-cyclic-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 168: T168, T169, T170

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `Torsors(G)@0`.** Domain: Finite explicitly admitted groups and nonempty finite labeled free transitive actions. Compute the selected regular action, its torsor refinement, equivariant maps and the actual comparison in both directions. No general group action search or implicit basepoint choice. The property requires the actual action comparison to be invertible, not simply transitivity. Reject the restricted regular C₂ action along C₄→C₂: its stabilizer at each point is {0,2}, and each transporter fibre has two elements. The empty action is not a torsor even though its action comparison is an isomorphism of empty sets.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#086-torsors-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T013, T015](../005-catalogue-foundation-and-release/tasks.md); [009 T006](../009-algebraic-category-catalogue/tasks.md).

- [ ] T168 Complete every public object/result and constructor of `Torsors(G)@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Torsors.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T169 Complete the morphisms and derived public-call bodies of `Torsors(G)@0`.
  Use T168's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Torsors.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T170 Complete all remaining laws, comparisons and checked release of `Torsors(G)@0`.
  Require T168 and T169. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Torsors.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Torsors.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T155; lean-cas-dsl-leaves 086-torsors T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 171: T171, T172, T173

Paths: LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/RingTheory/**, LeanCategories/CategoryTheory/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/009-algebraic-category-catalogue/**, :(glob)records/timing/**

**Complete version delivery: `AbelianGroups@0`.** Domain: Selected finite abelian groups, free groups' abelianizations and direct sums of named finite cyclic groups and finitely generated free abelian groups. Include the actual C₂⊕C₂, ℤ⊕C₂ and unit/counit/mediator maps required by the native sources. Include the historical finite coequalizer demand for zero and doubling from C₂ to C₄, with actual projection and mediator, equal projected maps and distinct original maps. For the mixed presentation domain co-develop the integral presented-module image, quotient, lift and map calculus of Modules@1 (finite free inputs from @0); no finite enumeration or general infinite-group word-problem solver.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#088-abelian-groups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T082](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T017](../005-catalogue-foundation-and-release/tasks.md); [009 T006, T007](../009-algebraic-category-catalogue/tasks.md).

- [ ] T171 Complete every public object/result and constructor of `AbelianGroups@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T172 Complete the morphisms and derived public-call bodies of `AbelianGroups@0`.
  Use T171's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T173 Complete all remaining laws, comparisons and checked release of `AbelianGroups@0`.
  Require T171 and T172. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.AbelianGroups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AbelianGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T157; lean-cas-dsl-leaves 088-abelian-groups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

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
