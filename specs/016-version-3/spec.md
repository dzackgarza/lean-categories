# Version 3: formal interfaces of algebras, presented groups, commutative algebra, topology, geometry

**Depends on:** version 2, [feature 015](../015-version-2/spec.md).

## Purpose

The categories that are built on modules and rings, the first categories of spaces, and the first geometric objects. A choice that a computation needs, such as generators, a presentation, a basis or an embedding, is part of the object of its own category with a functor that forgets it.

This feature gives every item of these categories in the [category catalogue](../012-category-interfaces/spec.md) its Lean declaration, its proofs and its registry row.

## What the version delivers

Use the [programme index](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) for execution order and [the task list](tasks.md) for the examples and checks. The identifiers in each row locate the work in that scope. The table includes related results in features [001](../001-catalogue-inputs-for-the-cas/plan.md), [005](../005-catalogue-foundation-and-release/plan.md), [007](../007-scheme-and-stack-geometry/plan.md), [009](../009-algebraic-category-catalogue/plan.md).

| Scope and milestones | Mathematics |
| --- | --- |
| `V3-SET` · v3.3–v3.11, v3.200–v3.214, v3.400–v3.405 | Constructions on sets, orders, cardinals and monoids that version 2 does not need: ordinal functions beyond the basic arithmetic, dualities and completions of ordered sets, list and polynomial functors, finite selections, free magmas. |
| `V3-GRP` · v3.12–v3.22, v3.215–v3.219, v3.406–v3.411 | Groups given by generators, permutations, matrices, presentations or polycyclic data; group extensions; crossed modules; free products with amalgamation, special subgroups and classifications of actions. |
| `V3-RNG` · v3.23–v3.42, v3.220–v3.222, v3.224–v3.234, v3.412–v3.426 | The classes of integral domains from unique factorization to Euclidean; local and Noetherian rings; polynomial and power series rings; number fields and function fields; ordered and valued fields; real numbers with enclosures. |
| `V3-MOD` · v3.43–v3.53, v3.235–v3.239, v3.241–v3.242, v3.427–v3.442 | Classes of modules and what distinguishes them: chain conditions, simple and semisimple modules, projective, injective and flat modules; tensor, symmetric, exterior and divided powers; Ext and Tor; localization and completion; extension of scalars as a fibration. |
| `V3-ALG-A` · v3.54–v3.62, v3.443–v3.447 | Algebras over a commutative ring, commutative and associative algebras, structure constants for a chosen basis, bimodules. |
| `V3-ALG-B` · v3.63–v3.74, v3.244–v3.245, v3.247–v3.249, v3.448–v3.455 | Bialgebras, Hopf algebras and coalgebras; graded, filtered and super modules; complexes and homology; modules over a group. |
| `V3-CAT` · v3.75–v3.77, v3.251, v3.456–v3.458 | Categories, functors, natural transformations and adjunctions as objects of computation. |
| `V3-TOP` · v3.78–v3.85, v3.253–v3.258, v3.459–v3.462 | Topological, Hausdorff, compact, metric, complete and uniform spaces; topological commutative monoids; infinite sums. |
| `V3-GEO` · v3.86–v3.94, v3.259–v3.262, v3.463–v3.465 | Schemes, schemes over a ring, affine and projective schemes with chosen equations, varieties, quasi-coherent sheaves, divisors and line bundles. |

Further milestones hold tasks with full records:

| Scope and milestones | Mathematics |
| --- | --- |
| `V3-INP` · v3.1–v3.2, v3.740–v3.743 | Approximation, radicals, factorization, series, linear maps given by formulas and cyclic modules have registered meanings. |
| `V3-SCH` · v3.95–v3.106 | Reflexive sheaves and divisor classes, blowups and cyclic covers, algebraic spaces and stacks, deformations, log pairs, moduli of stable pairs and curves. |
| `V3-ALGCAT` · v3.107 | Every category of algebra has its registry row and a path of functors to the category of sets. |
| `V3-REL` · v3.109–v3.111, v3.700–v3.708 | The registry is exported reproducibly, and nine independent additions work without a change of an old declaration. |

[Feature 005](../005-catalogue-foundation-and-release/plan.md) supplies further results. The independent consumer and eight individual constructions are in v3.700–v3.708. The quandle calculation in v3.110 and their combined use in v3.111 complete the nine additions.

## Requirements

- **FR-001**: Every native item has the row of its kind: a theorem without a program is a proved theorem, a 2-cell has a `cell` row, a structural or non-computable item has the row of that kind, and every other native item has one obligation row. The declaration of an obligation row is a functor or a natural transformation on the full category of the `statement:` line, its laws are proved, at least one law relates two inputs, and one example is proved.
- **FR-002**: Every derived item has a derivation row that composes the items of its `origin:` line. It has no second definition.
- **FR-003**: Every category has one row with its objects and morphisms, and one functor for each category of its `forgets-to:` line.
- **FR-004**: Every pair of parallel functors that the route report lists has an answer: an equality, a natural isomorphism with its coherence, or a proof that the functors differ.
- **FR-005**: A hypothesis has a reason in its docstring. Existence is a property, and a chosen basis, enumeration, presentation or embedding is part of the object of a category of its own with a functor that forgets the choice.
- **FR-006**: The ordinal capability has a checked example that separates a well-order from its underlying set. The least element belongs to the order, and no functor chooses a well-order for every set. The source obligation is [the original chosen-data test](../010-public-api-functorial-transport/spec.md).

## Success criteria

- **SC-001**: For every category of the version `lake exe cas-catalogue-routes --category <id>` ends `0 unanswered, 0 coherence equations open`.
- **SC-002**: `python3 scripts/check_statement.py` prints `0 findings`.
- **SC-003**: `just test-push` exits 0 at the end of every milestone. There is no `sorry`, no new axiom and no lint warning.

## Out of scope

How a value is computed is not part of this feature. A declaration is not restricted to inputs for which an algorithm is known; such an input set is registered as a region.
