# Existence and chosen data

"An enumeration exists" and "an enumeration is given" define two different categories. The same holds for a basis, a generating family, a point, a presentation, a representative. This document fixes, for each such pair, the two categories, the functors between them, what does not exist, and which operations belong to which side. It binds the catalogue, the registry rows and the tests. The identifiers such as `046.nth` are items of the [catalogue](README.md); the Lean names are declarations of this repository or of Mathlib.

## 1. Conventions

1. **Existence category.** Its objects satisfy a proposition, such as `Countable X` or `Module.Free R M`. It is a full subcategory of its ambient category: its maps are all maps of the ambient category.
2. **Category with chosen data, all maps.** Its objects carry a witness, and its maps are all maps between the underlying objects. The functor `W` that forgets the witness is full, faithful and surjective on objects, hence an equivalence of categories. `W` is computable. A functor in the other direction exists by the axiom of choice: choose a witness for every object and leave every map unchanged. It is not computable, and it is only a statement of the formalization.
3. **Category with chosen data, structure maps.** The same objects, with the maps that respect the witness. The inclusion into the category of convention 2 is the identity on objects and faithful, and in general not full. This is a different category with its own identifier. In general no choice of witnesses gives a functor into it. Each pair below states the obstruction.
4. **How chosen data enter.** Only through a constructor that takes the witness as an argument. No operation produces a witness for an object that is known only to have one.
5. **Owner of an operation.** An operation that reads the witness belongs to the category with chosen data. An operation that does not read it belongs to the existence category, or to a more general one, and reaches objects with chosen data through the forgetful functor.
6. **Descent.** If an operation computed from a witness gives the same value, or canonically isomorphic values, for every witness, it is an operation of the existence category. The theorem that proves this is registered with the operation.
7. **Two different refusals.** The n-th element of a set without an enumeration is not a value that nobody has computed: the question has no meaning, and the request is *invalid*. The cardinality of a finite set that was given without a list of its elements has a meaning; if nothing can compute it, the request is *valid and without an implementation*. A document or a test never uses one for the other.
8. **Comparison of routes.** If a forgetful functor out of the category with chosen data equals the composite through the existence category, the equality is registered as a 2-cell with identity components.

## 2. Points

| | |
| --- | --- |
| Existence | nonempty sets, a full subcategory of sets |
| Chosen | `062-pointed-sets`: pairs `(X, x)` with maps that preserve the point |
| Forgetful functor | `062.forget`: faithful; not full, because a map need not preserve the point |
| Functor in the other direction | none. A functor `T` from nonempty sets and bijections to pointed sets with `T(X) = (X, x_X)` and `T(f) = f` would make the exchange of the two elements of `{0, 1}` preserve a point |
| Not to be confused | the left adjoint `X ↦ X ⊔ {∗}` adds a new point. It chooses no point of `X` |
| Needs the point | the point itself, products of pointed sets with their point, the smash product, pointed maps |
| Does not need it | cardinality, composition, products and sums of the underlying sets |

## 3. Enumerated sets

An **enumerated set** is a triple `(X, N, e)` with `N ∈ ℕ ∪ {∞}` and a bijection `e : {k ∈ ℕ : k < N} → X` (`046.enumeration`). There are no repetitions and no gaps, and `N` is the cardinality of `X`. The cardinality is part of the data because it cannot be computed from a program that lists the elements.

| | |
| --- | --- |
| Existence | `045-countable-sets`: sets for which an injection into ℕ exists. Finite sets are `005-finite-sets` |
| Chosen, all maps | `046-enumerated-sets`: enumerated sets with all functions |
| Chosen, structure maps | two categories. `067-enumerated-monotone-sets`: functions that are monotone for the order of the enumeration. `enumeration-preserving-sets`: functions with `f(e_X(k)) = e_Y(k)` for all `k < N_X` |
| Forgetful functor | `W = 046.forget-to-countable`, an equivalence; `046.forget-triangle` compares it with the functors to sets |
| By choice | `045.choose-enumeration : CountableSets → EnumSets`, `S(f) = f`, `W ∘ S = id` and `id ≅ S ∘ W` with the changes of enumeration as components (`046.change-of-enumeration`) |
| No functor | into `067` or into `enumeration-preserving-sets`, already on bijections (`045.no-canonical-enumeration`). The exchange `τ` of the elements of `{0, 1}` would become an automorphism of an enumerated set. In both categories an automorphism is the identity: a monotone bijection of an order in which every element has finitely many predecessors is the identity (`067.rigid`), and there is at most one enumeration-preserving map between two objects (`enumeration-preserving-sets.thin`) |

