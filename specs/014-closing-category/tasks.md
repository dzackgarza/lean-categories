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

### Unit 2: T008

Paths: `LeanCategories/Foundation/MonoSets/HomInjective.lean`
Budget: 1h

- [ ] T008 id = "T008"
    order = 1
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T008 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `hom_injective`. Role: formalization. Agent: open-standard. Every morphism is an injective function. It is part of T001. Full text: [records/units/T008.md](records/units/T008.md)."
    acceptance = "just test-file on HomInjective.lean passes, and the check command of the record prints `accepted`."

### Unit 3: T009

Paths: `LeanCategories/Foundation/MonoSets/InjectionId.lean`
Budget: 1h

- [ ] T009 id = "T009"
    order = 2
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T009 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injection_id`. Role: formalization. Agent: open-standard. The identity function gives the identity morphism. It is part of T001. Full text: [records/units/T009.md](records/units/T009.md)."
    acceptance = "just test-file on InjectionId.lean passes, and the check command of the record prints `accepted`."

### Unit 4: T010

Paths: `LeanCategories/Foundation/MonoSets/InjectionComp.lean`
Budget: 1h

- [ ] T010 id = "T010"
    order = 3
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T010 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injection_comp`. Role: formalization. Agent: open-standard. The composite of two injections is the injection of the composite function. It is part of T001. Full text: [records/units/T010.md](records/units/T010.md)."
    acceptance = "just test-file on InjectionComp.lean passes, and the check command of the record prints `accepted`."

### Unit 5: T011

Paths: `LeanCategories/Foundation/MonoSets/InjectiveOfComp.lean`
Budget: 1h

- [ ] T011 id = "T011"
    order = 4
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T011 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injective_of_comp`. Role: formalization. Agent: open-standard. If `g ∘ f` is injective, then `f` is injective. It is part of T001. Full text: [records/units/T011.md](records/units/T011.md)."
    acceptance = "just test-file on InjectiveOfComp.lean passes, and the check command of the record prints `accepted`."

### Unit 6: T012

Paths: `LeanCategories/Foundation/MonoSets/InstDecidableInjectiveOfFintypeOfDecidableEq.lean`
Budget: 1h

- [ ] T012 id = "T012"
    order = 5
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T012 and the passing recipes of its acceptance"}
    goals = []
    description = "Decide whether a map from a finite set is injective. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSets/InstDecidableInjectiveOfFintypeOfDecidableEq.lean` proves `instance [Fintype X] [DecidableEq X] [DecidableEq Y] (f : X → Y) : Decidable (Function.Injective f)`, a statement of the section T001 of records/v1.19.md. It is part of T001. Full text: [records/units/T012.md](records/units/T012.md)."
    acceptance = "just test-file on InstDecidableInjectiveOfFintypeOfDecidableEq.lean passes, and the check command of the record prints `accepted`."

### Unit 7: T013

Paths: `LeanCategories/Foundation/MonoSets/ToSetsObjBijective.lean`
Budget: 1h

- [ ] T013 id = "T013"
    order = 6
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T013 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toSets_obj_bijective`. Role: formalization. Agent: open-standard. Every set is the underlying set of exactly one object. It is part of T001. Full text: [records/units/T013.md](records/units/T013.md)."
    acceptance = "just test-file on ToSetsObjBijective.lean passes, and the check command of the record prints `accepted`."

### Unit 8: T014

Paths: `LeanCategories/Foundation/MonoSets/ToSetsNotFull.lean`
Budget: 1h

- [ ] T014 id = "T014"
    order = 7
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T014 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toSets_not_full`. Role: formalization. Agent: open-standard. The functor to sets is not full: a constant map on two elements is not injective. It is part of T001. Full text: [records/units/T014.md](records/units/T014.md)."
    acceptance = "just test-file on ToSetsNotFull.lean passes, and the check command of the record prints `accepted`."

### Unit 9: T015

Paths: `LeanCategories/Foundation/MonoSets/NoBinaryProduct.lean`
Budget: 1h

