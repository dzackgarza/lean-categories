# Tasks for [public API functorial transport](https://github.com/dzackgarza/lean-categories/issues/264)

This file is an [itree v1 task document](https://github.com/dzackgarza/itree/blob/e32c566/src/itree/tasks.py). The `prerequisites` of each record are the tasks of this repository that precede it: the tasks that its description names as inputs or as earlier work, and the tasks that precede it through a task of another repository in the [checked core dependency graph](https://github.com/dzackgarza/cas-dsl/blob/a733e94c91436a0536306de3338f32952aab20d6/specs/001-categorical-research-language/core-dependencies.dot). A task of another repository that delivers a capability a task here uses is a local routing task of this list, listed by bare ID in its consumer's prerequisites and accepted on the provider's delivered result, under the [workflow runbook rule](https://github.com/dzackgarza/ai/blob/0f4fb3817961debe6a4790a4a3a6500e77665409/spec-kit/workflows/README.md#L114-L127), in the form of [ai-review-ci feature000 T014](https://github.com/dzackgarza/ai-review-ci/blob/c1678a6/specs/000-feedback-loop/tasks.md#L129-L146): T018 and T019 route ai feature000 T004 and ai-review-ci feature000 T009 for T014, and T020–T023 route cas-dsl feature001 T168, T180, T179 and T182 for T009/T012, T013 and T016. Run `speckit-flow assign dzackgarza/lean-categories` in this checkout: it gives the first ready unit and its start command.

Input: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md).
All implementation boxes are open. They are not planning-completion markers.

Each task is owned by a separately assigned lean-categories implementer.
Mathematical T001–T012 and the post-final-base qualification tasks T016/T017 use
the exact mathematical sources and public declarations; their handoff includes
the commit, declarations, checked statements, validation evidence and consuming
task. Software T013–T015 use the existing local tooling owners and their actual
software workflow. Exact task IDs and prerequisites separate these assignments.
Existing owner tasks named below retain their full acceptance; reuse their
completed output instead of authoring it twice.

