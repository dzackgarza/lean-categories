# Plan of version 3: formal interfaces of algebras, presented groups, commutative algebra, topology, geometry

## Order

Use the [shared delivery order](https://github.com/dzackgarza/cas-dsl/blob/main/specs/003-version-3/plan.md#order).
Use the worked result and checks in [tasks.md](tasks.md). A Lean client must be able to import the declarations, apply the laws and reproduce the examples. Keep the route answers and counterexamples with their proofs. CAS seals the examples independently before the backend work and publishes them with the integrated calculation.

## Roles

| Work | Role | Milestones | Procedure |
| --- | --- | --- | --- |
| declarations, proofs, registry rows, route answers | formalization | `v3.N` | [docs/roles/formalization.md](../../docs/roles/formalization.md) |

One task is one commit by one agent in one role. A task names the files that it may change, a budget of at most 4 hours and the commands that show that it is done. When the budget is used up, the task is handed back and divided along its items; the budget is not raised. A milestone has at most 48 planned hours over all repositories. Each repository publishes its accepted contribution as a whole.

## Where the tasks come from

The [structured plan](plan.json) owns the outcomes, tasks, budgets and
prerequisites. The [task list](tasks.md) shows the resulting order and the
completed work supported by Git evidence. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md#rule-that-turns-catalogue-items-into-tasks)
describes how to derive the units from each worked example. When the
assignment changes, update the [delivery assignments](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/deliveries.tsv)
and the [outcome order](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/outcomes.tsv) with the plan. Regenerate into a fresh directory
and run `python3 scripts/plan_versions.py check --repos ..` from cas-dsl.

The milestones without catalogue categories are described in the records of this feature or in the task document of the feature that owns their subject; `plan/milestones.tsv` names the feature.

## When something is missing

A catalogue item whose statement is false or cannot be expressed is corrected in its category file by a commit of its own that gives the counterexample or the missing construction; the declaration follows in the next commit. The statement is not weakened to a special case.
