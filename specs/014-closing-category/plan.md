# Plan: sets with injective maps

## Order

| Task | Result | Budget |
|---|---|---|
| T002 | `docs/roles/formalization.md`, checked against the finished tools | 1h |
| T001 | the category, its functor to sets, the core and the cardinalities | 4h |
| T007 | the limits and colimits that the functor to sets preserves | 2h |
| T003 | subsets of fixed size, partial inverse, counting | 4h |
| T005 | disjoint unions, their monoidal structure and amalgams | 3h |
| T004 | registry rows of the categories, functors, constructors and obligations | 4h |
| T006 | regions, cells, route answers, tests of the rows, publication | 3h |

T002 comes first because the document is what the author of the other tasks reads. The category and preservation laws (T002, T001, T007) form v1.27; subsets, inverses and counting (T003) form v1.28; disjoint union and the complete registry publication (T005, T004, T006) form v1.19. These three outcomes run in that dependency order. Each publishes after its last task and the passing push check. The complete task texts remain in [records/v1.19.md](records/v1.19.md); the task list records their milestone assignments.

## Files

| File | Written by | Content |
|---|---|---|
| `LeanCategories/Foundation/MonoSets.lean` | T001 | definitions and theorems, no registry |
| `LeanCategories/Foundation/MonoLimits.lean` | T007 | pullbacks, equalizers and filtered colimits |
| `LeanCategories/Foundation/MonoSubsets.lean` | T003 | `Sub_k`, partial inverse, words without repeats |
| `LeanCategories/Foundation/MonoSums.lean` | T005 | disjoint union, copairing criterion, amalgam |
| `LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean` | T004, T006 | registry rows and the comparisons with registered functors |
| `LeanCategories/Demo/MonoSets.lean` | T006 | values of the constructions on small sets, for readers |
| `tests/Registry/MonoSets.lean` | T006 | checks of the rows |

## Choices already made

- The category is Mathlib's `CategoryTheory.WideSubcategory (MorphismProperty.monomorphisms (Type u))`. A structure of its own would repeat the proofs of the category laws and of faithfulness.
- `Sub_k(X)` is Mathlib's `Set.powersetCard X k`, which is what `CasCatalogue.Foundation.TwoSubsets.twoSubsets` already uses for `k = 2`. The comparison on the core then has identity components.
- The partial inverse has its values in Mathlib's `PartialFun`. The registry has no constructor for opposite categories, so the opposite of `PartialFun` is registered as a category of its own, with the statement that a morphism `X → Y` in it is a partial map `Y ⇀ X`.
- The registry has no constructor for the product of two categories either. The source of the disjoint union is registered as the category `MonoSetsPairs` of pairs of sets with pairs of injections, which is `MonoSetCat × MonoSetCat`.
- The disjoint union is the type `X ⊕ Y`, which is what the registered coproduct of sets selects. Mathlib's monoidal structure from finite coproducts uses an arbitrary chosen coproduct; the two are compared by a natural isomorphism, and evaluation uses `X ⊕ Y`.
- The indicator map `X → [2]` is the computed form of the inclusion into the power set. For a decidable subset it carries the same information as the element of `𝒫(X)`, and it needs no wire form for subsets of an arbitrary set. The published transformation still has the registered power set functor as its target.
- Counting has no computed form of its own. The list of injections is the list of words of the existing product traversal with the words with repeats removed.
- The class of injective maps of `cat.sets` is registered by feature 013. This feature adds the fact that the functor to sets has its values in it, and defines no second class.
- There is no injection from an infinite set to a finite set. This is registered as a fact, so that a report does not show an arrow case that cannot occur.

## Failure

If a task passes its budget it is handed back and split along the files and statements of its record. A missing row kind, an operation that cannot be expressed or a contradiction in the catalogue file is reported as described in the role document; the reporting task waits for the correcting task and its measured time does not run meanwhile.
