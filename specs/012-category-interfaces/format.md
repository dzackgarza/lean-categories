# Format of the interface catalogue

This document is normative for the files in `items/`, `coverage/`, `sources.tsv` and `groups.tsv`. [check_catalogue.py](check_catalogue.py) checks the mechanical part of it. The [rules for a mathematical statement](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/architecture/statement-rules.md) apply to every item.

## 1. Files

One file `items/<slug>.md` describes one category or one parameterized family of categories. The file is the complete specification of the interface of that category: every constructor, method, functor, universal construction, comparison, decision and theorem that belongs to it.

A slug has one of two forms.

- `NNN-name`, for example `025-modules-r`, for the categories with a number from 001 to 088. The number is part of every item identifier of the file: `025.kernel`.
- `name`, for example `matrices-r`, for every other category. The full slug is part of the identifier: `matrices-r.smith-form`.

A file is plain text with Unicode mathematical symbols. A line starts with a key and a colon. A line without a key continues the value of the previous key. Files do not contain tables, other headings, or notes to the reader about future work.

## 2. Header of a file

All lines are required, in this order.

```text
# <slug>: <name of the category>
objects: <what an object is, with all its data and laws>
morphisms: <what a morphism is, and which data it preserves>
kind: <existence | chosen | both-none>, optionally followed by an explanation in parentheses
paired-with: <slug of the category that has the same thing as chosen data or as existence, with the item id of the functor between them; or none>
equality: <which equalities occur here: of elements, of maps, of subobjects, isomorphism of objects; which are decidable, and under which hypotheses>
forgets-to: <the item ids of all declared functors out of this category; or none>
parallel-routes: <every pair of parallel composites of declared functors that this category introduces, with its answer; or none>
```

`kind` is `existence` if the objects satisfy a statement "there exists …", `chosen` if the witness is part of the object, and `both-none` if the distinction does not occur. The pairs are explained in [existence-and-choice.md](existence-and-choice.md).

`parallel-routes` gives one of four entries for each pair:

