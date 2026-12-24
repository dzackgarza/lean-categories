# Interface: rankings, product traversal, frames

This file states every public declaration of feature 011 with its Lean signature, its mathematical meaning and its laws. Task records refer to a section of this file by its title. A declaration is marked with the task that writes it, or with *existing* when it is in the repository already. A task may add private lemmas; it may not change a signature given here.

Conventions.

- `open CategoryTheory`. Names without a namespace are in `LeanCategories.Foundation` (sections `Rankings`, `Product traversal`, `Finite support`, `Rationals`) or in `LeanCategories.Modules` (sections `Framed modules`, `Cells between forgetful routes`, `Polynomials`), unless the full name is written.
- Everything is in `Type`, universe level 0, unless a universe is written. The registered operations `nth` and `indexOf` are stated at level 0 today.
- `[n]` is the set `{0, …, n − 1}`, in Lean `Fin n`. A *position* is a natural number.
- A theorem marked "by evaluation" is proved by `decide`, `decide +kernel`, `norm_num` or `simp` and never by `native_decide`, because `native_decide` adds an axiom outside the permitted set `propext`, `Classical.choice`, `Quot.sound`.
- A definition is computable unless `noncomputable` is written. The computable ones are evaluated by `#eval`, and expected values of tests come from them. A file that starts with `module` and evaluates a definition of another file has the line `public meta import` for that file next to the `public import`; a file without `module` needs only the `import`.
- `universe u v` is declared where `Type u` or `Type v` occurs. A file that writes `∑` over `Fin n` imports `Mathlib.Algebra.BigOperators.Fin`.
- The named enumerated sets and their constructions (`rankedFinStd`, `rankedIntegers`, `rankedRationals`, `RankedSet.power`, `RankedSet.finSupp`, `RankedSet.finSuppOf`) are written as `abbrev`. Then the carrier unfolds in instance search: numerals such as `(-41 : ℤ)` are elements of `rankedIntegers.carrier`, a tuple or a finitely supported function is applied to an index, and `decide` finds the decidable equality of the carrier.
- A term whose type is a carrier (`X.carrierObj`, `(E.transport c).carrier`) and a term of the type that it unfolds to are equal in type only by unfolding. Then `rw` often does not find the pattern. The proofs use the laws as terms: `Eq.trans`, `congrArg`, `(Equiv.eq_symm_apply _).mp`, `RankedSet.indexOf_injective`.

## Rankings

### The mathematical object

An **enumerated set** is a triple `(X, N, e)`: a set `X`, an `N` in `ℕ ∪ {∞}`, and a bijection `e` from `{k ∈ ℕ | k < N}` to `X`. For `N = ∞` the domain is all of `ℕ`. The inverse of `e` is the *rank* `r`. Every element occurs exactly once and no position below `N` is skipped, so `N` is the cardinality of `X`. The bijection is chosen data. The statement that some bijection exists is a property of `X`, namely countability.

Three categories have these sets as objects or as images of objects. They have different morphisms and different content.

| Category | Objects | Morphisms | Owner |
|---|---|---|---|
| `CountableSetCat` | sets that are countable (a property) | all functions | existing |
| `EnumeratedSetCat` | sets with a chosen `Encodable` structure: an injection `encode : X → ℕ` with a partial inverse; the image may have gaps | all functions | existing |
| `RankedSet` | enumerated sets as defined above | all functions | T002 |

The category with one object for each ranked set and with the rank-preserving maps `f (e_X k) = e_Y k` is written by feature 013 (T003). It has its own type of objects, `structure EPSet where ranked : RankedSet`, and its own type of maps `EPHom`, because one type of objects cannot carry two categories. It is needed because `nth` is natural for rank-preserving maps and for no larger class: the exchange of the two elements of `[2]` is a bijection and sends the element at position 0 to the element at position 1.

### Realized positions (T001)

`EnumeratedSetCat`, `EnumeratedSetCat.of`, `homOfFun`, `homOfId`, `forget`, `indexMap`, `leMap`, `CountableSetCat`, `CountableSetCat.incl`, `enumeratedToCountable`, `RankingData` and `SelectedOrderType` are existing (`LeanCategories/Foundation/Sets.lean`).

A position `m` is *realized* by `X` when it is `encode x` for some `x`. `Encodable.decode` may return a value at a position outside the image of `encode`; `Encodable.decode₂` returns `x` exactly at `encode x`. The present definition of `realizedPositions` uses `decode`, and then `indexMap (nthMap p) = p` fails for a general object. T001 replaces `decode` by `decode₂`.

```lean
namespace EnumeratedSetCat

abbrev realizedPositions (X : EnumeratedSetCat.{0}) : Type :=
  {m : ℕ // (@Encodable.decode₂ X.carrier X.enumeration m).isSome}

/-- The element at a realized position. -/
def nthMap (X : EnumeratedSetCat.{0}) : of (realizedPositions X) ⟶ X :=
  homOfFun fun p => (@Encodable.decode₂ X.carrier X.enumeration p.val).get p.property
theorem nthMap_apply (X : EnumeratedSetCat.{0}) (p : realizedPositions X) :
    (nthMap X).hom p = (@Encodable.decode₂ X.carrier X.enumeration p.val).get p.property

instance decidableRealized (X : EnumeratedSetCat.{0}) (m : ℕ) :
    Decidable (@Encodable.decode₂ X.carrier X.enumeration m).isSome

theorem realized_encode (X : EnumeratedSetCat.{0}) (x : X.carrier) :
    (@Encodable.decode₂ X.carrier X.enumeration (X.enumeration.encode x)).isSome

theorem nthMap_indexMap (X : EnumeratedSetCat.{0}) (x : X.carrier) :
    (nthMap X).hom ⟨X.enumeration.encode x, realized_encode X x⟩ = x

theorem indexMap_nthMap (X : EnumeratedSetCat.{0}) (p : realizedPositions X) :
    (indexMap X).hom ((nthMap X).hom p) = p.val

theorem nthMap_injective (X : EnumeratedSetCat.{0}) : Function.Injective (nthMap X).hom

end EnumeratedSetCat
```

Laws. `nthMap` and `indexMap` are inverse bijections between the realized positions and the carrier. Consequently no element occurs at two positions. The proofs use Mathlib `Encodable.mem_decode₂` and `Encodable.decode₂_encode`. `nthMap` is marked `noncomputable` today; with the value above it is computable.

`RankingData.toEncodableFin` and `toEncodableNat` turn a ranking into an encoding without gaps. T001 adds their `decode₂` forms:

```lean
namespace RankingData
theorem toEncodableFin_decode₂_of_lt {X : Type u} {n : ℕ} (r : RankingData X (Fin n)) {m : ℕ} (h : m < n) :
    @Encodable.decode₂ X r.toEncodableFin m = some (r.unrank ⟨m, h⟩)
theorem toEncodableFin_decode₂_isSome_iff {X : Type u} {n : ℕ} (r : RankingData X (Fin n)) (m : ℕ) :
    (@Encodable.decode₂ X r.toEncodableFin m).isSome ↔ m < n
theorem toEncodableNat_decode₂ {X : Type u} (r : RankingData X ℕ) (m : ℕ) :
    @Encodable.decode₂ X r.toEncodableNat m = some (r.unrank m)
end RankingData
```

### Ranked sets (T002)

```lean
def SelectedOrderType.Index : SelectedOrderType → Type
  | .finite n => Fin n
  | .omega    => ℕ
/-- The order of `Fin n` or of `ℕ`, by cases on the shape; `RankingData` needs it. -/
instance (s : SelectedOrderType) : LinearOrder s.Index :=
  match s with
  | .finite n => inferInstanceAs (LinearOrder (Fin n))
  | .omega    => inferInstanceAs (LinearOrder ℕ)
def SelectedOrderType.Index.val : {s : SelectedOrderType} → s.Index → ℕ

/-- An enumerated set: carrier, order type of the positions, and the bijection. -/
structure RankedSet where
  carrier : Type
  shape   : SelectedOrderType
  ranking : RankingData carrier shape.Index

namespace RankedSet

/-- The initial segment of positions of `E`. -/
abbrev Index (E : RankedSet) : Type := E.shape.Index
/-- The element at an index. -/
def nthAt (E : RankedSet) (i : E.Index) : E.carrier := E.ranking.unrank i

/-- `k` is a position of `E`: `k < n` for shape `finite n`, always for shape `omega`. -/
def realized (E : RankedSet) (k : ℕ) : Prop
instance (E : RankedSet) (k : ℕ) : Decidable (E.realized k)

/-- The element at position `k`. -/
def nth (E : RankedSet) (k : ℕ) (h : E.realized k) : E.carrier
/-- The rank of `x`. -/
def indexOf (E : RankedSet) (x : E.carrier) : ℕ := (E.ranking.rank x).val

theorem realized_indexOf (E : RankedSet) (x : E.carrier) : E.realized (E.indexOf x)
theorem indexOf_nth (E : RankedSet) (k : ℕ) (h : E.realized k) : E.indexOf (E.nth k h) = k
theorem nth_indexOf (E : RankedSet) (x : E.carrier) : E.nth (E.indexOf x) (E.realized_indexOf x) = x
theorem nth_injective (E : RankedSet) {j k : ℕ} (hj : E.realized j) (hk : E.realized k)
    (h : E.nth j hj = E.nth k hk) : j = k
theorem indexOf_injective (E : RankedSet) : Function.Injective E.indexOf
theorem nth_val (E : RankedSet) (i : E.Index) (h : E.realized i.val) : E.nth i.val h = E.nthAt i

/-- `nth` commutes with every rank-preserving map. -/
theorem map_nth {E F : RankedSet} (f : E.carrier → F.carrier)
    (hf : ∀ x, F.indexOf (f x) = E.indexOf x) (k : ℕ) (h : E.realized k) :
    ∃ h' : F.realized k, f (E.nth k h) = F.nth k h'

end RankedSet
```

