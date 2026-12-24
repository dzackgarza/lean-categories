# Plan: public API functorial transport

## Sources and current implementation evidence

The [research record](research.md) was made at lean-categories
a1cee9e98fb3c5a0365d1179655783e808c33f6d. The work itself uses the
pair of Lean toolchain and Mathlib revision that `lean-toolchain` and
`lake-manifest.json` contain. `docs/toolchain.md` (T040) states that these two
files fix the pair for all repositories. The [research record](research.md)
lists declarations actually inspected. Existing declarations are reuse targets;
their presence does not establish that all required public computational
interfaces or exports are complete.

The [specification](spec.md) fixes $F$, $U$, pointed products, the diagonal,
and the arrow-source extension. There is no open choice of witness for an
implementer to replace with an easier example.

[interface.md](interface.md) has the Lean signature, the registry identifier, the
surface name and the published body of every declaration of the initial interface.
The complete task texts, with budgets and acceptance commands, are the files
`records/v1.N.md` for version 1 and `records/later.md` for the later versions.

The tasks write their results outside this directory: the baselines, the list of
published declarations and the document of the independent choices are in
`docs/transport/`. The workflow compares this directory with the revision that the
planning review accepted, so a result written here would count as a changed plan
and stop the next task.

## Technical context

| Field | Bound context |
| --- | --- |
| Language and dependencies | The toolchain of `lean-toolchain`, which follows the research image (feature 002 D24), pinned Mathlib and existing Catalogue registry. The same toolchain is used by lean-cas-dsl-leaf-contracts and cas-dsl. |
| Platform | Existing Linux/research-image scope and admitted shared Lean producer; no additional platform. |
| Public interface | The dependent mathematical constructors, maps, laws and checked Lean derivations in [spec.md](spec.md), released through the existing registry. The external primitive protocol belongs to its contract owner. |
| State | No additional application store, semantic table or transport history. Runtime representations stay at their native owners; source meaning comes from the checked public declarations. |
| Validation | Source/reuse review, focused owner Lean checks, the existing commit/push hooks, clean public consumer imports, and the independent runtime acceptance at cas-dsl T172. |
| Performance | `just test-file FILE` ends within 60 seconds and `just test-commit` within its budget, or they print `No result`, which is not evidence. A resident Lean process and the timing of a warm cell of the language are version 2 (T013, T014, T015). |
| Scope | The initial interface, the two fixed extensions, the two independent choices, the tooling and the tests of chosen data: the tasks of [tasks.md](tasks.md) and no others. The 88 category specifications with their 149 version domains are covered by the catalogue items and milestones that the files `replaced-tasks.md` of the features 001, 005 and 009 name. |

## Constitution check

The check is against [constitution 5.2.0](../../.specify/memory/constitution.md).
No article is waived. This is a decomposition of future work; the mathematical
and runtime completion gates remain open.

