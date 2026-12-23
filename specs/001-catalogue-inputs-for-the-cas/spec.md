# Feature Specification: Catalogue inputs for the computer-algebra roadmap

**Feature Branch**: `001-catalogue-inputs-for-the-cas` (work lands on `main`)
**Created**: 2026-11-25
**Status**: Draft
**Input**: The 44 lean-categories issues #182 to #225. Each is a mathematical declaration that a
task of the lean-cas-dsl task list consumes and that `main` (`443fba9`; `f009120` for #201 to
#211; `fc549ba` for #212 to #225) does not have. In addition, the registry and catalogue defects
that [COMPLAINTS.md](../../COMPLAINTS.md) records against the rows that the language reads
(FR-047 to FR-052; read at `a3a66fba`).

Read with the [constitution](../../.specify/memory/constitution.md), the [plan](plan.md) and the
[tasks](tasks.md). Paths are relative to `LeanCategories/`. `Sem/` is `Catalogue/Semantics/`.
`Reg/` is `Catalogue/Registry/`.

## Mathematical interfaces of the category versions

The original [statement-to-operation analysis](https://github.com/dzackgarza/lean-cas-dsl/blob/db211fb/specs/001-categorical-research-language/research/category-scope.md)
is a concrete source of requirements. Work backwards from those actual
questions and their later uses of the returned objects and maps, and the
actual basic CAS construction requirements, to the missing accepted
mathematical declarations and comparisons. Its historical route-home
convention is not a new authority for mathematical ownership. The
category-local introduction versions follow the required concrete
domains of those mathematical dependencies; additional native
construction obligations do not gate an unrelated spike question.

The requested computational domains and their version-tagged mathematical
APIs are specified in the [category-local specifications and research](https://github.com/dzackgarza/lean-cas-dsl-leaves/tree/d083c206e875422073cd50e50a365b0858829b15/specs).
They identify consumer requests, not inputs to mathematical authorship. The
formal author works from the owning issue, mathematical sources and this
repository (M9). Downstream code, acceptance cases and expected answers
are excluded from definition authorship. Use FOUNDATIONS.md, the research foundations, and
the existing formal mathematics to establish each actual definition,
domain, codomain, universal property and comparison. The existing issue
requirements remain due in full.

For every admitted category version, expose its actual mapping objects,
evaluation and composition; selected algebraic operations and coherent
arity families; universal constructions and mediating maps; property
classifiers; invariants on the core; and the fibres of noncanonical
presentations and choices that it requires. Use the actual generating
category of each operation. Derive inherited and coordinate operations
from the intrinsic construction with their selected comparisons.

In particular, retain free versus chosen basis versus finite generation
and the actual abstract-map, basis-preserving and chosen-lift categories
of FOUNDATIONS §§13 and 73–81. The formal rank and ideal invariants retain
their actual targets. The ordinary solution, subquotient, tensor, form,
and affine constructions are the stated classical realizations of the
higher/derived framework, not replacements for it. Each noncanonical
choice has its actual selection fibre. Computational availability at
a particular concrete input domain does not change these definitions.

The first real computational interface requires the following exact
formal dependency closure, before its leaf is implemented. It is a finite
restriction of the accepted set mathematics, not a replacement definition
of Sets. Use the existing Fin, terminal, truth/power-object, finite-subset,
graph-map, core and cardinality declarations; add only the missing actual
formal interfaces.

- Symbols is the single infinite object of decoded strings in Sets. A
  quoted string determines the point of Symbols indexed by that string;
  evaluation at the terminal point distinguishes distinct strings.
  Register two new rows using the existing entry kinds: `obj.sets.symbols`
  (`ObjectEntry`) and `mor.sets.symbol_point` (`MorphismEntry`) for that
  parameterized point, not a new registry kind or an additional operation.
  The formal denotation takes the actual ambient object explicitly. The
  consumer infers Symbols from the points of a nonempty symbolic literal
  and selects it by 𝒫(Symbols) for an empty symbolic literal. Preserve the
  existing `literal.finite_subset.domain` selector on `obj.sets.integers`
  for the default when no ambient is inferable or selected; the formal
  owner supplies the typed inputs and selector, not a surface elaborator.
  A supplied Finset of an arbitrary ambient object X denotes a point of
  𝒫(X); the denotation requires no decidable equality on X. Its subtype
  extent is the actual finite set, with its mono into X, a finite witness,
  and the comparison with the selected finite presentation of the same
  members and inclusion. Include the empty literal, repeated entries and
  arbitrary finite lengths; order and repetitions do not change the extent.
  Repair the LC-13 binder of the existing `lit.sets.finite_subsets` row:
  its denotation has type `∀ (X : SetsCat.{0}), Finset X → (fin 1 ⟶ powerSet X)`.
  The separate registry validation checks `DecidableEq (T X)` for the
  supplied literal family `T` under a local `DecidableEq X` hypothesis at
  arbitrary X, not merely for a concrete X. Cardinality acts on the extent as an object of Core(Sets),
  with target the discrete cardinal category. The finite-cardinal/ordinary
  natural observation is the actual restricted comparison.
- A finite graph consists of actual endpoints A,B and a finite relation in
  A×B that is total and single-valued on A. Its existing `ofGraph` list
  presentation requires every domain argument exactly once: a missing
  argument or any repeated key (even identical pairs) is rejected by the
  registered totality and distinctness hypotheses. Its selected map has
  those exact endpoints and evaluation agrees exactly with pair membership
  in the admitted graph. Application, identity, composition, extensional
  equality, and a supplied inverse use that map. Retain the defining
  relation and both inverse equations; false inverse equations reject the
  proposed core arrow. Distinct bijections are distinct selected maps even
  when their cardinal images agree. Membership and subset equality use
  the actual subobject/predicate and truth-value routes. For a finite
  ambient set, prove agreement with the graph of the characteristic map
  to the truth-value object. For a finite extent in Symbols, prove
  agreement with the selected Finset presentation; the characteristic
  map on the infinite ambient object is not a finite total graph. Finite
  symbolic literals alone are not an unrestricted power-set algorithm.
- For each computationally restricted form, publish the actual declaration
  or typed domain restriction of the accepted operation, with its
  hypotheses, ordered parameters and dependent results. Its mathematical
  interpretation is restriction/composition of the original family, not
  an additional operation meaning. For example, the named finite-object
  cardinality action uses the actual setsCardinality functor at
  Core(Sets); no second cardinality operation is introduced at the
  surface method's receiver. The version annotation belongs to the
  computational contract's resolved ports, not the mathematical registry.

Non-authoritative CAS context, not a source of mathematical definitions:
Sage's [Set](https://doc.sagemath.org/html/en/reference/sets/sage/sets/set.html)
identifies repetitions and ignores enumeration order, whereas
[FiniteEnumeratedSet](https://doc.sagemath.org/html/en/reference/sets/sage/sets/finite_enumerated_set.html)
retains enumeration order and permits repetitions. Sage's
[FiniteSetMaps](https://doc.sagemath.org/html/en/reference/sets/sage/sets/finite_set_maps.html)
retains explicit domain and codomain. The formal mathematical sources are
Mathlib at `9f5e3ee2890d150b4b0cd169c90365256c03287b`:
[Finset coercion and equality](https://github.com/leanprover-community/mathlib4/blob/9f5e3ee2890d150b4b0cd169c90365256c03287b/Mathlib/Data/Finset/Defs.lean#L149),
[finite member subtype](https://github.com/leanprover-community/mathlib4/blob/9f5e3ee2890d150b4b0cd169c90365256c03287b/Mathlib/Data/Fintype/Sets.lean#L222),
[graph](https://github.com/leanprover-community/mathlib4/blob/9f5e3ee2890d150b4b0cd169c90365256c03287b/Mathlib/Data/Set/Operations.lean#L313),
and [cardinality](https://github.com/leanprover-community/mathlib4/blob/9f5e3ee2890d150b4b0cd169c90365256c03287b/Mathlib/SetTheory/Cardinal/Order.lean#L696).
The finite witness and comparison are unregistered Lean declarations of the
existing literal and extent, not separate registered primitives. Formal acceptance is the full T089,
including both FiniteSubsetsTests and GraphMapsTests and the real literal
validator's rejection of a family with equality only at a special ambient.
This is a formal interface, not a new syntax, UI, storage or provider API.

The independent consumer cases are
[sets-v0.cas](https://github.com/dzackgarza/cas-dsl/blob/83ee3146e7c9c57c93f03ca2ab6ab40665245528/tests/category-versions/sets-v0.cas),
[sets-maps-v0.cas](https://github.com/dzackgarza/cas-dsl/blob/83ee3146e7c9c57c93f03ca2ab6ab40665245528/tests/category-versions/sets-maps-v0.cas),
and the first [finite interface milestone](https://github.com/dzackgarza/cas-dsl/blob/83ee3146e7c9c57c93f03ca2ab6ab40665245528/specs/001-categorical-research-language/category-versions.md#a-finite-mathematical-interface).
They require actual set/graph/extent and cardinal declarations, with their
continuations, rather than special-purpose cardinality formulas for those
examples. The same formal inputs serve the first direct Lean calls and the
subsequent DSL.

The initial mathematical frontier is the ordinary categorical construction
calculus, independently of specialized research examples. Establish the
actual finite diagram and functor calculus, slice/coslice/pointed categories,
subobject/quotient maps, elementary algebraic structures and free objects,
the complete selected ordinary module and presentation interfaces, both
scalar-change variances, group actions, handed modules, free algebras,
monoid/group bialgebra, grading, filtration, parity and bounded complex
models. The category-local specifications identify the requested computational domains. The formal mathematical domains and maps are determined by the source-grounded declarations at their existing owners. For a family without a
registry ID, use its actual mathematical construction, not a name invented
by a consumer. Sage's native construction surface provides evidence of the
basic operations users need; it determines neither the formal ontology nor
the semantics. Reuse the existing typed constructors and definitions
before adding missing mathematical interfaces. The original later
specialized and parity obligations are retained at their full scope.

The ordinary construction obligations below refine the existing owner tasks.
The [versioned acceptance](https://github.com/dzackgarza/cas-dsl/tree/f02d154/tests/category-versions)
tests their applications independently; it is not mathematical authority (M9).
The stated owner tasks must establish the checked definitions and comparisons
on their admitted domains, using the source/reuse procedure.

- Sets: the exponential takes $(A,B)$ to $B^A$ and $(u:A'\to A,v:B\to B')$
  to $f\mapsto v\circ f\circ u$, with the natural evaluation/currying bijection.
  Direct and inverse image on power objects satisfy the subset adjunction;
  the singleton map is natural for direct image. On the wide subcategory of
  injections, the family $A\mapsto\{S\subseteq A: |S|=n\}$ sends an injection
  to direct image. Its inclusion into the power functor is natural, and its
  restriction at $n=2$ along the core inclusion agrees with the existing
  TwoSubsets functor, by the identity on extents. Noninjective arrows are
  refused even at $n=0$. Sources: Mathlib `Set.powersetCard.map`,
  `Set.powersetCard.coe_map`, the existing PowerSets and TwoSubsets declarations.
  Owners: 001 T013 (power adjunction); 005 T010 (exponential, singleton
  naturality and mono-family construction).
- Ordered invariants: cardinal addition, multiplication and power come from
  disjoint union, product and function sets; cardinal inequality is existence
  of an embedding. Keep the discrete cardinal invariant separate from the
  ordered target. Order type sends well orders and order isomorphisms to
  ordinals, and ordinal inequality has an initial-segment comparison; a
  merely monotone map is insufficient. Sources: Mathlib Cardinal and
  `Ordinal.type_le_iff`, FOUNDATIONS §§47–48. Owners: 001 T041, T065.
- Actions: for a group $G$ acting on $X$, equivariant maps send orbits to
  orbits and fixed points to fixed points. A nonempty set torsor has
  $(g,x)\mapsto(gx,x)$ invertible from $G\times X$ to $X\times X$;
  a selected point $x$ gives the actual equivariant bijection $g\mapsto gx$.
  Preserve the transporter and inverse comparisons. Sources: FOUNDATIONS
  Def. 2.5 and §§28, 34. Owners: 005 T013, 009 T006, 007 T010 (geometric torsors).
- Scalar change: for $R\to S$, on left modules retain
  $S\otimes_R(-)\dashv\operatorname{Res}\dashv\operatorname{Hom}_R(S,-)$,
  with the $S$-action $(s\cdot f)(t)=f(ts)$ on the coextension and
  postcomposition on maps. Retain the two natural Hom bijections and
  triangle identities. Right actions use the opposite-ring construction.
  Sources: FOUNDATIONS §§83–86, 94, Mathlib
  [ModuleCat.ChangeOfRings](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Category/ModuleCat/ChangeOfRings.html),
  especially `ModuleCat.restrictCoextendScalarsAdj`. Owners: 005 T011, T015.
- Powers and algebras: tensor, symmetric and exterior powers act on maps
  through the tensor functor and the defining quotient maps. Divided powers
  use the universal divided-power algebra, with
  $\gamma_n(x+y)=\sum_{i+j=n}\gamma_i(x)\gamma_j(y)$,
  $\gamma_n(ax)=a^n\gamma_n(x)$ and
  $\gamma_i(x)\gamma_j(x)=\binom{i+j}{i}\gamma_{i+j}(x)$.
  The map sends $\gamma_n(x)$ to $\gamma_n(f(x))$. Establish the
  comparison to invariant tensors on finite free modules, and retain the
  defining integral torsion relations rather than defining divided powers
  by invariants on arbitrary modules. Monoid algebra sends $[m]$ to
  $[f(m)]$, with $\Delta[m]=[m]\otimes[m]$ and $\epsilon[m]=1$;
  group algebra has antipode $[g]\mapsto[g^{-1}]$. Sources: FOUNDATIONS
  addendum §§10–13, `Modules/DividedPowers/Basic.lean` and its Mathlib
  universal algebra, Dokas, *Glasgow Math. J.* 52 (2010), §5
  (citing Roby's comparison for free modules). Owner: 005 T017.
- Graded, filtered and homological constructions: retain the graded
  component maps, filtration inclusions and induced quotient maps
  $F_iM/F_{i-1}M\to F_iN/F_{i-1}N$ for filtration-preserving maps,
  the graded tensor with degree addition and the signed complex tensor
  differential. Homology has cycles, boundaries and the selected class
  map $\ker d/\operatorname{im}d$ in the corresponding degree; the map
  on homology comes from the actual chain map. Sources: FOUNDATIONS
  §80 and the existing FC05 owners. Owners: 009 T010–T012.
- Group modules: invariants $M^G$ and coinvariants $M_G$ are the fixed
  submodule and the quotient by the submodule generated by $gm-m$;
  equivariant linear maps restrict and descend, with the two adjunctions
  to the trivial-action functor. Source: FC05 and FOUNDATIONS §28.
  Owner: 009 T008.
- Topology and metric: the objects are spaces with their selected
  structures; the maps of Top are continuous and the maps of the
  nonexpansive metric category satisfy $d(fx,fy)\le d(x,y)$.
  Identity, composition and the actual forgetful action retain these
  maps. Sources: Mathlib TopCat, Continuous, MetricSpace,
  `LipschitzWith 1`. Owner: 001 T046.
- Two operations and division, and the two ordered scalar actions:
  use the classifier pullbacks and actual operation projections, and
  the two actions of the bimodule category with their commuting law,
  not a second carrier-based operation. Sources: FOUNDATIONS §§11–13,
  83–86. Owners: 005 T009, T011 (using the earlier classifier construction).

The new family expressions MonoSets and Torsors(G) denote actual mathematical
constructions, not preassigned registry IDs. Expose their typed restrictions
and comparisons at the formal owner before the corresponding leaf port.
None of the later ordinary-construction obligations widens the exact initial
finite release prerequisites.

The catalogue work for a selected version comprises the mathematical
obligations of all its specified operations on that domain. Use existing
declarations and compositions when they give the required interface;
establish missing mathematical definitions and comparisons here rather
than author them in the kernel, contract or leaves. This extends the
mathematical scope beyond the original spike without creating a separate
registry or planning mechanism.

## User Scenarios & Testing *(mandatory)*

The readers of the registry and checked declarations are:

- the **kernel**, which reads a written statement and selects its meaning from the registry;
- the **leaf author**, who reads the published catalogue and implements its operations;
- the **mathematician**, who inspects a definition against its source;
- the **formalization author**, who checks the current declarations and their dependent consumers.

### User Story 10 - A formalization author obtains checked feedback (#248, Priority: P1)

The author makes a substantive definition/interface edit and a proof repair
with actual importing dependents, using the installed pinned native Beam
workflow. The author can inspect declarations and obligations, speculate
successfully and unsuccessfully without mutation, synchronize the exact
document version, inspect actionable diagnostics, checkpoint eligible
artifacts and refresh real dependents. Ordinary independent batch builds
remain the acceptance authority. The changed formal interface reaches the
dependent contract/kernel consumer without downstream authorship of its
meaning.

**Independent test**: exercise real changes and positive/separating controls
in the shared environment, stale-version/failure rejection, resource-safe
producer admission, exact dependency identity and artifact reuse, targeted
invalidation and dependent refresh, the native profile/check/lint results,
public/private focused commands and exact staged/outgoing scopes. Demonstrate
current feedback on real edits without unnecessary rebuilds or setup; a warm
no-edit probe or a successful tool installation is insufficient. Follow the
current #248 fast-feedback-by-construction requirement, not a benchmark campaign.
The full mathematical quality and independent source-review gates remain.


### User Story 1 - The kernel reads arithmetic through one owner of each operation (Priority: P1)

The kernel reads `2 * 3 = 6 in ℤ`, `0` in `ℚⁿ`, `7` in `ℤ/12` and `{1, 3, …}`. Each symbol in its typed context
must reach exactly one declared operation or numeral family, at its generating category, along
a structural route with a registered comparison for every parallel route.

**Why this priority**: the first kernel consumers (T055, T056, T034, T068) read these forms.
Without one owner, the reading of `·` on a ring has competing routes and the kernel must choose
by order, which constitution M6 forbids.

**Independent Test**: elaborate the registry test modules; each written form in its typed context resolves to one
operation family, and each competing route has its cell.

**Acceptance Scenarios**:

1. **Given** the ring $\mathbb{Z}$, **When** a reader looks up `·`, **Then** it finds the
   multiplication of magmas at $U_\times(\mathbb{Z})$ and the ring row as its restriction, and no
   route gives `·` the meaning of `+`.
2. **Given** the additive monoid $\mathbb{Q}^n$, **When** a reader reads `0`, **Then** it finds
   the numeral row of additive monoids and the zero vector.
3. **Given** a ring $R$ and $k \in \mathbb{N}$, **When** a reader compares the numeral $k$ of
   $R$ with the numeral $k$ of its underlying semiring, **Then** a registered theorem states
   their equality for the whole family.
4. **Given** the written set `{1, 3, …}` in $\mathbb{N}$, **When** a reader asks for its meaning,
   **Then** it finds the progression $\{1 + 2k \mid k \in \mathbb{N}\}$, its enumeration
   $k \mapsto 1 + 2k$, and the procedure that settled the constant difference.
5. **Given** a set $X$, **When** the route family from $X$ to `Sets` passes through
   `Subobjects(Sets)` any number of times, **Then** one registered cell identifies every such
   route with the identity.

### User Story 2 - The kernel and the leaf author name every computation by one reference (Priority: P1)

The kernel prepares a request with an operation address. The leaf author implements the family
at that address. Every computation that a statement can need must have such an address:
application of an object of maps, binder operations, power-object maps, proof procedures of
literal obligations, choice-producing operations with their fibres.

**Why this priority**: T032, T037, T113, T035 and T115 cannot prepare a request for a family that
has no reference.

**Independent Test**: a checked computation derivation names each new reference as target or
prerequisite and passes the registry validator; the registry snapshot lists the reference.

**Acceptance Scenarios**:

1. **Given** `obj.sets.polynomials`, **When** a derivation names its application, **Then** the
   validator accepts it and the snapshot lists the application as a family.
2. **Given** the binder `∫`, **When** a derivation states `sumOver_eq_sum` or `limit_eq`, **Then**
   the binder operation is its named target.
3. **Given** a set $X$, **When** a reader asks for membership $X \times \mathcal{P}X \to \Omega$,
   the transpose at a stage $Y$, the extent, the image or the inverse image, **Then** each is a
   named family.
4. **Given** the closed statements `7 < 12`, a graph literal on `Fin 3`, and `2 + 3 = 5` after
   literal evaluation, **When** the kernel asks for the registered procedure, **Then** the
   procedure proves or refutes each, and an instance that it does not settle stays unsettled.
5. **Given** a finitely generated module $M$, **When** a reader asks for its generating family,
   **Then** the row states kind `choice`, the fibre of surjections $R^n \twoheadrightarrow M$, and
   the type of each later construction as a family over that fibre.

### User Story 3 - The kernel reads written forms, readings and constructions from declarations (Priority: P2)

The kernel reads `|X|`, `p / q`, `Spec A`, `X ∖ 0`, `X in C/Y`, `K.leg(left)`, `p(a)` and a named
set used as a subset. Each written form and each change of reading must come from a declaration.

**Why this priority**: T035, T036, T048, T059 and T075 otherwise keep private tables of
notation and readings, a second source of meaning (constitution M7).

**Independent Test**: a query from the written form returns its owner-indexed rows;
with the stated typed context it resolves to the one applicable operation family.

**Acceptance Scenarios**:

1. **Given** the written form `|x|` at the reals, **When** a reader queries the notation index,
   **Then** it finds the absolute value row; `|X|` at finite sets gives the cardinality row.
2. **Given** `Spec A` for a commutative ring $A$, **When** a reader asks for its meaning,
   **Then** it finds the value of the registered functor $\operatorname{Spec}$ at $A$.
3. **Given** the walking cospan, **When** a reader asks for the leg at `one`, **Then** it finds
   the leg at the object `WalkingCospan.one`.
4. **Given** the one-point set $X$ and $Y = \{0, 1\}$, **When** $X$ is written where a subset of
   $Y$ is needed and no inclusion is declared, **Then** no reading applies; with the inclusion
   $i_0$ declared, the reading gives $\{0\}$.
5. **Given** $p \in R[x]$ and $a \in R$, **When** a reader reads `p(a)`, **Then** it finds the
   evaluation at the algebra $(R, \mathrm{id}_R)$ and `evaluation_own` as its identification.

### User Story 4 - The kernel continues through lifts, refinements and constructors (Priority: P2)

The kernel continues a computation through change of values, the refinement of an object along a
classifier, and the arrow and core constructors (T046, T057, T061).

**Why this priority**: these continuations need the morphism of the parameter, the refined
object, and the universal data of the constructor.

**Independent Test**: the test module of each mechanism elaborates a continuation from the
declarations only.

**Acceptance Scenarios**:

1. **Given** a linear map $f : W \to W'$ of $R$-modules with its proof of linearity, **When** it
   is admitted as an element of $\operatorname{Hom}_{\mathbf{Mod}_R}(W, W')$, **Then** change of
   values of bilinear modules, quadratic modules and lattices accepts it.
2. **Given** a ring $X$ and a proof that it is commutative, **When** a reader refines $X$, **Then**
   it obtains the commutative ring $\tilde{X}$ with the comparison $p(\tilde{X}) = X$.
3. **Given** a structure classifier and a proof that its fibre over $X$ is inhabited, **When** a
   reader asks for a point, **Then** no declaration supplies one.
4. **Given** the row `ctor.core`, **When** the validator or a consumer looks for the core
   constructor, **Then** it finds it by its declared role and universal data, not by a name.

### User Story 5 - The leaf author reads one category for each kind of order (Priority: P3)

The leaf author implements the order categories that the kernel category tasks reach: Linear
orders (kernel T207) and Boolean algebras (kernel T249). Each kind of order must be registered
once, with its forgetful functors and operations.

**Why this priority**: the consumer is after the kernel functionality.

**Independent Test**: the snapshot holds one row for each of preorders, partial orders, linear
orders, join- and meet-semilattices, order lattices, bounded order lattices and Boolean algebras,
and every pair of parallel routes has its cell.

**Acceptance Scenarios**:

1. **Given** `0 ≤ 1 in FinOrder(5)`, **When** a reader reads `≤`, **Then** it finds the relation
   of preorders and its restriction to linear orders.
2. **Given** $(\mathbb{Z}, \max)$, **When** a reader asks whether it is a join-semilattice,
   **Then** it is an object of the registered category, with no bottom element required.

### User Story 7 - The leaf author reaches every category from sets (Priority: P3)

The leaf author of a kernel category task implements a category after the categories that its
structural functors reach: Ideals V1 (kernel T252) for #203, and the V3 category tasks of the
kernel task list for #201, #202 and #204 to #210. A category whose objects are objects of another
category with more data needs the structural functor that forgets the data.

**Why this priority**: the consumers follow the kernel functionality; all except T252 follow the V1
delivery.

**Independent Test**: following the structural edges of the snapshot, each category of the
scaffolding table reaches `cat.sets`, or the table states why it needs no such functor.

**Acceptance Scenarios**:

1. **Given** `cat.lattices_over_rings`, a refinement of `cat.bilin_forms_over_rings`, **When** a
   reader follows its structural edges, **Then** it reaches the forms, their underlying modules,
   the modules over rings and `cat.sets`.
2. **Given** a cusp $(L, \Gamma)$, **When** a reader applies the structural functor, **Then** the
   result is the integral lattice $L$.
3. **Given** a scheme, **When** a reader follows its structural edges, **Then** it reaches the
   underlying topological space and then the set of points.

### User Story 8 - The leaf author computes the spike computations through declared rows (Priority: P3)

The leaf author of a kernel category task implements a row that a spike computation needs and that
the catalogue lacks: a power of cardinals, a rational approximation of a real number, a square
root in $\mathbb{C}$, the factorization and primality of an integer, the roots of a polynomial
with multiplicity, the truncation and the coefficient change of a power series, the invertibility
of a matrix, a linear map given by a formula, the module $\mathbb{Z}/n$, the derivative as a
linear map, the enumeration of a denumerable set and a principal ideal.

**Why this priority**: the consumers are the V1 category tasks, after the kernel functionality.

**Independent Test**: for each issue #212 to #225, the test module of the requirement elaborates
the row and its stated value at the example of the issue from the registered declarations.

**Acceptance Scenarios**:

1. **Given** a finite set $A$ with $|A| = 3$, **When** a reader asks for $|\mathcal{P}(A)|$,
   **Then** the registry gives $2^{|A|} = 8$ through the power of cardinals.
2. **Given** $-4 \in \mathbb{Q}$, **When** a reader asks for $\sqrt{-4}$ in $\mathbb{C}$,
   **Then** the registered principal square root gives $2i$.
3. **Given** $-12 \in \mathbb{Z}$, **When** a reader asks for its factorization, **Then** it
   finds the unit $-1$ and the factors $2, 2, 3$.
4. **Given** $x \in \mathbb{R}$ and $\varepsilon \in \mathbb{Q}_{>0}$, **When** a reader asks
   for an approximation, **Then** the row is a `choice` operation whose fibre is
   $\{(a,\delta)\in\mathbb Q\times\mathbb Q_{>0}\mid \delta\le\varepsilon,\ |x-a|<\delta\}$, retaining the selected achieved bound $\delta$ (FR-034).
5. **Given** the formula $(x, y) \mapsto (x + y, x - y)$ on $\mathbb{Q}^2$, **When** a reader
   forms its linear map, **Then** it is a morphism of $\mathbf{Mod}_{\mathbb{Q}}$ with its
   kernel through the existing kernel row.

### User Story 9 - The language reads every catalogue row in its categorical form (Priority: P2)

The language reads `/`, `M⁻¹`, `∑`, `lim`, numerals, units, products of groups, automorphism
groups and the membership of a written element in a domain. Each row takes its object in the
category that carries its structure, is total on its domain, establishes membership by its own
evidence, and is checked by a test module that the gate builds.

**Why this priority**: the rows are on `main` and in use; the defects that COMPLAINTS.md records
against them give the language a reading that the constitution forbids (M4, M5, M7).

**Independent Test**: for each entry of FR-047 to FR-052, the test module named by its task
elaborates the repaired row at the example of the entry.

**Acceptance Scenarios**:

1. **Given** $p = 2^{31} - 1$, **When** the language asks whether $p$ is prime, **Then** the
   registered procedure proves it by a Pratt certificate at the default recursion depth.
2. **Given** two groups $G$, $H$, **When** a reader asks for their product, **Then** it finds
   `lim.groups.product` with its cone and universal property.
3. **Given** a group $G$, **When** a reader asks for its automorphism group, **Then** it finds
   $\operatorname{Aut}_{\mathbf{Grp}}(G)$, not $\operatorname{Aut}_{\mathbf{Set}}$ of its
   underlying set.

### User Story 6 - The mathematician inspects each definition against its source (Priority: P1)

The mathematician opens any declaration of this feature and finds its source, its generality and
its search record.

**Why this priority**: constitution M2 and M8 apply to every requirement.

**Independent Test**: for each new declaration, the docstring cites the source and the owning
issue holds the search record.

**Acceptance Scenarios**:

1. **Given** any new declaration, **When** the mathematician follows its citation, **Then** the
   cited statement matches the declaration clause by clause.

### Edge Cases

- The numeral `7` of $\mathbb{Z}/7$ is the class $0$; the position `7` of `Fin 7` is invalid.
  The numeral `7` of $\mathbb{Z}/7$ needs no evidence; the admission of `7` into
  $\operatorname{Fin} 7 \hookrightarrow \mathbb N$ is refuted by its evidence procedure.
- `whole ∘ dom` on `Subobjects(Sets)` sends $A \subseteq X$ to $A \subseteq A$; it is not the
  identity, and no cell may say so.
- The subtraction `2 - 5` in $\mathbb{N}$ is outside the domain $b \le a$; it has no value.
- Two refinements of one object along two property classifiers both exist, and their images
  agree.
- An ellipsis `{1, 2, 4, …}` has no constant difference; it denotes no progression.
- $\sqrt{-4}$ is $2i$, the principal value, and not $-2i$; both square to $-4$.
- In $\mathbb{Z}$, $-7$ is prime; $0$ and $1$ are not.
- $\ker(d/dx)$ on $\mathbb{Q}[x]$ is the constants $\mathbb{Q}$; the root multiset of
  $(x - 1)^2 (x + 2)$ is $\{1, 1, -2\}$, and its root set is $\{1, -2\}$.

## Requirements *(mandatory)*

### Functional Requirements

Each requirement states the declaration, its generality and its standard source. The plan gives
files, rows, searches and checks. The task list orders the work by the first consumers in the
kernel task list.

- **FR-053 (#248)**: Implement the fast, rich feedback requirements of
  [#248](https://github.com/dzackgarza/lean-categories/issues/248) through T088
  and the existing T001–T003 workflow. Use the pinned bundled Beam or supported
  CLI, actual versioned diagnostics, eligible checkpoints and dependent
  refresh, and independent Lake verification; never a competing semantic
  service. Shared builds must retain compatible artifacts, reject stale
  or incompatible inputs, preserve useful caches on failure, and coordinate
  all producers under the shared admission mechanism. The focused public
  entry point selects exactly one small real Lean test file (the file is the
unit of elaboration and its native assertions are the cases); it rejects a
missing, empty or multiple-file selection, and
  reports actionable results within its ordinary 60-second total budget,
  including admission waits; T001's 300-second complete dependency check and
  all full-gate assertions remain. In D01, independently located worktree locks admitted
  two real Lean producers; verify a single host-wide admission identity across those worktrees.
  In E02, a bound did not account for total elapsed entry-to-completion time; verify that
  a contended request expires within its declared total budget with an actionable admission
  diagnostic while the admitted producer retains its successful result. Staged/outgoing/candidate checks use their
  exact scopes without hidden preparation. Diagnose and repair a concrete
  bottleneck only when it obstructs ordinary development. Demonstrate the
  native workflow on a real definition/interface change and proof repair,
  with actual dependent modules, positive/separating controls, source and
  reuse review, independent batch verification and cross-owner interface
  consumption. Preserve feature 002 T128–T131 and #118/#144/#150/#148/#149/
  #160/#245; keep the current task/plan/quickstart/README/agent guidance as
  the one workflow. The current acceptance bullets in #248 apply in full: actual successful and
  failed non-mutating speculation with useful versioned diagnostics and stale/failure
  controls; native import/target/profiling/lint checks, `lake check` and the applicable independent `comparator` checks, using their machine-readable
  results; real staged/outgoing/candidate scope and failure controls; independent
  formal definition and proof edits with dependent consumers; real targeted
  invalidation and resource-safe reuse, and the reconciled default workflow
  in the existing guidance.
- **FR-054 (initial finite mathematical interface)**: Realize the finite
  set, extent, graph and core/cardinal requirements in the opening
  mathematical-interface section at their actual generating categories.
  Retain the actual inclusion, finiteness, graph and inverse data, and
  exact cardinal comparison, rather than a cardinal-only result.

- **FR-001 (#193)**: The binary operation $\mu_X : X \times X \to X$, natural in magma
  homomorphisms, MUST be declared once at `cat.magmas`, and the addition once at
  `cat.additive_magmas`. The unit MUST be declared at `cat.monoids`, zero at
  `cat.additive_monoids`, the inverse at `cat.groups`, negation at `cat.additive_groups`, and
  $x \mapsto x^k$ at `cat.monoids`. Each operation row of semigroups, monoids, groups,
  semirings, rings and modules MUST be the restriction of its owner along a stated structural
  functor, with the equality of the whole families proved. The structural chain
  $\mathbf{AddMon} \to \mathbf{AddSemigrp} \to \mathbf{AddMag} \to \mathbf{Set}$ and the
  functor $\mathbf{SemiRing} \to \mathbf{AddCommMon}$ MUST be registered, with a cell for the two
  routes $\mathbf{Ring} \to \mathbf{AddMon}$. The functor $\mathbf{AddGrp} \to \mathbf{Grp}$ that
  reads addition as multiplication MUST NOT be structural. The two magmas of a set with two
  operations (`cat.magmaswithtwooperations`) MUST be its structural functors to
  `cat.magmas` and `cat.additive_magmas`. Sources: `FOUNDATIONS.md` Def. 12.1-12.3; Bourbaki,
  *Algebra I*, I.1; Mathlib `MagmaCat`, `Semigrp`, `MonCat`, `AddMagmaCat`, `AddSemigrp`,
  `AddMonCat`, `forget₂`.
- **FR-002 (#200)**: The natural isomorphism $\mathrm{dom} \circ \mathrm{whole} \cong
  1_{\mathbf{Set}}$ with identity components MUST be a registered invertible cell. The registry
  MUST state that $\mathrm{whole} \circ \mathrm{dom}$ on $\operatorname{Sub}(\mathbf{Set})$ is
  not the identity. The registry validator MUST refuse a structural cycle whose composite has no
  registered cell to the identity. Sources: `Foundation/Subsets.lean` (`wholeSubset`,
  `subsetCarrier`); Mathlib `Subobject`, `MonoOver`.
- **FR-003 (#185)**: The application declared by `ObjectEntry.application` MUST be a
  computation that `ComputationRef` names by its object row, with no second row. A checked
  derivation MUST accept it as target or prerequisite. Source: the evaluation map
  $\mathrm{ev} : Y^X \times X \to Y$ of a cartesian closed category (Mac Lane, *CWM*, IV.6).
- **FR-004 (#183)**: The registry MUST name a proof procedure for: (a) the hypothesis of each
  admission into a domain that a written element needs; the position $k$ of $\operatorname{Fin} n$
  is the element $k \in \mathbb N$ admitted into $\operatorname{Fin} n \hookrightarrow \mathbb N$
  with evidence $k < n$, and the numeral row `num.sets.fin` is replaced by that admission
  (research D24); (b) totality and distinct arguments of a graph literal on a finite domain;
  (c) the closed statement between literals that a literal evaluation leaves. A ring numeral has
  no domain condition: the numeral $k$ of $\mathbb{Z}/n$ is total. A procedure that does not
  settle an instance leaves it unsettled. Sources: Mathlib `ZMod.natCast_self`, `Fin`,
  `Decidable`; `CONTRIBUTING.md` LC-14, LC-15; audit LC-183-F01 on #183.
- **FR-005 (#191)**: For every set $X$: membership $\in_X : X \times \mathcal{P}X \to \Omega$,
  compatible with inverse image: $\in_X \circ (1_X\times f^{-1}) = \in_Y \circ (f\times 1_{\mathcal{P}Y})$
  for $f:X\to Y$; for every stage $S$ the bijection $\operatorname{Hom}(S \times X, \Omega)
  \cong \operatorname{Hom}(S, \mathcal{P}X)$ with its two inverse laws, natural under stage
  precomposition and inverse-image transport in $X$, of which the present global transpose is
  the case $S = 1$; the extent with its inclusion into $X$; the image of $f:X\to Y$ as the direct
  image of the whole of $X$, with its selected inclusion into $Y$ and factor of $f$ through that
  inclusion; the inverse image $f^{-1} :
  \mathcal{P}Y \to \mathcal{P}X$ with the adjunction $\exists_f \dashv f^{-1}$ — each MUST be a
  named family. The transpose $T_{S,X}$ sends $p$ to $s\mapsto\{x:p(s,x)\}$;
  its inverse $U_{S,X}$ evaluates membership. Require both equalities $UT=1$, $TU=1$,
  $T_{1,X}(p\circ\pi_X)=\operatorname{transpose}_X(p)$,
  $T_{S',X}(p\circ(g\times1_X))=T_{S,X}(p)\circ g$ for $g:S'\to S$,
  and $T_{S,X}(q\circ(1_S\times f))=f^{-1}\circ T_{S,Y}(q)$.
  For the actual selected extent mono $i:E\hookrightarrow X$ of a subset $A$, require
  $\operatorname{contains}_{i}(x)\iff x\in A$ using the existing subobjects section
  `fun.subsets.contains` on that mono, not a new choice of subobject
  (`member_extent_contains`).
  Require the registered adjunction theorem $f[A]\subseteq B\iff A\subseteq f^{-1}[B]$
  for the resolved direct and inverse image families. Sources: Mac Lane and
  Moerdijk, *Sheaves in Geometry and Logic*, IV.1; Mathlib `Set.image`, `Set.preimage`,
  `Set.range`, `Set.image_subset_iff`.
- **FR-006 (#186)**: An additive monoid $A$ MUST have exactly one numeral, `0`, the image of the
  unique map from the initial (zero) additive monoid, read through a registered numeral row.
  Sources: `CONTRIBUTING.md` LC-15; Mathlib `AddMonCat`, `Zero`.
- **FR-007 (#194)**: The numerals $k \in \mathbb{N}$ MUST be generated at the coslice
  $\mathbb{N}/\mathbf{AddMon}$ (an additive monoid with a chosen element $1$, Mathlib
  `AddMonoidWithOne`), as the image of $k$ under the unique map from $\mathbb{N}$. The numerals of
  semirings MUST be their restriction along $S \mapsto (U_+(S), 1)$, and the numerals $k \in
  \mathbb{N}$ of rings the restriction along $\mathbf{Ring} \to \mathbf{SemiRing}$, with the
  theorems $\iota_R(k) = \iota_{U(R)}(k)$, $\iota(0) = 0$, $\iota(1) = 1$. Sources: Mathlib
  `Nat.cast`, `Int.cast_natCast`, `Nat.cast_zero`, `Nat.cast_one`; `FOUNDATIONS.md`, initial
  objects of rings.
- **FR-008 (#184)**: The `name` of a morphism or method row MUST stay the one authority for its
  function-call form. A row whose written form is not a function call (delimited `|x|`, infix
  `/`, postfix) MUST declare that form in one structured notation field. The registry MUST
  project an index from written form to rows and MUST refuse two rows with one written form at
  one owner. Source: audit LC-184-F01 on #184.
- **FR-009 (#189)**: For a commutative ring $R$ and an index type $\sigma$, $R[x_s : s \in
  \sigma]$ MUST be an object of `cat.commutative_rings`, with its comparisons to
  `obj.rings.mv_polynomials` and `obj.algebras.mv_polynomials`, so that Krull dimension applies.
  Sources: `FOUNDATIONS.md` Def. 10.3; Mathlib `MvPolynomial`, `MvPolynomial.instCommRing`,
  `ringKrullDim`.
- **FR-010 (#198)**: The constructor $C \mapsto C^{\mathrm{op}}$ MUST be registered.
  $\operatorname{Spec} : \mathbf{CRing}^{\mathrm{op}} \to \mathbf{Sch}$ and its relative form
  $\mathbf{Alg}_K^{\mathrm{op}} \to \mathbf{Sch}/\operatorname{Spec} K$ MUST be registered
  functors, and each registered spectrum MUST be presented as a value of them. The nonzero
  elements $X \setminus \{0\}$ of an object with a zero MUST be one construction with its
  inclusion and admission. An object of a slice $C/Y$ MUST be formed from $X$ and $X \to Y$,
  retaining both, with the forgetful functor $C/Y \to C$ structural. Each written form (`X ∖ 0`,
  `Spec A`, `X in C/Y`) MUST be declared on its construction. Sources: Hartshorne, *Algebraic
  Geometry*, II.2; Mathlib `Opposite`, `AlgebraicGeometry.Scheme.Spec`, `Spec.map`, `Over.mk`,
  `Over.forget`.
- **FR-011 (#188)**: A reading of one written term as a related one MUST be a declared rule
  with typed source, typed target and the selected map or route: (a) a global element $1 \to X$
  as its point; (b) an object as its carrier along the selected structural route; (c) a named set
  as a subset of $Y$, only with a declared inclusion $X \hookrightarrow Y$, as its image; (d)
  $p(a)$ for $p \in R[x]$, $a \in R$, as the evaluation at $(R, \mathrm{id}_R)$ with
  `evaluation_own`. No reading exists without its data. Sources: `FOUNDATIONS.md` Def. 1.4,
  Def. 45.2; audit LC-188-F01 and the comment of 2026-11-25 on #188; Mathlib `Polynomial.eval`.
- **FR-012 (#190)**: The operation of each of the eight binder rows MUST be a family that
  `ComputationRef` names by the binder row, with its parameters and its object of maps. The sum
  and product over a finite subset $A$ MUST be the values at $A$ of $\sum$ and $\prod$; the real
  and complex series the sum of a summable family in a Hausdorff commutative topological monoid;
  the power-series sum that sum in $R[[t]]$; the limit with its uniqueness. The identities
  `sumOver_eq_sum`, `prodOver_eq_prod`, `realSeriesSum_eq`, `complexSeriesSum_eq`,
  `powerSeriesSum_eq`, `limit_eq` MUST be registered derivations. Sources: Bourbaki, *Algebra I*,
  I.2.1; Bourbaki, *General Topology*, III.5; Mathlib `Finset.sum`, `tsum`, `intervalIntegral`,
  `Filter.Tendsto`, `tendsto_nhds_unique`.
- **FR-013 (#192)**: For a commutative ring $R$, the parameter of change of values MUST be an
  element of $\operatorname{Hom}_{\mathbf{Mod}_R}(W, W')$ (through $\mathbf{CRing} \to
  \mathbf{Ring}$), admitted by the existing linearity procedure. $W \mapsto \mathrm{Bil}_R(W)$,
  $W \mapsto \mathrm{Quad}_R(W)$ and the lattice categories MUST be declared functors
  $\mathbf{Mod}_R \to \mathbf{Cat}$ with the proved identity and composition laws, and the lift
  of subobjects stated at the same morphism. Sources: `FOUNDATIONS.md` Def. 15.5, Prop. 31.2;
  Mathlib `ModuleCat.ofHom`, `ModuleCat.Hom.hom`, `LinearMap.compr₂`.
- **FR-014 (#187)**: Each registered limit and colimit shape with finitely many objects MUST
  declare a name for each object; the leg at a written name MUST be the leg at that object. The
  names are those of Mathlib: `left`, `right` (walking pair); `left`, `right`, `one` (walking
  cospan); `zero`, `left`, `right` (walking span); `zero`, `one` (walking parallel pair);
  $0, \dots, n-1$ for `Fin n`. Source: Mathlib `WalkingPair`, `WalkingCospan`, `WalkingSpan`,
  `WalkingParallelPair`.
- **FR-015 (#197)**: For each registered property classifier $p : A \to C$ and object $X$ with
  a proof of `Holds`, the refined object $\tilde{X}$ with $p(\tilde{X}) = X$, unique up to unique
  isomorphism, MUST be declared. A structure classifier MUST have no such declaration. Two
  refinements of one object MUST both exist, with the comparison of their images. Each property
  row (`is_finite`, `is_commutative`, `is_abelian`, `is_lattice`, `is_alternating`) MUST name the
  procedure that proves or refutes it for a closed object. Sources: `FOUNDATIONS.md` Def. 46.3,
  Def. 46.4; Mathlib `ObjectProperty.FullSubcategory`, `Functor.Fiber`.
- **FR-016 (#196)**: Each registered constructor MUST declare the universal data that identify
  it: arrow ($\mathrm{dom}$, $\mathrm{cod}$, $\operatorname{Mor}(C) \cong \operatorname{Ob}(
  \operatorname{Arr} C)$); core (the inclusion $\operatorname{Core}(C) \to C$, structural, and
  $\operatorname{Iso}_C(X, Y) \cong \operatorname{Hom}_{\operatorname{Core} C}(X, Y)$); slice
  and coslice (forget, structure map); elements (projection, point); subobjects (domain,
  inclusion); functor category (evaluation); opposite ($\mathrm{op}$, $\mathrm{unop}$). Each
  datum MUST be natural in $C$. A constructor row MUST state its role by these data, and the
  validator MUST find a constructor by its role. Sources: Mac Lane, *CWM*, II.4; Mathlib `Arrow`,
  `Core`, `Over`, `Under`, `CategoryOfElements`, `Subobject`, `evaluation`, `Opposite`.
- **FR-017 (#182)**: Each registered operation MUST state its kind, `fixed` or `choice`. A
  `choice` operation MUST declare its fibre over each input, the admissibility of a candidate,
  and the type of each later construction as a family over the fibre. The declarations MUST
  cover the generating family of a finitely generated $R$-module (fibre $\coprod_n$ of
  surjections $R^n \twoheadrightarrow M$), the basis of a finite free module (fibre of bases), the
  free-cover fibre (a selected indexing set $I$ and epimorphism $R^{(I)}\twoheadrightarrow M$, retaining both; the finite generating-family case takes $I=\operatorname{Fin} n$), and the following dependent continuations: the selected indexed generators induce
  their actual free cover and surjection to $M$; a selected basis $b:I\to M$ induces its coordinate
  isomorphism $R^{(I)}\cong M$, its inverse and the coordinates and matrices of maps with
  that selected basis as parameter; a selected free cover retains the actual surjection and
  its kernel with inclusion into the free source. No continuation is typed over an unselected
  carrier in place of the selected datum. Every registered continuation consuming these
  fibres MUST be typed over its actual selected point (not merely these examples). Include one
  `fixed` operation whose definition uses `Classical.choice` (the rank,
  `fun.modules.rank`). The fibre inclusions of `fam.based_module`, `fam.free_cover` and
  `fam.coord_indexed` MUST be structural. Sources: `FOUNDATIONS.md` Def. 46.3, Def. 73.2-73.6;
  kernel constitution C5; Mathlib `Basis`, `Module.Finite`, `Module.rank`.
- **FR-018 (#199)**: The progression with first term $a$ and difference $d$ in an additive monoid
  MUST be the image of $\mathbb{N}$ under $k \mapsto a + k \cdot d$, with its finite sections and
  that map as its selected enumeration. The proposition that written terms begin exactly one
  progression (constant difference) MUST have a procedure that settles it for closed terms.
  Subtraction $a - b = a + (-b)$ MUST be declared at `cat.additive_groups`, and the subtraction
  of $\mathbb{N}$ on its domain $b \le a$. Sources: Mathlib `nsmul`, `sub_eq_add_neg`,
  `Nat.sub`, `Set.range`; `CONTRIBUTING.md` LC-14.
- **FR-019 (#195)**: Each kind of order MUST be registered once: preorders, partial orders
  (`cat.partial_orders`), linear orders (`cat.linear_orders`), join-semilattices and
  meet-semilattices without bounds, order lattices, bounded order lattices and Boolean algebras,
  with the forgetful functors $\mathbf{LinOrd} \to \mathbf{Lat}$, both chains
  $\mathbf{Lat}\to\mathbf{SemiLat}_\vee\to\mathbf{PartOrd}$ and
  $\mathbf{Lat}\to\mathbf{SemiLat}_\wedge\to\mathbf{PartOrd}$,
  $\mathbf{PartOrd}\to\mathbf{Preord}\to\mathbf{Set}$ and
  $\mathbf{BoolAlg} \to \mathbf{BddLat} \to \mathbf{Lat}$ structural and a cell for every pair of
  parallel routes. `≤` and `<` MUST be declared at preorders; join and meet at the
  semilattices; $\min$, $\max$ of a linear order as its meet and join; $\bot$, $\top$ at bounded
  lattices; `⊆`, `∪`, `∩` of a Boolean algebra as restrictions. The well-order classifier MUST be
  hosted by `cat.linear_orders`. `cat.partially_ordered_sets` and `cat.totally_ordered_sets` MUST
  be removed. Sources: Davey and Priestley, *Introduction to Lattices and Order*, ch. 1-2;
  Mathlib `Order/Category/{Preord,PartOrd,LinOrd,Semilat,Lat,BddLat,BoolAlg}`.
- **FR-020 (scaffolding)**: Each of the 51 categories with no structural chain to `cat.sets` at
  `443fba9` MUST either receive its missing structural functor from the requirement that owns it
  (table below) or need none for the stated reason.
- **FR-022 (#201)**: `cat.crystals` MUST be a registered category that is not opaque, with its
  underlying-set functor $\mathbf{Crys} \to \mathbf{Set}$ as a structural functor row; the opaque
  port `oport.crystals.sets` MUST be deleted when the row replaces it. Sources: Kashiwara, *On
  crystal bases* (1995); Hong and Kang, *Introduction to Quantum Groups and Crystal Bases*, ch. 4.
- **FR-023 (#202)**: The category of topological spaces MUST be registered with its structural
  forget to `cat.sets`, and $\mathbf{Sch} \to \mathbf{Top}$, $X \mapsto |X|$, MUST be a structural
  functor row. Sources: Hartshorne, *Algebraic Geometry*, II.2; Mathlib
  `AlgebraicGeometry.Scheme.forgetToTop`.
- **FR-024 (#203)**: Register the actual ideal inclusion category
  (`cat.ideal_inclusions_r`, the preorder of `Ideal R`, as in
  `Algebra/Ideals.Ideals` on its commutative domain) and the structural functor from it to
  subobjects of the regular module, I↦(I↪R), with its action on
  inclusions. The current discrete ideal catalogue category `cat.ideals_r` is the
  core realization of this poset; retain/prove the actual comparison
  and the annihilator's target action. Use Ideal R = Submodule R R,
  the actual inclusion and existing principal/FG refinements.
  See FOUNDATIONS 49.1–49.1b.
- **FR-025 (#204)**: For each category row whose expression is $\mathrm{refine}(B, c)$, the registry
  MUST derive the structural edge $\mathrm{refine}(B, c) \to B$ that forgets the evidence, as it
  derives the forget of a classifier total, and MUST refuse a structural functor row equal to such
  an edge. Sources: Mac Lane, *Categories for the Working Mathematician*, I.3; Mathlib
  `ObjectProperty.ι`.
- **FR-026 (#205)**: The functor $(R, M, W, b) \mapsto (R, M)$ from `cat.bilin_forms_over_rings` to
  `cat.modules_over_rings_ext` MUST be a structural functor row, distinct from the fibration
  projection `fun.bilin_forms.values`. Source: Bourbaki, *Algèbre*, ch. IX, §1.
- **FR-027 (#206)**: The functor from `cat.quad_forms_over_rings` to `cat.modules_over_rings_ext`
  that sends a quadratic form to its module MUST be a structural functor row. Source: Bourbaki,
  *Algèbre*, ch. IX, §3.
- **FR-028 (#207)**: The functor $(R, M) \mapsto (R, M)$ from `cat.modules_over_rings_ext`
  ($\int \mathbf{Mod}$ over $\mathbf{CRing}$, extension of scalars) to `cat.modules_total`
  ($\int^{c} \mathbf{Mod}$ over $\mathbf{Ring}$, restriction of scalars) over
  $\mathbf{CRing} \to \mathbf{Ring}$, acting on maps by the transpose of
  $S \otimes_R - \dashv f^{*}$, MUST be a structural functor row with the theorem that it commutes
  with the two projections. Sources: Bourbaki, *Algèbre*, ch. II, §5; Mathlib
  `ModuleCat.extendRestrictScalarsAdj`.
- **FR-029 (#208)**: The functor $(L, \Gamma) \mapsto L$ from `cat.cusps` to `cat.integral_lattice`
  MUST be a structural functor row. Source: the declaration `CuspObject`
  (`LeanCategories/Lattices/Valued/Cusps.lean`).
- **FR-030 (#209)**: The inclusions of `cat.definite_lattice` and `cat.indefinite_lattice` into
  `cat.finite_projective_lattice` at $R = W = \mathbb{Z}$ MUST be structural functor rows,
  declared by `definiteForget` and `indefiniteForget`. Source: Serre, *A Course in Arithmetic*,
  ch. V.
- **FR-031 (#210)**: The full-subcategory inclusions $\mathrm{FinFreeLat}_{R,W} \to \mathrm{Lat}_{R,W}$,
  $\mathrm{EvenLat}_{R} \to \mathrm{IntLat}_{R}$ and $\mathrm{UnimodLat}_{R} \to$ the fraction-field
  perfect finite projective lattices MUST be structural functor rows at the parameters of each
  family. Source: Milnor and Husemoller, *Symmetric Bilinear Forms*, ch. I-II.
- **FR-032 (#211)**: The ring operations `+`, `·`, negation and powers MUST be declared for
  $R : \mathbf{Rings}_u$ at every universe $u$, and the scalar action for $R : \mathbf{Ring}_u$ and
  $M : \mathbf{Mod}_v(R)$ in independent universes; the universe-0 uses are instances. Sources:
  Mathlib `RingCat`, `ModuleCat.{v} R`; Bourbaki, *Algèbre*, ch. I, §8, ch. II, §1.
- **FR-033 (#216)**: The power $\kappa^{\lambda}$ of cardinals MUST be an operation of
  `cat.cardinals`, with its value $n^m$ on finite cardinals and the theorem
  $|\mathcal{P}(A)| = 2^{|A|}$ for every set $A$. Sources: Mathlib `Cardinal.power` (the
  `HPow Cardinal Cardinal` instance), `Cardinal.mk_set`, `Cardinal.natCast_pow`.
- **FR-034 (#212)**: For $x \in \mathbb{R}$ and $\varepsilon \in \mathbb{Q}_{>0}$, the
  approximation MUST be a `choice` operation (FR-017) with the fibre
  of pairs $(a,\delta)$ of rational $a$ and positive rational $\delta$
  with $\delta\leq\varepsilon$ and $|x-a|<\delta$, its admissibility
  condition and proof of inhabitation (choose $\delta=\varepsilon$).
  Its result retains $x$, $\varepsilon$, $a$ and $\delta$. Sources:
  Mathlib `exists_rat_btwn`, `Rat.cast`, `abs_sub_lt_iff`; #182. Original FR-078
  also asks for a complex approximation: over (z,ε)∈ℂ×ℚ_{>0}
  the actual fibre is the subobject of ℚ²×ℚ_{>0} of
  ((a,b),δ) satisfying δ≤ε and abs(z−(a+ib))<δ, using the
  actual rational embeddings and complex coordinate map.
  Retain source, rational coordinates, requested and achieved
  bounds, and the actual value projection to ℂ. The fibre is
  inhabited by two real coordinate approximations at ε/2;
  the complex triangle inequality bounds their combined error
  by the sum of the two actual positive bounds. This is a
  choice-bearing computation on the admitted exact complex
  presentations, not a quotient or host approximation type.
- **FR-035 (#215)**: The square root on $\mathbb{C}$ MUST be the principal value
  $\sqrt{z} = z^{1/2} = \exp(\tfrac{1}{2} \log z)$, with $\arg z \in (-\pi, \pi]$, as a `fixed`
  operation, so that $\sqrt{-4} = 2i$. Decision: research D21. Sources: Mathlib `Complex.cpow`,
  `Complex.log`, `Complex.arg`.
- **FR-036 (#213)**: For a commutative ring $R$ that is a unique factorization domain with a
  normalization, the factorization of $a \neq 0$ MUST be a unit $u$ and the multiset of normalized
  irreducible factors, with $a = u \cdot \prod$ factors; at $\mathbb{Z}$ the factors are positive
  primes: $-12 = (-1) \cdot 2^2 \cdot 3$. Decision: research D22. Sources: Mathlib
  `UniqueFactorizationMonoid`, `UniqueFactorizationMonoid.normalizedFactors`,
  `NormalizationMonoid`, `Int.instUniqueFactorizationMonoid`.
- **FR-037 (#214)**: The predicate `Prime` on the elements of a commutative ring ($x \neq 0$, $x$
  not a unit, $x \mid ab \Rightarrow x \mid a \lor x \mid b$; equivalently $(x)$ a nonzero prime
  ideal) MUST be a registered predicate $R \to \Omega$, with a procedure that settles it at $\mathbb{Z}$ through
  $|x| \in \mathbb{N}$: $-7$ is prime, $0$ and $1$ are not. Sources: Mathlib `Prime`,
  `Int.prime_iff_natAbs_prime`, `Ideal.span_singleton_prime`, `Ideal.IsPrime`.
  The original X10/X11 polynomial questions use the actual
  irreducibility predicate of ℤ[x] or the admitted field polynomial
  ring, and normalized divisibility gcd on the UFD locus. The
  divisibility gcd is the meet on the poset of associate classes
  (divisibility order); normalized factorization gives componentwise
  minimum multiplicities over nonzero inputs, with zero top.
  It agrees with the normalized generator of the generated ideal
  only on the admitted principal locus. Register or derive the actual
  mathematical operation and comparison, not a polynomial-specific
  native result type. In particular ℤ[x] is not presumed a PID.
- **FR-038 (#218)**: For a commutative domain $R$, the map $R[x] \setminus \{0\} \to
  \operatorname{Multiset} R$ of the roots with multiplicity MUST be a registered row, with the
  theorem that the count of $a$ is its root multiplicity and that its underlying set is the root
  set of `mor.sets.polynomial_roots`. Sources: Mathlib `Polynomial.roots`,
  `Polynomial.rootMultiplicity`, `Polynomial.count_roots`, `Polynomial.mem_roots`.
- **FR-039 (#219)**: For a commutative ring $R$ and $n \in \mathbb{N}$, the quotient map
  $R[[t]] \to R[[t]]/(t^n)$ MUST be a registered morphism of $R$-algebras, with the identification
  of its target with the polynomials of degree $< n$ by the truncation and the written form
  $\sum_{k<n} a_k t^k + O(t^n)$. Sources: Mathlib `PowerSeries.trunc`, `PowerSeries.X`,
  `Ideal.Quotient.mkₐ`, `Ideal.span`.
- **FR-040 (#220)**: For an injective ring map $f : R \to S$, the induced map $R[[t]] \to S[[t]]$
  MUST be a registered inclusion, at $\mathbb{Q} \subseteq \mathbb{R}$. Sources: Mathlib
  `PowerSeries.map`, `algebraMap ℚ ℝ`.
- **FR-041 (#221)**: For a commutative ring $R$, membership of $M \in \mathrm{Mat}_n(R)$ in its unit
  group MUST be a predicate, with $M$ a unit exactly when $\det M$ is a unit (over a field:
  $\det M \neq 0$) and a decision procedure on closed matrices over $\mathbb{Q}$;
  no decision procedure is asserted for arbitrary coefficient rings. Sources:
  Mathlib `IsUnit`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.GeneralLinearGroup`.
- **FR-042 (#217)**: For a commutative ring $R$, a function $R^n \to R^m$ given by a formula in its
  binders MUST form a morphism of `cat.modules_r` once the proposition that it is linear holds,
  with that proposition, the procedure that settles it for a formula linear in its binders, and its
  kernel and image through the existing kernel and image rows. Decision: research D23. Sources:
  Mathlib `IsLinearMap`, `LinearMap`, `LinearMap.pi`, `Matrix.toLin'`, `LinearMap.ker`,
  `LinearMap.range`.
  The rank and span-dimension interfaces are the actual
  cardinal-valued invariants of the selected image/submodule
  followed by the rank functor. Register that composition at
  the appropriate source and compare the existing natural-valued
  matrix and span observations through the finite-cardinal
  comparison (FOUNDATIONS 46.2a; LinearAlgebra.rank_cardinal_image).
  Preserve the actual linear map and its image, not only the
  numerical projection.
- **FR-043 (#222)**: For $n \in \mathbb{N}$, $\mathbb{Z}/n$ MUST be an object of `cat.modules_r` at
  $\mathbb{Z}$, with its written form `ℤ/n in Modules(ℤ)` and its underlying set $\mathbb{Z}/n$.
  Sources: Mathlib `ZMod`, `ModuleCat.of ℤ (ZMod n)`.
  Preserve the original cyclic-module reading: for the selected left-module
  family over R, the cyclic property is existence of an epi from the
  regular left R-module, equivalently existence of a point m with
  r↦rm surjective. This is a full property subcategory with the actual
  forgetful inclusion and an optional chosen rank-one cover, not a
  chosen generator by default. The named ℤ/n module in the original
  CyclicModules(ℤ) reading uses the actual scalar restriction of the
  regular ℤ/n module along the quotient, with the quotient map as
  cyclicity witness. Its carrier, annihilator ideal and all selected
  actions are those of that module. See the
  [category-local specification](https://github.com/dzackgarza/lean-cas-dsl-leaves/tree/d083c206e875422073cd50e50a365b0858829b15/specs/085-cyclic-modules).
- **FR-044 (#223)**: For a commutative ring $R$, the derivative $d/dx : R[x] \to R[x]$ MUST be a
  morphism of $R$-modules, with its kernel through the existing kernel row; over $\mathbb{Q}$ the
  kernel is the constants. Sources: Mathlib `Polynomial.derivative` (an `R[X] →ₗ[R] R[X]`),
  `LinearMap.ker`.
- **FR-045 (#224)**: $\mathbb{N}$, $\mathbb{Z}$ and $\mathbb{Q}$ MUST be objects of
  `cat.enumerated_sets` with the enumeration `Denumerable.ofNat` ($\mathbb{Z}$: $0, -1, 1, -2, 2,
  \ldots$), the map $k \mapsto X[k] : \mathbb{N} \to X$ of an enumerated set and its value at a
  numeral; the progressions of FR-018 are objects with their enumeration. Sources: Mathlib
  `Denumerable`, `Denumerable.ofNat`, `Encodable`, the `Denumerable ℤ` and `Denumerable ℚ`
  instances.
  For the later [cas-dsl #10 object-discovery consumer](https://github.com/dzackgarza/cas-dsl/issues/10), expose the actual finite based-module augmentation and its carrier comparison to the registered set vector object. For a selected augmentation e:(Fin n →₀ R) ≅ M, the two maps are the underlying inverse augmentation followed by `Finsupp.linearEquivFunOnFinite R R (Fin n)`, and its inverse followed by the underlying augmentation. The selected standard vector frame and the exact source and target projections are required, including n=0. Expose the corresponding RankingData for canonical residue representatives, mixed-radix finite powers, the total-rank-then-lexicographic ranking of positive finite powers of a selected denumerable set, the singleton empty power without ranked factors, and transport along an actual selected isomorphism. For a positive power of a finite ranked carrier of size $m>0$, the rank of digits $(a_0,\ldots,a_{n-1})$ is $\sum_{i=0}^{n-1}a_i m^{n-1-i}$ (last coordinate least significant). For a positive power of a denumerable carrier, order the tuples of factor ranks by increasing sum and then lexicographically; the rank counts the preceding tuples in this order. The zero-fold power is the singleton and a positive power of an empty finite carrier is empty. Prove both inverse laws for each ranking and comparison. No enumeration follows from freeness or countability alone, and no positive finite power of ℝ admits a natural-number ranking. These are the formal declarations required by [the recovered source contract](https://github.com/dzackgarza/cas-dsl/blob/d89b416/specs/001-categorical-research-language/contracts/dsl.md#object-directed-discovery-and-selected-carrier-comparisons); they do not gate the earlier named enumeration workload.
- **FR-046 (#225)**: For a commutative ring R, register the
  principal ideal (a)=Ideal.span{a} and arbitrary finite-family
  ideal generation span(range a), with actual regular-module image,
  epi–mono factorization and chosen free-cover interface. Expose
  the generator-presentation fibre and selected normalization
  (nonnegative integer generator), with its actual projections.
  The n-ary gcd on the integer domain is the composition of
  finite-family generation and this selected section, with binary
  comparison span_gcd. Admit the ideal-valued annihilator result
  in the same ideal category/core comparison; Ann_Z(Z/4)=(4).
  Sources: FOUNDATIONS 8.5, 49.1a–49.1b; Mathlib Ideal.span,
  Finsupp.range_linearCombination, Ideal.span_singleton_generator,
  span_gcd, Module.annihilator, and the existing FreeCover family.
- **FR-047 (LC-13)**: Every catalogue declaration MUST take its object in the category that
  carries the structure it uses (an object of `MonCat`, `CommRingCat`, $\operatorname{Mod}(R)$),
  never a bare carrier with an instance argument. All rows in COMPLAINTS.md, "Catalogue review
  of bd31fe3", item 1, the additional rows identified in the plan, and every later row of that
  shape MUST satisfy LC-13. Previously repaired rows require source verification, not
  reimplementation. Source: `CONTRIBUTING.md` LC-13; constitution M4.
- **FR-048 (LC-14, LC-15)**: Every partial operation that COMPLAINTS.md, "Catalogue rows in
  violation of LC-13, LC-14 and LC-15", lists MUST be a total morphism out of its domain
  subobject ($\mathrm{GL}_n \hookrightarrow \operatorname{Mat}_n$, $K^\times \hookrightarrow K$,
  the finite subsets, the convergent, integrable or smooth maps); $K \setminus \{0\}$ MUST be the
  units $K^\times$; the element-literal rows $\mathbb N \to \operatorname{Option} X$ MUST be
  replaced by numerals as images of the initial map. Sources: `CONTRIBUTING.md` LC-14, LC-15;
  constitution M5.
- **FR-049 (LC-18)**: The evidence procedures MUST establish, beyond their present cases:
  (a) primality of $p$ by a Pratt certificate through Mathlib `lucas_primality`; (b) units of
  polynomial rings with nilpotent coefficients, of products $M \times N$ and $\Pi$-types, of
  rings of integers such as $\mathbb Z[i]$, and of matrices given by transposes, products or
  diagonals; (c) nonzero real values that are neither evaluable nor of known sign, by certified
  interval bounds; (d) nonvanishing and monicity of polynomials built by composition, derivative,
  evaluation-built coefficients and finite sums, and of images under non-injective maps; (e)
  continuity and smoothness of piecewise maps whose pieces agree on the boundary, of removable
  quotients, and of $\log$, $\sqrt{\ }$ away from $0$ and $\arctan$ (research D28). Source:
  COMPLAINTS.md, "Membership evidence (LC-18)"; `CONTRIBUTING.md` LC-18.
- **FR-050**: The binary product of groups MUST be the registered limit row `lim.groups.product`
  declared by `groupProductFan` and `groupProductIsLimit` (`Algebra/GroupProduct.lean`). Source:
  COMPLAINTS.md, "Missing construction: no registered binary product in the category of groups";
  Mathlib `BinaryFan`.
- **FR-051 (registry gates)**: (a) $\operatorname{Aut}_{\mathcal C}$ and
  $\operatorname{Stab}_U$ MUST be registered once as constructions generic in the category and
  not inherited along structural functors (research D25); (b) the object row `obj.sets.units` MUST
  cite its identification with the underlying set of the value of `fun.monoids.units`, and
  `mor.sets.units_inverse` its identification with group inversion (research D26); (c) the
  numeral kind MUST mean only images of initial maps (FR-004, research D24); (d) the totality gate
  MUST refuse a row whose declaration unfolds to a registered totalized Mathlib function on a
  domain wider than that function's domain (including every initial table entry of research D27); (e) the registration gate MUST refuse
  an operation, method or endofunctor row whose declaration does not take its object in the
  declared category, so that some object of that category lacks the structure that the row uses
  (LC-16; constitution M7). Source: COMPLAINTS.md, "Non-inherited constructions (`Aut`, `Stab`)
  have no method presentation", "An object row cannot be identified with a functor value",
  "Catalogue review of bd31fe3", items 2 and 3; `CONTRIBUTING.md` LC-16.
- **FR-052 (#95)**: Every catalogue test module MUST be elaborated by `just test`; the modules
  `Sem/Foundation/PowerSetsTests.lean` and `Sem/Foundation/FiniteOrdersTests.lean` MUST be
  imported and their failures repaired. Source: COMPLAINTS.md, "#95 — two catalogue test modules
  in `Foundation/` are outside the build".
- **FR-021 (process)**: Every requirement MUST pass the checks of constitution M2, M3, M8 and
  E1: a search record in its issue, a clause-by-clause source comparison, tier-1 elaboration of
  its modules and test modules, and the full gate `just test` at the milestone.

### Structural scaffolding of the 51 categories with no chain to `cat.sets`

Source: `scaffolding.md` of the planning research, computed from `443fba9`. "Structural" means a
functor that sends an object to its underlying object (`Reg/Entry.lean`, `FunctorEntry.structural`).

| Categories | Count | Owner | Missing structural functor or reason for none |
| --- | --- | --- | --- |
| `cat.additive_magmas`, `cat.additive_semigroups` | 2 | FR-001 (#193) | $\mathbf{AddSemigrp} \to \mathbf{AddMag} \to \mathbf{Set}$ |
| `cat.magmaswithtwooperations` | 1 | FR-001 (#193) | its two magmas, to `cat.magmas` and `cat.additive_magmas` |
| `cat.coslice_sets` | 1 | FR-007 (#194) | the coslice forget $X/\mathbf{C} \to \mathbf{C}$, declared for the constructor |
| `cat.schemes_over`, `cat.schemes_over_ring` | 2 | FR-010 (#198) | slice forget to `cat.schemes`; fibre inclusion of `family.schemes_over_ring` |
| `cat.core_groups`, `cat.core_modules_r`, `cat.core_pointed_sets`, `cat.core_sets`, `cat.core_subobjects_modules_r`, `cat.core_subobjects_sets` | 6 | FR-016 (#196) | the inclusion $\operatorname{Core}(C) \to C$ |
| `cat.core_well_ordered_sets` | 1 | FR-016 (#196), FR-019 (#195) | the core inclusion, and the host of the well-order classifier on `cat.linear_orders` |
| `cat.based_module`, `cat.free_cover`, `cat.coord_indexed` | 3 | FR-017 (#182) | the fibre inclusion of each choice fibre |
| `cat.partially_ordered_sets`, `cat.totally_ordered_sets` | 2 | FR-019 (#195) | removed; `cat.partial_orders`, `cat.linear_orders` have the chain |
| `cat.well_ordered_sets` | 1 | FR-019 (#195) | the forget of the classifier, once its host is `cat.linear_orders` |
| `cat.enumerated_monotone_sets` | 1 | FR-019 (#195) | its functors to `cat.enumerated_sets` and `cat.well_ordered_sets` as structural, with their cell |
| `cat.arrows_bilin_module`, `cat.arrows_groups`, `cat.arrows_modules_r`, `cat.arrows_sets` | 4 | none needed | an object of $\operatorname{Arr}(C)$ is a morphism, not a structured object; $\mathrm{dom}$ and $\mathrm{cod}$ are universal data (FR-016), not underlying objects |
| `cat.endofunctors_sets`, `cat.sets.pair_diagrams` | 2 | none needed | functor categories; evaluation is universal data (FR-016), not an underlying object |
| `cat.subsets.point_predicates`, `cat.subsets.subset_predicates` | 2 | none needed | categories of elements; the projection is the projection of a fibration, which `FunctorEntry.structural` excludes |
| `cat.walking_pair` | 1 | none needed | an index shape; FR-014 names its objects |
| `cat.cardinals`, `cat.cardinalities`, `cat.ordinals` | 3 | none needed | codomains of invariants; an object is a value, not a structured set |
| the refinements `cat.even_integral_lattices`, `cat.finite_free_lattices_over_rings`, `cat.finite_projective_lattices_over_rings`, `cat.integral_forms`, `cat.integral_lattices`, `cat.lattices_over_rings`, `cat.unimodular_lattices_over_rings` | 7 | FR-025 (#204); FR-026 (#205) and FR-028 (#207) for their bases | the inclusion $\mathrm{refine}(B, c) \to B$ |
| `cat.bilin_forms_over_rings` | 1 | FR-026 (#205), FR-028 (#207) | the underlying module, then modules over rings |
| `cat.quad_forms_over_rings` | 1 | FR-027 (#206), FR-028 (#207) | the underlying module, then modules over rings |
| `cat.modules_over_rings_ext` | 1 | FR-028 (#207) | $(R, M) \mapsto (R, M)$ to `cat.modules_total` |
| `cat.ideals_r` | 1 | FR-024 (#203) | an ideal as a submodule of the regular module |
| `cat.definite_lattice`, `cat.indefinite_lattice` | 2 | FR-030 (#209) | the inclusion into `cat.finite_projective_lattice` |
| `cat.schemes` | 1 | FR-023 (#202) | $\mathbf{Sch} \to \mathbf{Top} \to \mathbf{Set}$ |
| `cat.cusps` | 1 | FR-029 (#208) | $(L, \Gamma) \mapsto L$ to `cat.integral_lattice` |
| `cat.crystals` | 1 | FR-022 (#201) | the underlying set |
| the fibres `cat.even_lattice`, `cat.finite_free_lattice`, `cat.unimodular_lattice` | 3 | FR-031 (#210) | the full-subcategory inclusion of each family |
| **Total** | **51** | | |

### Key Entities

- **Registry row**: an entry of `normalized_registry` (category, functor, operation, numeral,
  binder, morphism, method, object, limit, constructor, classifier, property, cell, derivation).
- **Computation reference** (`ComputationRef`): the address of a computation family that a
  derivation and a consumer name.
- **Structural route**: a path of structural functors, classifier forgets and derived images; two
  parallel routes need a cell (M6).
- **Choice fibre**: the type of admissible answers of a `choice` operation over an input.
- **Proof procedure**: a registered `meta` procedure of this library that proves or refutes a
  closed proposition (LC-18).
- **Reading rule**: a declared change of reading of a written term, with its typed data.

## Success Criteria *(mandatory)*

### Measurable Outcomes

| ID | Outcome | Measure |
| --- | --- | --- |
| SC-001 | Every issue #182 to #225 closes on its own acceptance | 44 of 44 issues closed |
| SC-002 | Each kernel task T118 to T125, T128 to T138, T146, T225 to T234 and T328 to T341 has its input on `main` | 44 of 44 inputs present |
| SC-014 | Issue #248 feedback loop is executable and evidenced on real formal modules | `doctor/beam/check-file/profile/imports/lint/test-commit/test-push` run with recorded outputs; full `just test` remains independent |
| SC-003 | No new `sorry`, axiom or `native_decide` | axiom audit and `lean-no-sorry` report 0 new sites |
| SC-004 | One generating owner per mathematical operation family | 0 operation families with a second unrestricted owner, on any route; overloaded spelling for distinct typed operations is permitted (FR-008) |
| SC-005 | Every pair of parallel structural routes has a cell | 0 uncompared pairs among the routes that this feature adds |
| SC-006 | Categories with no chain to `cat.sets` | 51 at `443fba9`; 0 with an owner in the scaffolding table left without its functor; 0 without an owner or a stated reason |
| SC-007 | Tier-1 loop of each task | each loop completes in under 300 s on the research image |
| SC-008 | Search records | All task-named issue records, including the original 44 issues, hold the reproducible M8 searches for their obligations |
| SC-009 | Source fidelity | each new declaration cites a source checked clause by clause |
| SC-010 | COMPLAINTS.md registry and catalogue entries of FR-047 to FR-052 | 7 of 7 closed with their evidence |
| SC-011 | Initial finite mathematical interface (FR-054) | T089 and its exact prerequisites pass all stated formal tests, source review and registration |
| SC-012 | Real author feedback (#248, FR-053) | Every FR-053a–FR-053u requirement is evidenced at the delivered pin: all T088 and US10 controls pass on real edits with independent batch verification, and the full original gates remain green. No requirement is discharged by a disclosure, a relabelled record or an earlier-pin substitution |
| SC-013 | Ordinary mathematical construction interfaces and selected ranking comparisons | Every named owner task in the opening mathematical-interface section has its actual checked object and map declarations, source reviews and stated comparisons; T077 includes the selected #10 ranking comparisons. Apply the respective task acceptance and independent review, not downstream fixtures as definition evidence. |

## Fast, rich Lean Beam/Lake feedback for mathematical formalization (issue #248)

Source: issue #248 and the pinned toolchain in `lean-toolchain` (`v4.37.0-rc2` at this delivery). This section
amends Phase 1 of this feature; it does not replace any mathematical requirement. The loop is an
engineering means for authoring and repairing the declarations of this feature, never evidence
about their mathematics. A Beam probe, checkpoint or diagnostic is not a proof, and no batch or
CI gate may consume a Beam-produced artifact as one.

### Worked loop for User Story 10 (issue #248)

The author starts one Beam workspace rooted at this repository with the pinned toolchain. They
inspect the actual declaration, its type, its source and its references; synchronize the exact
document; locate the first actionable hole or diagnostic; inspect the current proof goal; try at
least two independent position-bound alternatives at that position without editing the source;
select one alternative;
apply the real source edit; synchronize, checkpoint an eligible ordinary development state,
refresh the affected importers and run the unchanged focused consumer. Transport failures,
Lean semantic failures, partial progress, diagnostic completion, checkpoint eligibility and
verification are reported separately. The author can leave the workspace open between edits and
can attach the same workflow to a compatible co-development workspace without making this
repository depend on a downstream package.

Acceptance: on a real catalogue/registry module, declaration inspection, successful and failing
speculation, version invalidation, a changed dependent context, checkpoint reuse and the focused
consumer all produce typed, source-located results without requiring continuation for ordinary proof
work. Where exact continuation is useful and supported, a continued speculative handle and its release
are additionally demonstrated; unneeded handles are released, and invalidated handles are discarded
and reacquired rather than salvaged. The failure of the intended mathematics is reported as such, not
as a transport error or an old success.

### Feedback-loop requirements (FR-053a–FR-053u)

- **FR-053a (loop)**: The repository MUST expose a documented `just beam` operation using the
  toolchain-bundled `lean-beam` and its supported MCP/CLI interface, with the upstream agent
  skill, the exact workspace root and lifecycle commands. A workspace's Beam producer is a
  **resident admitted owner**: it is started once by that owner through the shared admission slot,
  stays warm across ordinary iterations, and is released when the owner settles or the workspace is
  stopped. Clients **attach** to the running owner; starting a second owner for the same workspace,
  or a raw `lean-beam serve` outside the owner, is prohibited. Preparing or re-verifying the
  toolchain, store or readiness is **not** part of the ordinary sequence and MUST NOT run
  unconditionally before each step; it happens only when the required inputs actually changed. The
  default repeated sequence MUST be
  inspect → synchronize → first actionable failure/goal → position-bound speculation → selected
  real source edit → synchronize/checkpoint → refresh affected importers → unchanged focused
  consumer. No second compiler server, semantic wrapper or daemon per probe is introduced.
- **FR-053b (feedback)**: The interface MUST return version-associated, machine-readable and
  source-located diagnostics and progress, live diagnostics where supported, and distinct
  returned goals, messages, semantic traces, code actions, diagnostic locations and useful
  progress, plus per-request timings from the native envelope where present or from the existing
  probe's recorded `wall_ms` rather than a later build interval; and distinct
  classifications for transport/request failure, Lean semantic failure, partial progress,
  current diagnostic completion, checkpoint eligibility and successful verification. Requests
  MUST report the current failure and blocked dependency, never an older success. Cancellation
  is cooperative; a cancelled request or a checkpoint acknowledgement is not proof that a worker
  stopped or that a checkpoint was committed.
- **FR-053c (freshness)**: Document and sync versions MUST stay consistent with imported artifact
  identity. A document update is not a diagnostic barrier; an accepted probe is not saved to
  source. Continuation/branch handles, `runWith`, release and upstream search helpers MUST be used
  only where exact continuation is useful and supported, never as prerequisites for ordinary proof
  work. Whenever handles are used, unneeded handles MUST be dropped through the supported
  `lean-beam release` operation. After an edit, `update`, `sync`, close or restart, outstanding
  handles MUST be discarded without salvage and fresh roots reacquired when further continuation is
  useful; released, consumed or invalidated handles MUST NOT be reused. `error.data.recovery_plan`
  is reserved for the supported stale-sync/direct-dependency sequence, never used as the common
  worker/backend recovery discriminator. It carries exact workspace root, `target_path` and
  `save_deps`: execute only the listed dependency saves and then the target refresh through the
  integration owning the workspace, stopping at the first failure and inspecting diagnostics and
  readiness. Paths are safely quoted arguments, never evaluated as shell code, and missing
  dependencies or retry steps are never invented. Worker failures, including explicit `workerExited`/`workerCrashed` replies, instead use
  `error.data.recovery.kind` where supplied: `sync` reopens the affected document `uri` from saved
  source and establishes current-version diagnostics; `newHelper` means the next request creates a
  fresh Lake helper, with save state inspected before any save is repeated; `newBackend` means the
  confirmed backend exit permits a new backend but establishes **no completion of the failed
  request**; and `restartWorkspace` means backend exit was not confirmed, so the owning workspace or
  session is dropped/stopped and cleanup confirmed before another starts, with no overlapping
  replacement. If no worker-failure reply arrives, no recovery kind is inferred: the owning session
  stops and confirms cleanup before a new one starts. Worker loss is a **tooling failure**, never a
  mathematical failure, longer timeout, cache destruction or invented proof failure. An unresolved
  close-save owner rejects `update`, `sync`, `refresh`, plain `close` and new saves with
  `documentClosing`; that admission is recorded when observed, never bypassed or manufactured, and
  recovery may require the owning workspace/session restart with confirmed cleanup. Any supplied
  `saved` or `operation_response` receipt and `error.data.original_data` is retained with its phase;
  no recovery hint authorizes automatic replay, rollback or cleanup bypass. Checkpoint reuse MUST be
  limited to states the server accepts; warnings, including `sorry`, are not proof of the intended
  statement. Effective batch-only `moreLeanArgs` and deferred
  compilation (`compiler.postponeCompile`, including declaration-scoped use) MUST be recognized as
  unsupported checkpoint setups: `save`/`close-save` rejects them with `saveUnsupportedSetup`
  before changing artifacts or Lake traces, with `readiness.reason: "deferredCompilation"` where
  applicable. Stop and confirm cleanup, then use ordinary independently built verification; when
  server-sensitive elaboration can change the result, no interactive checkpoint is accepted as batch
  equivalence and no stale or merely eligible substitute is allowed. A checkpoint also records the
  Lake trace (dependency hash and output hashes) of every workspace module in the **loaded import
  closure**, not just direct imports. If that loaded trace diverges, `save`/`close-save` refuses
  with `saveImportsChanged`: changed modules are listed under `error.data.changed_imports`, and
  modules whose traces are unresolved or were not recorded at load are listed under
  `error.data.unresolved_imports` where known. Either array may be empty; neither need be non-empty.
  The refusal preserves `error.data.sync`, prior artifacts and the Lake trace, and a rejected
  `close-save` leaves the document open. Refresh the refused target and retry save; do not
  re-elaborate an unchanged closure, race an external build with open documents, or substitute
  Shake's separate analysis for this checkpoint control. Valid warm workspaces and checkpoints
  remain preferred, so no fallback requires a cold batch build for every probe. Independent
  alternatives are sequential client requests to the single admitted owner, not parallel processes:
  at least two position-bound `run-at` alternatives at one accepted document version and elaborated
  context, each with its own payload at the same or a distinct position, with no intervening
  `update`, `sync`, `refresh` or `save` and no required handle continuation. Bind each alternative by
  its recorded invocation (file, accepted version, zero-based LSP line, UTF-16 character, payload)
  beside its returned `success`, goals/messages and classification; a `run-at` result need not echo
  the version or range. Re-issue one at the advanced version's predecessor and require
  `contentModified` with `error.data.reason: "documentVersionMismatch"` and its expected/accepted
  versions. The owner's held admission slot excludes a second server or external build; the doctor
  memory/disk/process observations before and after, and at most one peak-resident-size observation,
  are retained without a threshold, latency target or timeout increase. A worker recovery or
  `documentClosing` refusal voids that row, which is re-taken only after supported recovery. The
  selected alternative is applied by the caller and established by fresh `sync`. External Lake builds and Lake/toolchain/config/plugin changes MUST coordinate the CLI
  owner's stop with confirmed producer settlement before they start, and affected importers MUST be
  refreshed through the supported Beam path afterwards. The upstream MCP server is not registered
  here because it creates its own broker runtime outside the shared admission slot; the supported
  interface is the CLI.
- **FR-053d (definition and proof)**: Both definitions/constructions and theorem repairs MUST use
  this loop. Before authorship the existing reuse gate MUST run and record at the delivered pin,
  under constitution M8/LC-09 and `docs/agents/reuse-gate.md`, using the record fields fixed by
  `specs/002-foundational-corpus-sweeps/plan.md:125-147`: pinned Mathlib and canonical
  declarations, then the live formalization-corpus API through `scripts/formalization_corpus.py`,
  then applicable Loogle/LeanSearch/other source discovery for material the index does not carry.
  Each plausible candidate MUST be opened at its exact repository, commit or tag, path and
  declaration and compared with the intended mathematics for hypotheses, instances, imports and
  generality; its signature and instance context are checked in the actual environment through
  this loop's own `hover`/`run-at` rows, not from documentation prose. The record keeps the date,
  object sought, surface, exact query, returned candidates and the reason each fails, the reuse
  decision (direct pinned-Mathlib use, package import, or port with exact
  repository/commit/path/licence provenance) and the realised **full intended generality** at its
  owner/category, in the place M8 already assigns it — the mapping row for a corpus unit, the
  owning issue otherwise — and for this demonstration beside its source comparison in the existing
  `source-derived-repair` record. A hit is a candidate, never evidence of the intended
  mathematics; an unreachable surface is recorded as an unavailable boundary, not a negative
  result; and no second index, search service or registry is introduced. The live OpenAPI document
  remains the sole owner of API paths and schemas. Accepted search evidence is reused unchanged
  only where surface, query and pinned inputs are identical; a pin change re-confirms the
  declarations relied on and re-issues the live searches instead of carrying earlier counts
  forward. With that record in place, elaborate the precise intended dependent signature, explore
  candidate terms at the real goal, then test the actual source-derived statement in an importing
  formal module and its required positive/negative catalogue tests. A closed goal for a weakened
  statement, a vacuous proof or a passing registry helper is not acceptance.
- **FR-053e (gates)**: Distinct operations MUST exist: `setup`/`doctor` verifies pinned Lean,
  shared image/Mathlib, cache/store, resources and Beam readiness; `beam`/`check-file FILE` gives
  persistent inspection and versioned diagnostics with ordinary batch checking available;
  `loop`/`test-file` give focused real changes, import closures and public dependent modules with
  negative controls; `test-commit` performs bounded checks of the staged index, not an aggregate
  build or unstaged working-tree content; and `test-push` checks the actual outgoing committed
  refs/diff and adds affected importers, independent formal checks and catalogue integration. At the
  exact candidate, `test-ci`/`test` MUST perform complete required build and affected integration,
  mathematical acceptance, whole-project static/quality checks, applicable independent proofs and
  full formal audits, independently of Beam-produced artifacts. The repository's private `test-ci`
  MUST delegate to and exercise the shared Lean QC profile's actual
  `just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . test-ci`, while retaining the image lock and
  all repository-specific mathematical audits. A copied subset of the shared recipe or a name-only
  full-gate label is not compliance. Production MUST be compiled early before expensive engine
  setup, and all relevant results, including stdout/stderr, full exit statuses and elapsed times,
  MUST be preserved. No full build is required for an ordinary edit or probe.
- **FR-053f (native tooling)**: The loop MUST use native Lake/Lean facilities: artifact reuse and
  incremental targets, freshly built-artifact `lake shake` analysis of the selected target and its
  full transitive import closure, with every returned suggestion adjudicated, `lake query` for target
  introspection, `lake check` for kernel/axiom checking, `lake comparator` for independent fixed
  statements under its assumptions, elaboration, instance-synthesis and unification profiling on
  actual expensive declarations, structured linter
  diagnostics and `#guard_msgs` positive/negative public regressions. Module visibility and
  compilation boundaries MUST be explicitly adjudicated: stable interfaces belong below frequently
  edited consumers, production code is separated from test/profiling imports, and boundaries are
  selected by mathematical ownership and the actual dependency structure. A documented no-refactor
  result is valid when the dependency evidence supports it; splitting solely for speculative
  performance is forbidden. Shake's public/private and public-meta/private-meta dependency kinds are
  distinguished, and deliberate public imports and all deliberate side-effect imports are preserved,
  including notation, attributes, instances, registration and metaprogram effects, without
  blanket-retaining genuinely unused imports or treating a removal suggestion as self-authorizing.
  Existing shared
  revision/toolchain hardlink store, local mutable trace state, verified replacement before
  eviction, single-process locking and memory/disk preflight remain in force; no second
  Mathlib/toolchain installation or global cache is added.
- **FR-053g (evidence for real edits)**: The demonstrated definition/interface edit and proof
  repair MUST record, through the existing `build-timings/` and durable-log mechanism, the
  command, actual source and dependency tuple, toolchain, platform and effective options, cache
  state, first useful diagnostic, the modules actually rebuilt when that identity changes, the
  complete edit-to-result interval and the final exit status, with the unchanged consumer, its exact
  external identity, independent mutable traces and the negative controls. These are observations of
  the demonstrated edits, not a paired timing experiment, statistical report, latency target or
  acceptance threshold; issue #248 explicitly excludes those. A missing, skipped, stale or
  partial execution inherits no earlier success.
- **FR-053h (co-development)**: The same workspace convention MUST allow a compatible consumer to
  see a changed declaration without rebuilding or publishing the formal library for each
  attempt. The formal gate remains independent of downstream packages; no downstream source,
  leaf implementation, acceptance answer or runtime is an input to a definition here.

- **FR-053i (installed harness)**: The complete upstream `lean-beam` agent skill MUST be
  installed at its actual harness path in the real shared research image, and the installed bundle
  MUST be confirmed by the setup script's own check output naming the harness, the resolved skill
  path and the bundle/source identity. Existing Lean/LSP skills and any older `lean-lsp-mcp`
  registration MUST be inventoried at the actual harness; conflicting legacy server registrations
  and dependent instructions MUST be migrated or disabled at their configuration-source and
  generated-config owners. Evidence MUST show one supported default, the pinned upstream CLI,
  rather than merely showing that no additional MCP server was registered. A real harness-side
  invocation of the pinned Beam workflow on a repository file, with its returned document version
  and diagnostics, MUST be recorded. The upstream Beam MCP server and any conflicting legacy
  `lean-lsp-mcp` server remain unregistered. A genuine installation or migration blocker leaves
  this requirement open with its recorded cause; a CLI-only transcript, an installed binary or a
  truthful limitation is not an installed-harness result and MUST NOT be presented as one.
- **FR-053j (inspection and outstanding obligations)**: Inspection MUST be demonstrated at the
  delivered pin by a recorded operation matrix covering, for real repository declarations: the
  declaration with its signature, universe parameters and instance context; its definition;
  its references; the current goals with hypotheses and target; document symbols; workspace
  symbols; and `todo` reporting holes, sorries, errors, code actions and incomplete proofs, each
  classified. Returned semantic traces and per-request timings MUST also be retained with their
  actual outcomes and source locations, using native payload fields where present and the existing
  probe's `wall_ms` when it is the available timing surface, not inferred from a later build.
  Diagnostics MUST be requested with the supported all-severity selection whenever
  warnings or information are in scope: the default error-only stream is not a complete diagnostic
  result. The returned per-severity counts and items MUST be kept distinct from readiness — a
  `save_ready` document with zero blocking errors is **not** acceptance, and a clean readiness
  reason is not a completed review. Successful and failed speculation, versioned sync,
  stale-content rejection, checkpoint and dependent refresh remain separate recorded rows, as are:
  the stale-sync `error.data.recovery_plan` with exact workspace/document identity, `target_path` and
  `save_deps`, stopped at its first failure; and every worker/backend `error.data.recovery.kind`
  actually reported. `sync` reopens its `uri`; `newHelper` inspects save state before a repeated
  save; `newBackend` records that failed-request completion is not established; and
  `restartWorkspace` records stop/release/cleanup before a new owner. No-reply recovery has no
  inferred kind. An observed `documentClosing` refusal remains an admission control, while supplied
  `saved`/`operation_response` and `error.data.original_data` are retained; no automatic replay,
  rollback or cleanup bypass is allowed. Checkpoint-limit controls MUST show `saveUnsupportedSetup`
  for effective `moreLeanArgs` and for `compiler.postponeCompile`/deferred compilation,
  preservation of prior artifacts and traces, and the ordinary independently built fallback used
  when setup or server-sensitive elaboration could affect equivalence. Checkpoint-import rows MUST
  cover the full loaded-import trace, `saveImportsChanged` with modules under
  `error.data.changed_imports` or `error.data.unresolved_imports` (either array may be empty), the
  preserved `error.data.sync` verdict, artifacts and Lake trace, and refresh-then-save recovery;
  these are not Shake rows and never make external builds racing an open document supported. A
  stale or substituted eligible checkpoint does not discharge these rows; valid warm reuse is
  separately retained. One bounded-alternative row MUST contain at least two independent
  position-bound `run-at` requests at one accepted document version and elaborated context, with
  distinct payloads at the same or distinct positions and no intervening update/sync/refresh/save.
  It binds outcomes by invocation (version, position and payload), records one success and one
  genuine Lean semantic failure, and rejects a stale alternative with
  `contentModified`/`documentVersionMismatch`, including expected and accepted versions. Its bounded
  process/memory regime is the resident owner's held admission slot, sequential client requests,
  no second server/backend/external build, and doctor memory/disk/process observations before and
  after, with no new scheduler, memory limit, latency target or cold build. Earlier-pin evidence is reused only where toolchain, declaration sources, harness and protocol
  inputs are unchanged.
- **FR-053k (status contract)**: Every private wrapper subcommand MUST return a non-zero status
  whenever the returned envelope reports Lean failure — `success: false` or non-empty blocking
  diagnostics — for `check`, `run-at*`, `sync` and `refresh` alike. A transport-level success, an
  `ok: true` envelope or an empty diagnostic stream MUST NOT be readable as elaboration success,
  and no subcommand may `exec` past this mapping.
- **FR-053l (cache preservation and native cache evaluation)**: A failed preparation,
  certification or replacement MUST be shown to preserve and subsequently reuse the same certified
  shared entry, with its marker intact, the first diagnostic and the non-zero status retained, and
  no deletion or rehydration of the store and no unrelated re-elaboration. Reuse and invalidation
  MUST be keyed by the actual source, dependency, toolchain, platform and effective-option tuple;
  that complete dependency tuple and the external consumer's exact identity MUST be recorded with
  independent mutable traces. The native Lake artifact-cache contract —
  `enableArtifactCache`/`LAKE_ARTIFACT_CACHE`, input-to-output mappings, on-demand and package-level
  restoration and `restoreAllArtifacts` — MUST be evaluated at the delivered toolchain against the
  existing shared store and that external consumer, with an affected rebuild demonstrated when the
  tuple changes. Unchanged compatible entries MUST be reused; any inapplicability conclusion MUST be
  current-pin and concrete. No second cache protocol is introduced.
- **FR-053m (native target, profiling, lint and independent formal checks)**: Target and facet
  identification MUST use machine-readable `lake query --json`, whose building behaviour is
  documented rather than treated as a cheap read. Profiling MUST be demonstrated on a real
  expensive declaration, retaining elaboration, instance-synthesis and unification observations
  and their actual cumulative table read as data. Lint selection MUST be substantive,
  targeting lints that detect a real defect in the edited code, and MUST use `lake lint`'s builtin
  linter selection and `--code-quality` reports in the appropriate tier. The per-module counts or
  per-declaration findings MUST be consumed as data; policy decides whether actual findings fail a
  gate, and exit zero is explicitly not evidence of zero findings. A missing, malformed, truncated
  or incomplete report MUST be rejected as invalid evidence, never treated as zero violations. A
  module selection MUST NOT cause the entire package custom lint driver to run merely because a
  module was selected: the module selector narrows builtin lints, not the package's custom driver.
  Independent formal checks MUST be more than a generic machine-readable verdict: `judgement:
  accepted`; `sandboxed: true`; successful `check_axioms` and `kernel_reports` entries for the
  relevant target, with the observed set a **subset** of permitted axioms (a proper subset or none
  being sound and no exact-set requirement); and the exact target, source and toolchain identity of
  the checked tree retained beside the exact local or hosted-CI artifact that carries them. An
  unsandboxed replay is **supporting evidence only**. An operational sandbox failure is reported as
  an operational failure, never as a Lean rejection. `lake comparator --json` remains conditional
  on a real trusted challenge statement existing at its owner and is never manufactured to fill
  the row. No performance threshold, statistical report or profiling campaign is introduced, and
  existing repository-specific formal audits are preserved without duplication or suppression.
- **FR-053n (public surface, hooks and intended callers)**: `just --list` MUST expose exactly the
  documented focused selectors, with every other recipe private. The shared hooks MUST be
  installed and exercised by their intended callers — a real `git commit` invoking `test-commit`
  on the staged index and a real `git push` invoking `test-push` on the actual outgoing committed
  refs/diff — not by hand-written hook input. The pre-push operation MUST use the shared hook
  input/base contract. Missing or malformed ref lines, invalid or unresolved local/remote object
  identities, and otherwise unusable input or base ranges MUST fail with diagnostics and non-zero
  status before any successful result is reported; an empty valid outgoing change set is distinct
  from invalid input and MUST be reported explicitly as such, never used to excuse an invalid
  input. Selector rejections (missing, zero, multiple, directory, non-`.lean`, union and
  empty/comment-only) and the untracked-Lean refusals of both hook recipes MUST be witnessed at
  the delivered revision. The privacy guard MUST be reproducible at the `just` version it
  requires; an unavailable guard may be recorded as an environment boundary but cannot itself
  discharge this requirement.
- **FR-053o (agent-facing routing)**: `plan.md`, `quickstart.md`, `README.md` and the existing
  agent instructions MUST route the ordinary edit through the upstream Beam workflow and the two
  public selectors. `test-prepare` MUST be named as the private preparation owner for changed
  required inputs only; no unconditional cache or preparation prerequisite may precede the edit
  loop. Staged, outgoing, CI, independent formal, registry and downstream checks MUST be described
  at their actual owners' boundaries, never promoted to public recipes or duplicated in the guide.
- **FR-053p (evidence integrity)**: Every retained record MUST support the claim it accompanies or
  MUST be relabelled: no empty file standing in for a failure diagnostic, no replayed consumer
  presented as an execution, no stale selector or admission record presented as current, and no
  checkpoint provenance naming a different save event. Figures no longer supported by an emitted
  artifact MUST be replaced by the artifact's value or removed. Items that cannot be recomputed in
  the working environment — an export digest or a CI conclusion — MUST be recorded as verified at
  that external boundary, never as locally verified.
- **FR-053q (criterion-4 evidentiary completeness)**: The demonstrated definition and proof repair
  MUST include the dependent consumer's own failing control, a refusal helper that distinguishes
  a failed evaluation from a goal left open, documentation that names the lemmas the final proof
  actually uses, and a downstream consumer execution that builds its contract test rather than
  replaying it. The mathematical statements remain unchanged; no statement is rewritten to
  manufacture an interface change.
- **FR-053r (machine-readable axiom audit over a named population)**: The axiom audit MUST emit, on
  success, a machine-readable summary at its existing owner `LeanCategories/Tools/AxiomAudit.lean`:
  the number of declarations audited, the **actual** axiom set observed, and an explicit
  `sorryAx: false` field. The observed set MUST be a **subset** of the permitted
  `propext`, `Classical.choice`, `Quot.sound` — those names are an allowlist, so a proper subset or
  no such axiom at all is sound and MUST NOT be rejected; requiring every permitted axiom to occur
  is forbidden, and widening the allowlist to satisfy a check is forbidden. A silent exit-zero run
  MUST NOT be presented as a completed clean audit, and silence MUST NOT be distinguishable from
  having audited nothing.
  **Two populations are named, by their actual set relation.** (i) The **rejection population** MUST
  NOT be weaker than the repository's existing gate: it is the **union** of (a) every constant whose
  name carries the `LeanCategories` or `CasCatalogue` prefix, exactly as
  `LeanCategories/Tools/AxiomAudit.lean:30-35` filters it — which keeps `LeanCategories.Tools.*`
  covered — and (b) every constant whose **defining module** is a `LeanCategories` module, which adds
  the module-owned declarations outside both prefixes, such as `AddSubgroup.Completion` in
  `LeanCategories.ForMathlib.AddSubgroupCompletion`. The audit MUST keep rejecting every
  non-permitted axiom in that union, so constitution **M3** ("No `sorry`, no project axioms, auditable
  alone") stays unqualified. Generated recursors are **included** in rejection: `.recInfo` is a
  `ConstantInfo` kind, never a ground for exemption from axiom rejection.
  (ii) The **count population** is a `LeanCategories` module that is **not** `LeanCategories.Tools.*`
  and whose constant is **not** a `.recInfo` entry; the emitted declaration count and the independent
  count are taken over it, and by construction it **is** a subset of branch (b) of (i). The
  `.recInfo` exclusion applies to the count only.
  **The negative controls are produced by separately elaborated fixture modules.** They cannot be
  one module, and cannot be an unbuilt file: a single module cannot be both a normal-content module
  and a `LeanCategories.Tools.*` module, and a constant belonging to the module currently being
  elaborated has **no imported module index** (`Environment.getModuleIdxFor?` returns `none`), so
  `isContent` cannot classify it and the outside-prefix control would be dropped rather than tested.
  Each fixture is therefore its **own module, compiled to an olean and imported by the audit runner**,
  which then invokes the audit in that imported environment:
  (1) a **normal-content fixture** — a `LeanCategories` module outside `Tools` — carrying a
  declaration that depends on a non-permitted axiom;
  (2) a **`LeanCategories.Tools.*` fixture** carrying a declaration that depends on a non-permitted
  axiom;
  (3) an **outside-prefix fixture** whose *constant name* is outside both the `LeanCategories` and
  `CasCatalogue` prefixes while its *module* is a content module, so it is module-owned and belongs to
  both branch (b) of rejection and the count;
  (4) a **genuinely generated recursor**: an inductive declared in a content fixture whose
  constructor's type mentions a definition that carries a non-permitted axiom, so the
  compiler-generated recursor's own type depends on that axiom — an actual `ConstantInfo` of kind
  `.recInfo`, never a name that merely looks like a recursor.
  **Observation is decoupled from rejection.** The existing loop observes the *rejection* population,
  which includes the audit's own core and tooling; both `Lean.collectAxioms` and a candidate-shaped
  audit transiently depend on `propext`, `Classical.choice` and `Quot.sound`, so observing rejection
  can never yield an empty or proper set. The emitted **observed axiom set** is taken over the
  **count population** (module-owned `LeanCategories` content, excluding `LeanCategories.Tools.*` and
  `.recInfo` entries), while **rejection** runs over the **union**. Two loops, two populations, one
  relation: count ⊆ the union's module branch. Neither loop may be narrowed to manufacture a result.

  **Core module and entrypoints.** The predicate is defined in
  **`LeanCategories/Tools/AxiomAudit/Core.lean`** to something that imports only
  `Lean.Util.CollectAxioms` and `Lean.Elab.Command` and declares exactly `permitted`, `inRejection`,
  `inCount`, `observedAxioms`, `reject` and `emitSummary`. `LeanCategories/Tools/AxiomAudit.lean`
  keeps `public import LeanCategories.All` and re-exports the core; its `audit` remains the
  **full-production complete-rejection invocation** used by the existing
  `_lean-axiom-audit` recipe (`justfile:329-330`) — that invocation is the production control and is
  never pruned or replaced.

  **Fixture declarations — every fixture has distinct names, because `RunnerReject` imports all of them
  into one environment and reusing `NonPermitted`/`Carrier` in two modules would collide.** Expected
  outputs below are fixed, not "or equivalents".
  - `LeanCategories/AxiomControls/ContentClean.lean`: `theorem cleanDef : True := True.intro` and
    `theorem cleanTheorem : True := True.intro`. Expected `#print axioms`: **no axioms**.
  - `LeanCategories/AxiomControls/ContentPropext.lean`: `theorem propextOnly : (True ∧ True) = True :=
    propext ⟨And.left, And.intro True.intro⟩`. Expected: **`[propext]`**.
  - `LeanCategories/AxiomControls/ContentViolating.lean`: `axiom NonPermitted : Prop` and
    `def Carrier : Prop := NonPermitted`. Expected: `NonPermitted` in the closure of `Carrier`.
  - `LeanCategories/AxiomControls/ContentRecursor.lean` (imports `ContentViolating`):
    `inductive Wire : Type where | mk : Carrier → Wire`. Expected: `NonPermitted` in the closures of
    `Wire`, `Wire.mk` and the genuine generated **`Wire.rec`** — a real `.recInfo`.
  - `LeanCategories/AxiomControls/OutsidePrefix.lean`: `axiom OutsideNonPermitted : Prop` and
    `def outsideCarrier : Prop := OutsideNonPermitted`, both declared inside the namespace
    `PublicContract`, so their full names are `PublicContract.OutsideNonPermitted` and
    `PublicContract.outsideCarrier` — outside both `LeanCategories` and `CasCatalogue`, while the
    *module* is a content module. Expected: `OutsideNonPermitted` in the closure of
    `PublicContract.outsideCarrier`.
  - `LeanCategories/Tools/AxiomControls/ToolsViolating.lean` (namespace
    `LeanCategories.Tools.AxiomControls`): `axiom ToolsNonPermitted : Prop` and
    `def toolsCarrier : Prop := ToolsNonPermitted`. Expected: `ToolsNonPermitted` in the closure of
    `LeanCategories.Tools.AxiomControls.toolsCarrier`.
  None is imported by `LeanCategories/All.lean`; none is production source.

  **Expected membership table for the negative runner's count artifact, complete and with closures:**
  | constant | owning module | kind | axiom closure | in rejection | in count |
  | `NonPermitted` | `ContentViolating` | axiom | `[NonPermitted]` | yes | yes |
  | `Carrier` | `ContentViolating` | def | `[NonPermitted]` | yes | yes |
  | `Wire` | `ContentRecursor` | inductive | `[NonPermitted]` | yes | yes |
  | `Wire.mk` | `ContentRecursor` | constructor | `[NonPermitted]` | yes | yes |
  | **`Wire.rec`** | `ContentRecursor` | **`.recInfo`** | `[NonPermitted]` | **yes (rejected)** | **no (count-excluded)** |
  | `Wire.recOn` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.mk.noConfusion` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire._sizeOf_1` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.mk.sizeOf_spec` | `ContentRecursor` | **theorem** | `[NonPermitted]` | yes | yes |
  | `Wire.noConfusion` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.casesOn` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire._sizeOf_inst` | `ContentRecursor` | instance | `[NonPermitted]` | yes | yes |
  | `Wire.ctorIdx` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.noConfusionType` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `PublicContract.OutsideNonPermitted` | `OutsidePrefix` | axiom | `[OutsideNonPermitted]` | yes | yes |
  | `PublicContract.outsideCarrier` | `OutsidePrefix` | def | `[OutsideNonPermitted]` | yes | yes |
  | `LeanCategories.Tools.AxiomControls.ToolsNonPermitted` | `ToolsViolating` | axiom | `[ToolsNonPermitted]` | yes | **no (count-excluded)** |
  | `LeanCategories.Tools.AxiomControls.toolsCarrier` | `ToolsViolating` | def | `[ToolsNonPermitted]` | yes | **no (count-excluded)** |
  Only `Wire.rec` (`.recInfo`) and the two `Tools.*` entries are excluded from the count; every other
  membership flag is rejected and counted, because those declarations are genuine `.axiomInfo`, `.defnInfo`,
  `.inductInfo`, `.ctorInfo`, `.thmInfo` or instance declarations in the count population. The complete
  twelve-entry `Wire` family is what forces the independent count artifact to be generated in its own
  environment rather than asserted against a prose table.
  Two membership rules are therefore demonstrated, not asserted: a generated recursor is **rejected**
  although excluded from the count, and a `Tools.*` declaration is **rejected** although likewise
  excluded. The outside-prefix declaration is both rejected and counted because it is module-owned.
  **Runners: exact imports, entrypoints and effect order.** Each runner is a module under
  `LeanCategories/Tools/AxiomControls/` that ends in an explicit
  `run_cmd` entrypoint — imports and re-exports alone execute nothing, so an import-only runner would
  produce no report and no summary and is rejected as a design.
  - `RunnerReject.lean` imports **only** `LeanCategories.Tools.AxiomAudit.Core` plus the four violating
    fixtures (`ContentViolating`, `ContentRecursor`, `OutsidePrefix`, `ToolsViolating`). Its entrypoint
    performs, **in this order**: first the independent count-artifact generation, which must
    **succeed and write** `docs/evidence/issue-248-fast-rich-feedback/axiom-controls/count-artifact-<rev>.json`
    mapping every fixture constant to its owning module, its `.recInfo` kind where applicable, and two
    flags *in rejection* / *in count* (including `Wire.rec` as rejected and count-excluded); **then**
    `reject`, which throws as the final action. The count write must precede the throw, or the artifact
    is lost on the negative path.
  - `RunnerEmpty.lean` imports only the core plus `ContentClean`; entrypoint: `reject` first (which
    passes), **then** `emitSummary`, whose observed set is empty.
  - `RunnerProper.lean` imports only the core plus `ContentPropext`; entrypoint: `reject` first, **then**
    `emitSummary`, whose observed set is `{propext}`.
  - The production control reuses the existing `_lean-axiom-audit` invocation on
    `LeanCategories/Tools/AxiomAudit.lean`; **no redundant `RunnerFull` module is introduced**, and if
    one is retained for symmetry it must carry its own `run_cmd` entrypoint rather than a bare
    re-export.
  `lake build <RunnerModule>` and `lake env lean <RunnerPath>` outcomes are recorded **separately and
  with their expected polarity**: the clean and production runners are expected to succeed; the
  negative runner is expected to **fail at elaboration** with the thrown violation report, so a
  successful `lake build` of `RunnerReject` would be a control failure, not a pass.

  **Lifetime and full-gate compatibility.** `lakefile.toml` declares
  `defaultTargets = ["LeanCategories"]` with **no `roots`**, so every module under `LeanCategories/` is
  compiled by the default target — and `just test`/`test-ci` builds that target and
  `LeanCategories.All` before the no-sorry, vacuity, Mathlib-lint, unused-variable and axiom audits. A
  module that intentionally fails elaboration can therefore **never** be a permanent inhabitant of this
  tree: it would keep the production gate red. The negative runner cannot be "permanently excluded from
  `All.lean`" either, because the All-module gate is itself a requirement and exclusion by exclusion is
  not a resolution. The fixtures and runners therefore have an explicit **lifetime**:
  (1) they are created as **uncommitted scratch modules** at their named locations, never committed and
  never imported by `LeanCategories/All.lean`;
  (2) each is compiled **individually** with `lake build <FixtureModule>` or `lake build <RunnerModule>`
  — not by the default glob — so the deliberately failing runner never enters a production build;
  (3) each is executed with `lake env lean <RunnerPath>`, and all artifacts are written to
  `docs/evidence/issue-248-fast-rich-feedback/axiom-controls/` (membership table, count artifact,
  failure report, successful summaries, printed `#print axioms` closures, exact commands and exit
  statuses);
  (4) they are then **retired before `just test`/`test-ci`**, leaving the production tree clean of
  intentionally failing modules, so the full gate builds exactly what it built before and stays green
  on the real library.
  Replay is exact, not permanent: re-materialise the same modules from the recorded fixture
  specification (names, declarations, expected closures, import lists, entrypoints) and repeat. No
  second test framework and no lifecycle daemon is introduced, and no module is permanently excluded
  from the library's complete `All.lean` import.

  **Five controls and their evidence.** (1) *Full-production complete rejection* — the existing
  `_lean-axiom-audit` invocation, whole library, union population. (2) *Rejection / count exclusion* —
  `RunnerReject`'s count artifact **plus** the assigned failure report from its throw. (3) *Clean empty
  success* — `RunnerEmpty`'s successful summary over `ContentClean`, with `#print axioms` of `cleanDef`
  and `cleanTheorem` showing no axioms. (4) *Clean proper success* — `RunnerProper`'s summary with
  observed set `{propext}`, with `#print axioms` of `propextOnly` printed beside it. (5) *Synthetic
  parser rejection* — `tests/test_axiom_summary.py`, which MUST treat a missing path, an empty file,
  malformed JSON, a truncated summary, a syntactically valid summary missing its declaration count,
  its observed set or its `sorryAx` field, and an entirely absent report as **failures, never zero
  violations**. It is **selected and executable**: its exact invocation is
  `scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_axiom_summary.py`, and
  `test_axiom_summary.py` is added to the existing full `test` selection (`justfile:111-113`), so the
  control cannot exist as a file that never runs. No new public recipe and no second test framework.

  **Independent count, scoped per environment.** Full regenerated-reference-graph equality is required
  **only for the full-production summary**, because `scripts/reference_graph.lean` imports
  `LeanCategories.All` and therefore cannot see the unimported fixtures. Every minimal-closure runner
  carries either an independent count artifact generated **in that same import environment** or an
  exact expected count derived from its named fixture declarations (`RunnerEmpty`: the two
  `ContentClean` theorems; `RunnerProper`: `propextOnly`; `RunnerReject`: the enumerated fixture
  constants). The terminology is the defined one throughout: **observed axiom set** over the **count
  population**: the summary reports a set of axiom names, never a per-declaration multiplicity, and
  never an unqualified "audited population".
  **Both** the audit's count and the independent count MUST enumerate exactly the count population;
  the independent count **for the full-production summary alone** is the reference graph regenerated at
  the candidate revision — and agreement between two prefix counters does not validate either. For a
  minimal-closure runner the oracle is its own same-environment count artifact or the exact expected
  count from the table above; the production-wide graph cannot see those fixtures at all and MUST NOT
  be offered as their oracle. The acceptance evidence MUST quote the count
  the artifact emits together with the emitting revision and toolchain. A figure no emitted artifact
  supports MUST be replaced by that artifact's value or removed, and the Mathlib lint-audit count
  MUST be attributed to the lint audit, not to the axiom audit. Correcting or deleting an
  unsupported figure does not by itself satisfy this requirement; the emitted summary over the named
  population is the obligation.
- **FR-053s (import analysis and deliberate decisions)**: Import analysis MUST be exercised only on
  freshly built artifacts of the selected target **and all transitive imports**, so the
  out-of-date-olean refusal cannot stand in for a result, and it MUST be followed by an explicit
  recorded decision for **every** suggestion returned across that dependency closure, not merely the
  direct imports, conditional on the actual results: when a genuine missing direct import is
  identified it is added as an import-only
  edit and checked by that module's focused consumer with affected-rebuild evidence, and when a
  deliberate public import or deliberate side-effect import is identified it is recorded with its
  reason and preserved — the invalidation-reduction objective never licenses deleting deliberate
  public imports or side-effect imports with notation, attribute, instance, registration or
  **metaprogram effects**. **A fully adjudicated no-addition result MUST be accepted**: if the real
  dependency analysis returns no suggestions, or only imports already known to be deliberate, the task
  records the exact target, the invoked command and the output (including an empty set) and passes;
  an artificial defect MUST NOT be introduced to produce a positive edit, and adding imports merely to
  turn the diagnostic green is not a decision. Any incomplete direct-import set left unrepaired MUST be
  recorded as an open obligation with its evidence, not silently abandoned. The same evidence MUST
  include an explicit compilation-boundary decision: stable interfaces below frequently edited
  consumers, production separated from test/profiling imports, and module boundaries selected by
  mathematical ownership and actual dependency structure. A documented no-refactor decision is
  accepted when that structure supports it; performance-only module splitting is forbidden. No
  outcome permits blanket retention of genuinely unused imports. Broad `lake shake` runs and
  automatic or mechanical import rewriting remain forbidden in the hot loop.
- **FR-053t (admission budget cap and refusal)**: Every admitted Lean producer MUST run under the
  existing single machine-wide slot with its budget measured from entry to completion, covering
  admission wait and producer completion. The **ordinary caller maximum is 600,000 ms**; a request
  above it MUST be **refused before the producer starts**, with a distinct non-zero policy status
  and the refusal recorded. Expiry within a longer allowance is not refusal and MUST NOT satisfy
  this requirement. Only an explicitly declared **delivery/CI boundary** may request a larger
  budget, and that exception MUST be the only one. The cap, the refusal status and the exception
  MUST be stated where the caller reads them, so a one-hour ordinary allowance cannot be presented
  as compliant. **The ordinary maximum is a policy constant, not a configuration**: raising it for an
  ordinary caller through `LEAN_ADMISSION_MAX_BUDGET_MS` or any other configuration MUST be
  **rejected or clamped to 600,000 ms before the producer starts**, and a regression in
  `tests/test_lean_admission.py` MUST exercise `LEAN_ADMISSION_MAX_BUDGET_MS=3600000` together with
  `LEAN_ADMISSION_BUDGET=1h` **and the boundary cleared or explicitly `ordinary`** — the full-gate
  justfile exports `LEAN_ADMISSION_BOUNDARY=delivery`, so a test inheriting it would be exempt — and
  observe the policy refusal status with no producer execution, while a separate **delivery positive
  control** keeps the explicit larger allowance working.
- **FR-053u (justfile documentation, alias privacy and ownership)**: The private default listing
  MUST carry a `[doc("…")]` describing its ownership and caller, exactly as each public selector
  does. Every alias of a private recipe MUST itself be private, so no alias can expose a
  non-focused recipe. `README.md` MUST state the ownership of the build, test and shared-QC logic —
  which caller owns each tier and which recipe delegates to the shared profile. These additions
  MUST NOT expose any non-focused recipe: `just --list` still shows exactly the documented focused
  selectors.

Issue #248 explicitly does not introduce latency targets, paired timing experiments,
statistical reporting, profiling campaigns or performance acceptance gates. Any figures recorded
for the demonstrated edits are observations used to diagnose a concrete obstruction, never
thresholds; acceptance is the real workload, the unchanged consumer and the complete recorded
interval.

### Coverage decisions for this revision (speckit-clarify taxonomy, no questions)

- **Functional scope and personas**: the author of mathematics and the reviewer of the feedback
  loop; no separate end-user screen exists. Out of scope: cold provisioning, extra hardware,
  broad CI/publication as the inner loop, a second compiler server, and leaf-owned mathematics.
- **Domain and state**: Lean document versions, workspace roots, imported artifact identity,
  handles, checkpoints, diagnostics and verification states are the entities. Identity is the
  current document version plus workspace root; continuation handles are conditional, unneeded
  handles are released with `lean-beam release`, and handles are discarded and reacquired after an
  edit, `update`, `sync`, close or restart rather than reused. State transitions are the ordered
  sequence in FR-053a; a checkpoint warning is not a proof state.
- **Interaction**: the interface is a CLI/MCP tool surface, not a graphical screen. Its elements
  are the object list, diagnostics, goals, speculative handles and status fields; they are
  arranged as one versioned result per request and have success, semantic-failure, partial,
  transport-failure and blocked states.
- **Quality attributes**: performance observations are recorded under FR-053g; reliability is the
  current-version and settlement rules of FR-053b/FR-053c; observability is the durable log and timing record; no
  new security, privacy, compliance, scale or rate-limit requirement is stated by the request.
- **Integration and failure handling**: the pinned toolchain, the shared artifact store, the
  ordinary Lake build and the compatible consumer workspace are the integrations. Negative
  scenarios are failing proof states, stale versions, unchanged imports after a dependency edit,
  racing external builds and killed workers; each is reported at its own class, not retried as
  mathematics.
- **Constraints and terminology**: one Lean process under the existing lock until bounded
  concurrency is measured, development-only Beam, one-way evidence firewall. "Checkpoint"
  means a server-accepted development environment, "verification" means an ordinary batch and
  formal audit, and "probe" means a non-mutating elaboration.
- **Completion signals and placeholders**: each acceptance item of issue #248 names its real
  module, command, evidence and unchanged consumer; the proposed targets above are labelled
  defaults, not findings of work done.

## Assumptions

- The consumer reads lean-categories at a pinned revision. A declaration on `main` reaches the
  kernel when the kernel pins a revision that contains it; the pin and the toolchain port belong
  to kernel issue #90.
- `main` at `443fba9` is the base. Open pull requests #77, #79, #81 and #111 touch rows of
  FR-012, FR-014 and FR-005. A task extends the row as it is on `main`; a merged pull request
  changes that row, not the requirement.
- The present Lean toolchain (`lean-toolchain`) and Mathlib `master` of `lakefile.toml` are the
  build environment.