Laws. `indexOf` and `nth` are inverse bijections between the carrier and the realized positions; this is the bijection of the definition written on natural numbers. The hypothesis `h` of `nth` is needed because there is no element at a position outside the segment, and no default value is returned.

The comparison with the category of enumerated sets, where the operations are registered:

```lean
namespace RankedSet

/-- The encoding of a ranking, by cases on the shape. -/
@[instance_reducible]
def encodableOf {X : Type} : (s : SelectedOrderType) → RankingData X s.Index → Encodable X
  | .finite n, r => RankingData.toEncodableFin (n := n) r
  | .omega, r => RankingData.toEncodableNat r
/-- The same carrier with the encoding of the ranking. -/
def toEnumerated (E : RankedSet) : EnumeratedSetCat.{0} :=
  @EnumeratedSetCat.mk E.carrier (encodableOf E.shape E.ranking)

/-- Morphisms of ranked sets are all functions: the category structure induced by `toEnumerated`. -/
instance : Category RankedSet
def enumeratedFunctor : RankedSet ⥤ EnumeratedSetCat.{0}
instance : enumeratedFunctor.Full
instance : enumeratedFunctor.Faithful

theorem toEnumerated_carrier (E : RankedSet) : E.toEnumerated.carrier = E.carrier
theorem realized_iff (E : RankedSet) (k : ℕ) :
    E.realized k ↔ (@Encodable.decode₂ E.toEnumerated.carrier E.toEnumerated.enumeration k).isSome
theorem indexOf_eq_indexMap (E : RankedSet) (x : E.carrier) :
    (EnumeratedSetCat.indexMap E.toEnumerated).hom x = E.indexOf x
theorem nth_eq_nthMap (E : RankedSet) (k : ℕ) (h : E.realized k) :
    (EnumeratedSetCat.nthMap E.toEnumerated).hom ⟨k, E.realized_iff k |>.mp h⟩ = E.nth k h

end RankedSet
```

The cases on the shape are made in the encoding only. The carrier of `E.toEnumerated` is then `E.carrier` by `rfl` for a variable `E`, and `indexOf_eq_indexMap` and `nth_eq_nthMap` typecheck.

Meaning. `enumeratedFunctor` identifies ranked sets with the enumerated objects whose encoding has no gap. It is fully faithful because both categories have all functions as morphisms.

The two basic objects:

```lean
/-- `Fin n` with the increasing ranking: the element `i` has rank `i`. -/
abbrev rankedFinStd (n : ℕ) : RankedSet := ⟨Fin n, .finite n, ⟨Equiv.refl (Fin n)⟩⟩
theorem rankedFinStd_indexOf (n : ℕ) (i : Fin n) : (rankedFinStd n).indexOf i = i.val
theorem rankedFinStd_realized (n k : ℕ) : (rankedFinStd n).realized k ↔ k < n

/-- The integers in the order 0, −1, 1, −2, 2, −3, …. -/
def intRanking : RankingData ℤ ℕ := ⟨Equiv.intEquivNat⟩
abbrev rankedIntegers : RankedSet := ⟨ℤ, .omega, intRanking⟩
theorem intRanking_ofNat (n : ℕ) : intRanking.rank (n : ℤ) = 2 * n
theorem intRanking_negSucc (n : ℕ) : intRanking.rank (Int.negSucc n) = 2 * n + 1
theorem intRanking_eq_denumerable : intRanking.rank = Denumerable.eqv ℤ
theorem card_eq (E : RankedSet) {n : ℕ} (h : E.shape = .finite n) : Nat.card E.carrier = n   -- in `RankedSet`
theorem infinite (E : RankedSet) (h : E.shape = .omega) : Infinite E.carrier                  -- in `RankedSet`
```

Values of `rankedIntegers`, all by evaluation: positions 0 to 7 hold 0, −1, 1, −2, 2, −3, 3, −4; the rank of 7 is 14, of −3 is 5, of −41 is 81, of 1000 is 2000.

### Transport of a ranking (T006)

```lean
namespace RankedSet
/-- The ranking of `E` carried back along a bijection onto its carrier. -/
def transport (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) : RankedSet :=
  ⟨Y, E.shape, ⟨c.trans E.ranking.rank⟩⟩
theorem transport_realized (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (k : ℕ) :
    (E.transport c).realized k ↔ E.realized k
theorem transport_indexOf (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (y : Y) :
    (E.transport c).indexOf y = E.indexOf (c y)
theorem transport_nth (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (k : ℕ) (h : E.realized k) :
    (E.transport c).nth k ((E.transport_realized c k).mpr h) = c.symm (E.nth k h)
theorem transport_refl (E : RankedSet) : E.transport (Equiv.refl E.carrier) = E
theorem transport_trans (E : RankedSet) {Y Z : Type} (c : Y ≃ E.carrier) (d : Z ≃ Y) :
    (E.transport c).transport d = E.transport (d.trans c)
end RankedSet
```

Meaning. For an enumerated set `(Y', N, e)` and a bijection `c : Y → Y'` the transported enumeration is `c⁻¹ ∘ e`; its rank is `r ∘ c`. The map `c` is then a rank-preserving isomorphism. The map must be a bijection: along a map that is not injective, two elements would receive one rank. The transported operations use only `c`, `c⁻¹` and the operations of `E`; nothing about the order of `E` is needed.

### Existence and choice (T007)

```lean
/-- Forgetting the enumeration and then the countability evidence gives the carrier. -/
theorem enumeratedToCountable_comp_incl :
    enumeratedToCountable.{u} ⋙ CountableSetCat.incl = EnumeratedSetCat.forget

/-- An encoding chosen for every countable set. -/
noncomputable def countableToEnumerated : CountableSetCat.{u} ⥤ EnumeratedSetCat.{u}
  -- objects: `@EnumeratedSetCat.mk X.obj (@Encodable.ofCountable X.obj X.property)`; maps: the same function
theorem countableToEnumerated_comp :
    countableToEnumerated.{u} ⋙ enumeratedToCountable = 𝟭 CountableSetCat
noncomputable def enumeratedToCountableCompIso :
    enumeratedToCountable.{u} ⋙ countableToEnumerated ≅ 𝟭 EnumeratedSetCat
theorem enumeratedToCountableCompIso_apply (E : EnumeratedSetCat.{u}) (x : E.carrier) :
    (enumeratedToCountableCompIso.hom.app E).hom x = x

/-- Every enumerated object of level 0 is isomorphic to a ranked set. -/
theorem RankedSet.enumeratedFunctor_essSurj : RankedSet.enumeratedFunctor.EssSurj
```

Meaning. The two categories are equivalent, because their morphisms ignore the encodings. The equivalence from right to left uses the axiom of choice: it chooses an encoding of each countable set and is not computable. It is therefore registered without a computation, and a countable set given only by the property has no computed element at position 0. The isomorphism in the third line has the identity function as each component; it does not preserve ranks.

What depends on the choice:

```lean
/-- A quantity that takes the same value for all encodings of a set is a quantity of countable sets. -/
theorem descends_of_encoding_independent {β : Type v} (Φ : EnumeratedSetCat.{u} → β)
    (h : ∀ (X : Type u) (e₁ e₂ : Encodable X),
      Φ (@EnumeratedSetCat.mk X e₁) = Φ (@EnumeratedSetCat.mk X e₂)) :
    ∃! Ψ : {X : Type u // Countable X} → β, ∀ E : EnumeratedSetCat.{u},
      Φ E = Ψ ⟨E.carrier, @Encodable.countable E.carrier E.enumeration⟩
theorem nat_card_encoding_independent (X : Type u) (e₁ e₂ : Encodable X) :
    Nat.card (@EnumeratedSetCat.mk X e₁).carrier = Nat.card (@EnumeratedSetCat.mk X e₂).carrier
/-- The element at position 0 is not such a quantity. -/
theorem nth_not_encoding_independent :
    ∃ r₁ r₂ : RankingData (Fin 2) (Fin 2), r₁.unrank 0 ≠ r₂.unrank 0
/-- A bijection need not commute with `nth`. -/
theorem nth_not_natural :
    ∃ f : Fin 2 ≃ Fin 2, f ((rankedFinStd 2).nth 0 (by decide)) ≠ (rankedFinStd 2).nth 0 (by decide)

/-- A finite ranked set as a finite set. -/
def RankedSet.toFintypeCat (E : RankedSet) {n : ℕ} (h : E.shape = .finite n) : FintypeCat.{0}
```

### Registry rows (T008)

`Rankings.rankedFin`, `rankedCountable` and `rankedOrdinal` are existing (`LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean`). The new declarations are in `CasCatalogue.Foundation.RankedConstructions`.