**Codes.** An injection `c : X → ℕ`, such as an instance of Mathlib's `Encodable`, is an input from which an enumeration is built (`046.from-encoding`): `e(n)` is the element with the `n`-th smallest code. The codes that occur are the *realized positions* (`046.realized-positions`). They need not be an initial segment. For the subset `{2, 5}` of ℕ with its values as codes the realized positions are 2 and 5, while the positions of the enumeration are 0 and 1. The published category `EnumeratedSetCat` stores such a code; the declarations that use positions `0, …, N − 1` are the ranked sets of [feature 011](../011-rankings-and-frames/interface.md).

**Naturality of the n-th element.** On `enumeration-preserving-sets` the positions `P(X) = {k < N_X}` and the carrier `U(X)` are functors to sets, and `e` is a natural isomorphism `P ≅ U` (`046.nth`, `enumeration-preserving-sets.nth-iso`). For monotone maps or all functions the corresponding squares do not commute. For this reason the source category of `046.nth` is `enumeration-preserving-sets`.

| Needs the enumeration | Does not need it |
| --- | --- |
| `046.nth`, `046.rank`, `046.first`, `046.last`, `046.successor`, `046.initial-segment`, `046.to-list`, the induced order, the traversals of products and sums, the first element with a property | cardinality, finite limits, countable colimits, equality of maps as a proposition, "some element has the property P", "all elements have the property P" |

**Descent.** For a functor `G` on enumerated sets with all functions there is a functor `G'` on countable sets with `G' ∘ W ≅ G`, unique up to a unique compatible isomorphism (`045.descent-of-computations`). Cardinality descends. So does the value of a fold over a finite set with a commutative and associative operation (`046.fold`). The n-th element does not descend, because it is not defined on this category: two enumerations of one set give different n-th elements. The set of the first `k` elements and the element found by a search do not descend for the same reason.

**Listings with repetitions.** A map `ℓ : ℕ → 1 ⊔ X` that reaches every element of `X` is a different kind of data (`listed-sets`). It arises from images and quotients. It becomes an enumeration when equality on `X` is decidable and the cardinality is known (`listed-sets.deduplicate`).

**Regions.** Whether the set is finite or infinite is a property of the object, invariant under all isomorphisms, and it divides `046` into two regions, `N ∈ ℕ` and `N = ∞`. A program that computes the n-th element only for finite sets implements `046.nth` on the first region. The obligation remains the one on all enumerated sets. The class of enumeration-preserving maps is a second kind of restriction: it is about maps and not about objects.

**Finitely supported functions.** Functions from an enumerated set to an enumerated set `Y` that have the value `y_0` at all but finitely many places need the point `y_0 ∈ Y`; without it "finite support" has no meaning. The enumeration of these functions reads the enumeration of `Y`, the point and the enumeration of the index set. The set of all functions from an infinite set to a set with two elements is not countable, so it has no enumeration.

**Finite sets.** For a finite set the obstruction is the same. The cardinality needs only a list of the elements in some order, which Mathlib expresses by `Fintype.truncEquivFin : Trunc (X ≃ Fin (Fintype.card X))`; the order itself is a choice.

## 4. Linear orders and extensions of partial orders

A finite linear order `L` with `n` elements has exactly one order isomorphism to `{0 < … < n − 1}` (`009.finite-classification`; Mathlib `Fintype.orderIsoFinOfCardEq`). Therefore finite linear orders with monotone maps have a functor to `067-enumerated-monotone-sets` that involves no choice, and it is computable when the order is decidable. More generally `067.order-equivalence` identifies `067` with the linear orders in which every element has finitely many predecessors. The order determines the enumeration here, in contrast to section 3.

