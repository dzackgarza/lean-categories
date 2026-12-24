# Fixed statements for the initial and extension publications

This is the finite list of mathematical fields required by the tasks T001–T013,
T024 and T025 of feature 010. The names in tasks.md denote the conjunctions
below, not implementer-selected assertion groups. At the mathematical statement
stage of a task, its conjunction is written at the stated dependent types, and a
review by a separate agent accepts the statement before its proof starts. An empty compiling file, a theorem of `True`, or checking only
that a declaration exists cannot inhabit these statements.

Use the actual Mathlib/Catalogue categories at the source pin in research.md.
All categories and functors below have the universes of their existing owners;
a finite restriction changes the object predicate, not the universe or the
underlying general definition. Composition is written `g ∘ f`. Every displayed
formula is universally quantified over its typed free variables. Publicly
selected cones, cocones and isomorphisms are parameters; equality of two
presentations is never inferred from equal cardinality.

## T001 — finite inputs, exact object references and generic arrows

Let `FinSet` be `FintypeCat`, `Set` the existing Type-category realization, and
`Ufin : FinSet ⥤ Set` its actual forgetful functor. Require the following complete
fields.

- For `X Y Z : FinSet`, `f : X ⟶ Y`, `g : Y ⟶ Z`, and `x : Ufin.obj X`,
  `app f x = Ufin.map f x`, `app (𝟙 X) x = x`, and
  `app (g ∘ f) x = app g (app f x)`. For `f g : X ⟶ Y`,
  `f = g ↔ ∀ x, app f x = app g x`. Public source and target accessors return
  exactly `X` and `Y`; the object has its actual finite structure.
- Public `0` and `1` are the selected empty and singleton finite sets. Require
  `¬ Nonempty (Ufin.obj 0)` and the unique element `unitElt : Ufin.obj 1` with
  `∀ x : Ufin.obj 1, x = unitElt`. The accepted global point is
  `star : 1 ⟶ 1 := 𝟙 1`; its application at unitElt is unitElt. Terminal maps
  have this value. Keep elements and global arrows at their distinct types.
- For `e : X ≅ Y`, public `forward e : X ⟶ Y` and
  `inverse e : Y ⟶ X` are `e.hom` and `e.inv`, with
  `inverse e ∘ forward e = 𝟙 X` and `forward e ∘ inverse e = 𝟙 Y`.
  T025 has the converse, the isomorphism made from two given maps.
  `Core(FinSet)` identities and composition use these actual maps.
- `card : Core(FinSet) ⥤ Discrete Cardinal` has
  `card.obj X = ⟨Cardinal.mk (Ufin.obj X)⟩`; its map on a selected isomorphism
  is the equality arrow induced by that isomorphism. Require its identity and
  composition laws and `Cardinal.mk (Fin n) = n`. The finite observation has
  type `{κ : Cardinal // κ < Cardinal.aleph0} → ℕ` and is inverse to natural
  cardinal inclusion; it is not a function on arbitrary infinite cardinals.
- For every `C : Type u` with `[Category.{v} C]`, the public Arrow constructor has objects
  `a = (X,Y,f:X⟶Y)` and maps `(u:X⟶X',v:Y⟶Y')` with
  `v ∘ f = f' ∘ u`. `dom`, `cod` and the defining-map accessor return exactly
  `X,Y,f`; a square's two component accessors return `u,v`. Identity is
  `(𝟙 X,𝟙 Y)`, composition is `(u'∘u,v'∘v)`, and both projections are functors.
  Require extensional equality of squares from equality of their two components.
  This is the generic existing Arrow API, not the later FinPointed-specific
  publication.
- The added `ComputationRef.object id` resolves through the existing `ObjectEntry`
  to its full dependent family type, with all universe parameters rigid.
  The existing derivation validator accepts exactly addressed, whole-family
  object plans whose correctness proves equality to that declared family.
  Fixed negative probes: unknown object ID; wrong reference tag; target at the
  wrong dependent endpoint; a selected-object or universe specialization of a
  genuinely general family; omitted required slot; wrong slot family; unused
  or proof-only slot. Preserve all existing probe acceptance and rejection.

`publicFiniteInputs` is the conjunction of these fields. It includes the
empty-domain and two unequal finite maps as separating controls, in addition to
the general propositions. The source is `PublicTransport.lean`; the fixed check
is `PublicTransportChecks.publicFiniteInputs` at the module path in tasks.md.

## T002 — selected coproducts

For all `X,Y : FinSet`, publish one parameterized choice `S(X,Y)` with
`iL : X ⟶ S(X,Y)` and `iR : Y ⟶ S(X,Y)`. For all
`f:X⟶Z`, `g:Y⟶Z`, publish `[f,g]:S(X,Y)⟶Z` such that