| Articles | Planning check and implementation obligation |
| --- | --- |
| M1, M7, M9, M13 | Mathematical meaning and checked bodies stay at this owner. Contract/native/kernel owners receive declared public releases and have separate implementers; their code and answers do not define mathematics. Extend the existing ObjectId reference and registry, not a second table. |
| M2, M8 | The inspected sources and reuse comparison are in research.md. Every later author performs the required full source/Mathlib/corpus search and definition comparison at the actual requested generality. |
| M3 | No new Lean implementation is authored by this planning task. Future definitions and proofs retain the no-sorry/axiom audits, focused checks and full repository delivery gate. |
| M4 | Constructors and operations live at their generating category. Transport is checked public API composition, with the actual complete-family equality for every derived publication. |
| M5 | Every operation is total on its exact declared domain; unavailable point/structure and invalid maps are excluded through the actual domain. Option in the standard free-pointing model is a mathematical coproduct carrier, not a failure-valued operation. |
| M6 | Parameterized chosen sums/products have exact endpoints. Chosen maps and points remain data; registered comparison cells, not route order or existence proofs, identify permitted interpretations. |
| M10 | Independent native design/specification/plan reviews govern this contribution. Future mathematical authors have their own source-faithfulness and statement/proof review; an author report is not acceptance. |
| M11 | Existing feature task IDs and states remain. Definition-bearing core tasks and their necessary laws precede later CAS-directed mathematics; the content of every requested later version is assigned to catalogue items, and each item to a task. Feature 002 records the scoped ordering change. |
| M12 | Concrete missing interfaces are recorded in these owner tasks with their sources and dependents. The plan introduces no workaround or substitute mathematical claim; any new implementation defect uses the existing owner record process. |
| E1, E2 | Each unit names focused public-interface acceptance at its true types. Fresh registry reads, actual maps and separating cases are required; no mock or declaration-only success replaces them. |
| E3 | Existing contribution lessons remain binding; no new engineering policy is created. |
| E4, E8 | The focused, commit and push checks have fixed time limits, and the shared checks refuse an introduced linter warning and, from ai-review-ci 005 T009 on, a finding of the declaration linters in a changed module. The measured feedback on an edit of the finite core is T013 in version 2, with its original bounds. |
| E5 | All implementation remains on the existing supported platform and exact toolchain tuple. |
| E6, E7 | The result of a task is the exit status of the commands of its record on its commit. The recorder of timings (T014, T015, T018, T019) is version 2 and no task of version 1 waits for it. |
| E10 | Implementation uses the shared admitted producer and preserves unrelated work. Delivery is by forward commits at the actual owner; the exact task assignment does not bypass resource admission or another task's prerequisites. |

The formal model and interface are the existing Lean declarations and the
mathematical tables in spec.md; software data-model or endpoint templates would
not replace them. The validation/release section below is the guide for this
planning scope. Future implementation supplies the runnable owner scenarios at
the specified declarations and gates.

## Milestones and exact order

The member `prerequisites` of a task in a `tasks.md` file is the only statement
of the order, inside this feature and between repositories. A task is ready when
every task that it names is done. The tables below explain why the edges are as
they are; where a table and a task differ, the task holds. A milestone says which
tasks are inspected and pushed together, and gives no edge of its own. The files
[declaration-dependencies.dot](declaration-dependencies.dot) and
`declaration-dependencies.svg` show the former plan, whose tasks have been replaced. They
are kept beside the statements to which they belong and order nothing.

The number of a milestone in the first column is the same in all repositories.

