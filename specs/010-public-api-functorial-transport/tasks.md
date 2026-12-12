# Tasks: public API functorial transport

Input: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md).
All implementation boxes are open. They are not planning-completion markers.

Each task is owned by a separately assigned lean-categories implementer. It uses
the exact mathematical sources and public declarations, never backend code or
answers. Its handoff includes the commit, declarations, checked statements,
validation evidence and consuming task. Existing owner tasks named below retain
their full acceptance; reuse their completed output instead of authoring it twice.

Use the exact authenticated task assignments in
[Owner task dispatch](plan.md#owner-task-dispatch). Future mathematical tasks
retain their statement/proof workflows and independent source review; Unit
headings do not add feature-wide prerequisite edges to those assignments.

Each Unit is one attributable commit. Every task's stated mathematical acceptance
is checked at its declared types. The private unit-commit recipe is `just
test-commit` through the actual staged-scope hook. The initial release T011,
extension release T012 and finite-core feedback T013 are milestones whose private
push recipe is `just test-push` through the actual outgoing-ref hook. Record
commands, results and revisions privately in the owning native run. These recipes
are additional existing delivery checks, not substitutes for the mathematical
laws or independent source review; no new validation runner is introduced.

Before T001’s first actual preparation, build or check, adopt and consume the separate
[ai-review-ci feature000 T009][core-recording] producer's published core-ready
recording tuple. Its inputs are ai feature000 T001 and QC feature000
T001/T002/T003/T006/T008. Use its actual source/input identity, measured
constituent events and durable publication at the declared cut. Full QC T010
and ai T002/T003 remain later obligations; historical out-of-Git hook logs do
not supply this release. T001 owns the thin local adoption below; possessing
the external tuple alone does not make the local entry points use it. This planning assignment does not require that future
implementation to exist.

## Fixed mathematical statement and focused check bindings

Every displayed Lean selector runs through the existing admitted producer via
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

### Unit 1: T001, T002, T003

Paths: justfile, scripts/build-timing.sh, docs/build-timings.md, .github/workflows/ci.yml, tests/focused_build/**, tests/test_lean_admission.py, LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/Computation.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T001 First adopt the released QC000 T009 core-ready tuple at this owner's
  existing `justfile` entry points, `scripts/build-timing.sh` recording boundary,
  `docs/build-timings.md` reader instructions and CI/publication boundary before
  this task's first actual preparation, build or check. Assign the software
  adoption through its actual tooling workflow; retain mathematical statement
  and proof workflows for the declarations below. Reuse the shared lifecycle/
  native-observation recorder and reader, without another timing parser,
  scheduler or history store. Preserve command selection, admission, timeout,
  native outcomes and exact source/compiler/input identity. The first selected
  preparation and `just test-file` invocation must produce shared actual
  constituent events, distinguish fresh work from reuse and failed/interrupted
  work, and publish/read their durable records under `records/timing/`.
  Verify that same invocation through the shared reader and existing publication
  path; an old aggregate log or a second timed run is not its evidence. Preserve
  E4's focused budget without imposing the CAS warm-cell bound on a rebuild.
  Expose the finite set/map public interface at the existing set owners:
  exact objects and endpoints, application, identity, composition and extensional
  equality, empty and singleton objects, and finite-domain restrictions of the
  general declarations. Reuse the relevant actual declarations of 001 T089 and
  existing Mathlib FintypeCat; do not wait for unrelated parts of 001 or 005.
  Include the exact finite regression closure: Core(FinSet) has selected
  isomorphisms with public forward and inverse maps and both inverse laws;
  finite cardinality has its actual discrete cardinal target, public finite
  observation/comparison, and object/map action with identity/composition laws.
  Reuse 001 T089's existing core/cardinality declarations. This finite interface
  does not require the full later Core(Sets) or Cardinals versions.
  For each public constructor input, identify its declared category and public
  producer. Complete the existing computation interface's exact missing object
  reference: add an `ObjectId` arm to `ComputationRef`, resolved through the
  existing `ObjectEntry` declaration and full dependent family type. Extend its
  public probes for unknown/wrong object references, dependent parameters and
  selected-object/universe specialization; preserve the other reference kinds
  and their whole-family checks. No new body or object registry is introduced.
  Preserve exact tagged references through checked template application even
  when method and functor declarations share one Name; T008 supplies the actual
  alias probes. No name/type/provider-order inference selects a public address.
  Authority comes from the existing typed publication, never from a count of
  current registrations; adding an unrelated alias cannot reinterpret a call.
  Include the existing generic parameterized Arrow constructor and the public
  source, target, defining-map and commuting-square component families needed
  by the later source extension. Publish their full dependent signatures and
  checked derivations where derived; any required primitive binding belongs to
  this initial closure. This does not publish the FinPointed-specific source
  addition or composed operation of T010.
  Acceptance: checked types and equations for arbitrary finite objects
  and maps, plus empty-domain and unequal-map separating cases. Consumer: T002,
  T003 and cas-dsl 001 T161.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.publicFiniteInputs`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Exact reference/proof admission controls also run `lake env lean LeanCategories/Catalogue/Registry/ComputationProbes.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

- [ ] T002 Expose the singleton-point API and the parameterized finite coproduct
  S(X,Y), its dependent injections iL(X,Y)/iR(X,Y), cotupling at those exact
  parameters, the derived S.map action, computation/uniqueness and functor laws, and finiteness
  closure. Inputs: T001. Reuse the general coproduct construction and its existing
  owner from 005 T010, adding only absent public interfaces. Acceptance: arbitrary
  source maps satisfy the two cotupling equations and uniqueness; empty summands
  are admitted; the target's inputs are themselves public API results. Publish
  the derived `S.map` body through `normalized_computation_derivation` using the
  existing copair, injection and composition families, with full-family equality;
  no new primitive `S.map` port is required. Consumer:
  T004 and the published contract.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.chosenCoproductLaws`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

- [ ] T003 Expose the finite restriction of Pointed and its public construction,
  selected-point and underlying-object operations; expose pointed map construction,
  underlying-map action and the point-preservation equation. Inputs: T001. Reuse
  Mathlib Pointed/Pointed.Hom and the existing generic category constructors.
  Acceptance: explicit object/map and selected-point/forgetful comparisons
  between the standard Pointed category, the catalogue's Elements(identity)
  realization and their finite restrictions; the point returned publicly is the selected point; a function
  violating point preservation is excluded by the actual morphism type.
  Consumer: T004–T006 and the published contract.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.pointedConstructors`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

### Unit 2: T004, T005, T006, T007, T008

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T004 [US1] Construct free pointing F by the public singleton, coproduct, map and
  pointed constructors. Inputs: T002, T003. Prove its object and arrow equations,
  identity and composition for all functions, and the comparison with Mathlib
  typeToPointed's Option model. Prove the finite restriction preserves its actual
  general meaning. Acceptance includes F of the empty set and a noninjective map;
  F.map obtains X/Y from f's public endpoints and calls S(f,id) at the same
  parameterized chosen endpoints as F(X)/F(Y), satisfying both injection equations.
  It never recovers X or the injections from a plain F(X) carrier;
  neither a stored constructor recipe nor a new primitive F port is used.
  Publish the actual object/arrow body through the existing checked computation
  derivation API, retaining the law-bearing functor and its complete dependent
  type. Ordered slots and registered public heads in that Lean term supply its
  calls; a named atomic functor alone is not an executable publication.
  Its whole-family equality is to the registered public chosen-coproduct model
  of F. The comparison with the Option/Pointed model is the proved natural
  isomorphism, not an asserted equality of different carrier types.
  Consumer: T005, T007, T011; cas-dsl 001 T165.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.freePointingLaws`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

- [ ] T005 [US1] Construct U from the public underlying-object/map operations and prove
  the object and arrow actions of U composed with F. Inputs: T003, T004.
  Acceptance: the composite has underlying set X coproduct singleton and map
  f coproduct identity, with checked identity/composition laws. An arbitrary
  pointed object is admitted without any F-construction history. Consumer:
  T007, T011; cas-dsl 001 T165–T166.
  Publish the checked ordinary Lean derivation of U and its composite, allowing
  their public projections to return already correctly typed values directly.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.forgettingCompositeLaws`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

- [ ] T006 [US1] Expose parameterized finite set products P(X,Y), their dependent
  projections, pairing and P.map at those exact chosen endpoints, then construct
  finite pointed products and their map action by those APIs and selected points.
  Inputs: T001, T003. Prove the pointed universal property and the product functor
  laws on arbitrary pointed maps. Acceptance: the selected product point and both
  projections obey their defining equations, including distinct points on an
  equal underlying carrier. Public cone objects or parameterized projection APIs
  provide the actual universal maps; arbitrary pointed carriers expose no cone.
  Publish `P.map` and the pointed-product object/map bodies through the existing
  normalized computation derivation interface, with their whole-family proofs.
  Pairing, projections and composition supply the computational dependencies;
  no `P.map` or per-pointed-product primitive is required.
  Consumer: T009, T011; cas-dsl 001 T167.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.chosenProductLaws`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

- [ ] T007 [US1] Expose checked composition and identity comparisons for the declared
  functors and derived constructions, reusing Mathlib functor composition and
  existing catalogue comparison cells. Inputs: T004–T006. Acceptance: arbitrary
  composite arrow actions agree by the declared laws; parallel routes use actual
  comparison cells rather than equality of endpoints, priority or path spelling.
  Add the minimal fixed coslice C=(K↓FinSet), with K=S(1,1) and its two
  points supplied by the public singleton/injection APIs. Expose its public
  defining arrow q, codomain H(q), and commuting-triangle maps. Define H, E0, E1 and U
  as in the specification. Freeze this structural fixture to these arrows and
  identities: its complete first-binding family at FinSet is H, U E0, U E1.
  Publish their actual identity natural comparisons on objects and all maps;
  F is an explicit construction, not another implicit structural edge.
  Only this exact coslice interface is early, not the whole CosliceSets version.
  Publish the executable composite/comparison actions as checked Lean derivations
  through the existing interface, without source-specific downstream recipes.
  Publish the required finite components as genuine target-category morphism
  families through existing `MorphismEntry`/`ComputationRef.morphism`, retaining
  the actual owning cell and its dependent endpoints. C14 components use identity;
  T010/T012 retain the later FinPointed-specific Arrow component publication,
  grounded in the initial generic component-map and square APIs. A derived
  constructor path grants no native component operation.
  Preserve first-binding selection on each structural path: an incompatible
  argument telescope cannot resume the search farther down that path, and the
  surviving family is compared independently of installed primitive bindings.
  General functors do not gain undeclared inverse lifting operations. Consumer:
  T010, T011; cas-dsl 001 T165–T166.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.parallelRouteComparisons`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

- [ ] T008 [US1] Prove the specification's separating cases through the public
  declarations: no point of the empty set; a non-point-preserving map is excluded
  from Pointed.Hom; distinct selected points remain observable; unequal functions
  with equal endpoints differ; finite restrictions do not supply enumeration or
  extra structure on a larger source. Inputs: T004–T007. Acceptance: each
  positive statement and separating statement checks at its exact mathematical
  type. Include the two different points at q=id_K and the three-point object
  with endomorphism z↦0 proving no natural isomorphism E0≅E1 on the whole coslice.
  Construct that control through the same public APIs: X=S(K,1), q=iL,
  z=iR and e=[q,q∘i0], where i0:1→K is the selected first injection.
  No private enumeration or precomputed native fixture supplies these maps.
  An objectwise chosen isomorphism cannot discharge that missing route comparison.
  Required consumer behavior is rejection of the unlicensed Pointed first-binding
  ambiguity before a native call, while H/U E0/U E1 remain compared at FinSet.
  Supply the exact typed signatures needed for the first-binding arity control:
  an incompatible first binding cannot fall through to a later compatible one
  on that path. The common consumer owns that lookup check and complete-family
  comparison independently of computation availability.
  Supply the complete formal body/signature source for the public-call audit,
  including missing-source-operation and unregistered computational-leaf
  separations. Cas-dsl T161/T163 must reject the latter before native invocation;
  this task does not misrepresent current slot-use validation as that audit.
  Add the actual existing alias control: `.method ⟨"meth.cardinality"⟩` and
  `.functor FunctorId.setsCardinality` share the declaration
  `CasCatalogue.Foundation.Cardinality.setsCardinality`. In the finite restriction,
  publish the complete lawful Functor prerequisite through the exact method
  slot, preserving its tagged address and whole-family correctness. Supply the
  corresponding unaddressed shared-head body without an applicable identity
  license. Acceptance: the exact-slot case is admitted and its unresolved-alias
  counterpart is rejected before any native call, independently of installed
  bindings; equal Names/types and provider order never select a reference.
  Adding another alias leaves the addressed case's mathematical identity fixed;
  accidental uniqueness in the loaded catalogue is not publication authority.
  Use the existing computation publication and probe owners, without a new
  alias registry, expression language, mathematical domain or primitive port.
  Establish these statements without deriving the expected answer from any backend. Consumer: T011;
  cas-dsl 001 T166 and T172.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.domainAndIdentityControls`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Exact reference/proof admission controls also run `lake env lean LeanCategories/Catalogue/Registry/ComputationProbes.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

### Unit 3: T011

Paths: LeanCategories/Catalogue/**, Integration/**, README.md, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T011 [US1] Publish the exact public declarations, finite restrictions, dependent
  constructor signatures, derived executable expressions and comparison laws
  from T001–T008 through the existing catalogue/release mechanism. Inputs:
  T001–T008. Include the minimal finite Core(Sets) isomorphism/inverse APIs and
  finite-cardinality object/map action required by the original cardinality
  regression, and the minimal fixed-coslice route/comparison interfaces and
  separating proof of T007/T008. Publish T007's exact morphism references and
  checked bodies for the actual finite comparison components, with their owning
  cells and dependent endpoints. The C14 identity components require no native
  constructor-path or cell interpreter. Include T001's generic parameterized Arrow
  construction/accessor families in the initial primitive/derived closure, while
  excluding the later FinPointed-specific source addition and composed body.
  A fresh import must read the actual checked
  `template`, `plan`, `familyType`, `correctness`, exact ordered slots and object
  references via `checkedComputationDerivations`; a signature list alone fails.
  Retain exact public heads in the same body for the common consumer's closure
  traversal, with uniquely authoritative identity or applicable upstream
  comparison; ambiguous heads retain exact typed slots. Export T008's addressed
  cardinality-alias success and unaddressed rejection controls. Contract
  signatures are generated from these existing declarations,
  without a duplicate semantic registry. Acceptance: required Lean
  delivery/source-review checks pass at the
  recorded initial revision, and a clean consumer imports and applies the public
  declarations; mathematical-only existence declarations are not mislabeled
  executable; no downstream import enters the formal owner. T009 and T010 are
  absent from this initial publication. Consumer: lean-cas-dsl-leaf-contracts
  feature 002's initial contract, lean-cas-dsl-leaves feature 089's initial
  witness through that contract, and cas-dsl 001 T160.
  Fixed check: `CasCatalogue.Foundation.PublicTransportChecks.initialPublication`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`.
  Exact reference/proof admission controls also run `lake env lean LeanCategories/Catalogue/Registry/ComputationProbes.lean`.
  Fresh published-pin check: `lake env lean RegistryConsumer.lean` in
  `Integration/RegistryConsumer`, after aligning its compiler/Mathlib tuple and
  normal remote dependency refresh; its baseline v4.36 pin is not sufficient.
  Private unit check: `just test-commit` on the actual staged scope.

### Unit 4: T009

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T009 [US2] Define the diagonal at the existing pointed-set owner using product
  pairing of two identity maps. Inputs: T006, T007 and T011. Keep the extension
  absent from the initial public pin and unexposed to baseline development;
  isolated formal preparation may precede cas-dsl T168's freeze. Prove its two projection
  equations and naturality. Acceptance: its executable derivation uses only the
  already released primitive API, introduces no new primitive port, and has the
  general mathematical domain stated in the specification. Publish its actual
  checked Lean body through the same normalized computation derivation interface.
  The public source addition is
  `LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean`,
  with `CasCatalogue.Foundation.PublicTransportExtensions.diagonal` and its
  exact operation publication. The complete family is
  `∀ X : FinPointed, X ⟶ Ppt(X,X)`, where Ppt is T006's chosen pointed product,
  with the well-typed equations
  `diagonal X ≫ π₁ = 𝟙 X`, `diagonal X ≫ π₂ = 𝟙 X`, and, for every
  `f : X ⟶ Y`, `diagonal X ≫ Ppt.map(f,f) = f ≫ diagonal Y`.
  The required whole-family body equality is
  `diagonal = (fun X => Ppt.pair (𝟙 X) (𝟙 X))` at those selected endpoints.
  Its first public source publication follows T168 and supplies T013's genuine
  source-current edit/refresh observation; T010 is not required to finish this unit.
  Consumer: T010, T012, T013;
  cas-dsl 001 T169.
  Fixed check: `CasCatalogue.Foundation.PublicTransportExtensionChecks.diagonalLaws`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

### Unit 5: T010

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T010 [US2] Expose Arrow(FinPointed), its commuting-square morphisms and its domain
  functor, using the existing generic arrow constructor. Inputs: T003, T007, T009.
  Keep this source addition unexposed to the initial runtime baseline; its
  separate release is exercised after cas-dsl T168's recorded freeze. Its
  parameterized source/target/defining-map/square-component prerequisites are
  already in T001/T011's initial closure; no new domain/component native port
  may be introduced for this trial.
  The fixed composed functor has type
  `D : Arrow(FinPointed) ⥤ Arrow(FinPointed)`. On
  `a : A ⟶ B`, set `D.obj a := Arrow.mk (diagonal A : A ⟶ Ppt(A,A))`.
  On a square `(u : A ⟶ A', v : B ⟶ B')`, set
  `D.map(u,v) := (u, Ppt.map(u,u))`; its square equation is the exact
  naturality equation `Ppt.map(u,u) ∘ diagonal A = diagonal A' ∘ u`.
  Require both functor laws and the actual public projection equations.
  Publish the required FinPointed-specific comparison components as genuine
  morphism families through the existing morphism interface, with exact
  references, checked bodies and dependent endpoints. Assemble their actual
  component maps through the initial generic square interfaces; retain the
  owning natural comparison. Neither a cell identifier nor a derived
  constructor path grants native execution permission.
  Include the existing `arrowIdentityComparison` instantiated at FinPointed:
  at each arrow f its component is the identity square, with the identity maps
  on f's public source and target. Publish this complete family under its exact
  morphism reference and prove its equality to that declared comparison
  component. This supplies contract feature 002 T005's constructor-component
  execution control without adding a native operation.
  Acceptance: the new source has the operation without edits to the earlier
  finite-set or pointed-set definitions; squares violating commutativity are
  excluded; existing generic arrow/comparison declarations and checked computation
  body publication are reused. Consumer:
  T012; cas-dsl 001 T169 and leaf witness 089.
  Fixed check: `CasCatalogue.Foundation.PublicTransportExtensionChecks.arrowPointedCompositeLaws`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`.
  Private unit check: `just test-commit` on the actual staged scope.

The formal author receives the baseline's public-API pin and freeze/control
identity, plus the mathematical task. Downstream implementation code, native
answers, or evaluation traces do not enter the mathematical source material.

### Unit 6: T012

Paths: LeanCategories/Catalogue/**, Integration/**, README.md, specs/010-public-api-functorial-transport/**, :(glob)records/timing/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

- [ ] T012 [US2] Complete the formal milestone: the full T001–T011 requirements,
  independent source review and required Lean delivery checks hold at one
  published revision. Record the actual revision, declarations, general proofs,
  finite comparisons and consumer-import evidence at this feature. Inputs:
  T001–T011 and T168's recorded unchanged baseline. Supply the separate extension
  pin after that freeze; isolated earlier formal preparation does not close this
  release or expose the additions to baseline development.
  Acceptance includes the two extension bodies, their complete checked
  laws, T010's exact component-family publications and fresh consumer import,
  with the initial primitive API preserved.
  Consumer: cas-dsl 001 T169 and the extension portions of contract feature 002
  and leaf witness 089. This task does not depend on T169's runtime acceptance;
  its mathematical release enables that acceptance. The end-to-end core gate
  T172 remains open until the kernel, contract, skeleton leaves and independent
  runtime acceptance also work.
  Fixed check: `CasCatalogue.Foundation.PublicTransportExtensionChecks.extensionPublication`.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`.
  Fresh published-pin check: `lake env lean RegistryConsumer.lean` in
  `Integration/RegistryConsumer`, after aligning its compiler/Mathlib tuple and
  normal remote dependency refresh; its baseline v4.36 pin is not sufficient.
  Private unit check: `just test-commit` on the actual staged scope.

### Unit 7: T013

Paths: scripts/beam-loop.sh, scripts/beam_probe.py, scripts/lean-admission.sh, scripts/beam-release-workspace.sh, docs/beam-feedback.md, tests/test_lean_admission.py, justfile, :(glob)records/timing/**, specs/010-public-api-functorial-transport/**

- [ ] T013 [US3] Complete the finite-core shared-environment feedback loop using the
  existing #248 mechanisms. A separately assigned lean-categories implementer
  owns the producer/diagnostic work; the cas-dsl T171 implementer owns its current
  consumer observation. Begin the producer work during the first core milestone.
  The end-to-end consumer acceptance follows cas-dsl T168's working baseline.
  Inputs are the exact finite-core declarations/consumer tuple in use, T011's
  initial public interface, [QC feature000 T009's released core-ready recording
  tuple][core-recording], that baseline and T009's actual post-baseline public
  source addition for the final consumer observation;
  neither T012, T172 nor full completion of #248/T088/T350–T364 is a prerequisite.

  1. Establish one admitted resident producer and ordinary attached clients for
     this workspace, with supported synchronization, checkpoint/import refresh,
     release and recovery at the existing owners. Reuse the actual T364/T360
     mechanisms. Record workspace/toolchain/producer identity and the shared
     admission identity; no producer starts outside admission or is recreated per
     ordinary operation.
  2. First run the already working T011/T168 consumer and record its source and
     dependency tuple, including the declared absence of the new diagonal
     operation. Preserve that exact frozen baseline for the independent T169
     trial. In a separate current workspace, observe the T009 mathematical
     author's genuine first public source edit introducing the diagonal after
     the recorded T168 freeze. Isolated proof preparation does not count as this
     public edit, and an earlier T004 edit cannot satisfy it. Inspect current
     source-located diagnostics and goals,
     repair any actual elaboration/proof failure, and refresh the exact affected
     importer and current cas-dsl consumer. Distinguish the successful current
     result from a real semantic failure, stale-version refusal, incomplete
     request and an old consumer result. Use the existing T350/T351/T352/T357
     facilities and their exact relevant declaration closure, without treating
     their broader matrices as completed or requiring them wholesale. The formal
     author receives no native answers as mathematical authority.
  3. Deliver one accepted source/dependency/toolchain/platform/effective-option
     tuple, the real edit and source owner, current producer/consumer revisions,
     versioned diagnostic and refreshed-consumer evidence. Measure the formal
     edit, checkpoint and required dependent refresh under the actual admitted
     E4/#248 budgets, including the 60-second default edit tier and the distinct
     ordinary-producer/delivery boundaries. Then, after explicit worker/engine
     initialization on that refreshed current tuple, separately measure and
     require cas-dsl's original warm-cell response below two seconds. Retain
     both actual intervals and their source/dependency identities; do not impose
     a combined two-second formal edit-to-consumer bound.
     Correct a concrete obstruction at its actual tooling owner; a warm no-edit
     probe, stale success or installation alone does not satisfy this task.
     Publish the actual source/input/environment and constituent timing events
     through the released shared recorder at its declared evidence cut; stale
     out-of-Git history or an outer timer alone is not current durable evidence.
     Preserve the full #248 obligations and shared resource/quality controls.

  Consumer: cas-dsl 001 T171, before its complete core exit T172. This is a
  complete finite-core feedback deliverable; it does not close the broader
  tooling programme or certify a native mathematical computation.
  Fixed source/check pair: the T009 author's actual required post-baseline
  public interface addition in
  `LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean`
  and its `PublicTransportExtensionChecks.diagonalLaws` general importer. The separately
  assigned mathematical author owns that edit; this tooling task observes it.
  Exact producer selectors: `just check-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean`
  then `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`,
  with the intervening supported checkpoint and dependency refresh. Reuse the
  actual source-version, stale-request, incomplete-sync, semantic-error and
  admitted-producer outcomes described in docs/beam-feedback.md. Run the existing
  focused admission checks with `python3 -m unittest discover -s tests -p test_lean_admission.py`.
  The final initialized current-CAS observation is the exact T171 consumer,
  not a new formal-side substitute or the historical registry demo.
  Its new-diagonal result uses the actual selected product endpoints; the old
  consumer is never silently retagged as current. This feedback task does not
  close T010/T012 or substitute for T169's independent unchanged-baseline trial.
  Private unit check: `just test-commit` on the actual staged scope.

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
except for an explicitly named prerequisite of T001–T012. A later version's
wider domain is a distinct required obligation even when it reuses the same
general declaration. A completed earlier version or a source search does not
complete that expansion.

## Dependency order

Use the checked
[core dependency DOT](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/core-dependencies.dot)
for cross-owner order. Each task's Inputs name its actual formal declaration
closure. Unit numbering groups attributable commits and does not add unrelated
prerequisites. T013's producer work begins early; its final consumer observation
uses the working baseline. The initial publication never depends on or exposes
the later extension definitions. Independently supplied extension bodies are
exercised against the recorded unchanged baseline; isolated preparation need
not wait for the freeze.
Each independent drafting assignment names these exact tasks; Lean checks obey
the repository's shared resource-admission rules.