\[
[f,g]i_L=f,\qquad [f,g]i_R=g,\qquad
(hi_L=f\land hi_R=g)\Longrightarrow h=[f,g].
\]

Require the same statements for empty summands. Define, at these exact choices,
`S.map(f:X⟶X',g:Y⟶Y') := [iL'∘f,iR'∘g]`. Require
`S.map(id,id)=id`, preservation of componentwise composition, and both injection
squares. Its checked derivation has exactly that public body; no atomic `S.map`
primitive is introduced. `chosenCoproductLaws` contains all these fields and the
finiteness of the selected object.

## T003 — finite pointed construction

Use the finite restriction of the existing `Pointed` category. The public
global-element equivalence `(1 ⟶ X) ≃ Ufin.obj X` sends h to
`app h unitElt` and sends a to the constant arrow `fun _ => a`; both inverse
equations are required, natural in every f:X⟶Y. Mathlib Pointed and
Elements(Id_Set) use the resulting element; they are not definitionally given a
global arrow in place of that element. For
`X : FinSet`, `x:1⟶X`, `pointed(X,x)` has public underlying object `X` and point
`x`. A pointed arrow from `(X,x)` to `(Y,y)` is exactly
`{f : X ⟶ Y // f ∘ x = y}`. Its underlying map is `f`, its identity is the
underlying identity, and its composite is underlying composition. Require these
projection equations, identity/composition, and the exclusion of a supplied map
with `f ∘ x ≠ y`. Publish the actual equivalence with the finite restriction of
`Elements(Id_Set)`: object `(X,app x unitElt)`, map given by f and its evaluation of
`f∘x=y`, inverse functor obtained from the constant-global-arrow direction, and both unit/counit isomorphisms with their components and
naturality. `pointedConstructors` requires these complete dependent fields.

The element-taking presentation used by the CAS notation is the checked
composition `Pointed.make(X,a) := pointed(X,constArrow(a))` through that public
equivalence. It has the same canonical constructor identity after elaboration;
there is no second constructor ID or primitive conversion. Its underlying
element is exactly `a`, and the inverse and naturality equations above are part
of the initial publication consumed by the contract and native bindings.

## T004 and T005 — free pointing, forgetting and their composite

Set `F.obj X := pointed(S(X,1),iR∘star)=pointed(S(X,1),iR)` and
`F.map f := pointedMap(S.map(f,id_1), rightInjectionEquation)`.
`freePointingLaws` requires these object and map equations, `F.map id=id`,
`F.map(g∘f)=F.map g∘F.map f`, and an actual natural isomorphism to the finite
restriction of Mathlib `typeToPointed`. Its underlying chosen isomorphism
`S(X,1) ≅ Option X` sends `iL(x)` to `some x` and `app iR unitElt` to `none`; both inverse
equations and naturality in every `f` are required. The empty object and a
noninjective finite map are mandatory controls. The target family of the checked
body is this selected `F`, not a different coproduct model asserted equal to it.

`U.obj(X,x):=X`, `U.map f:=f.underlying`. `forgettingCompositeLaws` requires the
projection equations, both functor laws, and the exact object/map equations
`(F ⋙ U).obj X=S(X,1)` and `(F ⋙ U).map f=S.map(f,id_1)`.
It quantifies over every finite pointed object, including one not produced by F.
It makes no assertion `F ⋙ U = Id`.

## T006 — selected products and pointed products

For all `X,Y : FinSet`, publish `P(X,Y)` with `p₁:P(X,Y)⟶X`,
`p₂:P(X,Y)⟶Y`. For `f:Z⟶X`, `g:Z⟶Y`, publish
`⟨f,g⟩:Z⟶P(X,Y)` with `p₁∘⟨f,g⟩=f`, `p₂∘⟨f,g⟩=g`, and
`(p₁∘h=f ∧ p₂∘h=g) → h=⟨f,g⟩`.
Set `P.map(f,g)=⟨f∘p₁,g∘p₂⟩` at the selected source/target parameters;
require identity, composition and both projection squares.
For pointed `A=(X,x), B=(Y,y)`, write `Ppt(A,B)` for their pointed product
`(P(X,Y),⟨x,y⟩)`; P remains the FinSet product. Its underlying projections
and pairing are those of P, with their point-preservation evidence. Require pointed projections, the unique pointed pairing of
all pointed maps into A and B, componentwise map action and functor laws.
`chosenProductLaws` contains this conjunction, the chosen-model comparison to
the existing product, and the full-family checked bodies of `P.map` and the
pointed constructor/action. Equal underlying sets with different selected
points remain distinct inputs.

## T007 — all parallel routes and the separating obstruction

