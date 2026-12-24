# Obligations, regions, extensions and route answers

This document is the rule for authors of formal declarations. It says which registry rows accompany an operation, what each row means, and which declarations must exist in Lean before a row is accepted. It is the only normative text on these rows. The language in which an implementation states what it covers is defined in [claims.md](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/main/docs/claims.md) of the contract repository, and the computation of what is left over in [residual.md](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/architecture/residual.md) of cas-dsl.

Contents: [1 Purpose](#1-purpose) · [2 The obligation row](#2-the-obligation-row) · [3 The five kinds](#3-the-five-kinds) · [4 The class of arrows](#4-the-class-of-arrows) · [5 Laws and the example](#5-laws-and-the-example) · [6 Regions](#6-regions) · [7 Objects given by a constructor](#7-objects-given-by-a-constructor) · [8 Regions along functors](#8-regions-along-functors) · [9 Extension from a region](#9-extension-from-a-region) · [10 A complete example](#10-a-complete-example) · [11 Two routes with the same ends](#11-two-routes-with-the-same-ends) · [12 Checks and commands](#12-checks-and-commands)

## 1. Purpose

An **obligation** is one operation of the [interface catalogue](../012-category-interfaces/README.md), stated on the category on which it is defined, together with its laws and the form of the data that enter and leave a computation. Its identifier is that of the catalogue item, for example `046.nth`.

Four statements hold for every obligation.

1. It is a functor, a natural transformation, or one of the three forms of section 3 that reduce to these. A family of values without a statement about maps is not an obligation.
2. Its source is the full category of the catalogue item. If only a part of it can be computed today, the source does not change. The part is a subcategory that this repository has registered, a region (section 6), and the implementation names it.
3. It is a definition of lean-categories or Mathlib. The row contains names of declarations and no new mathematics.
4. It contains nothing about an engine, a program or a wire encoding other than the kinds of the values.

## 2. The obligation row

The types are in `LeanCategories/Catalogue/Registry/Obligation.lean`, namespace `CasCatalogue`. A row is added by `normalized_registry .obligation { … }` in the semantics file of its source category below `LeanCategories/Catalogue/Semantics/`.

```lean
inductive ObligationKind
  | functor | transformation | lift | decision | construction

inductive ArrowClass
  | all                        -- every morphism of the source
  | isos                       -- isomorphisms of the source; the declaration is defined on its core
  | named (id : ArrowClassId)  -- a registered class of maps, section 4; the declaration is defined on
                               -- the subcategory with all objects and these maps

inductive ObligationDeclaration
  | functor (id : FunctorId)
  | cell (id : NaturalTransformationId) (inverse : Bool := false)
  | property (id : ClassifierId)
  | families (names : Array Lean.Name)

inductive ValueForm
  | object | map | element | position | natural | cardinal | truth
  | tuple (parts : List ValueForm)

structure WireForm where
  call   : ComputationRef          -- the public operation that a request names
  inputs : Array ValueForm
  output : ValueForm

structure LawRef where
  id          : String             -- "<obligation>/<word>"
  declaration : Lean.Name          -- the theorem
  schema      : String             -- the law as a statement of the language, with metavariables ?X, ?k, …
  domain      : String := ""       -- the condition on the metavariables

structure ObligationEntry where
  id               : ObligationId
  statement        : String        -- the sentence of the catalogue item, in words and usual notation
  kind             : ObligationKind
  source           : CategoryExpr
  arrows           : ArrowClass := .all
  target           : CategoryExpr
  declaration      : ObligationDeclaration
  onObjects        : Array WireForm
  onArrows         : Array WireForm := #[]
  laws             : Array LawRef
  exampleStatement : String
  itemPart         : Option String := none
```

| Field | What to write |
| --- | --- |
| `statement` | the text of the line `statement` of the catalogue item, letter for letter. Readers who do not know Lean see this sentence first and the name of the declaration last. If it cannot be understood without the Lean definition, the catalogue item is corrected |
| `source`, `target`, `host` | the field `expression` of the row of the category, letter for letter. For most categories of version 1 this is `.atom ⟨"cat.…"⟩`. The categories built from others have other expressions: the maps of sets `cat.arrows_sets` are `.construct ⟨"ctor.arrow"⟩ #[.category Foundation.Sets]`, `cat.core_sets` and `cat.pointed_sets` are built by `ctor.core` and `ctor.elements`, `cat.finite_sets`, `cat.enumerated_sets`, `cat.semigroups` and `cat.magmas` are `.classifierTotal` of their classifier, `cat.modules_total` is `.familyTotal ⟨"fam.modules"⟩`, and `cat.modules_r` and `cat.associative_algebras` are `.familyApp` of their families at the variable `R`. An atom written in place of such an expression names no registered category. The source of an obligation is the category of the catalogue item, never a refinement of it by a classifier. For a `decision` the field `target` is `cat.sets`, whose object of truth values is meant, and for a `construction` the field `source` repeats the target |
| `declaration` | the registered functor, cell or classifier. The registry has already checked its type when it was registered, so the ends of the obligation are compared with the ends of that row. A functor or cell without a row gets one first, also if it is used by one obligation only |
| `onObjects` | one entry for each public call that computes a value at an object: for a product the object, the two projections and the pairing |
| `onArrows` | the calls that compute the action on a map. Empty for a transformation, which has no action of its own, and for a functor whose action on maps is a composite of the calls of `onObjects`, as `g × h = ⟨g ∘ π₁, h ∘ π₂⟩` for the product |
| `itemPart` | present if the row states less than the catalogue item, with the part in words, for example `two factors` for a product that the item states for every family |

A **derived** obligation is a composite of others. It has a registered derivation (`ComputationDerivationEntry`), and `onObjects` and `onArrows` are empty. It cannot be claimed. A report shows its coverage through the obligations from which it is composed. Register it when a statement of the language names the operation and the operation is an item of the catalogue; do not register it only to name a composite. A functor that a statement names and that is no item, such as `ArrowDiagonal()` or `SelectPoint(0)`, is a composite of operations with rows. It has a functor row with a published body and no obligation row.

The two lists are also empty for a `construction` whose object is only written into a request, such as `RankedProduct(E, n)`. Nothing is computed when the expression is formed. What is computed are the operations on the object, and the row gives the constructor its laws.

## 3. The five kinds

`C` is the source and `D` the target.

| Kind | Mathematical statement | Declaration | Example |
| --- | --- | --- | --- |
| `functor` | a functor `C ⥤ D`, or a functor on the subcategory of `C` with all objects and the maps of `arrows`; for `isos` this is `Core C` | `.functor id` | `046.initial-segment`: for fixed `m`, the first `m` elements of an enumerated set |
| `transformation` | a natural transformation `L ⟶ R` of functors `C ⥤ D`; one component for each object | `.cell id` | `046.nth`; `010.op`, the operation `U × U ⟶ U` on magmas |
| `lift` | the unique map that a universal property gives, as a functor from the category of cones (or cocones) to the arrows of `D` | `.functor id` | the map into a pullback given by a commuting square |
| `decision` | a property of the objects of `C` that is invariant under isomorphism, that is a functor from the core of `C` to the discrete category of truth values | `.property id` | `001.equal-maps` on pairs of parallel maps |
| `construction` | a family of objects (or maps) of `D` indexed by data that form a set, that is a functor from a discrete category to `D` | `.families names` | `001.finite-set`: `n ↦ [n]`; a map given by its graph |

Remarks.

- The structure maps of a universal object belong to the obligation of the object. The value of `001.product` consists of the set, the two projections and the pairing map of a given pair of maps, and the four calls are listed in `onObjects`. The kind `lift` is for a map whose object is not computed by the same row.
- An equality test on elements or maps is a `decision` on pairs, and an inequality is the same decision. A property that is not invariant under isomorphism is not a decision about objects; it is a function of the presentation, and then the category of presentations is the source.
- For a `construction` the data have no maps between them, so nothing is said about maps. If the data form a category and the family extends to it, use `functor`. The regions of a `construction` are the regions of the target `D`: an implementation can build the objects of a region.

## 4. The class of arrows

### 4.1 Which maps an operation is about

Before a row is written, answer the question: for which maps of the full category is the statement true? The answer is one of four.

1. **All maps.** `arrows := .all`.
2. **Isomorphisms only.** `arrows := .isos`, and the declaration has the source `Core C`. Example: cardinality. A map `X → Y` gives no map between `|X|` and `|Y|` in the discrete category of cardinals; a bijection gives the equality. The other maps are outside the statement. The row makes no claim about them, and a report does not count them as missing.
3. **Another class that contains the identities and is closed under composition.** Then this class with the same objects is a subcategory. If it has a registered category of its own, that category is the source. Example: `nth` is natural for the maps that preserve positions, not for all functions and not even for all bijections, because the exchange of the two elements of `[2]` moves the element at position 0. The source of `046.nth` is therefore `cat.enumeration_preserving_sets`, the category of enumerated sets with position-preserving maps. A faithful functor connects it with the category that has all functions as maps, so the operation can still be applied to every enumerated set. If the class has no category of its own, register it as in 4.2 and write `arrows := .named id`.
4. **None.** The value then depends on something that is not in the object. Find the chosen datum and make it part of the object, or state the operation on the category of presentations.

Never write `.all` because no counterexample was found. The type of the declaration is the proof.

This field says for which maps the operation *is defined*. For which maps an implementation *computes* it is another question. It is answered by the region that the implementation names (section 6), and a region may have fewer maps than the operation.

### 4.2 Named classes of maps

A class of maps of `C` is a Mathlib `MorphismProperty C`, that is a condition on the maps of `C`. It is registered under a name, so that an obligation, a region or an implementation can refer to it.

```lean
structure ArrowClassEntry where
  id          : ArrowClassId            -- "arr.<category>.<name>"
  host        : CategoryExpr            -- C
  name        : String                  -- the word used outside Lean, for example "injective"
  statement   : String                  -- the condition in words
  declaration : Lean.Name               -- W : MorphismProperty C
  region      : Option ClassifierId := none   -- the same condition as a region of the category of maps of C
  inside      : Lean.Name               -- a theorem W f ∧ ¬ IsIso f for a map f
  outside     : Lean.Name               -- a theorem ¬ W f for a map f

structure ArrowClassFactEntry where
  id          : ArrowClassFactId
  smaller     : ArrowClassId
  larger      : ArrowClassId
  declaration : Lean.Name               -- W₁ ≤ W₂
```

1. `W` contains the identities and is closed under composition; the registry looks for the instance `W.IsMultiplicative`. The objects of `C` with the maps in `W` then form the Mathlib category `WideSubcategory W`, with the faithful inclusion `wideSubcategoryInclusion W`. A class that is not closed under composition, such as the maps that are not isomorphisms, is refused.
2. Two classes exist for every category without a row: `all` is `⊤`, and `isos` is `MorphismProperty.isomorphisms C`. Their identifiers are `arr.<category>.all` and `arr.<category>.isos`.
3. `W ≤ all` holds always. If `W` respects isomorphisms (instance `W.RespectsIso`), then `isos ≤ W`, because every isomorphism is the composite of an identity with an isomorphism. The registry looks for this instance and records the result. Injective and surjective maps of sets respect isomorphisms. The position-preserving maps of enumerated sets do not: a bijection may move positions, and so `isos` is not below this class.
4. Every other inclusion between classes needs a row `arrowClassFact`. Without it a report treats the two classes as unrelated.
5. A map given in a request is placed in a class as an object is placed in a region. A class that respects isomorphisms is the same thing as a region of the category of maps `Arrow C`, and `region` names it. The form facts of section 7 for this region say which maps given by a graph, a composite or a list of components are in the class. Without `region` only the maps that a constructor produces by its definition are placed, such as the identities.

Version 1 registers `arr.sets.injective`, `arr.sets.surjective`, `arr.pointed_sets.injective` and `arr.enumerated_sets.position_preserving`.

## 5. Laws and the example

Each law names a theorem and restates it in the surface language, so that instances can be generated. The law is written from the sentence of the catalogue item: it says something that a reader of `statement` expects to be true. It is not a transcription of the Lean definition. If the definition were wrong, a law copied from it would be wrong in the same way, and no test could notice it.

- At least one law relates two evaluations: two values of the operation, or the operation and another one. A law that a constant answer satisfies does not count. The check looks for a schema with two or more metavariables or two or more operation heads.
- For a transformation one law is the naturality. For a functor two laws are `F(g ∘ f) = F(g) ∘ F(f)` and `F(id) = id`.
- `domain` contains every condition: a position `?k` of `?X` has the domain `?k < |?X|`. A theorem that carries a hypothesis which `domain` does not mention is an error of the row.
- `exampleStatement` is one closed statement with its value. It is not a statement of the sealed suite, because implementers read it.

## 6. Regions

A **region** of `C` is a subcategory of `C` that this repository has registered. It is a pair `(P, W)` of a property `P` of objects and a class `W` of maps. Its objects are the objects of `C` with the property `P`, and its maps are the maps of `C` between them that lie in `W`.

- `P` is a classifier with host `C`. Its declaration is `Classifier.ofProperty P` for a Mathlib `ObjectProperty C`, with the inclusion `P.ι : P.FullSubcategory ⥤ C`, which is fully faithful.
- `W` is `all`, `isos` or a class registered as in section 4.2. If nothing is said, `W` is `all`, and the region is the full subcategory `P.FullSubcategory`.
- For another class the region is `WideSubcategory (W.inverseImage P.ι)`. It has the same objects as the full one and fewer maps, and its inclusion into `C` is faithful and in general not full.

Examples: finite sets; finite sets with injective maps; finite sets with bijections; all sets with injective maps, where `P` holds for every object. The conjunction of two regions is a region: the properties are joined by "and", and the maps lie in both classes.

`P` and `W` are registered separately, and every pair of them on the same host is a region. No row is needed for the pair, because `W.inverseImage P.ι` contains the identities and is closed under composition whenever `W` does. "The operation on a region" is the restriction of the operation along the inclusion. For the values at objects only `P` matters; for the action on maps both do.

Rules for `P`.

1. The property is invariant under isomorphism: there is an instance `P.IsClosedUnderIsomorphisms`, also for a property whose classifier has been registered before. "Has rank function given by a table" is not a region, because an isomorphic object may lack the table. Restrictions of that sort are restrictions to constructor forms, which an implementation states separately.
2. Register a region if an implementation can be expected to stop at its boundary. Usual regions are finite and infinite, finitely generated, finitely presented, commutative.
3. Register its complement too, as a region with its own name, if both parts are of interest. Then state the two facts `cover` and `disjoint`.
4. For each region give one object inside and one outside, with a proof. A classifier without these two witnesses is not a region and cannot be named by an implementation.
5. A property that holds only for some presentations, or that cannot be decided, can be a region. Then no `test` exists for it, and section 7 says how objects are placed in it.

The row types:

```lean
inductive RegionFactKind
  | implies    -- κ₁ ≤ κ₂
  | disjoint   -- no object satisfies all of the listed properties
  | cover      -- every object of the host satisfies one of the listed properties

structure RegionFactEntry where
  id : RegionFactId
  host : CategoryExpr
  kind : RegionFactKind
  classifiers : Array ClassifierId
  declaration : Lean.Name

structure WitnessEntry where
  id : WitnessId
  host : CategoryExpr
  inside : Array ClassifierId
  outside : Array ClassifierId
  term : String                 -- a term of the language, for example "RankedIntegers()"
  object : Lean.Name            -- its value, an object of the host
  declaration : Lean.Name       -- the object satisfies the first list and none of the second

structure HomEmptyEntry where
  id : HomEmptyId
  host : CategoryExpr
  domain : ClassifierId
  codomain : ClassifierId
  declaration : Lean.Name       -- P X → Q Y → IsEmpty (X ⟶ Y)
```

At most twelve regions have the same host, because a report enumerates the combinations of them. The classifiers that occur in a witness of the host are counted; a classifier without a witness is not a region.

A fact is needed for each logical relation between regions. The report can only use registered facts. If "every object is finite or infinite" is missing, the report shows a third part, "neither finite nor infinite", as open.

These facts are about properties of objects. The facts about classes of maps are the rows `arrowClassFact` of section 4.2. For two regions, `(P₁, W₁)` is contained in `(P₂, W₂)` if `P₁ ≤ P₂` and `W₁ ≤ W₂`.

A map `f : X → Y` of a region has both ends in `P`. If one implementation covers the finite objects and another one the infinite objects, no map from a finite to an infinite object is covered, although every object is. A report lists such pairs of parts, except where a row `homEmpty` says that there is no map.

## 7. Objects given by a constructor

In the language an object is given by an expression, for example `RankedProduct(RankedIntegers(), 2)`. A **form fact** says for which parameters the objects of one constructor lie in a region.

```lean
inductive FormRef
  | object (id : ObjectId)
  | operation (id : OperationId)      -- the results of an operation, for example initial segments
  | graph (id : LiteralId)            -- the maps that a finite graph gives
  | parts (host : CategoryExpr)       -- pairs of sets, maps, composable maps, …; the parameters are the sets that occur

structure ParamCondition where
  text  : String                      -- shown in reports: "n = 0 or E finite"
  test  : Lean.Name                   -- Params → Bool
  sound : Lean.Name                   -- test p = true ↔ P (obj p)

structure FormRegionEntry where
  id           : FormRegionId
  form         : FormRef
  presentation : Lean.Name            -- parameters ↦ the object of the host category
  classifier   : ClassifierId
  condition    : ParamCondition
```

- An object of a category of diagrams, such as a pair of sets or a map `X → Y` as an object of the category of maps, has no constructor of its own in a request. It is given by its parts, and the form is `parts`. The condition "every set that occurs is finite" is evaluated by placing the parts.
- `sound` is an equivalence. A one-sided fact would leave the other parameters undetermined, and the report would show them as such.
- A condition may refer to the region of a parameter that is an object itself. "The product of `n` copies of `E` is finite exactly if `n = 0` or `E` is finite" is evaluated by first placing `E`.
- Write a form fact for every constructor of the host and every region of the host. A missing one makes every claim on that region useless for this constructor: the object cannot be placed, and the statement is refused.

## 8. Regions along functors

Let `G : B ⥤ C` be a registered functor and `(P, W)` a region of `C`. The preimage is the region `(G⁻¹P, G⁻¹W)` of `B`: its objects are the `b` with `G b` in `P`, and its maps are the `f` with `G f` in `W`. In Mathlib these are `P.inverseImage G` and `W.inverseImage G`. The property is invariant under isomorphism because `G` preserves isomorphisms. The class contains the identities and is closed under composition because `G` is a functor, and it respects isomorphisms if `W` does. The first part depends only on the action of `G` on objects.

If `F : C ⥤ D` is computed on `(P, W)`, then `G ⋙ F` is computed on `(G⁻¹P, G⁻¹W)`: the value at `b` is `F(G b)`, and the value at `f` is `F(G f)`. The preimage of `all` is `all`. The preimage of `isos` contains `isos` and can be larger: the maps `f` for which `G f` is an isomorphism. A functor for which the two are equal reflects isomorphisms.

Three kinds of rows make such preimages known.

```lean
structure PreservationEntry where
  id : PreservationId
  edge : EdgeRef                -- G : B ⥤ C
  source : ClassifierId         -- P' on B
  target : ClassifierId         -- P on C
  exact : Bool                  -- true: P' = P.inverseImage G; false: only P' ≤ P.inverseImage G
  declaration : Lean.Name       -- for every b: P' b ↔ P (G.obj b), or P' b → P (G.obj b)

structure ArrowPreservationEntry where
  id : ArrowPreservationId
  edge : EdgeRef                -- G : B ⥤ C
  source : ArrowClassId         -- W' on B
  target : ArrowClassId         -- W on C
  exact : Bool                  -- true: W' = W.inverseImage G; false: only W' ≤ W.inverseImage G
  declaration : Lean.Name       -- the equation or the inequality of the two classes

structure FormImageEntry where
  id : FormImageId
  route : Array EdgeRef         -- a composite G : B ⥤ C of registered functors
  source : FormRef              -- a constructor of B with parameters p
  target : FormRef              -- a constructor of C
  parameters : Lean.Name        -- a function p ↦ the tuple q of the parameters of the image
  declaration : Lean.Name       -- an isomorphism G (b p) ≅ c (q p) in the host of the obligation
```

A form image is needed when the image of an object is not literally an object of a known constructor. Example: the enumeration of the module `Rⁿ` with a basis is the transport of the enumeration of the set of tuples along the coordinates. The two are isomorphic by a position-preserving bijection and not equal. Regions are invariant under isomorphism, so the isomorphism is enough to place the image in a region. It is not enough to identify the elements: the elements are moved by the isomorphism. For a class of maps that does not respect isomorphisms a form image says nothing about maps, because composing with the isomorphism can leave the class.

## 9. Extension from a region

Let `i : C' ⥤ C` be the inclusion of a full region and `F : C ⥤ D`. Knowing `F` on `C'` says nothing about `F` elsewhere unless there is a theorem. There are two theorems, one for each side.

**Pointwise left Kan extension.** `F` with the identity transformation is a pointwise left Kan extension of `i ⋙ F` along `i` if for every object `X` of `C` the maps `F(Y) → F(X)`, for all `Y` in `C'` with a map `Y → X`, form a colimit cocone. The value at `X` is assembled from maps *into* `X`. In Mathlib:

```lean
(Functor.LeftExtension.mk F (𝟙 (i ⋙ F))).IsPointwiseLeftKanExtension
```

**Pointwise right Kan extension.** `F` with the identity transformation is a pointwise right Kan extension of `i ⋙ F` along `i` if for every object `X` of `C` the maps `F(X) → F(Y)`, for all `Y` in `C'` with a map `X → Y`, form a limit cone. The value at `X` is determined by maps *out of* `X`. In Mathlib:

```lean
(Functor.RightExtension.mk F (𝟙 (i ⋙ F))).IsPointwiseRightKanExtension
```

The conditions are about `F` and the inclusion, not about a program. They are different, and neither implies the other. At an object `X` of `C'` both always hold, because `i` is fully faithful: `X` itself is terminal among the objects of `C'` over it and initial among those under it. The row records the side.

**Transformations.** Let `α : L ⟶ R`.

- *Left.* If the *source* `L` is the left Kan extension of its restriction to `C'`, then `α` is the only transformation with the given components on `C'` (Mathlib `Functor.homEquivOfIsLeftKanExtension`). Let `D` be the category of sets. For `x` in `L(X)`, choose `u : Y → X` with `Y` in `C'` and `y` in `L(Y)` with `L(u)(y) = x`; then `α_X(x) = R(u)(α_Y(y))`. Nothing is required of `R`.
- *Right.* If the *target* `R` is the right Kan extension of its restriction to `C'`, then `α` is again the only one (Mathlib `Functor.homEquivOfIsRightKanExtension`). For `x` in `L(X)` the value `α_X(x)` is the element of `R(X)` whose image under `R(u)` is `α_Y(L(u)(x))` for every `u : X → Y` with `Y` in `C'`. Nothing is required of `L`.

**From the theorem to a computation.** The theorem says that the value is determined. To compute it a program must *find* `u` and `y` on the left side, and on the right side it must find finitely many maps `u` whose values determine the element and rebuild the element from them. This choice is part of the row, as a plan together with the obligations that it calls.

The simplest case of the right side is a *reflective* region: every `X` has a map `η_X : X → ℓ(X)` into the region through which every map from `X` into the region factors in exactly one way. Then `η_X` is initial among the maps from `X` into the region, the limit is the value at it, and `F` is the right Kan extension exactly if `F(η_X) : F(X) → F(ℓ X)` is an isomorphism for every `X`. The plan is: compute `ℓ(X)`, compute `F` there, and apply the inverse of `F(η_X)`. Dually, for a coreflective region the left extension is computed at the coreflection.

```lean
inductive KanSide
  | left | right

structure ExtensionEntry where
  id          : ExtensionId
  obligation  : ObligationId
  along       : ClassifierId
  side        : KanSide
  kan         : Lean.Name                       -- for F; for a transformation, for L if left and for R if right
  plan        : Lean.Name                       -- the value at X from the value at an object of the region
  correctness : Lean.Name                       -- plan = the declaration of the obligation
  needs       : Array (ObligationId × ClassifierId)
```

`plan` and `correctness` are declarations. Let `T X` be the type of the value of the obligation at the object `X`: for a transformation the component `L.obj X ⟶ R.obj X`, for a functor its value on objects. Let `P` be the property `along`.

- `plan` is a function. Its first argument has the type `∀ X, P X → T X`. It stands for the operation on the region, and by this type the plan cannot call it at another object. Each further argument is the whole family of one public call of an obligation in `needs`, in the order of `needs` and, within one obligation, in the order of its calls. The value is a family `∀ X, T X`.
- `correctness` states that the plan, applied to the restriction of the operation to `P` and to the published families of the calls, is the operation.

`needs` lists each obligation that the plan calls, with the region at which it is called. An extension is of use to an implementation that covers `along` and all of `needs`.

The theorem speaks of all maps `Y → X` (or `X → Y`) of `C`, also if an implementation covers no maps. This is no contradiction. The plan evaluates `R(u)` for the maps `u` that it uses, and this is an obligation in `needs`, or `u` is a map on which nothing has to be computed, such as the inclusion of a subset.

When does a computation on finite objects determine the operation on all? The table is about left extensions, except where it says otherwise.

| Functor or operation | From finite sets or finite enumerated sets | Reason |
| --- | --- | --- |
| the carrier, or the positions, of an enumerated set with position-preserving maps | yes, on all enumerated sets | an enumerated set is the union of its initial segments, and these are finite |
| `046.nth` | yes; computable, because position `k` lies in the segment of length `k + 1` | the source is the functor of positions |
| `046.rank` | determined; no row, because the plan would have to search for a segment that contains `x` | the source is the carrier |
| the finite subsets of a set | yes | a finite subset lies in a finite set |
| the power set, with direct images | no | the colimit over the finite subsets of ℕ consists of the finite subsets of ℕ, and ℕ is not one of them |
| cardinality | not a question about this extension: it is defined on isomorphisms, and a finite set is isomorphic only to finite sets | the region and its complement are not connected by a map |
| a decision such as "`f = g`" | no | two maps can agree on every finite set that was tested and differ elsewhere |

Examples of right extensions:

| Functor | Region | Answer | Reason |
| --- | --- | --- | --- |
| the abelianization `G ↦ G/[G, G]` on groups (Mathlib `GrpCat.abelianize`) | abelian groups | yes, with a computation | the region is reflective (Mathlib `GrpCat.abelianizeAdj`), `ℓ(G) = G/[G, G]`, and abelianizing twice is abelianizing once. The same holds for every functor that is a composite of the abelianization with a functor on abelian groups |
| the identity functor of groups | abelian groups | no | the value would be `G/[G, G]`, and `S₃/[S₃, S₃]` has 2 elements, not 6 |
| the power set with inverse images, a functor on the opposite category of sets | finite sets | yes, without a plan | a subset of `X` is the same as a compatible family of subsets of the finite subsets of `X`. No finite number of them describes a subset of ℕ, so no row is registered |
| the identity functor of sets | finite sets | no | the limit over the maps from `X` to finite sets is the set of ultrafilters on `X`; for `X = ℕ` it is larger than `X` |

Version 1 registers one extension, `ext.046.nth.finite`, and its side is `left`.

A row without `kan` cannot be registered. There is no weaker form such as "extends by experience".

## 10. A complete example

An enumerated set is `(X, N, e)` with `N ∈ ℕ ∪ {∞}` and a bijection `e : {k | k < N} → X`. A map `f : (X, N, e) → (Y, M, d)` preserves positions if `f (e k) = d k` for all `k < N`. Such a map exists exactly if `N ≤ M`, and then it is unique. The category of enumerated sets with these maps is called `EPSet`; between two objects there is at most one map. Let `positions` be the functor `(X, N, e) ↦ {k | k < N}` and `carrier` the functor `(X, N, e) ↦ X`. The bijections `e` form a natural isomorphism `positions ≅ carrier`. This is the operation `X[k]`.

The Lean declarations are in `LeanCategories/Foundation/EnumerationPreserving.lean`, and the rows in `LeanCategories/Catalogue/Semantics/Foundation/EnumerationPreserving.lean`.

```lean
noncomputable def epFinite : Classifier (Cat.of EPSet) := .ofProperty EPSet.finite
noncomputable def epFiniteRealization : ClassifierRealization
    (.atom ⟨"cat.enumeration_preserving_sets"⟩) ⟨"clf.enumeration_preserving_sets.finite"⟩
    (Cat.of EPSet) epFinite :=
  { hostRealization := {}, totalRealization := {} }

normalized_registry .classifier {
  id := ⟨"clf.enumeration_preserving_sets.finite"⟩
  host := .atom ⟨"cat.enumeration_preserving_sets"⟩
  declaration := ``epFinite
  realization := ``epFiniteRealization }

normalized_registry .regionFact {
  id := ⟨"rf.enumeration_preserving_sets.cover"⟩
  host := .atom ⟨"cat.enumeration_preserving_sets"⟩
  kind := .cover
  classifiers := #[⟨"clf.enumeration_preserving_sets.finite"⟩, ⟨"clf.enumeration_preserving_sets.infinite"⟩]
  declaration := ``EPSet.finite_or_infinite }

normalized_registry .witness {
  id := ⟨"wit.enumeration_preserving_sets.integers"⟩
  host := .atom ⟨"cat.enumeration_preserving_sets"⟩
  inside := #[⟨"clf.enumeration_preserving_sets.infinite"⟩]
  outside := #[⟨"clf.enumeration_preserving_sets.finite"⟩]
  term := "RankedIntegers()"
  object := ``EPSet.integers
  declaration := ``EPSet.integers_infinite }

normalized_registry .formRegion {
  id := ⟨"form.enumerated_sets.ranked_power.finite"⟩
  form := .object ⟨"obj.enumerated_sets.ranked_power"⟩
  presentation := ``EPSet.power
  classifier := ⟨"clf.enumeration_preserving_sets.finite"⟩
  condition := { text := "n = 0 or E finite", test := ``EPSet.powerFiniteTest, sound := ``EPSet.power_finite_iff } }

normalized_registry .obligation {
  id := ⟨"046.nth"⟩
  statement := "For an enumerated set X and n<|X|, nth(X,n)=e(n)∈X. The domain is the set of pairs (X,n) with n<|X|; for n≥|X| there is no value."
  kind := .transformation
  source := .atom ⟨"cat.enumeration_preserving_sets"⟩
  target := .atom ⟨"cat.sets"⟩
  declaration := .cell ⟨"cell.enumeration_preserving_sets.nth"⟩
  onObjects := #[{ call := .operation ⟨"op.enumerated_sets.ranked.nth"⟩, inputs := #[.object, .position], output := .element }]
  laws := #[
    { id := "046.nth/round-trip", declaration := ``RankedSet.indexOf_nth,
      schema := "?X.indexOf(?X[?k]) = ?k", domain := "?k < |?X|" },
    { id := "046.nth/section", declaration := ``RankedSet.nth_indexOf,
      schema := "?X[?X.indexOf(?x)] = ?x", domain := "?x ∈ ?X" },
    { id := "046.nth/injective", declaration := ``RankedSet.nth_injective,
      schema := "?X[?j] ≠ ?X[?k]", domain := "?j < |?X|, ?k < |?X|, ?j ≠ ?k" },
    { id := "046.nth/natural", declaration := ``RankedSet.map_nth,
      schema := "?f(?X[?k]) = ?Y[?k]", domain := "?f : ?X → ?Y preserves positions, ?k < |?X|" }]
  exampleStatement := "RankedFin(9)[8] = 8" }

normalized_registry .extension {
  id := ⟨"ext.046.nth.finite"⟩
  obligation := ⟨"046.nth"⟩
  along := ⟨"clf.enumeration_preserving_sets.finite"⟩
  side := .left
  kan := ``EPSet.positionsExtension
  plan := ``EPSet.nthBySegment
  correctness := ``EPSet.nthBySegment_eq
  needs := #[(⟨"046.initial-segment"⟩, ⟨"clf.enumeration_preserving_sets.infinite"⟩)] }
```

The plan has two arguments. The first is the operation on finite objects, and the second is the call `X.initialSegment(m)` of the obligation `046.initial-segment`. The declaration of this call is the family of the inclusions `X_{<m} → X`, so that the plan has the segment together with its map to `X`. The plan of the extension: for a position `k` of `X`, form the initial segment `X_{<k+1}`, which is finite, take its element at position `k`, and apply the inclusion into `X`. An element of a segment is stored as the element of `X` that it is, so the inclusion does nothing to the stored value.

The rows say nothing about modules. The frame enumeration sends a module with a chosen basis to an enumerated set. The form image of section 8 sends `BasedVec(R, n)` to `RankedProduct(E, n)`, where `E` is the enumeration of `R`. With the form fact above, the enumeration of `(ℤ/5)ⁿ` lies in the finite region for every `n`, and that of `ℤⁿ` lies in it only for `n = 0`.

## 11. Two routes with the same ends

A functor is **structural** if the language may insert it without its name, as for a forgetful functor. When a structural functor is declared, new pairs of routes with the same source and the same target can arise. Each pair must be answered, or listed as open with the question that is left (section 11.8), before the declaration can be committed. List the pairs by

```text
lake exe cas-catalogue-routes --category cat.rings
```

The graph consists of the structural functors, the inclusions of regions into their hosts, and the functors marked `conversion := true`. A conversion rewrites a structure without a change of content, such as the one from additive groups to groups, or the one that regards a ring as a module over itself. It takes part in the comparison of routes and is never inserted silently. A route is a path in this graph that visits no category twice.

The length of a route is at most the number of categories that occur as ends of edges.

Every functor of the graph has the field `action : Option FunctorAction`, and the commit check requires it:

```lean
structure FunctorAction where
  onObject : String      -- "R ↦ (R, +, 0), the additive group of the ring"
  onMap    : String      -- "f ↦ f, a ring homomorphism regarded as a homomorphism of additive groups"
```

The two texts are read by people who decide what a pair of routes means, and they contain no Lean.

There are three answers. A published pair is identified by the row that answers it: the identifier of the cell or of the choice row.

### 11.1 The routes agree: a cell

Prove a natural isomorphism and register it.

```lean
normalized_registry .cell {
  id := ⟨"cmp.algebras.additive"⟩
  source := .familyApp ⟨"fam.associative_algebras"⟩ #[.variable ⟨"R"⟩]
  target := .atom ⟨"cat.additive_groups"⟩
  left := #[.functor ⟨"fun.algebras.to_module"⟩, .functor ⟨"fun.modules.fibre_inclusion"⟩, .functor ⟨"fun.modules.additive_group"⟩]
  right := #[.functor ⟨"fun.algebras.to_ring"⟩, .functor ⟨"fun.rings.additive_group"⟩]
  declaration := ``algebraAdditiveGroupComparison
  invertible := true
  components := some (.identity ``algebraAdditiveGroupComparison_hom_app) }
```

`invertible := true` requires a declaration of type `L ≅ R`; the registry checks this. The new field `components : Option CellComponents := none` says how a value moves from one route to the other:

- `some (.identity proof)`: every component is the identity function of the underlying data, and `proof` states this. The value is not changed.
- `some (.computed id)`: the component at an object is computed by the obligation `id`, of kind `transformation`.
- `none`: the two routes have the same meaning, and a value computed along one cannot be moved to the other. A statement that needs the move is refused.

A transformation that is not invertible does not make two routes agree. It may be registered with `invertible := false` and used by name. The family of maps that sends every element to 1 is natural between many functors, and it identifies nothing.

### 11.2 One route is meant: a preferred route

```lean
inductive RouteAnswer
  | preferred (route : Nat)       -- index in `routes`
  | distinct

structure InheritedNames where
  target     : CategoryExpr
  names      : Array String
  separation : Lean.Name

structure RouteChoiceEntry where
  id         : RouteChoiceId
  source     : CategoryExpr
  target     : CategoryExpr
  routes     : Array (Array EdgeRef)       -- one route of each class
  answer     : RouteAnswer
  names      : Array String := #[]         -- terms of the language, one for each route
  separation : Option Lean.Name := none    -- a proof of IsEmpty (L ≅ R)
  inherited  : Array InheritedNames := #[]
  pair       : Option PairId := none       -- the identifier of the pair while it was open, section 11.8
```

Use `preferred` if every reader of the unqualified expression means one of the routes. `names` has one name for each route, so that the other route stays available. An unqualified expression then means the preferred route. The answer is a rule for reading and not a statement that the functors agree: a value of one route is never replaced by a value of the other.

### 11.3 Both are meant: two names

Use `distinct` if both readings are usual. The unqualified expression is refused with the list of names. `separation` is required and proves that no natural isomorphism between the routes exists, so that the answer is known to be forced.

```lean
normalized_registry .routeChoice {
  id := ⟨"rc.rings.monoids"⟩
  source := .atom ⟨"cat.rings"⟩
  target := .atom ⟨"cat.monoids"⟩
  routes := #[
    #[.functor ⟨"fun.rings.additive_group"⟩, .functor ⟨"fun.additive_groups.to_groups"⟩, .functor ⟨"fun.groups.monoid"⟩],
    #[.functor ⟨"fun.rings.multiplicative_monoid"⟩]]
  answer := .distinct
  names := #["AdditiveMonoid()", "MultiplicativeMonoid()"]
  separation := some ``rings_monoid_routes_not_iso
  inherited := #[
    { target := .classifierTotal ⟨"clf.magmas.associative"⟩, names := #["AdditiveSemigroup()", "MultiplicativeSemigroup()"], separation := ``rings_semigroup_routes_not_iso },
    { target := .classifierTotal ⟨"clf.sets.binary_operation"⟩, names := #["AdditiveMagma()", "MultiplicativeMagma()"], separation := ``rings_magma_routes_not_iso }] }
```

The proof: an isomorphism `(ℤ, ·) ≅ (ℤ, +)` of magmas would send 0, which satisfies `0 · x = 0` for all `x`, to an integer `a` with `a + y = a` for all `y`, which does not exist.

### 11.4 Inheritance

Let `p` and `q` be routes from `A` to `T` with an answer, `u` a route to `A` and `v` a route out of `T`. Then the pair `u ⋙ p ⋙ v`, `u ⋙ q ⋙ v` is answered as follows.

- If `p` and `q` are identified by a cell, the composites are identified by the whiskered cell.
- If a cell identifies two routes `p` and `q` from `A` to `T`, it also identifies the two functors that they induce between the categories of maps, `Arrow A ⥤ Arrow T`, and between the cores, `Core A ⥤ Core T` (Mathlib `Functor.mapArrowFunctor` and `Iso.core`). No row is written for these. The answer of a choice row or an open pair is carried over in the same way.
- If the answer is `preferred` or `distinct`, the composites take the same answer, unless a cell identifies them. The two routes from rings to monoids are distinct, and their composites to sets agree. The cell at sets is therefore registered separately.
- If the pair is open, the composites are open with the identifier of the original pair, unless a cell identifies them. One answer settles all of them.
- An inherited answer never identifies two routes. It can only select one or refuse.

An inherited `distinct` needs names at the new target. They are listed in the order of `routes` of the row, and so is the pair of names in the report, whichever class comes first there. If they are not in `inherited`, the composite is reached by naming the two functors one after the other.

### 11.5 Loops of cells

If three routes are related pairwise by three cells, the composite around the triangle is an automorphism of a functor, and nothing guarantees that it is the identity. For every independent loop there is one equation. If all cells of the loop have identity components, the equation holds and no row is needed. Otherwise prove it and register it:

```lean
structure CoherenceEntry where
  id          : CoherenceId
  cells       : Array (NaturalTransformationId × Bool)   -- in order; `true` means the inverse
  declaration : Lean.Name                                -- the composite of these cells is `Iso.refl _` or `𝟙 _`
```

Two kinds of loops need no row. If two cells act at disjoint places of a route, the two orders of applying them agree by the interchange law. If a loop is the composite of a registered loop with further functors before or after it, its equation follows from the registered one.

If the equation is false, the cells do not define one meaning of the target, and one of them is removed or the routes are given names. A cell whose two routes are the same path is an automorphism. It is data, and it takes no part in the comparison.

### 11.6 The report

`lake exe cas-catalogue-routes --category ID` prints the following lines. A route is written with the identifiers of its functors joined by ` ⋙ `. Routes and classes are ordered by length and then by the text; the targets are ordered by identifier, and a target with one route is omitted.

```text
routes from <category>
  to <target>: <n> routes, <m> classes
    class 1  <route>
             <route>  by <cell id>
    class 2  <route>
    distinct  <row id>  names <name>, <name>  separation <theorem>
    preferred  class <i>  <row id>
    inherited  class <i> vs class <j>  from <row id>  names <name>, <name>
    OPEN  class <i> vs class <j>  <pair id>
    coherence  <cell id> ⬝ <cell id> ⬝ …  open
    UNANSWERED  class <i> vs class <j>
left to implementations: <m>
result: <k> unanswered, <c> coherence equations open
```

The number `m` counts the open pairs that start at the category, without the inherited ones. The option `--all` prints the block of every category and one pair of last lines for the whole registry. The exit status is 0 exactly if both numbers of the last line are 0. An open pair does not change it, because the author of the functors has seen the pair and has stated the question.

### 11.7 What is not a pair of routes

The functor that sends a pair `(R, M)` of a ring and a module to the ring is not structural: a module *has* a ring of scalars, it *is* not one. If it were structural, the cardinality of a module could mean the cardinality of the ring. For `R = ℤ/2` and `M = R²` these are 2 and 4.

### 11.8 A pair that is left open

The three answers are given by the author who offers a category. Often this is the author of the formal declaration. It can also be the author of an implementation, for whom one of two readings is the useful one. Then this repository registers the pair with its question and without an answer:

```lean
structure OpenPairEntry where
  id       : PairId                        -- "pair.<source>.<target>"
  source   : CategoryExpr
  target   : CategoryExpr
  routes   : Array (Array EdgeRef)         -- one route of each class
  names    : Array String                  -- terms of the language, one for each route
  question : String                        -- what the two readings are, in words
```

The checks: the routes have the stated ends and lie in different classes, there is one name for each route, and no choice row answers the pair. If a cell connects the routes, they lie in one class. A pair is left open only if both readings exist in the literature and no theorem decides between them. If the routes are isomorphic, the answer is a cell and the pair is not left open.

An implementation *offers* a category if it claims an obligation whose source is that category. It then answers in its manifest each open pair that starts there, with the entry

```json
{ "of": "cat.associative_algebras", "pair": "pair.associative_algebras.modules_total",
  "answer": { "prefer": "ModuleOverScalars()" } }
```

or with `"distinct"` and two names, or with `"cell"` and the identifier of a published cell. The manifest and its messages are defined in [claims.md](https://github.com/dzackgarza/lean-cas-dsl-leaf-contracts/blob/main/docs/claims.md).

**The data for the reader.** `lake exe cas-catalogue-routes --category ID --json` prints everything that is needed to answer, as one JSON object. The contract repository makes its page `api/routes/<category>.txt` from it.

```json
{ "category": "cat.associative_algebras",
  "pairs": [
    { "pair": "pair.associative_algebras.modules_total",
      "target": "cat.modules_total",
      "from": null,
      "question": "An algebra A over R is a module over R, and through its ring it is a module over A.",
      "routes": [
        { "name": "ModuleOverScalars()",
          "steps": [
            { "functor": "fun.algebras.to_module", "object": "A ↦ A as an R-module", "map": "f ↦ f" },
            { "functor": "fun.modules.fibre_inclusion", "object": "M ↦ (R, M)", "map": "f ↦ (id_R, f)" } ] },
        { "name": "ModuleOverItself()",
          "steps": [
            { "functor": "fun.algebras.to_ring", "object": "A ↦ A as a ring", "map": "f ↦ f" },
            { "functor": "fun.rings.regular_module", "object": "S ↦ (S, S), the ring as a left module over itself", "map": "f ↦ (f, f)" } ] } ],
      "answer": null } ] }
```

- `pairs` has one element for each target and each two classes, and one for each two routes of one class that a cell connects. `from` is the identifier of the pair from which it is inherited, or `null`.
- `steps` are the functors of the route in the order in which they are applied, with their fields `action`. The value of the route at an object is read off by applying the steps one after the other.
- `answer` is `{"cell": <id>}`, `{"prefer": <name>}`, `{"distinct": [<name>, …]}` or `null`.

**What each answer needs.** Let `L, R : C ⥤ D` be the two routes.

| Answer | Data | Who proves |
| --- | --- | --- |
| `cell` | for every object `X` an isomorphism `α_X : L(X) → R(X)` of `D`, such that `R(f) ∘ α_X = α_Y ∘ L(f)` for every map `f : X → Y` of `C`; and how `α_X` is computed: it changes nothing, or an operation computes it | this repository, by a declaration of type `L ≅ R`. An implementation can name a cell only after it is published. If its author knows an isomorphism that is not published, the author writes the formula for `α_X` and the reason for the equation in an issue of this repository |
| `prefer` | the name of one route | nothing is to be proved: the answer says how an expression is read |
| `distinct` | one name for each route | an implementation proves nothing, because the answer only refuses an expression without a name. A published row has a proof of `IsEmpty (L ≅ R)` |

**From an answer to a row.** When this repository publishes its next revision, an answer that an implementation gives in a published manifest becomes a row, and it is then the same for everybody.

1. Read the `answers` of the published manifests for the pair. If two manifests disagree, the formalization author decides between them by the usage in the literature, records the reason in the docstring of the row, and names the manifest that has to change.
2. Try first to decide whether the routes are isomorphic. If they are, register the cell. The names in the manifest then stay valid as names of the two routes, and the manifest drops its entry.
3. Otherwise replace the open pair by a choice row with the same routes and names, `answer := .preferred i` or `.distinct`, and `pair := some <the identifier of the open pair>`. A `distinct` row needs the theorem `separation`. For a `preferred` row it is optional, and it is given if it is known, because it shows that no cell was overlooked.
4. The identifier of the pair does not change by this: `pair` keeps it, `--json` prints it, and a manifest that still has the entry stays valid as long as its answer agrees.

Version 1 leaves one pair open in the first publication of the route answers: `pair.associative_algebras.modules_total`, shown above. The two functors are not isomorphic. For the algebra `𝔽₂ × 𝔽₂` over `𝔽₂` the first module has a ring of scalars with 2 elements and the second one with 4.

## 12. Checks and commands

| Command | Effect |
| --- | --- |
| `just test-file FILE` | elaborates one file; each row is checked when it is registered |
| `lake exe cas-catalogue-snapshot --kind obligation` | prints the rows of one kind as JSON |
| `python3 scripts/check_statement.py` | compares the rows with the catalogue items |
| `lake exe cas-catalogue-routes --category ID` | prints all pairs of routes that start at the category, with their answers; exit status 1 if one has none and is not registered as open. With `--json` the data of section 11.8 |
| `just test-commit` | includes the last two for the whole registry |

`check_statement.py` reports a row whose `statement` differs from the line of its catalogue item, a row whose source is smaller than the category of the item, a row with a wire form for an item whose `compute` line says `not computable`, and a hypothesis without a reason. A noncomputable Lean definition may have a wire form: the definition says what the value is, and an implementation computes it.

A row is refused with one of these messages. A category is printed with its identifier.

| Message | Cause |
| --- | --- |
| `obligation <id>: ends of <declaration> are <C> to <D>, expected <C'> to <D'>` | the functor or cell does not have the stated ends |
| `obligation <id>: arrows isos requires a declaration on the core of <C>` | the class of arrows and the declaration differ |
| `obligation <id>: arrows <a> requires a declaration on the subcategory of <C> with these maps` | the same for a named class |
| `class of maps <a>: not closed under identities and composition` | section 4.2, rule 1 |
| `class of maps <a>: region <κ> has other maps` | the field `region` does not state the same condition |
| `obligation <id>: source is a region; register it on <C>` | the source is a refinement of a category by a classifier |
| `obligation <id>: no law relates two evaluations` | section 5 |
| `classifier <κ>: not the full subcategory of a property` | the declaration is not `Classifier.ofProperty P` |
| `classifier <κ>: not closed under isomorphism` | section 6, rule 1 |
| `host <C>: more than 12 classifiers` | section 6 |
| `extension <id>: <kan> does not state that <F> is a pointwise <side> Kan extension along <κ>` | section 9 |
| `extension <id>: the plan has arguments that are not in needs, or other values than <obligation>` | section 9 |
| `extension <id>: argument <n> of the plan is neither the operation on <κ> nor a call of needs` | section 9 |
| `cell <id>: an invertible cell is a natural isomorphism` | an answer by a cell that is not invertible |
| `route choice <id>: distinct without separation` | section 11.3 |
| `route choice <id>: there is no route <n>` | the index of `preferred`, section 11.2 |
| `open pair <id>: not one name for each route` | section 11.8 |
| `open pair <id>: the routes are in one class`, `open pair <id>: already answered by <row>` | section 11.8 |
| `functor <id>: no description of its action` | section 11, the field `action` |

An obligation row, once published, is not changed because an implementation covers less. If the row is wrong, it is corrected in this repository, and every repository that pins it is told by the release note.
