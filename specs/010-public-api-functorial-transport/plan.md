# Plan: public API functorial transport

## Sources and current implementation evidence

The planning baseline is lean-categories a1cee9e98fb3c5a0365d1179655783e808c33f6d,
with Mathlib pinned by lake-manifest.json to
9f5e3ee2890d150b4b0cd169c90365256c03287b. The [research record](research.md)
lists declarations actually inspected. Existing declarations are reuse targets;
their presence does not establish that all required public computational
interfaces or exports are complete.

The [specification](spec.md) fixes $F$, $U$, pointed products, the diagonal,
and the arrow-source extension. There is no open choice of witness for an
implementer to replace with an easier example.

## Technical context

| Field | Bound context |
| --- | --- |
| Language and dependencies | The toolchain of `lean-toolchain`, which follows the research image (feature 002 D24), pinned Mathlib and existing Catalogue registry. This planning assignment changes documentation only; it does not claim new compiled declarations. |
| Platform | Existing Linux/research-image scope and admitted shared Lean producer; no additional platform. |
| Public interface | The dependent mathematical constructors, maps, laws and checked Lean derivations in [spec.md](spec.md), released through the existing registry. The external primitive protocol belongs to its contract owner. |
| State | No additional application store, semantic table or transport history. Runtime representations stay at their native owners; source meaning comes from the checked public declarations. |
| Validation | Source/reuse review, focused owner Lean checks, the existing commit/push hooks, clean public consumer imports, and the independent runtime acceptance at cas-dsl T172. |
| Performance | Formal edit, checkpoint and dependent refresh retain their actual E4/#248 admitted budgets, including the 60-second default edit tier. Separately preserve the original warm CAS cell response below two seconds after initialization on the refreshed current tuple; no combined two-second formal edit-to-consumer bound is introduced. |
| Scope | One finite core witness and its complete controls, then all 88 category specifications and 149 version domains through 447 exact owner child tasks. The six selected mono/construction children and eighteen declaration-producer children deliver the complete intermediate interfaces needed to order the original obligations without whole-version cycles. |

## Constitution check

The check is against [constitution 5.1.3](../../.specify/memory/constitution.md).
M4's heading receives an editorial terminology correction; its operative
mathematical obligations and every other article are preserved. No article is
waived. This is a decomposition of future work; the
mathematical and runtime completion gates remain open.

| Articles | Planning check and implementation obligation |
| --- | --- |
| M1, M7, M9, M13 | Mathematical meaning and checked bodies stay at this owner. Contract/native/kernel owners receive declared public releases and have separate implementers; their code and answers do not define mathematics. Extend the existing ObjectId reference and registry, not a second table. |
| M2, M8 | The inspected sources and reuse comparison are in research.md. Every later author performs the required full source/Mathlib/corpus search and definition comparison at the actual requested generality. |
| M3 | No new Lean implementation is authored by this planning task. Future definitions and proofs retain the no-sorry/axiom audits, focused checks and full repository delivery gate. |
| M4 | Constructors and operations live at their generating category. Transport is checked public API composition, with the actual complete-family equality for every derived publication. |
| M5 | Every operation is total on its exact declared domain; unavailable point/structure and invalid maps are excluded through the actual domain. Option in the standard free-pointing model is a mathematical coproduct carrier, not a failure-valued operation. |
| M6 | Parameterized chosen sums/products have exact endpoints. Chosen maps and points remain data; registered comparison cells, not route order or existence proofs, identify permitted interpretations. |
| M10 | Independent native design/specification/plan reviews govern this contribution. Future mathematical authors have their own source-faithfulness and statement/proof review; an author report is not acceptance. |
| M11 | Existing feature task IDs and states remain. Definition-bearing core tasks and their necessary laws precede later CAS-directed mathematics; every requested later version has actual owner children and a full release condition. Feature002 records the scoped ordering change. |
| M12 | Concrete missing interfaces are recorded in these owner tasks with their sources and dependents. The plan introduces no workaround or substitute mathematical claim; any new implementation defect uses the existing owner record process. |
| E1, E2 | Each unit names focused public-interface acceptance at its true types. Fresh registry reads, actual maps and separating cases are required; no mock or declaration-only success replaces them. |
| E3 | Existing contribution lessons remain binding; no new engineering policy is created. |
| E4, E8 | T013 requires a real current formal edit/diagnostic/refresh under its actual admitted budgets, then separately measures the original warm CAS cell response below two seconds after initialization on that tuple. Any optimization addresses an observed obstruction at its actual owner, without an invented benchmark programme. |
| E5 | All implementation remains on the existing supported platform and exact toolchain tuple. |
| E6, E7 | Separate software T014 adopts the published ai-review-ci feature000 T009 recorder/reader/publication tuple locally before resident-producer T015 begins. Local routing tasks T019 (ai-review-ci feature000 T009) and T018 (the ai feature000 T004 native checkpoint that tuple hands to a `speckit.nativeGit` repository) are its prerequisites. In this repository T014's publication boundary is that T018 checkpoint; T014 adds no second CI publication of the records. Its real existing-caller check binds actual source/input/constituent evidence to immediate local and published history. The mathematical tasks do not wait for it; formal checks made after it lands record through its boundary, and no second ledger is introduced. |
| E10 | Implementation uses the shared admitted producer and preserves unrelated work. Delivery is by forward commits at the actual owner; the exact task assignment does not bypass resource admission or another task's prerequisites. |

