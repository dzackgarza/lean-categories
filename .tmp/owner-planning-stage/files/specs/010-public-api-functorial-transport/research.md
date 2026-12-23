# Sources and reuse: the finite transport witness

Planning inspection: 2026-12-12. Repository baseline:
a1cee9e98fb3c5a0365d1179655783e808c33f6d. Mathlib revision below is the pin read
from that repository's lake-manifest.json. These are inspected formal sources,
not a report of completed new proofs or executed builds.

| Requirement | Source actually read | Reuse and remaining obligation |
| --- | --- | --- |
| Pointed objects and maps | [Mathlib Pointed](https://github.com/leanprover-community/mathlib4/blob/9f5e3ee2890d150b4b0cd169c90365256c03287b/Mathlib/CategoryTheory/Category/Pointed.lean): Pointed, Pointed.of, Pointed.Hom, Pointed.Hom.id, Pointed.Hom.comp | Reuse the standard type with a distinguished point and point-preserving functions. Add only the public category-object signatures and finite restriction/comparison needed by the executable interface. |
| Free pointing | Same source: typeToPointed, typeToPointedForgetAdjunction | The general functor uses Option and Option.map, with identity/composition proofs and a free/forgetful adjunction. Reuse it. Compare the public coproduct construction with this model instead of redefining free pointing to force a desired result. |
| Finite and chosen structures | [Foundation/Sets.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Foundation/Sets.lean): its FintypeCat import, CountableSetCat, EnumeratedSetCat, finiteToCountable | The code already distinguishes finite/countable properties from chosen encodings. This witness uses finite restrictions; it does not add a chosen enumeration to arbitrary finite or pointed objects as hidden transport state. |
| Arrow and core constructors | [Catalogue/Constructors.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Constructors.lean): arrow, arrowMap, arrowComparison, arrowIdentityComparison, arrowCompositionComparison, coreMap | Reuse the generic construction and its actual comparison components. Add the finite-pointed domain instantiation and public domain/square-component actions, not a category-specific arrow framework. |
| Catalogue construction interface | [ConstructorRegistration.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean) and [ConstructorCatalogue.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Semantics/ConstructorCatalogue.lean) | Existing typed constructor registration is the first owner to extend. A separately invented list of transport packets is not a solution. |
| Executable whole-family bodies | [Registry/Computation.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Registry/Computation.lean), its [consumer contract](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Registry/computation-derivations.md), the existing algebra derivations and formal probes | Reuse the checked Lean template, complete dependent target and equality proof. Add the exact existing object-family reference and finite witness publications; source-call closure and grounded execution belong to the generic consumer. |
| Existing formal obligations | Feature 001 T089; feature 005 T010, T013–T014; the complete owner mapping in downstream-owners.md | Reuse each exact required declaration and proof. These broad tasks are not blanket release gates for the small witness and retain their original acceptance. |

## Fixed decisions

1. The first computational domain is finite sets and finite pointed sets.
   The mathematical definitions remain the general set and pointed-set
   constructions with explicit finite restrictions.
2. Free pointing forces an actual codomain constructor and an arrow action.
   Forgetting alone would not establish the required constructor composition.
3. The product requires genuine public selected points and universal maps.
   Equal underlying carriers cannot replace those operations.
4. The diagonal is the new operation used to check growth at an existing owner.
   Arrow(FinPointed) and domain provide the new-source check through an existing
   generic categorical constructor. T011 publishes only the initial witness;
   the extension remains unexposed to that working baseline. T168 records its
   freeze; T012 then supplies the separate extension pin for the unchanged
   consumer trial T169. Isolated formal preparation may precede the freeze.
5. Definition authors receive mathematical requirements and formal sources.
   Native software and acceptance outputs do not define the objects or laws.
6. There is no theorem here that every abstract functor is computational.
   The public executable fragment must supply its actual compositional definition.
7. Later mathematical domains and all original category versions remain required;
   only their order changes. The first witness does not discharge them.

No paper or textbook theorem number is introduced by this plan. Future authors
must apply the repository's source/reuse procedures to any additional mathematical
result that the implementation needs.


## Design: constructor inputs and executable composition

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

## Executable bodies: reuse the checked Lean derivation interface

The mathematical definition is also the program. Its executable body is an
ordinary, checked Lean expression from the existing
[Registry/Computation.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Registry/Computation.lean),
not a route packet, separately authored call table, or new expression language.
The existing [consumer contract](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Registry/computation-derivations.md)
already specifies ordinary Lean application/substitution, checked whole-family
equality, interpretation of the original expression, and finite grounded
computational dependency trees. This feature supplies the missing finite witness
publications and makes the consuming closure requirement concrete.

The conventional substrate was checked against the official
[Lean elaboration/kernel pipeline](https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/)
and the community's primary [Lean expression guide](https://leanprover-community.github.io/lean4-metaprogramming-book/main/03_expressions.html),
read on 2026-12-12: elaboration produces fully explicit core terms, including
implicit arguments, and the kernel checks them. The existing `Lean.Expr`
constructors already represent application, dependent binders, lambdas, lets
and projections. No additional source language is needed for these calls.
As computational prior art, [CAP, Managing Derived Methods, chapter 8](https://homalg-project.github.io/CAP_project/CAP/doc/chap8_mj.html)
supplies functions derived from other category operations and explicitly keeps
mathematical applicability independent of `CanCompute`. Its GAP implementation
and weighting mechanism do not supply this repository's checked dependent Lean
family/proof boundary. Reuse the existing Lean interface rather than importing
another derivation registry or selecting semantics by computational cost.

### Reuse comparison and exact missing capability

| Existing mechanism | What it actually provides | Decision for this witness |
| --- | --- | --- |
| `ConstructorEntry`, `ConstructionEntry` and `FunctorExpr` in `Registry/Entry.lean` and `Syntax.lean` | Category constructors, named functor families and composition of whole functors. Those names and endpoint expressions do not themselves expose every object/map construction call. | Keep their mathematical identities and realizations. They are not a substitute for an executable body. |
| `ComputationDerivationEntry` and `CheckedComputationDerivation` in `Registry/Computation.lean` | A transparent Lean plan; ordered, exact public-family slots; the entire dependent target type and rigid universes; the actual lambda `template : Lean.Expr`; the applied `plan`; and a checked equality to the target. | Use this existing interface as the only body publication/read boundary. The common kernel interprets its Lean expression. |
| `ObjectEntry`, `MorphismEntry` and their existing semantic validators | Parameterized object constructors and map families with exact dependent Lean signatures. | Register the finite public constructors/maps here. Extend the existing `ComputationRef` by an exact `ObjectId` arm, resolved through `SemanticState.objects`, so object-constructor families can be addressed without changing their meaning. |
| Ordinary Lean elaboration, dependent application, projection and reduction | Checked binder order, dependent types, universe application and the real defining term, including law-bearing functor/cone values. | Reuse these operations. Do not re-encode them as an independently maintained call grammar or reconstruct semantics from names in JSON. |

The new `ObjectId` arm is a specific interface gap: the current
`ComputationRef` covers operations, functors, methods, constructions and morphisms,
but not object families. `validateOperation` requires an indexed morphism family;
`validateConstruction` requires a functor family. Neither is an honest address
for a constructor of an object such as `Pointed.mk`, `S(X,Y)` or `P(X,Y)`.
`ObjectEntry` already owns exactly those signatures. Extend the existing reference
and its whole-family probes; do not invent another object registry or call body.

The inspected source examples are
[Semantics/Algebra/ComputationDerivations.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Semantics/Algebra/ComputationDerivations.lean):
`ringMultiplicativePlan F G := F ≫ G` and
`ringMulMonoidPlan F mul R := mul (F.toFunctor.obj R)`, with their whole-family
correctness and `normalized_computation_derivation` publications. The latter
retains an intermediate carrier depending on the selected functor. These are
existing source evidence for the mechanism, not an early dependency on ring
computation. Its [formal probes](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Registry/ComputationProbes.lean)
already distinguish full families from selected objects, numerals or universes,
reject wrong/unused/proof-only prerequisite slots, and retain mathematically valid
cycles without claiming they supply an algorithm. Their old recorded build
evidence is not a new build claim by this planning assignment.

### Formal publication and generic consumption

For each derived target `t : T`, publish the transparent definition and
`normalized_computation_derivation` at its mathematical owner. The required
correctness has the complete type `plan p₁ … pₙ = t : T`, before specializing
objects, maps, points or universe parameters. The public read API is
`checkedComputationDerivations target`; its result retains `template`, `plan`,
`familyType`, `target`, `correctness`, universe parameters and each ordered slot's
exact reference, declaration and family type. The consumer reads that checked
value from the imported formal release. A declaration name or exported signature
alone does not satisfy this publication.

The plan may retain ordinary law-bearing functor or cone definitions. Do not
replace every mathematical function by an arbitrary raw function parameter and
thereby make the functor laws or dependent map endpoints untypeable. Ordered
primitive slots are one source of public calls; exact registered public heads
exposed by the same checked body are another. The prefix array is not asserted
to exhaust the body's computational dependencies. Any additional public-call
dependencies are discovered from that one expression, not supplied as a second
hand-maintained semantic list.

A Lean declaration head is not itself an exact public address. The current
`ComputationRef.declaration` resolves a method through its attached functor;
distinct `.method` and `.functor` references can therefore return the same
`Name`. The existing consumer contract requires their exact addresses to remain
distinct, and the slot-checking implementation preserves each reference before
substitution even when two families are definitionally equal. A bare head is
admissible only when the authoritative registration identifies one exact public
reference, or an actual upstream identity/comparison explicitly licenses the
intended address. Equal names, types or resulting values do not provide that
license. Neither provider availability nor registration order chooses it.

Where a head has unresolved aliases, retain the intended tagged reference in
the existing ordered typed prerequisite slot. The slot may carry a complete
law-bearing functor or other already published lawful family, rather than an
arbitrary raw function stripped of its laws. Preserve that exact reference from
the checked `template` through application and reduction; do not discard it and
try to infer it again from the substituted `plan`. This uses the existing
`ComputationDerivationEntry` and `CheckedComputationPrerequisite` boundary, not
a new alias registry, expression annotation language or primitive operation.

The common consumer in cas-dsl T161/T163 supplies the following missing execution
closure, using the existing Lean-expression and registration owners:

1. Keep the entire family checked first. Select its object or arrow action through
   the actual public functor interface, instantiate the complete typed telescope,
   and use ordinary lambda application, beta/let reduction and transparent helper
   expansion. Preserve each argument's dependent type and the declared public
   identity of every call. A derived body's own transparent definitions expose
   its program; native primitive implementations remain opaque.
2. Resolve computational calls from their retained exact typed slots or uniquely
   authoritative public-head identity, including the new object-family reference.
   An applicable upstream identity/comparison must itself preserve the intended
   tagged operation; a shared declaration head is insufficient. Require an exact
   slot when that identity remains ambiguous and reject an unaddressed alias
   before a native call. Check each
   source operation's hypotheses on the declared whole source domain. Keep
   generic administrative projections distinct from public object accessors:
   projecting a checked functor's object/map fields is ordinary interpretation;
   obtaining a point or carrier of an opaque object calls its published API.
   No interpreter branch may unpack that object's private representation.
3. After transparent helpers are expanded, reject any remaining unregistered or
   private computational leaf, missing public source operation, unresolved
   dependent endpoint, or unsupported expression. The rejection occurs before a
   native call. A valid whole-family equality and use of every listed slot do not
   by themselves prove this public-call closure: the current upstream validator
   does not check that stronger property. Required witness bodies must all be
   admitted and run; reporting their unsupported syntax is a failing core gate.
4. Use all checked derivation alternatives to find a finite dependency tree whose
   leaves have the actual primitive bindings. A cycle with no grounded alternative
   provides no computation. Mathematical operation resolution and comparison
   remain independent of which primitives happen to be installed. A missing
   primitive cannot change the operation selected or license a different meaning.

Only after whole-family checking may proof/type-only material be erased for
execution. Selected points, maps, inverses, category parameters and other
mathematical data remain real values. A checked proposition is not a native
certificate, and a runtime call to classical choice is not licensed by the proof
axiom budget. Ordinary local evaluation binds intermediate API results while
evaluating a function; it does not attach constructor history, a call trace or
an executable recipe to the returned object for later transport.

### The finite witness as an actual program

The expressions below are equations for the ordinary Lean definitions and their
checked derivation publications, not a new runtime syntax.

For `F.obj X`, evaluate the public singleton, then `S(X,1)`, then the right
injection at those exact parameters and its composite with the singleton point.
Apply the public pointed-object constructor to that returned set and point.
Each later argument has the dependent type determined by the preceding public
outputs. For `F.map f`, obtain `X,Y` from the public source/target of the current
map, evaluate the derived `S(f,id₁)`, and apply the pointed-map constructor with
its checked point-preservation law at `F(X),F(Y)`. No injection or source object
is recovered from an earlier `F.obj` result.

Publish `S.map` as the copair of the two composites with the target injections,
and `P.map` as the pairing of the two composites with the source projections.
Their bodies call the public copair/pair, injection/projection and composition
families. They are derived computations, not new native map-action ports.
Forgetting returns an already typed public carrier/map directly. The pointed
product and its maps use the same public product and selected-point APIs.

The extension release publishes the pointed diagonal as the existing pairing
applied to two identity maps, and the arrow-source operation as the existing
operation composed with the public domain functor and its square-component map.
The unchanged generic kernel loads those new checked bodies; the primitive
bindings already installed for the initial release suffice. The trial therefore
requires no special `F`, pointed-product, diagonal or arrow-source implementation
in the kernel or leaf. It also checks a malformed body with an unlisted source
accessor/private computational leaf, not merely a well-typed declaration name.

The exact-address control uses an alias already present at the pinned source:
[Semantics/Foundation/Cardinality.lean](https://github.com/dzackgarza/lean-categories/blob/a1cee9e98fb3c5a0365d1179655783e808c33f6d/LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean)
registers `.method ⟨"meth.cardinality"⟩` and
`.functor FunctorId.setsCardinality` (`fun.sets.cardinality`), both resolving to
`CasCatalogue.Foundation.Cardinality.setsCardinality`. The existing
`ComputationProbes.lean` checks this same method/functor declaration relation.
In the finite-cardinality restriction, publish a plan taking the whole lawful
cardinality functor through the explicitly addressed method slot, with the
checked complete-family equality to the declared finite target. The positive
consumer case must retain that exact method address and execute through its
declared finite binding. The corresponding lawful body containing the shared
bare head without an exact slot or applicable identity license must be rejected
as ambiguous before native invocation, even if only one candidate has a binding.
This adds no mathematical domain or cardinality primitive. Apply the same
address rule to every required sum, product, pointed and Arrow body; all must be
expressible and admitted with their original dependent laws. An unresolved
address or unsupported lawful body leaves the core gate open.

T001 owns the exact object-reference completion and preservation of tagged
addresses. T008 owns the actual cardinality-alias positive/negative probes;
T002 and T004–T008 publish the required initial derived bodies; T011 exports and
freshly imports their checked closure. T009/T010 and T012 supply the separate
extension publication. Every later receiving task applies the same publication
requirement wherever its public interface is derived. Computational expression
admission and grounded execution remain cas-dsl T161/T163 obligations; the
contract generates primitive bindings from the same public owners, and native
leaves implement only those admitted primitives.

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
| Generic category constructions | Composition of functors; the arrow category, its commuting-square maps and domain functor; the core construction when an operation's declared domain requires isomorphisms. |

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
The checked derivation equality is to the registered chosen-coproduct model.
Its comparison to Option/Pointed is a natural isomorphism with the stated object
and map components, not an equality of different carrier types. Chosen-product
comparisons retain the same distinction.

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
The initial T001/T011 release already contains the generic parameterized Arrow
constructor and its source, target, defining-map and square-component public
families, or checked bodies grounded in initial primitives. T010 supplies the
genuinely new FinPointed-specific source instance and composed body; it cannot
add a late native domain/component port to the frozen baseline.

### Finite parallel routes and a disagreement control

Use the fixed two-point set $K=\{0,1\}$ supplied by the finite constructor APIs
and the existing coslice constructor $C=(K\downarrow\mathrm{FinSet})$. Its public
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

At $q=\mathrm{id}_K$, the two pointed first-binding routes have distinct public
points. The identity on the carrier is not a pointed map between them. Moreover,
there is no natural isomorphism $E_0\cong E_1$ on the whole coslice: take
$X=\{0,1,z\}$, $q$ the inclusion, and the endomorphism $e$ fixing $0,1$ and
sending $z$ to $0$. A natural isomorphism's component $h$ would satisfy
$h(0)=1$ and $eh=he$. Thus $e(h(z))=h(e(z))=1$; because $e^{-1}(1)=\{1\}$,
$h(z)=1=h(0)$, contradicting injectivity. Formalize this finite proof through
the same public declarations: $K=S(1,1)$, $X=S(K,1)$, $q=i_L$, $z=i_R$ and
$e=[q,q\circ i_0]$, where $i_0:1\to K$ is the first public injection.
No private enumeration supplies the control. An arbitrary isomorphism at a single object is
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

## Publication order and independent growth

The initial formal publication contains the set/pointed constructor closure,
free-pointing and forgetting functors, pointed products, comparisons, separating
domains, and the minimal finite core/cardinality regression. The contract and
skeleton leaves consume that initial pin to build the real runtime baseline.
The cas-dsl owner records the initial formal pin and working kernel/leaf
baseline without exposing the diagonal or Arrow(FinPointed) source addition to
it. The independently supplied second formal pin then enables the extension
trial against that unchanged implementation. Isolated formal preparation may
precede the freeze; the evidence is the unexposed initial release, separate
extension release and unchanged consumer, not the date a proof was written. Formal authors receive the public-API pin and freeze/control identity;
downstream implementation code and answers do not become mathematical sources.

A separately assigned formal-tooling worker owns the narrow finite-core warm
producer, genuine edit/current diagnostics and refreshed current-consumer loop.
It starts early and observes the consumer after the working baseline. It reuses
the actual #248 mechanisms without waiting for the entire tooling programme or
claiming that programme complete. The existing two-second warm feedback demand
remains a consuming acceptance criterion.

## Later mathematical owners

The category-version census comprises 88 category specifications and 149 domains.
Every domain has three exact receiving child tasks at its actual mathematical
feature: public constructors/results, map and derived-body actions with their
typing laws, and remaining laws/comparisons/checked publication. These 447 child
tasks form 149 tightly coupled commit units; all three children are required
for completion of a version and its full cumulative interface.
Existing broad tasks remain the owners of their full acceptance. Their narrow
children may complete an entire demanded version without requiring unrelated
advanced domains: topology does not wait for scheme forgetfulness, finite group
actions do not wait for arbitrary presented groups, and selected module powers
do not wait for the whole non-PID splitting or Clifford programme. Existing
checked tasks remain checked only for their actual earlier evidence; the new
interface obligations have new unchecked child tasks.

These later domains follow complete core runtime acceptance. They are not
dropped, inferred from smaller examples, or implemented in the kernel. A separate
implementer works in lean-categories and returns its checked public release;
contract/native/kernel work has its own separate implementer and acceptance.

### Independence, mathematical adequacy and actual execution
Common constitution v3.14.0 §§I–II, IV–V fixes the independently chosen post-freeze trials and distinguishes mathematical proof from actual evaluator correctness. The two disclosed C11/C12 cases remain fixed evidence; they cannot establish independence of later choices. The selected architecture therefore retains the existing public Lean declaration/equality export, extends its formal semantic and realization obligations at T011 and receives new mathematics at T012 only after the relevant final freeze. A new mathematical definition must not be invented to satisfy an implementation or hidden acceptance. The alternative of treating an upstream composition theorem as the actual evaluator theorem fails: a correct expression can be interpreted incorrectly. The CAS parent supplies the actual transition relation, grounding and termination hypotheses and proves preservation for that evaluator. Similarly, allowing the final formal task to depend on completed CAS T172 would create a cycle; an independently receivable fixed release and a distinct final freeze milestone avoid that cycle without changing the existing task IDs.

For the mathematical specification, use the actual foundations (in particular the classifier/fibre distinction and §§13, 46, 73–78) and the existing Mathlib formal references under each API row. For finitely generated PID modules distinguish the structure theorem and selected decomposition from Smith reduction on a selected presentation: if D=P A Q with P,Q invertible, P induces the map on cokernels and P⁻¹ its inverse; units contribute zero cyclic summands and the zero diagonal contributes free basis vectors. Rank counts basis indices, and on the appropriate domain agrees with fraction-field dimension, not carrier cardinality. See also Stacks Project tag 00RU for the conormal exact sequence; the presentation Jacobian uses the free module on the chosen relations mapping to I/I². These are mathematical source obligations, not runtime implementation requirements. Native sources recorded elsewhere are provenance of demand, not sources of definitions or allowable inputs to independent formal statement authors.
