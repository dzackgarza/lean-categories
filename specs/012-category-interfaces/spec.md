# Interface catalogue of the categories

## Purpose

The project computes in many categories through one language. An operation is stated once, on the most general category in which it is true, and reaches every other category through functors. This is possible only if it is known, for every category, which operations it has, where they belong and how the categories are connected, before parts of it are formalized or implemented. The catalogue is this knowledge. It is the complete mathematical interface of every category that the project covers, written once and used by all versions.

The catalogue says what is true and what is computable. It does not say what is formalized, what is implemented or when either happens. The registry of this repository states the first, the claims of the leaves state the second, and the roadmap of cas-dsl states the order.

## Content

The catalogue covers the 88 numbered categories, from sets to schemes, and the further categories that their operations need or that existing computer algebra systems and Mathlib treat, among them matrices, presentations, listed sets, root systems, polyhedra, graphs, modular forms and period domains. Its sources are the earlier interface requirements of this project, the operations of Sage as recorded in `sources.tsv`, the manuals and sources of GAP, Oscar with its component packages, SymPy, Singular, PARI and Macaulay2, and Mathlib.

## Readers

| Role | Use of the catalogue |
| --- | --- |
| formalization | the statement to be formalized, its source category, its reasons, its dependencies. The formalization role also corrects the catalogue. |
| test | the statements from which the suite is written: `statement`, `test`, `why`. A test is derived from the catalogue and never from the output of an engine. |
| contract | the identifiers and the classification native or derived, as they arrive in the registry rows |
| leaf | explanation of the mathematics and the list of engine functions. What a leaf must provide is stated by the contract repository; if the two differ, the leaf author reports a defect. |
| core, integration | the meaning of identifiers in reports. The core role derives no behaviour for a particular item from it. |

Every working area has a read-only copy of `items/`. Only the formalization role commits changes. Another role that finds an error reports it as described in [AGENTS.md](../../AGENTS.md#reporting-a-defect).

## Requirements

- **FR-001 (completeness).** Every category has one file, and every operation that belongs to it has an item. Every row of `sources.tsv` is specified by an item or excluded with a permitted reason.
- **FR-002 (generality).** An item is stated on the most general category where it is true. No item is repeated for a subcategory.
- **FR-003 (reasons).** Every hypothesis has its reason: truth with a counterexample, computability with the obstruction, or a choice.
- **FR-004 (existence and choice).** A category whose objects carry chosen data and the category where such data exist are different files, joined by a functor, as [existence-and-choice.md](existence-and-choice.md) states.
- **FR-005 (functoriality).** Every operation names the maps on which it is natural: all maps, isomorphisms, or another class that contains the identities and is closed under composition.
- **FR-006 (comparison).** Every pair of parallel composites of forgetful functors has an answer in the header of the category that introduces it, or a question there, if the mathematics and its usage do not decide between two routes that are not isomorphic.
- **FR-007 (no system in the mathematics).** Names, hypotheses and domains of items do not follow from the behaviour or class structure of a computer algebra system.
- **FR-008 (tests).** Every item has a true and a false statement from which tests are written without further decisions.
- **FR-009 (stable identifiers).** Identifiers are permanent. Items are corrected and extended, not renamed or deleted.
- **FR-010 (check).** The checker passes at every revision of the main branch.

## Success criteria

- **SC-001.** `python3 specs/012-category-interfaces/check_catalogue.py` ends with a line that contains `uncovered 0; 0 errors`, and its exit status is 0.
- **SC-002.** The plan generator of cas-dsl assigns every item to a milestone. `python3 scripts/check_plan.py` in cas-dsl passes.
- **SC-003.** After a milestone that formalizes a category, `python3 scripts/check_statement.py --catalogue specs/012-category-interfaces/items` prints `0 findings`.

## Not part of this feature

Lean declarations and registry rows belong to the features that formalize the items. The value forms of the contract, the selection of engines and the milestones are not stated here.
