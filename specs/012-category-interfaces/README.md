# Category interfaces

This directory contains the interface catalogue: for every category of the project, the complete list of its constructors, methods, functors, universal constructions, comparisons, decisions and theorems, each stated once on the most general category where it is true.

| File | Content |
| --- | --- |
| [spec.md](spec.md) | purpose, requirements and readers |
| [plan.md](plan.md) | how the catalogue becomes declarations, tests and implementations |
| [format.md](format.md) | the normative format, the coverage rule, how an item is added or changed |
| [existence-and-choice.md](existence-and-choice.md) | the pairs of categories "it exists" and "it is given", with the functors between them |
| `items/<slug>.md` | one file per category |
| `sources.tsv`, `coverage/*.tsv` | the inventory of earlier requirements and of the operations of Sage, with the reason for each excluded row |
| [formal-comparison.tsv](formal-comparison.tsv) | the result of the comparison of every item with the pinned Mathlib and with this library ([below](#comparison-with-mathlib-and-with-this-library)) |
| `groups.tsv` | the group of each of the 88 numbered categories; categories without a number have no row ([format.md, section 4](format.md#4-coverage)) |
| [check_catalogue.py](check_catalogue.py) | the checker of the commit tier |
| [check_names.py](check_names.py), [check_names.lean](check_names.lean) | the check of every cited Lean name on a built checkout ([format.md, section 5](format.md#5-the-checker)) |

## Finding something

- An identifier such as `046.nth` is the heading `### 046.nth` in the file `items/046-enumerated-sets.md`: `grep -rn "^### 046.nth" items`.
- All items that depend on an item: `grep -ln "needs:.*046.nth" items/*.md`.
- The place of a method of Sage: search for its name in `sources.tsv`, then for the identifier of that row in `items/` and `coverage/`.
- The number of items of each category: `python3 check_catalogue.py --stats`.
- The type of a cited declaration: `python3 check_names.py --signatures names.tsv` writes one line per name with its kind, module, signature and the items that cite it.

## Reading an item

`statement` is the definition or theorem. `as-functor` says on which maps the operation is natural. `compute` says where a value can be computed at all. `engines` lists functions of existing systems and is information for the author of an implementation; it does not restrict the statement. `test` has one true and one false statement. The other keys are explained in [format.md](format.md#3-an-item).

## Comparison with Mathlib and with this library

The line `formal` of each of the 5,517 items was compared with the pinned Mathlib and with `LeanCategories/`. `formal-comparison.tsv` has one row per item: the result, what was looked at, and a note.

| Result | Items | Meaning |
| --- | --- | --- |
| `citation correct` | 1,710 | the types of the cited declarations were printed or read and give the statement |
| `citation corrected` | 1,914 | a cited name was missing or stated something else; the item now cites the right declaration, or says what is missing |
| `partly exists` | 450 | declarations exist for a part of the item; the item cites them and names the rest as new |
| `exists` | 13 | the item was marked new, and the declaration exists; the item now cites it |
| `new confirmed` | 1,430 | no declaration was found |

What this does not establish:

- `new confirmed` rests on searches (at least two per item, over the names, the documentation strings and the source text of about 395,000 declarations). It is not a proof that the declaration is absent under another name. The task that builds the item searches once more before it defines anything.
- That a cited declaration gives the statement of the item was decided by reading its type. No Lean proof connects the two. The proof belongs to the task that builds the item.
- Of the modules of this library outside the default build, only the cited ones were compiled; the others were searched as source text. T130 and T500 to T506 of [feature 002](../002-foundational-corpus-sweeps/tasks.md) bring all modules into the build.
- These cited files do not compile with the pinned Mathlib, so their declarations were read as source only: `Algebra/OneDimensionalPrincipalDivisorData.lean`, `Algebra/RiemannSurfaceDivisorData.lean` with the files `RiemannSurfaceLinearSystemData.lean` and `RiemannSurfaceAbelJacobiData.lean` that import it, `Schemes/RelativePicardData.lean`, `Topology/FourManifoldIntersectionData.lean`, `Topology/NeronSeveriCohomologyData.lean` and `AlgebraicGeometry/SerreEllAdicHomologyData.lean`. T500 to T506 repair them.

A change of the pinned Mathlib is followed by `check_names.py`, which finds removed and renamed declarations. The table is not repeated then.
