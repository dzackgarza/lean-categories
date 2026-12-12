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

### Unit 27: T027, T028, T029

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_sets@0`.** Domain: Explicit finite labeled carriers with supplied mutually inverse maps, including identities and composites. ConstructorRegistration supplies Core(Sets); Foundation/Cardinality supplies fun.sets.cardinality: Core(Sets) -> Cardinals. Use the actual finite native extent and its bijections, producing exact finite cardinal values. Co-develop Sets@0 and Cardinals@0. No isomorphism is synthesized from equal cardinalities. Admit an inverse only at the actual reversed endpoints with both inverse laws; do not choose another isomorphism with the same endpoints.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T013, T014](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T027 Complete every public object/result and constructor of `cat.core_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T028 Complete the morphisms and derived public-call bodies of `cat.core_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T029 Complete all remaining laws, comparisons and checked release of `cat.core_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T005; lean-cas-dsl-leaves 002-core-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 30: T030, T031, T032

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_sets@1`.** Domain: Finite objects, selected finite subsets and their direct-image action under actual isomorphisms, including TwoSubsets on arbitrary admitted finite carrier sizes; Foundation/CoreIsomorphisms and TwoSubsets. Retain inverse, composition and the whole induced subset map, including equality of maps on the full selected domain. Co-develop the finite Aut group and actual conjugation action with Groups@0, using the selected finite label bijection and its inverse; exercise pointed-stabilizers-v0.cas. No End or named countable carrier is required for this finite action.

Binding scope for every child: [all version-1 domain clauses and its 7 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`. Assertion members cover A01–A07 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T029](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T013, T014](../005-catalogue-foundation-and-release/tasks.md); [009 T006](../009-algebraic-category-catalogue/tasks.md).

- [ ] T030 Complete every public object/result and constructor of `cat.core_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T031 Complete the morphisms and derived public-call bodies of `cat.core_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T032 Complete all remaining laws, comparisons and checked release of `cat.core_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T012; lean-cas-dsl-leaves 002-core-sets T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 33: T033, T034, T035

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_sets@2`.** Domain: Named countable carriers, polynomial and finite-dimensional vector spaces over the selected countable fields, finite algebraic parents, and actual cardinality actions required by their declared interfaces. Reuse the named presentations of Sets@2/3 and subsequent exact domains when admitted; return countably infinite cardinal only where the mathematical domain warrants it. Do not require general isomorphism search on arbitrary sets. The named countable cardinal action, including the mixed-product and empty-factor cases in mixed-products-v2.cas, co-develops with Sets@2 and Cardinals@1.

