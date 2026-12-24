# Plan of version 3: formal interfaces of algebras, presented groups, commutative algebra, topology, geometry

## Order

The milestones are done in the order of their numbers `v3.1`, `v3.2`, … in [tasks.md](tasks.md). The same number stands for the same part of the mathematics in every repository. The scopes come in the order of the table in [spec.md](spec.md), and inside a scope an item comes after the items that it needs. The complete list with titles, hours and categories is [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) of cas-dsl.

A milestone passes through the repositories in this order:

1. lean-categories publishes the declarations and rows of `v3.N`.
2. cas-dsl commits the sealed statements, milestone `v3.Na`.
3. lean-cas-dsl-leaf-contracts exports the obligations of `v3.N`.
4. lean-cas-dsl-leaves implements them and publishes its audit.
5. cas-dsl integrates the published revisions, milestone `v3.Nb`.

A repository without work in a part has no milestone with that number.

## Roles

| Work | Role | Milestones | Procedure |
| --- | --- | --- | --- |
| declarations, proofs, registry rows, route answers | formalization | `v3.N` | [docs/roles/formalization.md](../../docs/roles/formalization.md) |

One task is one commit by one agent in one role. A task names the files that it may change, a budget of at most 4 hours and the commands that show that it is done. When the budget is used up, the task is handed back and divided along its items; the budget is not raised. A milestone has at most 48 planned hours over all repositories and is pushed as a whole.

## Where the tasks come from

The generated tasks were written by [`scripts/plan_versions.py`](https://github.com/dzackgarza/cas-dsl/blob/main/scripts/plan_versions.py) of cas-dsl from the category catalogue, with the rule of the [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md#rule-that-turns-catalogue-items-into-tasks). Since then [tasks.md](tasks.md) is the authority: a change is made there, and `python3 scripts/plan_versions.py check` in cas-dsl prints each difference from the catalogue.

The milestones without catalogue categories are described in the records of this feature or in the task document of the feature that owns their subject; `plan/milestones.tsv` names the feature.

## When something is missing

A catalogue item whose statement is false or cannot be expressed is corrected in its category file by a commit of its own that gives the counterexample or the missing construction; the declaration follows in the next commit. The statement is not weakened to a special case.