| Milestone | Tasks | Exit |
| --- | --- | --- |
| v1.1, tests | T041 | The tests of the monoid operations compile at the present Mathlib revision, so the push check can pass. |
| v1.3a, push check | T042 | The push check compiles all outgoing modules and all files of the package that import them in one run, and names each importing file that it leaves out. The records of finished investigations are in `archives/`. |
| v1.3a, public interface | T001–T003 | Finite set/map, coproduct and pointed constructors expose their full guaranteed APIs. |
| v1.3a, functorial transport | T004–T008 | $F$, $U$, products, composites and separating domains have checked definitions and laws. |
| v1.3a, names and isomorphisms | T024, T025 | Every row that the language spells has a name that is unique as FR-012 states, the snapshot command prints all rows, and an isomorphism of sets is given by two maps with both inverse laws. |
| v1.3b, initial publication | T011 | The package `Integration/RegistryConsumer` resolves and applies the pushed interface of T001–T008, T024 and T025. The contract and cas-dsl 001 T160 use this publication. |
| v1.3b, toolchain | T040 | `docs/toolchain.md` states where the toolchain and the Mathlib revision of all repositories are fixed and in which order they change. |
| v1.15, runtime baseline | cas-dsl 001 T168, after T020 | The consumer implements the initial witness and records its baseline. |
| v1.15, formal baseline | T020, after T011 and 013 T016 | The snapshot of the published rows and the script that shows that a later revision only adds rows. |
| v1.17a, diagonal | T009, T021 | The diagonal is published after the baseline of cas-dsl 001 T168, and T021 shows with the snapshot of T020 that the registry only grew. The later tasks of cas-dsl and of the contract use this publication. Its body uses the initial interface unchanged. The fixed source text of the question is written in cas-dsl by its test role. |
| v1.17b, arrows of pointed sets | T010, T608, T022 | T010 defines the new source category, registers its constructors, accessors and two functors with their bodies, and answers the pair of routes. T608 adds the composed operation and the obligation rows of the diagonal, the domain and the codomain, for which it needs 013 T012. T022 publishes them in the same way. |
| v1.18a, statement of both extensions | T012 | The definitions and laws of both extensions, and the examples that separate them from other constructions, are one checked statement. cas-dsl 001 T182 fixes the final base with it. |
| v1.18b, independent choices | T605, T023, T016, T606 | T605 reads the statement of T012 from the separate package. After cas-dsl 001 T182 has fixed the final base, T023 records its formal part, T016 chooses a new derived construction and T606 a new source category. |
| v1.18c, independent mathematics | T017 | The proofs of both choices are published as an addition. The test role of cas-dsl fixes the questions and expected relations before the leaves implement them, and an independent task runs both trials on the unchanged base. A change of the base invalidates the two choices; the base is then fixed again and new choices are made. |
| v1.18d, use of the choices | T607 | The separate package resolves and applies both. |
| Later mathematical interfaces | The tasks of the catalogue items, in version 2 to version 5 of all features | Each catalogue item is formalized in the milestones of its scope. Two groups of older tasks supply inputs to them in version 2 and keep their numbers: feature 005 T192–T203 (monomorphisms, slices, predicates, folds and divisibility) and feature 001 T434–T436 with T623 and T624 (limits, colimits and images of finite sets). The table of [downstream-owners.md](downstream-owners.md) names one group of three tasks for each category version. These tasks are replaced; the files `replaced-tasks.md` of the features 001, 005 and 009 give the items and milestones for each of them. |
| Version 2, tooling | T018, T019, T014, T600, T601; T015, T602, T603; T013; T604 | The recorder of timings, the resident Lean process and the measured feedback on an edit of the finite core. |
| Version 2, tests of chosen data | T026, T028, T029, T031–T033 | Pairs of categories that differ by chosen data, such as finite sets with and without an order of the elements, with their functors in the report of parallel routes of feature 013. Each test waits for the tasks that formalize the catalogue items it uses. |
| Version 3, tests of chosen data | T030 | Well-orders and ordinals, after the well-ordering theorem of version 3. |
| Version 4, tests of chosen data | T034 | The same test for bilinear modules with and without a basis. |

These are implementation milestones. Writing this plan, allocating a worker, or
checking a documentation link does not close any of them.

Constructor, action and release are separate commits whenever their prerequisites
differ. The existing source declarations are already available as mathematical
inputs; a task does not wait for a whole category version merely to reuse one of
its definitions. The fixed statements of this feature are the conjunctions in
[core-obligations.md](core-obligations.md). The 619 rows of
[api-obligations.md](api-obligations.md) are the source of the statements of the
catalogue items; the immutable types, terms and explicitly quantified laws of the
source declarations determine the Lean targets before a proof is assigned.

T009 publishes the diagonal after the baseline of cas-dsl 001 T168. The source text
that uses it, with its expected relations, is written by the test role of cas-dsl
from the mathematics alone. The recorded baseline stays as it is; a proof may be
prepared earlier in a separate workspace, but it is not published before the
baseline exists.

