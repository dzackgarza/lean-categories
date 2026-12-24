# Tasks for [public API functorial transport](https://github.com/dzackgarza/lean-categories/issues/264)

The tasks below are the authority for the work of this feature. The first list was rendered from the records in [records/](records/), which hold the full text of each task. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed. The workflow also pushes the landed tasks when the assignment of a run ends before the last task of a milestone, as with T011 while T040 waits for another repository. It is pushed at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v1.1: The monoid operation tests compile at the present Mathlib revision
Deliverable: The tests of the monoid operations, adapted to the structure `CategoryTheory.Aut` of the Mathlib revision that `lake-manifest.json` names.
Inspect: `just test-file LeanCategories/Catalogue/Semantics/Algebra/MonoidOperationsTests.lean` exits 0.
Acceptance: just test-push

### Unit 1: T041
Paths: LeanCategories/Catalogue/Semantics/Algebra/MonoidOperationsTests.lean, specs/010-public-api-functorial-transport/**
Budget: 0.5h
- [x] T041 id = "T041"
    order = 0
    prerequisites = []
    requirements = ["FR-011"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Adapt the monoid operation tests to the structure `Aut`. Role: formalization. Agent: weaker. Proves: the push check can pass on the Mathlib revision that the repository uses. Full text: [records/v1.1.md](records/v1.1.md), section T041."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Algebra/MonoidOperationsTests.lean` exits 0.\n- `git diff --stat HEAD~1 -- LeanCategories` names this file only.\n- `just test-commit` exits 0."

## Milestone v1.3a: Finite sets, sums, products and pointed sets as a typed public interface
Deliverable: A push check that builds all outgoing modules and all modules that import them in one run; and registry rows, checked bodies and proved laws for finite sets, their maps, chosen sums and products, pointed sets, free pointing and the coslice under a chosen two-element set, with a snapshot command that lists them.
Inspect: `lake env lean LeanCategories/Demo/PointedSets.lean` prints the values of the constructions on small sets: a map with an added point, a product of pointed sets with its point, the two points selected in a set under two points, and cardinalities.
Acceptance: just test-file LeanCategories/Catalogue/Registry/TransportNameProbes.lean

### Unit 2: T042
Paths: justfile, tests/focused_build/test_focused_build_recipes.py, archives/**, docs/evidence/**, docs/beam-feedback.md, results/**, .tmp/*.lean, FC05U045Probe.lean, FC05U077Bridge.lean, FC05U077Probe.lean, scripts/reference_graph.lean, specs/010-public-api-functorial-transport/**
Budget: 1.5h
- [x] T042 id = "T042"
    order = 1
    prerequisites = ["T041", "dzackgarza/ai-review-ci#589:T010"]
    requirements = ["FR-011"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Let the shared push tier build the outgoing modules and all their importers. Role: integration. Agent: weaker. Proves: the push check of a whole milestone gives a result within its limit of 600 seconds. Full text: [records/v1.3.md](records/v1.3.md), section T042."
    acceptance = "- The library is built with `lake build` before the commands of this list. The changed script imports the whole library, and the checks read that build.\n- `uv sync --locked --project ~/ai-review-ci` ran once on this machine, and the toolchain of `lean-toolchain` is installed.\n- `just test-push` exits 0 at the commit of this task and prints `Test passed: tests/focused_build/test_focused_build_recipes.py`; `git status --short -- . ':!build-timings'` prints nothing after it. The timing records of the run stay new files in `build-timings/`, which this command leaves out; they are committed as `docs/build-timings.md` says.\n- `just test-file tests/focused_build/test_focused_build_recipes.py` exits 0 and prints `17 passed`. `just test-file README.md` exits 2 and prints `test-file: expected one .lean or .py source path`.\n- For the next two items make a clone with `git clone --shared . \"$DIR\"` and `cp -al .lake \"$DIR/.lake\"`, set its `user.name` and `user.email`, and make each change in a commit with `git commit --no-verify` on top of `origin/main`, one at a time. In the clone `just test-push` exits with a status other than 0 for each of these five cases:\n  1. a library module with `example : (1 : Nat) = 2 := rfl` at its end; the output has the error of the compiler;\n  2. a module whose changed declaration type compiles in the module itself, while a module that imports it only through a third one does not compile; the output names that module;\n  3. a new file `scripts/Broken.lean`, outside the library, with the line `example : (1 : Nat) = 2 := rfl`; the output names the file;\n  4. a library module with `theorem pushProbe : True := by sorry` at its end;\n  5. the change of the next item, run as `LEAN_PUSH_BUDGET=1s just test-push`.\n- One push of milestone size: the commit adds `theorem pushProbe : True := trivial` to the end of `LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean`, a module that about 130 files import directly or through others. `just test-push` exits 0 and prints a line `Lean: Lake compiled 1 changed and <n> importing file(s) in <s> s` with `n` at least 120 and `s` less than 600, and a line that begins with `Not checked` and names `Integration/RegistryConsumer/RegistryConsumer.lean`. `git status --short -- . ':!build-timings'` prints nothing after it.\n- `git ls-files 'docs/evidence/**.lean' 'results/*.lean' '.tmp/*.lean' 'FC05*.lean' | wc -l` prints `0`, and `git diff -M100% --summary HEAD~1 HEAD | grep -c 'rename .*(100%)'` prints `24`.\n- `just test-commit` exits 0."

### Unit 3: T001
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/Computation.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/Catalogue.lean, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [x] T001 id = "T001"
    order = 2
    prerequisites = ["T042"]
    requirements = ["FR-001", "FR-002", "FR-005", "FR-006"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Publish finite sets, their maps, isomorphisms, cardinality and arrows. Role: formalization. Items: `001.finite-set`, `001.map`, `001.evaluate`, `001.identity`, `001.compose`, `001.equal-maps`, `001.terminal`, `001.initial`, `001.constant-map`, `002.iso`, `002.compose`, `002.cardinality`, `005.is-finite`, `005.forget-to-sets`, `005.cardinality`, `041.arrow`, `041.square`, `041.domain`, `041.codomain`. Agent: frontier. Proves: every input of a later construction is an object or map of a declared category with a public producer. Full text: [records/v1.3.md](records/v1.3.md), section T001."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem publicFiniteInputs : PublicFiniteInputs`.\n- `just test-file LeanCategories/Catalogue/Registry/ComputationProbes.lean` exits 0.\n- `grep -c 'unregistered computation object' LeanCategories/Catalogue/Registry/Computation.lean` prints `1`.\n- `just test-commit` exits 0."

### Unit 4: T002
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [x] T002 id = "T002"
    order = 3
    prerequisites = ["T001"]
    requirements = ["FR-001", "FR-002", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Publish the chosen sum with its injections, copairing and action on maps. Role: formalization. Items: `001.coproduct`, `005.finite-colimits`. Agent: frontier. Proves: a construction with a universal property is used through its legs and mediating maps, at named endpoints. Full text: [records/v1.3.md](records/v1.3.md), section T002."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem chosenCoproductLaws : ChosenCoproductLaws`.\n- `just test-commit` exits 0."

### Unit 5: T003
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 2h
- [x] T003 id = "T003"
    order = 4
    prerequisites = ["T001"]
    requirements = ["FR-001", "FR-002", "FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Publish pointed sets with their constructor, point and maps. Role: formalization. Items: `062.point`, `062.pointed-set`, `062.forget`. Agent: frontier. Proves: structure on an object is data of the category, returned by a public operation. Full text: [records/v1.3.md](records/v1.3.md), section T003."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem pointedConstructors : PointedConstructors`.\n- `just test-commit` exits 0."

### Unit 6: T004
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [x] T004 id = "T004"
    order = 5
    prerequisites = ["T002", "T003"]
    requirements = ["FR-001", "FR-003", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Construct free pointing from the sum and the singleton, with its functor laws. Role: formalization. Items: `062.add-point`, `001.coproduct`. Agent: frontier. Proves: a functor on a whole category is given by a body made of public operations. Full text: [records/v1.3.md](records/v1.3.md), section T004."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem freePointingLaws : FreePointingLaws`.\n- `just test-commit` exits 0."

### Unit 7: T005
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [x] T005 id = "T005"
    order = 6
    prerequisites = ["T003", "T004"]
    requirements = ["FR-001", "FR-003", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Prove the actions of the carrier functor and of its composite with free pointing. Role: formalization. Items: `062.forget`, `062.add-point`. Agent: weaker. Proves: a composite of functors acts on arrows by its two factors, on every object of the source. Full text: [records/v1.3.md](records/v1.3.md), section T005."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem forgettingCompositeLaws : ForgettingCompositeLaws`.\n- `just test-commit` exits 0."

### Unit 8: T006
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [x] T006 id = "T006"
    order = 7
    prerequisites = ["T001", "T003"]
    requirements = ["FR-001", "FR-003", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Publish the chosen product and the product of pointed sets. Role: formalization. Items: `001.product`, `005.finite-limits`, `062.limits`, `062.forget-limits`. Agent: frontier. Proves: the limit of structured objects is built from the limit of their carriers and their structure maps. Full text: [records/v1.3.md](records/v1.3.md), section T006."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem chosenProductLaws : ChosenProductLaws`.\n- `just test-commit` exits 0."

### Unit 9: T007
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Id.lean, LeanCategories/Catalogue/Semantics/ConstructorCatalogue.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [x] T007 id = "T007"
    order = 8
    prerequisites = ["T002", "T003"]
    requirements = ["FR-001", "FR-003", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Compare the three routes from the coslice under two points to sets. Role: formalization. Items: `061.object`, `061.morphism`, `061.codomain`, `062.coslice-comparison`, `062.coslice-forget`. Agent: frontier. Proves: parallel composites agree by a proved natural isomorphism, or are reported as distinct. Full text: [records/v1.3.md](records/v1.3.md), section T007."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem parallelRouteComparisons : ParallelRouteComparisons`.\n- `just test-commit` exits 0."

### Unit 10: T008
Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean, LeanCategories/Catalogue/Registry/computation-derivations.md, LeanCategories/All.lean, specs/010-public-api-functorial-transport/**, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 2h
- [x] T008 id = "T008"
    order = 9
    prerequisites = ["T004", "T005", "T006", "T007"]
    requirements = ["FR-001", "FR-002", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Prove the separating cases and fix the exact reference of cardinality. Role: formalization. Items: `062.point`, `062.pointed-set`, `002.cardinality`, `005.cardinality`. Agent: frontier. Proves: a missing input is a mathematical fact, and two rows with one declaration stay two rows. Full text: [records/v1.3.md](records/v1.3.md), section T008."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem domainAndIdentityControls : DomainAndIdentityControls`.\n- `just test-file LeanCategories/Catalogue/Registry/ComputationProbes.lean` exits 0.\n- `just test-commit` exits 0."

### Unit 11: T024
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/Snapshot.lean, LeanCategories/Catalogue/Registry/SnapshotMain.lean, LeanCategories/Catalogue/Registry/TransportNameProbes.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransport.lean, LeanCategories/Catalogue/Semantics/Algebra/Automorphisms.lean, LeanCategories/All.lean, lakefile.toml, specs/010-public-api-functorial-transport/**
Budget: 2h
- [ ] T024 id = "T024"
    order = 10
    prerequisites = ["T008", "dzackgarza/ai-review-ci#589:T009"]
    requirements = ["FR-002", "FR-012"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Give the functors their surface names and print the registry snapshot. Role: formalization. Items: `062.pointed-set`, `062.forget`, `062.add-point`, `062.coslice-comparison`, `062.coslice-forget`. Agent: weaker. Proves: a new construction gets its name in the language from its registry row. Full text: [records/v1.3.md](records/v1.3.md), section T024."
    acceptance = "- `just test-file LeanCategories/Catalogue/Registry/TransportNameProbes.lean` exits 0.\n- `lake exe cas-catalogue-snapshot | python3 -c \"import json,sys;r=json.load(sys.stdin);print(sorted(x['name'] for x in r if x['kind']=='functor' and x['name']))\"` prints `['CosliceForget', 'FreePointing', 'PointedProjection', 'SelectPoint(0)', 'SelectPoint(1)']`.\n- `lake exe cas-catalogue-snapshot | grep -c 'fun.pointed'` prints a positive number.\n- The commit check refuses the two faults that a build alone lets pass. In a scratch clone with the build cache, stage each of the following texts as `LeanCategories/Tools/LintFixture.lean`; nothing of it is committed.\n\n  ```lean\n  module\n  public import Mathlib.Tactic\n  example (a b : ℕ) (h : a = b) : a + 0 = b := by\n    simp\n    exact h\n  ```\n\n  ```lean\n  module\n  public import Mathlib.Tactic\n  @[simp] public theorem lintFixture_zero_add_add (a b : ℕ) : 0 + a + b = a + b := by simp\n  ```\n\n  For the first, `just test-commit` prints a line with `linter.flexible` and exits 1; for the second, a line with `linter.declaration.simpNF` and exits 1. With `simpa using h`, and without `@[simp]`, it exits 0.\n- `just test-commit` exits 0."

### Unit 12: T025
Paths: LeanCategories/Demo/PointedSets.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransport.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean, LeanCategories/Catalogue/Registry/TransportNameProbes.lean, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md, specs/010-public-api-functorial-transport/**
Budget: 3h
- [ ] T025 id = "T025"
    order = 11
    prerequisites = ["T024", "T042"]
    requirements = ["FR-001", "FR-002", "FR-005", "FR-012"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish an isomorphism of sets given by two maps and prove its cardinality law. Role: formalization. Items: `002.iso`, `002.compose`, `002.inclusion`, `002.cardinality`. Agent: weaker. Proves: cardinality is a functor on isomorphisms and not on all maps. Full text: [records/v1.3.md](records/v1.3.md), section T025."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem coreMaps : CoreMaps`.\n- `just test-file LeanCategories/Catalogue/Registry/TransportNameProbes.lean` exits 0.\n- `lake exe cas-catalogue-snapshot | grep -c '\"mor.core_sets.make\"'` prints `1`.\n- `lake env lean LeanCategories/Demo/PointedSets.lean` prints the text of item 4.\n- `just test-push` exits 0."

## Milestone v1.3b: A separate package reads the published interface
Deliverable: `docs/toolchain.md`, which states where the Lean toolchain and the Mathlib revision of all repositories are fixed and in which order they change; and the package `Integration/RegistryConsumer`, built with that toolchain against the pushed revision of v1.3a, which resolves every published row, reads every published body and applies the declarations.
Inspect: `just test-registry-consumer` prints a line that begins with `Build completed successfully`; `Integration/RegistryConsumer/lake-manifest.json` names the pushed revision of v1.3a.
Acceptance: just test-registry-consumer

### Unit 13: T011
Paths: Integration/RegistryConsumer/**, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean, justfile, README.md, specs/010-public-api-functorial-transport/**
Budget: 2h
- [ ] T011 id = "T011"
    order = 12
    prerequisites = ["T001", "T002", "T003", "T004", "T005", "T006", "T007", "T008", "T024", "T025"]
    requirements = ["FR-001", "FR-002", "FR-004", "FR-005", "FR-006", "FR-010", "FR-011", "SC-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Check the published interface from the separate registry consumer. Role: formalization. Items: `001.map`, `001.product`, `001.coproduct`, `002.cardinality`, `041.arrow`, `061.object`, `062.pointed-set`, `062.add-point`. Agent: frontier. Proves: a consumer needs only the published rows and bodies, not the source files. Full text: [records/v1.3.md](records/v1.3.md), section T011."
    acceptance = "- `diff lean-toolchain Integration/RegistryConsumer/lean-toolchain` prints nothing; `diff <(jq -r '.packages[] | select(.name == \"mathlib\").rev' lake-manifest.json) <(jq -r '.packages[] | select(.name == \"mathlib\").rev' Integration/RegistryConsumer/lake-manifest.json)` prints nothing; and `grep -cE 'v4\\.[0-9]+' Integration/RegistryConsumer/README.md Integration/RegistryConsumer/lakefile.toml` prints `0` for both files.\n- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportChecks.lean` exits 0, and the file contains `theorem initialPublication : InitialPublication`.\n- `just test-file LeanCategories/Catalogue/Registry/ComputationProbes.lean` exits 0.\n- `just test-registry-consumer` exits 0. The recipe also prepares the dependencies of the package, which the commit and the push of this task need, because they check its changed files in it.\n- `lake exe cas-catalogue-snapshot | grep -cE 'mor.pointed_sets.diagonal|cat.arrows_pointed_sets'` prints `0`.\n- `just test-push` exits 0."

### Unit 14: T040
Paths: docs/toolchain.md, specs/010-public-api-functorial-transport/**
Budget: 0.5h
- [ ] T040 id = "T040"
    order = 13
    prerequisites = ["dzackgarza/lean-cas-dsl-leaf-contracts#16:T023"]
    requirements = ["FR-011"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Record which files fix the Lean toolchain and the Mathlib revision. Role: formalization. Agent: weaker. Proves: the repositories that are built together use one compiler and one Mathlib. Full text: [records/v1.3.md](records/v1.3.md), section T040."
    acceptance = "- `test -f docs/toolchain.md && ! grep -qE 'v4\\.[0-9]+|[0-9a-f]{40}' docs/toolchain.md; echo $?` prints `0`: the document names no version.\n- With a checkout of lean-cas-dsl-leaf-contracts at its `main` beside this one, `diff lean-toolchain ../lean-cas-dsl-leaf-contracts/lean-toolchain` prints nothing, and `diff <(jq -r '.packages[] | select(.name == \"mathlib\").rev' lake-manifest.json) <(jq -r '.packages[] | select(.name == \"mathlib\").rev' ../lean-cas-dsl-leaf-contracts/lake-manifest.json)` prints nothing.\n- `just test-commit` exits 0."

## Milestone v1.15: The published formal baseline is recorded
Deliverable: A tracked snapshot of every registry row of the published revision, and a script that shows whether a later revision only adds rows.
Inspect: `python3 tests/Registry/check_additive.py docs/transport/base-A.snapshot.json <(lake exe cas-catalogue-snapshot)` prints a line that starts with `additive:` and ends with `0 rows added`.
Acceptance: just test-push

### Unit 15: T020
Paths: docs/transport/base-A.toml, docs/transport/base-A.snapshot.json, tests/Registry/check_additive.py
Budget: 1h
- [ ] T020 id = "T020"
    order = 14
    prerequisites = ["T011", "dzackgarza/lean-categories#276:T016"]
    requirements = ["FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Record the formal baseline and write the additivity check. Role: formalization. Agent: weaker. Proves: later mathematics is compared with a fixed baseline by a script. Full text: [records/v1.15.md](records/v1.15.md), section T020."
    acceptance = "- `python3 tests/Registry/check_additive.py --self-test` prints `additive self-test: 3 cases ok`.\n- The command of the field Inspect prints a line that starts with `additive:` and ends with `, 0 rows added`.\n- `grep -cE '\"(mor\\.pointed_sets\\.diagonal|cat\\.arrows_pointed_sets|obj\\.enumerated_sets\\.ranked_rationals)\"' docs/transport/base-A.snapshot.json` prints `0`.\n- `just test-push` exits 0."

## Milestone v1.17a: The diagonal of a pointed set
Deliverable: A published operation that sends a pointed set P to the pointed map P → P × P, with both projection equations and naturality proved.
Inspect: `lake env lean LeanCategories/Demo/Diagonal.lean` prints the diagonal of ({0, 1, 2}, 1) with its values, its two projections, and both sides of the naturality square for one map.
Acceptance: just test-push

### Unit 16: T009
Paths: LeanCategories/Catalogue/Registry/BodyHeads.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [ ] T009 id = "T009"
    order = 15
    prerequisites = ["T006", "T011", "T020", "dzackgarza/cas-dsl#2:T168"]
    requirements = ["FR-001", "FR-002", "FR-007", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Define the diagonal of a pointed set and prove its laws. Role: formalization. Items: `001.diagonal`, `062.limits`. Agent: frontier. Proves: a new operation is a composite of published operations and needs no new computation. Full text: [records/v1.17.md](records/v1.17.md), section T009."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean` exits 0 without a warning; the file contains `theorem diagonalLaws` and the command `run_meta BodyHeads.checkBodies` of item 4.\n- `just test-commit` exits 0 on the staged files."

### Unit 17: T021
Paths: LeanCategories/Demo/Diagonal.lean, docs/releases/v1.17a.md
Budget: 1h
- [ ] T021 id = "T021"
    order = 16
    prerequisites = ["T009"]
    requirements = ["FR-006", "FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the diagonal and show that the publication is additive. Role: formalization. Items: `001.diagonal`. Agent: weaker. Proves: the published baseline is unchanged by a new operation. Full text: [records/v1.17.md](records/v1.17.md), section T021."
    acceptance = "- `lake env lean LeanCategories/Demo/Diagonal.lean` prints the text above.\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-A.snapshot.json .tmp-new.json` exits 0 and prints a line that starts with `additive:`; the number of rows added is the number of lines in the section `## Added`.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-push` exits 0."

## Milestone v1.17b: The category of arrows of pointed sets
Deliverable: A published category whose objects are the pointed maps and whose morphisms are commuting squares, with its domain, codomain and diagonal functors, and a body for each new operation that calls published operations only.
Inspect: `lake env lean LeanCategories/Demo/Arrows.lean` prints two pointed maps, a commuting square between them, a pair of maps that is no square, and the source and target of an arrow; `lake exe cas-catalogue-routes --category cat.arrows_pointed_sets` shows the routes `Domain()` and `Codomain()` with the answer `distinct`.
Acceptance: just test-push

### Unit 18: T010
Paths: LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [ ] T010 id = "T010"
    order = 17
    prerequisites = ["T003", "T009", "T021"]
    requirements = ["FR-001", "FR-003", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Define the arrows of pointed sets with their two functors. Role: formalization. Items: `041.arrow`, `041.square`, `041.domain`, `041.codomain`. Agent: frontier. Proves: a new source category needs no new computation. Full text: [records/v1.17.md](records/v1.17.md), section T010."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean` exits 0 without a warning; the file contains the two commands `run_meta BodyHeads.checkBodies` of item 6. The first is refused with the stated message, and the second shows that each new row has a body and that the bodies call registered rows and use the parts of an arrow only.\n- `lake exe cas-catalogue-routes --category cat.arrows_pointed_sets | grep -c 'rc.arrows_pointed_sets.pointed_sets'` prints a positive number.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-commit` exits 0 on the staged files."

### Unit 19: T608
Paths: LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean, scripts/check_statement.py, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md
Budget: 2h
- [ ] T608 id = "T608"
    order = 18
    prerequisites = ["T010", "dzackgarza/lean-categories#276:T012"]
    requirements = ["FR-001", "FR-003", "FR-004", "FR-005", "FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the diagonal functor on arrows and register the obligations. Role: formalization. Items: `001.diagonal`, `041.domain`, `041.codomain`, `041.identity-functor`, `041.functor-action`. Agent: frontier. Proves: a new source category receives the published operations by composition with a functor. Full text: [records/v1.17.md](records/v1.17.md), section T608."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean` exits 0 without a warning; the file contains `theorem arrowPointedCompositeLaws`, and its last command is the `run_meta BodyHeads.checkBodies` of T010.\n- `lake exe cas-catalogue-snapshot --kind obligation | grep -oE '\"id\": *\"(001\\.diagonal|041\\.domain|041\\.codomain)\"' | sort -u | wc -l` prints 3, and `python3 scripts/check_statement.py` prints a last line that ends with `0 findings`.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-commit` exits 0 on the staged files."

### Unit 20: T022
Paths: LeanCategories/Demo/Arrows.lean, docs/releases/v1.17b.md
Budget: 1h
- [ ] T022 id = "T022"
    order = 19
    prerequisites = ["T608"]
    requirements = ["FR-006", "FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the arrow category and show that the publication is additive. Role: formalization. Items: `041.arrow`, `041.square`, `041.domain`, `041.codomain`. Agent: weaker. Proves: the published baseline is unchanged by a new source category. Full text: [records/v1.17.md](records/v1.17.md), section T022."
    acceptance = "- `lake env lean LeanCategories/Demo/Arrows.lean` prints the text above.\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-A.snapshot.json .tmp-new.json` exits 0 and prints a line that starts with `additive:`; the number of rows added is the number of lines in the section `## Added`.\n- `just test-push` exits 0."

## Milestone v1.18a: Complete publication of the transport mathematics
Deliverable: One published revision whose fixed check proves all public transport interfaces, laws and both fixed extensions, and which a separate project can import.
Inspect: `docs/transport/release.md` lists every published declaration with its laws; `lake env lean LeanCategories/Demo/Arrows.lean` and the same command for `Diagonal.lean` and `PointedSets.lean` print the values that they printed when they were first published.
Acceptance: just test-push

### Unit 21: T012
Paths: LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean, LeanCategories/All.lean, docs/transport/release.md
Budget: 1.5h
- [ ] T012 id = "T012"
    order = 20
    prerequisites = ["T011", "T022", "T608"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-004", "FR-005", "FR-006", "FR-007", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Check and publish the complete transport mathematics. Role: formalization. Items: `001.finite-set`, `001.map`, `001.compose`, `001.product`, `001.coproduct`, `001.diagonal`, `002.cardinality`, `062.point`. Agent: frontier. Proves: the formal part of functorial transport is complete at one importable revision. Full text: [records/v1.18.md](records/v1.18.md), section T012."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean` exits 0 without a warning; the file contains `theorem extensionPublication`, and its last command is `run_meta BodyHeads.checkBodies`.\n- Every identifier and declaration of the table is in the snapshot, and every row that the interface assigns to a task or that v1.17 added is in the table. This command prints nothing:\n  ```bash\n  lake exe cas-catalogue-snapshot > .tmp-new.json\n  python3 - <<'EOF'\n  import re\n  from pathlib import Path\n  words = lambda name: set(re.findall(r'\"([^\"]+)\"', Path(name).read_text()))\n  new, base = words(\".tmp-new.json\"), words(\"docs/transport/base-A.snapshot.json\")\n  rows = re.findall(r\"^\\| `([^`]+)` \\| `([^`]+)` \\|\", Path(\"docs/transport/release.md\").read_text(), re.M)\n  listed = {word for row in rows for word in row}\n  interface = Path(\"specs/010-public-api-functorial-transport/interface.md\").read_text()\n  required = set(re.findall(r\"^\\| `((?!derive)[a-z_]+\\.[^`]+)` .*\\bT0\\d\\d \\|$\", interface, re.M))\n  added = {w for w in new - base if re.match(r\"(cat|obj|mor|fun|cell)\\.(arrows_)?pointed_sets(\\.|$)\", w)}\n  print(*sorted((listed - new) | ((added | required) - listed)), sep=\"\\n\", end=\"\")\n  EOF\n  ```\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-A.snapshot.json .tmp-new.json` exits 0 and prints a line that starts with `additive:`.\n- `just test-commit` exits 0 on the staged files; `just test-push` exits 0.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`."

## Milestone v1.18b: Mathematics chosen after the freeze
Deliverable: The definitions and theorem statements of one new derived construction (named C16) and one new source category (named C17), chosen after the baseline was frozen by a rule that nobody could apply earlier.
Inspect: open `docs/transport/independent-choices.md`; it shows the baseline commit, the two candidate lists, the arithmetic that selected one entry of each and the statements.
Acceptance: just test-push

### Unit 22: T605
Paths: Integration/RegistryConsumer/**
Budget: 0.5h
- [ ] T605 id = "T605"
    order = 21
    prerequisites = ["T012"]
    requirements = ["FR-010", "SC-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Check the publication of the extensions from the separate package. Role: integration. Items: `001.diagonal`, `041.arrow`. Agent: weaker. Proves: the extensions are usable from their published rows and bodies alone. Full text: [records/v1.18.md](records/v1.18.md), section T605."
    acceptance = "- `just test-registry-consumer` exits 0. It builds `RegistryConsumer.lean` under the admission of T011.\n- `git merge-base --is-ancestor \"$(jq -r '.packages[] | select(.name == \"lean_categories\").rev' Integration/RegistryConsumer/lake-manifest.json)\" origin/main` exits 0: the revision is pushed.\n- `just test-commit` exits 0 on the staged files."

### Unit 23: T023
Paths: docs/transport/base-B.toml, docs/transport/base-B.snapshot.json
Budget: 0.5h
- [ ] T023 id = "T023"
    order = 22
    prerequisites = ["T605", "dzackgarza/cas-dsl#2:T182"]
    requirements = ["FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Record the frozen baseline. Role: formalization. Agent: weaker. Proves: later publications are compared with a fixed baseline by a script. Full text: [records/v1.18.md](records/v1.18.md), section T023."
    acceptance = "- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-B.snapshot.json .tmp-new.json` prints a line that starts with `additive:` and ends with `0 rows added`."

### Unit 24: T016
Paths: LeanCategories/Catalogue/Semantics/Foundation/IndependentDerived.lean, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md, tests/Registry/selected_choice.py, docs/transport/independent-choices.md
Budget: 2h
- [ ] T016 id = "T016"
    order = 23
    prerequisites = ["T023"]
    requirements = ["FR-001", "FR-002", "FR-004", "FR-007"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Choose C16 after the freeze and fix its statements. Role: formalization. Agent: weaker. Proves: the derived construction of the trial was not known when the baseline was frozen. Full text: [records/v1.18.md](records/v1.18.md), section T016."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/IndependentDerived.lean` exits 0.\n- `python3 tests/Registry/selected_choice.py C16` prints the number and the title that `independent-choices.md` names as selected.\n- `just test-commit` exits 0 on the staged files.\n- After the commit, `git diff --name-only HEAD~1 -- LeanCategories` prints `LeanCategories/Catalogue/Semantics/Foundation/IndependentDerived.lean` and nothing else."

### Unit 25: T606
Paths: LeanCategories/Catalogue/Semantics/Foundation/IndependentSource.lean, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md, docs/transport/independent-choices.md
Budget: 2h
- [ ] T606 id = "T606"
    order = 24
    prerequisites = ["T016"]
    requirements = ["FR-001", "FR-002", "FR-004", "FR-007"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Choose C17 after the freeze and fix its statements. Role: formalization. Agent: weaker. Proves: the source category of the trial was not known when the baseline was frozen. Full text: [records/v1.18.md](records/v1.18.md), section T606."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/IndependentSource.lean` exits 0.\n- `python3 tests/Registry/selected_choice.py C17` prints the number and the title that `independent-choices.md` names as selected, and `python3 tests/Registry/selected_choice.py C16` prints what it printed after T016.\n- `just test-commit` exits 0 on the staged files.\n- T606 has a commit of its own. After it, `git diff --name-only HEAD~1 -- LeanCategories` prints `LeanCategories/Catalogue/Semantics/Foundation/IndependentSource.lean` and nothing else."

## Milestone v1.18c: Proofs and publication of the independent mathematics
Deliverable: A published revision in which every statement fixed for C16 and C17 is a theorem and both constructions are registered, with every baseline row unchanged.
Inspect: `lake env lean LeanCategories/Demo/Independent.lean` prints both new constructions on their finite examples; `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-B.snapshot.json .tmp-new.json` prints `additive: <n> base rows unchanged, <m> rows added` with m at least 1.
Acceptance: just test-push

### Unit 26: T017
Paths: LeanCategories/Demo/Independent.lean, LeanCategories/Catalogue/Semantics/Foundation/IndependentDerived.lean, LeanCategories/Catalogue/Semantics/Foundation/IndependentSource.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, corpus/foundational-corpus-mapping-*.md, tests/Registry/IndependentPublication.lean, docs/transport/release.md, docs/transport/independent-choices.md
Budget: 3.5h
- [ ] T017 id = "T017"
    order = 25
    prerequisites = ["T016", "T606"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-004", "FR-005", "FR-007", "FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Prove, register and publish C16 and C17. Role: formalization. Agent: weaker. Proves: mathematics published after the freeze is complete and additive. Full text: [records/v1.18.md](records/v1.18.md), section T017."
    acceptance = "- `just test-file tests/Registry/IndependentPublication.lean` exits 0; `grep -c 'BodyHeads.checkBodies' tests/Registry/IndependentPublication.lean` prints 2; `python3 scripts/check_statement.py` prints a last line that ends with `0 findings`. `lake env lean LeanCategories/Demo/Independent.lean` prints the values that `independent-choices.md` states for the finite examples.\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-B.snapshot.json .tmp-new.json` prints a line starting with `additive:` and exits 0.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `grep -c 'Statement : Prop' LeanCategories/Catalogue/Semantics/Foundation/IndependentDerived.lean` equals the number of theorems of the form `: <name>.Statement` in that file, and likewise for `IndependentSource.lean`.\n- `just test-push` exits 0."

## Milestone v1.18d: The independent mathematics used from the separate package
Deliverable: The separate package pins the revision of v1.18c, resolves the rows of C16 and C17 and applies both constructions.
Inspect: `just test-registry-consumer` prints a line that begins with `Build completed successfully`; `Integration/RegistryConsumer/lake-manifest.json` names the pushed revision of v1.18c.
Acceptance: just test-registry-consumer

### Unit 27: T607
Paths: Integration/RegistryConsumer/**
Budget: 0.5h
- [ ] T607 id = "T607"
    order = 26
    prerequisites = ["T017"]
    requirements = ["FR-010", "SC-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Check the independent mathematics from the separate package. Role: integration. Agent: weaker. Proves: mathematics published after the freeze is usable from its published rows and bodies alone. Full text: [records/v1.18.md](records/v1.18.md), section T607."
    acceptance = "- `just test-registry-consumer` exits 0. It builds `RegistryConsumer.lean` under the admission of T011.\n- `git merge-base --is-ancestor \"$(jq -r '.packages[] | select(.name == \"lean_categories\").rev' Integration/RegistryConsumer/lake-manifest.json)\" origin/main` exits 0: the revision is pushed.\n- `just test-commit` exits 0 on the staged files."

## Milestone v2.10: Timing records of every run of this repository
Deliverable: Every setup, build and check of this repository leaves one record in the shared format, which is published with the next commit of the workflow and which the shared reader compares with earlier runs.
Inspect: `just timing-history test-file` prints one line for each recorded run of `just test-file` with its revision, result and duration.
Acceptance: just test-push

### Unit 28: T018
Paths: records/timing/**, docs/build-timings.md
Budget: 1h
- [ ] T018 id = "T018"
    order = 27
    prerequisites = ["dzackgarza/ai#84:T004"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish timing records through the native Git stage. Role: integration. Agent: weaker. Proves: records of a run reach the published history without a further CI step. Full text: [records/later.md](records/later.md), section T018."
    acceptance = "- `git ls-tree -r --name-only HEAD records/timing/ | wc -l` prints a positive number.\n- `git check-ignore records/timing/x.jsonl` prints nothing.\n- `just test-commit` exits 0."

### Unit 29: T019
Paths: justfile, docs/build-timings.md
Budget: 1h
- [ ] T019 id = "T019"
    order = 28
    prerequisites = ["dzackgarza/ai-review-ci#573:T009", "T018"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Use the released recorder and reader of ai-review-ci. Role: integration. Agent: weaker. Proves: this repository reads its history with the shared reader. Full text: [records/later.md](records/later.md), section T019."
    acceptance = "- `just timing-history test-commit` exits 0 and lists the run that T018 published, with its revision, result and duration.\n- `just --list` prints `test-file` and `check-file` and no other recipe.\n- `just test-commit` exits 0."

### Unit 30: T014
Paths: justfile, scripts/build-timing.sh, scripts/lean-admission.sh, docs/build-timings.md, .github/workflows/ci.yml, tests/test_lean_admission.py, tests/focused_build/**, records/timing/**
Budget: 4h
- [ ] T014 id = "T014"
    order = 29
    prerequisites = ["T018", "T019"]
    requirements = ["FR-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Record every entry point of this repository. Role: integration. Agent: frontier. Proves: one invocation leaves one complete record. Full text: [records/later.md](records/later.md), section T014."
    acceptance = "- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_shared_recording_ingress` prints `Ran 1 test` and `OK`.\n- `python3 -m unittest discover -s tests -p test_lean_admission.py` ends with `OK`; the tests that existed before are unchanged.\n- `just test-commit` exits 0."

### Unit 31: T600
Paths: tests/test_lean_admission.py, tests/focused_build/**
Budget: 3h
- [ ] T600 id = "T600"
    order = 30
    prerequisites = ["T014"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test repeated runs and the published history. Role: test. Agent: weaker. Proves: a repeated run is recorded as reuse and is published once. Full text: [records/later.md](records/later.md), section T600."
    acceptance = "- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_shared_recording_reuse_publication` prints `Ran 1 test` and `OK`.\n- `just test-commit` exits 0."

### Unit 32: T601
Paths: tests/test_lean_admission.py, tests/focused_build/**
Budget: 3h
- [ ] T601 id = "T601"
    order = 31
    prerequisites = ["T600"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test the records of a failed and of an interrupted run. Role: test. Agent: weaker. Proves: a failure and a time limit are recorded with their cause. Full text: [records/later.md](records/later.md), section T601."
    acceptance = "- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_shared_recording` ends with `Ran 4 tests` and `OK`.\n- `just test-push` exits 0."

## Milestone v2.11: A resident Lean process for the finite core
Deliverable: One resident Lean process serves checks, edits and refreshes of a file and its importers, and every lost, stale or failed request is reported with its cause.
Inspect: `scripts/beam-loop.sh status` prints the process id and the lock of the owner after `scripts/beam-loop.sh serve`; the tests of `AdmissionOwnershipTest` whose names begin with `test_core_resident` pass.
Acceptance: just test-push

### Unit 33: T015
Paths: scripts/beam-loop.sh, scripts/beam_probe.py, scripts/lean-admission.sh, scripts/beam-release-workspace.sh, docs/beam-feedback.md, tests/test_lean_admission.py
Budget: 4h
- [ ] T015 id = "T015"
    order = 32
    prerequisites = ["T014", "dzackgarza/lean-categories#248:T350", "dzackgarza/lean-categories#248:T360", "dzackgarza/lean-categories#248:T600"]
    requirements = ["FR-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Qualify the resident process on the finite core. Role: integration. Agent: frontier. Proves: one owner stays loaded over many requests. Full text: [records/later.md](records/later.md), section T015."
    acceptance = "- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_core_resident` ends with `Ran 2 tests` and `OK`.\n- `just test-commit` exits 0."

### Unit 34: T602
Paths: tests/test_lean_admission.py, tests/focused_build/**
Budget: 3h
- [ ] T602 id = "T602"
    order = 33
    prerequisites = ["T015"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test stale, incomplete and failing requests. Role: test. Agent: weaker. Proves: an old or partial answer is never reported as a success. Full text: [records/later.md](records/later.md), section T602."
    acceptance = "- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_core_resident` ends with `Ran 4 tests` and `OK`.\n- `just test-commit` exits 0."

### Unit 35: T603
Paths: tests/test_lean_admission.py, tests/focused_build/**
Budget: 3h
- [ ] T603 id = "T603"
    order = 34
    prerequisites = ["T015"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test the loss of the resident process. Role: test. Agent: weaker. Proves: after a loss no second process runs beside the first one. Full text: [records/later.md](records/later.md), section T603."
    acceptance = "- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_core_resident` ends with `Ran 6 tests` and `OK`.\n- `just test-push` exits 0."

## Milestone v2.12a: Measured feedback on an edit of the finite core
Deliverable: A table with the measured times of one real edit of a published module, its check and the refresh of its importer.
Inspect: open the section "Measured edit of the finite core" of `docs/beam-feedback.md`.
Acceptance: just test-push

### Unit 36: T013
Paths: LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean, docs/beam-feedback.md, COMPLAINTS.md, records/timing/**
Budget: 4h
- [ ] T013 id = "T013"
    order = 35
    prerequisites = ["T009", "T011", "T015", "T021", "T022", "T602", "T603"]
    requirements = ["FR-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Measure one edit of a published module and its importers. Role: formalization. Items: `001.diagonal`, `062.limits`. Agent: weaker. Proves: the time of an edit of a definition file is known. Full text: [records/later.md](records/later.md), section T013."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean` exits 0. If it ends with `No result` at its limit instead, then `LEAN_TEST_TIMEOUT=600s just test-file` with the same file exits 0, the row of step 5 has the result `over the limit`, and `COMPLAINTS.md` has the entry.\n- The section has the five recorded run identities, and `just timing-history test-file` lists the runs of step 5.\n- `just test-commit` exits 0."

## Milestone v2.12b: The changed library used in the separate project
Deliverable: The table of the measured edit with two more rows, the use of the changed library in the separate package before and after the update of its revision.
Inspect: open the section "Measured edit of the finite core" of `docs/beam-feedback.md`; the two rows name the revision of the library that each run used.
Acceptance: just test-registry-consumer

### Unit 37: T604
Paths: Integration/RegistryConsumer/**, docs/beam-feedback.md, records/timing/**
Budget: 2h
- [ ] T604 id = "T604"
    order = 36
    prerequisites = ["T013"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Use the edited module in the separate project. Role: integration. Items: `001.diagonal`. Agent: weaker. Proves: a changed library is used at its new revision and never at an old one. Full text: [records/later.md](records/later.md), section T604."
    acceptance = "- `just test-registry-consumer` exits 0 at the new revision.\n- `just test-push` exits 0."

## Milestone v2.107: Categories with chosen data and the functors that forget the choice
Deliverable: For six pairs of an existence category and a category with chosen data, checked statements that the functor forgets the choice, that it is or is not an equivalence, and that no functor in the other direction exists where this is claimed.
Inspect: open the files `LeanCategories/Catalogue/Semantics/ChosenData/*Tests.lean`; each has one section "functor", one "other direction" and one "example".
Acceptance: just test-push

### Unit 38: T026
Paths: LeanCategories/Catalogue/Semantics/ChosenData/FiniteSetsTests.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T026 id = "T026"
    order = 37
    prerequisites = ["dzackgarza/lean-categories#275:T002", "dzackgarza/lean-categories#275:T007", "dzackgarza/lean-categories#278:T20085", "dzackgarza/lean-categories#278:T20078", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test finite sets with and without a chosen order of the elements. Role: test. Items: `046.enumeration`, `046.forget-to-countable`, `046.forget-to-sets`, `005.countable-triangle`, `045.no-canonical-enumeration`. Agent: weaker. Proves: a finite set is not a finite set with a list of its elements. Full text: [records/later.md](records/later.md), section T026."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/FiniteSetsTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-commit` exits 0."

### Unit 39: T028
Paths: LeanCategories/Catalogue/Semantics/ChosenData/CountableSetsTests.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T028 id = "T028"
    order = 38
    prerequisites = ["dzackgarza/lean-categories#275:T007", "dzackgarza/lean-categories#278:T20073", "dzackgarza/lean-categories#278:T20078", "dzackgarza/lean-categories#275:T001", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test countable sets with and without a chosen enumeration. Role: test. Items: `045.countable`, `045.forget-to-sets`, `045.choose-enumeration`, `045.no-canonical-enumeration`, `046.forget-to-countable`, `046.forget-triangle`, `046.nth`, `046.rank`. Agent: weaker. Proves: the n-th element belongs to the enumeration and not to the set. Full text: [records/later.md](records/later.md), section T028."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/CountableSetsTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-commit` exits 0."

### Unit 40: T029
Paths: LeanCategories/Catalogue/Semantics/ChosenData/PointedSetsTests.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T029 id = "T029"
    order = 39
    prerequisites = ["dzackgarza/lean-categories#278:T20054", "T003", "dzackgarza/lean-categories#278:T20055", "dzackgarza/lean-categories#278:T20056", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-002", "FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test nonempty sets and pointed sets. Role: test. Items: `062.pointed-set`, `062.point`, `062.forget`, `062.add-point`, `062.coslice-forget`, `062.smash`. Agent: weaker. Proves: to add a point is not to choose a point. Full text: [records/later.md](records/later.md), section T029."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/PointedSetsTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-commit` exits 0."

### Unit 41: T031
Paths: LeanCategories/Catalogue/Semantics/ChosenData/BasesTests.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T031 id = "T031"
    order = 40
    prerequisites = ["dzackgarza/lean-categories#278:T20322", "dzackgarza/lean-categories#278:T20303", "dzackgarza/lean-categories#278:T20335", "dzackgarza/lean-categories#278:T20310", "dzackgarza/lean-categories#278:T20323", "dzackgarza/lean-categories#278:T20336", "dzackgarza/lean-categories#278:T20337", "dzackgarza/lean-categories#278:T20324", "dzackgarza/lean-categories#278:T20340", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test free modules and modules with a chosen basis. Role: test. Items: `053.to-free`, `053.standard`, `053.forget-square`, `054.to-finite-free`, `055.from-based`, `055.forget-to-free`, `056.from-based`, `056.forget-to-finite-free`, `056.matrix-of-map`, `057.choose-basis`, `059.choose-basis`. Agent: weaker. Proves: coordinates belong to the basis and not to the module. Full text: [records/later.md](records/later.md), section T031."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/BasesTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-commit` exits 0."

### Unit 42: T032
Paths: LeanCategories/Catalogue/Semantics/ChosenData/GeneratorsTests.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T032 id = "T032"
    order = 41
    prerequisites = ["dzackgarza/lean-categories#278:T20292", "dzackgarza/lean-categories#278:T20293", "dzackgarza/lean-categories#278:T20329", "dzackgarza/lean-categories#278:T20307", "dzackgarza/lean-categories#278:T20325", "dzackgarza/lean-categories#278:T20333", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test finitely generated modules and modules with chosen generators. Role: test. Items: `051.forget-to-modules`, `051.canonical-cover`, `052.forget-to-finitely-generated`, `052.forget-square`, `054.to-free-cover`, `058.choose-cover`, `058.forget-to-modules`, `059.forget-to-finitely-generated`. Agent: weaker. Proves: relations belong to the generators and not to the module. Full text: [records/later.md](records/later.md), section T032."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/GeneratorsTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-commit` exits 0."

### Unit 43: T033
Paths: LeanCategories/Catalogue/Semantics/ChosenData/IdealGeneratorsTests.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T033 id = "T033"
    order = 42
    prerequisites = ["dzackgarza/lean-categories#278:T20300", "dzackgarza/lean-categories#278:T20403", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test ideals and ideals with chosen generators. Role: test. Items: `generated-ideals.from-family`, `generated-ideals.forget-generators`, `generated-ideals.lift`, `generated-ideals.syzygies`, `generated-ideals.cover-ideal-comparison`. Agent: weaker. Proves: an ideal is not a list of generators. Full text: [records/later.md](records/later.md), section T033."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/IdealGeneratorsTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-push` exits 0."

## Milestone v3.108: Sets, well-ordered sets and ordinals
Deliverable: Checked statements that the least element of a well-ordered set belongs to the order, and that no functor chooses a well-order for every set.
Inspect: open `LeanCategories/Catalogue/Semantics/ChosenData/WellOrderedSetsTests.lean`; it has one section "functor", one "other direction" and one "example".
Acceptance: just test-push

### Unit 44: T030
Paths: LeanCategories/Catalogue/Semantics/ChosenData/WellOrderedSetsTests.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T030 id = "T030"
    order = 43
    prerequisites = ["dzackgarza/lean-categories#278:T20116", "dzackgarza/lean-categories#279:T30044", "dzackgarza/lean-categories#279:T30047", "dzackgarza/lean-categories#278:T20125", "dzackgarza/lean-categories#278:T20113", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test sets, well-ordered sets and ordinals. Role: test. Items: `065.is-well-ordered`, `065.forget-to-linear-orders`, `065.least-element`, `065.well-ordering-theorem`, `068.to-well-ordered-sets`, `068.cardinality`, `009.forget-to-sets`. Agent: weaker. Proves: the least element belongs to the order and not to the set. Full text: [records/later.md](records/later.md), section T030."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/WellOrderedSetsTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-push` exits 0."

## Milestone v4.48: Bilinear modules and their Gram matrices
Deliverable: Checked statements that a Gram matrix belongs to a bilinear module with a basis and that its congruence class belongs to the bilinear module.
Inspect: open `LeanCategories/Catalogue/Semantics/ChosenData/GramMatrixTests.lean`.
Acceptance: just test-push

### Unit 45: T034
Paths: LeanCategories/Catalogue/Semantics/ChosenData/GramMatrixTests.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T034 id = "T034"
    order = 44
    prerequisites = ["dzackgarza/lean-categories#280:T40010", "dzackgarza/lean-categories#280:T40019", "dzackgarza/lean-categories#280:T40089", "dzackgarza/lean-categories#280:T40090", "dzackgarza/lean-categories#280:T40045", "T031", "dzackgarza/lean-categories#276:T007"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Test bilinear modules with and without a basis. Role: test. Items: `032.forget`, `032.gram-point`, `based-lattices.gram`, `based-lattices.to-gram-matrix`, `based-lattices.forget-basis`, `matrices-r.congruence-gram`. Agent: weaker. Proves: the Gram matrix belongs to the basis and not to the form. Full text: [records/later.md](records/later.md), section T034."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/GramMatrixTests.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.\n- `just test-push` exits 0."

<!-- itree-task-document:v1:end -->