A partial order has linear extensions (`008.has-linear-extension`), but a linear extension is a choice (`linear-extensions`). Positions in the extension belong to `linear-extensions`. Minimal elements, covers, meets and joins belong to the partial order. The number of linear extensions is an invariant of the partial order (`linear-extensions.count`).

## 5. A ring with an enumeration of its elements

There is no category of enumerated rings. An operation that needs an enumeration of the elements of a ring `R` takes two arguments: the ring, and an enumerated set `E` whose carrier is the underlying set of `R`. A category of enumerated rings with ring homomorphisms would suggest that these respect the enumerations. They do not: the enumeration `0, −1, 1, −2, 2, …` of ℤ and the enumeration `0, 1` of ℤ/2 are not related by the quotient map. The ring ℤ itself carries no enumeration, so `ℤ[3]` is an invalid request, while the third position of the enumerated set of integers is a value.

## 6. Generating families of modules

`R` is any ring and modules are left modules. A generating family of `M` indexed by a set `S` is a surjective linear map `q : R^(S) → M`; the generators are `a_s = q(e_s)`.

| | |
| --- | --- |
| Existence | every module has a generating family, so for arbitrary `S` the existence category is `025-modules-r`. For finite `S` it is `058-finitely-generated-modules` |
| Chosen, structure maps | `051-free-cover-indexed` for arbitrary `S`, `052-free-cover` for `S = {0, …, n − 1}`. A map `(S, M, q) → (T, N, r)` is a pair of a map `σ : S → T` and a linear map `f` with `f(a_s) = b_{σ(s)}`. The linear map is determined by `σ` |
| Forgetful functors | `051.forget-to-modules`, `051.forget-to-index`, `052.forget-to-finitely-generated` |
| Without choice | for arbitrary `S` there is a functorial generating family: all elements of `M` (`051.canonical-cover`). It is a functor `Mod_R → 051`, `f ↦ (U(f), f)`, and right adjoint to `051.forget-to-modules` |
| By choice | for finite families: `058.choose-cover` chooses a finite family for every finitely generated module. With all linear maps it is a functor |
| No functor | from finitely generated modules with all linear maps into `052`, over `R = ℤ`. If `ℤ` had the family `(a_1, …, a_n)`, the map `x ↦ kx` would send each `a_i` to some `a_j`, for every `k`. Some `a_i` is not zero, and its multiples `k a_i` are infinitely many. Over a finite ring there is such a functor: all elements of the finite module `M`, in a chosen order |

For a fixed index set and `σ = id` there is at most one map between two objects, and it exists exactly if the relation module of the first is contained in that of the second (`051.fibre-is-poset`). The declarations `FreeAugmentation R I` and `FreeCover R I` of `LeanCategories/Modules/TruncatedResolutions.lean` are these fibres. An isomorphism in the fibre is an equality of relation modules; isomorphic modules can have generating families that are not isomorphic in `051`.

A coefficient vector `v` with `q(v) = m` is not unique. An operation that returns one is specified by the equation `q(v) = m` only, and no test asserts a particular `v` (`058`, `presentations-r`, `generated-ideals.lift`).

**Descent.** Invariants that are computed from a presentation and do not depend on it belong to the module: for a commutative ring the Fitting ideals (`presentations-r.fitting-ideal`), over a principal ideal domain the invariant factors (`058.invariant-factors`), over a local ring the minimal number of generators.

## 7. Bases

A basis of `M` indexed by `I` is an isomorphism `R^(I) → M`. A generating family is only a surjection. Coordinates of an element are unique for a basis and not for a generating family.

