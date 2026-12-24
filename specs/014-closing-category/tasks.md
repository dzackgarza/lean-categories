# Tasks for [sets with injective maps, formal part](https://github.com/dzackgarza/lean-categories/issues/277)

The tasks below are the authority for the work of this feature. The first list was rendered from the records in [records/](records/), which hold the full text of each task. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v1.19: Sets with injective maps
Deliverable: A published revision in which the category of sets and injective maps, with the twelve items of its catalogue file, is defined, proved and registered.
Inspect: `lake env lean LeanCategories/Demo/MonoSets.lean` prints the injections from {0, 1} to {0, 1, 2}, the image of a two-element subset, a partial inverse, and a copairing of injections that is not injective; `lake exe cas-catalogue-routes --category cat.mono_sets` prints the table of its forgetful routes.
Acceptance: just test-push

### Unit 1: T002
Paths: docs/roles/formalization.md, AGENTS.md
Budget: 1h
- [ ] T002 id = "T002"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#264:T017"]
    requirements = ["FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Run the commands of the formalization role document. Role: integration. Agent: weaker. Proves: a new author can work in this repository from one document. Full text: [records/v1.19.md](records/v1.19.md), section T002."
    acceptance = "- `test \"$(wc -l < docs/roles/formalization.md)\" -lt 150` exits 0.\n- Every command of the document has been run; the commit message lists each with its first output line.\n- `just test-commit` exits 0."

### Unit 2: T001
Paths: LeanCategories/Foundation/MonoSets.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T001 id = "T001"
    order = 1
    prerequisites = ["T002"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the category of sets and injective maps with its first functors. Role: formalization. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`. Agent: weaker. Proves: an author outside the first development can define a category from its catalogue file. Full text: [records/v1.19.md](records/v1.19.md), section T001."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSets.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSets.lean` prints a number of at least 10.\n- `just test-commit` exits 0."

### Unit 3: T007
Paths: LeanCategories/Foundation/MonoLimits.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T007 id = "T007"
    order = 2
    prerequisites = ["T001"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove which limits and colimits the functor to sets preserves. Role: formalization. Items: `087.to-sets`. Agent: weaker. Proves: an author outside the first development can prove a universal property from the library. Full text: [records/v1.19.md](records/v1.19.md), section T007."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoLimits.lean` exits 0 without a warning.\n- `grep -c \"^instance : Preserves\" LeanCategories/Foundation/MonoLimits.lean` prints `3`.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoLimits.lean` prints a number of at least 1.\n- `just test-commit` exits 0."

### Unit 4: T003
Paths: LeanCategories/Foundation/MonoSubsets.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T003 id = "T003"
    order = 3
    prerequisites = ["T001"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define subsets of fixed size, partial inverses and the list of injections. Role: formalization. Items: `087.k-subsets`, `087.k-subsets-inclusion`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: an author outside the first development can define constructions with their laws and algorithms. Full text: [records/v1.19.md](records/v1.19.md), section T003."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSubsets.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSubsets.lean` prints a number of at least 10.\n- `just test-commit` exits 0."

### Unit 5: T005
Paths: LeanCategories/Foundation/MonoSums.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T005 id = "T005"
    order = 4
    prerequisites = ["T001"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the disjoint union of injections and prove that it is not a coproduct. Role: formalization. Items: `087.disjoint-union`. Agent: weaker. Proves: an author outside the first development can use a monoidal structure of the library. Full text: [records/v1.19.md](records/v1.19.md), section T005."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSums.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSums.lean` prints a number of at least 2.\n- `just test-commit` exits 0."

### Unit 6: T004
Paths: LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T004 id = "T004"
    order = 5
    prerequisites = ["T001", "T003", "T005", "T007"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the category, its functors, constructors and obligations. Role: formalization. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.disjoint-union`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`, `087.k-subsets`, `087.k-subsets-inclusion`, `087.two-subsets-comparison`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: a category enters the catalogue by rows alone. Full text: [records/v1.19.md](records/v1.19.md), section T004."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-snapshot | grep -oE '087\\.[a-z-]+' | sort -u | wc -l` prints `9`.\n- `just test-commit` exits 0."

### Unit 7: T006
Paths: LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean, LeanCategories/Demo/MonoSets.lean, tests/Registry/MonoSets.lean, LeanCategories/All.lean, docs/releases/v1.19.md
Budget: 3h
- [ ] T006 id = "T006"
    order = 6
    prerequisites = ["T004"]
    requirements = ["FR-001", "FR-004", "FR-005", "FR-007", "SC-001", "SC-002", "SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Answer the routes of the category, test its rows and publish it. Role: formalization. Items: `087.core-triangle`, `087.cardinality-triangle`, `087.two-subsets-comparison`. Agent: weaker. Proves: a published category has no unanswered pair of routes and states its regions. Full text: [records/v1.19.md](records/v1.19.md), section T006."
    acceptance = "- `just test-file tests/Registry/MonoSets.lean` exits 0 without a warning.\n- `lake env lean LeanCategories/Demo/MonoSets.lean` prints the text of item 4.\n- `lake exe cas-catalogue-routes --category cat.mono_sets` prints `routes from cat.mono_sets` first and `result: 0 unanswered, 0 coherence equations open` last; the same last line for `--all`.\n- `python3 scripts/check_statement.py --catalogue specs/012-category-interfaces/items` prints `statements: <n> rows, 0 findings`.\n- `lake exe cas-catalogue-snapshot > /tmp/new.json && python3 tests/Registry/check_additive.py specs/010-public-api-functorial-transport/base-B.snapshot.json /tmp/new.json` prints a line that starts with `additive:` and exits 0.\n- `just test-push` exits 0."

<!-- itree-task-document:v1:end -->