T001 waits for T042, because the commit check of T001 elaborates
`scripts/reference_graph.lean`, which imports the whole library, and before T042
this rewrites a tracked file. It
waits for no recorder of timings and no resident process. The entire tooling
programme of feature 001, the catalogue-wide release of feature 005 and all
advanced corpus definitions are not prerequisites of the finite witness. When
part of an existing umbrella task is used, implement that actual prerequisite and
record it there; its full checkbox remains open until all original acceptance
holds.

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
source APIs and unsupported expression forms. The constructor and the fields of a structure
are the one exception: T509 of cas-dsl, which is older than its freeze, keeps the data,
so the arrows of pointed sets need no new computation. `BodyHeads.checkBodies` of T009
checks the same rule in this repository. They interpret dependent ordinary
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
identity; T608 and T022 publish the FinPointed-specific Arrow comparison using its
supplied left/right component maps and the square constructor that T010 registers. The concrete extension control is the component family of the
existing `arrowIdentityComparison` at FinPointed: the identity square on each
arrow, with its exact morphism reference and whole-family checked body. It
uses the initial identities and introduces no primitive.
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
| cas-dsl 001 T160 | T001–T008, T024 and T025 with their initial checked publication T011. |
| cas-dsl 001 T161, T163, T165–T168 | The corresponding public signatures, executable derivations, laws and comparisons delivered by T011. |
| cas-dsl 001 T168 | T011 and the snapshot of T020. T009 waits for T168, so both extensions are published after the baseline exists. |
| cas-dsl 001 T180 | Completed T011 and T021, which publishes the diagonal of T009. |
| cas-dsl 001 T179 | Completed T011, T021 and T022, which publishes the arrow category of T010 and T608. |
| cas-dsl 001 T171, T169 | T021 and T022, which T179 has already read. The statement of T012 follows later and is no prerequisite, and the measured feedback of T013 is version 2. |
| cas-dsl 001 T182, final base | T012, and the acceptance of the fixed examples in cas-dsl 001 T169. No further mathematics is chosen before it. T023 records the formal part of the base, and the choices T016 and T606 follow T023. |
| cas-dsl 001 T357, T183 | The definitions and laws of the two choices from T017. T183 states from them the questions and expected relations before affected native work. |
| cas-dsl 001 T184 | The published choices of T017 through the contract and the leaves, and the source text of T183; it runs both trials on the unchanged base. |
| cas-dsl 001 T172 | The native owner's verification of the tested final published tuple and the complete fixed and independently chosen acceptance, before later category versions. |
| lean-cas-dsl-leaf-contracts 002 | T021 waits for T011. T031, the pin of the fixed extensions, waits for lean-categories 011 T019, which is published after T022. T032 waits for T012, and T033 for T017. |
| lean-cas-dsl-leaves 089 | No task of this feature directly. The leaves read the contract, which carries the interface of each publication above. |
| Later category versions | The items and milestones that the files `replaced-tasks.md` of the features 001, 005 and 009 give for the versions listed in downstream-owners.md. They cover constructors, maps, derived bodies, laws and comparisons of each version on its actual admitted domain; a domain grows only where a statement requires it. |

A separate implementer is commissioned in each owning repository. A coordinator
cannot satisfy a missing formal prerequisite by writing a kernel or leaf
substitute. Keep the parent task open while its owner task or publication is
incomplete. The formal owner finishes T011 before the initial native witness.
T009, T010 and T608 remain absent from the initial release and unexposed to baseline
development. After cas-dsl 001 T168 has recorded that baseline, T021 and T022
publish them for the unchanged runtime. Isolated formal work may precede the
baseline. This order prevents a cycle between the baseline and its extensions
without imposing a date on mathematical preparation. Only the public-API pin and
the identity of the baseline cross back to the formal author; downstream code and
answers remain outside mathematical authority. Cas-dsl 001 T172 remains open until
the entire end-to-end mechanism works.

The independent extension choices are not part of the fixed C11/C12 extension
pin. The CAS-DSL owner freezes the immutable final relevant base only after all
fixed C01–C14 and mixed-engine evidence. T016 then chooses the new derived
construction and T606 the new source category, separately from the base authors. T017
publishes their complete checked laws and additive release. The receiving owner
fixes the literal questions and protected expected relations before affected
native work, and the independent trial task executes both trials against the
unchanged base. The contract owner receives the additive typed interface; the
native owner receives only the genuinely new-source primitives and verifies the
tested final published tuple. Any change to the base invalidates
independent-choice evidence and requires requalification, refreeze and fresh
choices.

## Owner task dispatch

A task is assigned by repository, feature, task ID and accepted planning revision,
as soon as its prerequisites are done. Mathematical interface work uses the
mathematical statement route of `research-plan`, followed by its bound
`research-task` proof workflow; the proposition, definitions and laws are reviewed
at their full intended generality. T040 and T042 change tooling and documents, not
mathematics. T001 to T008, T011, T024 and T025 are implemented through `owner-sdd`,
because `interface.md` and `core-obligations.md` already fix their statements;
T041 adapts two tests to a changed Mathlib structure. The authors of
the choices T016 and T606 are separate from the authors of the base, the leaves,
the contract and the protected source text, because a choice made by one of them
could be fitted to what the base already does. T017 proves and publishes the chosen
definitions without changing the base.

