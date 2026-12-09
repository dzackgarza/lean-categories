# Data model: registry additions

The schema is `Catalogue/Registry/Entry.lean` and `Catalogue/Registry/Computation.lean`. Each
addition extends an existing entry or adds one; no field copies a meaning that another holds
(constitution M7).

| Entity | Change | Fields | Validation | Requirement |
| --- | --- | --- | --- | --- |
| `ComputationRef` | two constructors | `application (object : ObjectId)`, `binder (id : BinderId)` | the object row has `application`; the binder row exists | FR-003, FR-012 |
| `OperationEntry`, method and morphism rows | new field | `result : ResultKind` | `choice` requires a `ChoiceFibre` | FR-017 |
| `ChoiceFibre` | new | `family` (a family or classifier $p : E \to C$), `admissible` (proposition on a candidate), `continuation` (dependent type of later constructions) | the family is registered; the input lies in its base | FR-017 |
| `obj.sets.fin` | rows of existing fields | `inclusion` ($\operatorname{Fin} n \hookrightarrow \mathbb N$), `admission` (`finPoint`), `evidence` ($k < n$); the numeral row `num.sets.fin` is deleted | the evidence is a registered procedure | FR-004 |
| `NumeralEntry` | docstring | numerals are images of initial maps only | no numeral row has a proposition parameter | FR-004, FR-051 |
| `GraphLiteralEntry` | new field | `evidence : Name` | a registered procedure | FR-004 |
| `LiteralEntry` | new field | `closing : Name` | a registered procedure | FR-004 |
| `PropertyEntry` | new field | `evidence : Name` | a registered procedure | FR-015 |
| Rows declaring written forms (including morphisms, methods and constructions) | new field | `notation : Option NotationForm` | not the function-call form of `name`; unique per owner | FR-008, FR-010, FR-039, FR-043, FR-046 |
| `NotationForm` | new | Ordered written tokens and typed argument slots of the declaration, including binder slots where the declaration binds an index; prefix, infix, postfix and delimited forms are particular patterns | Tokens are non-empty; slots refer to the existing typed arguments and binder scope | FR-008 |
| `LimitEntry` | new field | `objectNames : Array (String × Name)` | each name denotes an object of the shape; names distinct | FR-014 |
| `ConstructorEntry` | new field | `role : ConstructorRole` | one row per role | FR-016 |
| `ConstructorRole` | new | `arrow`, `core`, `slice`, `coslice`, `elements`, `subobjects`, `functorCategory`, `opposite`, each with its universal data | data natural in $C$ | FR-016 |
| `ReadingEntry` | new | `source`, `target`, `map`, `identification` | the map is a registered row or route | FR-011 |
| cells | new rows | `cell.sets.whole_subset.domain`, `cell.rings.additive_monoid.routes`, the order cells, the core naturality cell | invertible where stated | FR-001, FR-002, FR-016, FR-019 |
| structural edges | derived edge | $\mathrm{refine}(B, c) \to B$ for each category row with a `refine` expression | a functor row equal to a derived edge is refused | FR-025 |
| functor rows | new structural rows | the underlying set of crystals and of topological spaces, schemes to spaces, ideals to submodules, forms to their modules, modules over commutative rings to modules over rings, cusps to their lattices, the lattice inclusions | each sends an object to its underlying object | FR-022 to FR-024, FR-026 to FR-031 |
| `PowerObjectEntry` | replace declaration fields by required row references and register adjunction | `member extent image inverseImage transposeAt : MorphismId`; `directImage imagePreimageAdjunction : Lean.Name` required (no default); `id object omega truth point transpose empty singleton terminal union` unchanged | five same-category rows resolve and satisfy the full dependent signatures in plan FR-005; adjunction has the exact quantified type for the resolved actions | FR-005 |
| `ConstructionEntry` | new parameter kind | a category parameter $\mathcal C$; method shape `intrinsic` (resolved at the receiver's category) | never inherited along a structural functor | FR-051 |
| `ObjectFunctorPresentation` | extension | a value under a composite $U \circ F$ with its identification theorem | cites a proved declaration | FR-051 |
| totality table | new (`Reg/Totality.lean`) | the Mathlib functions that totalize off their domain, with their domains | a row unfolding to one on a wider domain is refused | FR-051 |

The written patterns bind the existing declaration parameters, not additional semantic
arguments. `X in C/Y` has the object and slice context slots (the selected arrow is
required by FR-010); `ℤ/n in Modules(ℤ)` has the modulus slot and fixed module context;
`(a)` has the generator slot in its ring context. The truncated-series form in FR-039
has the bound index, truncation order, coefficient family and variable slots; the two
occurrences of the truncation order refer to the same argument. The declaration gives
meaning and typing; the notation index supplies candidate rows, not a second parser or
authority.
