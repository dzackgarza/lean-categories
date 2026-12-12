# Tasks: Classifier foundation, proof-carrying registry and catalogue release

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[data-model.md](data-model.md), [quickstart.md](quickstart.md)

**Tests**: required. Each task's acceptance is assertions in the named test module, through the
registered declarations (constitution E2). Each task applies plan.md Contract F.

Paths are relative to `LeanCategories/`, except `README.md`, `FOUNDATIONS.md`, `justfile`,
`scripts/` and `Integration/` at the repository root. `Reg/` is `Catalogue/Registry/`. `Sem/` is
`Catalogue/Semantics/`.

## Format: `[ID] [P?] [Story] Description`

`[P]` marks a task whose drafting can run beside its neighbours; Lean checks run one at a time
(constitution E10). Inputs from other features are cited as "001 Tnnn".

## Execution order

Use the [repository-wide Spec Kit execution order](../002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
under constitution M11. The task IDs here are the implementation units and their checkboxes
own completion. The phase headings group related requirements, not a competing scheduler.
Do the exact prerequisites of the selected task first, in their owning features. Definitions
precede independent proof work, including across features. Each task records its search at its issue first (Contract F).

## Phase 1: Classifiers (US1, #30)

- [x] T001 [US1] FR-001, FR-002: give the classifier an ambient-model interface with the strict
  2-category of Mathlib categories as its realization (`data-model.md` `Classifier.model`);
  make `PropertyClassifier` the abbreviation over `Classifier` with `full`, `faithful` and
  `replete` (`data-model.md` `PropertyClassifier.replete`), and prove that
  `Classifier.ofProperty P` is one; state property, structure and stuff as cumulative classes
  of the classifying fibre. Files: `CategoryTheory/OneCat/{Universes,Classifier}.lean`.
  Decisions: D1, D2. Acceptance in a new `CategoryTheory/OneCat/ClassifierTests.lean`: the
  commutativity classifier of magmas is a property classifier; the forgetful functor of unital
  magmas with inverse is faithful and not full (the counterexample of D3).
- [x] T002 [US1] FR-003: prove the universal property of `reindex` from Mathlib
  `CategoricalPullback.functorEquiv`, the identity and composition equivalences as theorems in
  place of the structures `ReindexIdIso`, `ReindexCompIso`, and pullback pasting; add
  `ClassifierSquare` with its actual `CatCommSq` (`data-model.md` `ClassifierSquare.iso`) and
  its composition. Files: `CategoryTheory/OneCat/{Reindex,CategoricalPullback}.lean`.
  Acceptance in a new `CategoryTheory/OneCat/ReindexTests.lean`: reindexing commutativity of
  magmas along groups gives commutative groups by a proved equivalence; the composite square's
  2-cell is the pasting of its two 2-cells.
- [x] T003 [US1] FR-004: declare the arrow and diagram objects,
  $\operatorname{Op}_n(\mathcal E)$, the diagram-extension classifier of a boundary-extension
  datum and the operadic matching hook with its named $A_\infty$ model, instantiated by
  associativity and its pentagon. Files: new
  `CategoryTheory/OneCat/{OperationClassifier,DiagramExtension,OperadicMatching}.lean`. Decision:
  D4. Acceptance in a new `CategoryTheory/OneCat/OperationClassifierTests.lean`:
  $\operatorname{Op}_2(\mathbf{Set})$ is equivalent to `MagmaCat`; the associativity extension
  classifier over it is equivalent to `Semigrp`.
- [x] T004 [US1] FR-005: prove $\operatorname{Alg}_{E_1}(\mathbf{Set}) \simeq \mathbf{Mon}$ through
  `monTypeEquivalenceMon` and the pseudomonoid case with strong monoidal 1-morphisms; prove the
  role components equivalent to `MagmaCat`; build the two-operation pullback over
  $\mathbf{Set}$ and rings as its iterated refinement; host the inverse classifier on monoids and
  prove $\mathbf{Grp} \to \mathbf{Mon}$ fully faithful. Files:
  `Algebra/Concrete/Magmas.lean`, `CategoryTheory/OneCat/Classifier.lean`. Decisions: D3, D5.
  Acceptance in a new `Algebra/Concrete/GroundingTests.lean`: the two equivalences elaborate;
  an involutive unary operation on a monoid that is not an inverse is refused as a group.
  Completed at `f784ed84f492849985252b1ad127419ca307fe6f`; independent non-author review
  returned **aligned** (issue comment `7408220931`). Owner-sdd run `c4bda62e` **delivered**.
- [x] T005 [US1] FR-006: refuse a second classifier row with the same classifier and host; record
  the fourteen collisions of #30 as fixtures; define the lattice-poset classifiers of #30 from
  their operations. Files: `Reg/Semantic.lean`. Acceptance in a new
  `Reg/ClassifierIdentityTests.lean`: each fixture registers once and its second spelling is an
  alias; a duplicate is refused.
  Completed at `415939798ab58e12643b93cfe73edfdc93d0b982`; independent non-author review
  returned **aligned** in `docs/evidence/feature-005-t005/independent-review-aligned.md`.
  #30 and all later tasks remain open.

## Phase 2: The proof-carrying registry (US2, #31, #4)

- [ ] T006 [US2] FR-007: add the denotation witness to every category and functor row
  (`data-model.md` category and functor rows `denotation`) and a generic evaluator of the
  expression language with no identifier case split; constructor expressions evaluate; endpoints
  are compared by equivalence. Files: `Catalogue/{Syntax,Interpretation,Realization}.lean`,
  `Reg/Entry.lean`, `Reg/Semantic.lean`. Acceptance in a new `Reg/InterpretationTests.lean`:
  every row of the snapshot evaluates with its witness; the expression of graded finite rings
  evaluates (#4, transferred requirement 1).
- [ ] T007 [US2] FR-008: `canonicalize` with its rewrite certificate under proved termination and
  confluence, non-committal otherwise; chosen hosts as initial objects or named sections;
  refusal of alias cycles and of dangling references, which end the structural projection.
  Files: `Reg/Semantic.lean`, `Catalogue/Syntax.lean`. Acceptance in
  `Reg/InterpretationTests.lean`: a dangling reference is refused at registration and a
  projection through it stops with no route.
- [ ] T008 [US2] FR-009: add 2-cell, diagram, filler, equivalence and operadic-algebra
  expressions (`data-model.md` `CategoryExpr` constructors) with their evaluation relative to a
  realization. Files: `Catalogue/{Syntax,Interpretation}.lean`. Acceptance in
  `Reg/InterpretationTests.lean`: the pentagon of T003 is a filler expression that evaluates.
- [ ] T009 [US2] FR-010: validate at registration the declaration, the host, the family
  parameters and variance, the functor endpoints, the transport policy, the aliases and the
  presentation equivalences; record the total and the leg of each classifier row
  (`data-model.md` `ClassifierEntry.total`, `.leg`); register `clf.division` by reindexing along
  rings to the two-operation category (#4, transferred requirement 3); put the presentation
  equivalences in the snapshot. Files: `Reg/{Entry,Semantic,Snapshot}.lean`. Acceptance in
  `Reg/SnapshotTests.lean`: a consumer rebuilds the pullback of a refinement from the snapshot
  alone; a classifier row with no leg is refused.
  Acceptance also includes the two-operation/division classifier and actual operation projections, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).

## Phase 3: Constructors and families (US3, #54)

- [ ] T010 [US3] FR-011: give every constructor its typed declaration (`data-model.md`
  `ConstructorEntry.parameters`, `.hypotheses`, `.onMorphisms`, `.evaluator`); express
  $\operatorname{Subobjects}(\mathbf{Set})$, slices, coslices, arrow categories and categories of
  elements as generic constructor values; keep $\operatorname{Aut}_{\mathcal C}(X)$ a value of a
  generic assignment. Inputs: 001 T035, 001 T086. Files: `Catalogue/Constructors.lean`,
  `Sem/ConstructorRegistration.lean`, `Reg/Entry.lean`. Acceptance in a new
  `Reg/ConstructorTests.lean`: each example elaborates through the generic constructor and its
  export reconstructs it; the coslice of `Cat` at the point is not a compatibility host.
  Acceptance also includes the Sets exponential variance, singleton naturality and fixed-size subset functor on the wide mono subcategory, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T011 [US3] FR-012: declare the families of FR-012 as Grothendieck constructions with typed
  parameters and variance (`data-model.md` `CategoryFamilyEntry.base`, `.variance`,
  `.fibration`), the comparison of left $R$-modules with $\operatorname{Bimodules}(R, \mathbb Z)$,
  and the convention of $\operatorname{Modules}(R)$. Inputs: 001 T056. Files:
  `Catalogue/FamilyFibration.lean`, `Sem/Modules/CatalogueRegistration.lean`,
  `Sem/FibrationRegistration.lean`. Decisions: D6, D7. Acceptance in a new
  `Sem/Modules/FamilyTests.lean`: $\operatorname{VectorSpaces}(\mathbb C)$ and
  $\operatorname{Bimodules}(\mathbb C, \mathbb C)$ are distinct applications;
  $\operatorname{VectorSpaces}(\mathbb Q)$ projects to the left modules over $\mathbb Q$.
  Acceptance also includes the ordered commuting scalar actions and scalar-change families, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T012 [US3] FR-013: resolve composed and refined heads at their exact host; the five
  fixtures of #54 (`Cellular`, `Stratified`, `Supercocommutative`, `Supercommutative`,
  `WellGenerated`) resolve or report the named missing declaration. Files: `Reg/Semantic.lean`.
  Acceptance in `Reg/ConstructorTests.lean`: finite-dimensional vector spaces over $K$ resolve to
  the finite-rank classifier on $\operatorname{VectorSpaces}(K)$; a weaker host is refused.

## Phase 4: Operations and methods (US4, #28, #53)

- [ ] T013 [US4] FR-014: register $\operatorname{card}$ on $\operatorname{Core}(\mathbf{Set})$ as
  the one cardinality with its finite restriction, index on arrow-category objects, the
  bitorsor of $\operatorname{Isom}_{\mathcal C}(X, Y)$ with both transporters, the
  underlying-object functors, commutativity as a functor on cores and `is_abelian` as its
  composite. Inputs: 001 T005. Files: `Sem/Foundation/Cardinality.lean`,
  `Sem/Algebra/Automorphisms.lean`, `Sem/Algebra/Catalogue/Magmas.lean`. Acceptance in a new
  `Sem/OperationTests.lean`: $|(\mathbb Z/2)^4| = 16$ through the route from modules; the domain
  transporter satisfies $\sigma \circ (\sigma^{-1} \circ \tau) = \tau$; additive and
  multiplicative commutativity of a ring are distinct rows.
  Acceptance also includes the selected transporter and inverse comparisons, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T014 [US4] FR-015: make the method row name a normalized functor expression
  (`data-model.md` `MethodEntry.semantic`); refuse a row that does not typecheck; inherit only
  along structural functors; record the cells that relate parallel routes. Files:
  `Reg/{Entry,Semantic}.lean`. Decisions: D8, D9. Acceptance in `Sem/OperationTests.lean`: the
  free functor from sets to commutative rings grants no `factor`; two routes related by a
  registered cell carry that cell.

## Phase 5: The standard vocabulary (US5, #41)

- [ ] T015 [US5] FR-016: register adjunctions with unit, counit and triangle identities
  (`data-model.md` `AdjunctionEntry.unit`, `.counit`, `.triangles`), free objects as initial
  objects of comma categories, essential-image factorizations, restriction and corestriction,
  and mates, over Mathlib `Adjunction`, `StructuredArrow`, `Functor.toEssImage` and `mateEquiv`.
  Files: `Reg/Entry.lean`, a new `Sem/Vocabulary/Adjunctions.lean`. Acceptance in a new
  `Sem/Vocabulary/VocabularyTests.lean`: the free–forgetful adjunction of modules satisfies its
  triangle identities; the essential image of a fully faithful functor is replete.
  Acceptance also includes both scalar-change adjunctions and their natural bijections and triangles, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T016 [US5] FR-016: register reflective and coreflective localizations with recognition by
  the unit (`data-model.md` `ReflectiveLocalizationEntry.recognition`), sheafification as the
  reflective localization of Mathlib, and stackification ([FOUNDATIONS.md](../../FOUNDATIONS.md)
  Thm. 31.5). Files: a new `Sem/Vocabulary/Localizations.lean`, `CategoryTheory/Sites/`.
  Acceptance in `Sem/Vocabulary/VocabularyTests.lean`: a presheaf is a sheaf exactly when the
  unit at it is an isomorphism.
- [ ] T017 [US5] FR-016: register the free-algebra catalogue (free monoid, group, abelian group,
  module, tensor algebra, free associative and commutative algebra, symmetric algebra, free
  operadic algebra), the monoid-algebra functor with the group-like adjunction and the
  recognition theorem of its essential image under the connected-base hypothesis, and the
  free-module functor as a strong symmetric monoidal functor. Files: `Algebra/FreeAlgebras.lean`,
  a new `Sem/Vocabulary/FreeAlgebras.lean`. Acceptance in `Sem/Vocabulary/VocabularyTests.lean`:
  the group algebra of $\mathbb Z/2$ over $\mathbb Q$ is recognized; a basis condition alone is
  refused as a definition of a monoid algebra.
  Acceptance also includes the tensor, symmetric, exterior and divided-power maps and comparisons, monoid/group-algebra comultiplication, augmentation and antipode, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T018 FR-017: fold Amendments 18.1–18.6 of the first addendum of `FOUNDATIONS.md` into the
  places they name and delete the amendment list; the mathematics is unchanged
  (constitution M10). File: `FOUNDATIONS.md`. Acceptance: each amendment's content is at its
  named place, read against the amendment text.
  In the same change, replace the status sentence of §13 (before Definition 13.10) that names
  issue #62 as an open obligation: #62 is complete, and the general owner is
  `AugmentedGradedObject` (`LeanCategories/Modules/AugmentedObjects.lean`); state, from the
  source, which specialization and forgetful functors from it to the free covers, based modules
  and coordinates of `LeanCategories/Modules/TruncatedResolutions.lean` exist, and give each
  missing one its task in this feature.

## Phase 6: Vertical slices (US6, #29)

- [ ] T019 [US6] FR-018: the $\mathbb F_2^2$ slice and the $A_2$ slice through registered rows
  only. Inputs: T013. Files: a new `Sem/VerticalSliceTests.lean`. Acceptance: $|M| = 4$; the
  numbering and `nth` table of $M$; $\det G$ at the chosen frame; the radical and the isotropic
  vectors of $G$; $\det = 3$ and $|A_{A_2}| = 3$; a second Gram matrix $P^{\mathsf T} G P$ is an
  isometric object, not an equal one.

## Phase 7: Export and releases (US7, #4, #50, #51)

- [ ] T020 [US7] FR-019: generate the JSON and semantic DOT of D11 from `RegistrySnapshot`
  (`data-model.md` `ReleaseManifest.schemaVersion`, `.tag`, `.revision`, `.rows`) with a `just`
  recipe that reproduces them from a clean checkout; state the stable-ID policy of D10 in
  `README.md`. Files: a new `Tools/RegistryExport.lean`, `justfile`, `README.md`. Decisions:
  D10–D12. Acceptance: two runs on one revision give identical files; every edge has a kind.
- [ ] T021 FR-020: replace the README source tree by the current one; name
  `Catalogue/Syntax.lean`, `Catalogue/Registry/{Entry,Extension}.lean`,
  `Catalogue/{Interpretation,Realization}.lean` and the structural routes of
  `Catalogue/Registry/{Semantic,RouteDiscovery}.lean` in #53 §17; replace the README sentence
  that names the issue ledger as the execution state by the Spec Kit task lists (constitution
  M11). Files: `README.md`, the body of #53. Acceptance: every path in both resolves; the
  COMPLAINTS.md entry "README tree and issue #53 cite registry paths that no longer exist"
  closes with its evidence.
- [ ] T022 [US7] FR-021: cut the Foundation 0.1 release tag at a revision where T001–T021 and
  001 T042 hold and `just test` passes; record the tag and its export in #50. Inputs: T001–T021,
  001 T042. Decision: D13. Acceptance: `Integration/RegistryConsumer/` builds against the tag.
- [ ] T023 [US7] FR-021: cut the Lattice arithmetic 0.2 release tag at a revision where 003 T009
  and 003 T034 hold and `just test` passes; record it in #51. Inputs: T020, 003 T009, 003 T034.
  Decision: D13. Acceptance: the release export holds the rows of 003 N04, N05, N09 and N21.

## Phase 8: Certification, publication, milestone (US7, #4, #59)

- [ ] T024 [US7] FR-022: certify the complete catalogue: compute the generating diagram and its
  closure from the reflected registry and write the coverage report against the categories that
  FOUNDATIONS and the specifications of 001, 003 and 005–009 require; every missing category is
  a task of its owning feature before this task closes. Inputs: 001 T042, 003 T049, 006 T014,
  007 T020, 008 T017, 009 T014. Decision: D14. Acceptance: the report lists 0 required
  categories without a row.
- [ ] T025 [US7] FR-023: publish every definition module and card to Prove2Me with
  `scripts/publish_prove2me.py`: dry run, private run, then public run; the recipe selects the
  platform environment at publication and builds in a scratch checkout. Inputs: T024. Decision:
  D15. Acceptance: a rerun on an unchanged repository submits nothing; a probe theorem that
  imports a published definition compiles on the platform.
- [ ] T026 Milestone: `just test` passes on `main` with all tasks above landed; the spec's
  success-criteria table is measured at that revision. Performs no other work.

## Dependencies & Execution Order

- Phase 1 comes before Phase 2 (rows evaluate classifier totals). Phase 2 comes before Phases 3 and 4.
- T010 needs 001 T035 and 001 T086; T011 needs 001 T056; T013 needs 001 T005; T019 needs T013.
- T022 needs T001–T021 and 001 T042; T023 needs 003 T009 and 003 T034.
- T024 needs the milestones of 001, 003 and 006–009; T025 needs T024.

## Implementation Strategy

1. Phases 1–2: the classifier and the proof-carrying registry (MVP for US1, US2).
2. Phases 3–6: constructors, families, operations, vocabulary and slices.
3. Phase 7: the export and the two releases.
4. Phase 8: certification and publication.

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

### T006: Checked declaration interpretation

1. Give each required category, functor and constructor row its actual typed denotation and dependent inputs using the existing declaration machinery.

2. Evaluate composed constructors and functor actions uniformly, including object and arrow actions; use equivalences only where the mathematical interface declares them.

3. Prove denotation/export comparisons for the requested closure without identifier-specific evaluators.

### T007: Comparisons and normalization

1. State the admitted expression comparisons and their mathematical hypotheses.

2. Construct comparison maps and composites from declared cells; shared endpoints do not license rewriting.

3. Prove the required identity/composition/termination or confluence facts at their actual scope; leave unlicensed equalities undecided.

### T008: Higher expression constructors

1. Expose the typed inputs of the required 2-cell, diagram, filler and equivalence constructors.

2. Define their actions on public component maps through existing categorical constructions.

3. Prove boundary/composition equations and realization comparisons without truncating intended higher data.

### T009: Classifier and structured-domain interfaces

1. Specify total, host, legs and guaranteed operations for requested property or structure classifiers, including two-operation and division domains.

2. Construct projections/refinements on actual morphisms; selected operation roles and ordered scalar actions stay distinct.

3. Prove classifier/comparison equations, reject hosts lacking required structure and publish exact typed restrictions.

### T010: Universal category and set constructors

1. Expose public constructors and dependent input producers for arrows, cores, subobjects, slices, coslices, elements, functor categories, set products/coproducts, finite quotients, power/function objects and the requested pointed specializations.

2. Supply actual map and commuting-square actions, projections/injections, pairing/cotupling, quotient descent, evaluation/currying and slice/coslice transposes on their admitted domains.

3. Prove universal equations, identity/composition and natural comparisons. Preserve finite restrictions, injective-map domains for fixed-size subsets and selected structure. Reuse the generic framework for each concrete domain.

### T011: Parameterized module and handed-action families

1. Expose ring parameters, module objects and the two ordered bimodule actions through public constructors and projections.

2. Construct reindexing and scalar extension/restriction and their left/right actions from the supplied ring homomorphism and linear maps.

3. Prove commuting-action and family comparison laws with exact variance and base parameters; equal carriers or ring names do not identify actions.

### T012: Refined constructor heads

1. Express each requested refined head as its constructor/classifier composition at the exact host.

2. Expose induced object and arrow actions rather than a concrete implementation's method list.

3. Check the public typed restriction and reject a host lacking required hypotheses or selected structure.

### T013: Core invariants and selected isomorphism objects

1. Expose actual core inputs and the declared target of cardinality, index, commutativity and isomorphism/automorphism constructions.

2. Supply induced actions and both transporter maps from public source isomorphism/map operations.

3. Prove comparison/inverse equations without treating an invariant as an isomorphism; publish finite/countable restrictions separately.

### T014: Derived operations by public API composition

1. For each mapped category domain, state source guarantees and the public producer of every target-constructor argument of each derived operation.

2. Give actual object and morphism expressions by composition, application and public projection; no forwarding lists or per-source primitive ports.

3. Prove functor laws and admitted parallel-route comparisons, retain the distinction between ordinary functors and eligible structural access, and export the executable expression.

### T015: Adjunction maps and derived transposes

1. Expose exact functors, domains and public object/map inputs for requested adjunctions, including free objects, slice/coslice change of base and both scalar-change adjunctions.

2. Construct units, counits and Hom transposes from public actions and selected maps; inverse transposes are compositions, not new primitive ports.

3. Prove naturality, inverse Hom bijections and triangle identities on every admitted domain, with correct variance and no invented lifting operation.

### T016: Localizations

1. Expose localization/reflection input objects, units and recognition predicates at their mathematical owners.

2. Construct induced maps and comparisons from the actual universal constructions.

3. Prove universal and recognition equations on the declared domain; broad sheaf/stack requirements remain after the finite core.

### T017: Free constructions, powers and algebra maps

1. Expose the requested free magma, semigroup, monoid, group, abelian group, module and algebra constructors, with generator maps and actual coefficient/index parameters; reuse standard owners.

2. Construct extension/mediator maps, tensor and symmetric/exterior/divided-power maps, monoid/group-algebra coefficient/label maps, comultiplication, counit and antipode through their public universal APIs.

3. Prove universal, functorial, adjunction and monoidal comparisons, including noninjective label maps, torsion relations and exact invariant-tensor/essential-image hypotheses. Freeness does not supply a chosen basis.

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

### Unit 027: T027

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T027 Deliver every fixed public input/object/constructor result of `002-core-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 028: T028

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T027](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T028 Deliver every fixed action/map/mediator/component of `002-core-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 029: T029

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T028](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T029 Prove every fixed remaining law/comparison/admission and publish the whole `002-core-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T005; native `002-core-sets` T001, T002, T003. Milestone requires T027, T028, T029 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 030: T030

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-1) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T027](../005-catalogue-foundation-and-release/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T030 Deliver every fixed public input/object/constructor result of `002-core-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreSets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 031: T031

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-1) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T030](../005-catalogue-foundation-and-release/tasks.md); [005 T028](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T031 Deliver every fixed action/map/mediator/component of `002-core-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 032: T032

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-1) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T031](../005-catalogue-foundation-and-release/tasks.md); [005 T029](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T032 Prove every fixed remaining law/comparison/admission and publish the whole `002-core-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T012; native `002-core-sets` T004, T005, T006. Milestone requires T030, T031, T032 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 033: T033

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-2) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T030](../005-catalogue-foundation-and-release/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A09. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T033 Deliver every fixed public input/object/constructor result of `002-core-sets@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreSets.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 034: T034

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-2) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T033](../005-catalogue-foundation-and-release/tasks.md); [005 T031](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T034 Deliver every fixed action/map/mediator/component of `002-core-sets@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSets.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 035: T035

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [002-core-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-2) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#002-core-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T034](../005-catalogue-foundation-and-release/tasks.md); [005 T032](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T035 Prove every fixed remaining law/comparison/admission and publish the whole `002-core-sets@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSets.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets/V2/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T079; native `002-core-sets` T007, T008, T009. Milestone requires T033, T034, T035 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 036: T036

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-0) and [fixed A01–A04, A06 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03; [005 T194](../005-catalogue-foundation-and-release/tasks.md); [001 T436](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T036 Deliver every fixed public input/object/constructor result of `006-subobjects-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 037: T037

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-0) and [fixed A01–A04, A06 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T036](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T037 Deliver every fixed action/map/mediator/component of `006-subobjects-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 038: T038

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-0) and [fixed A01–A04, A06 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T037](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T038 Prove every fixed remaining law/comparison/admission and publish the whole `006-subobjects-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T013; native `006-subobjects-sets` T001, T002, T003. Milestone requires T036, T037, T038 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 039: T039

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T036](../005-catalogue-foundation-and-release/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T039 Deliver every fixed public input/object/constructor result of `006-subobjects-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 040: T040

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T039](../005-catalogue-foundation-and-release/tasks.md); [005 T037](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T040 Deliver every fixed action/map/mediator/component of `006-subobjects-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 041: T041

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T040](../005-catalogue-foundation-and-release/tasks.md); [005 T038](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T041 Prove every fixed remaining law/comparison/admission and publish the whole `006-subobjects-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T069; native `006-subobjects-sets` T004, T005, T006. Milestone requires T039, T040, T041 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 042: T042

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-2) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T039](../005-catalogue-foundation-and-release/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T042 Deliver every fixed public input/object/constructor result of `006-subobjects-sets@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 043: T043

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-2) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T042](../005-catalogue-foundation-and-release/tasks.md); [005 T040](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T043 Deliver every fixed action/map/mediator/component of `006-subobjects-sets@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 044: T044

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [006-subobjects-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-2) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#006-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T043](../005-catalogue-foundation-and-release/tasks.md); [005 T041](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T044 Prove every fixed remaining law/comparison/admission and publish the whole `006-subobjects-sets@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets/V2/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T094; native `006-subobjects-sets` T007, T008, T009. Milestone requires T042, T043, T044 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 045: T045

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [007-boolean-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T045 Deliver every fixed public input/object/constructor result of `007-boolean-algebras@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 046: T046

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [007-boolean-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T045](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T046 Deliver every fixed action/map/mediator/component of `007-boolean-algebras@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 047: T047

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [007-boolean-algebras version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T046](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T047 Prove every fixed remaining law/comparison/admission and publish the whole `007-boolean-algebras@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T014; native `007-boolean-algebras` T001, T002, T003. Milestone requires T045, T046, T047 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 048: T048

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [007-boolean-algebras version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T045](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T048 Deliver every fixed public input/object/constructor result of `007-boolean-algebras@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 049: T049

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [007-boolean-algebras version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T048](../005-catalogue-foundation-and-release/tasks.md); [005 T046](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T049 Deliver every fixed action/map/mediator/component of `007-boolean-algebras@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 050: T050

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [007-boolean-algebras version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#007-boolean-algebras-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T049](../005-catalogue-foundation-and-release/tasks.md); [005 T047](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T050 Prove every fixed remaining law/comparison/admission and publish the whole `007-boolean-algebras@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T076; native `007-boolean-algebras` T004, T005, T006. Milestone requires T048, T049, T050 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 051: T051

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [008-partial-orders version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PartialOrders.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T051 Deliver every fixed public input/object/constructor result of `008-partial-orders@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.PartialOrders.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 052: T052

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [008-partial-orders version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PartialOrders.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T051](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T052 Deliver every fixed action/map/mediator/component of `008-partial-orders@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.PartialOrders.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 053: T053

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [008-partial-orders version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PartialOrders.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T052](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T053 Prove every fixed remaining law/comparison/admission and publish the whole `008-partial-orders@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.PartialOrders.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T015; native `008-partial-orders` T001, T002, T003. Milestone requires T051, T052, T053 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 054: T054

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [008-partial-orders version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PartialOrders.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T051](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T054 Deliver every fixed public input/object/constructor result of `008-partial-orders@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.PartialOrders.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 055: T055

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [008-partial-orders version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PartialOrders.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T054](../005-catalogue-foundation-and-release/tasks.md); [005 T052](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T055 Deliver every fixed action/map/mediator/component of `008-partial-orders@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.PartialOrders.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 056: T056

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [008-partial-orders version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#008-partial-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PartialOrders.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T055](../005-catalogue-foundation-and-release/tasks.md); [005 T053](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T056 Prove every fixed remaining law/comparison/admission and publish the whole `008-partial-orders@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.PartialOrders.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T088; native `008-partial-orders` T004, T005, T006. Milestone requires T054, T055, T056 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 057: T057

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [009-linear-orders version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.LinearOrders.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T057 Deliver every fixed public input/object/constructor result of `009-linear-orders@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.LinearOrders.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 058: T058

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [009-linear-orders version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.LinearOrders.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T057](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T058 Deliver every fixed action/map/mediator/component of `009-linear-orders@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.LinearOrders.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 059: T059

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [009-linear-orders version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.LinearOrders.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T058](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T059 Prove every fixed remaining law/comparison/admission and publish the whole `009-linear-orders@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.LinearOrders.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T016; native `009-linear-orders` T001, T002, T003. Milestone requires T057, T058, T059 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 060: T060

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [009-linear-orders version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.LinearOrders.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T057](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T060 Deliver every fixed public input/object/constructor result of `009-linear-orders@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.LinearOrders.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 061: T061

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [009-linear-orders version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.LinearOrders.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T060](../005-catalogue-foundation-and-release/tasks.md); [005 T058](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T061 Deliver every fixed action/map/mediator/component of `009-linear-orders@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.LinearOrders.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 062: T062

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [009-linear-orders version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#009-linear-orders-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.LinearOrders.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T061](../005-catalogue-foundation-and-release/tasks.md); [005 T059](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T062 Prove every fixed remaining law/comparison/admission and publish the whole `009-linear-orders@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.LinearOrders.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T085; native `009-linear-orders` T004, T005, T006. Milestone requires T060, T061, T062 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 063: T063

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [010-magmas version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#010-magmas-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Magmas.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T063 Deliver every fixed public input/object/constructor result of `010-magmas@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Magmas.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 064: T064

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [010-magmas version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#010-magmas-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Magmas.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T063](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T064 Deliver every fixed action/map/mediator/component of `010-magmas@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Magmas.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 065: T065

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [010-magmas version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#010-magmas-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#010-magmas-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Magmas.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T064](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T065 Prove every fixed remaining law/comparison/admission and publish the whole `010-magmas@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Magmas.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T017; native `010-magmas` T001, T002, T003. Milestone requires T063, T064, T065 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 066: T066

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [011-semigroups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#011-semigroups-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Semigroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T066 Deliver every fixed public input/object/constructor result of `011-semigroups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Semigroups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 067: T067

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [011-semigroups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#011-semigroups-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Semigroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T066](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T067 Deliver every fixed action/map/mediator/component of `011-semigroups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Semigroups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 068: T068

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [011-semigroups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#011-semigroups-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#011-semigroups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Semigroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T067](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T068 Prove every fixed remaining law/comparison/admission and publish the whole `011-semigroups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Semigroups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T018; native `011-semigroups` T001, T002, T003. Milestone requires T066, T067, T068 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 069: T069

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [012-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#012-monoids-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Monoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A03,A05. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T069 Deliver every fixed public input/object/constructor result of `012-monoids@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Monoids.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 070: T070

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [012-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#012-monoids-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Monoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T069](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T070 Deliver every fixed action/map/mediator/component of `012-monoids@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Monoids.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 071: T071

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [012-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#012-monoids-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#012-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Monoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T070](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T071 Prove every fixed remaining law/comparison/admission and publish the whole `012-monoids@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Monoids.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T019; native `012-monoids` T001, T002, T003. Milestone requires T069, T070, T071 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 072: T072

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [014-additive-magmas version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#014-additive-magmas-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T072 Deliver every fixed public input/object/constructor result of `014-additive-magmas@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 073: T073

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [014-additive-magmas version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#014-additive-magmas-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T072](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T073 Deliver every fixed action/map/mediator/component of `014-additive-magmas@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 074: T074

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [014-additive-magmas version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#014-additive-magmas-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#014-additive-magmas-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T073](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T074 Prove every fixed remaining law/comparison/admission and publish the whole `014-additive-magmas@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T021; native `014-additive-magmas` T001, T002, T003. Milestone requires T072, T073, T074 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 075: T075

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [015-additive-semigroups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#015-additive-semigroups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T075 Deliver every fixed public input/object/constructor result of `015-additive-semigroups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 076: T076

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [015-additive-semigroups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#015-additive-semigroups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T075](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T076 Deliver every fixed action/map/mediator/component of `015-additive-semigroups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 077: T077

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [015-additive-semigroups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#015-additive-semigroups-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#015-additive-semigroups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T076](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T077 Prove every fixed remaining law/comparison/admission and publish the whole `015-additive-semigroups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T022; native `015-additive-semigroups` T001, T002, T003. Milestone requires T075, T076, T077 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 078: T078

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [016-additive-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#016-additive-monoids-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T078 Deliver every fixed public input/object/constructor result of `016-additive-monoids@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 079: T079

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [016-additive-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#016-additive-monoids-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T078](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T079 Deliver every fixed action/map/mediator/component of `016-additive-monoids@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  In actual `Semantics/Algebra/AdditiveOperations.lean`, `additiveMonoidCarrierComparison` has identity underlying components. Publish its actual hom-component family under an exact morphism reference and checked identity body, retaining its cell and endpoints; CellId/constructor path is no native permission.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 080: T080

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [016-additive-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#016-additive-monoids-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#016-additive-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T079](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T080 Prove every fixed remaining law/comparison/admission and publish the whole `016-additive-monoids@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T023; native `016-additive-monoids` T001, T002, T003. Milestone requires T078, T079, T080 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 081: T081

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [017-additive-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#017-additive-groups-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T081 Deliver every fixed public input/object/constructor result of `017-additive-groups@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 082: T082

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [017-additive-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#017-additive-groups-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T081](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T082 Deliver every fixed action/map/mediator/component of `017-additive-groups@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  In actual `Semantics/Algebra/AdditiveOperations.lean`, `additiveGroupCarrierComparison` has identity underlying components. Publish its actual hom-component family under an exact morphism reference and checked identity body, retaining its cell and endpoints; CellId/constructor path is no native permission.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 083: T083

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [017-additive-groups version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#017-additive-groups-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#017-additive-groups-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T082](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T083 Prove every fixed remaining law/comparison/admission and publish the whole `017-additive-groups@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T024; native `017-additive-groups` T001, T002, T003. Milestone requires T081, T082, T083 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 084: T084

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [018-additive-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#018-additive-commutative-monoids-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T084 Deliver every fixed public input/object/constructor result of `018-additive-commutative-monoids@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 085: T085

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [018-additive-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#018-additive-commutative-monoids-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T084](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T085 Deliver every fixed action/map/mediator/component of `018-additive-commutative-monoids@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 086: T086

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [018-additive-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#018-additive-commutative-monoids-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#018-additive-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T085](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T086 Prove every fixed remaining law/comparison/admission and publish the whole `018-additive-commutative-monoids@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T025; native `018-additive-commutative-monoids` T001, T002, T003. Milestone requires T084, T085, T086 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 087: T087

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [019-semirings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#019-semirings-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Semirings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T087 Deliver every fixed public input/object/constructor result of `019-semirings@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Semirings.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 088: T088

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [019-semirings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#019-semirings-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Semirings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T087](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T088 Deliver every fixed action/map/mediator/component of `019-semirings@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Semirings.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 089: T089

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [019-semirings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#019-semirings-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#019-semirings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Semirings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T088](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T089 Prove every fixed remaining law/comparison/admission and publish the whole `019-semirings@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Semirings.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T026; native `019-semirings` T001, T002, T003. Milestone requires T087, T088, T089 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 090: T090

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [021-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#021-commutative-monoids-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A02,A03; [005 T203](../005-catalogue-foundation-and-release/tasks.md) for A04,A06. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T090 Deliver every fixed public input/object/constructor result of `021-commutative-monoids@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 091: T091

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [021-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#021-commutative-monoids-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T090](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T091 Deliver every fixed action/map/mediator/component of `021-commutative-monoids@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 092: T092

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [021-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#021-commutative-monoids-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#021-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T091](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T092 Prove every fixed remaining law/comparison/admission and publish the whole `021-commutative-monoids@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T028; native `021-commutative-monoids` T001, T002, T003. Milestone requires T090, T091, T092 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 093: T093

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [041-arrows-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#041-arrows-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A02. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T093 Deliver every fixed public input/object/constructor result of `041-arrows-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 094: T094

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [041-arrows-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#041-arrows-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T093](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T094 Deliver every fixed action/map/mediator/component of `041-arrows-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 095: T095

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [041-arrows-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#041-arrows-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#041-arrows-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T094](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T095 Prove every fixed remaining law/comparison/admission and publish the whole `041-arrows-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T057; native `041-arrows-sets` T001, T002, T003. Milestone requires T093, T094, T095 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 096: T096

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [042-core-subobjects-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03,A04,A05. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T096 Deliver every fixed public input/object/constructor result of `042-core-subobjects-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 097: T097

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [042-core-subobjects-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T096](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T097 Deliver every fixed action/map/mediator/component of `042-core-subobjects-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 098: T098

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [042-core-subobjects-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T097](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T098 Prove every fixed remaining law/comparison/admission and publish the whole `042-core-subobjects-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T058; native `042-core-subobjects-sets` T001, T002, T003. Milestone requires T096, T097, T098 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 099: T099

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [042-core-subobjects-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-1) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T096](../005-catalogue-foundation-and-release/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03,A04,A05. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T099 Deliver every fixed public input/object/constructor result of `042-core-subobjects-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 100: T100

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [042-core-subobjects-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-1) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T099](../005-catalogue-foundation-and-release/tasks.md); [005 T097](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T100 Deliver every fixed action/map/mediator/component of `042-core-subobjects-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 101: T101

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [042-core-subobjects-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-1) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#042-core-subobjects-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T100](../005-catalogue-foundation-and-release/tasks.md); [005 T098](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T101 Prove every fixed remaining law/comparison/admission and publish the whole `042-core-subobjects-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T081; native `042-core-subobjects-sets` T004, T005, T006. Milestone requires T099, T100, T101 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 102: T102

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [043-subsets-point-predicates version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T102 Deliver every fixed public input/object/constructor result of `043-subsets-point-predicates@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 103: T103

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [043-subsets-point-predicates version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T102](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T103 Deliver every fixed action/map/mediator/component of `043-subsets-point-predicates@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 104: T104

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [043-subsets-point-predicates version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T103](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T104 Prove every fixed remaining law/comparison/admission and publish the whole `043-subsets-point-predicates@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T059; native `043-subsets-point-predicates` T001, T002, T003. Milestone requires T102, T103, T104 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 105: T105

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [043-subsets-point-predicates version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T102](../005-catalogue-foundation-and-release/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T105 Deliver every fixed public input/object/constructor result of `043-subsets-point-predicates@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 106: T106

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [043-subsets-point-predicates version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T105](../005-catalogue-foundation-and-release/tasks.md); [005 T103](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T106 Deliver every fixed action/map/mediator/component of `043-subsets-point-predicates@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 107: T107

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [043-subsets-point-predicates version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#043-subsets-point-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T106](../005-catalogue-foundation-and-release/tasks.md); [005 T104](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T107 Prove every fixed remaining law/comparison/admission and publish the whole `043-subsets-point-predicates@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T095; native `043-subsets-point-predicates` T004, T005, T006. Milestone requires T105, T106, T107 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 108: T108

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [044-subsets-subset-predicates version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T108 Deliver every fixed public input/object/constructor result of `044-subsets-subset-predicates@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 109: T109

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [044-subsets-subset-predicates version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T108](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T109 Deliver every fixed action/map/mediator/component of `044-subsets-subset-predicates@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 110: T110

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [044-subsets-subset-predicates version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T109](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T110 Prove every fixed remaining law/comparison/admission and publish the whole `044-subsets-subset-predicates@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T060; native `044-subsets-subset-predicates` T001, T002, T003. Milestone requires T108, T109, T110 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 111: T111

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [044-subsets-subset-predicates version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T108](../005-catalogue-foundation-and-release/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A01,A02,A03,A04. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T111 Deliver every fixed public input/object/constructor result of `044-subsets-subset-predicates@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 112: T112

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [044-subsets-subset-predicates version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T111](../005-catalogue-foundation-and-release/tasks.md); [005 T109](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T112 Deliver every fixed action/map/mediator/component of `044-subsets-subset-predicates@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 113: T113

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [044-subsets-subset-predicates version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#044-subsets-subset-predicates-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T112](../005-catalogue-foundation-and-release/tasks.md); [005 T110](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T113 Prove every fixed remaining law/comparison/admission and publish the whole `044-subsets-subset-predicates@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T096; native `044-subsets-subset-predicates` T004, T005, T006. Milestone requires T111, T112, T113 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 114: T114

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [049-module-points version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulePoints.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T114 Deliver every fixed public input/object/constructor result of `049-module-points@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulePoints.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 115: T115

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [049-module-points version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulePoints.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T114](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T115 Deliver every fixed action/map/mediator/component of `049-module-points@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulePoints.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 116: T116

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [049-module-points version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulePoints.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T115](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T116 Prove every fixed remaining law/comparison/admission and publish the whole `049-module-points@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulePoints.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T065; native `049-module-points` T001, T002, T003. Milestone requires T114, T115, T116 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 117: T117

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [049-module-points version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulePoints.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T114](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T117 Deliver every fixed public input/object/constructor result of `049-module-points@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulePoints.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 118: T118

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [049-module-points version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulePoints.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T117](../005-catalogue-foundation-and-release/tasks.md); [005 T115](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T118 Deliver every fixed action/map/mediator/component of `049-module-points@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulePoints.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 119: T119

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [049-module-points version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#049-module-points-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulePoints.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T118](../005-catalogue-foundation-and-release/tasks.md); [005 T116](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T119 Prove every fixed remaining law/comparison/admission and publish the whole `049-module-points@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulePoints.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T086; native `049-module-points` T004, T005, T006. Milestone requires T117, T118, T119 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 120: T120

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [051-free-cover-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T120 Deliver every fixed public input/object/constructor result of `051-free-cover-indexed@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [051-free-cover-indexed-A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 121: T121

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [051-free-cover-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T120](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T121 Deliver every fixed action/map/mediator/component of `051-free-cover-indexed@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [051-free-cover-indexed-A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 122: T122

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [051-free-cover-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-0) and [fixed A01–A07 statements](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T121](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T122 Prove every fixed remaining law/comparison/admission and publish the whole `051-free-cover-indexed@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [051-free-cover-indexed-A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T097; native `051-free-cover-indexed` T001, T002, T003. Milestone requires T120, T121, T122 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 123: T123

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [051-free-cover-indexed version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T120](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T123 Deliver every fixed public input/object/constructor result of `051-free-cover-indexed@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [051-free-cover-indexed-A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 124: T124

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [051-free-cover-indexed version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T123](../005-catalogue-foundation-and-release/tasks.md); [005 T121](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T124 Deliver every fixed action/map/mediator/component of `051-free-cover-indexed@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [051-free-cover-indexed-A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 125: T125

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [051-free-cover-indexed version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-1) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T124](../005-catalogue-foundation-and-release/tasks.md); [005 T122](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T125 Prove every fixed remaining law/comparison/admission and publish the whole `051-free-cover-indexed@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [051-free-cover-indexed-A02](../010-public-api-functorial-transport/api-obligations.md#051-free-cover-indexed-a02). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T110; native `051-free-cover-indexed` T004, T005, T006. Milestone requires T123, T124, T125 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 126: T126

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [052-free-cover version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCover.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T126 Deliver every fixed public input/object/constructor result of `052-free-cover@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FreeCover.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 127: T127

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [052-free-cover version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCover.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T126](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T127 Deliver every fixed action/map/mediator/component of `052-free-cover@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCover.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 128: T128

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [052-free-cover version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCover.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T127](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T128 Prove every fixed remaining law/comparison/admission and publish the whole `052-free-cover@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCover.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T098; native `052-free-cover` T001, T002, T003. Milestone requires T126, T127, T128 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 129: T129

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [052-free-cover version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCover.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T126](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T129 Deliver every fixed public input/object/constructor result of `052-free-cover@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FreeCover.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 130: T130

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [052-free-cover version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCover.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T129](../005-catalogue-foundation-and-release/tasks.md); [005 T127](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T130 Deliver every fixed action/map/mediator/component of `052-free-cover@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCover.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 131: T131

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [052-free-cover version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#052-free-cover-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeCover.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T130](../005-catalogue-foundation-and-release/tasks.md); [005 T128](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T131 Prove every fixed remaining law/comparison/admission and publish the whole `052-free-cover@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeCover.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T111; native `052-free-cover` T004, T005, T006. Milestone requires T129, T130, T131 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 132: T132

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [053-based-module-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#053-based-module-indexed-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T132 Deliver every fixed public input/object/constructor result of `053-based-module-indexed@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 133: T133

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [053-based-module-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#053-based-module-indexed-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T132](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T133 Deliver every fixed action/map/mediator/component of `053-based-module-indexed@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 134: T134

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [053-based-module-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#053-based-module-indexed-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#053-based-module-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T133](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T134 Prove every fixed remaining law/comparison/admission and publish the whole `053-based-module-indexed@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T099; native `053-based-module-indexed` T001, T002, T003. Milestone requires T132, T133, T134 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 135: T135

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [054-based-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#054-based-module-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BasedModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T135 Deliver every fixed public input/object/constructor result of `054-based-module@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.BasedModule.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 136: T136

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [054-based-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#054-based-module-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BasedModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T135](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T136 Deliver every fixed action/map/mediator/component of `054-based-module@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.BasedModule.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 137: T137

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [054-based-module version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#054-based-module-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#054-based-module-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.BasedModule.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T136](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T137 Prove every fixed remaining law/comparison/admission and publish the whole `054-based-module@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.BasedModule.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T100; native `054-based-module` T001, T002, T003. Milestone requires T135, T136, T137 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 138: T138

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [055-coord-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#055-coord-indexed-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T138 Deliver every fixed public input/object/constructor result of `055-coord-indexed@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 139: T139

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [055-coord-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#055-coord-indexed-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T138](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T139 Deliver every fixed action/map/mediator/component of `055-coord-indexed@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 140: T140

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [055-coord-indexed version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#055-coord-indexed-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#055-coord-indexed-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T139](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T140 Prove every fixed remaining law/comparison/admission and publish the whole `055-coord-indexed@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T101; native `055-coord-indexed` T001, T002, T003. Milestone requires T138, T139, T140 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 141: T141

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [056-coord version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#056-coord-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#056-coord-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Coord.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T141 Deliver every fixed public input/object/constructor result of `056-coord@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Coord.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 142: T142

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [056-coord version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#056-coord-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#056-coord-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Coord.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T141](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T142 Deliver every fixed action/map/mediator/component of `056-coord@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Coord.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 143: T143

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [056-coord version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#056-coord-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#056-coord-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Coord.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T142](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T143 Prove every fixed remaining law/comparison/admission and publish the whole `056-coord@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Coord.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T102; native `056-coord` T001, T002, T003. Milestone requires T141, T142, T143 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 144: T144

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [057-free-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#057-free-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#057-free-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T144 Deliver every fixed public input/object/constructor result of `057-free-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FreeModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 145: T145

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [057-free-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#057-free-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#057-free-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T144](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T145 Deliver every fixed action/map/mediator/component of `057-free-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 146: T146

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [057-free-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#057-free-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#057-free-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FreeModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T145](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T146 Prove every fixed remaining law/comparison/admission and publish the whole `057-free-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FreeModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T103; native `057-free-modules` T001, T002, T003. Milestone requires T144, T145, T146 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 147: T147

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [058-finitely-generated-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#058-finitely-generated-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#058-finitely-generated-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T147 Deliver every fixed public input/object/constructor result of `058-finitely-generated-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 148: T148

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [058-finitely-generated-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#058-finitely-generated-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#058-finitely-generated-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T147](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T148 Deliver every fixed action/map/mediator/component of `058-finitely-generated-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 149: T149

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [058-finitely-generated-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#058-finitely-generated-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#058-finitely-generated-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T148](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T149 Prove every fixed remaining law/comparison/admission and publish the whole `058-finitely-generated-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T104; native `058-finitely-generated-modules` T001, T002, T003. Milestone requires T147, T148, T149 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 150: T150

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [059-finite-rank-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#059-finite-rank-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T150 Deliver every fixed public input/object/constructor result of `059-finite-rank-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 151: T151

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [059-finite-rank-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#059-finite-rank-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T150](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T151 Deliver every fixed action/map/mediator/component of `059-finite-rank-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 152: T152

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [059-finite-rank-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#059-finite-rank-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#059-finite-rank-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T151](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T152 Prove every fixed remaining law/comparison/admission and publish the whole `059-finite-rank-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T105; native `059-finite-rank-modules` T001, T002, T003. Milestone requires T150, T151, T152 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 153: T153

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [060-slice-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#060-slice-sets-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SliceSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T194](../005-catalogue-foundation-and-release/tasks.md); [001 T436](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T153 Deliver every fixed public input/object/constructor result of `060-slice-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.SliceSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 154: T154

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [060-slice-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#060-slice-sets-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SliceSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T153](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T154 Deliver every fixed action/map/mediator/component of `060-slice-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.SliceSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 155: T155

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [060-slice-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#060-slice-sets-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#060-slice-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.SliceSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T154](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T155 Prove every fixed remaining law/comparison/admission and publish the whole `060-slice-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.SliceSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T127; native `060-slice-sets` T001, T002, T003. Milestone requires T153, T154, T155 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 156: T156

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [061-coslice-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#061-coslice-sets-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CosliceSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T156 Deliver every fixed public input/object/constructor result of `061-coslice-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CosliceSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 157: T157

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [061-coslice-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#061-coslice-sets-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CosliceSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T156](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T157 Deliver every fixed action/map/mediator/component of `061-coslice-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CosliceSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 158: T158

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [061-coslice-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#061-coslice-sets-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#061-coslice-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CosliceSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T157](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T158 Prove every fixed remaining law/comparison/admission and publish the whole `061-coslice-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CosliceSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T128; native `061-coslice-sets` T001, T002, T003. Milestone requires T156, T157, T158 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 159: T159

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [062-pointed-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#062-pointed-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PointedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T159 Deliver every fixed public input/object/constructor result of `062-pointed-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.PointedSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 160: T160

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [062-pointed-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#062-pointed-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PointedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T159](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T160 Deliver every fixed action/map/mediator/component of `062-pointed-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.PointedSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 161: T161

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [062-pointed-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#062-pointed-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#062-pointed-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.PointedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T160](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T161 Prove every fixed remaining law/comparison/admission and publish the whole `062-pointed-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.PointedSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T129; native `062-pointed-sets` T001, T002, T003. Milestone requires T159, T160, T161 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 162: T162

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [063-core-pointed-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#063-core-pointed-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#063-core-pointed-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T162 Deliver every fixed public input/object/constructor result of `063-core-pointed-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 163: T163

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [063-core-pointed-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#063-core-pointed-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#063-core-pointed-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T162](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T163 Deliver every fixed action/map/mediator/component of `063-core-pointed-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 164: T164

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [063-core-pointed-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#063-core-pointed-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#063-core-pointed-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T163](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T164 Prove every fixed remaining law/comparison/admission and publish the whole `063-core-pointed-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T137; native `063-core-pointed-sets` T001, T002, T003. Milestone requires T162, T163, T164 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 165: T165

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [064-endofunctors-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T165 Deliver every fixed public input/object/constructor result of `064-endofunctors-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 166: T166

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [064-endofunctors-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T165](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T166 Deliver every fixed action/map/mediator/component of `064-endofunctors-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 167: T167

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [064-endofunctors-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T166](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T167 Prove every fixed remaining law/comparison/admission and publish the whole `064-endofunctors-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T130; native `064-endofunctors-sets` T001, T002, T003. Milestone requires T165, T166, T167 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 168: T168

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [064-endofunctors-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T165](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T168 Deliver every fixed public input/object/constructor result of `064-endofunctors-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 169: T169

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [064-endofunctors-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T168](../005-catalogue-foundation-and-release/tasks.md); [005 T166](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T169 Deliver every fixed action/map/mediator/component of `064-endofunctors-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 170: T170

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [064-endofunctors-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-1) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#064-endofunctors-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T169](../005-catalogue-foundation-and-release/tasks.md); [005 T167](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T170 Prove every fixed remaining law/comparison/admission and publish the whole `064-endofunctors-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T159; native `064-endofunctors-sets` T004, T005, T006. Milestone requires T168, T169, T170 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 171: T171

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [069-magmas-with-two-operations version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#069-magmas-with-two-operations-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#069-magmas-with-two-operations-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T171 Deliver every fixed public input/object/constructor result of `069-magmas-with-two-operations@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 172: T172

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [069-magmas-with-two-operations version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#069-magmas-with-two-operations-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#069-magmas-with-two-operations-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T171](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T172 Deliver every fixed action/map/mediator/component of `069-magmas-with-two-operations@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 173: T173

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [069-magmas-with-two-operations version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#069-magmas-with-two-operations-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#069-magmas-with-two-operations-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T172](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T173 Prove every fixed remaining law/comparison/admission and publish the whole `069-magmas-with-two-operations@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T138; native `069-magmas-with-two-operations` T001, T002, T003. Milestone requires T171, T172, T173 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 174: T174

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [070-division-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#070-division-rings-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#070-division-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.DivisionRings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T174 Deliver every fixed public input/object/constructor result of `070-division-rings@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.DivisionRings.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 175: T175

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [070-division-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#070-division-rings-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#070-division-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.DivisionRings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T174](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T175 Deliver every fixed action/map/mediator/component of `070-division-rings@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.DivisionRings.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 176: T176

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [070-division-rings version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#070-division-rings-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#070-division-rings-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.DivisionRings.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T175](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T176 Prove every fixed remaining law/comparison/admission and publish the whole `070-division-rings@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.DivisionRings.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T139; native `070-division-rings` T001, T002, T003. Milestone requires T174, T175, T176 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 177: T177

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [071-modules-over-rings-ext version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#071-modules-over-rings-ext-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T177 Deliver every fixed public input/object/constructor result of `071-modules-over-rings-ext@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 178: T178

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [071-modules-over-rings-ext version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#071-modules-over-rings-ext-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T177](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T178 Deliver every fixed action/map/mediator/component of `071-modules-over-rings-ext@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 179: T179

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [071-modules-over-rings-ext version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#071-modules-over-rings-ext-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#071-modules-over-rings-ext-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T178](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T179 Prove every fixed remaining law/comparison/admission and publish the whole `071-modules-over-rings-ext@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T140; native `071-modules-over-rings-ext` T001, T002, T003. Milestone requires T177, T178, T179 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 180: T180

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [072-torsion-free-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#072-torsion-free-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#072-torsion-free-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T180 Deliver every fixed public input/object/constructor result of `072-torsion-free-modules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 181: T181

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [072-torsion-free-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#072-torsion-free-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#072-torsion-free-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T180](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T181 Deliver every fixed action/map/mediator/component of `072-torsion-free-modules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 182: T182

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [072-torsion-free-modules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#072-torsion-free-modules-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#072-torsion-free-modules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T181](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T182 Prove every fixed remaining law/comparison/admission and publish the whole `072-torsion-free-modules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T141; native `072-torsion-free-modules` T001, T002, T003. Milestone requires T180, T181, T182 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 183: T183

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [073-quotients-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#073-quotients-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T194](../005-catalogue-foundation-and-release/tasks.md); [001 T436](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T183 Deliver every fixed public input/object/constructor result of `073-quotients-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 184: T184

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [073-quotients-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#073-quotients-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T183](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T184 Deliver every fixed action/map/mediator/component of `073-quotients-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 185: T185

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [073-quotients-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#073-quotients-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#073-quotients-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T184](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T185 Prove every fixed remaining law/comparison/admission and publish the whole `073-quotients-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T135; native `073-quotients-sets` T001, T002, T003. Milestone requires T183, T184, T185 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 186: T186

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [077-bimodules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#077-bimodules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Bimodules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T186 Deliver every fixed public input/object/constructor result of `077-bimodules@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Bimodules.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 187: T187

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [077-bimodules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#077-bimodules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Bimodules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T186](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T187 Deliver every fixed action/map/mediator/component of `077-bimodules@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Bimodules.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 188: T188

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [077-bimodules version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#077-bimodules-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#077-bimodules-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Bimodules.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T187](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T188 Prove every fixed remaining law/comparison/admission and publish the whole `077-bimodules@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Bimodules.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T145; native `077-bimodules` T001, T002, T003. Milestone requires T186, T187, T188 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 189: T189

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [087-mono-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#087-mono-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MonoSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T189 Deliver every fixed public input/object/constructor result of `087-mono-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.MonoSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 190: T190

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [087-mono-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#087-mono-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MonoSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T189](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T190 Deliver every fixed action/map/mediator/component of `087-mono-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.MonoSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 191: T191

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [087-mono-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#087-mono-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#087-mono-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MonoSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [005 T190](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T191 Prove every fixed remaining law/comparison/admission and publish the whole `087-mono-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.MonoSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T156; native `087-mono-sets` T001, T002, T003. Milestone requires T189, T190, T191 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Parent completion and domain children

The named parent retains all its original requirements and depends on the
relevant mathematical output of these children before its full checkbox closes.
A child may finish first; that does not claim the broader parent is complete.
Previously checked parent evidence is reused only as recorded and gains no new
acceptance requirement or implied completion.

| Original unchecked parent | Exact domain deliveries contributing to its scope |
| --- | --- |
| T009 | [005 T087, T088, T089](../005-catalogue-foundation-and-release/tasks.md); [009 T021, T022, T023](../009-algebraic-category-catalogue/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [005 T144, T145, T146](../005-catalogue-foundation-and-release/tasks.md); [005 T147, T148, T149](../005-catalogue-foundation-and-release/tasks.md); [005 T150, T151, T152](../005-catalogue-foundation-and-release/tasks.md); [005 T171, T172, T173](../005-catalogue-foundation-and-release/tasks.md); [005 T174, T175, T176](../005-catalogue-foundation-and-release/tasks.md); [005 T180, T181, T182](../005-catalogue-foundation-and-release/tasks.md) |
| T010 | [001 T365, T366, T367](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T368, T369, T370](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T371, T372, T373](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T030, T031, T032](../005-catalogue-foundation-and-release/tasks.md); [005 T033, T034, T035](../005-catalogue-foundation-and-release/tasks.md); [001 T395, T396, T397](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T398, T399, T400](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T036, T037, T038](../005-catalogue-foundation-and-release/tasks.md); [005 T039, T040, T041](../005-catalogue-foundation-and-release/tasks.md); [005 T042, T043, T044](../005-catalogue-foundation-and-release/tasks.md); [005 T045, T046, T047](../005-catalogue-foundation-and-release/tasks.md); [005 T048, T049, T050](../005-catalogue-foundation-and-release/tasks.md); [009 T075, T076, T077](../009-algebraic-category-catalogue/tasks.md); [009 T078, T079, T080](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md); [009 T084, T085, T086](../009-algebraic-category-catalogue/tasks.md); [009 T087, T088, T089](../009-algebraic-category-catalogue/tasks.md); [009 T090, T091, T092](../009-algebraic-category-catalogue/tasks.md); [007 T027, T028, T029](../007-scheme-and-stack-geometry/tasks.md); [007 T030, T031, T032](../007-scheme-and-stack-geometry/tasks.md); [009 T114, T115, T116](../009-algebraic-category-catalogue/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [009 T120, T121, T122](../009-algebraic-category-catalogue/tasks.md); [009 T123, T124, T125](../009-algebraic-category-catalogue/tasks.md); [005 T093, T094, T095](../005-catalogue-foundation-and-release/tasks.md); [005 T096, T097, T098](../005-catalogue-foundation-and-release/tasks.md); [005 T099, T100, T101](../005-catalogue-foundation-and-release/tasks.md); [005 T102, T103, T104](../005-catalogue-foundation-and-release/tasks.md); [005 T105, T106, T107](../005-catalogue-foundation-and-release/tasks.md); [005 T108, T109, T110](../005-catalogue-foundation-and-release/tasks.md); [005 T111, T112, T113](../005-catalogue-foundation-and-release/tasks.md); [001 T404, T405, T406](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T407, T408, T409](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T132, T133, T134](../009-algebraic-category-catalogue/tasks.md); [009 T135, T136, T137](../009-algebraic-category-catalogue/tasks.md); [009 T138, T139, T140](../009-algebraic-category-catalogue/tasks.md); [005 T114, T115, T116](../005-catalogue-foundation-and-release/tasks.md); [005 T117, T118, T119](../005-catalogue-foundation-and-release/tasks.md); [005 T120, T121, T122](../005-catalogue-foundation-and-release/tasks.md); [005 T123, T124, T125](../005-catalogue-foundation-and-release/tasks.md); [005 T126, T127, T128](../005-catalogue-foundation-and-release/tasks.md); [005 T129, T130, T131](../005-catalogue-foundation-and-release/tasks.md); [005 T132, T133, T134](../005-catalogue-foundation-and-release/tasks.md); [005 T135, T136, T137](../005-catalogue-foundation-and-release/tasks.md); [005 T138, T139, T140](../005-catalogue-foundation-and-release/tasks.md); [005 T141, T142, T143](../005-catalogue-foundation-and-release/tasks.md); [005 T153, T154, T155](../005-catalogue-foundation-and-release/tasks.md); [005 T156, T157, T158](../005-catalogue-foundation-and-release/tasks.md); [005 T159, T160, T161](../005-catalogue-foundation-and-release/tasks.md); [005 T162, T163, T164](../005-catalogue-foundation-and-release/tasks.md); [005 T165, T166, T167](../005-catalogue-foundation-and-release/tasks.md); [005 T168, T169, T170](../005-catalogue-foundation-and-release/tasks.md); [005 T183, T184, T185](../005-catalogue-foundation-and-release/tasks.md); [001 T428, T429, T430](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T431, T432, T433](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T189, T190, T191](../005-catalogue-foundation-and-release/tasks.md) |
| T011 | [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md); [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T069, T070, T071](../009-algebraic-category-catalogue/tasks.md); [009 T072, T073, T074](../009-algebraic-category-catalogue/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T078, T079, T080](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [009 T108, T109, T110](../009-algebraic-category-catalogue/tasks.md); [009 T111, T112, T113](../009-algebraic-category-catalogue/tasks.md); [005 T114, T115, T116](../005-catalogue-foundation-and-release/tasks.md); [005 T117, T118, T119](../005-catalogue-foundation-and-release/tasks.md); [003 T096, T097, T098](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md); [005 T177, T178, T179](../005-catalogue-foundation-and-release/tasks.md); [005 T186, T187, T188](../005-catalogue-foundation-and-release/tasks.md) |
| T013 | [005 T027, T028, T029](../005-catalogue-foundation-and-release/tasks.md); [005 T030, T031, T032](../005-catalogue-foundation-and-release/tasks.md); [005 T033, T034, T035](../005-catalogue-foundation-and-release/tasks.md); [001 T386, T387, T388](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T389, T390, T391](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T392, T393, T394](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T054, T055, T056](../009-algebraic-category-catalogue/tasks.md); [009 T057, T058, T059](../009-algebraic-category-catalogue/tasks.md); [009 T093, T094, T095](../009-algebraic-category-catalogue/tasks.md); [009 T096, T097, T098](../009-algebraic-category-catalogue/tasks.md); [009 T099, T100, T101](../009-algebraic-category-catalogue/tasks.md); [009 T102, T103, T104](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [005 T150, T151, T152](../005-catalogue-foundation-and-release/tasks.md); [001 T419, T420, T421](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T425, T426, T427](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T141, T142, T143](../009-algebraic-category-catalogue/tasks.md); [009 T168, T169, T170](../009-algebraic-category-catalogue/tasks.md) |
| T014 | [005 T027, T028, T029](../005-catalogue-foundation-and-release/tasks.md); [005 T030, T031, T032](../005-catalogue-foundation-and-release/tasks.md); [005 T033, T034, T035](../005-catalogue-foundation-and-release/tasks.md); [005 T051, T052, T053](../005-catalogue-foundation-and-release/tasks.md); [005 T054, T055, T056](../005-catalogue-foundation-and-release/tasks.md); [005 T057, T058, T059](../005-catalogue-foundation-and-release/tasks.md); [005 T060, T061, T062](../005-catalogue-foundation-and-release/tasks.md); [005 T063, T064, T065](../005-catalogue-foundation-and-release/tasks.md); [005 T066, T067, T068](../005-catalogue-foundation-and-release/tasks.md); [005 T069, T070, T071](../005-catalogue-foundation-and-release/tasks.md); [005 T072, T073, T074](../005-catalogue-foundation-and-release/tasks.md); [005 T075, T076, T077](../005-catalogue-foundation-and-release/tasks.md); [005 T078, T079, T080](../005-catalogue-foundation-and-release/tasks.md); [005 T081, T082, T083](../005-catalogue-foundation-and-release/tasks.md); [005 T084, T085, T086](../005-catalogue-foundation-and-release/tasks.md); [005 T087, T088, T089](../005-catalogue-foundation-and-release/tasks.md); [005 T090, T091, T092](../005-catalogue-foundation-and-release/tasks.md); [001 T401, T402, T403](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T404, T405, T406](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T407, T408, T409](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T410, T411, T412](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T413, T414, T415](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T165, T166, T167](../005-catalogue-foundation-and-release/tasks.md); [005 T168, T169, T170](../005-catalogue-foundation-and-release/tasks.md); [001 T416, T417, T418](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T422, T423, T424](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T171, T172, T173](../005-catalogue-foundation-and-release/tasks.md); [005 T174, T175, T176](../005-catalogue-foundation-and-release/tasks.md); [005 T183, T184, T185](../005-catalogue-foundation-and-release/tasks.md) |
| T015 | [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T069, T070, T071](../009-algebraic-category-catalogue/tasks.md); [009 T072, T073, T074](../009-algebraic-category-catalogue/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T078, T079, T080](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [007 T027, T028, T029](../007-scheme-and-stack-geometry/tasks.md); [007 T030, T031, T032](../007-scheme-and-stack-geometry/tasks.md); [003 T096, T097, T098](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md); [005 T153, T154, T155](../005-catalogue-foundation-and-release/tasks.md); [005 T156, T157, T158](../005-catalogue-foundation-and-release/tasks.md); [005 T177, T178, T179](../005-catalogue-foundation-and-release/tasks.md); [009 T141, T142, T143](../009-algebraic-category-catalogue/tasks.md); [005 T186, T187, T188](../005-catalogue-foundation-and-release/tasks.md); [009 T168, T169, T170](../009-algebraic-category-catalogue/tasks.md) |
| T017 | [005 T063, T064, T065](../005-catalogue-foundation-and-release/tasks.md); [005 T066, T067, T068](../005-catalogue-foundation-and-release/tasks.md); [005 T069, T070, T071](../005-catalogue-foundation-and-release/tasks.md); [009 T015, T016, T017](../009-algebraic-category-catalogue/tasks.md); [009 T018, T019, T020](../009-algebraic-category-catalogue/tasks.md); [005 T072, T073, T074](../005-catalogue-foundation-and-release/tasks.md); [005 T075, T076, T077](../005-catalogue-foundation-and-release/tasks.md); [005 T078, T079, T080](../005-catalogue-foundation-and-release/tasks.md); [005 T081, T082, T083](../005-catalogue-foundation-and-release/tasks.md); [005 T084, T085, T086](../005-catalogue-foundation-and-release/tasks.md); [005 T090, T091, T092](../005-catalogue-foundation-and-release/tasks.md); [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T108, T109, T110](../009-algebraic-category-catalogue/tasks.md); [009 T111, T112, T113](../009-algebraic-category-catalogue/tasks.md); [005 T120, T121, T122](../005-catalogue-foundation-and-release/tasks.md); [005 T123, T124, T125](../005-catalogue-foundation-and-release/tasks.md); [005 T126, T127, T128](../005-catalogue-foundation-and-release/tasks.md); [005 T129, T130, T131](../005-catalogue-foundation-and-release/tasks.md); [005 T132, T133, T134](../005-catalogue-foundation-and-release/tasks.md); [005 T135, T136, T137](../005-catalogue-foundation-and-release/tasks.md); [005 T138, T139, T140](../005-catalogue-foundation-and-release/tasks.md); [005 T141, T142, T143](../005-catalogue-foundation-and-release/tasks.md); [005 T144, T145, T146](../005-catalogue-foundation-and-release/tasks.md); [005 T165, T166, T167](../005-catalogue-foundation-and-release/tasks.md); [005 T168, T169, T170](../005-catalogue-foundation-and-release/tasks.md); [009 T144, T145, T146](../009-algebraic-category-catalogue/tasks.md); [009 T147, T148, T149](../009-algebraic-category-catalogue/tasks.md); [005 T186, T187, T188](../005-catalogue-foundation-and-release/tasks.md); [009 T156, T157, T158](../009-algebraic-category-catalogue/tasks.md); [009 T171, T172, T173](../009-algebraic-category-catalogue/tasks.md) |

## Complete selected mono/arrow interface before full version release

### Unit 192: T192, T193, T194

Paths: LeanCategories/Foundation/Subsets.lean, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/Foundation/Subsets.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

This is the complete selected finite mono/Arrow/Over interface required by
cas-dsl T174, not completion of Subobjects(Sets)@0 or Slice(Sets)@0. Inputs:
cas-dsl T172 and the initial generic Arrow/category/map declarations released
by formal010 T011. Reuse the actual Foundation/Subsets, generic constructors
and Mathlib Arrow/Over/MonoOver definitions. The general mathematics retains
arbitrary objects/maps with its actual universe hypotheses; finiteness is the
explicit computational restriction. The three new children are unchecked and
do not change any earlier task's evidence.

The fixed check module is
`LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Statements.lean`,
under namespace `CasCatalogue.CategoryVersionChecks.SelectedMonoArrows`.
The independent statement phase first fixes the general propositions below at
these names; proof/implementation allocations bind the accepted statement pin,
module and exact proposition/check. These names are proposed delivery targets.

Stage checks use only the fixed obligations assigned to their actual child; the statement module defines types without future proof inhabitants. The mandatory module rule is [api-obligations.md](../010-public-api-functorial-transport/api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks).

- [ ] T192 Complete the actual selected-object construction and public input
  telescopes. For every admitted i:E→X with Mono(i), construct its object in
  the full mono-arrow subcategory, with domain E, ambient X and structure
  arrow i. For arbitrary p:E→B expose its actual Over object; expose the
  underlying Arrow object in both cases. The public constructors consume the
  supplied actual arrows and their hypotheses, and the accessors return those
  same typed arrows/objects. Keep distinct selected structure arrows distinct.
  Do not reconstruct them from equal carrier sizes, handles or constructor
  history. Fixed check `objectTelescopes`: universally check those dependent
  types, accessor equations and the mono admission hypothesis.
  Focused verification:
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Constructors.lean`.
  Private unit check: `just test-commit`.

- [ ] T193 Complete the selected square and fixed-base triangle actions using
  T192. For i:E→X and j:E′→X′, the supplied a:E→E′ and b:X→X′ define a mono-arrow
  morphism precisely with b∘i=j∘a. For p:E→B and q:E′→B, a defines an Over
  morphism precisely with q∘a=p. Construct these actual maps, expose their
  components, and prove their identity/composition equations and domain/ambient
  functor laws for all admitted inputs. Restrict to the actual fixed-base mono
  fibre when required. Publish whole:X↦id_X, f↦(f,f), the domain action, and
  the actual identity-component comparison Domain∘Whole≅Id. Fixed checks
  `commutingSquareActions`, `fixedBaseTriangles` and `wholeDomainComparison`
  prove these equations at the stated generality. Derived actions/components
  use the existing checked Lean-body publication with exact typed references;
  no constructor-path native descriptor is an implementation.
  Focused verification:
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Actions.lean`.
  Private unit check: `just test-commit`.

- [ ] T194 Publish and freshly import the complete T192/T193 interface, including
  all dependent constructors, actions, equations and exact registered derived
  bodies. Fixed check `publicPublication` resolves and applies the actual
  released references. Include the empty mono ∅→1, relabeled monos, and distinct
  defining arrows on equal carriers. Prove the separating controls: the constant
  map Fin(2)→Fin(1) is not mono; with i=j=id on Fin(2), a=id and b the transposition
  do not form a commuting square; with p=q=id, that transposition is not an Over
  triangle. Refuse their invalid constructor applications. Preserve the existing
  proper-subset obstruction to Whole∘Domain≅Id on all mono-arrow objects; the
  valid Domain∘Whole comparison does not reverse it. Reuse the existing
  RegistryConsumer remote-pin mechanism and align its compiler/Mathlib tuple
  to this release. The release neither waits for nor closes full Subobjects
  adjunctions, Slice, Sets@1 or Quotients versions.
  Focused verification:
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows/Release.lean`
  and the actual fresh `lake env lean RegistryConsumer.lean` in
  `Integration/RegistryConsumer` after its normal dependency refresh.
  Private unit check: `just test-commit`.

Consumers: cas-dsl T174; formal001 T434–T436; native leaf006 T010–T012.
Full Subobjects(Sets), Slice(Sets), Arrows(Sets) and quotient/span releases reuse
these actual declarations instead of imposing a circular whole-version
prerequisite. Complete-interface milestone: all three children and their full
acceptance; private push check `just test-push`. Record the actual source,
commands, released pin and complete results in the existing native run.


## Complete selected declaration producers

### Unit 195: T195, T196, T197

Paths: LeanCategories/Foundation/Subsets.lean, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete interface:** Selected extent, core and predicate-element APIs. Binding [typed statement and source families](../010-public-api-functorial-transport/declaration-producers.md#selected-predicate-inputs); exact dependency edges are in [the declaration DOT](../010-public-api-functorial-transport/declaration-dependencies.dot). This release follows cas-dsl T172, never waits for the full consuming category version, and does not close one.

Stage checks use only the fixed obligations assigned to their actual child; the statement module defines types without future proof inhabitants. The mandatory module rule is [api-obligations.md](../010-public-api-functorial-transport/api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks).

- [ ] T195 Deliver the complete lawful input/object interface: For X:Type u,A:Set X, expose extent A={x // x∈A} with inclusion Subtype.val. Reuse Core(Sets), the actual mono-arrow category, Core of that category, whole/domain, the two predicate-set functors and their categories of elements at the pinned definitions. A core square consists of actual isomorphisms on both domain and ambient, with both inverse equations. Element-category formation and projection use the actual generic Elements constructor. Source inputs are these public maps/objects, not constructor history.
  Exact domain: General Sets, selected mono arrows and their actual core isomorphisms at the existing universes. Initial computational admission: finite extents with their supplied inclusions/graphs and decidable point equality, including finite subsets of Symbols; the ambient need not be finite. Supplied isomorphisms retain both inverse maps. No arbitrary infinite-predicate equality or iso search is admitted. Acceptance: every dependent type/projection equation in `CasCatalogue.CategoryVersionChecks.SelectedPredicateInputs.inputValues` from the bound fixed statement holds. Laws needed to type the actual values are included here. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Constructors.lean`. Private unit check: `just test-commit`.

- [ ] T196 Deliver all public actions and checked bodies: For mono i:E↪X, whole(X)=id_X, domain(i)=E; whole.map(f)=(f,f). Let b:X≅Y be the ambient component of a core square. Point-predicate action sends p to p∘b.inv; subset-predicate action sends P to(A↦P(b.inv[A])). Contains(i) is x↦x∈range i and SetEq(i) is A↦A=range i. Publish the element-category arrows, projections and evaluation at their true dependent arguments. All identity/composition and naturality equations are fixed by these formulas; member_extent_contains is reused for the extent comparison. Publish the exact existing core/cardinality action from T011 at its general source declarations without repeating its finite proof.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedPredicateInputs.lawfulActions` has every whole-family value/action equality in the bound statement, with actual identity/composition, preservation and comparison laws. Publish derived families through the existing normalized computation interface with exact references, not a new native recipe. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Actions.lean`. Private unit check: `just test-commit`.

- [ ] T197 Prove and publish the complete interface: Require extensional predicate equations for all x and A, range transport b[range i]=range j for every core square, the two predicate-functor laws, naturality of Contains/SetEq, and their actual element-category projection equations. The extent inclusion has a unique factor for every h:Z→X with ∀z,h z∈A. At finite inputs decide the declared predicates only on their stated domain. Reject a nonmonic supplied inclusion and noncommuting square; retain two differently labelled but isomorphic extents and an empty extent in the consumer controls. Fresh checked-body publication and all actual component morphisms must import before Sets0 A04/A09/A10/A12 is assigned.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedPredicateInputs.completePublication` contains all input/action fields, every displayed quantified law and admission/control clause, followed by fresh exact-reference application and checked-body consumption in Integration/RegistryConsumer at the actual compiler/revision tuple. No smaller example or declaration-name census is sufficient. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedPredicateInputs/Release.lean` and the existing fresh RegistryConsumer import. Private unit check: `just test-commit`.

Complete-interface milestone: all three children and the exact public release; private outgoing-ref check `just test-push`. The actual statements, source/command results and pins are retained in the existing native run.

### Unit 198: T198, T199, T200

Paths: LeanCategories/Algebra/**, LeanCategories/Catalogue/Semantics/Algebra/**, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete interface:** Finite ordered and commutative folds and natural powers. Binding [typed statement and source families](../010-public-api-functorial-transport/declaration-producers.md#selected-folds); exact dependency edges are in [the declaration DOT](../010-public-api-functorial-transport/declaration-dependencies.dot). This release follows cas-dsl T172, never waits for the full consuming category version, and does not close one.

Stage checks use only the fixed obligations assigned to their actual child; the statement module defines types without future proof inhabitants. The mandatory module rule is [api-obligations.md](../010-public-api-functorial-transport/api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks).

- [ ] T198 Deliver the complete lawful input/object interface: For an actual finite set X, supplied m:X×X→X and e:1→X with ∀x,y,z, m(m(x,y),z)=m(x,m(y,z)), m(e(*),x)=x=m(x,e(*)), publish the existing MonCat object on exactly X and those operations, with the exact underlying/mul/one projection equations. The AddMonCat presentation uses supplied addition and zero with the corresponding laws. A supplied f determines the actual hom precisely when f(m(x,y))=m′(f(x),f(y)) and f(e(*))=e′(*), with the original function retained. Reject every table or function violating one of these full-domain equations. This completes only the required lawful finite-table input publication, not free objects or a whole monoid version. Retain the selected law-bearing monoid/additive structures and their actual mul/one/add/zero maps. Ordered inputs are List(U(M)); commutative finite subset inputs are Finset X. Multiset inputs use the occurrence set Σx∈support(m),Fin(count(m,x)), its label map and finite cardinal equal to Multiset.card m. A bare set supplies none of these structures.
  Exact domain: General actual monoids and additive monoids for finite ordered lists and natural powers/multiples; actual commutative refinements for unordered finite-set and occurrence-indexed multiset folds. Empty inputs are included. No normalization, gcd, polynomial or ideal algorithm is a prerequisite. Acceptance: every dependent type/projection equation in `CasCatalogue.CategoryVersionChecks.SelectedFiniteFolds.inputValues` from the bound fixed statement holds. Laws needed to type the actual values are included here. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Constructors.lean`. Private unit check: `just test-commit`.

- [ ] T199 Deliver all public actions and checked bodies: fold_M([])=1, fold_M(a::l)=a*fold_M(l), and the analogous additive equations with zero. power_M(a,0)=1 and power_M(a,n+1)=power_M(a,n)*a. For commutative Y, sum_f(A)=Σa∈A f(a), product_f(A)=Πa∈A f(a); the binders are these actual curried maps at the selected A. Occurrence folds use the label map and retain multiplicity. Reuse the pinned finite fold and monoid-power families, publishing their exact checked bodies.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedFiniteFolds.lawfulActions` has every whole-family value/action equality in the bound statement, with actual identity/composition, preservation and comparison laws. Publish derived families through the existing normalized computation interface with exact references, not a new native recipe. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Actions.lean`. Private unit check: `just test-commit`.

- [ ] T200 Prove and publish the complete interface: Ordered concatenation satisfies fold(l++k)=fold(l)*fold(k), including empty lists; every monoid hom preserves these folds and powers. Unordered commutative folds are invariant under actual bijective reindexing and preserve occurrence multiplicities. Empty unordered folds return0/1. The finite subset binder evaluates to the same parameterized fold on its actual ambient X. Require all full-family equations at the stated structure type; do not impose commutativity on the ordered monoid case or infer an unordered fold from a noncommutative monoid. Fixed separating table: End(Fin2) under composition, t swapping0/1 and c0 constant0 have (t∘c0)(0)=1 and (c0∘t)(0)=0; ordered folds retain this difference. All table laws and the supplied hom equations are checked on their full finite domains.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedFiniteFolds.completePublication` contains all input/action fields, every displayed quantified law and admission/control clause, followed by fresh exact-reference application and checked-body consumption in Integration/RegistryConsumer at the actual compiler/revision tuple. No smaller example or declaration-name census is sufficient. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteFolds/Release.lean` and the existing fresh RegistryConsumer import. Private unit check: `just test-commit`.

Complete-interface milestone: all three children and the exact public release; private outgoing-ref check `just test-push`. The actual statements, source/command results and pins are retained in the existing native run.

### Unit 201: T201, T202, T203

Paths: LeanCategories/Algebra/**, LeanCategories/RingTheory/**, LeanCategories/Catalogue/Semantics/Algebra/**, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete interface:** Normalized divisibility and gcd with exact scalar/polynomial inputs. Binding [typed statement and source families](../010-public-api-functorial-transport/declaration-producers.md#selected-divisibility); exact dependency edges are in [the declaration DOT](../010-public-api-functorial-transport/declaration-dependencies.dot). This release follows cas-dsl T172, never waits for the full consuming category version, and does not close one.

Stage checks use only the fixed obligations assigned to their actual child; the statement module defines types without future proof inhabitants. The mandatory module rule is [api-obligations.md](../010-public-api-functorial-transport/api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks).

- [ ] T201 Deliver the complete lawful input/object interface: Expose the actual Associates order [a]≤[b] iff a∣b and its normalized representative section. Reuse the pinned integer, rational/field and polynomial object families, with their exact underlying carrier comparisons. For the polynomial specialization the value is Polynomial R with its actual commutative-ring and normalized-GCD structure, including the zero polynomial. This constructor child itself publishes the complete required scalar/polynomial input interface; it does not wait for the full Sets3 gcd consumer or a complete ring version. Existing NumberSystems.gcd is the binary integer specialization, not an arbitrary-arity result type. The separating polynomial input also uses obj.commutative_rings.integers_mod at2 and mor.commutative_rings.integer_coefficients : integers ⟶ integersMod(2), namely Int.castRingHom (ZMod 2). These actual public families and their underlying comparisons belong to this constructor publication.
  Exact domain: The actual commutative cancellative monoid-with-zero/UFD and selected normalization hypotheses, with finite indexed families. The complete scalar/polynomial computational restrictions are ℤ, ℤ[x] and K[x] for each admitted exact field K; retain the corresponding lawful coefficient object and its selected polynomial parent. No Bézout assumption is made on every UFD. Acceptance: every dependent type/projection equation in `CasCatalogue.CategoryVersionChecks.SelectedNormalizedDivisibility.inputValues` from the bound fixed statement holds. Laws needed to type the actual values are included here. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Constructors.lean`. Private unit check: `just test-commit`.

- [ ] T202 Deliver all public actions and checked bodies: For finite a:I→M, gcd(a) is the normalized fold of GCDMonoid.gcd from0; commutativity/associativity make it independent of enumeration. For every supplied list or finite family retain its actual point maps into the selected scalar/polynomial parent. Require the complete divisibility equations in CommutativeMonoids A06 and Sets A56. Reuse Mathlib normalized GCD/UFD constructions; publish only the missing general public family/checked body, with exact input references and the existing binary integer comparison. Retain the actual public polynomial-evaluation family mor.sets.polynomial_selected_evaluation, whose declaration is CasCatalogue.Algebra.Polynomials.evaluationAlong (R A : CommRingCat.{0}) (q : R ⟶ A) : (Polynomial R × A : SetsCat.{0}) ⟶ A. The fixed control map φ : ℤ[x] → ZMod 2 is its checked application p ↦ evaluationAlong integers (integersMod 2) q (p,0), using the public pairing and zero. Its whole-family formula is Polynomial.eval₂ q.hom 0, with φ(2)=φ(x)=0 and φ(1)=1≠0. This exhibits the proper-ideal obstruction without an ideal solver, a new primitive or an invented component/route address.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedNormalizedDivisibility.lawfulActions` has every whole-family value/action equality in the bound statement, with actual identity/composition, preservation and comparison laws. Publish derived families through the existing normalized computation interface with exact references, not a new native recipe. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Actions.lean`. Private unit check: `just test-commit`.

- [ ] T203 Prove and publish the complete interface: For g=gcd(a), normalize(g)=g, ∀i,g∣a_i, and ∀d,(∀i,d∣a_i)→d∣g. Empty/all-zero families yield0. Normalize nonzero integer polynomials by positive leading coefficient and field polynomials to monic. Only on the admitted Bézout/PID domain require span(range a)=span{g}, including the binary integer comparison to NumberSystems.gcd. Fixed negative control: (2,x)⊂ℤ[x] is proper although gcd(2,x)=1, separated by reduction to(ℤ/2)[x]/(x). Scalar/polynomial input identity, normalization, every divisibility map/equation and the selected-model comparisons must publish before their native gcd binding. This release does not require or close a full factorization, ideal or localization programme.
  Acceptance: `CasCatalogue.CategoryVersionChecks.SelectedNormalizedDivisibility.completePublication` contains all input/action fields, every displayed quantified law and admission/control clause, followed by fresh exact-reference application and checked-body consumption in Integration/RegistryConsumer at the actual compiler/revision tuple. No smaller example or declaration-name census is sufficient. Focused check: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedNormalizedDivisibility/Release.lean` and the existing fresh RegistryConsumer import. Private unit check: `just test-commit`.

Complete-interface milestone: all three children and the exact public release; private outgoing-ref check `just test-push`. The actual statements, source/command results and pins are retained in the existing native run.


## Complete higher interface and realization adequacy

This is the actual receiving decomposition for the retained cas-dsl001 T001/T056 and FR-012. Every child follows the core T172 gate and is assigned to a separate lean-categories mathematical implementer through the existing statement/proof workflows. The fixed dependent statements are [higher-obligations.md](higher-obligations.md); their precise source dependencies and all higher edges are in [declaration-dependencies.dot](../010-public-api-functorial-transport/declaration-dependencies.dot). Existing checked T001–T004 and every other task status remain unchanged. No new native primitive or expression language is required by this decomposition.

For each unit, independently accept the exact displayed mathematical statement at its prescribed module before proof allocation; the completed unit inhabits the entire fixed conjunction, including every required object/map/coherence and separating control. Check the module using the existing Lean boundary and independent kernel replay. No placeholder axiom, skipped proof, abstract assumed model, reduced quantifier domain or incompatible imported package is an accepted result. These are required future proof targets, not present implementations.

### Unit 204: T204

Paths: LeanCategories/CategoryTheory/Higher/**, LeanCategories/Catalogue/Higher/**, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/**, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [Realize the full universe-stratified quasi-category model](higher-obligations.md#h204--the-actual-full-higher-model); the whole fixed H204 statement is required.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). Reuse the existing Mathlib simplicial-set and quasi-category definitions at the pinned source in the fixed statement.

- [ ] T204 For every declared universe pair and every small simplicial set K and quasi-category B, prove cartesian closure B^K, the natural exponential adjunction and the actual simplicial evaluation/identity/composition laws. Realize all the displayed quasi-category cosmos operations and closure laws, and prove the degreewise universe-lift comparisons. Expose every higher simplex and dependent endpoint. Recover the existing homotopy 2-category only through its explicit projection. An abstract record assuming the cosmos laws, a strict bicategory alone, or a declaration name does not satisfy this concrete realization.
  Acceptance: inhabit `CasCatalogue.HigherChecks.H204.fullModel` in `LeanCategories/Catalogue/Higher/Checks/Model.lean` with the complete fixed conjunction and actual source comparisons. Focused verification: `lake env lean LeanCategories/Catalogue/Higher/Checks/Model.lean`; T209 additionally runs the existing fresh `lake env lean RegistryConsumer.lean` in `Integration/RegistryConsumer` after the ordinary dependency refresh. Private unit check: `just test-commit`.

### Unit 205: T205

Paths: LeanCategories/CategoryTheory/Higher/**, LeanCategories/Catalogue/Higher/**, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/**, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [Construct the complete higher classifier and extension interfaces](higher-obligations.md#h205--classifier-fibres-boundaries-and-higher-coherences); the whole fixed H205 statement is required.

Actual prerequisite tasks: [005 T204](tasks.md), with the existing checked ordinary 005 T001–T004 definitions reused for their actual comparison cases.

- [ ] T205 For every displayed classifier map and selected point construct the homotopy fibre, its full mapping universal property and selected-lift data; give all reindexing equivalences and their identity/composition/pasting coherences. Construct Ext_i(b) on its entire boundary data and prove the restriction, naturality and pasting laws. For the fixed class of cellular operads, prove the complete matching-tower comparison with the standard algebra infinity-category, including every attaching map, filler and substitution coherence. Prove the two-isomorphic-objects strict-fibre separating control. The ordinary pentagon instance remains required and cannot stand for the general statement.
  Acceptance: inhabit `CasCatalogue.HigherChecks.H205.classifiers` in `LeanCategories/Catalogue/Higher/Checks/Classifiers.lean` with the complete fixed conjunction and actual source comparisons. Focused verification: `lake env lean LeanCategories/Catalogue/Higher/Checks/Classifiers.lean`; T209 additionally runs the existing fresh `lake env lean RegistryConsumer.lean` in `Integration/RegistryConsumer` after the ordinary dependency refresh. Private unit check: `just test-commit`.

### Unit 206: T206

Paths: LeanCategories/CategoryTheory/Higher/**, LeanCategories/Catalogue/Higher/**, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/**, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [Prove the complete ordinary nerve and observation comparisons](higher-obligations.md#h206--the-exact-ordinary-realization); the whole fixed H206 statement is required.

Actual prerequisite tasks: [005 T204, T205](tasks.md), and the already checked 005 T001–T004 ordinary classifier/reindexing realizations.

- [ ] T206 For all ordinary C,D prove the full simplicial isomorphism N(Fun(C,D))≅Fun(NC,ND), with the fixed n-simplex formulas, evaluation, whiskering and component equations. Prove ordinary limit/colimit universality exactly inside NC and compare the ordinary iso-comma classifiers with the higher homotopy construction. Prove the stated 0-truncation observation adjunction and the actual circle-versus-singleton pushout control. Preserve all ordinary carriers, arrows and diagrams; no ambient colimit preservation or strict-fibre identification is inferred without its actual hypothesis.
  Acceptance: inhabit `CasCatalogue.HigherChecks.H206.ordinaryRealization` in `LeanCategories/Catalogue/Higher/Checks/OrdinaryRealization.lean` with the complete fixed conjunction and actual source comparisons. Focused verification: `lake env lean LeanCategories/Catalogue/Higher/Checks/OrdinaryRealization.lean`; T209 additionally runs the existing fresh `lake env lean RegistryConsumer.lean` in `Integration/RegistryConsumer` after the ordinary dependency refresh. Private unit check: `just test-commit`.

### Unit 207: T207

Paths: LeanCategories/CategoryTheory/Higher/**, LeanCategories/Catalogue/Higher/**, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/**, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [Prove compositional adequacy and every promised reduction instance](higher-obligations.md#h207--compositional-adequacy-of-declared-reductions); the whole fixed H207 statement is required.

Actual prerequisite tasks: [005 T205, T206, T208](tasks.md), the complete existing 005 T006/T008/T009/T010 expression and realization interfaces, and every exact version release child in [downstream-owners.md](../010-public-api-functorial-transport/downstream-owners.md). The generic theorem can be developed once its explicit premises are available; this task closes only with every required concrete instance.

- [ ] T207 Use the existing well-typed syntax and interpretation to prove I_T∘eval_M(e)≃eval_H(e)∘I_Γ for every displayed expression and substitution, with the precise action, composition, cell, filler and continuation compatibility. Then discharge the primitive comparison premises for the complete retained catalogue/version reductions, using T206 for ordinary interpretations and T208 for stable ones. The fixed version row sets come from each individual row's Since field, and earlier ports retain their admitted domains. Prove that the strict-fibre and loop observations reject the inappropriate reductions. An Adequate flag, a conditional theorem with unproved instance premises, a smaller continuation or another execution grammar cannot complete this task.
  Acceptance: inhabit `CasCatalogue.HigherChecks.H207.compositionalAdequacy` in `LeanCategories/Catalogue/Higher/Checks/ReductionAdequacy.lean` with the complete fixed conjunction and actual source comparisons. Focused verification: `lake env lean LeanCategories/Catalogue/Higher/Checks/ReductionAdequacy.lean`; T209 additionally runs the existing fresh `lake env lean RegistryConsumer.lean` in `Integration/RegistryConsumer` after the ordinary dependency refresh. Private unit check: `just test-commit`.

### Unit 208: T208

Paths: LeanCategories/CategoryTheory/Higher/**, LeanCategories/Catalogue/Higher/**, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/**, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**, LeanCategories/Homological/**, LeanCategories/Homological.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ComplexesModules/**

**Binding scope:** [Realize the stable derived category and its actual complex comparisons](higher-obligations.md#h208--stablederived-comparison-and-the-existing-complexes); the whole fixed H208 statement is required.

Actual prerequisite tasks: [005 T204, T206](tasks.md) and the complete ordinary complex constructor/action children [009 T159, T160](../009-algebraic-category-catalogue/tasks.md). The full 009 T161 release consumes this result; T208 does not wait for T161 or T207.

- [ ] T208 Realize D(R)=N(Ch(R))[W⁻¹] for the admitted coefficient rings and prove its full functor-infinity-category localization property, stability and comparison with the existing ordinary derived category. For every original bounded ordinary complex and map prove the actual cycle/boundary/homology, signed cone/cofiber and augmentation comparisons. Compare the specified derived scalar extension with the chosen K-flat/projective model and prove naturality and base-change coherence without commuting arbitrary homology and scalar extension. Prove both fixed separating controls: derived tensor of Z/2 over Z retains its nonzero first homology, and the displayed acyclic nonsplit complex is not contractible. Preserve all original complexes-v0 and complex-cones-v0 acceptance.
  Acceptance: inhabit `CasCatalogue.HigherChecks.H208.derivedRealization` in `LeanCategories/Catalogue/Higher/Checks/DerivedRealization.lean` with the complete fixed conjunction and actual source comparisons. Focused verification: `lake env lean LeanCategories/Catalogue/Higher/Checks/DerivedRealization.lean`; T209 additionally runs the existing fresh `lake env lean RegistryConsumer.lean` in `Integration/RegistryConsumer` after the ordinary dependency refresh. Private unit check: `just test-commit`.

### Unit 209: T209

Paths: LeanCategories/CategoryTheory/Higher/**, LeanCategories/Catalogue/Higher/**, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Interpretation.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/**, Integration/RegistryConsumer/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Binding scope:** [Publish the complete higher interface and realization adequacy](higher-obligations.md#h209--full-receiving-publication); the whole fixed H209 statement is required.

Actual prerequisite tasks: [005 T207, T208](tasks.md), the full existing [005 T008](tasks.md) cell/diagram/filler interface, and the complete ordinary complex release [009 T161](../009-algebraic-category-catalogue/tasks.md). All earlier higher children are included through these exact edges.

- [ ] T209 Publish all H204–H208 declarations, exact dependent types, full proofs and actual comparison/component families through the existing registry. Refresh Integration/RegistryConsumer to the matching compiler/Mathlib/source tuple; use its existing import and application boundary to reconstruct a concrete full higher model, apply an ordinary and a stable comparison to objects and nonidentity maps, and check substitution, complete continuations and each negative admission. Both directions of all prescribed comparisons remain required. The returned receiving tuple closes the entire mathematical handoff for cas-dsl001 T001/T056 and FR-012; a bicategory-only tuple, assumed model laws or a planning document does not close it.
  Acceptance: inhabit `CasCatalogue.HigherChecks.fullFR012Publication` in `LeanCategories/Catalogue/Higher/Checks/Release.lean` with the complete fixed conjunction and actual source comparisons. Focused verification: `lake env lean LeanCategories/Catalogue/Higher/Checks/Release.lean`; T209 additionally runs the existing fresh `lake env lean RegistryConsumer.lean` in `Integration/RegistryConsumer` after the ordinary dependency refresh. Private unit check: `just test-commit`.

Complete receiving milestone: T204–T209, the full existing T008 and 009 T159–T161, with the actual compatible release and fresh public consumer. The final release publishes the completed mathematical interface; it does not wait for the separate CAS T001/T056 consumer acceptance. Private outgoing-ref check: `just test-push`. Record source pins, accepted statements, actual commands and full results in the existing native run.