| Row | Kind | Surface name | Declaration |
|---|---|---|---|
| `cat.ranked_sets` | category | `RankedSets` | `rankedSetsCategory : LeanCategories.ObjCat.{1, 0} := Cat.of RankedSet` |
| `fun.sets.ranked_to_enumerated` | functor, structural | `RankedToEnumerated` | `RankedSet.enumeratedFunctor` |
| `fun.sets.countable_to_enumerated` | functor, no computation | none | `countableToEnumerated` |
| `fun.sets.enumerated_to_countable` | functor, existing; becomes structural | `EnumeratedToCountable` | `enumeratedToCountable` |
| `fun.sets.countable_to_sets` | functor, not structural | `CountableToSets` | `CountableSetCat.incl` |
| `fun.sets.enumerated_to_sets` | functor, not structural | `EnumeratedToSets` | `EnumeratedSetCat.forget` |
| `mor.enumerated_sets.of_function` | morphism, parameters `E`, `F`, `f` | `EnumeratedMap` | `enumeratedMap` |
| `obj.enumerated_sets.ranked_ordinal` | object, parameter `n` | `RankedFin` | `Rankings.rankedOrdinal` |
| `obj.enumerated_sets.ranked_fin` | object, existing | `RankedFinSet`, additional form `RankedFinite` | `Rankings.rankedFin` |
| `obj.enumerated_sets.ranked_integers` | object | `RankedIntegers` | `integersObj := rankedIntegers.toEnumerated` |
| `obj.enumerated_sets.ranked_power` | object, parameters `E : RankedSet`, `n` | `RankedProduct` | `powerObj E n := (E.power n).toEnumerated` |
| `obj.enumerated_sets.ranked_transport` | object, parameters `E`, `c` | `RankedTransport` | `transportObj E c := (E.transport c).toEnumerated` |
| `obj.enumerated_sets.realized_positions` | object, existing | `RealizedPositions` | gains `inclusion`, `admission`, `evidence`; the row moves from `Rankings.lean` to `RankedConstructions.lean`, because it names declarations of that file |
| `obj.sets.vectors` | object, existing | `Vec`, additional form `Tuples` | unchanged |

Each new object row carries `functorPresentation := some { functor := ⟨"fun.sets.ranked_to_enumerated"⟩, argument, identification }`, where `argument` gives the ranked set (`rankedFinStd n`, `rankedIntegers`, `E.power n`, `E.transport c`) at the same parameters and `identification` is an isomorphism whose underlying function is the identity. The presentation is what allows `RankedProduct(RankedIntegers(), 2)`: the parameter `E : RankedSet` receives the `argument` of the supplied object.

Two structural routes lead from enumerated sets to sets. One is the inclusion of the classifier `clf.sets.enumerated` itself. The other is `enumeratedToCountable`, then the forgetful functor of the classifier `clf.sets.countable`, which the registry has as a structural edge without a functor row. `fun.sets.countable_to_sets` has the expression `.classifierForget` of this classifier and gives the edge a surface name; `fun.sets.enumerated_to_sets` names the composite. Neither is marked structural, because the registry refuses a structural functor that is an existing structural composite. `enumeratedToCountable_comp_incl` states that the composite and `EnumeratedSetCat.forget` are equal. Feature 013 registers this equality as the cell `cell.enumerated_sets.carrier_routes` between the two routes.

The rows `ranked_ordinal`, `ranked_integers` and the existing row `obj.enumerated_sets.naturals` also have the field `refines`, with the bases `obj.sets.fin`, `obj.sets.integers` and `obj.sets.naturals`, the structural route above and identity isomorphisms. It says that the underlying set of `RankedFin(n)` is `Fin(n)`, that of `RankedIntegers()` is `ℤ`, and that a position is a natural number. The carrier of a power is `vectors E.carrier n`; its row has no `refines`, because the base would have another parameter.

```lean
/-- A function between the carriers as a map of enumerated sets. -/
def enumeratedMap (E F : EnumeratedSetCat.{0})
    (f : EnumeratedSetCat.forget.obj E ⟶ EnumeratedSetCat.forget.obj F) : E ⟶ F :=
  InducedCategory.homMk f
theorem forget_map_enumeratedMap (E F : EnumeratedSetCat.{0})
    (f : EnumeratedSetCat.forget.obj E ⟶ EnumeratedSetCat.forget.obj F) :
    EnumeratedSetCat.forget.map (enumeratedMap E F f) = f
```

The admission of a position:

```lean
noncomputable def positionsInclusion (X : EnumeratedSetCat.{0}) :
    Rankings.positionsObj X ⟶ Rankings.naturalsObj := EnumeratedSetCat.homOfFun Subtype.val
noncomputable def admitPosition (X : EnumeratedSetCat.{0}) (m : ℕ)
    (h : (@Encodable.decode₂ X.carrier X.enumeration m).isSome) :
    Rankings.rankedOrdinal 1 ⟶ Rankings.positionsObj X :=
  EnumeratedSetCat.homOfFun fun _ => ⟨m, h⟩
meta def positionEvidence : Lean.Elab.Tactic.TacticM Unit
```

`positionEvidence` decides the hypothesis `h` for a literal `m`: it rewrites with `RankedSet.realized_iff`, `transport_realized`, `power_realized_zero`, `power_realized_finite` and `power_realized_omega` and closes the remaining comparison of numerals. It fails at a position that is not realized. The two laws with a shape take `rfl` for it, and `norm_num` compares the numerals; `decide` on the hypothesis exceeds the recursion limit at the position 5000. For a position of the form `(EnumeratedSetCat.indexMap X).hom x` of an element `x` of the same object `X` it uses `EnumeratedSetCat.realized_encode`, so the position of an element is admitted without knowing its value. The tactic reads the form of the position first: `realized_encode` tried on a literal number exceeds the recursion limit too.

The derived operations on a transported ranking are whole-family derivations:

```lean
def transportNth (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) :
    Rankings.positionsObj (transportObj E c) ⟶ transportObj E c := EnumeratedSetCat.nthMap _
noncomputable def transportIndexOf (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) :
    transportObj E c ⟶ Rankings.naturalsObj := EnumeratedSetCat.indexMap _
```

They are the morphism rows `mor.enumerated_sets.transport_nth` and `mor.enumerated_sets.transport_index_of`. The derivation rows `derive.enumerated_sets.transport_nth` and `derive.enumerated_sets.transport_index_of` have the single prerequisites `.operation ⟨"op.enumerated_sets.ranked.nth"⟩` and `.operation ⟨"op.enumerated_sets.ranked.index_of"⟩`. Their plans are `c⁻¹` after `nth` of `E`, and `indexOf` of `E` after `c`; the correctness declarations are the equalities of families `transportNthPlan EnumeratedSetCat.nthMap = @transportNth` and `transportIndexOfPlan EnumeratedSetCat.indexMap = @transportIndexOf`, proved from `transport_nth`, `transport_indexOf`, `nth_eq_nthMap` and `indexOf_eq_indexMap`. No other primitive is needed for a transported ranking.

The namespace `CasCatalogue.Foundation.RankedConstructions.rankingLaws` collects the laws of the sections `Rankings` and `Product traversal` under one import. For each public theorem of the two sections it has one theorem with the same last name component and the same statement, proved by the original.

## Product traversal

There is one definition of the traversal of a power, and it belongs to the category of enumerated sets. Other categories use it through a comparison of carriers and never define an order.

### Tuples (T003)

```lean
abbrev tuples (X : Type u) (n : ℕ) : Type u := Fin n → X
def tupleComponent {X : Type u} {n : ℕ} (i : Fin n) : tuples X n → X := fun t => t i
/-- Apply a function in every component. -/
def tuplesMap {X Y : Type u} (n : ℕ) (f : X → Y) : tuples X n → tuples Y n := fun t i => f (t i)
/-- The power as a functor in the factor; its action on a function `f` is `tuplesMap n f`. -/
def tuplesFunctor (n : ℕ) : Type u ⥤ Type u
theorem tuples_ext {X : Type u} {n : ℕ} {s t : tuples X n}
    (h : ∀ i, tupleComponent i s = tupleComponent i t) : s = t
instance tuplesZeroUnique (X : Type u) : Unique (tuples X 0)
theorem tupleComponent_map {X Y : Type u} (n : ℕ) (f : X → Y) (t : tuples X n) (i : Fin n) :
    tupleComponent i (tuplesMap n f t) = f (tupleComponent i t)
```

Meaning. `tuples X n` is the set of functions from `[n]` to `X`, with the maps `tupleComponent i` as the projections of the product. `tuples X 0` has exactly one element for every `X`, also for empty `X`. `tuplesFunctor n` acts on all functions.

`CasCatalogue.Algebra.LinearAlgebra.vectors X n` (existing, row `obj.sets.vectors`) is the same family. `theorem tuples_eq_vectors (X : Type) (n : ℕ) : (tuples X n : SetsCat.{0}) = vectors X n := rfl` is placed in `LinearAlgebra.lean`. There is no second object row; `Tuples` is an additional surface form of `obj.sets.vectors`, whose `components` (arity and projection) already give the componentwise reading of a tuple literal.

### Shape, mixed radix and the count of tuples (T004)

