# Plan: from the catalogue to a working category

The catalogue is complete before the first category of version 2 is formalized. This feature has no tasks of its own. Its items are the input of the tasks of all versions.

## One category

1. The allocation rules of the [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) assign each item to a milestone. If an item needs an item of a later milestone, it moves to that milestone.
2. A program in cas-dsl generates the task records of the milestone. Records for this repository are in the feature directories of the versions: [015-version-2](../015-version-2/) for version 2, and one directory for each later version.
3. The formalization role writes, for each item of its task, the Lean declaration, the laws as theorems and the registry row that carries the identifier of the item. For the category it writes the category row, the forgetful functors with a sentence for what each does to objects and to maps, the regions, and the answers to the parallel routes. It also writes a file of `LeanCategories/Demo/` that prints the new objects, maps and values for readers who do not read Lean. The report `lake exe cas-catalogue-routes --category <id>` ends with `0 unanswered, 0 coherence equations open`.
4. The test role writes the statements of `test` and further statements from the laws, before an implementation exists.
5. The contract role exports the obligations of the native items.
6. The leaf role claims the regions that its implementation covers. A region is a property of objects with a class of maps. If the category has a pair of routes that was left open, the leaf role answers it in the manifest, and the next revision of this repository publishes the answer as a row.

The roles do not read each other's work. What passes from one to the next is the catalogue, the registry rows, the exported obligations and the tagged suite.

## What the parts of an item become

| Key of the item | Result |
| --- | --- |
| identifier | identifier of the obligation row, name in the contract, name in a claim, name of the test family |
| `statement`, `as-functor` | type of the Lean declaration; source category and class of maps of the obligation |
| `why` | documentation of each hypothesis; the named regions and classes of maps, if a hypothesis is one of computability |
| `origin: derived …` | a definition by composition; no obligation for a leaf |
| `compute: not computable …` | a declaration without a value form in the contract |
| `formal: mathlib …` | the declaration that is reused |
| `needs` | prerequisites of the task |
| `test` | statements of the suite |
| `engines` | first engine that a leaf task uses; no effect elsewhere |

## Work on the catalogue itself

A correction is one commit with the message form of [format.md, section 7](format.md#7-changing-an-item). It changes only files of this directory. The checker is run before the commit. If the corrected item is formalized already, the correction of the declaration is a separate task with a corrected statement as its input; the first examples of this kind are in [V2-FIX](../015-version-2/records/V2-FIX.md).

Tasks that have not started are generated again after a change. Tasks that are finished are not reopened by an addition; the new item gets its own task.
