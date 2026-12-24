# Feature Specification: public API composition and functorial transport

Status: the tasks are done in the order of the section [Order](#order). A task
starts when an independent planning review has accepted the revision of this
directory; the newest review comment on the issue below names that revision.
The signatures, registry identifiers, surface names and published bodies are in
[interface.md](interface.md); the complete task texts are the files
`records/v1.N.md` for version 1 and `records/later.md` for the later versions;
the fixed statements are in
[core-obligations.md](core-obligations.md). This file does not state that a
task is done; the check marks of [tasks.md](tasks.md) do.
Authority: [#264](https://github.com/dzackgarza/lean-categories/issues/264).
Consumer: [cas-dsl feature 001, T160–T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md).
Owner: lean-categories; an independently assigned formal implementer works here.

## User Scenarios & Testing

### User Story 1 — compose genuine public mathematical APIs (Priority: P1)

A language author can use the formal public interface to construct free-pointed
finite sets, their maps, forgotten objects and pointed products. The same
definitions apply to every admitted source object and map, independent of native
representation or constructor history. This is the first mathematical interface
needed to prove the proposed core mechanism can work.

**Independent test:** check the arbitrary-object/map definitions and laws and a
clean import of the initial public release. The consuming core then executes
the independently specified finite witness on genuine leaves.

**Acceptance scenarios:**

1. Given a finite object or function, free pointing constructs its actual target
   through the declared parameterized sum and pointed APIs at the correct endpoints.
2. Given an independently created pointed object, forgetting and products use
   its public carrier/point/maps without requiring how it was created.
3. Given the fixed coslice fixture, the complete set-level route family has its
   actual comparisons; the unlicensed pointed-level ambiguity is refused.

### User Story 2 — extend a working frozen core (Priority: P1)

An independent formal author supplies the diagonal and a new arrow source in a
separate extension release, exercised after the consuming runtime's baseline freeze. Their existing public dependencies suffice without
new primitive computation ports or edits to earlier definitions and consumers.

**Independent test:** compare the frozen initial public API and the later
initial/extension release revisions, then run the unchanged consumers with each addition.
The new derived operation and new source must satisfy their complete mathematical
laws and actual runtime acceptance. The initial runtime is developed without
exposure to those additions; isolated formal preparation may precede its freeze.

**Acceptance scenarios:**

1. Given the frozen initial API and runtime, when the separate diagonal release
   is supplied, its checked pairing body runs with the original primitive ports.
2. Given the same baseline, when Arrow(FinPointed) and its composed operation are
   supplied, its object, square-map and comparison-component bodies run without
   changes to the existing source definitions, evaluator or primitive interfaces.

The two examples above are fixed regressions, not independently chosen
mathematics. After the final compatible base has passed all fixed acceptance
(C01–C14 and the mixed-engine acceptance) and its owner freezes the exact tuple,
the separate mathematical choice authorities perform T016 and T606, which choose
the two extensions, and T017, which proves and publishes them. They supply one new derived operation and one
genuinely new source category with structural functor, with complete actual laws
and additive publication. The protected source author independently fixes
questions and expected relations before affected native implementation; the
independent trial task executes both unchanged-base trials. A relevant change to
the frozen base invalidates independent-choice evidence and requires new choices
after requalification and refreeze. The original fixed examples and full later
T056 remain required.

### User Story 3 — obtain current feedback while developing the core (Priority: P2)

This story belongs to version 2. No task of version 1 depends on it. In version 1
the feedback on an edit is the result of `just test-file FILE`, `just test-commit`
and `just test-push`; a run that ends with `No result` is not evidence.

The formal and language implementers work on a genuine core API edit and receive
current source-located diagnostics and a refreshed current-consumer result. The
formal edit, checkpoint and dependent refresh follow their applicable admitted
budgets in [E4](../../.specify/memory/constitution.md#e4-feedback-cadence) and the
[existing feedback specification](../../docs/beam-feedback.md), including the
60-second default edit tier. Separately, the refreshed initialized CAS tuple must
meet its original warm-cell response bound below two seconds. They reuse the
actual shared admitted producer and distinguish failure and stale results from
current success; the CAS response bound does not become a formal rebuild budget.

**Independent test:** observe the real edit, accepted dependency/toolchain tuple,
versioned diagnostics and affected consumer after the working runtime baseline.
Measure the formal edit/refresh at its actual governed boundaries, then the warm
CAS cell response on that refreshed tuple after explicit worker/engine
initialization.

**Acceptance scenarios:**

1. Given the admitted current dependency tuple, when an implementer makes the
   required finite-core source edit, current diagnostics, the required checkpoint
   and affected dependent consumer reflect that edit within the formal owner's
   applicable governed edit/producer budgets.
2. Given that refreshed current tuple and explicit worker/engine initialization,
   the original warm CAS cell feedback is below two seconds and observes the
   current mathematical result. Measure this response separately from the formal
   edit, checkpoint, dependent refresh and initialization intervals.
3. Given a failing edit or changed dependency, when feedback is requested, the
   returned result identifies that failure or current dependency; an older
   successful result cannot stand in for the current result.

### User Story 4 — dispatch later mathematics to its real owner (Priority: P2)

After core acceptance, a coordinator can find for every existing category version
the tasks that hold its constructors, maps and laws. The files `replaced-tasks.md`
of features [001](../001-catalogue-inputs-for-the-cas/replaced-tasks.md),
[005](../005-catalogue-foundation-and-release/replaced-tasks.md) and
[009](../009-algebraic-category-catalogue/replaced-tasks.md) state for each former
task the items of the [category catalogue](../012-category-interfaces/) that hold
its content and the milestones in which they are done. The separate native
implementer consumes the checked release. An earlier version cannot discharge a
new domain.

**Independent test:** for each category version, every clause of its domain is an
item of the catalogue, and every item is listed by a task of the milestone that its
version label names. `check_catalogue.py` of feature 012 and `scripts/check_plan.py`
of cas-dsl check the second statement.

**Acceptance scenarios:**

1. Given any inventoried category version after the core exit, when its work is
   assigned, the tasks that list its catalogue items carry the complete domain of
   each item, and a separate formal implementer does them.
2. Given a completed earlier version, when a later version expands the domain, the
   items of the new domain remain open until the constructors, maps, laws and
   publication of their own tasks are accepted.

### Edge cases

The fixed witness and required separations below include empty sources,
noninjective and unequal maps, distinct marks, wrong endpoint or universal-map
choices, unlicensed route families, missing source APIs, arbitrary construction
history, and stale/failing feedback. All remain required.

## Requirements

### Functional Requirements

- **FR-001:** Every target-constructor input must be produced by a declared public
  operation at its exact dependent mathematical type; an already typed public
  target value may be returned directly.
- **FR-002:** Chosen sums and products must have parameterized objects, universal
  maps and map actions at the same exact endpoints, with their full laws.
- **FR-003:** Executable transport must use only whole-source guaranteed APIs,
  with object and arrow actions and identity/composition proofs, without hidden
  constructor history, inherited layout, forwarding or transport packets.
- **FR-004:** Reuse the actual standard categories and functors and publish the
  finite restrictions and object/map/selected-structure comparisons to their
  general and catalogue realizations.
- **FR-005:** Publish the complete finite structural-route comparison family and
  its genuine disagreement/no-natural-isomorphism control; no pointwise chosen
  isomorphism or route priority may replace that comparison.
- **FR-006:** Publish the complete initial witness before the runtime baseline;
  keep the two new extensions unexposed to that baseline, then supply their
  separate checked release for the unchanged-consumer trial after its freeze.
- **FR-007:** Mathematical definitions and proofs remain in this repository;
  contract, native computation and core integration each have their own owner and
  separate implementer. No native output supplies mathematical authority.
- **FR-008:** Every existing later category version must be covered by items of the
  category catalogue and by milestones, as the files `replaced-tasks.md` state them.
  Every clause of its domain, its constructors, its actions on maps with their typing
  laws, and its remaining laws and comparisons belong to a task, and each operation
  keeps the domain on which its item states it. A larger class of carriers in a later
  version does not widen the domain of an earlier operation. Preserve every original
  requirement and prior completion state.
- **FR-009** (version 2)**:** The narrow finite-core feedback task must deliver a real source edit,
  current versioned diagnostics and refreshed dependent consumer under the
  formal owner's applicable E4/#248 admitted budgets. On that current tuple,
  separately require the original CAS warm-cell response below two seconds after
  explicit worker/engine initialization. Preserve exact revision/dependency
  identity and stale/failure controls. Neither interval substitutes for the other;
  this task remains independent of the complete later #248 programme and broad
  mathematics. The original response boundary is stated in the
  [CAS specification](https://github.com/dzackgarza/cas-dsl/blob/74e8aff/specs/001-categorical-research-language/spec.md)
  and [quickstart](https://github.com/dzackgarza/cas-dsl/blob/74e8aff/specs/001-categorical-research-language/quickstart.md).
- **FR-010:** Publish each derived public interface through the existing
  `normalized_computation_derivation` and `checkedComputationDerivations` boundary
  as an ordinary checked Lean expression with complete-family correctness. The
  generic consumer must interpret that expression and validate its complete
  public-call closure; a declaration name, source-category rule or new bespoke
  native port does not supply its body.
- **FR-011:** This repository, its package `Integration/RegistryConsumer`,
  lean-cas-dsl-leaf-contracts and cas-dsl use one Lean toolchain and one Mathlib
  revision. The files `lean-toolchain` and `lake-manifest.json` of this repository
  fix the pair, and `docs/toolchain.md` states the order in which the repositories
  change it. A linter warning in a changed Lean
  file, and a finding of the declaration linters (the normal form of `simp` lemmas
  among them) in a changed module, fail the commit check and the push check. The
  complete declaration audit of the library runs at the push. The push check compiles
  every outgoing module and every module that imports one of them, directly or through
  other modules, and gives a result within 600 seconds. It names
  `Integration/RegistryConsumer` as not checked; `just test-registry-consumer` checks
  that package.
- **FR-012:** Every published row that the language spells has its surface name in
  the row itself, and the name determines the row: within one category a name of
  an object or of a morphism belongs to one row of that kind, and the name of a
  functor or of a category belongs to one row of the whole registry. An object of a
  subcategory may refine the object of the same name in the larger category. The command
  `lake exe cas-catalogue-snapshot` prints every registry row with its identifier,
  name, declarations and types.

### Key entities

The entities are the existing mathematical objects, arrows, points, functors,
chosen universal constructions and natural comparison maps described below.
There is no new runtime payload or parallel semantic representation.

## Purpose and precedence

Establish the mathematical APIs that make the core language's functorial transport
possible. A constructor receives mathematical values produced by other public
APIs. An executable functor from $C$ to $D$ uses operations guaranteed on every
object and morphism of its declared domain to produce the inputs of a public
constructor of $D$. Its definition is a composition of these operations.

The first delivery is the finite set and finite pointed set witness below. It
does not depend on completing elementary algebra, modules, lattices, schemes,
the corpus sweeps, or a catalogue-wide release. Those obligations remain due.
For cas-dsl-directed work they follow its core gate T172, except for an exact
mathematical prerequisite used by this witness. The unrelated research programme
retains its existing order.

## Meaning of public API composition

For a public constructor $k_D$ of $D$, every input of
$F(X)=k_D(a_1(X),\ldots,a_n(X))$ has its declared mathematical type, including its
dependence on preceding inputs. Each $a_i$ is a composition of public operations
whose hypotheses hold on the whole declared source domain. The corresponding
construction of $F(f)$ uses public source morphism operations and target morphism
constructors. The formal owner proves preservation of identity and composition.

This is a requirement on an admitted executable definition, not a claim that
every abstract functor admits an algorithm. A noncomputable existence theorem is
not an executable derivation. Restrict an executable interface to a mathematically
specified domain when necessary; preserve the general mathematical construction
and the comparison to that restriction.

There is no class inheritance, method forwarding, ancestral object state,
constructor replay, transport packet, or private representation inspection in
this mechanism. A target object is constructed through its own public interface.
A source object obtained from a different constructor or implementation must
work through exactly the same guaranteed API.

Objects, morphisms, points, selected structures, and proofs of their defining
laws are ordinary typed mathematical inputs and outputs. The public point of a
pointed object, for example, is available because its category guarantees that
operation. It is never recovered from a saved invocation of a constructor.
Implementations may store their own native representation; it is not an input
to the functor or authority for its mathematics.

A category's guaranteed API and the declared source of an operation are binding.
Neither an implementation-specific method nor the accidental presence of a
chosen point, ordering, basis, presentation, or inverse can enlarge the source.
A new required operation is first specified and implemented at its actual
mathematical owner, with its complete domain and laws.

## Single executable body and its consumer

Use `Catalogue/Registry/Computation.lean` as specified in the
[source and reuse decision](research.md#executable-bodies-reuse-the-checked-lean-derivation-interface).
For target `t : T`, the publication retains a transparent Lean plan and checked
`plan p₁ … pₙ = t : T` for the entire dependent family at rigid universes.
`CheckedComputationDerivation` supplies the actual `Lean.Expr` template, applied
plan, target, family type, correctness and ordered exact public-family slots.
The declaration's own telescope supplies parameter order and dependency. No
independent signature or executable-body table is authored.

Complete the specific missing reference by adding `ObjectId` to the existing
`ComputationRef` and resolving it through the existing `ObjectEntry` declaration.
Object constructors remain object families; element operations remain morphism
families; a construction returning a functor remains a functor family. Preserve
the existing whole-family validation and negative probes for each kind.

The common kernel interprets ordinary application, lambda/let reduction and
transparent helpers in that checked body, including its object and arrow actions.
Its complete public-call closure includes both ordered slots and exact registered
public computational heads exposed by the same term. Do not assert that the
current prefix array is exhaustive, or replace law-bearing functor/cone values by
arbitrary raw functions that lose their laws. A generic projection of a checked
functor's object/map fields does not authorize inspecting an opaque object's
private carrier, point or constructor fields; those are public API calls.

Preserve each exact tagged `ComputationRef`; a declaration `Name` is not an
injective public address. Admit a bare public head only through a unique
authoritative reference or an applicable upstream identity/comparison preserving
the intended operation. That authority must be recorded in the existing typed
publication; it is never inferred by counting matching Names among currently
loaded registrations. Adding an unrelated alias must not reinterpret an already
published call. If ambiguity remains, the publication must use the
existing exact-reference typed slots, including whole lawful functor families
where needed. Keep the slot address while applying the checked template rather
than re-inferring it from the substituted term. Never select an address by equal
names/types, provider order or available implementations. The actual cardinality
method/functor alias requires an addressed positive and an unaddressed negative
case, rejected before native invocation, as specified in the source record.

A constructor or a field of a structure whose data are objects and maps of registered
categories is no computational leaf: the consumer keeps the data and returns a part.
After expanding transparent helpers, any remaining private/unregistered
computational leaf, missing whole-source API, unresolved dependent endpoint or
unsupported expression is rejected before native invocation. Current slot-use
validation alone does not establish this stronger closure. Every required finite
witness body must pass it and execute; an unsupported witness is an open core
failure. Consider all checked derivation alternatives and require a finite tree
grounded in available primitive calls; a cycle alone supplies no computation.
Installed computations never alter mathematical resolution or comparisons.

Check the full family before erasing proof/type-only material. Preserve selected
mathematical objects, points, maps and inverses. Intermediate values belong to an
ordinary function evaluation; no result object retains a transport recipe or
constructor history. Primitive implementations remain opaque to that evaluation.

Publish `S.map` through copair/injections/composition and `P.map` through
pairing/projections/composition. Publish the actual free-pointing, forgetting,
pointed-product, composite and comparison bodies through those same APIs.
The required finite comparison components are actual morphism families in their
target categories. T007 publishes those families through the existing morphism
reference and checked-body interface, retaining the owning cell and its full
dependent endpoints. C14 uses identity components. The FinPointed-specific
Arrow component publication remains in T608 and T022; it assembles the supplied
component maps with the constructor and the accessors that T010 registers at pointed
sets. Its concrete
constructor-component control is the existing `arrowIdentityComparison` at
FinPointed: the component at f is the identity square on f. T608 publishes that
whole family with an exact morphism reference and checked body through the
existing morphism interface; the initial identities
supply its computations, and the square only keeps them. A
constructor path or composite cell identifier does not grant native execution;
the common evaluator applies the checked body until genuine primitive calls
remain. This does not assert that an arbitrary higher cell is already a public
primitive or belongs to a fixed base category's morphism family.
The separate extension pin supplies the diagonal and arrow-source bodies to the
unchanged generic consumer, with no new native primitive port for any of these
derived targets. The source record gives their explicit evaluation sequence and
the exact formal/consumer task split.

## First witness

Let $\mathrm{FinSet}$ denote the full category of finite sets and all functions,
and $\mathrm{FinPointed}$ its pointed objects with point-preserving functions.
These are finite restrictions of the existing set and pointed-set constructions;
they do not replace the programme's higher-categorical foundations.

The fixed public operations are:

| Owner | Public inputs and results |
| --- | --- |
| Sets and maps | Identity, composition, application, and extensional equality at exact endpoints. |
| Finite sets | Empty and singleton objects, and public parameterized choices $S(X,Y)$ of coproduct and $P(X,Y)$ of product, with their injections/projections, map actions and universal operations at those exact chosen endpoints; finiteness closure. |
| Pointed sets | Construction from a set $X$ and a point $x:1\to X$; the underlying-set operation; the selected-point operation; construction of a pointed map from a map and its point-preservation law; the underlying-map operation. |
| Finite core and cardinality regression | Selected finite-set isomorphisms expose forward and inverse maps and both inverse laws. The existing cardinality functor supplies its finite object observation/comparison and map action into the discrete cardinal target. Only this finite public interface is a core prerequisite; broad Core(Sets)/Cardinals versions remain later. |
| Generic category constructions | Composition of functors; the generic parameterized arrow constructor and its source/target/defining-map and square-component families, defined for every category and registered at sets in the initial interface; the core construction when an operation's declared domain requires isomorphisms. The FinPointed-specific source with its constructors and accessors, whose bodies only make a structure or return its data, and its composed operation are published only in the separate extension pin. |

### Parameterized chosen constructions

The selected coproduct is a public function $S(X,Y)$ of its input objects.
The injection APIs have dependent signatures
$i_L(X,Y):X\to S(X,Y)$ and $i_R(X,Y):Y\to S(X,Y)$.
For $a:X\to Z$ and $b:Y\to Z$, the public
$[a,b]_{X,Y,Z}:S(X,Y)\to Z$ satisfies the two injection equations and uniqueness.
For $f:X\to X'$ and $g:Y\to Y'$, its public map action is the derived map

$$S(f,g)=[i_L(X',Y')\circ f,\ i_R(X',Y')\circ g]_{X,Y,S(X',Y')}.$$

All these APIs refer to the same declared construction at the same parameters.
No operation extracts a coproduct presentation from an arbitrary set or pointed
object. The selected construction and its laws are mathematical public APIs;
they are not a record remembered from an earlier constructor call.

Dually, $p_L(X,Y):P(X,Y)\to X$ and $p_R(X,Y):P(X,Y)\to Y$ are
parameterized projection APIs. Pairing
$\langle a,b\rangle_{Z,X,Y}:Z\to P(X,Y)$ and its equations/uniqueness give

$$P(f,g)=\langle f\circ p_L(X,Y),\ g\circ p_R(X,Y)\rangle_{P(X,Y),X',Y'}.$$

Prove identity/composition for both map actions and preserve their exact source
and target objects. An arbitrary pointed carrier does not expose a product cone.

### Free pointing

Define $F:\mathrm{FinSet}\to\mathrm{FinPointed}$ by
$F(X)=\operatorname{Pointed.mk}(S(X,1),i_R(X,1)\circ\star)$,
where the singleton API supplies $1$ and its point $\star:1\to1$.
For a source arrow $f:X\to Y$, obtain $X,Y$ from its public endpoints and form
the pointed arrow from $F(X)$ to $F(Y)$ whose underlying map is
$S(f,\mathrm{id}_1)$. Its point-preservation law is the right-injection equation.
The arrow action reuses the parameterized $S$ APIs at $X,1$ and $Y,1$; it never
tries to recover $X$ or its coproduct injection by inspecting the carrier of
$F(X)$, a saved constructor invocation, or an arbitrary pointed object.

Reuse Mathlib's general type-to-pointed functor and prove the comparison of this
public coproduct expression with its Option model and the catalogue's actual
Elements(identity) pointed-set construction, including object/map actions,
the selected point and the forgetful comparisons. Establish identity and
composition for arbitrary maps, not only for bijections. Empty input is included.

### Forgetting and composites

Define $U:\mathrm{FinPointed}\to\mathrm{FinSet}$ through the public underlying-set
and underlying-map operations. Prove the actual object and map actions of $U F$
and the identity/composition comparisons of further composites. Do not identify
$U F$ with the identity: its object is $S(X,1)$. A public operation may return an
already correctly typed target object or map directly; the constructor rule
does not require rebuilding such a value.

### Products and later operations

For pointed objects $A,B$, use their public $UA,UB$ and points $a,b$ to define
$A\times_*B=\operatorname{Pointed.mk}(P(UA,UB),\langle a,b\rangle_{1,UA,UB})$.
For pointed arrows $f,g$, use $P(Uf,Ug)$ at these parameterized endpoints.
The pointed projections and pairing have the universal property. The definition
queries the public product operations at $UA,UB$; it never extracts projections
or an old cone from a plain pointed carrier.

After this API is fixed, add the diagonal operation through pairing of the two
identity maps. It is an executable derived definition at its existing
mathematical owner, with no additional primitive computation port.

For the source-extension witness, use $\mathrm{Arr}(\mathrm{FinPointed})$ and
its domain functor. Objects are actual pointed maps and morphisms are commuting
squares. An operation available on finite pointed sets composes with domain;
its map action uses the left component of the square. Existing constructors,
operations, and foundational definitions do not gain knowledge of this source.

### Finite parallel routes and a disagreement control

Use the fixed two-point set $K=\{0,1\}$ supplied by the finite constructor APIs
and the existing coslice constructor $C=(K\downarrow\mathrm{FinSet})$. Construct
$K=S(1,1)$ by the initial public coproduct family; its two selected points are
the public injections of the singleton point. Its public
operations return $q:K\to X$, its codomain $X$, and a morphism's actual map
$u:X\to Y$ with $u\circ q=q'$. The public codomain functor is $H(q)=X$, $H(u)=u$.
This is a small finite instance, not the entire later CosliceSets interface.

Define $E_i:C\to\mathrm{FinPointed}$ by
$E_i(q)=\operatorname{Pointed.mk}(X,q\circ i)$ for the two public points
$i:1\to K$, and $E_i(u)=u$. Composition with $U$ gives the same objects and maps
for $i=0,1$, with identity natural comparisons to $H$. Freeze the structural
fixture to $H,E_0,E_1,U$ and identities. Its complete finite first-binding family
at the set owner is $H,UE_0,UE_1$; publish the identity comparisons among all
three. Free pointing is an explicit construction, not an additional implicit
structural edge in this fixture. The route resolver must use the comparisons
when interpreting an operation at the set owner.

Structural lookup stops at the first explicit mathematical binding on each
path. An incompatible argument telescope removes that candidate for the call
without continuing farther along that path. Compare the complete surviving
first-binding family through its actual cells, independently of installed
primitive bindings. Removing residual execution descriptors does not remove
this mathematical selection rule.

The three-point control is also public composition: $X=S(K,1)$,
$q=\iota_L$, $z=\iota_R$, and $e=[q,q\circ i_0]$ for the first point
$i_0:1\to K$. No private ordering or native fixture supplies the control.

At $q=\mathrm{id}_K$, the two pointed first-binding routes have distinct public
points. The identity on the carrier is not a pointed map between them. Moreover,
there is no natural isomorphism $E_0\cong E_1$ on the whole coslice: take
$X=\{0,1,z\}$, $q$ the inclusion, and the endomorphism $e$ fixing $0,1$ and
sending $z$ to $0$. A natural isomorphism's component $h$ would satisfy
$h(0)=1$ and $eh=he$. Thus $e(h(z))=h(e(z))=1$; because $e^{-1}(1)=\{1\}$,
$h(z)=1=h(0)$, contradicting injectivity. Formalize this finite proof through
the same public declarations. An arbitrary isomorphism at a single object is
not a comparison of the route family.

Accordingly, a pointed-level operation with these unlicensed competing routes
must be refused before invoking a native operation. The correctly compared set
routes remain usable. These are different observations of the same diagram,
not two unrelated fixtures or a choice made by route ordering.

## Required separations

1. Pointing does not select an element of the original set. There is no
   everywhere-defined operation selecting a point of every finite set:
   applying one to the empty set would produce an element of the empty set.
2. A map that does not preserve the chosen point is not a pointed morphism.
   The unrestricted underlying function remains a set map.
3. Two choices of point on the same carrier remain distinguishable by the
   public selected-point operation. Do not infer equality from equal carriers.
   This does not assert that those pointed objects are nonisomorphic.
4. Distinct functions with the same endpoints remain distinct when their
   values differ. Endpoints do not determine an arrow.
5. Finite closure does not assert countability, enumerability, or decidable
   equality for arbitrary sets. Each later computational restriction retains
   its actual hypotheses.
6. A general functor does not automatically lift an arbitrary construction
   back to its source. Such a lift requires its own declared construction and
   laws. This feature composes the specified functors in their stated direction.

## Required deliverables

- Checked public signatures and laws at the existing mathematical owners.
- Executable derived expressions naming only guaranteed public operations and
  target constructors, including object and arrow actions.
- The finite restrictions and comparisons to the general set/pointed-set models.
- General proofs of functor laws, universal properties, and comparisons;
  positive and separating mathematical examples through the public declarations.
- A published revision and exact declaration list consumable by the contract
  and kernel owners. Existing serialization is a view of checked declarations,
  not a second semantic authority.
- The exact later owner tasks and their decompositions in
  [downstream-owners.md](downstream-owners.md). The tasks that delivered one category
  version in the features 001, 005 and 009 have been replaced by the tasks of the category
  catalogue and are no longer in `tasks.md` of these features;
  the files `replaced-tasks.md` of [001](../001-catalogue-inputs-for-the-cas/replaced-tasks.md),
  [005](../005-catalogue-foundation-and-release/replaced-tasks.md) and
  [009](../009-algebraic-category-catalogue/replaced-tasks.md) give for each old
  identifier the catalogue items and the milestones that take its place.

A mathematical implementation is complete only when the declarations and proofs
exist, the required checks pass, and independent source review confirms their
meaning. This specification records no implementation completion.

## Ownership and independent implementation

The cas-dsl coordinator commissions a separate implementer in this repository.
The handoff names this feature, the exact tasks, the mathematical requirements,
the pinned source declarations, and the consuming task. It supplies no leaf code,
backend result, or acceptance answer as mathematical authority. The implementer
returns the actual formal commit, declaration names, proof/check evidence, and
release pin. These outputs are prerequisites of the consuming task.

The contract repository owns invocation and native bindings. Leaves own primitive
computations. cas-dsl owns generic evaluation and independent computational
acceptance. This feature neither certifies a native implementation nor requires
leaves to produce proofs of their answers.

## Success Criteria

### Measurable Outcomes

| Criterion | Observable required result |
| --- | --- |
| SC-001: every constructor input has an API producer | A checked expression produces every input at its dependent type through the declared public API; no private history or layout is read. |
| SC-002: functors work on their whole source | Object and morphism definitions work with their stated hypotheses and checked identity/composition, universal and comparison laws; empty, noninjective and unequal-map controls remain distinguished. |
| SC-003: selected structure and routes behave correctly | The public selected-point/projection equations hold, all three set routes have their actual natural comparisons, and the Pointed ambiguity has the stated finite obstruction and is refused. |
| SC-004: growth works against the frozen baseline | Independently supplied diagonal and arrow-source bodies use the original primitive APIs; a separate extension pin is exercised against the recorded unchanged kernel/leaf baseline, which was developed without exposure to those additions. |
| SC-005: both releases are usable | A clean consumer imports each exact public release with its finite restrictions and derivations intact, in the initial/freeze/extension order; no broad unrelated mathematics is required to bootstrap it. |
| SC-006: later versions have complete owner tasks | For each inventoried category version, the files `replaced-tasks.md` name the catalogue items and milestones that hold its constructors, maps, derived bodies, laws and comparisons. Every clause of its domain belongs to an item, every item to a task, and each operation keeps its own domain. A version is complete when all these tasks are. |
| SC-007 (version 2): feedback is current | A genuine finite-core edit produces current diagnostics and a refreshed dependent consumer within the formal owner's applicable governed budgets. The original warm CAS cell response is separately below two seconds after initialization on that refreshed tuple, with exact revision/dependency identity and stale/failure controls. |
| SC-008: the formal body is the executable program | A clean consumer reads the checked Lean templates and complete types, admits their public-call closure, and executes initial and extension bodies generically. A private/unregistered computational leaf is rejected before a native call; no derived target gains a bespoke primitive port. |
| SC-009: a separate package reads the interface | `just test-registry-consumer` builds `Integration/RegistryConsumer` with the common toolchain against a pushed revision; the package resolves every row and reads every body of [interface.md](interface.md) without a copy of a signature. |

Finite examples accompany the general proofs; examples alone do not establish
functoriality or constructor sufficiency. The separate cas-dsl core gate proves
the corresponding runtime mechanism through real skeleton leaves.

## Assumptions

- Existing Mathlib and catalogue declarations are reused at their actual
  mathematical owners; the source record identifies the inspected starting pins.
- The finite witness is a computational restriction of the general mathematical
  constructions. It neither supplies undeclared choices nor discharges later
  infinite, presented, analytic or geometric domains.
- Cumulative version coverage retains each earlier port's declared domain and
  adds only explicitly required extensions of that port. Finite-only operations
  do not become available on infinite sets because a later Sets version admits
  infinite carriers. A functor C→D using any restricted operation must declare
  the corresponding source subcategory on which that operation and its
  preconditions hold for every input. A partial-method fallback does not
  establish this whole-source guarantee.
- The separately assigned contract, leaf and cas-dsl implementers supply their
  own current integration and computational acceptance. Formal proofs alone do
  not establish that a native provider computes correctly.
- Native resource lifetime is governed by the invocation contract; this feature
  adds no mathematical state recovered from handles, provenance or replay.

## Order

The milestones have the same numbers in all repositories of the project. A letter
after the number marks the parts that this repository pushes separately.

| Milestone | Tasks | Content |
| --- | --- | --- |
| v1.1 | T041 | The tests of the monoid operations compile at the present Mathlib revision. |
| v1.3a | T001 to T008, T024, T025, T042 | A push check that compiles every outgoing module and all its importers in one run, and the initial interface: finite sets, isomorphisms, cardinality, arrows, sums, products, pointed sets, free pointing, the fixed coslice, their bodies, laws and names. |
| v1.3b | T011, T040 | The separate package that reads the pushed interface, and the document that states where the one Lean toolchain and the one Mathlib revision of all repositories are fixed. |
| v1.15 | T020 | The snapshot of the published rows with which later mathematics is compared. |
| v1.17a | T009, T021 | The diagonal of a pointed set, for the frozen consumer. |
| v1.17b | T010, T608, T022 | The category of arrows of pointed sets with its two functors, its composed operation and the obligations. |
| v1.18a | T012 | The publication of both extensions. |
| v1.18b | T605, T023, T016, T606 | The import of that publication by a separate package, the final baseline, and the choice of two further pieces of mathematics after it is fixed. |
| v1.18c | T017 | Their proofs and additive publication. |
| v1.18d | T607 | The import of the last publication by a separate package. |

The tasks T013, T014, T015, T018 and T019, which record timings and keep a resident
Lean process, are in version 2. No task that writes mathematics has one of them as a
prerequisite. The tasks T026, T028, T029 and T031 to T033 test pairs of categories that
differ by chosen data, such as finite sets with and without an order of the elements, and
are in version 2 as well, after the mathematics that they use. T030 is the same test in
version 3 and T034 for bilinear modules with and without a basis in version 4, each with
the constructions that it uses. The functors of these tests pass the
report of parallel routes of [feature 013](../013-obligations-and-routes/).

Each published part that registers rows has a file in `LeanCategories/Demo/` whose output shows the values
of its constructions in mathematical notation: `PointedSets.lean` (v1.3a),
`Diagonal.lean` (v1.17a), `Arrows.lean` (v1.17b) and `Independent.lean` (v1.18c). It is
run with `lake env lean`.

T001 to T023 keep their meaning. Each task is one unit and one commit. A package can import only a pushed revision; T605, T604 and T607 therefore stand in the milestone after the publication that they import (T012, T013 and T017). The number T027 is not used again: the shared commit check, to which `just test-commit` delegates, already refuses an introduced linter warning, and ai-review-ci 005 T009 adds the declaration linters to it.