```lean
def powerShape (s : SelectedOrderType) (n : ℕ) : SelectedOrderType :=
  match n, s with
  | 0,     _         => .finite 1
  | k + 1, .finite m => .finite (m ^ (k + 1))
  | _ + 1, .omega    => .omega

/-- Mixed radix with the last coordinate least significant. -/
def mixedRadix (m n : ℕ) : (Fin n → Fin m) ≃ Fin (m ^ n) :=
  (Equiv.arrowCongr Fin.revPerm (Equiv.refl (Fin m))).trans finFunctionFinEquiv
theorem mixedRadix_val (m n : ℕ) (a : Fin n → Fin m) :
    (mixedRadix m n a).val = ∑ i : Fin n, (a i).val * m ^ (n - 1 - i.val)
theorem mixedRadix_symm_val (m n : ℕ) (k : Fin (m ^ n)) (i : Fin n) :
    ((mixedRadix m n).symm k i).val = k.val / m ^ (n - 1 - i.val) % m
```

Mathlib `finFunctionFinEquiv` has value `∑ i, f i * m ^ i`, the first coordinate least significant; the reversal of the index makes the last coordinate least significant.

The number of tuples with a given sum, for the denumerable case:

```lean
/-- Number of tuples in `ℕⁿ` with sum less than `s`, for `n ≥ 1`. -/
def diagonalOffset (n s : ℕ) : ℕ := Nat.choose (s + n - 1) n
theorem length_antidiagonalTuple (n s : ℕ) [NeZero n] :
    (List.Nat.antidiagonalTuple n s).length = Nat.choose (s + n - 1) (n - 1)
theorem diagonalOffset_succ (n s : ℕ) [NeZero n] :
    diagonalOffset n (s + 1) = diagonalOffset n s + (List.Nat.antidiagonalTuple n s).length

/-- The largest `s` with `diagonalOffset n s ≤ k`. -/
def diagonalTotal (n k : ℕ) : ℕ := Nat.findGreatest (fun s => diagonalOffset n s ≤ k) k
theorem diagonalTotal_spec (n k : ℕ) [NeZero n] :
    diagonalOffset n (diagonalTotal n k) ≤ k ∧ k < diagonalOffset n (diagonalTotal n k + 1)
```

### The diagonal order (T005)

```lean
/-- Tuples of natural numbers by increasing sum, lexicographically inside one sum. -/
def diagonalRank (n : ℕ) [NeZero n] : (Fin n → ℕ) ≃ ℕ
theorem diagonalRank_apply (n : ℕ) [NeZero n] (a : Fin n → ℕ) :
    diagonalRank n a = diagonalOffset n (∑ i, a i)
      + (List.Nat.antidiagonalTuple n (∑ i, a i)).idxOf a
theorem diagonalRank_symm_apply (n : ℕ) [NeZero n] (k : ℕ) :
    ∃ h, (diagonalRank n).symm k =
      (List.Nat.antidiagonalTuple n (diagonalTotal n k))[k - diagonalOffset n (diagonalTotal n k)]'h
theorem diagonalRank_two (i j : ℕ) : diagonalRank 2 ![i, j] = (i + j) * (i + j + 1) / 2 + i
```

Meaning. For `a` in `ℕⁿ` with sum `s` the rank is the number of tuples with smaller sum plus the number of tuples with sum `s` that precede `a` lexicographically. The first number is `Σ_{t<s} C(t+n−1, n−1) = C(s+n−1, n)`. Mathlib `List.Nat.antidiagonalTuple n s` lists the tuples of sum `s` without repetition (`nodup_antidiagonalTuple`) in lexicographic order (`antidiagonalTuple_pairwise_pi_lex`), starting with `(0, …, 0, s)`. The hypothesis `n ≥ 1` is needed: `ℕ⁰` has one element and is not in bijection with `ℕ`. The search bound `k` in `diagonalTotal` is large enough because `C(s+n−1, n) ≥ s` for `n ≥ 1`.

The lexicographic order itself cannot be used for an infinite factor. In `ℕ²` the pair `(1, 0)` has infinitely many predecessors `(0, j)` and would have no finite position.

Values, by evaluation: `diagonalRank 2 ![14, 5] = 204`, `diagonalRank 2 ![1, 1] = 4`, `diagonalRank 3 ![2, 2, 2] = 71`, `diagonalRank 1 ![9] = 9`; `diagonalOffset 2 19 = 190`; `diagonalOffset 3 6 = 56`; `(mixedRadix 3 2 ![2, 1]).val = 7`; `(mixedRadix 3 2 ![1, 2]).val = 5`.

### The power of a ranked set (T005)

```lean
namespace RankedSet
/-- The ranking of a power, by cases on the exponent and the shape. -/
def powerRank {X : Type} : (s : SelectedOrderType) → (n : ℕ) → RankingData X s.Index →
    (Fin n → X) ≃ (powerShape s n).Index
  | _, 0, _ => (Equiv.ofUnique (Fin 0 → X) (Fin 1) :)
  | .finite m, n + 1, r =>
      (Equiv.arrowCongr (Equiv.refl (Fin (n + 1))) (r.rank : X ≃ Fin m)).trans (mixedRadix m (n + 1))
  | .omega, n + 1, r =>
      (Equiv.arrowCongr (Equiv.refl (Fin (n + 1))) (r.rank : X ≃ ℕ)).trans (diagonalRank (n + 1))
/-- The `n`-fold power with the chosen traversal. -/
abbrev power (E : RankedSet) (n : ℕ) : RankedSet :=
  ⟨Fin n → E.carrier, powerShape E.shape n, ⟨powerRank E.shape n E.ranking⟩⟩
theorem power_carrier (E : RankedSet) (n : ℕ) : (E.power n).carrier = (Fin n → E.carrier)
theorem power_shape (E : RankedSet) (n : ℕ) : (E.power n).shape = powerShape E.shape n
theorem power_realized_zero (E : RankedSet) (k : ℕ) : (E.power 0).realized k ↔ k = 0
theorem power_realized_finite {m : ℕ} (E : RankedSet) (h : E.shape = .finite m) (n k : ℕ) :
    (E.power n).realized k ↔ k < m ^ n
theorem power_realized_omega (E : RankedSet) (h : E.shape = .omega) (n : ℕ) [NeZero n] (k : ℕ) :
    (E.power n).realized k

theorem power_zero_indexOf (E : RankedSet) (x : Fin 0 → E.carrier) : (E.power 0).indexOf x = 0
theorem power_one_indexOf (E : RankedSet) (x : Fin 1 → E.carrier) :
    (E.power 1).indexOf x = E.indexOf (x 0)
theorem power_indexOf_finite {m : ℕ} (E : RankedSet) (h : E.shape = .finite m) (n : ℕ)
    (x : Fin n → E.carrier) :
    (E.power n).indexOf x = ∑ i : Fin n, E.indexOf (x i) * m ^ (n - 1 - i.val)
theorem power_indexOf_omega (E : RankedSet) (h : E.shape = .omega) (n : ℕ) [NeZero n]
    (x : Fin n → E.carrier) :
    (E.power n).indexOf x = diagonalRank n (fun i => E.indexOf (x i))
/-- The rank of component `i` of the element at position `k`. -/
theorem indexOf_power_nth_finite {m : ℕ} (E : RankedSet) (h : E.shape = .finite m) (n k : ℕ)
    (hk : (E.power n).realized k) (i : Fin n) :
    E.indexOf ((E.power n).nth k hk i) = k / m ^ (n - 1 - i.val) % m
theorem indexOf_power_nth_omega (E : RankedSet) (h : E.shape = .omega) (n : ℕ) [NeZero n] (k : ℕ)
    (hk : (E.power n).realized k) (i : Fin n) :
    E.indexOf ((E.power n).nth k hk i) = (diagonalRank n).symm k i
end RankedSet
```

(`power_carrier` holds by `rfl`; it is what makes the last statements typecheck.)

Meaning, for a ranked set `E` with rank `r` and a tuple `x`:

- `n = 0`: the carrier has one element, at position 0, whatever `E` is.
- `E` finite with `m` elements and `n ≥ 1`: the position is `Σ_i r(x_i) · m^{n−1−i}` and the positions are `0, …, m^n − 1`. For `m = 0` there is no position.
- `E` denumerable and `n ≥ 1`: the position is `diagonalRank n (r(x_0), …, r(x_{n−1}))` and every natural number is a position.

Both directions are expressed by the operations of the factor alone. A program that has `nth` and `indexOf` of `E` therefore has them for the power.

Values, by evaluation.

| Object | Positions and values |
|---|---|
| `rankedIntegers.power 1` | 0, 1, 2, 3 hold `(0)`, `(−1)`, `(1)`, `(−2)`; 17 holds `(−9)` |
| `rankedIntegers.power 2` | 0 to 5 hold `(0,0)`, `(0,−1)`, `(−1,0)`, `(0,1)`, `(−1,−1)`, `(1,0)`; 17 holds `(1,−2)`; the rank of `(7,−3)` is 204, of `(1,−1)` is 8 |
| `rankedIntegers.power 3` | 0 to 5 hold `(0,0,0)`, `(0,0,−1)`, `(0,−1,0)`, `(−1,0,0)`, `(0,0,1)`, `(0,−1,−1)`; the rank of `(1,1,1)` is 71 |
| `(rankedFinStd 3).power 2` | 0 to 8 hold `(0,0)`, `(0,1)`, `(0,2)`, `(1,0)`, `(1,1)`, `(1,2)`, `(2,0)`, `(2,1)`, `(2,2)` |
| `(rankedFinStd 7).power 3` | 17 holds `(0,2,3)` |