Binding scope for every child: [all version-2 domain clauses and its 9 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#002-core-sets-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`. Assertion members cover A01–A09 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T032](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T035, T095](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T013, T014](../005-catalogue-foundation-and-release/tasks.md); [009 T006](../009-algebraic-category-catalogue/tasks.md).

- [ ] T033 Complete every public object/result and constructor of `cat.core_sets@2`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T034 Complete the morphisms and derived public-call bodies of `cat.core_sets@2`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T035 Complete all remaining laws, comparisons and checked release of `cat.core_sets@2`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSets.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T079; lean-cas-dsl-leaves 002-core-sets T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 36: T036, T037, T038

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_sets@0`.** Domain: A finite explicit subset of a selected ambient in Sets@0/1 is an actual monomorphism with its domain, ambient and point inclusion. Use Foundation/Subsets, fun.sets.whole_subset and fun.subobjects_sets.domain. Co-develop the finite Core(Subobjects(Sets)) and point/subset predicate interfaces. Preserve the selected ambient for membership and extensional subset equality; compare extents in that ambient. Retain actual maps between selected subobjects when supplied.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T007, T013](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

Complete narrow prerequisites: [005 T192, T193, T194](../005-catalogue-foundation-and-release/tasks.md) (selected mono/Arrow/Over objects and commuting squares); [001 T434, T435, T436](../001-catalogue-inputs-for-the-cas/tasks.md) (selected finite cones/cocones, image and mono-factor interface). Their actual published declarations replace circular whole-version prerequisites.

- [ ] T036 Complete every public object/result and constructor of `cat.subobjects_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T037 Complete the morphisms and derived public-call bodies of `cat.subobjects_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T038 Complete all remaining laws, comparisons and checked release of `cat.subobjects_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T013; lean-cas-dsl-leaves 006-subobjects-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 39: T039, T040, T041

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_sets@1`.** Domain: Extend to named finite and countable ambient objects of Sets@2, explicitly finite subobjects, the extension of the same selected pullback/image/direct-image maps to admitted named domains and TwoSubsets. Preserve actual inclusions and the full selected image maps, not only cardinality.

Binding scope for every child: [all version-1 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T038](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T007, T013](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T039 Complete every public object/result and constructor of `cat.subobjects_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T040 Complete the morphisms and derived public-call bodies of `cat.subobjects_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T041 Complete all remaining laws, comparisons and checked release of `cat.subobjects_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T069; lean-cas-dsl-leaves 006-subobjects-sets T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 42: T042, T043, T044

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.subobjects_sets@2`.** Domain: Extend the actual subobject and predicate interfaces to the explicit symbolic domains of Sets@4/5: bounded integer predicates, progression/image subobjects, root supports, included number systems, and primitive cosets with their selected ambient and membership/equality domains. Compute the declared predicates on these supported forms, without claiming general extensionality decision for arbitrary infinite subsets.

Binding scope for every child: [all version-2 domain clauses and its 8 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#006-subobjects-sets-version-2). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`. Assertion members cover A01–A08 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T041](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T007, T013, T039, T081](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T042 Complete every public object/result and constructor of `cat.subobjects_sets@2`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T043 Complete the morphisms and derived public-call bodies of `cat.subobjects_sets@2`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T044 Complete all remaining laws, comparisons and checked release of `cat.subobjects_sets@2`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubobjectsSets.V2.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T094; lean-cas-dsl-leaves 006-subobjects-sets T007, T008, T009. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 45: T045, T046, T047

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.boolean_algebras@0`.** Domain: The finite power object of a selected finite carrier is the admitted full Boolean algebra (Foundation/PowerSets, obj.boolean_algebras.power_set and fun.boolean_algebras.forget). Wire union, inter, diff, symm_diff and subset under op.boolean_algebras.* on actual elements of that power object. Retain the ambient, actual subset members and native extensional equality; complement is relative to that ambient. Also support the finite-operand binary operations and order on explicit finite subsets of Symbols: these are computations in the actual power Boolean algebra of Symbols, not a Boolean algebra of finite subsets. No top or general complement on that infinite ambient is promised at @0.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T013](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T005, T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T045 Complete every public object/result and constructor of `cat.boolean_algebras@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T046 Complete the morphisms and derived public-call bodies of `cat.boolean_algebras@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T047 Complete all remaining laws, comparisons and checked release of `cat.boolean_algebras@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T014; lean-cas-dsl-leaves 007-boolean-algebras T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 48: T048, T049, T050

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.boolean_algebras@1`.** Domain: Extend the subset operations to explicit finite subsets of named countable or algebraic ambient sets, and the admitted symbolic progression/image/predicate subsets of Sets@4. Use the actual selected decidable domains of the predicate interfaces for membership/equality/subset; do not replace these with a propositional truth-table comparison divorced from the ambient.

Binding scope for every child: [all version-1 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#007-boolean-algebras-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T047](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T013, T081](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T005, T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T048 Complete every public object/result and constructor of `cat.boolean_algebras@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T049 Complete the morphisms and derived public-call bodies of `cat.boolean_algebras@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T050 Complete all remaining laws, comparisons and checked release of `cat.boolean_algebras@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BooleanAlgebras.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BooleanAlgebras.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T076; lean-cas-dsl-leaves 007-boolean-algebras T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 51: T051, T052, T053

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.partial_orders@0`.** Domain: Finite labeled carriers with supplied partial order relation, including the orders underlying FinOrder and ReverseFinOrder. Foundation/PowerSets: fun.partial_orders.forget and op.partial_orders.le; preserve actual order and monotone maps, not the engine's sort order. A selected reflexive/transitive/antisymmetric relation comes with its formal evidence. The forgetful functor is faithful but not full: an arbitrary underlying set function need not be monotone. Reject a nonmonotone map as invalid, not a failed native lookup. An injective monotone map need not reflect order. Use the selected underlying finite set limit and induced order for equalizers/pullbacks.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T041](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T005, T014](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T051 Complete every public object/result and constructor of `cat.partial_orders@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PartialOrders.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T052 Complete the morphisms and derived public-call bodies of `cat.partial_orders@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PartialOrders.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T053 Complete all remaining laws, comparisons and checked release of `cat.partial_orders@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PartialOrders.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T015; lean-cas-dsl-leaves 008-partial-orders T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 54: T054, T055, T056

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.partial_orders@1`.** Domain: Extend comparisons to the named ordered scalar carriers N, Z, Q and the selected real-algebraic points, via the declared linear-order-to-partial-order action. Use exact comparisons of native values at those domains; coefficient/inclusion maps retain their actual order action where the declaration demands it.

Binding scope for every child: [all version-1 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#008-partial-orders-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T053](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T041](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T005, T014](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T054 Complete every public object/result and constructor of `cat.partial_orders@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PartialOrders.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T055 Complete the morphisms and derived public-call bodies of `cat.partial_orders@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PartialOrders.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T056 Complete all remaining laws, comparisons and checked release of `cat.partial_orders@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PartialOrders.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PartialOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T088; lean-cas-dsl-leaves 008-partial-orders T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 57: T057, T058, T059

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.linear_orders@0`.** Domain: Ordinary and reversed Fin(n) for arbitrary admitted n, their actual selected relations, monotone maps and forgetful action. Foundation/FiniteOrders obj.linear_orders.fin_ordinary/fin_reverse and Foundation/PowerSets fun.linear_orders.to_partial_orders, fun.linear_orders.forget, op.linear_orders.le/lt. Co-develop PartialOrders@0 and the finite set graph/product domain of Sets@0/1, not named scalar orders. The same point data may have different chosen orders. Execute finite-linear-orders-v0.cas and reject non-total-linear-order.cas.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T041](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T005, T014](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T057 Complete every public object/result and constructor of `cat.linear_orders@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.LinearOrders.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T058 Complete the morphisms and derived public-call bodies of `cat.linear_orders@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.LinearOrders.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T059 Complete all remaining laws, comparisons and checked release of `cat.linear_orders@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.LinearOrders.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T016; lean-cas-dsl-leaves 009-linear-orders T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 60: T060, T061, T062

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.linear_orders@1`.** Domain: Named natural, integer, rational and selected exact algebraic real order domains from Foundation/PowerSets obj.linear_orders.naturals/integers/rationals/reals. Exact order and strict comparison at their native points, including the admitted rational error bounds of approximations. Retain actual inclusions and selected order structure; do not impose this order on complex points.

Binding scope for every child: [all version-1 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#009-linear-orders-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T059](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T041](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T005, T014](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T060 Complete every public object/result and constructor of `cat.linear_orders@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.LinearOrders.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T061 Complete the morphisms and derived public-call bodies of `cat.linear_orders@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.LinearOrders.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T062 Complete all remaining laws, comparisons and checked release of `cat.linear_orders@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.LinearOrders.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/LinearOrders.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T085; lean-cas-dsl-leaves 009-linear-orders T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 63: T063, T064, T065

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.magmas@0`.** Domain: Include the specified free object on a finite selected generator index and its defining generator, evaluation and map actions. These are native basic construction domains, not enumeration of an infinite object.

Binding scope for every child: [all version-0 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#010-magmas-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T004, T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T063 Complete every public object/result and constructor of `cat.magmas@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Magmas.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T064 Complete the morphisms and derived public-call bodies of `cat.magmas@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Magmas.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T065 Complete all remaining laws, comparisons and checked release of `cat.magmas@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Magmas.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Magmas.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T017; lean-cas-dsl-leaves 010-magmas T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 66: T066, T067, T068

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.semigroups@0`.** Domain: Include the specified free object on a finite selected generator index and its defining generator, evaluation and map actions. These are native basic construction domains, not enumeration of an infinite object.

Binding scope for every child: [all version-0 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#011-semigroups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T004, T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T066 Complete every public object/result and constructor of `cat.semigroups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Semigroups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T067 Complete the morphisms and derived public-call bodies of `cat.semigroups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Semigroups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T068 Complete all remaining laws, comparisons and checked release of `cat.semigroups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Semigroups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semigroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T018; lean-cas-dsl-leaves 011-semigroups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 69: T069, T070, T071

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.monoids@0`.** Domain: Include the specified free object on a finite selected generator index and its defining generator, evaluation and map actions. These are native basic construction domains, not enumeration of an infinite object.

Binding scope for every child: [all version-0 domain clauses and its 8 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#012-monoids-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids.lean`. Assertion members cover A01–A08 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T085](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T004, T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T069 Complete every public object/result and constructor of `cat.monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Monoids.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T070 Complete the morphisms and derived public-call bodies of `cat.monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Monoids.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T071 Complete all remaining laws, comparisons and checked release of `cat.monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Monoids.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Monoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T019; lean-cas-dsl-leaves 012-monoids T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 72: T072, T073, T074

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.additive_magmas@0`.** Domain: Include the additive free construction and the transported defining maps on the same finite generator domains.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#014-additive-magmas-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T005](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T072 Complete every public object/result and constructor of `cat.additive_magmas@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T073 Complete the morphisms and derived public-call bodies of `cat.additive_magmas@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T074 Complete all remaining laws, comparisons and checked release of `cat.additive_magmas@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveMagmas.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMagmas.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T021; lean-cas-dsl-leaves 014-additive-magmas T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 75: T075, T076, T077

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.additive_semigroups@0`.** Domain: Include the additive free construction and the transported defining maps on the same finite generator domains.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#015-additive-semigroups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T005](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T075 Complete every public object/result and constructor of `cat.additive_semigroups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T076 Complete the morphisms and derived public-call bodies of `cat.additive_semigroups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T077 Complete all remaining laws, comparisons and checked release of `cat.additive_semigroups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveSemigroups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveSemigroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T022; lean-cas-dsl-leaves 015-additive-semigroups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 78: T078, T079, T080

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.additive_monoids@0`.** Domain: Include the additive free construction and the transported defining maps on the same finite generator domains.

Binding scope for every child: [all version-0 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#016-additive-monoids-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T015, T017](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T078 Complete every public object/result and constructor of `cat.additive_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T079 Complete the morphisms and derived public-call bodies of `cat.additive_monoids@0`.
  Use T078's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  In [AdditiveOperations.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean),
  reuse `additiveMonoidCarrierComparison`. Publish its hom-component family
  as actual Sets morphisms under an exact morphism reference, with the checked
  identity-map body and whole-family equality at its dependent endpoints.
  Retain the owning `cell.additive_monoids.carrier` comparison; its CellId or
  constructor-path spelling grants no native execution permission. Preserve
  the port's admitted computational domain and all specified extensions.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T080 Complete all remaining laws, comparisons and checked release of `cat.additive_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveMonoids.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T023; lean-cas-dsl-leaves 016-additive-monoids T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 81: T081, T082, T083

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.additive_groups@0`.** Domain: Include the additive free construction and the transported defining maps on the same finite generator domains.

Binding scope for every child: [all version-0 domain clauses and its 7 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#017-additive-groups-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups.lean`. Assertion members cover A01–A07 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T005](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T014, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T006](../009-algebraic-category-catalogue/tasks.md).

