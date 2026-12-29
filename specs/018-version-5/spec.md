# Version 5: formal interfaces of the Sage families, comparison and closing obligations

**Depends on:** version 4, [feature 017](../017-version-4/spec.md).

## Purpose

The remaining families of the catalogue: the mathematics that is documented as classes and categories in Sage and has no place in an earlier version. Each family is a category with its morphisms and its functors to the categories of versions 2 to 4, and combinatorial models are objects with a stated isomorphism to what they model.

This feature gives every item of these categories in the [category catalogue](../012-category-interfaces/spec.md) its Lean declaration, its proofs and its registry row.

## What the version delivers

Use the [programme index](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) for execution order and [the task list](tasks.md) for the examples and checks. The identifiers in each row locate the work in that scope. The table includes related results in features [002](../002-foundational-corpus-sweeps/plan.md), [004](../004-abelian-projectivity/plan.md), [005](../005-catalogue-foundation-and-release/plan.md), [006](../006-reflection-and-toric-geometry/plan.md), [008](../008-manifolds-hodge-and-periods/plan.md).

| Scope and milestones | Mathematics |
| --- | --- |
| `V5-FAM-ORD` · v5.1–v5.10, v5.520–v5.522, v5.1000–v5.1005 | Semilattices and lattices in the sense of order theory, frames, graded and locally finite posets. |
| `V5-FAM-SGP` · v5.11–v5.15, v5.523, v5.1006 | Inverse, finite and generated semigroups, quasigroups, ordered monoids. |
| `V5-FAM-ALG` · v5.16–v5.26, v5.524–v5.531, v5.1007–v5.1009 | Finite-dimensional, semisimple, quaternion, cluster, Jordan, diagram and differential graded algebras; Hopf algebras of combinatorics. |
| `V5-FAM-LIE` · v5.28–v5.53, v5.532–v5.542, v5.1010–v5.1018 | Root systems, Weyl and Coxeter groups, Lie and Kac–Moody algebras, Hecke algebras, quantum groups, crystals and representations. |
| `V5-FAM-GRA` · v5.55–v5.66, v5.543–v5.546, v5.548–v5.553, v5.1019–v5.1025 | Graphs, networks, matroids, designs, codes, automata, games, propositional formulas. |
| `V5-FAM-TAB` · v5.67–v5.81, v5.554–v5.562, v5.1026–v5.1028 | Partitions, compositions, words, tableaux, trees, symmetric functions, species. |
| `V5-FAM-CVX` · v5.82–v5.85, v5.563–v5.565, v5.1029 | Polyhedra, cones, fans, lattice polytopes, linear and conic programs. |
| `V5-FAM-ALGGEO` · v5.472–v5.480, v5.582–v5.583, v5.1037–v5.1039 | Curves, surfaces, abelian and toric varieties, vector bundles, stacks, Hodge structures. |
| `V5-FAM-NUM` · v5.86–v5.91, v5.566–v5.573, v5.1030–v5.1031 | Elliptic curves, modular forms and symbols, L-functions, Drinfeld modules, Dirichlet characters. |
| `V5-FAM-TOP` · v5.481–v5.497, v5.584–v5.589, v5.1040–v5.1046 | Simplicial sets and complexes, CW complexes, knots, manifolds, smooth maps, Lie groups. |
| `V5-FAM-ANA` · v5.92–v5.99, v5.574–v5.581, v5.1032–v5.1036 | Special functions, differential equations, transforms, probability, symbolic expressions. |

Further milestones hold tasks with full records:

| Scope and milestones | Mathematics |
| --- | --- |
| `V5-COR` · v5.100–v5.125, v5.127–v5.135, v5.137–v5.457, v5.800–v5.958 | The foundational corpus of definitions and theorems. |
| `V5-GEO` · v5.458–v5.471 | Projectivity of abelian varieties, reflection groups and fans, manifolds, Hodge structures and periods. |
| `V5-HI` · v5.498–v5.514, v5.700–v5.707 | Statements about homotopy coherent and derived structures. |

[Feature 005](../005-catalogue-foundation-and-release/plan.md) supplies further results. In v5.700–v5.707 the nerve preserves the operations on modules, forms, algebras, ideals, schemes and topological, graded and differential structures.

## Requirements

- **FR-001**: Every native item has the row of its kind: a theorem without a program is a proved theorem, a 2-cell has a `cell` row, a structural or non-computable item has the row of that kind, and every other native item has one obligation row. The declaration of an obligation row is a functor or a natural transformation on the full category of the `statement:` line, its laws are proved, at least one law relates two inputs, and one example is proved.
- **FR-002**: Every derived item has a derivation row that composes the items of its `origin:` line. It has no second definition.
- **FR-003**: Every category has one row with its objects and morphisms, and one functor for each category of its `forgets-to:` line.
- **FR-004**: Every pair of parallel functors that the route report lists has an answer: an equality, a natural isomorphism with its coherence, or a proof that the functors differ.
- **FR-005**: A hypothesis has a reason in its docstring. Existence is a property, and a chosen basis, enumeration, presentation or embedding is part of the object of a category of its own with a functor that forgets the choice.
- **FR-022**: The crystal capability includes the concrete registered category `cat.crystals` and its structural functor to `cat.sets`, as required by [the original crystal requirement](../001-catalogue-inputs-for-the-cas/spec.md). The opaque port `oport.crystals.sets` is absent before crystal operations are formalized.

## Success criteria

- **SC-001**: For every category of the version `lake exe cas-catalogue-routes --category <id>` ends `0 unanswered, 0 coherence equations open`.
- **SC-002**: `python3 scripts/check_statement.py` prints `0 findings`.
- **SC-003**: `just test-push` exits 0 at the end of every milestone. There is no `sorry`, no new axiom and no lint warning.

## Out of scope

How a value is computed is not part of this feature. A declaration is not restricted to inputs for which an algorithm is known; such an input set is registered as a region.