### Behaviour under maps and under iteration (T006)

```lean
/-- The power preserves rank-preserving bijections. -/
theorem RankedSet.power_transport (E : RankedSet) {Y : Type} (c : Y ≃ E.carrier) (n : ℕ) :
    (E.transport c).power n = (E.power n).transport (Equiv.arrowCongr (Equiv.refl (Fin n)) c)
/-- The power does not preserve rank-preserving inclusions. -/
theorem power_indexOf_castLE :
    ((rankedFinStd 2).power 2).indexOf ![1, 0] = 2 ∧ ((rankedFinStd 3).power 2).indexOf ![1, 0] = 3
/-- Regrouping the factors changes the ranks when the factor is infinite. -/
theorem diagonalRank_not_associative :
    diagonalRank 2 ![diagonalRank 2 ![0, 1], diagonalRank 2 ![0, 0]] = 2 ∧
      diagonalRank 4 ![0, 1, 0, 0] = 3
/-- Regrouping the factors preserves the ranks when the factor is finite. -/
theorem mixedRadix_append (m p q : ℕ) (a : Fin p → Fin m) (b : Fin q → Fin m) :
    (mixedRadix m (p + q) (Fin.append a b)).val
      = (mixedRadix m p a).val * m ^ q + (mixedRadix m q b).val
```

Meaning. On carriers the power is a functor for all functions (`tuplesFunctor`). On ranked sets with rank-preserving maps it is a functor only for bijections: the inclusion of `[2]` in `[3]` preserves ranks, but the pair `(1, 0)` has rank 2 in `[2]²` and 3 in `[3]²`. The powers `(E²)²` and `E⁴` have isomorphic carriers; for finite `E` the isomorphism preserves ranks, for denumerable `E` it does not. No declaration of this feature identifies the two enumerated sets, and a program may not compute one through the other.

## Framed modules

`R` is a ring in `Type`; it need not be commutative. Modules are left modules, and a right module over `R` is a left module over `Rᵐᵒᵖ`. Commutativity is assumed where algebras over `R`, the power ring as a commutative ring, or matrices that must commute with scalars occur. T023 removes it from the existing definitions of modules with a basis. `StandardFreeModule R I`, `BasedModule R I`, `BasedModule.forget`, `Coord R I`, `Coord.forget`, `Coord.fromBasedModule`, `Coord.ofIso` and `Coord.basisIso` are existing (`LeanCategories/Modules/TruncatedResolutions.lean`).

| Category | Objects | Morphisms |
|---|---|---|
| `ModuleCat R` | modules | linear maps |
| `BasedModule R I` | a module `M` with an isomorphism `R^(I) → M`, that is a chosen basis indexed by the type `I` | linear maps that send basis element `i` to basis element `i` |
| `Coord R I` | the same objects | all linear maps |

`Coord.forget R I` is fully faithful. A free module is a module for which some basis exists; it is an object of `ModuleCat R` with a property and has no chosen basis. The index `I` is a type (`Fin n` or `ℕ` in this feature) and carries no enumeration of the coefficients.

### Two framed modules on `Rⁿ` (T009)

```lean
/-- `Rⁿ` with the standard basis. -/
noncomputable def basedVec (R : Type) [Ring R] (n : ℕ) : BasedModule R (Fin n)
  -- augmentation: `ModuleCat.ofHom (Finsupp.linearEquivFunOnFinite R R (Fin n)).toLinearMap`
theorem basedVec_forget (R : Type) [Ring R] (n : ℕ) :
    (BasedModule.forget R (Fin n)).obj (basedVec R n) = ModuleCat.of R (Fin n → R)
theorem basedVec_frame (R : Type) [Ring R] (n : ℕ) (i : Fin n) :
    (basedVec R n).obj.hom (Finsupp.single i 1) = Pi.single i 1

/-- `Rⁿ` with the basis `b_i = e_{σ i}`. -/
noncomputable def permutedBasedVec (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n)) :
    BasedModule R (Fin n)
  -- augmentation: `(Finsupp.domLCongr σ).trans (Finsupp.linearEquivFunOnFinite R R (Fin n))`
theorem permutedBasedVec_frame (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n)) (i : Fin n) :
    (permutedBasedVec R n σ).obj.hom (Finsupp.single i 1) = Pi.single (σ i) 1
theorem permutedBasedVec_one (R : Type) [Ring R] (n : ℕ) : permutedBasedVec R n 1 = basedVec R n
theorem permutedBasedVec_forget (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n)) :
    (BasedModule.forget R (Fin n)).obj (permutedBasedVec R n σ) = ModuleCat.of R (Fin n → R)
theorem permutedBasedVec_ne (R : Type) [Ring R] [Nontrivial R] (n : ℕ) (σ : Equiv.Perm (Fin n))
    (h : σ ≠ 1) : permutedBasedVec R n σ ≠ basedVec R n
```

Meaning. The two objects have the same underlying module and different chosen bases, so they are different objects of `BasedModule`. `[Nontrivial R]` is needed: over the zero ring all bases coincide. Rows: `obj.based_module.vectors` (`BasedVec`), `obj.based_module.permuted_vectors` (`PermutedBasedVec`).

### The frame comparison (T010)

```lean
/-- Coordinates in the chosen basis, as a bijection of sets. -/
noncomputable def basedCarrier {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) :
    X.carrierObj ≃ (Fin n → R) :=
  ((Coord.basisIso R (Fin n) X).toLinearEquiv.symm.trans
    (Finsupp.linearEquivFunOnFinite R R (Fin n))).toEquiv
theorem basedCarrier_symm_apply {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) (a : Fin n → R) :
    (basedCarrier X).symm a = ∑ i, a i • X.basis.obj.hom (Finsupp.single i 1)
theorem basedCarrier_linear {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) (r : R)
    (v w : X.carrierObj) :
    basedCarrier X (r • v + w) = r • basedCarrier X v + basedCarrier X w
theorem basedCarrier_basedVec (R : Type) [Ring R] (n : ℕ) :
    basedCarrier ((Coord.fromBasedModule R (Fin n)).obj (basedVec R n)) = Equiv.refl (Fin n → R)
theorem basedCarrier_permuted (R : Type) [Ring R] (n : ℕ) (σ : Equiv.Perm (Fin n))
    (v : Fin n → R) (i : Fin n) :
    basedCarrier ((Coord.fromBasedModule R (Fin n)).obj (permutedBasedVec R n σ)) v i = v (σ i)
theorem basedCarrier_strict_natural {R : Type} [Ring R] {n : ℕ} {X Y : BasedModule R (Fin n)}
    (f : X ⟶ Y) (v : X.obj.right) :
    basedCarrier ((Coord.fromBasedModule R (Fin n)).obj Y) (f.hom.right v)
      = basedCarrier ((Coord.fromBasedModule R (Fin n)).obj X) v
theorem basedCarrier_not_natural :
    let X := (Coord.fromBasedModule ℤ (Fin 1)).obj (basedVec ℤ 1)
    ∃ (f : X ⟶ X) (v : X.carrierObj), basedCarrier X ((Coord.forget ℤ (Fin 1)).map f v) ≠ basedCarrier X v
```

Meaning. For a module `M` with basis `b_0, …, b_{n−1}` the map `Rⁿ → M`, `a ↦ Σ a_i b_i`, is a bijection, and `basedCarrier` is its inverse. The family is natural for basis-preserving maps (last theorem). It is not natural for all linear maps: multiplication by 2 on ℤ changes coordinates. Example: for `σ` the exchange of 0 and 1 the vector `(−1, 0)` has coordinates `(0, −1)` in the permuted basis. Row: `cmp.coord.based_carrier`, owner `cat.coord`.

### Enumeration through a frame (T011)

Written in `LeanCategories/Foundation/Enumeration/OfCoordinates.lean`, the one file that names modules and enumerations together. The coordinate bijection is a fact on modules, the traversal of a power is a fact on sets, and this section composes them.

```lean
/-- The enumeration of a module with a finite basis, induced by an enumeration of the ring. -/
noncomputable def Coord.frameEnumeration (R : Type) [Ring R] (n : ℕ)
    (s : SelectedOrderType) (ρ : RankingData R s.Index) :
    Coord R (Fin n) ⥤ EnumeratedSetCat.{0}
  -- objects: `(((RankedSet.mk R s ρ).power n).transport (basedCarrier X)).toEnumerated`
  -- maps: the underlying function
theorem Coord.frameEnumeration_forget (R : Type) [Ring R] (n : ℕ) (s : SelectedOrderType)
    (ρ : RankingData R s.Index) :
    Coord.frameEnumeration R n s ρ ⋙ EnumeratedSetCat.forget
      = Coord.forget R (Fin n) ⋙ CategoryTheory.forget (ModuleCat R)
theorem Coord.frameEnumeration_index (R : Type) [Ring R] (n : ℕ) (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (X : Coord R (Fin n)) (v : X.carrierObj) :
    (EnumeratedSetCat.indexMap ((Coord.frameEnumeration R n s ρ).obj X)).hom v
      = ((RankedSet.mk R s ρ).power n).indexOf (basedCarrier X v)
theorem Coord.frameEnumeration_nth (R : Type) [Ring R] (n : ℕ) (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (X : Coord R (Fin n)) (k : ℕ)
    (h : ((RankedSet.mk R s ρ).power n).realized k) :
    (((RankedSet.mk R s ρ).power n).transport (basedCarrier X)).nth k
        ((RankedSet.transport_realized _ _ k).mpr h)
      = (basedCarrier X).symm (((RankedSet.mk R s ρ).power n).nth k h)
```