- [ ] T081 Complete every public object/result and constructor of `cat.additive_groups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T082 Complete the morphisms and derived public-call bodies of `cat.additive_groups@0`.
  Use T081's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  In [AdditiveOperations.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean),
  reuse `additiveGroupCarrierComparison`. Publish its hom-component family
  as actual Sets morphisms under an exact morphism reference, with the checked
  identity-map body and whole-family equality at its dependent endpoints.
  Retain the owning `cell.additive_groups.carrier` comparison; its CellId or
  constructor-path spelling grants no native execution permission. Preserve
  the port's admitted computational domain and all specified extensions.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T083 Complete all remaining laws, comparisons and checked release of `cat.additive_groups@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveGroups.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveGroups.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T024; lean-cas-dsl-leaves 017-additive-groups T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 84: T084, T085, T086

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.additive_commutative_monoids@0`.** Domain: Include the additive free construction and the transported defining maps on the same finite generator domains.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#018-additive-commutative-monoids-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T005, T015](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T084 Complete every public object/result and constructor of `cat.additive_commutative_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T085 Complete the morphisms and derived public-call bodies of `cat.additive_commutative_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T086 Complete all remaining laws, comparisons and checked release of `cat.additive_commutative_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.AdditiveCommutativeMonoids.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/AdditiveCommutativeMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T025; lean-cas-dsl-leaves 018-additive-commutative-monoids T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 87: T087, T088, T089

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.semirings@0`.** Domain: Use the actual two selected operation roles and their coherent finite-arity extensions, with the chosen identities and distributivity cells. A product-type signature alone does not admit a variadic call.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#019-semirings-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T005, T017, T064](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009, T014](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T087 Complete every public object/result and constructor of `cat.semirings@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Semirings.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T088 Complete the morphisms and derived public-call bodies of `cat.semirings@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Semirings.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T089 Complete all remaining laws, comparisons and checked release of `cat.semirings@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Semirings.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Semirings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T026; lean-cas-dsl-leaves 019-semirings T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 90: T090, T091, T092

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.commutative_monoids@0`.** Domain: Include the specified free object on a finite selected generator index and its defining generator, evaluation and map actions. These are native basic construction domains, not enumeration of an infinite object.

Binding scope for every child: [all version-0 domain clauses and its 7 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#021-commutative-monoids-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids.lean`. Assertion members cover A01–A07 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T005, T085](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T090 Complete every public object/result and constructor of `cat.commutative_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T091 Complete the morphisms and derived public-call bodies of `cat.commutative_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T092 Complete all remaining laws, comparisons and checked release of `cat.commutative_monoids@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CommutativeMonoids.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CommutativeMonoids.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T028; lean-cas-dsl-leaves 021-commutative-monoids T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 93: T093, T094, T095

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.arrows_sets@0`.** Domain: Foundation/Maps and ConstructorRegistration; registered arrow-category construction and induced actions. Co-develop with Sets@0 on finite labeled domain/codomain, actual arrows and squares when demanded. Ordinary set-map primitives belong to Sets.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#041-arrows-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035, T089](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T093 Complete every public object/result and constructor of `cat.arrows_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T094 Complete the morphisms and derived public-call bodies of `cat.arrows_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T095 Complete all remaining laws, comparisons and checked release of `cat.arrows_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ArrowsSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T057; lean-cas-dsl-leaves 041-arrows-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 96: T096, T097, T098

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_subobjects_sets@0`.** Domain: Foundation/Subsets; actual Core(Subobjects(Sets)), selected ambient, inclusion and forward/inverse isomorphisms. Required with the finite restriction of Subobjects(Sets)@0, not after completed Sets. Membership and equality functors land in the declared point/subset predicate element categories.

Binding scope for every child: [all version-0 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T007, T013, T035](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T096 Complete every public object/result and constructor of `cat.core_subobjects_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T097 Complete the morphisms and derived public-call bodies of `cat.core_subobjects_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T098 Complete all remaining laws, comparisons and checked release of `cat.core_subobjects_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T058; lean-cas-dsl-leaves 042-core-subobjects-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 99: T099, T100, T101

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_subobjects_sets@1`.** Domain: Actual selected isomorphisms of named and admitted symbolic subobjects with the same ambient/map data as Subobjects(Sets)@1/2. For the affine integer-image comparison retain the common ambient and actual comparison over its identity even when the original maps differ. Preserve inverse and inclusion compatibility; the actual contains/set_eq functor actions use their declared point/subset predicate targets.

Binding scope for every child: [all version-1 domain clauses and its 7 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#042-core-subobjects-sets-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`. Assertion members cover A01–A07 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T098](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T007, T013, T035](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T099 Complete every public object/result and constructor of `cat.core_subobjects_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T100 Complete the morphisms and derived public-call bodies of `cat.core_subobjects_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T101 Complete all remaining laws, comparisons and checked release of `cat.core_subobjects_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoreSubobjectsSets.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreSubobjectsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T081; lean-cas-dsl-leaves 042-core-subobjects-sets T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 102: T102, T103, T104

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.subsets.point_predicates@0`.** Domain: Foundation/Subsets; elements category of the point-predicate functor and fun.subsets.contains from Core(Subobjects(Sets)). On finite selected extents retain ambient, subobject, predicate and input point; decide through the declared interface.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T013, T025](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T102 Complete every public object/result and constructor of `cat.subsets.point_predicates@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T103 Complete the morphisms and derived public-call bodies of `cat.subsets.point_predicates@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T104 Complete all remaining laws, comparisons and checked release of `cat.subsets.point_predicates@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T059; lean-cas-dsl-leaves 043-subsets-point-predicates T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 105: T105, T106, T107

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.subsets.point_predicates@1`.** Domain: Membership of the explicit named and admitted symbolic subobjects of Subobjects(Sets)@1/2, at their actual ambient points. Retain the predicate and selected inputs; use declared native decisions for finite, progression, bounded, root-support and included number-domain cases. For the integer affine-image domain decide membership exactly by the native congruence or singleton/empty predicate; unknown is a distinct outcome, not false.

Binding scope for every child: [all version-1 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#043-subsets-point-predicates-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T104](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T013, T025](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T105 Complete every public object/result and constructor of `cat.subsets.point_predicates@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T106 Complete the morphisms and derived public-call bodies of `cat.subsets.point_predicates@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T107 Complete all remaining laws, comparisons and checked release of `cat.subsets.point_predicates@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsPointPredicates.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsPointPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T095; lean-cas-dsl-leaves 043-subsets-point-predicates T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 108: T108, T109, T110

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.subsets.subset_predicates@0`.** Domain: Foundation/Subsets; elements category of the subset-predicate functor and fun.subsets.set_eq from Core(Subobjects(Sets)). Begin with finite selected subobjects and ambient; retain the comparison predicate and input.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T013, T025](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T108 Complete every public object/result and constructor of `cat.subsets.subset_predicates@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T109 Complete the morphisms and derived public-call bodies of `cat.subsets.subset_predicates@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T110 Complete all remaining laws, comparisons and checked release of `cat.subsets.subset_predicates@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T060; lean-cas-dsl-leaves 044-subsets-subset-predicates T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 111: T111, T112, T113

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.subsets.subset_predicates@1`.** Domain: The selected extensional equality predicates on named and admitted symbolic subobjects of Subobjects(Sets)@1/2. Use actual ambient inclusions and the declared finite/image/progression/primitive-coset decision domains; The two-sided integer coset, singleton and empty cases require exact inclusion in both directions and equality; do not compare symbolic print forms as mathematics.

Binding scope for every child: [all version-1 domain clauses and its 6 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#044-subsets-subset-predicates-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`. Assertion members cover A01–A06 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T110](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T013, T025](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T111 Complete every public object/result and constructor of `cat.subsets.subset_predicates@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T112 Complete the morphisms and derived public-call bodies of `cat.subsets.subset_predicates@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T113 Complete all remaining laws, comparisons and checked release of `cat.subsets.subset_predicates@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SubsetsSubsetPredicates.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubsetsSubsetPredicates.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T096; lean-cas-dsl-leaves 044-subsets-subset-predicates T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 114: T114, T115, T116

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.module_points@0`.** Domain: ConstructorRegistration: Constructed.ModulePoints, the actual elements construction over the module underlying-set functor and fun.module_points.projection. Use selected module, scalar base and point when demanded; ordinary scalar and linear-map application remain in their registered owners.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T025](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T011](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T114 Complete every public object/result and constructor of `cat.module_points@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulePoints.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T115 Complete the morphisms and derived public-call bodies of `cat.module_points@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulePoints.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T116 Complete all remaining laws, comparisons and checked release of `cat.module_points@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulePoints.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T065; lean-cas-dsl-leaves 049-module-points T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 117: T117, T118, T119

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.module_points@1`.** Domain: Extend to the selected polynomial and exact integral/formed carrier points of Modules@1; retain actual module, base and point in the selected element construction and projection.

Binding scope for every child: [all version-1 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#049-module-points-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T116](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T025](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T011](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T117 Complete every public object/result and constructor of `cat.module_points@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulePoints.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T118 Complete the morphisms and derived public-call bodies of `cat.module_points@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulePoints.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T119 Complete all remaining laws, comparisons and checked release of `cat.module_points@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulePoints.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulePoints.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T086; lean-cas-dsl-leaves 049-module-points T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 120: T120, T121, T122

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.free_cover_indexed@0`.** Domain: The initial computational domain is finite S, with selected integer, rational and admitted finite coefficient-ring presentations. Use the actual free extension and ordinary image/quotient data. The finite-support module compares to the actual product module when S is finite. Preserve the chosen index and cover through applications and the ideal-generation roundtrip. A finite generating cover does not assert that the target is free or that the cover is a derived equivalence. The general indexed free module and resolution meaning remain those of the formal owner's definitions.

Binding scope for every child: [all version-0 domain clauses and its 7 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`. Assertion members cover A01–A07 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T037, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T120 Complete every public object/result and constructor of `cat.free_cover_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T121 Complete the morphisms and derived public-call bodies of `cat.free_cover_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T122 Complete all remaining laws, comparisons and checked release of `cat.free_cover_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T097; lean-cas-dsl-leaves 051-free-cover-indexed T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 123: T123, T124, T125

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.free_cover_indexed@1`.** Domain: Finite free covers over ℤ for the selected integral presentation consumers, and over the polynomial coefficient rings of Modules@2 only on the selected affine relation domains. Compute actual relation submodules, lifts and syzygy presentations. For a fixed finite source and actual free cover all maps are still cover-preserving; use the separate chosen-lift comparison for arbitrary abstract maps.

Binding scope for every child: [all version-1 domain clauses and its 8 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#051-free-cover-indexed-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`. Assertion members cover A01–A08 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T122](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T037, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005, T010](../009-algebraic-category-catalogue/tasks.md).

- [ ] T123 Complete every public object/result and constructor of `cat.free_cover_indexed@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T124 Complete the morphisms and derived public-call bodies of `cat.free_cover_indexed@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T125 Complete all remaining laws, comparisons and checked release of `cat.free_cover_indexed@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCoverIndexed.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCoverIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T110; lean-cas-dsl-leaves 051-free-cover-indexed T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 126: T126, T127, T128

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.free_cover@0`.** Domain: Admit the finite n-indexed domains of indexed FreeCover@0, including n=0. A selected coordinate vector gives a map on Fin(n); extension and image retain the actual q and inclusion. Work jointly with the ideal and module image interfaces. The same mathematical cover is available through both admitted family presentations.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T037, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T126 Complete every public object/result and constructor of `cat.free_cover@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCover.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T127 Complete the morphisms and derived public-call bodies of `cat.free_cover@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCover.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T128 Complete all remaining laws, comparisons and checked release of `cat.free_cover@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCover.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T098; lean-cas-dsl-leaves 052-free-cover T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 129: T129, T130, T131

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.free_cover@1`.** Domain: Finite-rank specialization of IndexedFreeCover@1 over its exact coefficient domains, including actual relation matrices and compatible lifts.

Binding scope for every child: [all version-1 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#052-free-cover-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T128](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T037, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005, T010](../009-algebraic-category-catalogue/tasks.md).

- [ ] T129 Complete every public object/result and constructor of `cat.free_cover@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCover.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T130 Complete the morphisms and derived public-call bodies of `cat.free_cover@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCover.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T131 Complete all remaining laws, comparisons and checked release of `cat.free_cover@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeCover.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeCover.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T111; lean-cas-dsl-leaves 052-free-cover T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 132: T132, T133, T134

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.based_module_indexed@0`.** Domain: Finite chosen index sets and finite free modules over ℚ, ℤ and the admitted commutative coefficient rings once their module domains are available. For a general infinite index the same mathematical definition applies, but no arbitrary basis-selection algorithm is part of this domain.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#053-based-module-indexed-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T037, T077](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T132 Complete every public object/result and constructor of `cat.based_module_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T133 Complete the morphisms and derived public-call bodies of `cat.based_module_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T134 Complete all remaining laws, comparisons and checked release of `cat.based_module_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BasedModuleIndexed.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModuleIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T099; lean-cas-dsl-leaves 053-based-module-indexed T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 135: T135, T136, T137

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.based_module@0`.** Domain: The finite-index specialization of IndexedBasedModule@0, including zero rank. The actual selected frame and coefficient ring remain attached.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#054-based-module-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T037, T077](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T135 Complete every public object/result and constructor of `cat.based_module@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BasedModule.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T136 Complete the morphisms and derived public-call bodies of `cat.based_module@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BasedModule.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T137 Complete all remaining laws, comparisons and checked release of `cat.based_module@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.BasedModule.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BasedModule.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T100; lean-cas-dsl-leaves 054-based-module T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 138: T138, T139, T140

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.coord_indexed@0`.** Domain: Finite chosen index sets and finite free modules at the scalar domains of Modules@0; extend the same operations to the free locus of its later coefficient domains. Abstract morphisms between different selected free ranks are compared in Mod_R.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#055-coord-indexed-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T074, T077](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T138 Complete every public object/result and constructor of `cat.coord_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T139 Complete the morphisms and derived public-call bodies of `cat.coord_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T140 Complete all remaining laws, comparisons and checked release of `cat.coord_indexed@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CoordIndexed.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoordIndexed.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T101; lean-cas-dsl-leaves 055-coord-indexed T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 141: T141, T142, T143

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.coord@0`.** Domain: All finite-coordinate domains of IndexedCoord@0. Matrices are representations of the actual maps relative to two frames, including rectangular and zero-dimensional cases.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#056-coord-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T074, T077](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T141 Complete every public object/result and constructor of `cat.coord@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Coord.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T142 Complete the morphisms and derived public-call bodies of `cat.coord@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Coord.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T143 Complete all remaining laws, comparisons and checked release of `cat.coord@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Coord.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Coord.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T102; lean-cas-dsl-leaves 056-coord T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 144: T144, T145, T146

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.freemodules@0`.** Domain: Selected finite-dimensional field modules and finite free integer/commutative coefficient modules, with PID finite presentation recognition when Modules@1 is available. No general freeness decision for arbitrary polynomial-ring modules.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#057-free-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T033](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009, T017](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T144 Complete every public object/result and constructor of `cat.freemodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T145 Complete the morphisms and derived public-call bodies of `cat.freemodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T146 Complete all remaining laws, comparisons and checked release of `cat.freemodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FreeModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FreeModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T103; lean-cas-dsl-leaves 057-free-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 147: T147, T148, T149

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.finitelygeneratedmodules@0`.** Domain: Finite free and named finite residue modules initially; finitely presented ℤ and exact finite-variable polynomial-ring modules when Modules@1 is available. Use actual generated subobject and quotient outputs.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#058-finitely-generated-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T033, T037, T078](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T147 Complete every public object/result and constructor of `cat.finitelygeneratedmodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T148 Complete the morphisms and derived public-call bodies of `cat.finitelygeneratedmodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T149 Complete all remaining laws, comparisons and checked release of `cat.finitelygeneratedmodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FinitelyGeneratedModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FinitelyGeneratedModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T104; lean-cas-dsl-leaves 058-finitely-generated-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 150: T150, T151, T152

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.finiterankmodules@0`.** Domain: Finite free modules over the admitted commutative exact coefficient rings and their actual abstract linear maps. Recognize the finite-free locus on the admitted field and PID finite presentation domains; no claim that general projectives are free.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#059-finite-rank-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T033, T077](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009, T013](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T150 Complete every public object/result and constructor of `cat.finiterankmodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T151 Complete the morphisms and derived public-call bodies of `cat.finiterankmodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T152 Complete all remaining laws, comparisons and checked release of `cat.finiterankmodules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.FiniteRankModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteRankModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T105; lean-cas-dsl-leaves 059-finite-rank-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 153: T153, T154, T155

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.slice_sets@0`.** Domain: Finite selected labeled carriers, including the empty carrier wherever the construction admits it; actual maps and universal mediators. General mathematics retains arbitrary base objects and maps. Distinct defining arrows on one carrier over the same base are distinct selected objects. Retain their actual structure arrows and induced map actions, including the selected unit/counit and both inverse transposes. The finite coequalizer uses the actual ordinary carrier quotient with the unique descended map to the selected base; its factor must be a commuting triangle and coequalize the parallel arrows.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#060-slice-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T010, T015](../005-catalogue-foundation-and-release/tasks.md).

Complete narrow prerequisites: [005 T192, T193, T194](../005-catalogue-foundation-and-release/tasks.md) (selected mono/Arrow/Over objects and commuting squares); [001 T434, T435, T436](../001-catalogue-inputs-for-the-cas/tasks.md) (selected finite cones/cocones, image and mono-factor interface). Their actual published declarations replace circular whole-version prerequisites.

- [ ] T153 Complete every public object/result and constructor of `cat.slice_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SliceSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T154 Complete the morphisms and derived public-call bodies of `cat.slice_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SliceSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T155 Complete all remaining laws, comparisons and checked release of `cat.slice_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.SliceSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SliceSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T127; lean-cas-dsl-leaves 060-slice-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 156: T156, T157, T158

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.coslice_sets@0`.** Domain: Finite selected labeled carriers, including the empty carrier wherever the construction admits it; actual maps and universal mediators. General mathematics retains arbitrary base objects and maps. Distinct defining arrows on one carrier under the same base are distinct selected objects. Retain their actual structure arrows and induced map actions, including the selected unit/counit and both inverse transposes. The finite equalizer uses the actual ordinary carrier inclusion with the unique lift of the selected marking; its factor must be a commuting triangle and equalize the parallel arrows.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#061-coslice-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T010, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T156 Complete every public object/result and constructor of `cat.coslice_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CosliceSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T157 Complete the morphisms and derived public-call bodies of `cat.coslice_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CosliceSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T158 Complete all remaining laws, comparisons and checked release of `cat.coslice_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CosliceSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CosliceSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T128; lean-cas-dsl-leaves 061-coslice-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 159: T159, T160, T161

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.pointed_sets@0`.** Domain: Finite nonempty selected labeled carriers with an actual mark 1→X; the empty carrier admits no such map. All point-preserving maps and the specified universal mediators. In finite-structured-maps-v0.cas, exercise distinct marks on one carrier, both product/wedge factors, and the kernel/cokernel of (0,0,1) with actual nonidentity factors. Also exercise the two arbitrary pointed parallel maps into a four-element carrier with mark 3: the quotient identifies the three unmarked points, retains the mark, and has a nonidentity descended map and actual inverse comparison; the pullback has two compatible pairs and the pushout five classes.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#062-pointed-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T159 Complete every public object/result and constructor of `cat.pointed_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PointedSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T160 Complete the morphisms and derived public-call bodies of `cat.pointed_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PointedSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T161 Complete all remaining laws, comparisons and checked release of `cat.pointed_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.PointedSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/PointedSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T129; lean-cas-dsl-leaves 062-pointed-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 162: T162, T163, T164

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.core_pointed_sets@0`.** Domain: Finite nonempty selected labeled carriers with their actual points; no pointed object exists on the empty set. Admit supplied inverse pointed arrows at their actual endpoints. Reject a subgroup-point lift when its ambient permutation moves the selected mark. General mathematics retains arbitrary base objects and maps.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#063-core-pointed-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T035](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T162 Complete every public object/result and constructor of `cat.core_pointed_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T163 Complete the morphisms and derived public-call bodies of `cat.core_pointed_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T164 Complete all remaining laws, comparisons and checked release of `cat.core_pointed_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.CorePointedSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CorePointedSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T137; lean-cas-dsl-leaves 063-core-pointed-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 165: T165, T166, T167

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.endofunctors_sets@0`.** Domain: Selected functors built from identity, constant (finite value), finite-index power, finite product and coproduct of functors, and admitted finite-subset functors. Evaluate at actual finite sets and maps; every demanded component has finite source and target. The functors themselves have domain Sets, not FiniteSets, and their laws hold on that domain. Natural transformations are the actual declared component families, not arbitrary function graphs across an enumeration of all sets. Execute finite-endofunctors-v0.cas alongside the existing finite variance controls.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T010, T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T165 Complete every public object/result and constructor of `cat.endofunctors_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T166 Complete the morphisms and derived public-call bodies of `cat.endofunctors_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T167 Complete all remaining laws, comparisons and checked release of `cat.endofunctors_sets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T130; lean-cas-dsl-leaves 064-endofunctors-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 168: T168, T169, T170

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.endofunctors_sets@1`.** Domain: With Sets@2, the formal List(X) is a set of all finite lists (infinite for nonempty X). Compute on supplied finite sequences, including nested lists, without enumerating their parent; apply actual maps and components with retained endpoints. Unit sends x to [x], join concatenates, reversal is its own inverse. Extend the @0 constructors wherever the corresponding Sets@2 computational domains admit their demanded components; do not promise arbitrary map equality or enumeration on infinite carriers. Execute list-functor-actions-v1.cas.

Binding scope for every child: [all version-1 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#064-endofunctors-sets-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [005 T167](../005-catalogue-foundation-and-release/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T095](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T014, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T168 Complete every public object/result and constructor of `cat.endofunctors_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T169 Complete the morphisms and derived public-call bodies of `cat.endofunctors_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T170 Complete all remaining laws, comparisons and checked release of `cat.endofunctors_sets@1`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.EndofunctorsSets.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EndofunctorsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T159; lean-cas-dsl-leaves 064-endofunctors-sets T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 171: T171, T172, T173

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.magmaswithtwooperations@0`.** Domain: Selected small finite operation tables and the two actual operations obtained through the declared public APIs of the named elementary rings; no assumption of associativity, unit, distributivity or commutativity unless admitted.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#069-magmas-with-two-operations-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T005](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T004, T009, T014](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T171 Complete every public object/result and constructor of `cat.magmaswithtwooperations@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T172 Complete the morphisms and derived public-call bodies of `cat.magmaswithtwooperations@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T173 Complete all remaining laws, comparisons and checked release of `cat.magmaswithtwooperations@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.MagmasWithTwoOperations.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MagmasWithTwoOperations.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T138; lean-cas-dsl-leaves 069-magmas-with-two-operations T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 174: T174, T175, T176

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.division_rings@0`.** Domain: ℚ, the admitted prime finite fields, and explicit finite-dimensional noncommutative division algebra presentations only where their selected inverse and operations are admitted. Initially include the quaternion algebra over ℚ with its actual norm/inverse formula and two noncommuting points, as a distinction from commutative fields.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#070-division-rings-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T009, T014](../005-catalogue-foundation-and-release/tasks.md); [009 T001](../009-algebraic-category-catalogue/tasks.md).

- [ ] T174 Complete every public object/result and constructor of `cat.division_rings@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.DivisionRings.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T175 Complete the morphisms and derived public-call bodies of `cat.division_rings@0`.
  Use T174's typed constructors to define all required morphisms, object/map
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
  Exact check: `CasCatalogue.CategoryVersionChecks.DivisionRings.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T176 Complete all remaining laws, comparisons and checked release of `cat.division_rings@0`.
  Require T174 and T175. Prove the remaining defining/universal/naturality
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
  Exact check: `CasCatalogue.CategoryVersionChecks.DivisionRings.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/DivisionRings.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T139; lean-cas-dsl-leaves 070-division-rings T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 177: T177, T178, T179

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.modules_over_rings_ext@0`.** Domain: Commutative base rings of the initial scalar and ordinary module domains; finite free and selected finitely presented integral modules, scalar extension along named coefficient maps and actual morphisms.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#071-modules-over-rings-ext-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T056](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T011, T015](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T177 Complete every public object/result and constructor of `cat.modules_over_rings_ext@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T178 Complete the morphisms and derived public-call bodies of `cat.modules_over_rings_ext@0`.
  Use T177's typed constructors to define all required morphisms, object/map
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T179 Complete all remaining laws, comparisons and checked release of `cat.modules_over_rings_ext@0`.
  Require T177 and T178. Prove the remaining defining/universal/naturality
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
  Exact check: `CasCatalogue.CategoryVersionChecks.ModulesOverRingsExt.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ModulesOverRingsExt.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T140; lean-cas-dsl-leaves 071-modules-over-rings-ext T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 180: T180, T181, T182

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `cat.torsion_free_modules@0`.** Domain: Finite free ℤ and field modules, selected integral finite presentations with actual torsion submodule and quotient. Only domains with the actual torsion-free classifier of the formal owner.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#072-torsion-free-modules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T033](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T009](../005-catalogue-foundation-and-release/tasks.md); [009 T004, T005](../009-algebraic-category-catalogue/tasks.md).

- [ ] T180 Complete every public object/result and constructor of `cat.torsion_free_modules@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T181 Complete the morphisms and derived public-call bodies of `cat.torsion_free_modules@0`.
  Use T180's typed constructors to define all required morphisms, object/map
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
  Exact check: `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T182 Complete all remaining laws, comparisons and checked release of `cat.torsion_free_modules@0`.
  Require T180 and T181. Prove the remaining defining/universal/naturality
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
  Exact check: `CasCatalogue.CategoryVersionChecks.TorsionFreeModules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TorsionFreeModules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T141; lean-cas-dsl-leaves 072-torsion-free-modules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 183: T183, T184, T185

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `Quotients(Sets)@0`.** Domain: Finite labeled sets and supplied finite equivalence relations, actual projection and maps; no arbitrary infinite quotient equality decision.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#073-quotients-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T010, T014](../005-catalogue-foundation-and-release/tasks.md).

Complete narrow prerequisites: [005 T192, T193, T194](../005-catalogue-foundation-and-release/tasks.md) (selected mono/Arrow/Over objects and commuting squares); [001 T434, T435, T436](../001-catalogue-inputs-for-the-cas/tasks.md) (selected finite cones/cocones, image and mono-factor interface). Their actual published declarations replace circular whole-version prerequisites.

- [ ] T183 Complete every public object/result and constructor of `Quotients(Sets)@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T184 Complete the morphisms and derived public-call bodies of `Quotients(Sets)@0`.
  Use T183's typed constructors to define all required morphisms, object/map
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
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T185 Complete all remaining laws, comparisons and checked release of `Quotients(Sets)@0`.
  Require T183 and T184. Prove the remaining defining/universal/naturality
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
  Exact check: `CasCatalogue.CategoryVersionChecks.QuotientsSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/QuotientsSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T135; lean-cas-dsl-leaves 073-quotients-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 186: T186, T187, T188

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `Bimod(R,S)@0`.** Domain: Finite free central bimodules over the admitted commutative rings, and finite-dimensional bimodules over the specified finite-dimensional ℚ-algebras with actual commuting ℚ-linear actions. Relative tensor on the latter uses the actual balanced quotient of the tensor over ℚ. Include the regular bimodule over Mat₂(ℚ) and the nonsymmetric ℚ(i) bimodule whose right action is conjugate-twisted. Keep both scalar actions explicit. For the regular matrix example retain the chosen balanced projection and both unit comparison maps; the induced action on compatible factor maps must factor through the very same selected source and target tensors and preserve composition.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#077-bimodules-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T011, T015, T017](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T186 Complete every public object/result and constructor of `Bimod(R,S)@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Bimodules.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T187 Complete the morphisms and derived public-call bodies of `Bimod(R,S)@0`.
  Use T186's typed constructors to define all required morphisms, object/map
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Bimodules.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T188 Complete all remaining laws, comparisons and checked release of `Bimod(R,S)@0`.
  Require T186 and T187. Prove the remaining defining/universal/naturality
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
  Exact check: `CasCatalogue.CategoryVersionChecks.Bimodules.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Bimodules.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T145; lean-cas-dsl-leaves 077-bimodules T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 189: T189, T190, T191

Paths: LeanCategories/CategoryTheory/**, LeanCategories/Foundation/**, LeanCategories/Algebra/**, LeanCategories/Modules/**, LeanCategories/Orders/**, LeanCategories/RingTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**

**Complete version delivery: `MonoSets@0`.** Domain: Finite labeled sets, supplied finite graphs, and finite n including zero and n exceeding the carrier size. The zero-size family is a singleton even on the empty carrier, while an impossible size gives the empty family. Use the full injective-map condition on the supplied domain, not a search for a different arrow or a test of cardinality preservation on a particular subset. The induced map and inclusion are actual monos. The independent kernel fixture checks the inclusion square and composite on two non-surjective injections, the core comparison in both directions, and the zero/impossible-size cases.

Binding scope for every child: [all version-0 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#087-mono-sets-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [005 T010](../005-catalogue-foundation-and-release/tasks.md).

- [ ] T189 Complete every public object/result and constructor of `MonoSets@0`.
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
  Exact check: `CasCatalogue.CategoryVersionChecks.MonoSets.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T190 Complete the morphisms and derived public-call bodies of `MonoSets@0`.
  Use T189's typed constructors to define all required morphisms, object/map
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
  Exact check: `CasCatalogue.CategoryVersionChecks.MonoSets.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T191 Complete all remaining laws, comparisons and checked release of `MonoSets@0`.
  Require T189 and T190. Prove the remaining defining/universal/naturality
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
  Exact check: `CasCatalogue.CategoryVersionChecks.MonoSets.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MonoSets.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T156; lean-cas-dsl-leaves 087-mono-sets T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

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

Paths: LeanCategories/Foundation/Subsets.lean, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/Foundation/Subsets.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, specs/005-catalogue-foundation-and-release/**, :(glob)records/timing/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

This is the complete selected finite mono/Arrow/Over interface required by
cas-dsl T174, not completion of Subobjects(Sets)@0 or Slice(Sets)@0. Inputs:
cas-dsl T172 and the initial generic Arrow/category/map declarations released
by formal010 T011. Reuse the actual Foundation/Subsets, generic constructors
and Mathlib Arrow/Over/MonoOver definitions. The general mathematics retains
arbitrary objects/maps with its actual universe hypotheses; finiteness is the
explicit computational restriction. The three new children are unchecked and
do not change any earlier task's evidence.

The fixed check module is
`LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows.lean`,
under namespace `CasCatalogue.CategoryVersionChecks.SelectedMonoArrows`.
The independent statement phase first fixes the general propositions below at
these names; proof/implementation allocations bind the accepted statement pin,
module and exact proposition/check. These names are proposed delivery targets.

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
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows.lean`.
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
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows.lean`.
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
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedMonoArrows.lean`
  and the actual fresh `lake env lean RegistryConsumer.lean` in
  `Integration/RegistryConsumer` after its normal dependency refresh.
  Private unit check: `just test-commit`.

Consumers: cas-dsl T174; formal001 T434–T436; native leaf006 T010–T012.
Full Subobjects(Sets), Slice(Sets), Arrows(Sets) and quotient/span releases reuse
these actual declarations instead of imposing a circular whole-version
prerequisite. Complete-interface milestone: all three children and their full
acceptance; private push check `just test-push`. Record the actual source,
commands, released pin and complete results in the existing native run.