| | |
| --- | --- |
| Existence | `057-free-modules`; with a finite basis `059-finite-rank-modules`, which are the finite free modules |
| Chosen, structure maps | `053-based-module-indexed`, finite `054-based-module`: pairs `(σ, f)` with `f(b_i) = b'_{σ(i)}` |
| Chosen, all linear maps | `055-coord-indexed`, finite `056-coord` |
| Functors | `053.to-free-cover`, `055.from-based` (identity on objects, faithful, not full), `055.forget-to-free` (full, faithful and surjective on objects), and the 2-cells `053.forget-square`, `055.based-square` |
| Free modules on sets | `I ↦ R^(I)` with its standard basis is a functor from sets with **all** functions to `053`, because `e_i ↦ e_{σ(i)}` sends basis vectors to basis vectors for every `σ`, injective or not. It is an equivalence with inverse `053.forget-to-index` (`053.standard`) |
| By choice | `057.choose-basis : Free_R → Coord(R)` and `059.choose-basis`, functors into the categories with all linear maps |
| No functor | from free modules into `053`, for every ring `R ≠ 0`, already on isomorphisms. Every basis `(c_i)` that is chosen for `R^(ℕ)` is infinite, and the automorphism `c_1 ↦ c_1 + c_2`, `c_i ↦ c_i` for `i ≠ 1`, does not send `c_1` to a basis vector |

For a fixed index set and `σ = id`, which is the category `BasedModule R I` of this repository, there is exactly one map between two objects, and it is an isomorphism.

**Two bases of one module** are two objects. On `R^n` let `B` have the basis `(e_0, …, e_{n−1})` and `B_π` the basis `(e_{π(0)}, …, e_{π(n−1)})`. They have the same module. Coordinates, matrices and positions in an enumeration that is transported through the basis differ. Rank and cardinality agree. The functions `Fin n → R` and the finitely supported functions `Fin n →₀ R` are different modules; Mathlib's `Finsupp.linearEquivFunOnFinite` is the isomorphism that carries one standard basis to the other.

| Needs the basis | Does not need it |
| --- | --- |
| coordinates, basis vectors, the dual basis, the matrix of a map between two modules with bases (`056.matrix-of-map`), the enumeration of a module through its coordinates (`053.enumeration`, `054.enumeration`), reindexing | rank, the underlying set and all its operations, kernels, cokernels, products, sums, the set of linear maps |

**Coordinates and enumeration are two constructions.** The coordinates of a module with a basis are an isomorphism of modules `M ≅ R^(I)`, and no enumeration occurs in it. The traversal of the set of tuples, or of finitely supported functions, is a construction on enumerated sets, and no module occurs in it. The enumeration of the module is their composite: it transports the traversal along the bijection of the coordinates. It needs an enumeration of the elements of the ring as a separate argument, as section 5 says. The declarations are kept apart in the same way: the coordinates are in `LeanCategories/Modules/`, the traversals in `LeanCategories/Foundation/RankedPower.lean` and `RankedFinSupp.lean`, and the composite in `LeanCategories/Foundation/Enumeration/OfCoordinates.lean`.

**Hypotheses.** Bases, coordinates and all functors of this section exist over every ring. The following need more.

- *Rank* (`057.rank`, `059.rank`) is defined when two bases of one module have the same cardinality, that is, when `R` has the invariant basis number property (Mathlib `InvariantBasisNumber`). Every commutative ring `R ≠ 0` has it. The endomorphism ring of a vector space of infinite dimension does not: over it `R ≅ R²`.
- *Matrices.* For left modules over a noncommutative ring a linear map `R^m → R^n` acts on row vectors from the right. The convention of column vectors needs a commutative ring.
- *The module structure on the set of linear maps, bilinear forms, determinant and trace* need a commutative ring. Without commutativity `m ↦ r f(m)` need not be linear.

**Descent.** Rank (Mathlib `mk_eq_mk_of_basis`), and over a commutative ring the determinant and the trace of an endomorphism of a finite free module (Mathlib `LinearMap.det`, `LinearMap.trace`), do not depend on the basis. The cardinality of a module that is computed from a basis belongs to its underlying set. Whether `f(x) = b` has a solution is a property of the map `f`. Coordinates and matrices do not descend.