## Feedback on an edit

In version 1 the feedback is given by the recipes of `justfile`:

| Command | Use | Time limit |
| --- | --- | --- |
| `just test-file FILE` | one Lean file while it is edited | 60 seconds |
| `just test-commit` | the staged files, before a commit | the commit budget of `justfile` |
| `just test-push` | the outgoing files, before a push | the push budget of `justfile` |
| `just test-ci` | the complete repository | none locally |

A recipe that reaches its limit prints a line that begins with `No result`. It does
not refuse the commit, and it is not evidence that the task holds; the record then
names a smaller command. The shared Lean checks come from
[ai-review-ci](https://github.com/dzackgarza/ai-review-ci); the `justfile` of this
repository adds only what is specific to it.

The resident Lean process, the record of timings and the measured answer time of a
cell in the language are T013, T014, T015, T018 and T019 in version 2. Their
requirements (FR-009, SC-007 and the text of those tasks) are unchanged. The
existing children T342 to T364 of feature 001 T088 keep their owners and states.

## Validation and release

The initial public composition assembly is
`LeanCategories/Catalogue/Semantics/Foundation/PublicTransport.lean`, reusing
the actual generating owners and the existing checked-derivation mechanism.
Its fixed assertion groups and complete mathematical obligations are in
[the task document](tasks.md).
The initial focused target is
`just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean`;
the independent extension uses
`just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean`.
T001/T008/T011 also use the existing
`just test-file LeanCategories/Catalogue/Registry/ComputationProbes.lean`
for the exact registry extension and addressed/ambiguous controls. None of these
new planned source targets is claimed to exist or pass at the planning baseline.
`just test-file` runs under the shared admission. No task starts a Lean process
outside it. The later mathematical
proof workflow retains independent kernel replay using native Lake's `--paranoid`
option at the bound target. New declarations also update their existing
foundational-definition or corpus-mapping row and All.lean import as M9/M11
require; the task units include those actual paths.

The modules under `Semantics/CategoryVersionChecks/` belong to the interfaces of
category versions. Each tested version has the four modules `Statements.lean`, `Constructors.lean`,
`Actions.lean` and `Release.lean`, and no check imports a later one. The tasks that
still have this form are those of feature 005 T192–T203 and feature 001 T434–T436;
each names its modules in its own paths. The contents of the four modules are
described in
[api-obligations.md](api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks).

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

At each publication (T011, T021, T022, T012 and T017) run the required delivery
checks of the repository for the touched closure, and publish the actual revision
and the list of its declarations. A clean import from a separate package is checked
for T011, T012, T013 and T017. It uses `Integration/RegistryConsumer`, which reads
the pushed repository, with the recipe `just test-registry-consumer` after the normal
dependency refresh. T011 moves this package to the toolchain of this repository and adds the
recipe, which builds under the common admission. A package can only pin a pushed revision.
Therefore T011 pins the revision pushed at the end of v1.3a, and the imports for
T012, T013 and T017 are the separate tasks T605, T604 and T607 of the following
milestone.
This consumer resolves and applies the formal owner's checked declarations; it
does not become an alternative mathematical model. Do not invent a passing gate or
waive a failed source comparison. Do not force an unrelated whole-corpus feature
milestone as the release identity of this finite interface.

Every statement is reviewed for its mathematical meaning by a reviewer who did not
write it, before its proof is accepted.

## Higher comparisons

The comparisons with higher categories are version 5. Their tasks are
[feature 005 T204–T209, T213–T372](../005-catalogue-foundation-and-release/tasks.md),
with the fixed [statements](../005-catalogue-foundation-and-release/higher-obligations.md).
The generic comparison precedes the concrete instances, the comparison of an
ordinary nerve does not wait for the theorem on cellular operads, and no ordinary
interface waits for its higher comparison. The initial finite transport publication
does not depend on any of them.

The inputs for real order and nonnegative reals are feature 005 T210–T212, in version 2.
The inputs for the closed structure of modules are catalogue items; the file
[replaced-tasks.md](../009-algebraic-category-catalogue/replaced-tasks.md) of
feature 009 names them at T180–T182. The [statements](declaration-producers.md) of
both give every constructor, action, law and source.