- [ ] T015 id = "T015"
    order = 8
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T015 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `no_binary_product`. Role: formalization. Agent: open-standard. The set with two elements has no product with itself in the category of injective maps. It is part of T001. Full text: [records/units/T015.md](records/units/T015.md)."
    acceptance = "just test-file on NoBinaryProduct.lean passes, and the check command of the record prints `accepted`."

### Unit 10: T016

Paths: `LeanCategories/Foundation/MonoSets/CoreToMonoEssSurjIso.lean`
Budget: 1h

- [ ] T016 id = "T016"
    order = 9
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T016 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `coreToMono_essSurj_iso`. Role: formalization. Agent: open-standard. Every isomorphism of the category of injective maps comes from a bijection. It is part of T001. Full text: [records/units/T016.md](records/units/T016.md)."
    acceptance = "just test-file on CoreToMonoEssSurjIso.lean passes, and the check command of the record prints `accepted`."

### Unit 11: T017

Paths: `LeanCategories/Foundation/MonoSets/CoreTriangleApp.lean`
Budget: 1h

- [ ] T017 id = "T017"
    order = 10
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T017 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `coreTriangle_app`. Role: formalization. Agent: open-standard. The comparison of the two functors is the identity function at every set. It is part of T001. Full text: [records/units/T017.md](records/units/T017.md)."
    acceptance = "just test-file on CoreTriangleApp.lean passes, and the check command of the record prints `accepted`."

### Unit 12: T018

Paths: `LeanCategories/Foundation/MonoSets/MkLeMkIff.lean`
Budget: 1h