Fix `K=S(1,1)`, its two points `k₀=iL : 1⟶K`, `k₁=iR : 1⟶K`, and
`C=(K ↓ FinSet)`. An object is `q:K⟶X`; an arrow from q to q' is
`u:X⟶X'` with `u∘q=q'`. Publish their public defining arrows/endpoints/triangle
components and composition. Define
`H(q)=X`, `H(u)=u`, `Eᵢ(q)=(X,q∘kᵢ)`, `Eᵢ(u)=pointedMap(u,triangle)`.
Require all three functors' identity/composition laws.

The structural graph is exactly `{H,E₀,E₁,U}` and identities. Its full set-level
first-binding family is `H,E₀⋙U,E₁⋙U`. The three pairwise comparison natural
isomorphisms have identity underlying components, both inverse equations,
naturality, reflexivity and transitive coherence. Publish each required
component as an exact ordinary morphism family with its checked identity body.
No constructor-path component descriptor is executable.

The obstruction is the quantified statement `¬ Nonempty (E₀ ≅ E₁)`.
Its fixed finite witness uses `X=S(K,1)`, `q=iL`, `z=iR : 1⟶X`, and the endomorphism
`e=[q,q∘k₀] : X⟶X`, which satisfies `e∘q=q`.
A proposed natural isomorphism component at `q=id_K` must send `k₀` to `k₁`;
its underlying bijection on K swaps the two points. Naturality along
`q:(id_K)→(q:K→X)` forces the component at q to swap `q(k₀),q(k₁)`, and
bijectivity forces it to fix z. Naturality with e then gives the contradictory
values `q(k₀)=q(k₁)` at z. Disjointness of the coproduct injections proves the
inequality. This proves the full natural-isomorphism obstruction, not only the
failure of the identity map to preserve the point.

`parallelRouteComparisons` is exactly this interface, comparison and obstruction
conjunction. First binding stops at the first explicit operation on each path;
incompatible arity excludes that binding without searching beyond it. These
mathematical binding/telescope facts do not depend on native availability.

## T008 — unavailable domains and exact operation identity

`domainAndIdentityControls` requires:

1. `¬ Nonempty (∀ X : FinSet, 1 ⟶ X)`, by its value at the empty finite set.
   Thus the point input of a pointed constructor cannot be supplied uniformly
   by the bare FinSet source. On a category whose public object includes a
   selected point the actual point projection has the stated type.
2. For dependent constructor inputs, actual domain/codomain equality is a
   premise; an equal-cardinality but differently selected endpoint does not
   provide it. Selected comparison isomorphisms supply explicit transport at
   their true types where declared.
3. The existing distinct references `meth.cardinality` and
   `fun.sets.cardinality` have their actual published identities even though
   both resolve to `CasCatalogue.Foundation.Cardinality.setsCardinality`.
   Require two distinct accepted bodies: the published one, with a checked
   whole-lawful-Functor prerequisite slot addressed exactly as
   `.method meth.cardinality`, and the same plan with a slot addressed exactly as
   `.functor fun.sets.cardinality`, which a probe validates without publishing it. Each
   remains its declared tagged address through template application and later
   alias additions; neither is substituted for the other. The method-addressed
   control required by the accepted design is mandatory. An unaddressed shared
   head cannot be resolved from Name/type/current uniqueness/provider order and
   is rejected by the common consumer before native invocation. No new alias
   registry is introduced.
4. Existing whole-family admission rejects a selected object substituted for a
   general family and retains exact universe/endpoint parameters. The common
   consumer additionally rejects an unregistered computational helper/accessor,
   absent source API, unsupported Expr form or ungrounded derivation cycle;
   the actual kernel controls are owned by cas-dsl T161/T163, not a prerequisite
   on their later runtime execution before T011 publication.

## T009, T010, T608 and T013: the actual new source publication

After the T168 working baseline is recorded, independently publish the new
`CasCatalogue.Foundation.PublicTransportExtensions.diagonal` at
`LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean`.
Here `Ppt` is the pointed-product bifunctor just fixed in T006, and `p₁,p₂`
are its pointed projections:

\[
\delta_X=\langle 1_X,1_X\rangle:X\longrightarrow Ppt(X,X),\qquad
p_1\delta_X=p_2\delta_X=1_X,\qquad
Ppt.map(f,f)\delta_X=\delta_Y f.
\]

These equations quantify over every finite pointed X and every pointed map f.
The body uses only initial public identity and pairing. `diagonalLaws` is this
fixed conjunction.

T013 adds one law to the published source, for every finite pointed X, by a
proof from the public laws of projections and pairing only:

\[
\langle p_2,p_1\rangle\circ\delta_X=\delta_X:X\longrightarrow Ppt(X,X).
\]