The formal model and interface are the existing Lean declarations and the
mathematical tables in spec.md; software data-model or endpoint templates would
not replace them. The validation/release section below is the guide for this
planning scope. Future implementation supplies the runnable owner scenarios at
the specified declarations and gates.

## Milestones and exact order

The cross-repository dependency authority is the checked
[core dependency DOT](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/core-dependencies.dot).
This feature supplies its formal nodes and uses the actual prerequisite
declarations stated in each task; it does not create another scheduler.

| Milestone | Tasks | Exit |
| --- | --- | --- |
| Routed providers | T018, T019 | T018 routes [ai feature000 T004](https://github.com/dzackgarza/ai/issues/84) and T019 routes [ai-review-ci feature000 T009](https://github.com/dzackgarza/ai-review-ci/issues/573); each is accepted on its provider's delivery on that repository's main, with that revision as evidence. Routing tasks T020–T023 do the same for cas-dsl feature001 T168, T180, T179 and T182 ([cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2)) at their first local consumer below. |
| Local recording adoption | T014, after T018/T019 | The existing Lean caller, reader and ordinary publication use the released QC009 tuple, with a complete focused real-caller acceptance before T015. It does not gate the mathematical tasks. |
| Early resident producer | T015, after T014 | One admitted resident owner and attached clients supply the complete finite-core synchronization/checkpoint/refresh/recovery interface. It can proceed alongside the witness and has no T011/T168/T009 input. |
| Mathematical public interface | T001–T003 | Finite set/map, coproduct and pointed constructors expose their full guaranteed APIs. |
| Constructive functorial transport | T004–T008 | $F$, $U$, products, composites and separating domains have checked definitions and laws. |
| Initial formal publication | T011 | T001–T008, including the minimal finite core/cardinality regression, are published at an exact checked pin for cas-dsl T160 and the initial contract/leaves. |
| Working runtime baseline | cas-dsl T160–T168, routed by T020 after T011 | The consumer implements the initial witness and records its baseline freeze at T168. T020 is a prerequisite of T009 and T012. |
| Compositional growth against the freeze | T009–T010 | Independently supplied derived-operation and source-category bodies use the frozen primitive APIs unchanged; isolated formal preparation is allowed. |
| Fixed diagonal source | cas-dsl T180, routed by T021 after T020 and T009 | A separate acceptance author publishes and qualifies the independently fixed C11 source with exact selected map/projection expectations on a separate reproduction of the frozen consumer before T179. |
| Final formal publication | T012 | The extension definitions, laws and fresh import evidence are published for cas-dsl T169. This release enables its runtime acceptance. |
| Current-consumer operation | cas-dsl T179, routed by T022 after T015/T011/T009 and T021 | The consumer delivers the complete initialized current-CAS operation and observation on the fixed C11 source. |
| Finite-core feedback | T013, after T015/T011/T009, T021 (CAS T180) and T022 (CAS T179) | Complete current-version formal edit/refresh meets its governed budgets, and the refreshed initialized C11 observation meets the separate original warm-cell bound. T015 already supplies the complete early resident interface, which remains required throughout this integration. |
| Elementary downstream prerequisites | Formal005 T192–T194, then formal001 T434–T436 | After T172, publish selected mono/Arrow/Over objects and squares, followed by selected finite cones/cocones, images, compatible mediators and containment-admitted mono factors. These complete interfaces serve cas-dsl T174/T175 without claiming a full category version. |
| Shared declaration inputs | Formal005 T195–T203; formal009 T174–T179; formal003 T102–T104 | Publish the precise predicate/core, elementary linear, selected module-construction, bilinear, fold and divisibility interfaces in [declaration-producers.md](declaration-producers.md). Existing general mathematics is reused; only the actual missing public-body/admission release is completed here. |
| Later mathematical interfaces | The 447 exact owner child tasks in downstream-owners.md | Each demanded domain's public API and proof obligations are completed at its owner after cas-dsl T172. |
| Final compatible base and independent qualification | cas-dsl T182 final-base freeze (routed by T023); T016; T017; owner-local independent source/native/trial tasks | The immutable final base freezes only after fixed C01–C14 and mixed-engine acceptance. T016 chooses the two independent extensions after that freeze; T017 publishes their complete checked laws and additive release; the receiving owner fixes protected questions/relations and executes both unchanged-base trials; native verification of that tested published tuple precedes cas-dsl T172 and any dependent expansion. A change to the base invalidates the independent choices and requires refreeze and fresh choices. |

These are implementation milestones. Writing this plan, allocating a worker, or
checking a documentation link does not close any of them.

Within this mathematical owner, [declaration-dependencies.dot](declaration-dependencies.dot)
is the checked task-edge authority. Constructor, action and release children
are separate commit units whenever their prerequisites differ. The existing
source declarations at the pinned baseline are already available mathematical
inputs; a whole unfinished category release is not required merely to reuse
one of those definitions. Exact additional public-body and admission releases
have the concrete producers above. All original later algorithms and version
domains remain mandatory. The fixed statements are the complete conjunctions
in [core-obligations.md](core-obligations.md) and all 619 rows of
[api-obligations.md](api-obligations.md); their immutable source-family types,
terms and explicitly quantified laws determine the future Lean targets before
proof allocation. The three version check names are finite products of those
exact row members, not implementer-selected assertion groups.

T009's first public diagonal source addition follows the actual working T168
baseline. CAS T180 independently publishes the fixed C11 source and selected
map/projection expectations after that freeze, separately from T169 completion.
[CAS T179][current-cas-producer] then delivers and qualifies the complete
initialized current-CAS operation using that source and T015/T011/T009. Its
focused request is `just test-file tests/core-transport/C11.cas`, returning
`diagonal X : X ⟶ Ppt(X,X)` with both projection composites equal to `𝟙 X`.
T013 consumes that actual operation and performs its full edit/diagnostic/refresh
qualification in the separate current workspace; final CAS T171 follows completed T013.
The original T168 tuple remains frozen for T169, and C10 remains the separate
representation-substitution control. T179/T013 do not wait for T010/T012,
T169/T170 or T172; isolated proof preparation is not the post-baseline public edit.

T001 follows only its exact missing mathematical prerequisites; it does not wait
for T014 or for the external recording chain behind it. T015 is independently
assignable after T014 and is not a new prerequisite of T001. In particular, the entire feature-001 tooling programme, feature-005
catalogue-wide release, and all advanced corpus definitions are not prerequisites
of the finite witness. When part of an existing umbrella task is used, implement
that actual prerequisite and record it there; its full checkbox remains open
until all original acceptance holds.

## Placement and reuse

Use the existing Foundation and Catalogue owners. Mathematical categories and
functors reuse Mathlib FintypeCat, Pointed, typeToPointed, forget, products,
coproducts, generic arrows and the minimal fixed two-point coslice. A finite pointed category is the
appropriate full-subcategory restriction of the existing pointed category.
Prove its object/map, point and forgetting comparison with the catalogue's
Elements(identity) realization. Do not create a competing definition of pointedness.

The public constructor/accessor interface is a mathematical declaration
boundary. An implementation of an accessor may use the model's defining
projection; a transport expression calls the accessor. The evaluator and leaf
protocol may not unpack a model or recover old constructor arguments.

Do not add a new mathematical expression ontology merely to label API calls.
Use the existing `Registry/Computation.lean` checked Lean template and full-family
correctness interface, through `normalized_computation_derivation` and
`checkedComputationDerivations`. T001 adds the specific missing `ObjectId`
reference through existing `ObjectEntry`; T002/T004–T008 publish the initial
derived bodies and T011 releases them. The current validator checks complete
types, proofs and use of the listed slots. Cas-dsl T161/T163 additionally check
all computational public heads and slots exposed by the same term, expanding
transparent helpers and rejecting remaining unregistered/private leaves, missing
source APIs and unsupported expression forms. They interpret dependent ordinary
Lean application and find a finite grounded tree across all alternatives. No
second call language, signature table or category-specific interpreter is added.
Exact tagged references survive that interpretation: a shared declaration head
does not identify a method versus its underlying functor. A bare head requires
unique authoritative identity or an applicable upstream identity/comparison;
the existing typed publication supplies that authority, never reverse-lookup
uniqueness among currently loaded registrations. Later aliases cannot change a
published call's meaning. Otherwise the body must retain an existing exact-reference slot, which may carry
the whole lawful family. Equal types/names and provider availability cannot
choose an address. T008 supplies the actual cardinality-alias addressed success
and unresolved rejection controls, and T011 publishes them for the common
consumer and contract admission checks before native invocation.
The [source comparison and explicit evaluation sequence](research.md#executable-bodies-reuse-the-checked-lean-derivation-interface)
fix this boundary; named declarations alone do not supply a program. The
derivation equality is to the registered target in its actual chosen model.
Comparing that coproduct model with Mathlib's Option/Pointed model uses the
explicit natural isomorphism of T003/T004, not equality of different carrier
types. The chosen-product comparisons obey the same distinction.

T007 publishes the required finite comparison components as genuine morphism
families through the existing morphism reference and checked-body interface,
retaining their cell ownership and exact endpoints. C14 components reduce to
identity; T010/T012 publish the FinPointed-specific Arrow comparison using its
supplied left/right component maps and the initial generic public square
constructor. The concrete extension control is the component family of the
existing `arrowIdentityComparison` at FinPointed: the identity square on each
arrow, with its exact morphism reference and whole-family checked body. It
uses the initial generic identities and square APIs and introduces no primitive.
No constructor path grants a native
component operation. Ordinary checked application of lawful comparison values
must reduce to the admitted public calls. General higher-cell domains remain
the responsibility of their exact later receiving children.

Structural selection still stops at each path's first explicit mathematical
binding. Filter an incompatible argument telescope there without resuming the
search farther on that path; compare the entire surviving family before checking
computational availability. The original first-binding semantics do not depend
on retaining any residual execution descriptor.

## Constructor-input derivations

| Target operation | Public producers for its inputs |
| --- | --- |
| Pointed constructor used by $F(X)$ | $X$ is a source object; singleton and parameterized $S(X,1)$ supply the target object and exact public right injection; its application supplies the distinguished point. |
| Pointed map used by $F(f)$ | Obtain $X,Y$ from the public endpoints of $f$; $S(f,\mathrm{id})$ uses the selected family at those parameters and has the same endpoints as $F(X),F(Y)$. The injection equation proves point preservation; no injection is recovered from a plain pointed carrier. |
| $U(X,x)$ and $U(f)$ | The public underlying-object and underlying-map operations of the pointed category. |
| Pointed product | Underlying objects and selected points, parameterized $P(UA,UB)$ and its pairing. |
| Pointed product map | Underlying maps and $P.map$ at the selected input-object parameters, with its declared projections/pairing; no product cone is recovered from a plain pointed carrier. |
| Finite Core(Sets) and cardinality regression | Public selected isomorphism construction supplies forward/inverse maps with both inverse laws; the existing cardinality action supplies the finite cardinal object and its morphism in the discrete target. |
| Parallel-route fixture | The fixed coslice exposes its actual q:K→X and triangle maps u. H returns X/u; E0/E1 construct the point q(0)/q(1). The complete set-level family H,U E0,U E1 has identity natural comparisons; the Pointed family has the specified finite obstruction. |
| Diagonal | The same object, its identity map twice, and the already available product pairing. |
| Operation on an arrow-source object | The arrow-domain operation, followed by the existing operation; on a square, its public left component followed by the existing map action. |

This table describes mathematical compositions. It is not a runtime record,
packet format, forwarding table, or memory of how an object was constructed.

## Cross-repository dependencies

| Consuming task | Formal prerequisite |
| --- | --- |
| cas-dsl 001 T160 | T001–T008 and their initial checked publication T011. |
| cas-dsl 001 T161, T163, T165–T168 | The corresponding public signatures, executable derivations, laws and comparisons delivered by T011. |
| cas-dsl 001 T169 | Independently supplied T009–T010 through the separate post-freeze publication T012. |
| cas-dsl 001 T168 (routed by T020) | Completed T011; T009 and T012 list T020. |
| cas-dsl 001 T180 (routed by T021) | Completed T011 and the actual post-T168 T009 publication; an independent author publishes and qualifies the fixed C11 source on a separate frozen-consumer reproduction. |
| cas-dsl 001 T179 (routed by T022) | Completed T015/T011, the actual post-T168 T009 publication and completed T180's fixed C11 source; it delivers the complete current-CAS operation/observation before T013. |
| cas-dsl 001 T171 | Completed T179 and T013, the complete finite-core feedback child; unrelated #248 matrices are not prerequisites. |
| cas-dsl 001 T182, final compatible base freeze (routed by T023 after T012/T013) | The immutable final compatible base, after fixed C01–C14 and mixed-engine evidence from T011/T012, T009/T010, T169/T170/T179/T171 and T013. No independent extension choice is preselected. T016 lists T023. |
| cas-dsl independent protected-source task | T016's actual extension definitions and fixed mathematical statements; the independent acceptance author fixes literal questions and protected expected relations before affected native work. The CAS-DSL owner assigns its own exact task ID. |
| cas-dsl independent trial task | T017's complete checked additive release and the protected source; it executes both unchanged-base trials. The CAS-DSL owner assigns its own exact task ID. |
| cas-dsl 001 T172 | The native owner's verification of the tested final published tuple and the complete fixed and independently chosen acceptance, before later category versions. |
| lean-cas-dsl-leaf-contracts 002 | T011 for the initial contract; T012 for the later fixed extension portion only; the contract owner's additive-interface task receives T017's post-final-base typed interface. |
| lean-cas-dsl-leaves 089 | The initial contract built from T011; the fixed extension contract built from T012 after T168; the native owner's new-source-primitive task receives T017/contract-interface/protected-source inputs only where required; the native final-tuple verification task checks the tested tuple. |
| cas-dsl 001 T174 | Formal005 T192–T194's complete selected mono/Arrow/Over objects and commuting square/triangle actions. |
| cas-dsl 001 T175 | Formal001 T434–T436's complete selected finite universal constructions, image/corestriction, admitted unique mono factors and required effective-quotient comparison, using formal005 T192–T194. |
| Later category versions | The three exact owner child IDs per version in downstream-owners.md, covering constructors/APIs, maps/derived bodies and typing laws, and remaining laws/comparisons/publication. All three and every cumulative per-port obligation are required: retain the port's actual admitted domain and apply only its explicitly required domain extensions. |

A separate implementer is commissioned in each owning repository. A coordinator
cannot satisfy a missing formal prerequisite by writing a kernel or leaf
substitute. Keep the parent task open while its owner task or publication is
incomplete. The formal owner finishes T011 before the initial native witness.
T009/T010 remain absent from the initial release and unexposed to baseline
development. After cas-dsl T168 records that baseline, T012 supplies their
separate extension pin for the unchanged runtime trial. Isolated formal work
may precede the freeze. The publication and consumer ordering prevents a
baseline/extension cycle without imposing a date on mathematical preparation. Only the
public-API pin and freeze/control identity cross back to the formal author;
downstream code and answers remain outside mathematical authority. Cas-dsl T172
remains open until the entire end-to-end mechanism works.

The independent extension choices are not part of the fixed C11/C12 extension
pin. The CAS-DSL owner freezes the immutable final relevant base only after all
fixed C01–C14 and mixed-engine evidence; T016 then chooses the new derived
construction and new source category separately from the base authors. T017
publishes their complete checked laws and additive release. The receiving owner
fixes the literal questions and protected expected relations before affected
native work, and the independent trial task executes both trials against the
unchanged base. The contract owner receives the additive typed interface; the
native owner receives only the genuinely new-source primitives and verifies the
tested final published tuple. Any change to the base invalidates
independent-choice evidence and requires requalification, refreeze and fresh
choices.

## Owner task dispatch

Use the existing authenticated assignment to the exact repository, feature,
ordered task IDs and accepted planning revision. Allocate only after checking
the actual prerequisite declarations and the core dependency graph. Mathematical
interface work uses the mathematical statement route of `research-plan`, followed
by its bound `research-task` proof workflow; the proposition, definitions and
laws are reviewed at their full intended generality. Software tooling T014, T015 and T013 use separate actual software assignments,
with their own exact task IDs, units, inputs and focused acceptance. T014 owns
local recorder adoption; T015 owns the early complete resident producer; T013
owns the full later current-consumer integration. The mathematical tasks do not
own those software implementations. Today's planning domain does not authorize
classifying a future proof as software. T016 is allocated only after the
CAS-DSL owner freezes the qualified final compatible base; its choice
authorities are separate from the base formal, native, contract and
protected-source authors. T017 proves and publishes those chosen definitions
without changing the base.

The exact task assignment is essential for the domain children in
[downstream-owners.md](downstream-owners.md): an earlier unchecked umbrella is
not an undeclared prerequisite of a narrow child. The feature-wide first
unchecked Unit selection of `owner-sdd` is not the dispatcher for these bound
research assignments. Preserve the approved task text and checkbox states;
do not reorder a task list, sign a worker's own allocation, or bypass an
unmet mathematical prerequisite. T014 precedes T015 and no mathematical task; T015 may
start as soon as T014 is complete. T013's prerequisites are T015/T011, T009's actual post-baseline
source addition, and routing tasks T021 (CAS T180's independently fixed C11 source) and
T022 (CAS T179's complete initialized current-consumer release); T009 lists T020
(CAS T168's actual working baseline). Its full checkbox closes only after the
whole current-consumer acceptance; T171's final integration follows that result.
Display T013 after T009 and before T010/T012 so a later extension release or
T169 completion is not an accidental software-dispatch prerequisite.

## Existing feedback-loop owner

T014's local adoption uses the released [ai-review-ci feature000 T009][core-recording] tuple and, because this repository has `speckit.nativeGit`, the [ai feature000 T004](https://github.com/dzackgarza/ai/issues/84) native checkpoint that tuple hands over. Each is a local routing task of this plan, listed by bare ID in T014's prerequisites, under the [workflow runbook rule](https://github.com/dzackgarza/ai/blob/0f4fb3817961debe6a4790a4a3a6500e77665409/spec-kit/workflows/README.md#L114-L127) that work in another repository is a local task accepted on its delivered result: T018 routes ai T004 and T019 routes QC T009, in the form of [ai-review-ci feature000 T014](https://github.com/dzackgarza/ai-review-ci/blob/c1678a6/specs/000-feedback-loop/tasks.md#L129-L146). The same rule gives every other capability that another repository's task delivers to this feature a local routing task: T020–T023 route [cas-dsl feature001 T168, T180, T179 and T182](https://github.com/dzackgarza/cas-dsl/blob/0c679138e10e215d5de8bae023a854c88efca505/specs/001-categorical-research-language/tasks.md), each accepted on its delivery on cas-dsl main, with the local prerequisites that the provider itself consumes (T020: T011; T021: T009, T020; T022: T015, T011, T009, T021; T023: T012, T013). QC T009's exact
inputs are [ai feature000 T001][timing-contract] and QC feature000
T001/T002/T003/T006/T008/T014: the shared contract, identity/recording, Python/Sage/native
subwork, Lean work, hook/focused integration required by the core, and the route of ai T004's native checkpoint. In this repository that checkpoint, routed locally by T018, is T014's publication boundary; T014 adds no second CI publication of the records. The
receiving software implementer completes T014's local adoption of that released
interface and actual revision before T015's resident work. Mathematical checks
do not wait for it. T014's fixed local selector performs one admitted
OneCat/Universes Lean invocation and checks that request's actual local constituent,
native-result and source identity. Its complete unit separately verifies both
ordinary fresh/up-to-date runs and the same records after ordinary publication,
plus every failure/interruption control. T015 likewise has one prepared attached-client
check as its working selector; its full refresh/identity/error/recovery matrix remains
mandatory complete-unit acceptance. Future T001 declarations, a
stubbed Lake, the external producer's own checks or a second timed invocation
cannot supply that receiving acceptance.
Out-of-Git historical hook files without source identity do not satisfy this
publication. Full QC T010/all-profile delivery and ai T002/T003 retain their
later complete obligations and are not prerequisites of these core checks.
This documentation-planning assignment does not wait for that future producer.

Cas-dsl T171's exact formal-tooling counterpart remains the complete T013.
Its early resident/admission producer is the separately assignable T015 after T014.
CAS T180 supplies the independently authored post-freeze C11 source; CAS T179
then delivers the complete actual current-CAS operation and observation using
that fixed source after T015/T011, CAS T168 and T009's real diagonal addition.
T013 consumes both completed producers and all those original inputs, performs
its full qualification, and supplies final T171. Neither producer nor T013 waits
for T010/T012, completed T169/T170 or T172. T015 retains only its early T014 and
existing-source inputs.
It reuses feature 001 T088's mechanisms and
its existing T342–T364 decomposition. Current semantic diagnostics and freshness belong
to T350; failure/status controls to T351; dependency identity, cache reuse and
current consumer to T352; the real source/interface-change consumer to T357;
host-wide admission and total deadlines to T360; and the resident warm owner to
T364. T362 and T363 own the broader delivered-pin integration and reconciliation.
T015 completes the required finite-core resident/admission interface at those
existing owners. T013 then requires that actual release, exact current tuple
and current consumer, without waiting for these umbrella tasks or counting
them complete. T342–T348
retain their bounded historical evidence; in particular, T364 replaces T342's
rejected foreground lifecycle. Full T088 closure still requires all its children.

T014's adoption does not gate the small witness. T015's complete early producer may
proceed alongside it and does not wait for broad mathematics or a CAS baseline.
The full T013 observation follows its real post-baseline inputs and completed T179. Follow only the prerequisites needed for the
particular formal step; the entire T088 umbrella is not a new mathematical
bootstrap gate. The formal edit, checkpoint and required dependent refresh use
the actual admitted budgets in [E4](../../.specify/memory/constitution.md#e4-feedback-cadence)
and [docs/beam-feedback.md](../../docs/beam-feedback.md): the edit tier defaults
to 60 seconds; ordinary producers and the full delivery gate retain their own
declared boundaries. Separately, after explicit worker/engine initialization on
the refreshed current tuple, the original warm CAS cell response must remain
below two seconds. Record both intervals and their actual source/dependency
identity; a source rebuild or refresh is not silently charged to, or omitted
from, a falsely combined two-second interval. A separately assigned implementer
works at the actual tooling owner and returns current revision/consumer evidence.

[core-recording]: https://github.com/dzackgarza/ai-review-ci/blob/main/specs/000-feedback-loop/tasks.md
[timing-contract]: https://github.com/dzackgarza/ai/blob/main/specs/000-feedback-loop/tasks.md
[current-cas-producer]: https://github.com/dzackgarza/cas-dsl/blob/79cb604f48e51bfaa63f9d0f5bfda7f3d347e395/specs/001-categorical-research-language/tasks.md

## Validation and release

The initial public composition assembly is
`LeanCategories/Catalogue/Semantics/Foundation/PublicTransport.lean`, reusing
the actual generating owners and the existing checked-derivation mechanism.
Its fixed assertion groups and complete mathematical obligations are in
[the task check table](tasks.md#fixed-mathematical-statement-and-focused-check-bindings).
The initial focused target is
`lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`;
the independent extension uses
`lake lean LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`.
T001/T008/T011 also use the existing
`lake lean LeanCategories/Catalogue/Registry/ComputationProbes.lean`
for the exact registry extension and addressed/ambiguous controls. None of these
new planned source targets is claimed to exist or pass at the planning baseline.
Execute each displayed selector through the existing admitted producer, using
`just test-file <module>` or its already admitted equivalent. It does not
authorize a separate Lean process outside admission. The later mathematical
proof workflow retains independent kernel replay using native Lake's `--paranoid`
option at the bound target. New declarations also update their existing
foundational-definition or corpus-mapping row and All.lean import as M9/M11
require; the task units include those actual paths.

Every version unit binds its exact namespace and the four stage-local modules
`CategoryVersionChecks/<Category>/Vn/Statements.lean`, `Constructors.lean`,
`Actions.lean` and `Release.lean` under the existing Semantics directory.
Statements defines only the fixed dependent types; the actual constructor,
action and release children check their respective inhabitants. The complete
version conjunction is mandatory only at Release, which imports the completed
Actions module. Earlier checks cannot import a later check or a category-wide
aggregate. All row fields, full domains and proof obligations remain fixed by
[api-obligations.md](api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks);
proof allocation binds the independently accepted statement revision.

The selected prerequisite triples use the same four stages in the
`SelectedMonoArrows/`, `SelectedFiniteConstructions/` and eight named
[declaration-producer](declaration-producers.md) directories, without a Vn
segment. Their existing fixed product names and actual owner task IDs are
unchanged. The complete selected finite outputs remove the false whole-Sets@1
prerequisite from Subobjects, Slice and Quotients; Sets@1 retains its original
selected MonoOver adjunction continuation after its real inputs are available.

The exact receiving table and each version's cumulative row selection are one
projection of the canonical first-required-version markers in
[api-obligations.md](api-obligations.md) and the version sections in
[downstream-owners.md](downstream-owners.md). `python3
scripts/category_version_projection.py` validates every category, version
section, consumer task/domain and complete stage publication together with the
resulting row selection, refusing missing, duplicate or mismatched data. The
`just test-commit` and `just test-push` recipes run `just test-projection`,
which runs `python3 -m unittest discover -s tests -p test_selector_content.py`,
and `just test` runs that same test module; the test invokes the projection script
and checks canonical-row mutation propagation and stale-table rejection. Thus a
changed canonical version selection changes its consumers, and a stale or
mismatched inventory fails at the commit/push and complete-gate boundaries
before landing.

Use the existing focused Lean check and the required source/reuse review for
each changed owner. The general equations and universal properties are proved
for arbitrary admitted objects and maps. Positive and separating declarations
are assertions through the same public API. Preserve the current evidence
firewall: these proofs are not certificates of a native leaf.

At each publication, T011 and T012, run the repository's required delivery checks for the touched closure
and current contribution policy, publish the actual revision and declaration
manifest, and check a clean consumer import. Reuse
`Integration/RegistryConsumer` for that actual remote-pin import and run
`lake lean RegistryConsumer.lean` there after the normal dependency refresh.
Its baseline v4.36 compiler/dependency pins are not assumed compatible with the
release: align them to the actual published tuple before claiming a fresh import.
This consumer resolves and applies the formal owner's checked declarations; it
does not become an alternative mathematical model. Do not invent a passing gate or
waive a failed source comparison. Do not force an unrelated whole-corpus feature
milestone as the release identity of this finite interface.

The current assignment is planning only. Independent review of this plan uses a
ChatGPT.com one-shot through chat-on-steroids on rack. Future mathematical
implementation uses its own authorized statement and execution workflow and an
independent mathematical reviewer.


## Complete retained higher handoff

The full higher requirement has actual receiving children [005 T204–T209 and T213–T368](../005-catalogue-foundation-and-release/tasks.md#complete-higher-interface-and-realization-adequacy), with the fixed [higher mathematical obligations](../005-catalogue-foundation-and-release/higher-obligations.md). They preserve the existing full 005 T008 cell/diagram interface and ordinary 009 T159–T161 complex scope. The declaration graph supplies their precise input and release order. These are downstream mathematical owner deliveries after CAS T172; the initial finite transport publication is unchanged. CAS T001/T056 consumes their complete published tuple, with a separate formal implementer responsible for the actual proofs and source publication.


The selected real-order/nonnegative input publication 005 T210–T212 and closed-module publication 009 T180–T182 provide their exact downstream per-port prerequisites. They use actual existing scalar/module objects and public admission, with no new wire proof packet or core dependency. [Fixed statements](declaration-producers.md) give every constructor/action/law and source pin. Each original version retains all its domain requirements. The higher proof tasks are separately assignable: generic comparison precedes concrete instances, ordinary nerve comparison does not wait for the cellular-operad theorem, and none of the 149 ordinary API releases waits for its later higher comparison. The mandatory final higher conjunction includes every instance and the exact stable observations, with the existing full FR012 scope unchanged.

The higher proof boundary is staged at actual declarations:005 T369 proves the
generic stable realization; T370–T372 prove the fixed selected homology/cone,
scalar-change and tensor/Hom comparisons after ordinary009 T067/T073/T082/T160
actions. T208 retains their entire original conjunction; the full complex
release009 T161 follows it. Those ordinary producers do not wait for T208/T161.
The declaration DOT retains every mathematical dependency. Separate software
T014 completes local QC009 adoption before T015; T015 delivers the
complete early resident producer; T013 consumes completed CAS T180/T179 and retains
its full post-baseline current-consumer qualification. Their exact cross-owner edges are in the core
DOT and task inputs; no mathematical statement or later version is weakened.
