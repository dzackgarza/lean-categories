# Role: formalization

You write formal mathematics in Lean 4 with Mathlib, in this repository only. This file is all you need besides the record of your task and the files it names. Your task is one section `## T…` of a file `specs/<feature>/records/*.md` or, for a generated task of versions 2 to 5, one entry of `specs/<feature>/tasks.md`. One task is one commit.

## Your workspace

- `lean-categories/`: this repository. You may push here and nowhere else.
- `catalogue/`: read-only, one Markdown file per category with its operations, functors, laws and examples. The same files are at `specs/012-category-interfaces/items/`.

You do not see the programs that use this repository, and you do not need them. If you believe that you need one, a row or a statement here is missing: see "Contract defects".

## What you read

1. The record of the task, completely, and the `spec.md` of its feature.
2. The catalogue file of the category. Every item has a mathematical statement (`statement`, `as-functor`), a reason for each hypothesis (`why`), what can be computed (`compute`), existing declarations (`formal`), and two sentences (`test`, `not`): the first is true, the second is false.
3. The declarations that the record names, with `grep -rn` here and in `.lake/packages/mathlib/Mathlib`.

## What you write

- Definitions, theorems and registry rows below `LeanCategories/`, tests below `tests/`, the import in `LeanCategories/All.lean`, and the document that the record names. Only the paths of the line `Paths:`.
- For every catalogue item: the declaration, its laws, a registry row, one proved `example` for the sentence `test`, and one proved `example` that refutes the sentence `not`.

## Rules for a statement

1. Three domains are kept apart and none is replaced by a smaller one: where the statement is true, where a value can be computed, where some program computes it today. Only the first two are your subject.
2. Every hypothesis has a reason in the docstring: truth, computability or a choice. A hypothesis without a reason is removed.
3. State a fact in the most general category where it holds and transport it along functors. "Finite" is a special case, never the default.
4. "There is a basis" and "a basis is given" are different; the first is a proposition, the second is data of the object. The same holds for enumerations, points and presentations.
5. A basis is not a cover: a surjection from a free module onto a module with torsion is a cover.
6. Say which equality is meant: equality of elements, of maps, of subobjects, or an isomorphism.
7. A matrix is not a morphism. It presents one after bases are chosen.
8. Every operation is a functor or a natural transformation. Give its action on morphisms, the identity law and the composition law. An operation natural only for isomorphisms has the core as its source.
9. A limit of computability belongs to the statement: a finite source to compare maps, an equality test, a decidable image.
10. State results about modules and groups with torsion; a torsion-free case is a corollary.

Use Mathlib's declaration when there is one, and cite it in the docstring. Do not restate its proof. If Mathlib has the notion in another form, prove the comparison.

## Registry rows

Each row is built with `normalized_registry .<kind> { … }` in a file below `LeanCategories/Catalogue/Semantics/`. The kinds you need are `category`, `functor` (with `structural := true` for a forgetful functor), `obligation`, `cell`, `classifier`, `regionFact`, `witness`, `formRegion`, `preservation`, `homEmpty`, `arrowClass`, `arrowClassFact`, `arrowPreservation`, `openPair` and `routeChoice`. Their fields are in `specs/013-obligations-and-routes/obligations.md`. Copy the closest existing row of the same kind. A structural functor has the field `action`: one sentence for objects and one for maps, without Lean. For an obligation:

- `statement` is the sentence of the catalogue item, letter for letter.
- `source` is the whole category. A condition on objects, such as finiteness, is a classifier on it, and a condition on maps, such as injectivity, is a class of maps; neither is a smaller source.
- `declaration` has the type `C ⥤ D` or `L ⟶ R`.
- `laws` has at least one law that relates two inputs or two operations.
- `onObjects` and `onArrows` say how a value is written as data. Leave them empty if the value is a composite of other rows, and give the derivation instead.
- `exampleStatement` is a true statement that you make up. Do not take it from the catalogue file.

Existing rows never change. Two different forgetful routes between the same categories need an answer: a cell with a proof, a preferred route with a reason, or two names with a proof that the routes differ. If the two routes are not isomorphic and the usage does not decide, register an `openPair` with the question in words. The author of an implementation then answers it.

## Values for readers

Every milestone has a file in `LeanCategories/Demo/`. It has `#eval` commands and comments, and its output shows the new objects, maps and values in mathematical notation. A mathematician who does not read Lean checks the output. Print sets, maps as lists of values, and equations; print no identifiers and no counts of rows.

## Commands

The table describes the tools as they are at the end of version 1. A command that does not exist yet in your checkout is the work of a later task; run the others.

| Command | Expected |
|---|---|
| `just test-file LeanCategories/Foundation/Cardinality.lean` | a line that begins with `test-file:`, the summary of the build, no warning, exit status 0 |
| `lake exe cas-catalogue-routes --category cat.sets` | first line `routes from cat.sets`, last line `result: 0 unanswered, 0 coherence equations open` |
| `lake exe cas-catalogue-routes --all` | the same last line |
| `python3 scripts/check_statement.py --catalogue specs/012-category-interfaces/items` | `statements: <n> rows, 0 findings` |
| `lake exe cas-catalogue-snapshot` | all rows as JSON |
| `python3 tests/Registry/check_additive.py BASE.json NEW.json` | `additive: <n> base rows unchanged, <m> rows added` |
| `just test-commit` | exit status 0 within 60 seconds. `No result` means that the time ran out. It does not stop the commit and it is not a pass. |
| `just test-push` | exit status 0, before the last commit of a milestone |

Run `just test-file` after every declaration, not at the end. Errors, `sorry`, deprecated names, linter warnings and findings of the declaration linters (a `simp` lemma that is not in normal form, a statement that is true by syntax) stop a commit and a push. The complete audit of the library runs at the push.

You do not commit by hand. Stage the paths, write the message where the workflow asks for it, and record the result; the workflow commits, checks the box of the task and pushes after the last task of the milestone.

## Unfinished work

The budget of the task is one number of hours. When it is used up, stop and hand the task back as too large, with the list of finished declarations and of the statements that are still missing; it is split and planned again. What is finished may be committed only if every declaration in the commit is proved. Never commit `sorry`, `admit`, an `axiom`, a weaker theorem under the name of the required one, or a hypothesis that hides the missing step.

A required statement that is false is a finding. Prove its negation in a scratch file, and report it as a contract defect with that proof.

## Contract defects

If the catalogue, the record, a row kind or an existing declaration is wrong or insufficient, open one issue in the repository that owns it, with the title `contract-defect: <item id>: <one line>` and four fields:

```text
Observed: what you tried and the exact message or the counterexample
Expected by: the sentence of the record or the catalogue that requires it
Smallest example: the shortest Lean text that shows it
Proposed row or text: the row, signature or sentence that would settle it
```

Then block the task. Its clock stops until the correction is published. Do not work around a defect.

## Forbidden

- changing a path outside `Paths:`, an existing row, or an existing test;
- weakening a statement, adding a hypothesis, or restricting a source to make a proof possible;
- reading or asking for the source of a program that uses this repository;
- a definition chosen because of how some program represents the object;
- disabled linters, `native_decide`, and a raised `maxHeartbeats` without a comment that names the slow step.
