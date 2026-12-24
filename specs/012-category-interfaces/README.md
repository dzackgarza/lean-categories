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
