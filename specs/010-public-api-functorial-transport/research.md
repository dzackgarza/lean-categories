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
   both extension assignments begin after cas-dsl T168 freezes that working
   baseline. T012 publishes their checked outputs for T169.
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

## Publication order and independent growth

The initial formal publication contains the set/pointed constructor closure,
free-pointing and forgetting functors, pointed products, comparisons, separating
domains, and the minimal finite core/cardinality regression. The contract and
skeleton leaves consume that initial pin to build the real runtime baseline.
The cas-dsl owner records its baseline freeze before a new formal assignment
authors the diagonal and Arrow(FinPointed) source instantiation. A second formal
publication then enables the runtime's extension acceptance. Preparing those
new definitions before the freeze would not establish the intended extension
property. Formal authors receive the public-API pin and freeze/control identity;
downstream implementation code and answers do not become mathematical sources.

A separately assigned formal-tooling worker owns the narrow finite-core warm
producer, genuine edit/current diagnostics and refreshed current-consumer loop.
It starts early and observes the consumer after the working baseline. It reuses
the actual #248 mechanisms without waiting for the entire tooling programme or
claiming that programme complete. The existing two-second warm feedback demand
remains a consuming acceptance criterion.

## Later mathematical owners

The category-version census comprises 88 category specifications and 149 domains.
Every domain will have an exact receiving task at its actual mathematical
feature, decomposed into public constructors, map actions and checked laws/release.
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