In Lean it is
`diagonal_swap : diagonal P ≫ pointedPair (pointedSnd P P) (pointedFst P P) = diagonal P`.
T013 measures how long this edit takes until the importing file is checked
again. The baseline that cas-dsl T169 freezes does not contain this law. The
time of a formal edit and the time of a warm notebook cell are two measurements.

T010 publishes the new `Arrow(FinPointed)` source with its two constructors, the five
operations that return a part, and the domain and codomain functors. T608 publishes the functor
`D : Arrow(FinPointed) ⥤ Arrow(FinPointed)` with
`D.obj(a:A⟶B) := Arrow.mk(δ_A : A⟶Ppt(A,A))`. For a square
`(u:A⟶A′,v:B⟶B′)`, require
`D.map(u,v) := (u, Ppt.map(u,u))`; its square equation is exactly
`Ppt.map(u,u)∘δ_A=δ_A′∘u`. Require `D.map id=id` and
`D.map(g∘f)=D.map g∘D.map f` at these exact dependent endpoints. T010
publishes the source, the target, the defining map and the two components at this category, because the rows
of T001 for the general definitions exist at sets only. Their bodies are the fields of the structure of an
arrow and of a square, and those of the two constructors are its constructors. T608 also publishes the component of
`arrowIdentityComparison` at this source as the actual identity square
`(id_A,id_B)`, with both inverse equations and naturality in every square.
`arrowPointedCompositeLaws` requires these actions, equations and full-family
checked bodies. It introduces no new primitive and no special native Arrow solver: a consumer keeps the parts of an arrow and of a
square, and every computation is one of pointed maps.

## T024 — names of functors

- Every nonempty name of a functor row differs from the name of every other
  functor row and from every nonempty name of a category row. A row that breaks
  this is refused with `functor name {name} is used by {id₁} and {id₂}` or
  `functor name {name} is the name of the category {id}`.
- Names of objects and morphisms are unique within a category. Under one
  category, a name denotes at most one row of each of these two kinds; the same
  name may denote rows of two categories, for example a refinement in a
  subcategory.
- The names of section 9 of interface.md belong to the rows listed there.
- The snapshot has exactly one row for each registry row, with its kind, stable
  identifier, name, declarations and their types.

## T025 — isomorphisms of sets given by two maps

For sets `A B C`, maps `f:A→B`, `g:B→A` with `g∘f=1` and `f∘g=1`, and maps
`f′:B→C`, `g′:C→B` with the same two equations, `coreMk A B f g` is a morphism
`A ⟶ B` of `Core(Set)`. `coreMaps` is the conjunction of

- the forward and backward map of `coreMk A B f g` are `f` and `g`; every
  morphism of the core is `coreMk` of its two maps; two morphisms with the same
  forward map are equal;
- the composite of `coreMk f g` and `coreMk f′ g′` has the maps `f′∘f` and
  `g∘g′`, and the inverse of `coreMk f g` is `coreMk g f`;
- isomorphic sets have the same cardinal, and `setsCardinality` maps a morphism
  of the core to the identity along this equality;
- the exchange of 0 and 1 on `Fin 2` is a morphism of the core different from
  the identity, and its image under `finiteCardinality` is an identity;
- the constant map `Fin 2 → Fin 2` with value 0 is not the forward map of any
  morphism of the core, and the map `Fin 0 → Fin 1` is a map between sets of
  different cardinals, so cardinality is a functor on the core only.

The general statements are on `Set`; those on finite sets are their restrictions
to the full subcategory.

## T011, T021, T022 and T012 — concrete publication checks

T011 publishes exactly the typed initial interfaces above through existing
registry entries and `normalized_computation_derivation`. T021 publishes the
extension of T009, which cas-dsl T169 reads, and T022 the extension of T010 and T608,
which lean-cas-dsl-leaf-contracts 002 T031 reads. T012 fixes one revision that
contains both; cas-dsl T182 and lean-cas-dsl-leaf-contracts 002 T032 read it. A
package can pin a pushed revision only. T011 therefore makes the following check for
the initial interface, and T605 makes it for both extensions at the revision of T012;
T021, T022 and T012 have no check of their own from outside. The fresh
`Integration/RegistryConsumer` import at the actual compiler/source tuple must:
resolve every enumerated exact reference; instantiate every declared parameter
at its true type; consume all fixed statement fields; read the actual checked
`template`, `plan`, `familyType` and correctness; and verify the whole-family
correctness equality. It must preserve ordered slots and any remaining exact
registered public computational heads for the generic closure audit. Alternative
derivations have finite grounded prerequisite trees; no new execution language
or hand-maintained signature/body registry is allowed.

The release checks require all preceding fixed members, not a declaration-name
census. The revision of T011 does not contain the extensions. T021, T022 and T012
leave every row of the initial interface unchanged, so that the extensions are
tried against an unchanged baseline. No theorem here asserts that a
future mathematical implementation has already been delivered.
