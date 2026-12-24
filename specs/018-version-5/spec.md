# Version 5: formal interfaces of the Sage families, comparison and closing obligations

**Depends on:** version 4, [feature 017](../017-version-4/spec.md).

## Purpose

The remaining families of the catalogue: the mathematics that is documented as classes and categories in Sage and has no place in an earlier version. Each family is a category with its morphisms and its functors to the categories of versions 2 to 4, and combinatorial models are objects with a stated isomorphism to what they model.

This feature gives every item of these categories in the [category catalogue](../012-category-interfaces/spec.md) its Lean declaration, its proofs and its registry row.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v5.1–v5.10 | Semilattices and lattices in the sense of order theory, frames, graded and locally finite posets. |
| v5.11–v5.15 | Inverse, finite and generated semigroups, quasigroups, ordered monoids. |
| v5.16–v5.26 | Finite-dimensional, semisimple, quaternion, cluster, Jordan, diagram and differential graded algebras; Hopf algebras of combinatorics. |
| v5.27–v5.54 | Root systems, Weyl and Coxeter groups, Lie and Kac–Moody algebras, Hecke algebras, quantum groups, crystals and representations. |
| v5.55–v5.66 | Graphs, networks, matroids, designs, codes, automata, games, propositional formulas. |
| v5.67–v5.81 | Partitions, compositions, words, tableaux, trees, symmetric functions, species. |
| v5.82–v5.85 | Polyhedra, cones, fans, lattice polytopes, linear and conic programs. |
| v5.472–v5.480 | Curves, surfaces, abelian and toric varieties, vector bundles, stacks, Hodge structures. |
| v5.86–v5.91 | Elliptic curves, modular forms and symbols, L-functions, Drinfeld modules, Dirichlet characters. |
| v5.481–v5.497 | Simplicial sets and complexes, CW complexes, knots, manifolds, smooth maps, Lie groups. |
| v5.92–v5.99 | Special functions, differential equations, transforms, probability, symbolic expressions. |

Further milestones hold tasks with full records:

| Milestones | Mathematics |
| --- | --- |
| v5.100–v5.457 | The foundational corpus of definitions and theorems. |
| v5.458–v5.471 | Projectivity of abelian varieties, reflection groups and fans, manifolds, Hodge structures and periods. |
| v5.498–v5.514 | Statements about homotopy coherent and derived structures. |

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
