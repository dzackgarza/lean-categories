# Proofs of the open units

`INDEX.tsv` has one row for each unit that was marked `Agent: open-high` or `Agent: open-standard` on main at
lean-categories c7b864b9, cas-dsl ab9209b, lean-cas-dsl-leaf-contracts 8dfd505, lean-cas-dsl-leaves 74653ad.

- Units with a complete file set: 176 (lean-categories 162, cas-dsl 7, leaves 5, contracts 2).
- Units without one: none. Units proved in part: none.

`<repo>/<feature>/<unit>/` contains the files of the unit at their path in the repository.

Columns of `INDEX.tsv`:
- `new_files`: do not exist on main; copy them.
- `changed_files`: whole files, made from main at the commits above. If main has changed such a file since then, apply the
  replacements of the unit's record instead of copying, because a copy removes the newer change.
- `file_state_after`: the file already contains the change of the named unit, so that unit lands first.
- `prerequisites_in_plan`: land after these. A Lean file imports the files of these units.
- `checked`: what was run on 24 Dec 2026.
  - 150 Lean units: one `lake build` of all their modules together, in a clone with the pinned Mathlib, exit 0, without
    `sorry`, `native_decide` and new axioms; and every statement printed in the unit's record occurs unchanged in the file.
  - 24 other units: the acceptance commands of the record, in a fresh clone, in the order of the prerequisites.
  - cas-dsl T301, T196: all commands except `check_corpus.py`, which is written by the open task T195, and the Lean build of
    `Withdrawn.lean`, which needs the pinned lean-categories.
- Not run for any unit: `just test-commit`. The tick in the task document is not in the files; the landing commit makes it.

`_not_open_units/` has files that belong to no open unit: cas-dsl T562 to T564 (checked questions that are not in the plan),
the files of lean-cas-dsl-leaves T010 (its parts T032 to T036 are the open units), and `InfiniteZeroForm.lean`
(an optional part of lean-categories 015 T19009).