Use the exact authenticated task assignments in
[Owner task dispatch](plan.md#owner-task-dispatch). Future mathematical tasks
retain their statement/proof workflows and independent source review; Unit
headings do not add feature-wide prerequisite edges to those assignments.

Each Unit is one attributable commit. Every task's stated mathematical acceptance
is checked at its declared types. The private unit-commit recipe is `just
test-commit` through the actual staged-scope hook. The initial release T011,
extension release T012, finite-core feedback T013, complete software releases
T014/T015 and post-final independent qualification T016/T017 are milestones whose private push recipe is `just test-push` through the actual outgoing-ref hook. Record
commands, results and revisions privately in the owning native run. These recipes
are additional existing delivery checks, not substitutes for the mathematical
laws or independent source review; no new validation runner is introduced.

T014 completes local adoption before T015's resident-producer work. It consumes
the separate [ai-review-ci feature000 T009][core-recording] published core-ready
recording tuple, whose inputs are ai feature000 T001 and QC feature000
T001/T002/T003/T006/T008. Possessing that external tuple does not adopt this
repository's entry points. T014 publishes the complete local release and its
focused real-caller acceptance. The mathematical tasks T001–T012 do not wait for
T014 or for that external recording chain: under the
[CAS core prerequisite](../../AGENTS.md#cas-core-prerequisite-public-api-transport)
rule, cas-dsl-directed mathematics follows only its exact missing mathematical
prerequisites and does not require a tooling programme or release. Mathematical
checks made before T014 lands run through the repository's existing admitted
callers (`just test-file`, the commit and push hooks); checks made after it
lands record through its adopted boundary. Full QC T010 and ai T002/T003 remain
later obligations.

## Fixed mathematical statement and focused check bindings

Every displayed mathematical Lean selector runs through the existing admitted producer via
`just test-file <module>` or its already admitted equivalent, never a separate
unadmitted process. Mathematical proof delivery retains independent kernel
replay with native Lake's `--paranoid` option at the bound target. New declarations
also update the existing foundational-definition or corpus-mapping row and the
All.lean import under M9/M11; no new inventory is introduced.

The source assertions below are fixed delivery targets. They are not claims of
already implemented or accepted propositions. Reuse the actual Mathlib and
Catalogue definitions named by each task. The initial mathematical publication
and its checked bodies are assembled at
`LeanCategories/Catalogue/Semantics/Foundation/PublicTransport.lean`, extending
the actual generating owners rather than redefining their categories. Its
independent general acceptance is in
`LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` under
`CasCatalogue.Foundation.PublicTransportChecks`. The separate extension checks
are in `LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`
under `CasCatalogue.Foundation.PublicTransportExtensionChecks`.

Each check name below denotes the exact dependent fields and quantified
equations in [core-obligations.md](core-obligations.md). These are the fixed
mathematical statements to materialize, including the selected endpoint,
inverse, naturality and negative-admission clauses; the table is only their
index. The downstream 619 public rows are fixed separately in
[api-obligations.md](api-obligations.md), with their exact existing source terms
and complete domain-specific obligations.

At the mathematical statement phase, materialize each named check's actual
universally quantified proposition/dependent type from the fixed task and
specification, with the declared source and universe hypotheses. Obtain the
required independent statement acceptance before assigning proof or executable
implementation work. The allocation binds that exact module, proposition/check
and accepted statement revision. A group name, an existing declaration name, a
constant-true test or a handful of finite evaluations does not provide this
statement. Use the existing semantic/probe mechanism; no new checker or test
runner is introduced. The commands below run within the repository's admitted
Lean environment; public edit feedback remains `just test-file`/`just check-file`,
and the existing commit/push hooks remain additional checks.

| Task | Fixed assertion/proposition group | Full mathematical obligation |
| --- | --- | --- |
| T001 | `publicFiniteInputs` | All finite object/map, endpoint, identity/composition, selected inverse and cardinality telescopes/laws; general Arrow accessors and exact ObjectId derivation admission. |
| T002 | `chosenCoproductLaws` | For every admitted X,Y and maps, the same S(X,Y) injections/cotupling, computation/uniqueness and derived map identity/composition. |
| T003 | `pointedConstructors` | All selected pointed objects/maps and point preservation, with the actual Pointed/Elements(identity) equivalence and finite restriction. |
| T004 | `freePointingLaws` | F(X) and F(f) at the exact chosen S endpoints for all X,f, identity/composition and the actual Option-model natural isomorphism. |
| T005 | `forgettingCompositeLaws` | U on every pointed object/map and the actual UF sum action; no false assertion UF=Id. |
| T006 | `chosenProductLaws` | All chosen products, projections/pairings, induced marks/map actions, universal equations and identity/composition at exact parameters. |
| T007 | `parallelRouteComparisons` | The complete H,UE0,UE1 comparison family on the fixed finite coslice, all naturality/component equations and the stated obstruction between E0,E1. |
| T008 | `domainAndIdentityControls` | Empty-domain point-selection obstruction, dependent endpoint controls, exact cardinality-reference publication/admission and first-binding/arity source obligations. The common runtime's closure rejection remains at cas-dsl T161/T163. |
| T011 | `initialPublication` | Exact typed initial references and checked bodies resolve and apply, with all initial general laws/comparisons and no exposed extension. |
| T009 | `diagonalLaws` in the separate extension module | The independently published actual diagonal operation and naturality on the entire declared source. |
| T010 | `arrowPointedCompositeLaws` in the separate extension module | Actual Arrow(FinPointed) source action, lawful composed operation and identity-square comparison component from initial generic APIs. |
| T012 | `extensionPublication` in the separate extension module | Exact extension references/bodies and all laws freshly import while the initial primitive interface remains unchanged. |

<!-- itree-task-document:v1:start -->
### Unit 1: T001, T002, T003

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/Computation.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T001 id = "T001"
    order = 0
    prerequisites = []
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Expose the finite set/map public interface at the existing set owners: exact objects and endpoints, application, identity, composition and extensional equality, empty and singleton objects, and finite-domain restrictions of the general declarations. Reuse the relevant actual declarations of 001 T089 and existing Mathlib FintypeCat; do not wait for unrelated parts of 001 or 005. Include the exact finite regression closure: Core(FinSet) has selected isomorphisms with public forward and inverse maps and both inverse laws; finite cardinality has its actual discrete cardinal target, public finite observation/comparison, and object/map action with identity/composition laws. Reuse 001 T089's existing core/cardinality declarations. This finite interface does not require the full later Core(Sets) or Cardinals versions. For each public constructor input, identify its declared category and public producer. Complete the existing computation interface's exact missing object reference: add an `ObjectId` arm to `ComputationRef`, resolved through the existing `ObjectEntry` declaration and full dependent family type. Extend its public probes for unknown/wrong object references, dependent parameters and selected-object/universe specialization; preserve the other reference kinds and their whole-family checks. No new body or object registry is introduced. Preserve exact tagged references through checked template application even when method and functor declarations share one Name; T008 supplies the actual alias probes. No name/type/provider-order inference selects a public address. Authority comes from the existing typed publication, never from a count of current registrations; adding an unrelated alias cannot reinterpret a call. Include the existing generic parameterized Arrow constructor and the public source, target, defining-map and commuting-square component families needed by the later source extension. Publish their full dependent signatures and checked derivations where derived; any required primitive binding belongs to this initial closure. This does not publish the FinPointed-specific source addition or composed operation of T010. Acceptance: checked types and equations for arbitrary finite objects and maps, plus empty-domain and unequal-map separating cases. Consumer: T002, T003 and cas-dsl 001 T161. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.publicFiniteInputs`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Exact reference/proof admission controls also run `lake lean LeanCategories/Catalogue/Registry/ComputationProbes.lean`. Private unit check: `just test-commit` on the actual staged scope. This task does not wait for T014; once T014 has landed, its checks record through T014's adopted boundary."
    acceptance = "The complete requirement in the description."


- [ ] T002 id = "T002"
    order = 1
    prerequisites = ["T001"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Expose the singleton-point API and the parameterized finite coproduct S(X,Y), its dependent injections iL(X,Y)/iR(X,Y), cotupling at those exact parameters, the derived S.map action, computation/uniqueness and functor laws, and finiteness closure. Inputs: T001. Reuse the general coproduct construction and its existing owner from 005 T010, adding only absent public interfaces. Acceptance: arbitrary source maps satisfy the two cotupling equations and uniqueness; empty summands are admitted; the target's inputs are themselves public API results. Publish the derived `S.map` body through `normalized_computation_derivation` using the existing copair, injection and composition families, with full-family equality; no new primitive `S.map` port is required. Consumer: T004 and the published contract. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.chosenCoproductLaws`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

- [ ] T003 id = "T003"
    order = 2
    prerequisites = ["T001"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Expose the finite restriction of Pointed and its public construction, selected-point and underlying-object operations; expose pointed map construction, underlying-map action and the point-preservation equation. Inputs: T001. Reuse Mathlib Pointed/Pointed.Hom and the existing generic category constructors. Acceptance: explicit object/map and selected-point/forgetful comparisons between the standard Pointed category, the catalogue's Elements(identity) realization and their finite restrictions; the point returned publicly is the selected point; a function violating point preservation is excluded by the actual morphism type. Consumer: T004–T006 and the published contract. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.pointedConstructors`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

### Unit 2: T004, T005, T006, T007, T008

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T004 id = "T004"
    order = 3
    prerequisites = ["T002","T003"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Construct free pointing F by the public singleton, coproduct, map and pointed constructors. Inputs: T002, T003. Prove its object and arrow equations, identity and composition for all functions, and the comparison with Mathlib typeToPointed's Option model. Prove the finite restriction preserves its actual general meaning. Acceptance includes F of the empty set and a noninjective map; F.map obtains X/Y from f's public endpoints and calls S(f,id) at the same parameterized chosen endpoints as F(X)/F(Y), satisfying both injection equations. It never recovers X or the injections from a plain F(X) carrier; neither a stored constructor recipe nor a new primitive F port is used. Publish the actual object/arrow body through the existing checked computation derivation API, retaining the law-bearing functor and its complete dependent type. Ordered slots and registered public heads in that Lean term supply its calls; a named atomic functor alone is not an executable publication. Its whole-family equality is to the registered public chosen-coproduct model of F. The comparison with the Option/Pointed model is the proved natural isomorphism, not an asserted equality of different carrier types. Consumer: T005, T007, T011; cas-dsl 001 T165. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.freePointingLaws`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

- [ ] T005 id = "T005"
    order = 4
    prerequisites = ["T003","T004"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Construct U from the public underlying-object/map operations and prove the object and arrow actions of U composed with F. Inputs: T003, T004. Acceptance: the composite has underlying set X coproduct singleton and map f coproduct identity, with checked identity/composition laws. An arbitrary pointed object is admitted without any F-construction history. Consumer: T007, T011; cas-dsl 001 T165–T166. Publish the checked ordinary Lean derivation of U and its composite, allowing their public projections to return already correctly typed values directly. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.forgettingCompositeLaws`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

- [ ] T006 id = "T006"
    order = 5
    prerequisites = ["T001","T003"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Expose parameterized finite set products P(X,Y), their dependent projections, pairing and P.map at those exact chosen endpoints, then construct finite pointed products and their map action by those APIs and selected points. Inputs: T001, T003. Prove the pointed universal property and the product functor laws on arbitrary pointed maps. Acceptance: the selected product point and both projections obey their defining equations, including distinct points on an equal underlying carrier. Public cone objects or parameterized projection APIs provide the actual universal maps; arbitrary pointed carriers expose no cone. Publish `P.map` and the pointed-product object/map bodies through the existing normalized computation derivation interface, with their whole-family proofs. Pairing, projections and composition supply the computational dependencies; no `P.map` or per-pointed-product primitive is required. Consumer: T009, T011; cas-dsl 001 T167. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.chosenProductLaws`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

- [ ] T007 id = "T007"
    order = 6
    prerequisites = ["T004","T005","T006"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Expose checked composition and identity comparisons for the declared functors and derived constructions, reusing Mathlib functor composition and existing catalogue comparison cells. Inputs: T004–T006. Acceptance: arbitrary composite arrow actions agree by the declared laws; parallel routes use actual comparison cells rather than equality of endpoints, priority or path spelling. Add the minimal fixed coslice C=(K↓FinSet), with K=S(1,1) and its two points supplied by the public singleton/injection APIs. Expose its public defining arrow q, codomain H(q), and commuting-triangle maps. Define H, E0, E1 and U as in the specification. Freeze this structural fixture to these arrows and identities: its complete first-binding family at FinSet is H, U E0, U E1. Publish their actual identity natural comparisons on objects and all maps; F is an explicit construction, not another implicit structural edge. Only this exact coslice interface is early, not the whole CosliceSets version. Publish the executable composite/comparison actions as checked Lean derivations through the existing interface, without source-specific downstream recipes. Publish the required finite components as genuine target-category morphism families through existing `MorphismEntry`/`ComputationRef.morphism`, retaining the actual owning cell and its dependent endpoints. C14 components use identity; T010/T012 retain the later FinPointed-specific Arrow component publication, grounded in the initial generic component-map and square APIs. A derived constructor path grants no native component operation. Preserve first-binding selection on each structural path: an incompatible argument telescope cannot resume the search farther down that path, and the surviving family is compared independently of installed primitive bindings. General functors do not gain undeclared inverse lifting operations. Consumer: T010, T011; cas-dsl 001 T165–T166. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.parallelRouteComparisons`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

- [ ] T008 id = "T008"
    order = 7
    prerequisites = ["T004","T005","T006","T007"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Prove the specification's separating cases through the public declarations: no point of the empty set; a non-point-preserving map is excluded from Pointed.Hom; distinct selected points remain observable; unequal functions with equal endpoints differ; finite restrictions do not supply enumeration or extra structure on a larger source. Inputs: T004–T007. Acceptance: each positive statement and separating statement checks at its exact mathematical type. Include the two different points at q=id_K and the three-point object with endomorphism z↦0 proving no natural isomorphism E0≅E1 on the whole coslice. Construct that control through the same public APIs: X=S(K,1), q=iL, z=iR and e=[q,q∘i0], where i0:1→K is the selected first injection. No private enumeration or precomputed native fixture supplies these maps. An objectwise chosen isomorphism cannot discharge that missing route comparison. Required consumer behavior is rejection of the unlicensed Pointed first-binding ambiguity before a native call, while H/U E0/U E1 remain compared at FinSet. Supply the exact typed signatures needed for the first-binding arity control: an incompatible first binding cannot fall through to a later compatible one on that path. The common consumer owns that lookup check and complete-family comparison independently of computation availability. Supply the complete formal body/signature source for the public-call audit, including missing-source-operation and unregistered computational-leaf separations. Cas-dsl T161/T163 must reject the latter before native invocation; this task does not misrepresent current slot-use validation as that audit. Add the actual existing alias control: `.method ⟨\"meth.cardinality\"⟩` and `.functor FunctorId.setsCardinality` share the declaration `CasCatalogue.Foundation.Cardinality.setsCardinality`. In the finite restriction, publish the complete lawful Functor prerequisite through the exact method slot, preserving its tagged address and whole-family correctness. Supply the corresponding unaddressed shared-head body without an applicable identity license. Acceptance: the exact-slot case is admitted and its unresolved-alias counterpart is rejected before any native call, independently of installed bindings; equal Names/types and provider order never select a reference. Adding another alias leaves the addressed case's mathematical identity fixed; accidental uniqueness in the loaded catalogue is not publication authority. Use the existing computation publication and probe owners, without a new alias registry, expression language, mathematical domain or primitive port. Establish these statements without deriving the expected answer from any backend. Consumer: T011; cas-dsl 001 T166 and T172. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.domainAndIdentityControls`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Exact reference/proof admission controls also run `lake lean LeanCategories/Catalogue/Registry/ComputationProbes.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

### Unit 3: T011

Paths: LeanCategories/Catalogue/**, Integration/**, README.md, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T011 id = "T011"
    order = 8
    prerequisites = ["T001","T002","T003","T004","T005","T006","T007","T008"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] Publish the exact public declarations, finite restrictions, dependent constructor signatures, derived executable expressions and comparison laws from T001–T008 through the existing catalogue/release mechanism. Inputs: T001–T008. Include the minimal finite Core(Sets) isomorphism/inverse APIs and finite-cardinality object/map action required by the original cardinality regression, and the minimal fixed-coslice route/comparison interfaces and separating proof of T007/T008. Publish T007's exact morphism references and checked bodies for the actual finite comparison components, with their owning cells and dependent endpoints. The C14 identity components require no native constructor-path or cell interpreter. Include T001's generic parameterized Arrow construction/accessor families in the initial primitive/derived closure, while excluding the later FinPointed-specific source addition and composed body. A fresh import must read the actual checked `template`, `plan`, `familyType`, `correctness`, exact ordered slots and object references via `checkedComputationDerivations`; a signature list alone fails. Retain exact public heads in the same body for the common consumer's closure traversal, with uniquely authoritative identity or applicable upstream comparison; ambiguous heads retain exact typed slots. Export T008's addressed cardinality-alias success and unaddressed rejection controls. Contract signatures are generated from these existing declarations, without a duplicate semantic registry. Acceptance: required Lean delivery/source-review checks pass at the recorded initial revision, and a clean consumer imports and applies the public declarations; mathematical-only existence declarations are not mislabeled executable; no downstream import enters the formal owner. T009 and T010 are absent from this initial publication. Consumer: lean-cas-dsl-leaf-contracts feature 002's initial contract, lean-cas-dsl-leaves feature 089's initial witness through that contract, and cas-dsl 001 T160. Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.initialPublication`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`. Exact reference/proof admission controls also run `lake lean LeanCategories/Catalogue/Registry/ComputationProbes.lean`. Fresh published-pin check: `lake lean RegistryConsumer.lean` in `Integration/RegistryConsumer`, after aligning its compiler/Mathlib tuple and normal remote dependency refresh; its baseline v4.36 pin is not sufficient. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

### Unit 4: T018

**Native-checkpoint publication routed to ai**

Paths: (none in this repository)

**Acceptance**: ai feature000 T004 is on its repository's main, and its revision is this task's evidence.

**Checkpoint**: run the existing private `just test-commit` gate before the workflow-owned commit, then `just test-push` before its publication.

- [ ] T018 id = "T018"
    order = 9
    prerequisites = []
    requirements = []
    evidence = {"pending":"Published ai feature000 T004 revision."}
    goals = []
    description = "Route [ai feature000 T004](https://github.com/dzackgarza/ai/blob/0f4fb3817961debe6a4790a4a3a6500e77665409/specs/000-feedback-loop/tasks.md) ([dzackgarza/ai#84](https://github.com/dzackgarza/ai/issues/84)), the native Git checkpoint that publishes the finalized timing records of every repository with `speckit.nativeGit`, to its implementer. This repository has `speckit.nativeGit`, so that checkpoint is T014's ordinary publication of the shared records; T014 adds no second CI publication. Accepted on the delivered result: ai T004 on ai main, whose revision is this task's evidence. Consumer: T014. **Commit gate**: `just test-commit` (private), in addition to this task's stated acceptance."
    acceptance = "The complete requirement in the description and the stated acceptance of its unit."

### Unit 5: T019

**Shared recording release routed to ai-review-ci**

Paths: (none in this repository)

**Acceptance**: ai-review-ci feature000 T009 is on its repository's main, and its revision is this task's evidence.

**Checkpoint**: run the existing private `just test-commit` gate before the workflow-owned commit, then `just test-push` before its publication.

- [ ] T019 id = "T019"
    order = 10
    prerequisites = []
    requirements = []
    evidence = {"pending":"Published ai-review-ci feature000 T009 revision."}
    goals = []
    description = "Route [ai-review-ci feature000 T009](https://github.com/dzackgarza/ai-review-ci/blob/29cfa5c/specs/000-feedback-loop/tasks.md) ([dzackgarza/ai-review-ci#573](https://github.com/dzackgarza/ai-review-ci/issues/573)), the released shared publication and current-core recorder/reader tuple, to its implementer. Accepted on the delivered result: QC T009 on ai-review-ci main, whose revision is this task's evidence. Consumer: T014. **Commit gate**: `just test-commit` (private), in addition to this task's stated acceptance."
    acceptance = "The complete requirement in the description and the stated acceptance of its unit."

### Unit 6: T014

Paths: justfile, scripts/build-timing.sh, scripts/lean-admission.sh, docs/build-timings.md, .github/workflows/ci.yml, tests/test_lean_admission.py, tests/focused_build/**, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**

- [ ] T014 id = "T014"
    order = 11
    prerequisites = ["T018","T019"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Complete local adoption of the released shared core recorder, reader and publication interface as a separately assigned software task. Inputs are the actual [QC000 T009 release][core-recording], routed by T019, the ai feature000 T004 native checkpoint that it hands to this `speckit.nativeGit` repository, routed by T018, its AI000 T001 contract, and this repository's existing pinned Lean caller/admission/publication sources. This task precedes T015's resident producer work. It does not gate the mathematical tasks T001–T012, and it requires no new T001 declaration, T011 release or CAS baseline. Wire the released interface at the existing `justfile` entries, `scripts/build-timing.sh`, `docs/build-timings.md` and CI/publication boundary before this task's first selected preparation/build/check. In this repository the publication boundary is the T018-routed ai T004 native checkpoint; add no second CI publication of the records. Reuse the shared lifecycle/native-observation recorder and reader. Preserve each existing caller's selection, admission, timeout, native result and output policies, source/compiler/Mathlib/input identity and E4 budgets. Deliver the complete locally usable interface, including immediate local history and the same records after ordinary publication. Every actual selected preparation, compiler/build job and instrumented public/nested computation has its declared constituent evidence; cache reuse is not new work, and a pending surviving operation is not falsely completed or interrupted. Preserve actual relevant child-input fingerprints, unset versus empty, and the shared prohibition on persisting raw environment values or leaking them through error diagnostics. No additional recorder, parser, scheduler, history store or consumer feature opt-out is introduced.\n\nFixed focused acceptance is the future `LeanAdmissionTest.test_shared_recording_ingress` in the existing `tests/test_lean_admission.py`, selected with `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_shared_recording_ingress` through the existing admitted/shared-recording test boundary. It invokes the real prepared public caller `just test-file LeanCategories/CategoryTheory/OneCat/Universes.lean` in an isolated owner fixture, using the actual pinned Lean/Lake and prepared dependencies, rather than the stub Lake in the existing recipe regression. This working selector performs exactly one admitted invocation of that genuinely unbuilt selected target and checks its native result and same-run local constituent history. It does not run the remaining control matrix, force publication or repeat the computation to obtain a timing record. Complete-unit acceptance separately retains the fixed controls in this same test owner: `test_shared_recording_reuse_publication` observes the first two ordinary fresh/up-to-date runs and their unchanged IDs through ordinary publication; `test_shared_recording_elaboration_failure` observes a real Lean elaboration failure; `test_shared_recording_interruption` interrupts an actual admitted Lean producer. These cases remain mandatory at the complete unit milestone and CI; they are not extra invocations in the working selector. The failure copy adds `#check formalRecordingMissingDeclaration` and must return the actual unknown-identifier diagnostic/nonzero outcome; the interruption control uses an isolated Lean `#eval IO.sleep 5000` invocation with the existing `LEAN_TEST_TIMEOUT=1s` caller bound and must retain its actual timeout outcome. These are native software controls, not new mathematical declarations or alternative proof authority. Each invocation occurs once for its case; its evidence is read without rerunning it. Assert the exact selected source/input/compiler/dependency identity, actual admission and producer relationship, native fresh/reuse/failure/interruption dispositions, measured constituent intervals from their actual source, and the same invocation/result IDs in the released reader. The first two ordinary records must both be visible locally before publication and remain the same two records in published history, with no duplicate, manual archive, forced publication or substituted later timed run. Retain any still-pending operation until its actual terminal event; an outer timer, log replay, stubbed producer or QC's own conformance test cannot satisfy local adoption. The existing admission and nested-output regressions remain mandatory. The complete matrix runs at the unit milestone/CI through the existing full-file command `python3 -m unittest discover -s tests -p test_lean_admission.py`, rather than being reconstructed by expanding the working selector. Publish the actual local source/release tuple and focused-case evidence for T015 and for the formal checks made after this publication. Private checks: `just test-commit` on the actual staged scope and `just test-push` at this complete software milestone."
    acceptance = "The complete requirement in the description."

### Unit 7: T015

Paths: scripts/beam-loop.sh, scripts/beam_probe.py, scripts/lean-admission.sh, scripts/beam-release-workspace.sh, docs/beam-feedback.md, tests/test_lean_admission.py, justfile, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**

- [ ] T015 id = "T015"
    order = 12
    prerequisites = ["T014"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Deliver the complete early admitted resident-producer interface as a separately assigned software task. Inputs are completed T014 and the actual existing #248 sources at feature001 T360/T364. Begin in the initial core milestone; this task does not depend on T001's new mathematics, T011, CAS T168, T009, T012 or T172. It may proceed alongside the mathematical witness once T014 is complete. Reuse or complete the resident/admission mechanisms at their existing owners, without treating the wider #248 programme as done. Deliver one admitted resident producer with ordinary attached clients, supported synchronization, checkpoint/import refresh, release and recovery. Record the actual workspace, revision, compiler/options/dependency identity, producer PID and canonical shared lock identity, acquisition and release. The owner starts once and remains warm across ordinary operations; the client owns source edits. No raw or second producer bypasses admission, and ordinary work does not re-prepare unchanged inputs or recreate the owner per request. Preserve T360's actual ordinary maximum, total entry/wait/completion deadline, delivery exception and distinct before-start refusal. Preserve T364's actual supported checkpoint/setup/import-closure checks and recovery dispositions: retain real error data and phase; a confirmed worker exit and an unconfirmed no-reply failure are not interchangeable; stop and confirm cleanup before any replacement or independent ordinary batch verification. No recovery plugin, overlapping owner, cache destruction or inflated timeout is introduced.\n\nFixed focused acceptance is the future `AdmissionOwnershipTest.test_core_resident_feedback` in the existing `tests/test_lean_admission.py`, selected with `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_core_resident_feedback` through the existing admitted/shared-recording test boundary. Use the real pinned Beam/Lake with the existing `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` and `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean` caller/importer pair described in `docs/beam-feedback.md`; no future PublicTransport declaration or mocked Beam result supplies this acceptance. The working selector performs exactly one admitted attached-client check of the prepared current Cardinality source, returning its current versioned diagnostics and the actual already prepared owner/PID/lock identity. It does not run source-edit, stale-state or recovery experiments in that invocation. Complete-unit acceptance separately retains the fixed native matrix in this same owner: `test_core_resident_refresh_and_identity` observes one actual owner/PID/lock across two attached operations and a real isolated source edit, checkpoint and affected-importer refresh; `test_core_resident_stale_or_incomplete` distinguishes stale version from incomplete synchronization; `test_core_resident_semantic_error` retains a real semantic failure; `test_core_resident_reported_loss` exercises the existing confirmed worker-loss path; `test_core_resident_no_reply_cleanup` exercises unconfirmed no-reply stop/cleanup. Preserve each request's actual failure/result evidence and verify settlement releases that same admission identity with its actual terminal status. This entire matrix remains mandatory at the complete unit milestone and CI, separate from the one-request working selector. The existing ownership/refusal/deadline controls still apply. Publish these same actual source/input/constituent records through T014's adopted reader/publication boundary. This is the complete usable finite-core resident interface. It does not certify the later diagonal edit or a current CAS result. T013 consumes this release and must still re-establish its actual current identity and complete the full post-baseline mathematical-edit/consumer observation. Private checks: `just test-commit` on the actual staged scope and `just test-push` at this complete software milestone."
    acceptance = "The complete requirement in the description."

### Unit 8: T020

**Working-baseline freeze routed to cas-dsl**

Paths: (none in this repository)

**Acceptance**: cas-dsl feature001 T168 is on its repository's main, and its revision is this task's evidence.

**Checkpoint**: run the existing private `just test-commit` gate before the workflow-owned commit, then `just test-push` before its publication.

- [ ] T020 id = "T020"
    order = 13
    prerequisites = ["T011"]
    requirements = []
    evidence = {"pending":"Published cas-dsl feature001 T168 revision."}
    goals = []
    description = "Route [cas-dsl feature001 T168](https://github.com/dzackgarza/cas-dsl/blob/0c679138e10e215d5de8bae023a854c88efca505/specs/001-categorical-research-language/tasks.md) ([dzackgarza/cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2)), the working consumer's recorded baseline freeze, which consumes T011's initial publication, to its implementer. Accepted on the delivered result: cas-dsl T168 on cas-dsl main, whose revision is this task's evidence. Consumers: T009, whose first public source publication follows the freeze, and T012, which supplies the extension pin after it. **Commit gate**: `just test-commit` (private), in addition to this task's stated acceptance."
    acceptance = "The complete requirement in the description and the stated acceptance of its unit."

### Unit 9: T009

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T009 id = "T009"
    order = 14
    prerequisites = ["T006","T007","T011","T020"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Define the diagonal at the existing pointed-set owner using product pairing of two identity maps. Inputs: T006, T007, T011 and cas-dsl T168's recorded freeze, routed by T020. Keep the extension absent from the initial public pin and unexposed to baseline development; isolated formal preparation outside this dispatched task may precede that freeze. Prove its two projection equations and naturality. Acceptance: its executable derivation uses only the already released primitive API, introduces no new primitive port, and has the general mathematical domain stated in the specification. Publish its actual checked Lean body through the same normalized computation derivation interface. The public source addition is `LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean`, with `CasCatalogue.Foundation.PublicTransportExtensions.diagonal` and its exact operation publication. The complete family is `∀ X : FinPointed, X ⟶ Ppt(X,X)`, where Ppt is T006's chosen pointed product, with the well-typed equations `diagonal X ≫ π₁ = 𝟙 X`, `diagonal X ≫ π₂ = 𝟙 X`, and, for every `f : X ⟶ Y`, `diagonal X ≫ Ppt.map(f,f) = f ≫ diagonal Y`. The required whole-family body equality is `diagonal = (fun X => Ppt.pair (𝟙 X) (𝟙 X))` at those selected endpoints. Its first public source publication follows T168, routed by T020, and supplies T013's genuine source-current edit/refresh observation; T010 is not required to finish this unit. Consumer: T010, T012, T013; cas-dsl 001 T169, the independent C11 source producer T180 and the complete current-consumer producer T179. Fixed check: `CasCatalogue.Foundation.PublicTransportExtensionChecks.diagonalLaws`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

### Unit 10: T021

**Fixed C11 source routed to cas-dsl**

Paths: (none in this repository)

**Acceptance**: cas-dsl feature001 T180 is on its repository's main, and its revision is this task's evidence.

**Checkpoint**: run the existing private `just test-commit` gate before the workflow-owned commit, then `just test-push` before its publication.

- [ ] T021 id = "T021"
    order = 15
    prerequisites = ["T009","T020"]
    requirements = []
    evidence = {"pending":"Published cas-dsl feature001 T180 revision."}
    goals = []
    description = "Route [cas-dsl feature001 T180](https://github.com/dzackgarza/cas-dsl/blob/0c679138e10e215d5de8bae023a854c88efca505/specs/001-categorical-research-language/tasks.md) ([dzackgarza/cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2)), the independently authored and qualified post-freeze C11 source, which consumes T011, T009's post-freeze diagonal publication and the T168 freeze, to its implementer. Accepted on the delivered result: cas-dsl T180 on cas-dsl main, whose revision is this task's evidence. Consumers: T022 and T013. **Commit gate**: `just test-commit` (private), in addition to this task's stated acceptance."
    acceptance = "The complete requirement in the description and the stated acceptance of its unit."

### Unit 11: T022

**Current-consumer operation routed to cas-dsl**

Paths: (none in this repository)

**Acceptance**: cas-dsl feature001 T179 is on its repository's main, and its revision is this task's evidence.

**Checkpoint**: run the existing private `just test-commit` gate before the workflow-owned commit, then `just test-push` before its publication.

- [ ] T022 id = "T022"
    order = 16
    prerequisites = ["T015","T011","T009","T021"]
    requirements = []
    evidence = {"pending":"Published cas-dsl feature001 T179 revision."}
    goals = []
    description = "Route [cas-dsl feature001 T179](https://github.com/dzackgarza/cas-dsl/blob/0c679138e10e215d5de8bae023a854c88efca505/specs/001-categorical-research-language/tasks.md) ([dzackgarza/cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2)), the complete initialized current-CAS operation and observation on the fixed C11 source, which consumes T015, T011, T009 and T180's source, to its implementer. Accepted on the delivered result: cas-dsl T179 on cas-dsl main, whose revision is this task's evidence. Consumer: T013, whose focused acceptance runs that operation. **Commit gate**: `just test-commit` (private), in addition to this task's stated acceptance."
    acceptance = "The complete requirement in the description and the stated acceptance of its unit."

### Unit 12: T013

Paths: scripts/beam-loop.sh, scripts/beam_probe.py, scripts/lean-admission.sh, scripts/beam-release-workspace.sh, docs/beam-feedback.md, tests/test_lean_admission.py, justfile, :(glob)records/timing/**, specs/010-public-api-functorial-transport/**

- [ ] T013 id = "T013"
    order = 17
    prerequisites = ["T015","T011","T009","T021","T022"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US3] Complete the full finite-core shared-environment feedback loop using completed T015's resident-producer release and T014's adopted recording boundary. This is a separate software integration assignment; the mathematical T009 author supplies the real edit. The separately assigned cas-dsl T180 acceptance author first publishes the independently fixed post-freeze C11 source and its public map/projection expectations; the cas-dsl T179 implementer then delivers the complete initialized current-consumer operation and versioned observation using that immutable source. Inputs are completed T015 and T179 (routed by T022), T180's exact C11 source publication (routed by T021), the finite-core declarations/consumer tuple, T011's initial public interface, CAS T168's actual working baseline and T009's actual post-baseline source addition. T179 consumes T015/T011/T168/T009 and T180, and does not wait for T013 or final T171. T013 then performs every producer-and-current-consumer check below using that actual delivered operation; final CAS T171 consumes the completed qualification. T014/T015 deliver their complete early interfaces without these later inputs. Neither T010/T012, completion of T169, T172 nor full completion of #248/T088/T350–T364 is a prerequisite. T013 retains the complete producer-and-current-consumer acceptance below; the earlier producer release alone cannot close it.\n\n1. Consume the actual completed T015 resident/admission release and confirm its supported synchronization, checkpoint/import refresh, release and recovery on this current workspace/consumer tuple. Record its actual workspace/toolchain/producer and shared admission identities. Keep the admitted owner across ordinary operations; no early implementation remains hidden in this later assignment. The complete T015 behavior remains a prerequisite and must hold during the integration, not merely in its earlier qualification.\n2. First run the already working T011/T168 consumer and record its source and dependency tuple, including the declared absence of the new diagonal operation. Preserve that exact frozen baseline for the independent T169 trial. In a separate current workspace, observe the T009 mathematical author's genuine first public source edit introducing the diagonal after the recorded T168 freeze. Isolated proof preparation does not count as this public edit, and an earlier T004 edit cannot satisfy it. Inspect current source-located diagnostics and goals, repair any actual elaboration/proof failure, and refresh the exact affected importer and current cas-dsl consumer. Distinguish the successful current result from a real semantic failure, stale-version refusal, incomplete request and an old consumer result. Use the existing T350/T351/T352/T357 facilities and their exact relevant declaration closure, without treating their broader matrices as completed or requiring them wholesale. The formal author receives no native answers as mathematical authority.\n3. Deliver one accepted source/dependency/toolchain/platform/effective-option tuple, the real edit and source owner, current producer/consumer revisions, versioned diagnostic and refreshed-consumer evidence. Measure the formal edit, checkpoint and required dependent refresh under the actual admitted E4/#248 budgets, including the 60-second default edit tier and the distinct ordinary-producer/delivery boundaries. Then, after explicit worker/engine initialization on that refreshed current tuple, separately measure and require cas-dsl's original warm-cell response below two seconds. Retain both actual intervals and their source/dependency identities; do not impose a combined two-second formal edit-to-consumer bound. Correct a concrete obstruction at its actual tooling owner; a warm no-edit probe, stale success or installation alone does not satisfy this task. Publish the actual source/input/environment and constituent timing events through the released shared recorder at its declared evidence cut; stale out-of-Git history or an outer timer alone is not current durable evidence. Preserve the full #248 obligations and shared resource/quality controls.\n\nConsumer: cas-dsl 001 T171, before its complete core exit T172. This is a complete finite-core feedback deliverable; it does not close the broader tooling programme or certify a native mathematical computation. Fixed source/check pair: the T009 author's actual required post-baseline public interface addition in `LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean` and its `PublicTransportExtensionChecks.diagonalLaws` general importer. The separately assigned mathematical author owns that edit; this tooling task observes it. Exact producer selectors: `just check-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean` then `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`, with the intervening supported checkpoint and dependency refresh. Reuse the actual source-version, stale-request, incomplete-sync, semantic-error and admitted-producer outcomes described in docs/beam-feedback.md. Run the existing focused admission checks with `python3 -m unittest discover -s tests -p test_lean_admission.py`. The initialized current-CAS observation uses the completed CAS T179 public operation and T180's independently authored, fixed post-freeze source: `just test-file tests/core-transport/C11.cas` after explicit initialization on the refreshed tuple. T180 fixes the already admitted C07 two-point pointed object X and its existing points a,b. Its returned map is the actual `diagonal X : X ⟶ Ppt(X,X)`, with `diagonal X ≫ π₁ = 𝟙 X` and `diagonal X ≫ π₂ = 𝟙 X` at the selected product endpoints. Evaluate the returned map at a,b and continue through each actual projection, recovering that same input point. These fixed concrete observations retain T009's general law for every admitted X. Consume its actual map/projection observations, diagnostics and failed/stale/incomplete controls; final T171 integrates completed T013 afterward. The exact complete producers are [CAS T180 and T179 at 79cb604f](https://github.com/dzackgarza/cas-dsl/blob/79cb604f48e51bfaa63f9d0f5bfda7f3d347e395/specs/001-categorical-research-language/tasks.md). A formal-side substitute or the historical registry demo cannot supply it. C10 remains the independent representation-substitution trial of unchanged C01–C09; it is not this working diagonal selector. The old consumer is never silently retagged as current. This feedback task does not close T010/T012 or substitute for T169's complete independent unchanged-baseline trial. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

### Unit 13: T010

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T010 id = "T010"
    order = 18
    prerequisites = ["T003","T007","T009"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Expose Arrow(FinPointed), its commuting-square morphisms and its domain functor, using the existing generic arrow constructor. Inputs: T003, T007, T009. Keep this source addition unexposed to the initial runtime baseline; its separate release is exercised after cas-dsl T168's recorded freeze. Its parameterized source/target/defining-map/square-component prerequisites are already in T001/T011's initial closure; no new domain/component native port may be introduced for this trial. The fixed composed functor has type `D : Arrow(FinPointed) ⥤ Arrow(FinPointed)`. On `a : A ⟶ B`, set `D.obj a := Arrow.mk (diagonal A : A ⟶ Ppt(A,A))`. On a square `(u : A ⟶ A', v : B ⟶ B')`, set `D.map(u,v) := (u, Ppt.map(u,u))`; its square equation is the exact naturality equation `Ppt.map(u,u) ∘ diagonal A = diagonal A' ∘ u`. Require both functor laws and the actual public projection equations. Publish the required FinPointed-specific comparison components as genuine morphism families through the existing morphism interface, with exact references, checked bodies and dependent endpoints. Assemble their actual component maps through the initial generic square interfaces; retain the owning natural comparison. Neither a cell identifier nor a derived constructor path grants native execution permission. Include the existing `arrowIdentityComparison` instantiated at FinPointed: at each arrow f its component is the identity square, with the identity maps on f's public source and target. Publish this complete family under its exact morphism reference and prove its equality to that declared comparison component. This supplies contract feature 002 T005's constructor-component execution control without adding a native operation. Acceptance: the new source has the operation without edits to the earlier finite-set or pointed-set definitions; squares violating commutativity are excluded; existing generic arrow/comparison declarations and checked computation body publication are reused. Consumer: T012; cas-dsl 001 T169 and leaf witness 089. Fixed check: `CasCatalogue.Foundation.PublicTransportExtensionChecks.arrowPointedCompositeLaws`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

The formal author receives the baseline's public-API pin and freeze/control
identity, plus the mathematical task. Downstream implementation code, native
answers, or evaluation traces do not enter the mathematical source material.

### Unit 14: T012

Paths: LeanCategories/Catalogue/**, Integration/**, README.md, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T012 id = "T012"
    order = 19
    prerequisites = ["T001","T002","T003","T004","T005","T006","T007","T008","T009","T010","T011","T020"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] Complete the formal milestone: the full T001–T011 requirements, independent source review and required Lean delivery checks hold at one published revision. Record the actual revision, declarations, general proofs, finite comparisons and consumer-import evidence at this feature. Inputs: T001–T011 and T168's recorded unchanged baseline, routed by T020. Supply the separate extension pin after that freeze; isolated earlier formal preparation does not close this release or expose the additions to baseline development. Acceptance includes the two extension bodies, their complete checked laws, T010's exact component-family publications and fresh consumer import, with the initial primitive API preserved. Consumer: cas-dsl 001 T169 and the extension portions of contract feature 002 and leaf witness 089. This task does not depend on T169's runtime acceptance; its mathematical release enables that acceptance. The end-to-end core gate T172 remains open until the kernel, contract, skeleton leaves and independent runtime acceptance also work. Fixed check: `CasCatalogue.Foundation.PublicTransportExtensionChecks.extensionPublication`. Focused verification: `lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`. Fresh published-pin check: `lake lean RegistryConsumer.lean` in `Integration/RegistryConsumer`, after aligning its compiler/Mathlib tuple and normal remote dependency refresh; its baseline v4.36 pin is not sufficient. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

### Unit 15: T023

**Final compatible base routed to cas-dsl**

Paths: (none in this repository)

**Acceptance**: cas-dsl feature001 T182 is on its repository's main, and its revision is this task's evidence.

**Checkpoint**: run the existing private `just test-commit` gate before the workflow-owned commit, then `just test-push` before its publication.

- [ ] T023 id = "T023"
    order = 20
    prerequisites = ["T012","T013"]
    requirements = []
    evidence = {"pending":"Published cas-dsl feature001 T182 revision."}
    goals = []
    description = "Route [cas-dsl feature001 T182](https://github.com/dzackgarza/cas-dsl/blob/0c679138e10e215d5de8bae023a854c88efca505/specs/001-categorical-research-language/tasks.md) ([dzackgarza/cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2)), the immutable final compatible base B, which consumes T012's extension publication and T013 through cas-dsl T171, to its implementer. Accepted on the delivered result: cas-dsl T182 on cas-dsl main, whose revision is this task's evidence. Consumer: T016. **Commit gate**: `just test-commit` (private), in addition to this task's stated acceptance."
    acceptance = "The complete requirement in the description and the stated acceptance of its unit."

### Unit 16: T016

Independently chosen mathematics after the final base.

Paths: LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, README.md, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**

- [ ] T016 id = "T016"
    order = 21
    prerequisites = ["T012","T013","T023"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] After the CAS-DSL owner has published the immutable final relevant baseline B (cas-dsl feature001 T182, routed by T023) (including the actual selected native representations, evaluator, contract, consumer and all fixed C01–C14 and mixed-engine evidence), independently choose the mathematical construction for the new derived-operation extension and the mathematical source category and structural functor for the new-source extension. Use separate mathematical choice authorities, not the kernel, contract, old-consumer, native or protected-source authors. Neither choice may be preselected during baseline work. Fix the actual objects, arrows, dependent domains, constructor inputs, structural actions, comparison maps, and exact theorem statements. The derived operation is genuine on the existing admitted objects and arrows, expressible by grounded checked composition of existing operations, with no added primitive. The new source category is genuine, with a structural functor to an already admitted category; specify the inherited operation by its actual object/arrow action and required public API, not a forwarding alias. Publish these definitions and statement-level checks additively without changing any B declaration. Consumer: the CAS-DSL owner's independent protected-source task fixes the literal questions, exact protected expected relations, and returned-map continuations from these definitions and mathematical statements; affected native work starts only after that protected source fixation. Disclose no protected relations or fixtures to implementers. Receiving owners assign their own exact task IDs. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."

### Unit 17: T017

Complete checked laws and additive release.

Paths: LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, README.md, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**

- [ ] T017 id = "T017"
    order = 22
    prerequisites = ["T016"]
    requirements = []
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] From T016's actual separate mathematical choices and fixed definitions, prove every typing, identity, composition, naturality, admission, defining-map and required realization comparison law in the independently fixed mathematical statements. Publish the checked derived bodies with exact reference and grounded dependencies; the derived extension has no new primitive, and the new-source extension introduces native primitives only for its genuinely new-source irreducible public operations. Mathematical correctness is independent of any provider result. Check the additive release against the exact immutable B and preserve all old declarations and interfaces. Supply the contract owner's additive-interface task with the actual published additive typed interface and the native owner's new-source-primitive task with its admitted public native obligations (not protected extension sources). Consumer: the CAS-DSL owner's independent trial task uses the checked definitions, this complete formal release and the independently published receiving interface/native additions. If a change to B is necessary, the CAS-DSL owner must refreeze a repaired fully qualified base before new independent choices, statements, sources and trials. Previously disclosed choices cannot establish the new independence. These tasks neither replace fixed T009/T010/T012 nor discharge H217/T217 or the later full T056 trials. Only workflow-owned verification evaluates the fixed statement/proof acceptance and release inputs, with protected oracle and diagnostics isolation. Focused verification: the protected statement/proof and fresh consumer-import checks at the exact additive publication module fixed by T016/T017; no author-chosen sample or changed base declaration. Private unit check: `just test-commit` on the actual staged scope."
    acceptance = "The complete requirement in the description."
<!-- itree-task-document:v1:end -->

## Later interfaces and implementation dispatch

[core-recording]: https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md

[downstream-owners.md](downstream-owners.md) maps every existing category version
to its exact owning formal tasks and domain requirements. Those tasks include
three actual child IDs per version at their own feature: constructor/API
completion, map and derived-body actions with their typing laws, and remaining
laws/comparisons/publication. All three checkboxes must close before that version
is complete. This feature links their actual completion state rather than
duplicating it or treating a broad historical parent as already satisfying it.

For cas-dsl-directed later mathematics, cas-dsl 001 T172 precedes the mapped work,
except for an explicitly named prerequisite of T001–T012 or the actual post-final-base T016/T017 qualification. A later version's
wider domain is a distinct required obligation even when it reuses the same
general declaration. A completed earlier version or a source search does not
complete that expansion.

## Dependency order

Use the checked
[core dependency DOT](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/core-dependencies.dot)
for cross-owner order. Each task's Inputs name its actual formal declaration
closure. Unit numbering groups attributable commits and does not add unrelated
prerequisites. Routing tasks T020 (CAS T168), T021 (CAS T180), T022 (CAS T179) and T023 (CAS T182) carry the cross-owner edges below into this list's prerequisites. The explicit software edges are T018 → T014, T019 → T014 and
T014 → T015; T014 is not a prerequisite of T001 or of any other mathematical
task. Completed T015/T011, CAS T168's actual
freeze, T009's genuine post-freeze public addition and CAS T180's independent
fixed C11 source feed the complete CAS T179 operation; T179 → T013 → CAS T171
→ T172. CAS T180 is separately complete before T179 and does not require
completed T169. T015 has no dependency on the new mathematics or runtime
baseline and is not a new prerequisite of T001. T013 follows T009 before
T010/T012 when using the displayed order; those two extension tasks and C10's
representation replacement are not its prerequisites. The initial publication
never depends on or exposes the later extension definitions. Independently
supplied extension bodies are exercised against the recorded unchanged
baseline; isolated preparation need not wait for the freeze.
For final qualification, the CAS-DSL owner's final-base freeze precedes T016,
which precedes T017. T016 precedes the CAS-DSL independent protected-source
task; T017 precedes the contract owner's additive-interface task and the native
owner's new-source-primitive task where genuinely new-source primitives are
required. The CAS-DSL independent trial task consumes the complete published
additions; the native owner verifies the tested final tuple afterward and CAS
T172 requires that verification. Each receiving owner assigns its own exact
task ID for these obligations. The fixed T009/T010 release remains a
prerequisite of the base, not of the independent choice procedure before
freeze.

Each independent drafting assignment names these exact tasks; Lean checks obey
the repository's shared resource-admission rules.
