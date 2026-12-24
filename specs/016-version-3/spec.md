# Version 3: formal interfaces of algebras, presented groups, commutative algebra, topology, geometry

**Depends on:** version 2, [feature 015](../015-version-2/spec.md).

## Purpose

The categories that are built on modules and rings, the first categories of spaces, and the first geometric objects. A choice that a computation needs, such as generators, a presentation, a basis or an embedding, is part of the object of its own category with a functor that forgets it.

This feature gives every item of these categories in the [category catalogue](../012-category-interfaces/spec.md) its Lean declaration, its proofs and its registry row.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v3.3–v3.11 | Constructions on sets, orders, cardinals and monoids that version 2 does not need: ordinal functions beyond the basic arithmetic, dualities and completions of ordered sets, list and polynomial functors, finite selections, free magmas. |
| v3.12–v3.22 | Groups given by generators, permutations, matrices, presentations or polycyclic data; group extensions; crossed modules; free products with amalgamation, special subgroups and classifications of actions. |
| v3.23–v3.42 | The classes of integral domains from unique factorization to Euclidean; local and Noetherian rings; polynomial and power series rings; number fields and function fields; ordered and valued fields; real numbers with enclosures. |
| v3.43–v3.53 | Classes of modules and what distinguishes them: chain conditions, simple and semisimple modules, projective, injective and flat modules; tensor, symmetric, exterior and divided powers; Ext and Tor; localization and completion; extension of scalars as a fibration. |
| v3.54–v3.62 | Algebras over a commutative ring, commutative and associative algebras, structure constants for a chosen basis, bimodules. |
| v3.63–v3.74 | Bialgebras, Hopf algebras and coalgebras; graded, filtered and super modules; complexes and homology; modules over a group. |
| v3.75–v3.77 | Categories, functors, natural transformations and adjunctions as objects of computation. |
| v3.78–v3.85 | Topological, Hausdorff, compact, metric, complete and uniform spaces; topological commutative monoids; infinite sums. |
| v3.86–v3.94 | Schemes, schemes over a ring, affine and projective schemes with chosen equations, varieties, quasi-coherent sheaves, divisors and line bundles. |

Further milestones hold tasks with full records:

| Milestones | Mathematics |
| --- | --- |
| v3.1–v3.2 | Approximation, radicals, factorization, series, linear maps given by formulas and cyclic modules have registered meanings. |
| v3.95–v3.106 | Reflexive sheaves and divisor classes, blowups and cyclic covers, algebraic spaces and stacks, deformations, log pairs, moduli of stable pairs and curves. |
| v3.107–v3.108 | Every category of algebra has its registry row and a path of functors to the category of sets. |
| v3.109–v3.111 | The registry is exported reproducibly, and nine independent additions work without a change of an old declaration. |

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