Meaning. The element of `M` at position `k` is the combination of the basis with the coefficients of the `k`-th element of `Rⁿ`. The enumeration depends on the ranking of `R` and on the basis. It is a functor on all linear maps because the target category has all functions as morphisms; it does not take values in rank-preserving maps. The definition names `RankedSet.power`, `RankedSet.transport` and `basedCarrier`, and no order of tuples. Example over ℤ with the ranking of the section `Rankings`: position 1 of `basedVec ℤ 2` holds `(0, −1)`, and position 1 of the permuted basis holds `(−1, 0)`. Row: `fun.coord.frame_enumeration` (`FrameEnumeration`), owner `cat.coord`, with a derivation whose prerequisites are the operations `nth` and `indexOf` of `cat.enumerated_sets` and the frame comparison.

### Power ring and power algebra (T012)

```lean
def powerRing (R : CommRingCat.{0}) (n : ℕ) : CommRingCat.{0} := CommRingCat.of (Fin n → R)
def powerRing.leg (R : CommRingCat.{0}) (n : ℕ) (i : Fin n) : powerRing R n ⟶ R :=
  CommRingCat.ofHom (Pi.evalRingHom (fun _ => R) i)
def powerRing.factor (R : CommRingCat.{0}) (n : ℕ) {S : CommRingCat.{0}} (f : Fin n → (S ⟶ R)) :
    S ⟶ powerRing R n := CommRingCat.ofHom (RingHom.pi fun i => (f i).hom)
theorem powerRing.factor_leg (R : CommRingCat.{0}) (n : ℕ) {S : CommRingCat.{0}}
    (f : Fin n → (S ⟶ R)) (i : Fin n) : powerRing.factor R n f ≫ powerRing.leg R n i = f i
theorem powerRing.factor_unique (R : CommRingCat.{0}) (n : ℕ) {S : CommRingCat.{0}}
    (g : S ⟶ powerRing R n) : g = powerRing.factor R n fun i => g ≫ powerRing.leg R n i
theorem powerRing_mul (R : CommRingCat.{0}) (n : ℕ) (a b : powerRing R n) (i : Fin n) :
    (a * b) i = a i * b i
theorem powerRing_not_domain (R : CommRingCat.{0}) [Nontrivial R] : ¬ IsDomain (powerRing R 2)

def powerAlgebra (R : CommRingCat.{0}) (n : ℕ) : AlgCat.{0} R := AlgCat.of R (Fin n → R)
theorem powerAlgebra_toRing (R : CommRingCat.{0}) (n : ℕ) :
    (forget₂ (AlgCat R) RingCat).obj (powerAlgebra R n)
      = (forget₂ CommRingCat RingCat).obj (powerRing R n)
theorem powerAlgebra_toModule (R : CommRingCat.{0}) (n : ℕ) :
    (forget₂ (AlgCat R) (ModuleCat R)).obj (powerAlgebra R n) = ModuleCat.of R (Fin n → R)
```

Meaning. `powerRing R n` with its legs is the `n`-fold product of `R` in commutative rings. The multiplication belongs to the product ring; the module `Rⁿ` is the image of the algebra `Rⁿ` under the forgetful functor, and there is no functor from modules to rings. `[Nontrivial R]` is needed because the zero ring has no zero divisors to exhibit: `(1,0) · (0,1) = 0` with both factors nonzero requires `1 ≠ 0`. Rows: `obj.commutative_rings.power` (`PowerRing`), `obj.algebras.power` (`PowerAlgebra`), `fun.algebras.to_ring` (`AlgebraToRing`), `fun.algebras.to_module` (`AlgebraToModule`).

### A module from an action (T015 and T026)

`LeanCategories/Modules/FromAction.lean`.

```lean
def moduleFromAction (R : Type) [Ring R] (A : Type) [AddCommGroup A] (ρ : R →+* AddMonoid.End A) :
    ModuleCat.{0} R
  -- `@ModuleCat.of R _ A _ (Module.compHom A ρ)`; a `def` and no `abbrev`: the action of `R` on it
  -- is found from `ModuleCat R`, and not on `A`
theorem moduleFromAction_smul (R : Type) [Ring R] (A : Type) [AddCommGroup A]
    (ρ : R →+* AddMonoid.End A) (r : R) (a : A) :
    (show moduleFromAction R A ρ from r • (show moduleFromAction R A ρ from a)) = ρ r a
theorem moduleFromAction_toAddMonoidEnd (R : Type) [Ring R] (M : ModuleCat.{0} R) :
    moduleFromAction R M (Module.toAddMonoidEnd R M) = M
def integerAction (A : Type) [AddCommGroup A] : ℤ →+* AddMonoid.End A := Int.castRingHom _
theorem moduleFromAction_int (A : Type) [AddCommGroup A] (ρ : ℤ →+* AddMonoid.End A) :
    moduleFromAction ℤ A ρ = ModuleCat.of ℤ A

/-- Pairs (A, ρ) with the additive maps that commute with the actions. -/
structure ActionCat (R : Type) [Ring R] where
  group  : AddCommGrpCat.{0}
  action : R →+* AddMonoid.End group
def actionToModule (R : Type) [Ring R] : ActionCat R ⥤ ModuleCat.{0} R
def moduleToAction (R : Type) [Ring R] : ModuleCat.{0} R ⥤ ActionCat R
def actionEquivalence (R : Type) [Ring R] : ActionCat R ≌ ModuleCat.{0} R
theorem additive_map_linear_iff {R : Type} [Ring R] {M N : ModuleCat.{0} R} (f : M →+ N) :
    (∃ g : M ⟶ N, ∀ m, g m = f m) ↔ ∀ (r : R) (m : M), f (r • m) = r • f m

/-- The action of ℤ[x]/(p) in which x acts by T. -/
noncomputable def generatorAction (p : Polynomial ℤ) (A : Type) [AddCommGroup A] (T : AddMonoid.End A)
    (h : Polynomial.aeval T p = 0) : AdjoinRoot p →+* AddMonoid.End A

/-- The module over Rⁿ on Rᵐ with r • v = ∑ rᵢ Eᵢ v. -/
def powerRingAction (R : CommRingCat.{0}) (n m : ℕ) (E : Fin n → Matrix (Fin m) (Fin m) R)
    (hone : ∑ i, E i = 1) (hmul : ∀ i j, E i * E j = if i = j then E i else 0) :
    powerRing R n →+* AddMonoid.End (Fin m → R)
def moduleFromPowerAction (R : CommRingCat.{0}) (n m : ℕ) (E : Fin n → Matrix (Fin m) (Fin m) R)
    (hone : ∑ i, E i = 1) (hmul : ∀ i j, E i * E j = if i = j then E i else 0) :
    ModuleCat.{0} (powerRing R n)
theorem moduleFromPowerAction_smul (R : CommRingCat.{0}) (n m : ℕ) (E) (hone) (hmul)
    (r : Fin n → R) (v : Fin m → R) :
    (show moduleFromPowerAction R n m E hone hmul from
      (show powerRing R n from r) • (show moduleFromPowerAction R n m E hone hmul from v))
      = ∑ i, r i • (E i).mulVec v
def powerActionSmul (R : CommRingCat.{0}) (n m : ℕ) (E : Fin n → Matrix (Fin m) (Fin m) R)
    (r : Fin n → R) (v : Fin m → R) : Fin m → R := ∑ i, r i • (E i).mulVec v
theorem powerAction_iff (R : CommRingCat.{0}) (n m : ℕ) (E : Fin n → Matrix (Fin m) (Fin m) R) :
    (∃ ρ : powerRing R n →+* AddMonoid.End (Fin m → R), ∀ r v, ρ r v = ∑ i, r i • (E i).mulVec v) ↔
      (∑ i, E i = 1 ∧ ∀ i j, E i * E j = if i = j then E i else 0)
```

Meaning. An `R`-module structure on an abelian group `A` is a ring homomorphism `ρ` from `R` to the endomorphism ring of `A`; the two constructions are mutually inverse, and with the maps that commute with the actions they are an equivalence of categories. The type `R →+* AddMonoid.End A` contains the hypotheses `ρ(1) = id`, `ρ(rs) = ρ(r) ∘ ρ(s)` and `ρ(r + s) = ρ(r) + ρ(s)`. None can be left out: `n ↦ 0` on ℤ violates the first, `n ↦ n²` the third, and for the ring `ℤ[x]/(x² + 1)` the exchange `(a, b) ↦ (b, a)` on ℤ² is no value for `x`, because its square is 1 and not −1. For a power ring and tuples the hypotheses are the two equations on matrices of `powerAction_iff`. Row: `obj.modules.from_power_action` (`ModuleFromPowerAction(R, n, m, E)`), with the declaration `moduleFromPowerAction`; the two equations are checked and not written by the user. The computation `(r, v) ↦ ∑ rᵢ Eᵢ v` has the operation row `op.modules.of_action.smul` with the declaration `powerActionSmul`, and the operation `•` at this object is derived from it.

## Cells between forgetful routes

