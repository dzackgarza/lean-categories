/-
Copyright (c) 2026 Dzack Garza. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import LeanCategories.Catalogue.Syntax

@[expose] public section

/-!
# Registry entries

Declaration names are stored as Lean `Name` values.  JSON serialization is a
presentation concern; registration and environment lookup retain the checked
identity.
-/

namespace CasCatalogue


/-- Which lifts a registered fibration supplies. -/
inductive FibrationVariance
  /-- Cartesian lifts (`Functor.IsFibered`): reindexing is contravariant. -/
  | cartesian
  /-- Cocartesian lifts (`Functor.IsCofibered`): transport is covariant. -/
  | cocartesian
  deriving DecidableEq, Repr, Inhabited

/-- A fibration registry row (CC-FIB): a registered functor `projection : total ⥤ base`
together with `evidence`, a Lean proof that it is a cartesian (`Functor.IsFibered`) or
cocartesian (`Functor.IsCofibered`) fibration. Its fibres are the categories that vary with an
object of `base`. -/
structure FibrationEntry where
  id : FibrationId
  projection : FunctorId
  variance : FibrationVariance
  evidence : Lean.Name
  deriving Repr

/-- One step of a structural route: a registered structural functor row, or the forgetful
functor `total(c) → host(c)` of a registered classifier. -/
inductive EdgeRef
  | functor (id : FunctorId)
  | classifierForget (id : ClassifierId)
  /-- A functorial constructor applied to a structural edge: `Arr(U)`, `Core(U)`. Derived, never
  registered. -/
  | constructMap (constructor : ConstructorId) (inner : EdgeRef)
  deriving DecidableEq, Repr, Inhabited

/-- How a method's semantic functor consumes its receiver. -/
inductive MethodShape
  /-- The functor's source is the owner category itself. -/
  | object
  /-- The functor's source is `Core(owner)`: an isomorphism invariant of objects of the owner. -/
  | isoInvariant
  deriving DecidableEq, Repr, Inhabited

