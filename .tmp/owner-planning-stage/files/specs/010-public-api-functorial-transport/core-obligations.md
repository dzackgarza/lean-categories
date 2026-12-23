# Fixed statements for the initial and extension publications

This is the finite list of mathematical fields required by feature010 T001–T012.
The names in tasks.md denote the conjunctions below, not implementer-selected
assertion groups. At the mathematical statement stage, each conjunction is
materialized at the stated dependent types and independently accepted before
proof allocation. An empty compiling file, a theorem of `True`, or checking only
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
  Conversely supplied `f,d` with these two equations construct that actual
  isomorphism. `Core(FinSet)` identities and composition use these actual maps.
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
   Require two distinct positive publications: a checked whole-lawful-Functor
   prerequisite slot addressed exactly as `.method meth.cardinality`, and a
   separate slot addressed exactly as `.functor fun.sets.cardinality`. Each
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

## T009, T010 and T013 — the actual new source publication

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
fixed conjunction. T013 observes the baseline consumer with this source absent,
then this actual source addition, diagnostics/proof edit and refreshed current
consumer. The original frozen baseline remains intact for T169. The formal
edit/refresh budget and the later initialized warm-cell budget are separate.

For T010 publish the new `Arrow(FinPointed)` source and the functor
`D : Arrow(FinPointed) ⥤ Arrow(FinPointed)` with
`D.obj(a:A⟶B) := Arrow.mk(δ_A : A⟶Ppt(A,A))`. For a square
`(u:A⟶A′,v:B⟶B′)`, require
`D.map(u,v) := (u, Ppt.map(u,u))`; its square equation is exactly
`Ppt.map(u,u)∘δ_A=δ_A′∘u`. Require `D.map id=id` and
`D.map(g∘f)=D.map g∘D.map f` at these exact dependent endpoints. The
initial generic Arrow accessors supply all four object/component parameters. Also publish the component of
`arrowIdentityComparison` at this source as the actual identity square
`(id_A,id_B)`, with both inverse equations and naturality in every square.
`arrowPointedCompositeLaws` requires these actions, equations and full-family
checked bodies. It introduces no new primitive or special native Arrow solver.

## T011 and T012 — concrete publication checks

T011 publishes exactly the typed initial interfaces above through existing
registry entries and `normalized_computation_derivation`; T012 adds only the
separate T009/T010 publication and checks. At each release, the fresh
`Integration/RegistryConsumer` import at the actual compiler/source tuple must:
resolve every enumerated exact reference; instantiate every declared parameter
at its true type; consume all fixed statement fields; read the actual checked
`template`, `plan`, `familyType` and correctness; and verify the whole-family
correctness equality. It must preserve ordered slots and any remaining exact
registered public computational heads for the generic closure audit. Alternative
derivations have finite grounded prerequisite trees; no new execution language
or hand-maintained signature/body registry is allowed.

The release checks require all preceding fixed members, not a declaration-name
census. T011 excludes the extension declarations from baseline exposure. T012
preserves the initial primitive interface and releases the independently supplied
extensions for the unchanged-baseline trial. No theorem here asserts that a
future mathematical implementation has already been delivered.

## Formal semantic producer and independent post-freeze extension obligations
The fixed T001–T012 propositions above remain in force. In T001–T008/T011, the mathematical producer must expose the actual dependent mathematical context and question types, admission predicates and selected data, primitive realization relations between the typed mathematical values and their admissible computational realizations, and the result and continuation obligations of every public call. State the relation for choices rather than claiming all correct choices equal; preserve any required comparison/inverse/coherence. Supply checked whole-family body equality, exact selected public addresses and the substitution/transport laws at their true hypotheses. This is the semantic premise for the CAS owner's proof about its implemented evaluator, not a new runtime or a substitute for that proof.

For each independent case chosen only after the applicable final freeze, T012 adds the following obligation schema (the actual mathematical choice instantiates it and is not fixed here):
- Given the independently chosen new derived operation on a previously admitted finite source, declare its exact dependent domain and codomain, its mathematical value/selected-result relation and maps; construct a checked public-call body using only existing frozen primitive operations and prove the whole-family equality (or stated comparison at the actual mathematical types), applicable laws, substitution and continuation obligations.
- Given the independently chosen new finite source category, declare its objects, morphisms, identities, composition and laws, its actual public constructor and selected data, and its structural functor to the existing operation's source. Publish object and morphism actions, identity and composition proofs, exact public-call bodies, whole-source admission and the acquired operation's composite semantics and continuation laws. No new primitive is required.
- Both releases contain all actual checked declarations and proof evidence, not only names, examples or tests. The independent trial author chooses and assesses the end-to-end public requirements at the CAS parent; the formal author receives the chosen mathematical requirement and allowed sources, without hidden expected results or native/consumer implementation. The CAS parent proves semantic safety and conditional correctness of the actual evaluator, and separately executes and judges the trials. These general theorems are not implied by the fixed cases or the two experiments. New choices are required after a corrected freeze for any affected experiment.

The fixed T012 release precedes CAS T169/T170 and is independently receivable; the additional T012 stage follows the final candidate freeze and precedes final CAS T172 acceptance. A task is not allowed to wait on its own consumer's completion.