- [ ] T018 id = "T018"
    order = 11
    prerequisites = ["T008"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T018 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mk_le_mk_iff`. Role: formalization. Agent: open-standard. `|X| ≤ |Y|` holds exactly when there is an injection from `X` to `Y`. It is part of T001. Full text: [records/units/T018.md](records/units/T018.md)."
    acceptance = "just test-file on MkLeMkIff.lean passes, and the check command of the record prints `accepted`."

### Unit 13: T019

Paths: `LeanCategories/Foundation/MonoSets/ToCardinalitiesSurjective.lean`
Budget: 1h

- [ ] T019 id = "T019"
    order = 12
    prerequisites = ["T008"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T019 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toCardinalities_surjective`. Role: formalization. Agent: open-standard. Every cardinal number is the cardinality of a set. It is part of T001. Full text: [records/units/T019.md](records/units/T019.md)."
    acceptance = "just test-file on ToCardinalitiesSurjective.lean passes, and the check command of the record prints `accepted`."

### Unit 14: T020

Paths: `LeanCategories/Foundation/MonoSets/ToCardinalitiesNotFaithful.lean`
Budget: 1h

- [ ] T020 id = "T020"
    order = 13
    prerequisites = ["T008"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T020 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toCardinalities_not_faithful`. Role: formalization. Agent: open-standard. The functor to cardinal numbers is not faithful: the set with two elements has two bijections to itself. It is part of T001. Full text: [records/units/T020.md](records/units/T020.md)."
    acceptance = "just test-file on ToCardinalitiesNotFaithful.lean passes, and the check command of the record prints `accepted`."

### Unit 15: T021

Paths: `LeanCategories/Foundation/MonoSets/NoCardinalityOnMaps.lean`
Budget: 1h

- [ ] T021 id = "T021"
    order = 14
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T021 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `no_cardinality_on_maps`. Role: formalization. Agent: open-standard. No functor on all maps has the cardinality as its value on every set, because a map from two elements to one element exists. It is part of T001. Full text: [records/units/T021.md](records/units/T021.md)."
    acceptance = "just test-file on NoCardinalityOnMaps.lean passes, and the check command of the record prints `accepted`."

### Unit 16: T001
Paths: LeanCategories/Foundation/MonoSets.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T001 id = "T001"
    order = 15
    prerequisites = ["T002", "T008", "T009", "T010", "T011", "T012", "T013", "T014", "T015", "T016", "T017", "T018", "T019", "T020", "T021"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the category of sets and injective maps with its first functors. Role: formalization. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`. Agent: weaker. Proves: an author outside the first development can define a category from its catalogue file. Full text: [records/v1.19.md](records/v1.19.md), section T001."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSets.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSets.lean` prints a number of at least 10.\n- `just test-commit` exits 0."

### Unit 17: T007
Paths: LeanCategories/Foundation/MonoLimits.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T007 id = "T007"
    order = 16
    prerequisites = ["T001"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove which limits and colimits the functor to sets preserves. Role: formalization. Items: `087.to-sets`. Agent: weaker. Proves: an author outside the first development can prove a universal property from the library. Full text: [records/v1.19.md](records/v1.19.md), section T007."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoLimits.lean` exits 0 without a warning.\n- `grep -c \"^instance : Preserves\" LeanCategories/Foundation/MonoLimits.lean` prints `3`.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoLimits.lean` prints a number of at least 1.\n- `just test-commit` exits 0."

### Unit 18: T003
Paths: LeanCategories/Foundation/MonoSubsets.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T003 id = "T003"
    order = 17
    prerequisites = ["T001"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define subsets of fixed size, partial inverses and the list of injections. Role: formalization. Items: `087.k-subsets`, `087.k-subsets-inclusion`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: an author outside the first development can define constructions with their laws and algorithms. Full text: [records/v1.19.md](records/v1.19.md), section T003."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSubsets.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSubsets.lean` prints a number of at least 10.\n- `just test-commit` exits 0."

### Unit 19: T005
Paths: LeanCategories/Foundation/MonoSums.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T005 id = "T005"
    order = 18
    prerequisites = ["T001"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the disjoint union of injections and prove that it is not a coproduct. Role: formalization. Items: `087.disjoint-union`. Agent: weaker. Proves: an author outside the first development can use a monoidal structure of the library. Full text: [records/v1.19.md](records/v1.19.md), section T005."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSums.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSums.lean` prints a number of at least 2.\n- `just test-commit` exits 0."

### Unit 20: T004
Paths: LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T004 id = "T004"
    order = 19
    prerequisites = ["T001", "T003", "T005", "T007"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the category, its functors, constructors and obligations. Role: formalization. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.disjoint-union`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`, `087.k-subsets`, `087.k-subsets-inclusion`, `087.two-subsets-comparison`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: a category enters the catalogue by rows alone. Full text: [records/v1.19.md](records/v1.19.md), section T004."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-snapshot | grep -oE '087\\.[a-z-]+' | sort -u | wc -l` prints `9`.\n- `just test-commit` exits 0."

### Unit 21: T006
Paths: LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean, LeanCategories/Demo/MonoSets.lean, tests/Registry/MonoSets.lean, LeanCategories/All.lean, docs/releases/v1.19.md
Budget: 3h
- [ ] T006 id = "T006"
    order = 20
    prerequisites = ["T004"]
    requirements = ["FR-001", "FR-004", "FR-005", "FR-007", "SC-001", "SC-002", "SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Answer the routes of the category, test its rows and publish it. Role: formalization. Items: `087.core-triangle`, `087.cardinality-triangle`, `087.two-subsets-comparison`. Agent: weaker. Proves: a published category has no unanswered pair of routes and states its regions. Full text: [records/v1.19.md](records/v1.19.md), section T006."
    acceptance = "- `just test-file tests/Registry/MonoSets.lean` exits 0 without a warning.\n- `lake env lean LeanCategories/Demo/MonoSets.lean` prints the text of item 4.\n- `lake exe cas-catalogue-routes --category cat.mono_sets` prints `routes from cat.mono_sets` first and `result: 0 unanswered, 0 coherence equations open` last; the same last line for `--all`.\n- `python3 scripts/check_statement.py --catalogue specs/012-category-interfaces/items` prints `statements: <n> rows, 0 findings`.\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-B.snapshot.json .tmp-new.json` prints a line that starts with `additive:` and exits 0.\n- `just test-push` exits 0."

<!-- itree-task-document:v1:end -->
