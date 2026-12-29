# Rankings, product traversal and frames

**Status:** required in version 1, milestones v1.6, v1.20, v1.21, v1.8, v1.22, v1.23, v1.14, v1.26 and v1.17 in dependency order. **Depends on:** `010-public-api-functorial-transport` v1.3b (T011); from T020 on also `013-obligations-and-routes` T011.

This feature supplies the mathematics of enumerated sets, of their finite powers, and of the enumeration of a module through a chosen basis. All signatures and laws are in [interface.md](interface.md). The items it formalizes are those of the catalogue files `046-enumerated-sets`, `045-countable-sets`, `001-sets`, `054-based-module`, `056-coord` and `053-based-module-indexed` in `specs/012-category-interfaces/items/`.

## The mathematics

**An enumeration is chosen data.** An enumerated set is a triple `(X, N, e)` with a set `X`, an `N` in `ℕ ∪ {∞}` and a bijection `e` from `{k | k < N}` to `X`. For `N = ∞` the domain is `ℕ`. The inverse of `e` is the rank. A list with repetitions, or an injection into `ℕ` with gaps, is a different kind of object. A countable set is a set for which an enumeration exists. The functor that forgets the enumeration is an equivalence of categories when all functions are morphisms, but its inverse chooses an enumeration of every countable set by the axiom of choice and computes nothing. The cardinality of a set does not depend on the enumeration. The element at position 0 does.

**What is functorial.** All functions act on enumerated sets as sets. The operation `(X, k) ↦ e(k)` is natural only for maps that preserve ranks. Transport along a bijection `c : Y → X` gives `Y` the enumeration `c⁻¹ ∘ e`.

**One traversal of a power.** For an enumerated set `E` and `n ≥ 0` the power `Eⁿ` has one chosen enumeration.

| Factor | Positions | Position of `x` with component ranks `a_0, …, a_{n−1}` |
|---|---|---|
| any, `n = 0` | `{0}` | 0 |
| finite with `m` elements, `n ≥ 1` | `{0, …, mⁿ − 1}` | `Σ_i a_i m^{n−1−i}` |
| denumerable, `n ≥ 1` | `ℕ` | `C(s+n−1, n)` plus the number of tuples of natural numbers with sum `s = Σ a_i` that precede `a` lexicographically |

The lexicographic order cannot serve for a denumerable factor, because `(1, 0)` would have infinitely many predecessors. The power acts on all functions as a functor of sets. It preserves rank-preserving bijections, and it does not preserve rank-preserving inclusions. Regrouping `(E²)² ≅ E⁴` preserves ranks for finite `E` and does not for denumerable `E`.

**Frames.** `R` is a ring that need not be commutative, and modules are left modules. A module with a chosen basis `b_0, …, b_{n−1}` over `R` has the bijection `Rⁿ → M`, `a ↦ Σ a_i b_i`. An enumeration of `R` gives an enumeration of `Rⁿ` by the traversal above, and transport along the bijection gives one of `M`. The module side contributes the bijection and nothing else, the side of sets the traversal and nothing else, and the composite is written in a file that belongs to neither. A free module without a chosen basis has no such enumeration as data. The map to coordinates is natural for basis-preserving maps and not for all linear maps.

**An infinite basis.** For a basis indexed by `ℕ` the coordinates are finitely supported functions. For a denumerable coefficient ring they are enumerated by the exponents of the primes in the factorization of a positive integer, for a finite ring with `b ≥ 2` elements by the digits in base `b`. In both cases the zero of the ring has rank 0, and the set of functions is denumerable. The example is `R[x]` with the basis `1, x, x², …`, for `R = ℤ` and for `R = ℤ/2ℤ`.

**A polynomial ring is free.** For a commutative ring `K` the maps of `K`-algebras from `K[x]` to `A` are the elements of `A`, by the image of `x`. This property determines `K[x]` with its element `x`. The basis of monomials is a consequence.

**A module is an action.** A left module over `R` is an abelian group `A` with a ring homomorphism from `R` to the ring of endomorphisms of `A`, and the linear maps are the additive maps that commute with the actions. The homomorphism carries hypotheses that a list of formulas does not show: the unit acts as the identity, and a product acts as a composite.

**Rational coefficients.** ℚ is enumerated by counting the codes that occur in the injective encoding of a reduced fraction `a/d`. The powers and frames over ℚ are instances of the general definitions.

## User stories