## 8. Ideals and Gröbner bases

| | |
| --- | --- |
| Existence | `047-ideals-r`: ideals with inclusions |
| Chosen | `generated-ideals`: a family `a : S → R` with its ideal; `groebner-ideals`: a Gröbner basis of an ideal of a polynomial ring over a field for a chosen monomial order `009.monomial-order` |
| Forgetful functors | `generated-ideals.forget-generators`, `groebner-ideals.forget-basis` |
| Choice | every ideal has the functorial family of all its elements. A finite family exists for every ideal exactly over a Noetherian ring, and it is a choice |
| Needs the family | the list of generators, relations between them, the remainder of a division by a family, which depends on the family and its order |
| Needs the ideal and the monomial order | the initial ideal, the reduced Gröbner basis, the normal form of a polynomial modulo the ideal. For a field and a fixed global order the reduced Gröbner basis is unique; therefore these do not depend on the generators |
| Needs the ideal only | membership, equality and inclusion of ideals, sums, products, intersections, equality in the quotient ring |

The names of the variables of a polynomial ring are chosen data on the abstract ring, and a monomial order refers to them. Ideal membership is a property of the ideal, but the known algorithms use a Gröbner basis; the hypotheses "field with decidable equality" and "finitely many variables" are reasons of computability and not of truth.

## 9. Generators of monoids and groups

| | |
| --- | --- |
| Existence | finitely generated monoids and groups, cyclic groups (`013-groups`) |
| Chosen | `generated-groups`, `generated-semigroups`: a family of elements that generates the object |
| Needs the generators | word length, the Cayley graph, a factorization into generators, a homomorphism that is given by images of generators, the discrete logarithm relative to a generator |
| Does not need them | the order of the group and of an element, the exponent, commutativity, the centre |

Images of generators define a homomorphism only if every relation is respected. For a free object there is no relation. For a finite group the relations can be checked. In general the check is not decidable, and the proof is an argument of the constructor. Two homomorphisms that agree on one generating family are equal. The group ℤ/5 has four generators, and an isomorphism of cyclic groups need not carry a chosen generator to a chosen generator.

## 10. Quotients and representatives

| | |
| --- | --- |
| Without choice | the quotient `X/∼` with its map `X → X/∼` and the induced maps out of it (`001.quotient`, `073-quotients-sets`) |
| Chosen | `retracts-sets`: a section `s : X/∼ → X`, or equivalently a map `ν : X → X` with `ν(x) ∼ x` and `ν(x) = ν(y)` whenever `x ∼ y` |
| By choice | a section exists for every quotient (Mathlib `Quot.out`). It is not natural in `X` |
| Needs the section | the representative of a class, a normal form, an enumeration of the quotient by first representatives |
| Does not need it | the quotient map, induced maps, cardinality, equality of classes as a proposition |

Equality of two classes is the relation `x ∼ y` on representatives. For a finite set with decidable equality and a relation generated by finitely many pairs it is decidable. For an infinite enumerated set and a relation that is generated by a listed set of pairs one can confirm `x ∼ y`, but in general one cannot refute it; this contains the word problem of groups. A decision procedure is therefore an argument and never an assumption.

## 11. Summary

| Pair | Functor from existence to all maps | Functor from existence to structure maps |
| --- | --- | --- |
| nonempty, pointed | by choice of points, with all functions | none, on bijections |
| countable, enumerated | by choice, `045.choose-enumeration` | none, on bijections |
| finite linear order, enumerated monotone | canonical | canonical |
| partial order, linear extension | by choice | none: the antichain with two elements has an automorphism that preserves no linear extension |
| module, generating family of any size | canonical, all elements | canonical, `051.canonical-cover` |
| finitely generated, finite generating family | by choice, `058.choose-cover` | none over ℤ; exists over a finite ring |
| free, based | by choice, `057.choose-basis` | none for `R ≠ 0`, on isomorphisms |
| ideal, generating family | canonical, all elements | canonical, all elements |
| quotient, section | by choice | none, on bijections: exchange the two elements of one class |