/-- A method presentation row (#53 §7): the surface name `name` of the registered functor
`functor`, owned at the category `owner` (its lowest generating level, #53 §5). It creates no
semantics: it names checked functor semantics. -/
structure MethodEntry where
  id : MethodId
  name : String
  owner : CategoryExpr
  functor : FunctorId
  shape : MethodShape
  /-- The result is a subobject of the receiver's image, and must be lifted back along every
  step of the route to become a subobject of the receiver itself (CC-LIFT). -/
  returnsToSource : Bool := false
  deriving Repr

/-- What a lift row returns to the source of a functor `U : C ⥤ D` (CC-LIFT). -/
inductive LiftKind
  /-- Subobjects: `evidence` is a `MonoLift U`, and the row's step is `U.mapArrow`. -/
  | subobjects
  /-- Limits of the registered shape `shape`: `evidence` is Mathlib's `CreatesLimitsOfShape J U`
  for the functor `U` of the row's step, where `J` is the shape of the registered limits named
  `shape`. A limit computed in `D` is returned to `C` along it. -/
  | createsLimits (shape : String)
  deriving DecidableEq, Repr

/-- A lift row (CC-LIFT): `evidence` returns results computed along the route step `edge` to its
source, as `kind` says: subobjects (a `MonoLift`), or limits (Mathlib's `CreatesLimitsOfShape`). -/
structure LiftEntry where
  id : LiftId
  edge : EdgeRef
  evidence : Lean.Name
  /-- For subobjects, a checked `MonoLiftComputation` declaration publishing exactly
  the required object and callable maps, independently of the formal lift laws. -/
  computation : Option Lean.Name := none
  kind : LiftKind := .subobjects
  deriving Repr

/-- A limit presentation row (CC-UNIV): `declaration` is a family of Mathlib `LimitCone`s (apex,
legs, `IsLimit` with its mediator) of the diagrams of one shape in the registered category
`category`, e.g. `Types.pullbackLimitCone` for pullbacks of sets. -/
structure LimitEntry where
  id : LimitId
  category : CategoryId
  shape : String
  declaration : Lean.Name
  /-- Written names of objects of a finitely enumerated index shape. Each name denotes an object
  before any `Discrete.mk` wrapping required by the index category; it is never inferred from
  constructor order. Empty for zero-object shapes and for shapes with no declared finite
  presentation. Registration checks eligibility and completeness at one owner. -/
  objectNames : Array (String × Lean.Name) := #[]
  /-- A colimit presentation: `declaration` is a family of Mathlib `ColimitCocone`s. -/
  colimit : Bool := false
  /-- A natural isomorphism from any diagram of this shape to the presentation's
  diagram constructor. Its full typed signature, including the category and its
  chosen structure, determines the action; consumers do not select it by shape. -/
  standardization : Option Lean.Name := none
  /-- The complete constructor of a cone/cocone over the declared diagram. Its
  dependent non-propositional fields are the computational data ports. -/
  dataConstructor : Option Lean.Name := none
  deriving Repr

/-- Resolve a written object label to its declared object of a limit shape, without consulting
its position in `objectNames`. A consumer needing an ordinary cone or cocone leg applies
`resolveLimitObjectName`; a consumer of `Fan.proj` uses the returned declaration directly, because
Mathlib supplies `Discrete.mk` internally. -/
def LimitEntry.objectName? (entry : LimitEntry) (written : String) : Option Lean.Name :=
  entry.objectNames.findSome? fun (label, declaration) =>
    if label == written then some declaration else none

/-- An adjunction row (CC-CALC): `declaration` is a Mathlib `Adjunction L R` between the registered
functors `left` and `right` (unit, counit, and the transpose `homEquiv`), e.g. `constLimAdj`. -/
structure AdjunctionEntry where
  id : AdjunctionId
  left : FunctorId
  right : FunctorId
  declaration : Lean.Name
  deriving Repr

/-- A named object or object constructor (CC-CALC): `declaration : (parameters) → C`, a Lean
function from typed parameters to the objects of the registered category `category`, e.g.
`n ↦ ℤ/n` in `Sets`. Its parameters are typed terms, never strings. What the object is, is fixed
here by `declaration`; an implementation registered for an operation on it returns an opaque value
of the declared result type, and nothing it supplies about that value is consulted. -/
structure ObjectRefinement where
  /-- The object this one refines, in the target category of `edge`. -/
  base : ObjectId
  /-- The structural route forgetting the refinement: a nonempty chain of structural steps from
  this object's category to the base's. -/
  route : Array EdgeRef
  /-- `∀ params, route.obj (declaration params) ≅ base.declaration params`; its domain is checked
  to be the image along the route. -/
  identification : Lean.Name
  deriving Repr

/-- A named object presented as the value of a registered functor, followed by a
structural route. The argument and comparison are families at exactly the object's
parameters; the comparison is an isomorphism in the object's category. This records
mathematical presentation, rather than recovering structure from a carrier match. -/
structure ObjectFunctorPresentation where
  functor : FunctorId
  argument : Lean.Name
  route : Array EdgeRef := #[]
  identification : Lean.Name
  deriving Repr

/-- A declared finite collection of coordinates of an object family. `arity` takes exactly
the object's parameters and returns `ℕ`; `projection` takes those same dependent parameters
and `i : Fin (arity params)`, and is a morphism from that exact object to its selected `i`th
component. This supplies binding projections without identifying objects by their carriers. -/
structure ObjectComponents where
  arity : Lean.Name
  projection : Lean.Name
  deriving Repr

structure ObjectEntry where
  id : ObjectId
  category : CategoryId
  declaration : Lean.Name
  /-- Its surface name in the language (`ℤ`, `Fin`, `ZMod`), applied to its parameters. An
  unrefined object's name is unique among unrefined objects. A refinement may share its base's
  name (`X in C`) or have a distinct explicit name for its selected structure. The actual
  underlying-object comparison is determined by `refines`, not by spelling. -/
  name : String
  /-- When this object is another one with more structure: `Fin(n)` in `FiniteSets` refines
  `Fin(n)` in `Sets` along the forgetful functor. Distinct selected structures can have distinct
  names while retaining presentations over the same base, e.g. `FinOrder(n)` and
  `ReverseFinOrder(n)` over the set `Fin(n)`. -/
  refines : Option ObjectRefinement := none
  /-- Additional surface forms selecting this exact mathematical object family. The reader
  owns their syntax; the registry owns which family they denote, including its chosen
  structure. A form is globally unique, so registration order never selects its meaning. -/
  notations : Array String := #[]
  /-- Its independently proved presentation as a functor value. -/
  functorPresentation : Option ObjectFunctorPresentation := none
  /-- A distinguished element `∀ params, 1 ⟶ obj params` that the language names by a bound
  variable: the variable `x` of `R[x]`; or a family of them `∀ params (i : Fin n), 1 ⟶ obj params`
  indexed below a numeral parameter (the variables `xᵢ` of `R[x₀, …, xₙ₋₁]`). -/
  generator : Option Lean.Name := none
  /-- How the elements of `obj params` act on arguments: `∀ params args, obj params × A ⟶ B`
  (a polynomial's evaluation `R[x] × A → A` at an `R`-algebra `A`). -/
  application : Option Lean.Name := none
  /-- Declared finite components, used when a bound argument is destructured. -/
  components : Option ObjectComponents := none
  /-- The constants: a monomorphism `∀ params, p ⟶ obj params` from the underlying set of the
  object's first set or structured object parameter `p` (the constant polynomials
  `R ↪ R[x]`, `R ↪ R[x₀, …, xₙ₋₁]`, with `R` an object of commutative rings). -/
  constants : Option Lean.Name := none
  /-- The object as a subobject: a monomorphism `∀ params, obj params ⟶ B` into a registered object
  (the units `Mˣ ↪ M`, the finite subsets of `X` in `𝒫(X)`). -/
  inclusion : Option Lean.Name := none
  /-- How an element of a registered object `B` is established to lie in this subobject of it:
  `∀ params (x : B) (h : P x), 1 ⟶ obj params`, the element `x` with the evidence `h` that it lies
  there (a matrix with an invertible determinant is a unit of `Matₙ(K)`). The evidence is
  established when a statement is read (LC-14); without it, `x` is not an element here. Each
  hypothesis is a proposition, or data with at most one value (`Subsingleton`), such as the
  inverse of a unit (`Invertible x`), which the element keeps so that it computes: the admitted
  element is determined by `x` alone. -/
  admission : Option Lean.Name := none
  /-- How the hypotheses of the admission are established for a given value: a declaration
  `evidence : Lean.Elab.Tactic.TacticM Unit` of `lean-categories`, written with the domain, run on
  each hypothesis `P x` of the admission at a closed value `x` of `B` when a statement is read.
  It is the only proof search a consumer of the catalogue performs for membership in this
  domain: that `2 ∈ ℚˣ`, that a polynomial is monic, that a map is smooth, is the domain's
  mathematics, never the language's (`lean-cas-dsl/specs/architecture.md`, "What must be
  impossible"). An admission without evidence admits nothing. -/
  evidence : Option Lean.Name := none
  deriving Repr

/-- A literal form of a registered category (CC-CALC): `type` is a Lean type of literal values with
decidable equality, and `denotation : type → C` sends each to the object of the category
`category` it denotes, e.g. `n ↦ n` and `ℵ₀ ↦ ℵ₀` in `Card`. A statement comparing a computed
value with a literal compares it with this denotation. -/
structure LiteralEntry where
  id : LiteralId
  category : CategoryId
  type : Lean.Name
  denotation : Lean.Name
  /-- How the images of literals under the catalogue's operations are evaluated to literals: a
  declaration `evaluation : Lean.Elab.Tactic.TacticM Unit` of `lean-categories`, `meta`, typed and
  validated as `ObjectEntry.evidence` is. Run on a statement about images of literals, it rewrites
  each such image to the literal it equals, by theorems of the domain, so that the statement
  becomes one between literals, decided on the literal type. It is the only rewriting a consumer
  of the catalogue performs to evaluate literals of this form. -/
  evaluation : Option Lean.Name := none
  deriving Repr

/-- The numerals of registered objects (LC-15): `declaration : ∀ params (k : ℕ) (obligations),
1 ⟶ X` names the element `k` of `X` as the image of `k` under a universal map. With `over := some C`,
its first explicit parameter is an object `R` of the category `C` and `X` is `R`'s underlying set:
the image of `k` under the map out of `C`'s initial object (`ℕ → S` in semirings, `ℤ → R` in
rings), for every object of `C` and so for every named set refined in `C`. Without it, it names the
points of the object its declaration lands in, those points being numerals themselves (`k ∈ ℕ`,
the position `k` of `Fin n`), and of no other object: that a Lean definition of another object
unfolds to the same type (`ZMod (m + 1)` is `Fin (m + 1)`) does not make the points of one points
of the other; they are related only by the catalogue's maps (`Fin n ↪ ℤ/n`). Its explicit `Prop` parameters are obligations on `k` (`k < n`): they are established
when a statement is read, or the statement is invalid; a numeral never denotes nothing. -/
structure NumeralEntry where
  id : LiteralId
  over : Option CategoryId := none
  declaration : Lean.Name
  deriving Repr

/-- The graph literals of a registered category's morphisms: `denotation` sends a finite list of
pairs of elements `l : List (X × Y)` whose first components list every element of `X` exactly once
to the morphism `X ⟶ Y` with that graph. In `Sets`, `{0 ↦ 1, 1 ↦ 0} : Fin 2 → Fin 2`. -/
structure GraphLiteralEntry where
  id : LiteralId
  category : CategoryId
  denotation : Lean.Name
  deriving Repr

/-- The finite-subset literals of a registered power object `𝒫` of `Sets`: `type` is a family
`T : Type → Type` of Lean types of literal values, with decidable equality at every `X` with
decidable equality, and `denotation : ∀ X [DecidableEq X], T X → (1 ⟶ 𝒫 X)` sends a literal to the
element of `𝒫 X` it denotes, `{a₁, …, aₙ} ↦ {a₁, …, aₙ} ⊆ X`. Equality of literals is equality of
the subsets they denote, so that a statement comparing a computed subset with a literal compares
literals. One literal form per power object. -/
structure SubsetLiteralEntry where
  id : LiteralId
  powerObject : PowerObjectId
  type : Lean.Name
  denotation : Lean.Name
  /-- How the images of literals under the catalogue's operations are evaluated to literals: a
  declaration `evaluation : Lean.Elab.Tactic.TacticM Unit` of `lean-categories`, `meta`, typed and
  validated as `ObjectEntry.evidence` is. Run on a statement about images of literals (the
  Boolean-algebra operations of `𝒫 X`, the cardinality functor), it rewrites each such image to
  the literal it equals, by theorems of the domain, so that the statement becomes one between
  literals, decided on the literal type (`decide`). It is the only rewriting a consumer of the
  catalogue performs to evaluate literals of this form. -/
  evaluation : Option Lean.Name := none
  deriving Repr

/-- Stable id of a binding operator, e.g. `bind.sets.limit`. -/
structure BinderId where
  raw : String
  deriving DecidableEq, Repr, Hashable

instance : Inhabited BinderId := ⟨⟨""⟩⟩

/-- A binding operator of a registered category (`lean-cas-dsl/specs/binders.md`): a notation that
binds a variable `t`, forms the map `t ↦ e`, and applies an operation to it (`∫_{a}^{b} e dt`,
`lim_{t → a} e`, `∑_{t ∈ A} e`).
* `operation : ∀ params, M params ⟶ Y params` is a morphism family of `category` whose source is a
  registered object `M` of maps `D params → Y params` the operation is total on, with an admission
  and its evidence (continuous maps, maps convergent at `a`, summable families). The notation's
  `k` arguments are the family's last `k` explicit parameters that are objects or morphisms, in
  order (type parameters come before them): a point
  `1 ⟶ X` (a bound, the point of a limit, a finite subset) or an object (an index set).
* `domain : ∀ params, D params`, with exactly the operation's parameters, is the object the bound
  variable ranges over; it may depend on the arguments (`ℝ ∖ {a}` for `lim_{t → a}`).

A notation may have several rows; the arguments of a statement decide which one reads it. -/
structure BinderEntry where
  id : BinderId
  category : CategoryId
  token : String
  operation : Lean.Name
  domain : Lean.Name
  deriving Repr

/-- How an inclusion's dependent signature selects its endpoint families. -/
inductive InclusionParameterization
  /-- Both families receive the full common parameter telescope. -/
  | shared
  /-- The declared arrow supplies each endpoint's actual parameters and obligations. -/
  | dependent
  deriving DecidableEq, Repr, Inhabited

/-- A registered inclusion of named objects of one category, `sub ⊆ super`: a monomorphism
`declaration : ∀ params, sub params ⟶ super params` with `mono : ∀ params, Mono (declaration
params)`. Shared parameterization applies both families to the common telescope.
Dependent parameterization retains the actual endpoint applications in the declaration, including
conditional proof binders and selected fixed structures. -/
structure InclusionEntry where
  id : InclusionId
  category : CategoryId
  sub : ObjectId
  super : ObjectId
  parameterization : InclusionParameterization := .shared
  declaration : Lean.Name
  mono : Lean.Name
  deriving Repr

/-- A named operation is the restriction of `base` along a structural route. The identification
proves equality of the two operations on each object of the more structured category. -/
structure OperationRefinement where
  base : OperationId
  route : Array EdgeRef
  identification : Lean.Name
  deriving Repr

/-- An element operation of a registered category `C` whose objects refine sets:
`declaration : ∀ params X, P X ⟶ A X` in `Sets`, natural in `X`, where `P X` is the
operation's actual fixed operand product. A binary source may be `U X × U X`, or a
heterogeneous product such as `R × U X` for scalar action on an `R`-module. A unary source
has one operand; a nullary source is terminal. Unless `result` selects another object,
`A X` is the underlying set `U X`. The checked declaration retains each operand's selected
parameters and structure. Its surface name is the language's operator (`+`, `·`, `-`, `•`).

This row binds that name on the complete selected owner category. The binding key is the
surface name alone: a validated owner has at most one row of a given name. Arity and numeral
parameters belong to that binding's signature and cannot be used to skip it. Inherited lookup
stops at the first explicit binding on each structural path, including classifier-forget and
functorial-constructor paths. A farther binding cannot replace a selected one. Incomparable
surviving bindings remain distinct unless accepted comparison data establishes agreement of
their complete transported operations, with the exact operand and result structures. Neither
equal carriers nor equal values at particular arguments identifies two bindings. This is a
scoped name binding, not a precedence ordering of categories or registration rows. -/
structure OperationEntry where
  id : OperationId
  category : CategoryId
  name : String
  arity : Nat
  declaration : Lean.Name
  /-- The set the operation lands in, when it is not the underlying set: `Ω` for a relation
  (`≤ : X × X → Ω`). -/
  result : Option ObjectId := none
  /-- The number of numeral parameters the declaration takes after the object (`x^k`: one). -/
  numerals : Nat := 0
  /-- Preserve a public operation identity while identifying it with its general owner. -/
  refines : Option OperationRefinement := none
  deriving Repr

/-- A power object of `Sets` in the sense of elementary topos theory (Mac Lane–Moerdijk, *Sheaves
in Geometry and Logic*, IV.1): the family `object : X ↦ 𝒫 X`, the truth values `omega` with their
element `truth : 1 → Ω`, and at each `X`
* `member : X × 𝒫 X ⟶ Ω`, membership;
* `transpose : (X ⟶ Ω) → (1 ⟶ 𝒫 X)`, the subset a predicate classifies;
* `extent : (A : 1 ⟶ 𝒫 X) → {x : X // x ∈ A} ⟶ X`, the selected inclusion;
* `empty : 1 ⟶ 𝒫 X` and `singleton : X ⟶ 𝒫 X`, and `union`, the name of the operation `∪` on
  the refinement of `𝒫 X`, from which finite subsets `{x₁, …, xₙ}` are formed;
* `terminal : X ⟶ 1`, through which a global element is a generalized one at a stage `X`;
* `image : (X ⟶ Y) → (1 ⟶ 𝒫 Y)`, the image of a map. -/
structure PowerObjectEntry where
  id : PowerObjectId
  object : ObjectId
  omega : ObjectId
  truth : Lean.Name
  /-- The selected global point of the terminal source of `truth`. Consumers use this
  declaration when extracting a value from a global element; no numeral or representation
  of the terminal object is part of the language or computational contract. -/
  point : Lean.Name
  member : MorphismId
  transpose : Lean.Name
  extent : MorphismId
  empty : Lean.Name
  singleton : Lean.Name
  terminal : Lean.Name
  image : MorphismId
  inverseImage : MorphismId
  transposeAt : MorphismId
  /-- The whole direct-image action:
  `∀ (X Y : Sets) (f : X ⟶ Y), 𝒫 X ⟶ 𝒫 Y`.
  A generalized subset `A : S ⟶ 𝒫 X` composes with it without losing its original stage `S`.
  This is separate from `image`, whose result is a global image of the entire domain. -/
  directImage : Lean.Name
  /-- The checked direct-image/preimage adjunction on subset inclusion. -/
  imagePreimageAdjunction : Lean.Name
  union : String
  deriving Repr

/-- A named morphism family of a registered category: `declaration : ∀ params, X ⟶ Y`, with its
surface name in the language (`rev`), unique among the category's objects and morphisms. -/
structure MorphismEntry where
  id : MorphismId
  category : CategoryId
  name : String
  declaration : Lean.Name
  deriving Repr

/-- A cell row (CC-CALC, CC-COHERE): a natural transformation `declaration : L ⟶ R` (or, when `invertible`,
a natural isomorphism `L ≅ R`) between the composites `L`, `R` of the registered functors along
`left` and `right` (the identity of `source` when empty). The cell is Mathlib's; the row names it
so that it can be composed, whiskered and realized. An invertible cell between two distinct
structural routes identifies them (a comparison): a call reached along either runs on the route the
cell's direction designates, and its component carries data between the two. -/
structure CellEntry where
  id : NaturalTransformationId
  source : CategoryExpr
  target : CategoryExpr
  left : Array EdgeRef
  right : Array EdgeRef
  declaration : Lean.Name
  invertible : Bool := false
  deriving Repr

/-- A property presentation row (CC-PROP): the surface name `name` of the registered classifier
`classifier`, which alone owns the property's meaning. With `receiver := some A` it is an alias
available only on `A` (e.g. `is_abelian` on groups for commutativity of the multiplicative port,
#53 §12); it adds no meaning. -/
structure PropertyEntry where
  id : PropertyId
  name : String
  classifier : ClassifierId
  receiver : Option CategoryExpr := none
  deriving Repr

/-- The kind of one argument of a typed category constructor. -/
inductive ConstructorArgKind
  | category
  | object
  | functor
  deriving DecidableEq, Repr, Inhabited

/-- A typed category constructor (#54 §1): its argument signature and the Lean definition that is
its semantics. A category whose expression is `.construct id args` must be definitionally
`semantics` applied to the registered denotations of `args`. -/
structure ConstructorEntry where
  id : ConstructorId
  signature : Array ConstructorArgKind
  semantics : Lean.Name
  /-- For a unary category constructor that is functorial, its action on functors
  (`F : C ⥤ D` to `semantics C ⥤ semantics D`), e.g. `Functor.mapArrow` for `Arr`.
  The category parameters precede the explicit inputs, in source-to-target order `C, D`. -/
  functorialAction : Option Lean.Name := none
  /-- Action on a natural isomorphism `F ≅ G`, with result
  `functorialAction F ≅ functorialAction G`, with category parameters `C, D`. -/
  comparisonAction : Option Lean.Name := none
  /-- The comparison from the image of an identity functor to the identity on the
  constructed category: `functorialAction (𝟭 C) ≅ 𝟭 (semantics C)`. -/
  identityComparison : Option Lean.Name := none
  /-- The comparison from the image of a composite to the composite of the images:
  `functorialAction (F ⋙ G) ≅ functorialAction F ⋙ functorialAction G`,
  with category parameters `C, D, E` for `F : C ⥤ D` and `G : D ⥤ E`. -/
  compositionComparison : Option Lean.Name := none
  deriving Repr

/-- Named category registry row. -/
structure NamedCategoryEntry where
  id : CategoryId
  declaration : Lean.Name
  expression : CategoryExpr
  /-- Elaborated witness tying this expression to the declared category. -/
  realization : Lean.Name
  /-- Typed pullback witness required when the expression is a refinement. -/
  refinementRealization : Option Lean.Name := none
  /-- Its surface name in the language (`Sets`, `Groups`), or empty if the language does not name
  it. Names are unique among categories. -/
  name : String := ""
  deriving Repr, Inhabited

/--
A parameterized category family, distinct from any selected category node.

The typed realization supplies the parameter data and its category-valued fibre.
The registry records transport orientation separately.
-/
structure CategoryFamilyEntry where
  id : CategoryFamilyId
  schema : CategoryFamilySchema
  realization : Lean.Name
  transport : Lean.Name
  transportSemantics : CategoryFamilyTransportSemantics
  deriving Repr, Inhabited

/-- Classifier registry row. -/
structure ClassifierEntry where
  id : ClassifierId
  declaration : Lean.Name
  host : CategoryExpr
  realization : Lean.Name
  deriving Repr, Inhabited

/-- A typed functor declaration, with expression endpoints checked by Lean. -/
structure FunctorEntry where
  id : FunctorId
  source : CategoryExpr
  target : CategoryExpr
  declaration : Lean.Name
  realization : Lean.Name
  expression : FunctorExpr source target
  /-- Whether this functor sends an object to its *underlying* object (a forgetful functor,
  an inclusion, a fibre inclusion `ι_R : Mod_R → ∫ Mod`): the only kind of registered functor
  along which methods are inherited (#53 §8, CC-UNIFORM). Not structural: construction functors
  (base change, change of values, reindexing along a parameter morphism), which need data the
  receiver does not carry, and a fibration's projection to its base or value parameters
  (`∫ Mod → Ring`, `Bil → ∫ Mod` by values), which reads a parameter of the object rather than
  an object it *is*: a module is not a ring, so it must not inherit the ring's cardinality. -/
  structural : Bool := false
  /-- The name of the functor in the surface language; empty when the language has no name for
  it. -/
  name : String := ""
  deriving Repr

/-- Identifier of a directly applied, parameterized construction. -/
structure ConstructionId where
  raw : String
  deriving DecidableEq, Repr, Hashable

/-- A selected isomorphism between named object families. Its dependent signature
retains all parameters at both endpoints and any hypotheses on the comparison.
It never identifies the presentations by equality. -/
structure PresentationComparisonEntry where
  id : NaturalTransformationId
  name : String
  source : ObjectId
  target : ObjectId
  declaration : Lean.Name
  /-- Optional domain-owned proof procedure for the selected comparison’s point action,
  in either direction. It rewrites or proves the actual goal using intrinsic mathematical laws;
  it supplies no alternative comparison, endpoint, coefficient structure, or equality test.
  Validated as a `meta` declaration of type `Lean.Elab.Tactic.TacticM Unit`. -/
  evaluation : Option Lean.Name := none
  deriving Repr

/-- A category-sensitive family of functors. Its full dependent Lean signature
specifies the selected category, functor, base parameters, and source category.
It is applied directly at these arguments, never inherited along structural routes.
For example `∀ C : Cat, Core(C) ⥤ Grp` is the one generic automorphism construction. -/
structure ConstructionEntry where
  id : ConstructionId
  name : String
  declaration : Lean.Name
  target : CategoryExpr
  deriving Repr

/-- Opaque category with typed structural ports. -/
structure StructuralPortEntry where
  id : OpaquePortId
  source : CategoryExpr
  target : CategoryExpr
  declaration : Lean.Name
  realization : Lean.Name
  provenance : String
  deriving Repr, Inhabited

structure OpaqueCategoryEntry where
  id : CategoryId
  declaration : Lean.Name
  realization : Lean.Name
  ports : Array StructuralPortEntry
  reason : String
  deriving Repr, Inhabited

end CasCatalogue