- `cell <item id>`: an invertible 2-cell relates the two composites; its components are named;
- `preferred <route>`: the composites are not isomorphic or no isomorphism is chosen, and one of them is the meaning of the unqualified name;
- `two functors <id> <id>`: both composites have their own names, and the unqualified name is invalid;
- `open <question>`: the composites are not isomorphic, both readings occur in the literature, and no theorem decides which one the unqualified name means. The question says in words what each composite does to an object. The registry then has a row `openPair`, and an implementation answers it ([section 11.8 of the interface of obligations](../013-obligations-and-routes/obligations.md#118-a-pair-that-is-left-open)). When the answer has become a row, the entry of the header is changed to `preferred` or `two functors`.

## 3. An item

An item starts with its identifier in a heading of level three. All eleven keys are required, in this order.

```text
### <prefix>.<item-name>
kind: constructor | method | functor | universal | cell | comparison | decision | theorem | map
statement: <the mathematical statement, with types and all hypotheses>
as-functor: <the operation as a functor or natural transformation between named categories>
why: <one reason for each hypothesis; or none>
origin: native | derived <item id> <item id> ...
compute: <the largest domain on which it is computable, the data needed, the algorithm; or not computable: <reason>>
engines: <system: function (address of its documentation or source) ; ...; or none>
formal: mathlib <name> | lean-categories <name or registry id> | elsewhere <repository and name> | new <what it is built from>
needs: <item ids that the statement or its proof depends on, separated by spaces; or none>
test: <a true statement with a definite value or law> ; not: <a false statement that is close to it>
from: <source ids that the item covers, separated by spaces> ; <free text>
```

| `kind` | Meaning |
| --- | --- |
| `constructor` | builds an object of the category from data |
| `method` | assigns a value to an object |
| `functor` | goes to or from another category, with its action on maps |
| `universal` | a limit, a colimit, an adjoint or another object with a universal property: the object, its structure maps, and the unique map that the property gives |
| `map` | a construction on morphisms, or one specific morphism |
| `comparison` | a canonical map or natural transformation between two constructions, possibly not invertible |
| `cell` | an invertible 2-cell between two composites of functors |
| `decision` | a question with answer yes or no |
| `theorem` | a statement without a value |

### 3.1 The statement

- The statement is made on the most general category in which it is true. An item on a general category reaches a subcategory through the inclusion functor and is not repeated there. A subcategory has only the items that need its hypothesis.
- If a subcategory has a better algorithm for a general item, this is written under `compute` of the general item. It is not a second item.
- Three domains are kept apart. `statement` says where the item is true or defined. `compute` says where it is computable. `engines` says what a system implements. A limit of a system never enters `statement` or `compute`.
- The mathematics comes from the category. The class hierarchy of a computer algebra system is not a source of it.
- A matrix is not a morphism. An item about matrices belongs to a category of matrices, or it takes chosen bases as arguments.
- Equality of elements, equality of maps, equality of subobjects and isomorphism are different items.
- A ring is associative and has a unit, and it is not assumed to be commutative; an item that needs commutativity gives the reason under `why`.
- Modules are left modules, maps act on the left, and matrices over a commutative ring act on column vectors, unless the item states another convention.

### 3.2 The functor

`as-functor` names the source category with its maps, the target, and the action on maps. It says for which maps the operation is natural. If this is not the class of all maps of the category of the file, the correct source category is named: the core, the subcategory of injective maps, the enumeration-preserving maps. A class of maps that is named here contains the identities and is closed under composition; otherwise it is not a category. An operation whose value is an element of the object is a natural transformation or a lift to pointed objects, not a function to a fixed set. If no functoriality exists, the line gives the counterexample.

### 3.3 The reasons

`why` has one clause for every hypothesis on finiteness, countability, decidability, the base ring or a choice. A clause states one of:

- truth: the statement is false without the hypothesis, with a counterexample;
- computability: the statement is true without it, and no algorithm exists or none is known, with the obstruction;
- choice: the value is defined only after data have been chosen.

A hypothesis for which none of these can be written is removed from the statement.

### 3.4 Native and derived items

An item is `derived` if its value is obtained by applying other items: the line lists them in the order of the composition, with the 2-cell if one is used. A derived item is formalized as a definition by that composite. It is never an obligation of a leaf. Every other item is `native`. A native item can still be not computable; then it is an object of the formalization only.

### 3.5 Tests

`test` contains a statement whose truth can be decided from the item alone, with explicit values if possible, and after `not:` a statement that is false. The false statement fails for a mathematical reason, not because of its form. The two together must distinguish the correct operation from an obvious wrong one, for example from a constant.

### 3.6 Open wording

The words `TBD`, `TODO`, "to be specified", "to be decided", "decide later" and "investigate" are refused by the checker. An item that cannot be stated is not written. Mathematics that is unknown, for example whether an algorithm exists, is stated as a fact: "no algorithm is known".

## 4. Coverage

`sources.tsv` has the columns `id`, `group`, `slug`, `text`. It is the inventory of what had been required or observed before the catalogue was written. The prefix of an identifier names its origin:

| Prefix | Rows |
| --- | --- |
| `api` | the obligations of [api-obligations.md](../010-public-api-functorial-transport/api-obligations.md); `api:045-A02` is the second row of category 045 |
| `leaf` | the rows of the interface tables of the category specifications of lean-cas-dsl-leaves; `leaf:045-r02` is the second row of the table |
| `cap` | computations found in the Sage preamble of earlier research code |
| `cat`, `op`, `con` | Sage categories, their methods, and their functorial constructions |
| `m` | public methods of the Sage classes that represent the objects |

Every row is in exactly one of two states.

- **Specified:** the `from` line of at least one item lists its identifier.
- **Excluded:** one line of a file `coverage/<name>.tsv` has the form `<id><TAB>excluded<TAB><reason>`.

A third form, `<id><TAB>moved<TAB><group>:<reason>`, records that a row is covered by the categories of another group. It is information only; the row must still be specified or excluded there.

Only these reasons exclude a row:

- it is not a mathematical operation: printing, conversion of data types, caching, class machinery;
- it is a duplicate of another source row, which is named;
- it is a synonym of a category or a statement of an axiom and not a separate category; the category is named;
- it is an application and not a mathematical interface: ciphers, games, file formats, the control of a solver.

"Too hard", "rare", "not in the first version" and "no system implements it" are not reasons. Rare mathematics gets an item.

`groups.tsv` has the columns `slug` and `group`. It assigns the 88 numbered categories to the groups `sets`, `orders`, `groups`, `rings`, `modules`, `based`, `algebras`, `forms` and `geometry`. A category without a number has no row; its place is found from its slug. The groups have two uses: `check_catalogue.py --group <group>` restricts the coverage report, and an allocation rule of the roadmap may name a group instead of a pattern of identifiers. A new category needs no row.

## 5. The checker

```console
$ python3 specs/012-category-interfaces/check_catalogue.py
...
<n> items in <k> categories; sources <s>, uncovered 0; 0 errors, <w> warnings
```

The exit status is 0 exactly if there are 0 errors. An error is one of the following: a missing or repeated key; an unknown `kind`, `origin` or `formal`; an identifier that is repeated or does not start with the prefix of its file; an identifier under `needs` or `origin: derived` that does not exist; a cycle in the relation given by `needs`; a `test` without `not:`; open wording; an unknown source identifier; a source row that is neither specified nor excluded; a Mathlib name whose last component does not occur in the Mathlib sources. The Mathlib sources are those of the Lake dependency; `--mathlib DIR` names another checkout. If they are not present, a warning says that names were not checked.

A warning says that a statement contains a word such as "finite" while `why` is `none`. The author reads the item again. The word is allowed if it is part of the notion and not a hypothesis.

The checker searches for the last component of the first Mathlib name only. A second script looks up every cited name of Mathlib, lean-categories and Lean core in one Lean environment:

```console
$ lake build LeanCategories
$ python3 specs/012-category-interfaces/check_names.py
...
<n> names in <m> modules: <f> found, <a> by export, 0 missing; 0 errors, <w> warnings
```

It needs a built checkout and is therefore not part of the commit tier; `--project DIR` names another checkout. Run it after an update of Mathlib and after a change of `formal` lines. An error is a name that is not a declaration, a deprecated name, or a cited source file or module that does not exist. If a module of lean-categories is not built, the message says which one to build. `--signatures FILE` writes the types, to compare them with the statements: a `formal` line states in parentheses what a citation covers if this is less than the item, and names the rest after `new for`.

The checkers do not establish that a statement is true. This is the work of the author, and later of the formal proof.

## 6. Adding an item

1. Search `items/` for the operation. If a more general category has it, nothing is added; better algorithms go to `compute` of the general item.
2. Choose the most general category in which the statement is true. If this category has no file, write the file with its header first, including `paired-with`, `forgets-to` and `parallel-routes`.
3. Write the item at the place in the file that follows the mathematical order: an item comes after the items of the same file that it needs.
4. Give it a new name. The name says what the operation is, in lower case with hyphens, without the name of a system.
5. Run the checker.

A new item belongs to the milestone that the allocation rules of the [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) give for its identifier. The tasks for it are generated from the catalogue; nobody writes them by hand.

## 7. Changing an item

- An identifier is never changed and never used again for another meaning. Registry rows, contracts, claims, tests and tasks refer to it.
- An item is never deleted. If it duplicates another item, its `origin` becomes `derived` with the other item, and its statement says that they agree.
- A false statement is corrected in place. The commit message starts with `catalogue: correct <id>:` and gives the counterexample to the earlier statement. The commit also corrects the items that need this one, found with `grep -n "<id>" items/*.md`.
- A hypothesis may be weakened when the proof does not need it. It may be strengthened only with a counterexample.
- The statement is never changed to agree with a Lean declaration, with the output of an engine or with a test. If they disagree, the mathematics decides which of them is corrected.
- `compute` and `engines` may be extended at any time. They have no effect on the statement.
- The order of the rows in a source document is fixed, because `sources.tsv` refers to positions. New rows are added at the end.

If the declaration, the registry row or a test for a corrected item exists already, the same defect is reported with the issue form of [AGENTS.md](../../AGENTS.md#reporting-a-defect), so that each owner corrects its part.