A cell is a natural isomorphism between two composites of registered functors with the same source and target. A cell says that two parallel routes give the same object, so that no name is needed. Written by T013 and T014. The last three rows of the table are statements about single objects and no cells.

| Row | Statement | Declarations |
|---|---|---|
| `cmp.rings.carrier` (existing; T013 proves the two equalities) | The routes ring, additive group, set and ring, semiring, multiplicative monoid, set are the same functor: the same set for every ring and the same function for every homomorphism. | `ringToSet_additive : forget₂ RingCat AddCommGrpCat ⋙ forget AddCommGrpCat = forget RingCat`; `ringToSet_multiplicative : (forget₂ RingCat SemiRingCat ⋙ forget₂ SemiRingCat MonCat) ⋙ forget MonCat = forget RingCat`; the declaration of the row is the existing `LeanCategories.Algebra.ringCarrierComparison`, and whose routes go through monoids and magmas; T013 proves that its component at every ring is the identity (`ringCarrierComparison_hom_app`) |
| `cmp.algebras.ring_module_underlying` (T013) | The routes algebra, ring, set and algebra, module, set are the same functor. | `algToSet_ring : forget₂ (AlgCat R) RingCat ⋙ forget RingCat = forget (AlgCat R)`; `algToSet_module : forget₂ (AlgCat R) (ModuleCat R) ⋙ forget (ModuleCat R) = forget (AlgCat R)` |
| `cmp.coord.based_carrier` (T010) | The carrier of a module with a finite basis is in bijection with the tuples of coefficients; natural for basis-preserving maps only. It is a comparison of objects and not a cell between forgetful functors. | `basedCarrier`, `basedCarrier_strict_natural` |
| `cmp.modules.free_on_fin_vectors` (T014) | The free module on the set `[n]` is isomorphic to the module of functions `[n] → R` by the map that sends the generator `i` to the `i`-th unit vector. This isomorphism is the frame of `basedVec`. | `freeFinIsoVec (R) (n) : StandardFreeModule R (Fin n) ≅ ModuleCat.of R (Fin n → R) := (Finsupp.linearEquivFunOnFinite R R (Fin n)).toModuleIso`; `freeFinIsoVec_single`; `basedVec_eq_ofIso : (Coord.fromBasedModule R (Fin n)).obj (basedVec R n) = Coord.ofIso R (Fin n) (freeFinIsoVec R n)` |
| no row; the theorem `moduleFromAction_int` (T015) | An abelian group has exactly one structure of a ℤ-module. | `moduleFromAction_int (A) [AddCommGroup A] (ρ : ℤ →+* AddMonoid.End A) : moduleFromAction ℤ A ρ = ModuleCat.of ℤ A`, from Mathlib `AddCommGroup.uniqueIntModule` |

The first two statements use `CategoryTheory.HasForget₂.forget_comp`. The components of these two cells are identity functions. The carriers of `powerRing R n`, of `ModuleCat.of R (Fin n → R)` and the set `tuples R n` are equal by `rfl`: `theorem powerRing_carrier (R : CommRingCat.{0}) (n : ℕ) : (powerRing R n : Type) = tuples R n`.

T016 registers the rows of the last two sections and the namespace `CasCatalogue.Modules.Frames.frameLaws`, built as `rankingLaws` is.

## Finite support

Written by T020 and T024, `LeanCategories/Foundation/RankedFinSupp.lean`. The power of the section `Product traversal` has a finite index set. A module with an infinite basis needs the finitely supported functions on `ℕ`. The formula for the position depends on whether the set of values is denumerable or finite.

### Values in a denumerable set (T020)

Let `E` be a denumerable ranked set with rank `r`, and `z` its element of rank 0. For a function `f : ℕ → E` with `f i = z` for all but finitely many `i`, put

`rank f = (∏_i p_i ^ r(f i)) − 1`, where `p_0 = 2, p_1 = 3, p_2 = 5, …` are the primes.

By unique factorization this is a bijection from the finitely supported functions to `ℕ`. The element at position `m` has at `i` the element of `E` whose rank is the exponent of `p_i` in `m + 1`.

```lean
/-- Finitely supported functions ℕ → E.carrier, where `zero` plays the role of 0. -/
abbrev RankedSet.FinSuppCarrier (E : RankedSet) (zero : E.carrier) : Type :=
  letI : Zero E.carrier := ⟨zero⟩
  ℕ →₀ E.carrier
noncomputable abbrev RankedSet.finSupp (E : RankedSet) (hE : E.shape = .omega)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) : RankedSet
  -- carrier: `E.FinSuppCarrier zero`; shape: `.omega`
theorem RankedSet.finSupp_indexOf (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) (f : (E.finSupp hE zero h0).carrier) :
    letI : Zero E.carrier := ⟨zero⟩
    (E.finSupp hE zero h0).indexOf f + 1
      = Finsupp.prod f fun i x => Nat.nth Nat.Prime i ^ E.indexOf x
theorem RankedSet.indexOf_finSupp_nth (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) (m : ℕ) (h : (E.finSupp hE zero h0).realized m) (i : ℕ) :
    letI : Zero E.carrier := ⟨zero⟩
    E.indexOf ((E.finSupp hE zero h0).nth m h i) = (m + 1).factorization (Nat.nth Nat.Prime i)
```

Both hypotheses are used. If `E` had only `b` elements, a number divisible by `p_i ^ b` would be no rank. If `zero` had positive rank, position 0 would not hold the zero function, and the support of `f` would not be the set of primes that divide `rank f + 1`.

`Nat.nth` is not computable, so the definition is a specification. The value theorems for `E = rankedIntegers`, `zero = 0` are proved by rewriting with `Finsupp.prod_single_index`, `Finsupp.prod_add_index_of_disjoint`, `Nat.nth_prime_zero_eq_two`, `Nat.nth_prime_one_eq_three`, `Nat.nth_prime_two_eq_five`, `Nat.nth_prime_three_eq_seven` and then `decide`:

| Position | Function | Position | Function |
|---|---|---|---|
| 0 | zero | 4 | `{2 ↦ −1}` |
| 1 | `{0 ↦ −1}` | 5 | `{0 ↦ −1, 1 ↦ −1}` |
| 2 | `{1 ↦ −1}` | 8 | `{1 ↦ 1}` |
| 3 | `{0 ↦ 1}` | 11 | `{0 ↦ 1, 1 ↦ −1}` |
| 9603 | `{0 ↦ 1, 3 ↦ 2}`, since `9604 = 2² · 7⁴` | | |

### Values in a finite set (T024)

Let `E` have `b ≥ 1` elements, `z` its element of rank 0 and `r` its rank. Put `rank f = Σ_i r(f i) · bⁱ`. The digits of a natural number in base `b ≥ 2` are unique, so this is a bijection from the finitely supported functions to `ℕ`. The element at position `m` has at `i` the element of `E` whose rank is the `i`-th digit `⌊m / bⁱ⌋ mod b`. For `b = 1` there is one function, at position 0.

```lean
def RankedSet.finSuppDigitRank (E : RankedSet) (b : ℕ) (zero : E.carrier) (f : E.FinSuppCarrier zero) : ℕ
  -- ∑ i ∈ f.support, E.indexOf (f i) * b ^ i
def finSuppShape : SelectedOrderType → SelectedOrderType   -- .finite b ↦ .finite 1 for b ≤ 1, else .omega
/-- Finitely supported functions ℕ → E, for a finite or a denumerable E. -/
noncomputable abbrev RankedSet.finSuppOf (E : RankedSet) (zero : E.carrier) (h0 : E.indexOf zero = 0) : RankedSet
  -- `⟨E.FinSuppCarrier zero, finSuppShape E.shape, _⟩`, with cases on the shape in the ranking only
theorem RankedSet.finSuppOf_shape (E : RankedSet) (zero : E.carrier) (h0 : E.indexOf zero = 0) :
    (E.finSuppOf zero h0).shape = finSuppShape E.shape
theorem RankedSet.finSuppOf_omega (E : RankedSet) (hE : E.shape = .omega) (zero : E.carrier)
    (h0 : E.indexOf zero = 0) : E.finSuppOf zero h0 = E.finSupp hE zero h0
theorem RankedSet.finSuppOf_indexOf_finite (E : RankedSet) {b : ℕ} (hE : E.shape = .finite b)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) (f : E.FinSuppCarrier zero) :
    (E.finSuppOf zero h0).indexOf f = E.finSuppDigitRank b zero f
theorem RankedSet.indexOf_finSuppOf_nth_finite (E : RankedSet) {b : ℕ} (hE : E.shape = .finite b)
    (zero : E.carrier) (h0 : E.indexOf zero = 0) (m : ℕ)
    (h : (E.finSuppOf zero h0).realized m) (i : ℕ) :
    E.indexOf ((E.finSuppOf zero h0).nth m h i) = m / b ^ i % b
theorem finsupp_finite_iff (I E : Type) [Zero E] :
    Finite (I →₀ E) ↔ IsEmpty I ∨ Subsingleton E ∨ (Finite I ∧ Finite E)
```

Values. For `rankedResidues 2` the position 5 holds `{0 ↦ 1, 2 ↦ 1}` and the position 11 holds `{0 ↦ 1, 1 ↦ 1, 3 ↦ 1}`; for `rankedResidues 3` the position 5 holds `{0 ↦ 2, 1 ↦ 1}`.

