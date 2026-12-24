# Version 4: formal interfaces of forms, lattices and research computations

**Depends on:** version 3, [feature 016](../016-version-3/spec.md).

## Purpose

Bilinear and quadratic forms on modules, integral lattices with their genera, and finite quadratic modules. Forms take values in a module, and nondegeneracy, symmetry and integrality are properties that define full subcategories with inclusions.

This feature gives every item of these categories in the [category catalogue](../012-category-interfaces/spec.md) its Lean declaration, its proofs and its registry row.

## What the version delivers

| Milestones | Mathematics |
| --- | --- |
| v4.1–v4.10 | Bilinear, quadratic, sesquilinear and symplectic forms with values in a module; radicals, orthogonal sums, change of rings; forms relative to a chosen basis; sums of squares. |
| v4.30–v4.45 | Integral lattices, duals, discriminant groups with their forms, overlattices, isometries, genera and spinor genera, binary quadratic forms, definite and Lorentzian lattices. |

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
