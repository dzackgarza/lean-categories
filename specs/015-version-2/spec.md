# Version 2: formal interfaces of the ordinary categories: sets, orders, groups, rings, modules

**Depends on:** version 1: features [010](../010-public-api-functorial-transport/spec.md), [011](../011-rankings-and-frames/spec.md), [013](../013-obligations-and-routes/spec.md) and [014](../014-closing-category/spec.md).

## Purpose

The categories on which all later mathematics is built: sets, ordered sets, magmas up to groups, semirings up to fields, and modules with all the classes of modules in daily use. Each category has all sets, all groups or all modules over the ring as its objects. A restriction such as finiteness is a condition on a statement with a reason, never part of the category, unless the category is named after it.

This feature gives every item of these categories in the [category catalogue](../012-category-interfaces/spec.md) its Lean declaration, its proofs and its registry row.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v2.28–v2.32 | All sets and all maps: composition, equality, products, coproducts, equalizers, coequalizers, fibre products, pushouts, limits and colimits of small diagrams, exponentials, images; the category of arrows. |
| v2.33–v2.38 | Isomorphisms of sets; cardinals with sum, product and power; operations that need finiteness; subobjects, their Boolean operations, and predicates on points and on subsets. |
| v2.39–v2.41 | Sets over and under a fixed set, pointed sets and their adjunctions, sets with an endomorphism. |
| v2.42–v2.45 | The order of cardinalities; countable sets, where an enumeration exists; enumerated and listed sets, where one is chosen; maps that preserve positions. |
| v2.46–v2.48 | Quotients by relations, injective maps, relations, partial maps, diagrams of sets. |
| v2.49–v2.56 | Preorders, partial and linear orders, well-orders with ordinal arithmetic, Boolean algebras. |
| v2.57–v2.63 | Magmas, semigroups and monoids, written multiplicatively and additively; free monoids and presentations. |
| v2.64–v2.70 | Groups and abelian groups; subgroups, normal subgroups and quotients; actions, orbits, stabilizers and torsors; arrows of groups. |
| v2.71–v2.76 | Semirings, rings, commutative rings, division rings and fields; units, characteristic, localization, the ring of integers. |
| v2.77 | Ideals and their operations; ideals with chosen generators; Gröbner bases for a chosen monomial order; finite fields. |
| v2.78–v2.85 | All modules over a ring and all linear maps: kernels, cokernels, direct sums and products, Hom and tensor product, change of rings; free modules on a set with their universal property. |
| v2.86–v2.92 | Modules with a chosen basis, coordinates, free and finitely generated modules, matrices relative to chosen bases, normal forms, decompositions over a principal ideal domain. |
| v2.93–v2.105 | Submodules and quotient modules with their lattice operations; isomorphisms of modules and their invariants; modules with a point; finitely presented modules and presentations; endomorphisms and their normal forms; vector spaces. |

Further milestones hold tasks with full records:

| Milestones | Mathematics |
| --- | --- |
| v2.19–v2.21 | The gate compiles every module of the library (feature 002). Published declarations on ordinals, annihilators, flat and finite free modules and integral lattices hold in their natural generality. |
| v2.22–v2.27 | Numerals, written forms, binders and chosen data have one registered meaning. |
| v2.106–v2.107 | Modules over an integral domain with a chosen decomposition into a free and a torsion part, and the operations that keep one. |

## Requirements

- **FR-001**: Every native item has the row of its kind: a theorem without a program is a proved theorem, a 2-cell has a `cell` row, a structural or non-computable item has the row of that kind, and every other native item has one obligation row. The declaration of an obligation row is a functor or a natural transformation on the full category of the `statement:` line, its laws are proved, at least one law relates two inputs, and one example is proved.
- **FR-002**: Every derived item has a derivation row that composes the items of its `origin:` line. It has no second definition.
- **FR-003**: Every category has one row with its objects and morphisms, and one functor for each category of its `forgets-to:` line.
- **FR-004**: Every pair of parallel functors that the route report lists has an answer: an equality, a natural isomorphism with its coherence, or a proof that the functors differ.
- **FR-005**: A hypothesis has a reason in its docstring. Existence is a property, and a chosen basis, enumeration, presentation or embedding is part of the object of a category of its own with a functor that forgets the choice.

## Success criteria

- **SC-001**: For every category of the version `lake exe cas-catalogue-routes --category <id>` ends `0 unanswered, 0 coherence equations open`.
- **SC-002**: `python3 scripts/check_statement.py` prints `0 findings`.
- **SC-003**: `just test-push` exits 0 at the end of every milestone. There is no `sorry`, no new axiom and no lint warning.

## Out of scope

How a value is computed is not part of this feature. A declaration is not restricted to inputs for which an algorithm is known; such an input set is registered as a region.