1. **Compute positions (P1).** A program states the ranked integers and their powers and reads the element at a position and the position of an element, with values that are theorems. *Independent test:* evaluate the tables of [interface.md](interface.md), sections `Product traversal` and `Rankings`.
2. **Enumerate a module through its basis (P1).** A program enumerates `ℤ²` in the standard basis and in the exchanged basis and obtains different enumerations of one set. *Independent test:* the laws `Coord.frameEnumeration_index` and `Coord.frameEnumeration_nth`, and position 1 of both.
3. **Be refused without a choice (P1).** The statement "the element at position 0 of a countable set" has no declaration to refer to. *Independent test:* the row `fun.sets.countable_to_enumerated` has no computation, and `nth_not_encoding_independent` is proved.
4. **Enumerate without finite generation (P2).** A program enumerates `ℤ[x]`. *Independent test:* the value table of the section `Finite support`.

## Requirements

- **FR-001** Realized positions are the image of the chosen encoding. `nth` and `indexOf` are inverse bijections between these positions and the carrier for every enumerated object.
- **FR-002** An enumerated set without gaps is the structure `RankedSet` with computable `nth` and `indexOf`. The integers in the order 0, −1, 1, −2, 2, … and `[n]` in increasing order are instances.
- **FR-003** The traversal of a power is one definition, with closed forms in both directions through the factor's `nth` and `indexOf`, for every factor and every `n ≥ 0`.
- **FR-004** A ranking is transported along a bijection, with both operations expressed by the bijection, its inverse and the operations of the factor.
- **FR-005** The existence of an enumeration and a chosen enumeration are separate categories with a functor between them. The choice functor is published without a computation, and its composites with the forgetful functor are identified.
- **FR-006** A module with a finite chosen basis, over any ring with a ranked carrier, is enumerated by transport of the power of the ranked ring along the coordinate bijection. The bijection is in `LeanCategories/Modules`, the traversal in `LeanCategories/Foundation`, and the composite in `LeanCategories/Foundation/Enumeration/OfCoordinates.lean`. No file in `LeanCategories/Modules` names an enumeration.
- **FR-007** The power ring with its projections is a product in commutative rings. The power algebra maps to the power ring and to the module `Rⁿ` by the forgetful functors.
- **FR-008** Every pair of parallel forgetful routes used by these objects has a published cell, or a published statement that the two are different.
- **FR-009** A module structure on an abelian group is given by a homomorphism to its endomorphism ring, and for ℤ it is unique. The construction is an equivalence of categories. A family of additive maps that is no action is refused, with the equation that fails.
- **FR-010** Finitely supported functions from `ℕ` to a finite or denumerable ranked set with a base point of rank 0 have a chosen enumeration, with closed forms in both directions. The set is finite exactly if the set of values has one element.
- **FR-011** A module with a basis indexed by `ℕ` is enumerated through FR-010, and `R[x]` with the monomial basis is an instance, over an infinite and over a finite ring.
- **FR-012** ℚ has a ranking whose value is the number of valid codes below the code of a rational number.
- **FR-013** Every published object, functor, comparison and derived operation has a registry row, and the laws of a publication are collected in one namespace that a consumer imports.
- **FR-014** A hypothesis of commutativity, finiteness, denumerability or nontriviality occurs only where a proof uses it. The docstring of the declaration gives the reason.
- **FR-015** For a commutative ring `K` the algebra `K[x]` with the element `x` has the universal property of the free commutative algebra on one element, and is determined by it.
- **FR-016** Every publication of this feature contains a file in `LeanCategories/Demo/` that prints the values of its tables in mathematical notation.

## Success criteria

- **SC-001** The values in the tables of [interface.md](interface.md) are proved without `native_decide`.
- **SC-002** `#eval` of `(rankedIntegers.power 2).nth 4` and of `(rankedIntegers.power 2).indexOf ![7, -3]` gives `![-1, -1]` and `204`.
- **SC-003** `grep -rn "antidiagonalTuple\|finFunctionFinEquiv\|RankedSet\|EnumeratedSetCat" LeanCategories/Modules LeanCategories/Algebra` finds nothing: the traversal is defined in `LeanCategories/Foundation` only.
- **SC-004** Every row of the tables of new rows is found by its identifier in the registry snapshot test.
- **SC-005** Position 5 of `ℤ[x]` is `−1 − x` and the position of `x` is 8. Position 5 of `(ℤ/2ℤ)[x]` is `1 + x²`.
- **SC-006** The first five positions of ℚ hold 0, −1, −1/2, 1, 1/2.

## Out of scope

The rank-preserving category and its obligations are in feature 013. The ranking of the residue rings is in feature 013 (T012). Products of different factors, coproducts, words, subsets and quotients of enumerated sets and enumerations of finitely supported functions on other index sets are in version 2.
