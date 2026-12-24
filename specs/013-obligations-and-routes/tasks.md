# Tasks for [obligations, regions, extensions and route answers](https://github.com/dzackgarza/lean-categories/issues/276)

The tasks below are the authority for the work of this feature. The first list was rendered from the records in [records/](records/), which hold the full text of each task. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v1.10: Operations as functors and transformations on full categories
Deliverable: Registry rows that state every operation of version 1 as a functor, a natural transformation or a related form on its full category, with the finite and infinite regions of sets and of enumerated sets, named classes of maps, and one proved left Kan extension.
Inspect: `lake env lean LeanCategories/Demo/Regions.lean` prints the first ten integers in their enumeration, the same values computed from finite initial segments only, and for ten sets and enumerated sets the region in which each lies; `lake exe cas-catalogue-snapshot --kind obligation | grep '"id"' | head -3` shows three operations, each with its statement in words; `python3 scripts/check_statement.py` prints `statements: 31 rows, 0 findings`.
Acceptance: just test-ci

### Unit 1: T001
Paths: LeanCategories/Catalogue/Id.lean, LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Computation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/Snapshot.lean, LeanCategories/Catalogue/Registry/SnapshotMain.lean, LeanCategories/Catalogue/Registry/ObligationTests.lean, LeanCategories/Catalogue/Semantics/**, LeanCategories/All.lean
Budget: 4h
- [ ] T001 id = "T001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#275:T017"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-006", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Add the registry kinds for obligations, regions and extensions. Role: formalization. Agent: frontier. Proves: an operation is accepted only with its full source, its laws and typed declarations. Full text: [records/v1.10.md](records/v1.10.md), section T001."
    acceptance = "`lake build LeanCategories.Catalogue.Registry.ObligationTests` exits 0. `lake exe cas-catalogue-snapshot --kind cell | grep -c '\"identity\"'` prints 16. `lake exe cas-catalogue-snapshot --kind nothing; echo $?` prints `unknown kind nothing` and `2`. `just test-commit` exits 0."

### Unit 2: T002
Paths: scripts/check_statement.py, justfile
Budget: 2h
- [ ] T002 id = "T002"
    order = 1
    prerequisites = ["T001"]
    requirements = ["FR-007"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compare obligation rows with the catalogue items. Role: formalization. Agent: weaker. Proves: an operation is not registered on less than its statement says. Full text: [records/v1.10.md](records/v1.10.md), section T002."
    acceptance = "`python3 scripts/check_statement.py --self-test` prints `statement self-test: 10 cases ok`. `python3 scripts/check_statement.py; echo $?` prints `statements: 0 rows, 0 findings` and `0`, because no obligation row exists yet."

### Unit 3: T003
Paths: LeanCategories/Foundation/EnumerationPreserving.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T003 id = "T003"
    order = 2
    prerequisites = ["T001"]
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define enumerated sets with position-preserving maps and prove that nth is natural. Role: formalization. Items: `enumeration-preserving-sets.thin`, `enumeration-preserving-sets.nth-iso`, `enumeration-preserving-sets.to-enumerated`, `046.nth`, `046.rank`. Agent: frontier. Proves: the element at a position is a natural isomorphism on the category of position-preserving maps. Full text: [records/v1.10.md](records/v1.10.md), section T003."
    acceptance = "`just test-file LeanCategories/Foundation/EnumerationPreserving.lean` exits 0. `just test-commit` exits 0."

### Unit 4: T004
Paths: LeanCategories/Foundation/EnumerationPreserving.lean
Budget: 4h
- [ ] T004 id = "T004"
    order = 3
    prerequisites = ["T003"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define initial segments and prove the left Kan extension from finite objects. Role: formalization. Items: `enumeration-preserving-sets.finite-extension`, `046.initial-segment`. Agent: frontier. Proves: the finite enumerated sets determine nth on all enumerated sets. Full text: [records/v1.10.md](records/v1.10.md), section T004."
    acceptance = "`just test-file LeanCategories/Foundation/EnumerationPreserving.lean` exits 0. In a scratch file, `#print axioms LeanCategories.Foundation.EPSet.positionsExtension` and the same for `carrierExtension` print only names among `propext`, `Classical.choice`, `Quot.sound`. `just test-commit` exits 0."

### Unit 5: T005
Paths: LeanCategories/Catalogue/Semantics/Foundation/EnumerationPreserving.lean, LeanCategories/Catalogue/Semantics/Foundation/EnumerationPreservingTests.lean, LeanCategories/Foundation/EnumerationPreserving.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 4h
- [ ] T005 id = "T005"
    order = 4
    prerequisites = ["T004"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the regions, the obligations and the extension of enumerated sets. Role: formalization. Items: `046.nth`, `046.rank`, `046.initial-segment`. Agent: frontier. Proves: a partial claim on nth can be stated by names of the vocabulary. Full text: [records/v1.10.md](records/v1.10.md), section T005."
    acceptance = "`lake exe cas-catalogue-snapshot --kind extension | grep -c 'ext.046.nth.finite'` prints 1. `lake exe cas-catalogue-snapshot --kind regionFact | grep -c '\"id\"'` prints 2. `python3 scripts/check_statement.py` prints `statements: 3 rows, 0 findings`. `just test-commit` exits 0."

### Unit 6: T006
Paths: LeanCategories/Foundation/RankedResidues.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedObligations.lean, LeanCategories/Catalogue/Semantics/Modules/Obligations.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinates.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinatesTests.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 4h
- [ ] T006 id = "T006"
    order = 5
    prerequisites = ["T005", "T002"]
    requirements = ["FR-003", "FR-008"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register ranked residues, framed modules and their obligations. Role: formalization. Items: `046.integers-traversal`, `046.product-traversal`, `046.transport`, `054.basis`, `054.coordinates`, `054.enumeration`, `025.from-action`. Agent: frontier. Proves: a gap on enumerated sets can be pulled back to modules with a basis. Full text: [records/v1.10.md](records/v1.10.md), section T006."
    acceptance = "`just test-file LeanCategories/Foundation/RankedResidues.lean` exits 0. `lake exe cas-catalogue-snapshot --kind formImage | grep -c '\"id\"'` prints 2. `python3 scripts/check_statement.py` prints `statements: 10 rows, 0 findings`. `grep -ciE 'ranked|enumerat' LeanCategories/Catalogue/Semantics/Modules/Obligations.lean` prints 0. `just test-commit` exits 0."

### Unit 7: T009
Paths: LeanCategories/Catalogue/Semantics/Foundation/SetFunctors.lean, LeanCategories/Catalogue/Semantics/Foundation/SetRegions.lean, LeanCategories/Catalogue/Semantics/Foundation/SetRegionsTests.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T009 id = "T009"
    order = 6
    prerequisites = ["T005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the functors and the regions of the operations on sets. Role: formalization. Items: `001.identity`, `001.compose`, `001.equal-maps`, `001.product`, `001.coproduct`, `002.cardinality`, `062.point`, `062.limits`. Agent: frontier. Proves: every set is finite or infinite, and each operation on sets has its finite part as a full subcategory with known members. Full text: [records/v1.10.md](records/v1.10.md), section T009."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/Foundation/SetRegionsTests.lean` exits 0. `lake exe cas-catalogue-snapshot --kind witness | grep -c '\"id\"'` prints 18: two for each of the eight hosts of sets, maps and pointed sets and two for the enumerated sets. `lake exe cas-catalogue-snapshot --kind regionFact | grep -c '\"id\"'` prints 4. `just test-commit` exits 0."

### Unit 8: T013
Paths: LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/ObligationTests.lean, LeanCategories/Catalogue/Semantics/Foundation/MapClassProperties.lean, LeanCategories/Catalogue/Semantics/Foundation/MapClasses.lean, LeanCategories/Catalogue/Semantics/Foundation/MapClassesTests.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T013 id = "T013"
    order = 7
    prerequisites = ["T009", "T005"]
    requirements = ["FR-002", "FR-003", "FR-015"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register classes of maps as parts of a region. Role: formalization. Items: `001.is-injective`, `001.is-surjective`, `enumeration-preserving-sets.to-enumerated`. Agent: frontier. Proves: \"finite sets with injective maps\" is a subcategory that a claim can name. Full text: [records/v1.10.md](records/v1.10.md), section T013."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/Foundation/MapClassesTests.lean` exits 0. `lake exe cas-catalogue-snapshot --kind arrowClass | grep -c '\"id\"'` prints 4, and with `| grep -c '\"respectsIso\": true'` it prints 3. `lake exe cas-catalogue-snapshot --kind witness | grep -c '\"id\"'` prints 20. `just test-commit` exits 0."

### Unit 9: T012
Paths: LeanCategories/Catalogue/Semantics/Foundation/Obligations.lean, LeanCategories/Catalogue/Semantics/Foundation/ObligationsTests.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 4h
- [ ] T012 id = "T012"
    order = 8
    prerequisites = ["T013", "T006"]
    requirements = ["FR-001", "FR-008"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the operations on sets, maps and pointed sets as obligations. Role: formalization. Items: `001.finite-set`, `001.map`, `001.evaluate`, `001.identity`, `001.compose`, `001.equal-maps`, `001.product`, `001.coproduct`, `002.iso`, `002.cardinality`, `005.cardinality`, `041.arrow`, `041.square`, `061.object`, `061.morphism`, `061.codomain`, `062.point`, `062.pointed-set`, `062.forget`, `062.add-point`, `062.limits`. Agent: frontier. Proves: every operation of version 1 has a source, a class of maps and laws. Full text: [records/v1.10.md](records/v1.10.md), section T012."
    acceptance = "`lake exe cas-catalogue-snapshot --kind obligation | grep -c '\"id\"'` prints 31. `python3 scripts/check_statement.py` prints `statements: 31 rows, 0 findings`. `just test-commit` exits 0."

### Unit 10: T010
Paths: LeanCategories/Demo/Regions.lean, LeanCategories/All.lean, docs/releases/v1.10.md, README.md
Budget: 2h
- [ ] T010 id = "T010"
    order = 9
    prerequisites = ["T012"]
    requirements = ["FR-008", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the vocabulary of obligations and regions. Role: formalization. Agent: weaker. Proves: the contract and the kernel can pin the vocabulary. Full text: [records/v1.10.md](records/v1.10.md), section T010."
    acceptance = "The three commands under `Inspect:` print what is stated there. `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

## Milestone v1.12: Answers for parallel forgetful routes
Deliverable: A report that lists every pair of parallel forgetful routes of the registry with its answer, the answers for rings, associative algebras, modules, coordinatized modules and sets under a two-element set, and one pair on algebras that is left with its question to the author of an implementation.
Inspect: `lake env lean LeanCategories/Demo/ParallelRoutes.lean` prints the lines of T015: 2 and 3 in ℤ/6 give 5 in one magma and 0 in the other; the two sums in the algebra (ℤ/2)² agree; its two modules have 2 and 4 scalars. `lake exe cas-catalogue-routes --category cat.associative_algebras` shows the cell at additive groups and the line `OPEN  class 1 vs class 2  pair.associative_algebras.modules_total`. `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
Acceptance: just test-ci

### Unit 11: T007
Paths: LeanCategories/Catalogue/Id.lean, LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/RouteClasses.lean, LeanCategories/Catalogue/Registry/RouteReport.lean, LeanCategories/Catalogue/Registry/RouteReportMain.lean, LeanCategories/Catalogue/Registry/RouteReportTests.lean, LeanCategories/Catalogue/Semantics/Algebra/Ports.lean, lakefile.toml, LeanCategories/All.lean
Budget: 4h
- [ ] T007 id = "T007"
    order = 10
    prerequisites = ["T010"]
    requirements = ["FR-009", "FR-010", "FR-011", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compute the classes of parallel routes and print the report. Role: formalization. Agent: frontier. Proves: a pair of routes without an answer cannot be overlooked. Full text: [records/v1.12.md](records/v1.12.md), section T007."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/RouteReportTests.lean` exits 0. `lake exe cas-catalogue-routes --category cat.none; echo $?` prints `unknown category cat.none` and `2`. `lake exe cas-catalogue-routes --category cat.rings` prints `to cat.monoids: 3 routes, 2 classes` followed by a line `UNANSWERED  class 1 vs class 2`, and exits 1. `just test-commit` exits 0."

### Unit 12: T008
Paths: LeanCategories/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswerTests.lean, LeanCategories/Catalogue/Semantics/Foundation/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Modules/Frames.lean, scripts/check_statement.py, justfile, LeanCategories/All.lean
Budget: 4h
- [ ] T008 id = "T008"
    order = 11
    prerequisites = ["T007"]
    requirements = ["FR-008", "FR-010", "FR-012", "FR-013"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Answer the parallel routes of rings, algebras, modules and coslices. Role: formalization. Items: `010.op`, `020.additive-group`, `020.multiplicative-monoid`, `075.forget-to-rings`, `075.additive-group-cell`, `025.forget-to-abelian-groups`. Agent: frontier. Proves: which forgetful composites agree, and that the additive and the multiplicative magma of a ring do not. Full text: [records/v1.12.md](records/v1.12.md), section T008."
    acceptance = "`lake exe cas-catalogue-routes --category cat.rings` prints, among others, these lines and ends as shown:\n\n```text\n  to cat.magmas: 3 routes, 2 classes\n    inherited  class 1 vs class 2  from rc.rings.monoids  names AdditiveMagma(), MultiplicativeMagma()\n  to cat.sets: 10 routes, 1 classes\nresult: 0 unanswered, 0 coherence equations open\n```\n\n`lake exe cas-catalogue-routes --all | tail -1` prints the same last line. In the report the class of the multiplicative route comes first, because it is shorter; the names keep the order of the row. `lake exe cas-catalogue-routes --category cat.associative_algebras | grep -c UNANSWERED` prints 0. `python3 scripts/check_statement.py` prints `statements: 32 rows, 0 findings`. `just test-commit` exits 0."

### Unit 13: T014
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/RouteClasses.lean, LeanCategories/Catalogue/Registry/RouteReport.lean, LeanCategories/Catalogue/Registry/RouteReportTests.lean, LeanCategories/Catalogue/Semantics/**
Budget: 3h
- [ ] T014 id = "T014"
    order = 12
    prerequisites = ["T008"]
    requirements = ["FR-009", "FR-010", "FR-016", "FR-017"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Print for each pair what its answer needs. Role: formalization. Agent: frontier. Proves: a reader who knows no Lean can decide what a pair of routes means. Full text: [records/v1.12.md](records/v1.12.md), section T014."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/RouteReportTests.lean` exits 0. `lake exe cas-catalogue-routes --category cat.rings --json | python3 -c 'import json,sys; d=json.load(sys.stdin); print(sorted({p[\"pair\"] for p in d[\"pairs\"] if p[\"answer\"] and \"distinct\" in p[\"answer\"]}))'` prints `['rc.rings.monoids']`. `lake exe cas-catalogue-routes --all | tail -2` prints `left to implementations: 0` and `result: 0 unanswered, 0 coherence equations open`. `just test-commit` exits 0."

### Unit 14: T015
Paths: LeanCategories/Modules/RegularSection.lean, LeanCategories/Catalogue/Semantics/Modules/RegularSection.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswerTests.lean, LeanCategories/Demo/ParallelRoutes.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 3h
- [ ] T015 id = "T015"
    order = 13
    prerequisites = ["T014"]
    requirements = ["FR-008", "FR-012", "FR-016"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the module of a ring over itself and leave the module of an algebra open. Role: formalization. Items: `026.regular-section`, `025.regular`, `075.forget-to-modules`, `075.additive-group-cell`. Agent: frontier. Proves: the reading of \"the module of an algebra\" is a question with two named answers. Full text: [records/v1.12.md](records/v1.12.md), section T015."
    acceptance = "`lake env lean LeanCategories/Demo/ParallelRoutes.lean` prints the text above. `lake exe cas-catalogue-routes --category cat.rings` prints, among others, `to cat.additive_groups: 2 routes, 1 classes`, `to cat.magmas: 4 routes, 2 classes` and `to cat.sets: 13 routes, 1 classes`. `lake exe cas-catalogue-routes --category cat.associative_algebras` prints `to cat.modules_total: 2 routes, 2 classes`, the line `OPEN  class 1 vs class 2  pair.associative_algebras.modules_total`, and as its last two lines `left to implementations: 1` and `result: 0 unanswered, 0 coherence equations open`. `python3 scripts/check_statement.py` prints `statements: 33 rows, 0 findings`. `just test-commit` exits 0."

### Unit 15: T011
Paths: LeanCategories/All.lean, docs/releases/v1.12.md, README.md
Budget: 1h
- [ ] T011 id = "T011"
    order = 14
    prerequisites = ["T015"]
    requirements = ["FR-009", "FR-012", "FR-014", "FR-016"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the route answers. Role: formalization. Agent: weaker. Proves: the contract and the kernel can pin the answers. Full text: [records/v1.12.md](records/v1.12.md), section T011."
    acceptance = "The commands under `Inspect:` print what is stated there. `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

## Milestone v1.14: The answer about the module of an algebra becomes a registry row
Deliverable: A published choice row in place of the open pair on associative algebras, with the answer that the published manifest gives and a proof that no other answer was overlooked.
Inspect: `lake exe cas-catalogue-routes --category cat.associative_algebras` prints `preferred  class 1  rc.associative_algebras.modules_total` for the target `cat.modules_total`, and `left to implementations: 0`.
Acceptance: just test-ci

### Unit 16: T016
Paths: LeanCategories/Catalogue/Semantics/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswerTests.lean, docs/releases/v1.14.md
Budget: 1h
- [ ] T016 id = "T016"
    order = 15
    prerequisites = ["T011", "dzackgarza/lean-categories#275:T022", "dzackgarza/lean-cas-dsl-leaves#17:T003"]
    requirements = ["FR-010", "FR-016"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the preferred module of an algebra. Role: formalization. Items: `075.forget-to-modules`, `026.regular-section`. Agent: weaker. Proves: an answer of an implementation becomes the same for everybody without a change of its meaning. Full text: [records/v1.14.md](records/v1.14.md), section T016."
    acceptance = "The command under `Inspect:` prints what is stated there. `lake exe cas-catalogue-routes --all | tail -2` prints `left to implementations: 0` and `result: 0 unanswered, 0 coherence equations open`. `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

<!-- itree-task-document:v1:end -->