A set with a chosen base point is needed, so the empty set is excluded. For a finite index set every function has finite support, and `RankedSet.power` enumerates the functions; the order is another one, and no cell identifies the two. Row (T022): `obj.enumerated_sets.ranked_finsupp` (`RankedFinSupp(E)`), for every nonempty `E`. The set that it names is finite exactly if `E` has one element.

## Polynomials

Written by T021 in `LeanCategories/Modules/IndexedFrames.lean`, except for the enumeration, which T021 writes in `LeanCategories/Foundation/Enumeration/OfCoordinates.lean`, and the universal property, which T025 writes in `LeanCategories/Algebra/PolynomialFree.lean`.

```lean
/-- Coordinates for an arbitrary index type. -/
noncomputable def indexedBasedCarrier {R : Type} [Ring R] {I : Type} (X : Coord R I) :
    X.carrierObj ≃ (I →₀ R) := (Coord.basisIso R I X).toLinearEquiv.symm.toEquiv
theorem indexedBasedCarrier_symm_apply {R : Type} [Ring R] {I : Type} (X : Coord R I) (a : I →₀ R) :
    (indexedBasedCarrier X).symm a = a.sum fun i r => r • X.basis.obj.hom (Finsupp.single i 1)
theorem basedCarrier_eq_indexed {R : Type} [Ring R] {n : ℕ} (X : Coord R (Fin n)) :
    basedCarrier X = (indexedBasedCarrier X).trans Finsupp.equivFunOnFinite

/-- `R[x]` with the basis `1, x, x², …`. -/
noncomputable def basedPolynomial (R : Type) [Ring R] : BasedModule R ℕ
theorem basedPolynomial_forget (R : Type) [Ring R] :
    (BasedModule.forget R ℕ).obj (basedPolynomial R) = ModuleCat.of R (Polynomial R)
theorem basedPolynomial_frame (R : Type) [Ring R] (i : ℕ) :
    (basedPolynomial R).obj.hom (Finsupp.single i 1) = (Polynomial.X ^ i : Polynomial R)
theorem basedPolynomial_coefficient (R : Type) [Ring R] (p : Polynomial R) (i : ℕ) :
    indexedBasedCarrier ((Coord.fromBasedModule R ℕ).obj (basedPolynomial R)) p i = p.coeff i

/-- The enumeration of a module with a basis indexed by `ℕ`. -/
noncomputable abbrev sparseCoefficients (R : Type) [Ring R] (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (h0 : (RankedSet.mk R s ρ).indexOf 0 = 0) : RankedSet :=
  (RankedSet.mk R s ρ).finSuppOf 0 h0
noncomputable def Coord.sparseFrameEnumeration (R : Type) [Ring R] (s : SelectedOrderType)
    (ρ : RankingData R s.Index) (h0 : (RankedSet.mk R s ρ).indexOf 0 = 0) :
    Coord R ℕ ⥤ EnumeratedSetCat.{0}
  -- objects: `sparseCoefficients R s ρ h0` transported along `indexedBasedCarrier X`
  -- maps: the underlying function
theorem Coord.sparseFrameEnumeration_forget (R : Type) [Ring R] (s) (ρ) (h0) :
    Coord.sparseFrameEnumeration R s ρ h0 ⋙ EnumeratedSetCat.forget
      = Coord.forget R ℕ ⋙ CategoryTheory.forget (ModuleCat R)
theorem Coord.sparseFrameEnumeration_index (R : Type) [Ring R] (s) (ρ : RankingData R s.Index) (h0)
    (X : Coord R ℕ) (v : X.carrierObj) :
    (EnumeratedSetCat.indexMap ((Coord.sparseFrameEnumeration R s ρ h0).obj X)).hom v
      = (sparseCoefficients R s ρ h0).indexOf (indexedBasedCarrier X v)
theorem Coord.sparseFrameEnumeration_nth (R : Type) [Ring R] (s) (ρ : RankingData R s.Index) (h0)
    (X : Coord R ℕ) (k : ℕ) (h : (sparseCoefficients R s ρ h0).realized k) :
    ((sparseCoefficients R s ρ h0).transport (indexedBasedCarrier X)).nth k
        ((RankedSet.transport_realized _ _ k).mpr h)
      = (indexedBasedCarrier X).symm ((sparseCoefficients R s ρ h0).nth k h)

/-- A map of K-algebras from K[x] is the choice of the image of x. -/
noncomputable def polynomialHomEquiv (K : Type) [CommRing K] (A : Type) [Ring A] [Algebra K A] :
    (Polynomial K →ₐ[K] A) ≃ A
theorem polynomial_unique (K : Type) [CommRing K] (P : Type) [CommRing P] [Algebra K P] (t : P)
    (h : ∀ (A : Type) [CommRing A] [Algebra K A], Function.Bijective fun φ : P →ₐ[K] A => φ t) :
    ∃! e : Polynomial K ≃ₐ[K] P, e Polynomial.X = t
```

Meaning. The basis is infinite and no statement assumes finite generation. The underlying map of the frame is the inverse of the coordinates of Mathlib `Polynomial.basisMonomials`. Position 5 of `basedPolynomial ℤ` holds `−1 − x`, position 8 holds `x`, position 11 holds `1 − x`; position 5 of `basedPolynomial (ZMod 2)` holds `1 + x²`. The ring must be enumerated with 0 at rank 0; ℤ, ℚ and the rings ℤ/mℤ satisfy this. For a commutative ring `K` the algebra `K[x]` is the free commutative `K`-algebra on one element; the basis of monomials is a consequence, and its order is the choice that the enumeration uses. `Coord.frameEnumeration` has source `Coord R (Fin n)` and `Coord.sparseFrameEnumeration` has source `Coord R ℕ`; they are two functors with two names, and no cell relates them.

Rows (T022): `obj.based_module_indexed.polynomials` (`PolynomialBased`), `fun.coord_indexed.from_based_module` (`Coord.fromBasedModule R I`), `fun.coord_indexed.forget` (`Coord.forget R I`), `obj.sets.coord_indexed_carrier` (`CoordIndexedCarrier`), `cmp.coord_indexed.sparse_based_carrier` (`indexedBasedCarrier`, to the object `obj.sets.finitely_supported` of T016, whose elements are written with the map `supportGraph` of the same task), `fun.coord_indexed.sparse_frame_enumeration` (`SparseFrameEnumeration`), and the namespace `CasCatalogue.Modules.Frames.sparseFrameLaws`.

## Rationals

Written and registered by T018, `LeanCategories/Foundation/RankedRationals.lean`; published by T019.

```lean
/-- The code of z/d in lowest terms. -/
def ratCode (q : ℚ) : ℕ := Nat.pair (Equiv.intEquivNat q.num) q.den
def IsRatCode (c : ℕ) : Prop :=
  0 < (Nat.unpair c).2 ∧
    (Equiv.intEquivNat.symm (Nat.unpair c).1).natAbs.Coprime (Nat.unpair c).2
instance : DecidablePred IsRatCode
theorem ratCode_injective : Function.Injective ratCode
theorem isRatCode_iff (c : ℕ) : IsRatCode c ↔ ∃ q : ℚ, ratCode q = c
theorem infinite_isRatCode : {c | IsRatCode c}.Infinite
def ratRanking : RankingData ℚ ℕ
  -- q ↦ Nat.count IsRatCode (ratCode q); the inverse finds the code at position n with `Nat.find`
theorem ratCode_unrank (n : ℕ) : ratCode (ratRanking.unrank n) = Nat.nth IsRatCode n
theorem ratRanking_rank (q : ℚ) : ratRanking.rank q = Nat.count IsRatCode (ratCode q)
abbrev rankedRationals : RankedSet := ⟨ℚ, .omega, ratRanking⟩
theorem encode_rat (q : ℚ) : Encodable.encode q = ratCode q
theorem decode₂_rat_isSome (c : ℕ) : (Encodable.decode₂ ℚ c).isSome ↔ IsRatCode c
theorem ratRanking_eq_card (q : ℚ) :
    ratRanking.rank q = Nat.card {c : ℕ // c < Encodable.encode q ∧ (Encodable.decode₂ ℚ c).isSome}
```

Meaning. A rational `q = a/d` in lowest terms, `d > 0`, has the code `Nat.pair (r a) d`, where `r a` is the rank of `a` in the section `Rankings`. Not every number is a code. The ranking counts: the rank of `q` is the number of codes below the code of `q`. The definition by `Nat.count` is computable: `#eval` gives the values in both directions, and `decide +kernel` proves them. Plain `decide` does not unfold the greatest common divisor in `IsRatCode`. `Nat.nth` is not computable, so the inverse is a search. The last three theorems say that the codes are those of the Mathlib instance `Encodable ℚ`.

| Position | Rational | Code | Position | Rational | Code |
|---|---|---|---|---|---|
| 0 | 0 | 1 | 4 | 1/2 | 8 |
| 1 | −1 | 3 | 5 | −1/3 | 10 |
| 2 | −1/2 | 5 | 6 | 1/3 | 11 |
| 3 | 1 | 7 | 7 | −2 | 13 |

T018 proves the positions 0 to 4. The enumeration is not increasing for the order of ℚ. Row (T018): `obj.enumerated_sets.ranked_rationals` (`RankedRationals`). The powers `ℚⁿ` and the frames over ℚ are instances of the earlier definitions and need no new declaration.
