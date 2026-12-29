# Tasks for obligations, regions, extensions and route answers [dzackgarza/lean-categories#276](https://github.com/dzackgarza/lean-categories/issues/276)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `013-obligations-and-routes`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v1.24: Extend a position-preserving map from its finite initial segments
Deliverable: The obligation and region row types, position-preserving maps, finite/infinite regions, and the proved finite-part Kan extension are available as one foundation.
Inspect: Check the extension row `ext.046.nth.finite`, its pointwise Kan proof, and the finite/infinite region witnesses.
Acceptance: just test-ci

### Unit U01: T001
Paths: LeanCategories/Catalogue/Id.lean, LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Computation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/Snapshot.lean, LeanCategories/Catalogue/Registry/SnapshotMain.lean, LeanCategories/Catalogue/Registry/ObligationTests.lean, LeanCategories/Catalogue/Semantics/**, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T001 id = "T001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#275:T017"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-006", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Add the registry kinds for obligations, regions and extensions. Role: formalization. Agent: frontier. Proves: an operation is accepted only with its full source, its laws and typed declarations. Full text: [records/v1.10.md](records/v1.10.md), section T001."
    acceptance = "`lake build LeanCategories.Catalogue.Registry.ObligationTests` exits 0. `lake exe cas-catalogue-snapshot --kind cell | grep -c '\"identity\"'` prints 16. `lake exe cas-catalogue-snapshot --kind nothing; echo $?` prints `unknown kind nothing` and `2`. `just test-commit` exits 0."

### Unit U02: T002
Paths: scripts/check_statement.py, justfile
Budget: 2h
Token budget: 4522
Agent: weaker
- [ ] T002 id = "T002"
    order = 1
    prerequisites = ["T001"]
    requirements = ["FR-007"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compare obligation rows with the catalogue items. Role: formalization. Agent: weaker. Proves: an operation is not registered on less than its statement says. Full text: [records/v1.10.md](records/v1.10.md), section T002."
    acceptance = "`python3 scripts/check_statement.py --self-test` prints `statement self-test: 10 cases ok`. `python3 scripts/check_statement.py; echo $?` prints `statements: 0 rows, 0 findings` and `0`, because no obligation row exists yet."

### Unit U03: T017
Paths: LeanCategories/Foundation/EnumerationPreserving/InstSubsingletonHomEPSet.lean
Budget: 1h
Agent: open-standard
- [x] T017 id = "T017"
    order = 2
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T017 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance (X Y : EPSet) : Subsingleton (X ⟶ Y)`. Role: formalization. Agent: open-standard. Between two objects there is at most one map. It is part of T003. Full text: [records/units/T017.md](records/units/T017.md)."
    acceptance = "just test-file on InstSubsingletonHomEPSet.lean passes, and the check command of the record prints `accepted`."

### Unit U04: T018
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetNonemptyHomIff.lean
Budget: 1h
Agent: open-standard
- [x] T018 id = "T018"
    order = 3
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T018 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.nonempty_hom_iff`. Role: formalization. Agent: open-standard. A map from X to Y exists exactly when every position of X is a position of Y. It is part of T003. Full text: [records/units/T018.md](records/units/T018.md)."
    acceptance = "just test-file on EPSetNonemptyHomIff.lean passes, and the check command of the record prints `accepted`."

### Unit U05: T019
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetNthIsoHomApp.lean
Budget: 1h
Agent: open-standard
- [x] T019 id = "T019"
    order = 4
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T019 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.nthIso_hom_app`. Role: formalization. Agent: open-standard. The isomorphism sends a position to the element there. It is part of T003. Full text: [records/units/T019.md](records/units/T019.md)."
    acceptance = "just test-file on EPSetNthIsoHomApp.lean passes, and the check command of the record prints `accepted`."

### Unit U06: T020
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetNthIsoInvApp.lean
Budget: 1h
Agent: open-standard
- [x] T020 id = "T020"
    order = 5
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T020 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.nthIso_inv_app`. Role: formalization. Agent: open-standard. The inverse sends an element to its position. It is part of T003. Full text: [records/units/T020.md](records/units/T020.md)."
    acceptance = "just test-file on EPSetNthIsoInvApp.lean passes, and the check command of the record prints `accepted`."

### Unit U07: T021
Paths: LeanCategories/Foundation/EnumerationPreserving/InstFaithfulEPSetEnumeratedSetCatToEnumerated.lean
Budget: 1h
Agent: open-standard
- [x] T021 id = "T021"
    order = 6
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T021 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : EPSet.toEnumerated.Faithful`. Role: formalization. Agent: open-standard. The functor to enumerated sets is injective on maps. It is part of T003. Full text: [records/units/T021.md](records/units/T021.md)."
    acceptance = "just test-file on InstFaithfulEPSetEnumeratedSetCatToEnumerated.lean passes, and the check command of the record prints `accepted`."

### Unit U08: T022
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetToEnumeratedNotFull.lean
Budget: 1h
Agent: open-standard
- [x] T022 id = "T022"
    order = 7
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T022 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.toEnumerated_not_full`. Role: formalization. Agent: open-standard. Some map of enumerated sets does not preserve positions. It is part of T003. Full text: [records/units/T022.md](records/units/T022.md)."
    acceptance = "just test-file on EPSetToEnumeratedNotFull.lean passes, and the check command of the record prints `accepted`."

### Unit U09: T023
Paths: LeanCategories/Foundation/EnumerationPreserving/InstIsClosedUnderIsomorphismsEPSetFinite.lean
Budget: 1h
Agent: open-standard
- [x] T023 id = "T023"
    order = 8
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T023 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : EPSet.finite.IsClosedUnderIsomorphisms`. Role: formalization. Agent: open-standard. An object isomorphic to a finite one is finite. It is part of T003. Full text: [records/units/T023.md](records/units/T023.md)."
    acceptance = "just test-file on InstIsClosedUnderIsomorphismsEPSetFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U10: T024
Paths: LeanCategories/Foundation/EnumerationPreserving/InstIsClosedUnderIsomorphismsEPSetInfinite.lean
Budget: 1h
Agent: open-standard
- [x] T024 id = "T024"
    order = 9
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T024 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : EPSet.infinite.IsClosedUnderIsomorphisms`. Role: formalization. Agent: open-standard. An object isomorphic to an infinite one is infinite. It is part of T003. Full text: [records/units/T024.md](records/units/T024.md)."
    acceptance = "just test-file on InstIsClosedUnderIsomorphismsEPSetInfinite.lean passes, and the check command of the record prints `accepted`."

### Unit U11: T025
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetFiniteIff.lean
Budget: 1h
Agent: open-standard
- [x] T025 id = "T025"
    order = 10
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T025 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.finite_iff`. Role: formalization. Agent: open-standard. The order type is finite exactly when the set of elements is finite. It is part of T003. Full text: [records/units/T025.md](records/units/T025.md)."
    acceptance = "just test-file on EPSetFiniteIff.lean passes, and the check command of the record prints `accepted`."

### Unit U12: T026
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetInfiniteIff.lean
Budget: 1h
Agent: open-standard
- [x] T026 id = "T026"
    order = 11
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T026 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.infinite_iff`. Role: formalization. Agent: open-standard. The order type is infinite exactly when the set of elements is infinite. It is part of T003. Full text: [records/units/T026.md](records/units/T026.md)."
    acceptance = "just test-file on EPSetInfiniteIff.lean passes, and the check command of the record prints `accepted`."

### Unit U13: T027
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetFiniteOrInfinite.lean
Budget: 1h
Agent: open-standard
- [x] T027 id = "T027"
    order = 12
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T027 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.finite_or_infinite`. Role: formalization. Agent: open-standard. Every object is finite or infinite. It is part of T003. Full text: [records/units/T027.md](records/units/T027.md)."
    acceptance = "just test-file on EPSetFiniteOrInfinite.lean passes, and the check command of the record prints `accepted`."

### Unit U14: T028
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetNotFiniteAndInfinite.lean
Budget: 1h
Agent: open-standard
- [x] T028 id = "T028"
    order = 13
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T028 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.not_finite_and_infinite`. Role: formalization. Agent: open-standard. No object is both finite and infinite. It is part of T003. Full text: [records/units/T028.md](records/units/T028.md)."
    acceptance = "just test-file on EPSetNotFiniteAndInfinite.lean passes, and the check command of the record prints `accepted`."

### Unit U15: T029
Paths: LeanCategories/Foundation/EnumerationPreserving/EPHomInjective.lean
Budget: 1h
Agent: open-standard
- [x] T029 id = "T029"
    order = 14
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T029 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPHom.injective`. Role: formalization. Agent: open-standard. A map that preserves positions is injective. It is part of T003. Full text: [records/units/T029.md](records/units/T029.md)."
    acceptance = "just test-file on EPHomInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U16: T030
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetNoHomInfiniteFinite.lean
Budget: 1h
Agent: open-standard
- [x] T030 id = "T030"
    order = 15
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T030 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.no_hom_infinite_finite`. Role: formalization. Agent: open-standard. There is no map from an infinite object to a finite one. It is part of T003. Full text: [records/units/T030.md](records/units/T030.md)."
    acceptance = "just test-file on EPSetNoHomInfiniteFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U17: T031
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetIntegersInfinite.lean
Budget: 1h
Agent: open-standard
- [x] T031 id = "T031"
    order = 16
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T031 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.integers_infinite`. Role: formalization. Agent: open-standard. The integers are infinite and not finite. It is part of T003. Full text: [records/units/T031.md](records/units/T031.md)."
    acceptance = "just test-file on EPSetIntegersInfinite.lean passes, and the check command of the record prints `accepted`."

### Unit U18: T032
Paths: LeanCategories/Foundation/EnumerationPreserving/EPSetFinFinite.lean
Budget: 1h
Agent: open-standard
- [x] T032 id = "T032"
    order = 17
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "the commit that implements T032 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.fin_finite`. Role: formalization. Agent: open-standard. The numbers below n are finite and not infinite. It is part of T003. Full text: [records/units/T032.md](records/units/T032.md)."
    acceptance = "just test-file on EPSetFinFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U19: T003
Paths: LeanCategories/Foundation/EnumerationPreserving.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T003 id = "T003"
    order = 18
    prerequisites = ["T001", "T017", "T018", "T019", "T020", "T021", "T022", "T023", "T024", "T025", "T026", "T027", "T028", "T029", "T030", "T031", "T032"]
    requirements = ["FR-002", "FR-003", "FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define enumerated sets with position-preserving maps and prove that nth is natural. Role: formalization. Items: `enumeration-preserving-sets.thin`, `enumeration-preserving-sets.nth-iso`, `enumeration-preserving-sets.to-enumerated`, `046.nth`, `046.rank`. Agent: frontier. Proves: the element at a position is a natural isomorphism on the category of position-preserving maps. Full text: [records/v1.10.md](records/v1.10.md), section T003."
    acceptance = "`just test-file LeanCategories/Foundation/EnumerationPreserving.lean` exits 0. `just test-commit` exits 0."

### Unit U20: T033
Paths: LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetInitialSegmentFinite.lean
Budget: 1h
Agent: open-standard
- [x] T033 id = "T033"
    order = 19
    prerequisites = []
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "the commit that implements T033 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.initialSegment_finite`. Role: formalization. Agent: open-standard. An initial segment is finite. It is part of T004. Full text: [records/units/T033.md](records/units/T033.md)."
    acceptance = "just test-file on EPSetInitialSegmentFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U21: T034
Paths: LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetInitialSegmentRealized.lean
Budget: 1h
Agent: open-standard
- [x] T034 id = "T034"
    order = 20
    prerequisites = ["T033"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "the commit that implements T034 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.initialSegment_realized`. Role: formalization. Agent: open-standard. The positions of the segment are the positions below m. It is part of T004. Full text: [records/units/T034.md](records/units/T034.md)."
    acceptance = "just test-file on EPSetInitialSegmentRealized.lean passes, and the check command of the record prints `accepted`."

### Unit U22: T035
Paths: LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetNthInitialSegment.lean
Budget: 1h
Agent: open-standard
- [x] T035 id = "T035"
    order = 21
    prerequisites = ["T034"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.nth_initialSegment`. Role: formalization. Agent: open-standard. The elements of the segment stand at the same positions as before. It is part of T004. Full text: [records/units/T035.md](records/units/T035.md)."
    acceptance = "just test-file on EPSetNthInitialSegment.lean passes, and the check command of the record prints `accepted`."

### Unit U23: T036
Paths: LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetPositionsExtension.lean
Budget: 1h
Agent: open-standard
- [x] T036 id = "T036"
    order = 22
    prerequisites = []
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "the commit that implements T036 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.positionsExtension`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetPositionsExtension.lean` proves `EPSet.positionsExtension`, a statement of the section T004 of records/v1.10.md. It is part of T004. Full text: [records/units/T036.md](records/units/T036.md)."
    acceptance = "just test-file on EPSetPositionsExtension.lean passes, and the check command of the record prints `accepted`."

### Unit U24: T037
Paths: LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetCarrierExtension.lean
Budget: 1h
Agent: open-standard
- [x] T037 id = "T037"
    order = 23
    prerequisites = []
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.carrierExtension`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetCarrierExtension.lean` proves `EPSet.carrierExtension`, a statement of the section T004 of records/v1.10.md. It is part of T004. Full text: [records/units/T037.md](records/units/T037.md)."
    acceptance = "just test-file on EPSetCarrierExtension.lean passes, and the check command of the record prints `accepted`."

### Unit U25: T038
Paths: LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetHomExtOfFinite.lean
Budget: 1h
Agent: open-standard
- [x] T038 id = "T038"
    order = 24
    prerequisites = ["T036"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "the commit that implements T038 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.hom_ext_of_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetHomExtOfFinite.lean` proves `EPSet.hom_ext_of_finite`, a statement of the section T004 of records/v1.10.md. It is part of T004. Full text: [records/units/T038.md](records/units/T038.md)."
    acceptance = "just test-file on EPSetHomExtOfFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U26: T039
Paths: LeanCategories/Foundation/EnumerationPreserving/Segments/EPSetNthBySegmentEq.lean
Budget: 1h
Agent: open-standard
- [x] T039 id = "T039"
    order = 25
    prerequisites = ["T033", "T034"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "the commit that implements T039 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EPSet.nthBySegment_eq`. Role: formalization. Agent: open-standard. The elements of finite objects and the inclusions of the segments give the element at every position. It is part of T004. Full text: [records/units/T039.md](records/units/T039.md)."
    acceptance = "just test-file on EPSetNthBySegmentEq.lean passes, and the check command of the record prints `accepted`."

### Unit U27: T004
Paths: LeanCategories/Foundation/EnumerationPreserving.lean
Budget: 4h
Agent: frontier
- [ ] T004 id = "T004"
    order = 26
    prerequisites = ["T003", "T033", "T034", "T035", "T036", "T037", "T038", "T039"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define initial segments and prove the left Kan extension from finite objects. Role: formalization. Items: `enumeration-preserving-sets.finite-extension`, `046.initial-segment`. Agent: frontier. Proves: the finite enumerated sets determine nth on all enumerated sets. Full text: [records/v1.10.md](records/v1.10.md), section T004."
    acceptance = "`just test-file LeanCategories/Foundation/EnumerationPreserving.lean` exits 0. In a scratch file, `#print axioms LeanCategories.Foundation.EPSet.positionsExtension` and the same for `carrierExtension` print only names among `propext`, `Classical.choice`, `Quot.sound`. `just test-commit` exits 0."

### Unit U28: T005
Paths: LeanCategories/Catalogue/Semantics/Foundation/EnumerationPreserving.lean, LeanCategories/Catalogue/Semantics/Foundation/EnumerationPreservingTests.lean, LeanCategories/Foundation/EnumerationPreserving.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T005 id = "T005"
    order = 27
    prerequisites = ["T004"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the regions, the obligations and the extension of enumerated sets. Role: formalization. Items: `046.nth`, `046.rank`, `046.initial-segment`. Agent: frontier. Proves: a partial claim on nth can be stated by names of the vocabulary. Full text: [records/v1.10.md](records/v1.10.md), section T005."
    acceptance = "`lake exe cas-catalogue-snapshot --kind extension | grep -c 'ext.046.nth.finite'` prints 1. `lake exe cas-catalogue-snapshot --kind regionFact | grep -c '\"id\"'` prints 2. `python3 scripts/check_statement.py` prints `statements: 3 rows, 0 findings`. `just test-commit` exits 0."

## Milestone v1.10: Version-1 operations and map classes as obligations
Deliverable: Ranked and framed obligations, set operation and map-class rows, and the version-1 obligation vocabulary are published on their full categories.
Inspect: `lake env lean LeanCategories/Demo/Regions.lean` and `python3 scripts/check_statement.py` show the 31 obligation rows with no findings.
Acceptance: just test-ci

### Unit U29: T006
Paths: LeanCategories/Foundation/RankedResidues.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedObligations.lean, LeanCategories/Catalogue/Semantics/Modules/Obligations.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinates.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinatesTests.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T006 id = "T006"
    order = 28
    prerequisites = ["T005", "T002"]
    requirements = ["FR-003", "FR-008"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register ranked residues, framed modules and their obligations. Role: formalization. Items: `046.integers-traversal`, `046.product-traversal`, `046.transport`, `054.basis`, `054.coordinates`, `054.enumeration`, `025.from-action`. Agent: frontier. Proves: a gap on enumerated sets can be pulled back to modules with a basis. Full text: [records/v1.10.md](records/v1.10.md), section T006."
    acceptance = "`just test-file LeanCategories/Foundation/RankedResidues.lean` exits 0. `lake exe cas-catalogue-snapshot --kind formImage | grep -c '\"id\"'` prints 2. `python3 scripts/check_statement.py` prints `statements: 10 rows, 0 findings`. `grep -ciE 'ranked|enumerat' LeanCategories/Catalogue/Semantics/Modules/Obligations.lean` prints 0. `just test-commit` exits 0."

### Unit U30: T009
Paths: LeanCategories/Catalogue/Semantics/Foundation/SetFunctors.lean, LeanCategories/Catalogue/Semantics/Foundation/SetRegions.lean, LeanCategories/Catalogue/Semantics/Foundation/SetRegionsTests.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T009 id = "T009"
    order = 29
    prerequisites = ["T005"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the functors and the regions of the operations on sets. Role: formalization. Items: `001.identity`, `001.compose`, `001.equal-maps`, `001.product`, `001.coproduct`, `002.cardinality`, `062.point`, `062.limits`. Agent: frontier. Proves: every set is finite or infinite, and each operation on sets has its finite part as a full subcategory with known members. Full text: [records/v1.10.md](records/v1.10.md), section T009."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/Foundation/SetRegionsTests.lean` exits 0. `lake exe cas-catalogue-snapshot --kind witness | grep -c '\"id\"'` prints 18: two for each of the eight hosts of sets, maps and pointed sets and two for the enumerated sets. `lake exe cas-catalogue-snapshot --kind regionFact | grep -c '\"id\"'` prints 4. `just test-commit` exits 0."

### Unit U31: T013
Paths: LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/ObligationTests.lean, LeanCategories/Catalogue/Semantics/Foundation/MapClassProperties.lean, LeanCategories/Catalogue/Semantics/Foundation/MapClasses.lean, LeanCategories/Catalogue/Semantics/Foundation/MapClassesTests.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T013 id = "T013"
    order = 30
    prerequisites = ["T009", "T005"]
    requirements = ["FR-002", "FR-003", "FR-015"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register classes of maps as parts of a region. Role: formalization. Items: `001.is-injective`, `001.is-surjective`, `enumeration-preserving-sets.to-enumerated`. Agent: frontier. Proves: \"finite sets with injective maps\" is a subcategory that a claim can name. Full text: [records/v1.10.md](records/v1.10.md), section T013."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/Foundation/MapClassesTests.lean` exits 0. `lake exe cas-catalogue-snapshot --kind arrowClass | grep -c '\"id\"'` prints 4, and with `| grep -c '\"respectsIso\": true'` it prints 3. `lake exe cas-catalogue-snapshot --kind witness | grep -c '\"id\"'` prints 20. `just test-commit` exits 0."

### Unit U32: T012
Paths: LeanCategories/Catalogue/Semantics/Foundation/Obligations.lean, LeanCategories/Catalogue/Semantics/Foundation/ObligationsTests.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T012 id = "T012"
    order = 31
    prerequisites = ["T013", "T006"]
    requirements = ["FR-001", "FR-008"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the operations on sets, maps and pointed sets as obligations. Role: formalization. Items: `001.finite-set`, `001.map`, `001.evaluate`, `001.identity`, `001.compose`, `001.equal-maps`, `001.product`, `001.coproduct`, `002.iso`, `002.cardinality`, `005.cardinality`, `041.arrow`, `041.square`, `061.object`, `061.morphism`, `061.codomain`, `062.point`, `062.pointed-set`, `062.forget`, `062.add-point`, `062.limits`. Agent: frontier. Proves: every operation of version 1 has a source, a class of maps and laws. Full text: [records/v1.10.md](records/v1.10.md), section T012."
    acceptance = "`lake exe cas-catalogue-snapshot --kind obligation | grep -c '\"id\"'` prints 31. `python3 scripts/check_statement.py` prints `statements: 31 rows, 0 findings`. `just test-commit` exits 0."

### Unit U33: T010
Paths: LeanCategories/Demo/Regions.lean, LeanCategories/All.lean, docs/releases/v1.10.md, README.md
Budget: 2h
Agent: weaker
- [ ] T010 id = "T010"
    order = 32
    prerequisites = ["T012"]
    requirements = ["FR-008", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the vocabulary of obligations and regions. Role: formalization. Agent: weaker. Proves: the contract and the kernel can pin the vocabulary. Full text: [records/v1.10.md](records/v1.10.md), section T010."
    acceptance = "The three commands under `Inspect:` print what is stated there. `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

## Milestone v1.12: Parallel route report and explicit answers
Deliverable: Parallel structural routes are computed and their ring, algebra, module and coslice answers are proved and reported with readable open-pair questions.
Inspect: `lake exe cas-catalogue-routes --category cat.associative_algebras` shows answered routes and the named open module pair.
Acceptance: just test-ci

### Unit U34: T007
Paths: LeanCategories/Catalogue/Id.lean, LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/RouteClasses.lean, LeanCategories/Catalogue/Registry/RouteReport.lean, LeanCategories/Catalogue/Registry/RouteReportMain.lean, LeanCategories/Catalogue/Registry/RouteReportTests.lean, LeanCategories/Catalogue/Semantics/Algebra/Ports.lean, lakefile.toml, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T007 id = "T007"
    order = 33
    prerequisites = ["T010"]
    requirements = ["FR-009", "FR-010", "FR-011", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compute the classes of parallel routes and print the report. Role: formalization. Agent: frontier. Proves: a pair of routes without an answer cannot be overlooked. Full text: [records/v1.12.md](records/v1.12.md), section T007."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/RouteReportTests.lean` exits 0. `lake exe cas-catalogue-routes --category cat.none; echo $?` prints `unknown category cat.none` and `2`. `lake exe cas-catalogue-routes --category cat.rings` prints `to cat.monoids: 3 routes, 2 classes` followed by a line `UNANSWERED  class 1 vs class 2`, and exits 1. `just test-commit` exits 0."

### Unit U35: T040
Paths: LeanCategories/Algebra/RouteAnswers/IntMulMagmaNotIsoAdd.lean
Budget: 1h
Agent: open-standard
- [x] T040 id = "T040"
    order = 34
    prerequisites = []
    requirements = ["FR-008", "FR-010", "FR-012", "FR-013"]
    evidence = {"pending": "the commit that implements T040 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `int_mul_magma_not_iso_add`. Role: formalization. Agent: open-standard. No bijection of the integers sends products to sums. It is part of T008. Full text: [records/units/T040.md](records/units/T040.md)."
    acceptance = "just test-file on IntMulMagmaNotIsoAdd.lean passes, and the check command of the record prints `accepted`."

### Unit U36: T041
Paths: LeanCategories/Algebra/RouteAnswers/RingsMagmaRoutesNotIso.lean
Budget: 1h
Agent: open-standard
- [x] T041 id = "T041"
    order = 35
    prerequisites = []
    requirements = ["FR-008", "FR-010", "FR-012", "FR-013"]
    evidence = {"pending": "the commit that implements T041 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rings_magma_routes_not_iso`. Role: formalization. Agent: open-standard. The addition and the multiplication of rings are not naturally isomorphic as magmas. It is part of T008. Full text: [records/units/T041.md](records/units/T041.md)."
    acceptance = "just test-file on RingsMagmaRoutesNotIso.lean passes, and the check command of the record prints `accepted`."

### Unit U37: T042
Paths: LeanCategories/Algebra/RouteAnswers/RingsSemigroupRoutesNotIso.lean
Budget: 1h
Agent: open-standard
- [x] T042 id = "T042"
    order = 36
    prerequisites = []
    requirements = ["FR-008", "FR-010", "FR-012", "FR-013"]
    evidence = {"pending": "the commit that implements T042 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rings_semigroup_routes_not_iso`. Role: formalization. Agent: open-standard. The additive and the multiplicative semigroup of rings are not naturally isomorphic. It is part of T008. Full text: [records/units/T042.md](records/units/T042.md)."
    acceptance = "just test-file on RingsSemigroupRoutesNotIso.lean passes, and the check command of the record prints `accepted`."

### Unit U38: T043
Paths: LeanCategories/Algebra/RouteAnswers/RingsMonoidRoutesNotIso.lean
Budget: 1h
Agent: open-standard
- [x] T043 id = "T043"
    order = 37
    prerequisites = []
    requirements = ["FR-008", "FR-010", "FR-012", "FR-013"]
    evidence = {"pending": "the commit that implements T043 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rings_monoid_routes_not_iso`. Role: formalization. Agent: open-standard. The additive and the multiplicative monoid of rings are not naturally isomorphic. It is part of T008. Full text: [records/units/T043.md](records/units/T043.md)."
    acceptance = "just test-file on RingsMonoidRoutesNotIso.lean passes, and the check command of the record prints `accepted`."

### Unit U39: T044
Paths: LeanCategories/Algebra/RouteAnswers/AlgebraAdditiveGroupComparisonHomApp.lean
Budget: 1h
Agent: open-standard
- [x] T044 id = "T044"
    order = 38
    prerequisites = []
    requirements = ["FR-008", "FR-010", "FR-012", "FR-013"]
    evidence = {"pending": "the commit that implements T044 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `algebraAdditiveGroupComparison_hom_app`. Role: formalization. Agent: open-standard. The comparison does not change an element. It is part of T008. Full text: [records/units/T044.md](records/units/T044.md)."
    acceptance = "just test-file on AlgebraAdditiveGroupComparisonHomApp.lean passes, and the check command of the record prints `accepted`."

### Unit U40: T008
Paths: LeanCategories/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswerTests.lean, LeanCategories/Catalogue/Semantics/Foundation/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Modules/Frames.lean, scripts/check_statement.py, justfile, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T008 id = "T008"
    order = 39
    prerequisites = ["T007", "T040", "T041", "T042", "T043", "T044"]
    requirements = ["FR-008", "FR-010", "FR-012", "FR-013"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Answer the parallel routes of rings, algebras, modules and coslices. Role: formalization. Items: `010.op`, `020.additive-group`, `020.multiplicative-monoid`, `075.forget-to-rings`, `075.additive-group-cell`, `025.forget-to-abelian-groups`. Agent: frontier. Proves: which forgetful composites agree, and that the additive and the multiplicative magma of a ring do not. Full text: [records/v1.12.md](records/v1.12.md), section T008."
    acceptance = "`lake exe cas-catalogue-routes --category cat.rings` prints, among others, these lines and ends as shown:\n\n```text\n  to cat.magmas: 3 routes, 2 classes\n    inherited  class 1 vs class 2  from rc.rings.monoids  names AdditiveMagma(), MultiplicativeMagma()\n  to cat.sets: 10 routes, 1 classes\nresult: 0 unanswered, 0 coherence equations open\n```\n\n`lake exe cas-catalogue-routes --all | tail -1` prints the same last line. In the report the class of the multiplicative route comes first, because it is shorter; the names keep the order of the row. `lake exe cas-catalogue-routes --category cat.associative_algebras | grep -c UNANSWERED` prints 0. `python3 scripts/check_statement.py` prints `statements: 32 rows, 0 findings`. `just test-commit` exits 0."

### Unit U41: T014
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Obligation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/RouteClasses.lean, LeanCategories/Catalogue/Registry/RouteReport.lean, LeanCategories/Catalogue/Registry/RouteReportTests.lean, LeanCategories/Catalogue/Semantics/**
Budget: 3h
Agent: frontier
- [ ] T014 id = "T014"
    order = 40
    prerequisites = ["T008"]
    requirements = ["FR-009", "FR-010", "FR-016", "FR-017"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Print for each pair what its answer needs. Role: formalization. Agent: frontier. Proves: a reader who knows no Lean can decide what a pair of routes means. Full text: [records/v1.12.md](records/v1.12.md), section T014."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/RouteReportTests.lean` exits 0. `lake exe cas-catalogue-routes --category cat.rings --json | python3 -c 'import json,sys; d=json.load(sys.stdin); print(sorted({p[\"pair\"] for p in d[\"pairs\"] if p[\"answer\"] and \"distinct\" in p[\"answer\"]}))'` prints `['rc.rings.monoids']`. `lake exe cas-catalogue-routes --all | tail -2` prints `left to implementations: 0` and `result: 0 unanswered, 0 coherence equations open`. `just test-commit` exits 0."

## Milestone v1.25: Recover a ring as a regular module and distinguish the two algebra routes
Deliverable: The regular module and the implementation-facing explanation of the open algebra-module pair are registered and published with the route report.
Inspect: `lake env lean LeanCategories/Demo/ParallelRoutes.lean` prints the contrasting route examples; the route report has zero unanswered pairs.
Acceptance: just test-push

### Unit U42: T045
Paths: LeanCategories/Modules/RegularSection/RegularSectionObj.lean
Budget: 1h
Agent: open-standard
- [x] T045 id = "T045"
    order = 41
    prerequisites = []
    requirements = ["FR-008", "FR-012", "FR-016"]
    evidence = {"pending": "the commit that implements T045 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `regularSection_obj`. Role: formalization. Agent: open-standard. The value at a ring is the ring as a left module over itself. It is part of T015. Full text: [records/units/T045.md](records/units/T045.md)."
    acceptance = "just test-file on RegularSectionObj.lean passes, and the check command of the record prints `accepted`."

### Unit U43: T046
Paths: LeanCategories/Modules/RegularSection/RegularSectionRing.lean
Budget: 1h
Agent: open-standard
- [x] T046 id = "T046"
    order = 42
    prerequisites = []
    requirements = ["FR-008", "FR-012", "FR-016"]
    evidence = {"pending": "the commit that implements T046 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `regularSection_ring`. Role: formalization. Agent: open-standard. The ring of the module `(R, R)` is `R`. It is part of T015. Full text: [records/units/T046.md](records/units/T046.md)."
    acceptance = "just test-file on RegularSectionRing.lean passes, and the check command of the record prints `accepted`."

### Unit U44: T047
Paths: LeanCategories/Modules/RegularSection/RegularSectionAdditiveHomApp.lean
Budget: 1h
Agent: open-standard
- [x] T047 id = "T047"
    order = 43
    prerequisites = []
    requirements = ["FR-008", "FR-012", "FR-016"]
    evidence = {"pending": "the commit that implements T047 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `regularSectionAdditive_hom_app`. Role: formalization. Agent: open-standard. The comparison does not change an element. It is part of T015. Full text: [records/units/T047.md](records/units/T047.md)."
    acceptance = "just test-file on RegularSectionAdditiveHomApp.lean passes, and the check command of the record prints `accepted`."

### Unit U45: T048
Paths: LeanCategories/Modules/RegularSection/AlgebraModuleRoutesNotIso.lean
Budget: 1h
Agent: open-standard
- [x] T048 id = "T048"
    order = 44
    prerequisites = []
    requirements = ["FR-008", "FR-012", "FR-016"]
    evidence = {"pending": "the commit that implements T048 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `algebra_module_routes_not_iso`. Role: formalization. Agent: open-standard. Over the ring with two elements, the module over the scalars and the module over the algebra itself are not naturally isomorphic. This theorem is the separation of the row that will replace the open pair. It is part of T015. Full text: [records/units/T048.md](records/units/T048.md)."
    acceptance = "just test-file on AlgebraModuleRoutesNotIso.lean passes, and the check command of the record prints `accepted`."

### Unit U46: T015
Paths: LeanCategories/Modules/RegularSection.lean, LeanCategories/Catalogue/Semantics/Modules/RegularSection.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswerTests.lean, LeanCategories/Demo/ParallelRoutes.lean, scripts/check_statement.py, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T015 id = "T015"
    order = 45
    prerequisites = ["T014", "T045", "T046", "T047", "T048"]
    requirements = ["FR-008", "FR-012", "FR-016"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the module of a ring over itself and leave the module of an algebra open. Role: formalization. Items: `026.regular-section`, `025.regular`, `075.forget-to-modules`, `075.additive-group-cell`. Agent: frontier. Proves: the reading of \"the module of an algebra\" is a question with two named answers. Full text: [records/v1.12.md](records/v1.12.md), section T015."
    acceptance = "`lake env lean LeanCategories/Demo/ParallelRoutes.lean` prints the text above. `lake exe cas-catalogue-routes --category cat.rings` prints, among others, `to cat.additive_groups: 2 routes, 1 classes`, `to cat.magmas: 4 routes, 2 classes` and `to cat.sets: 13 routes, 1 classes`. `lake exe cas-catalogue-routes --category cat.associative_algebras` prints `to cat.modules_total: 2 routes, 2 classes`, the line `OPEN  class 1 vs class 2  pair.associative_algebras.modules_total`, and as its last two lines `left to implementations: 1` and `result: 0 unanswered, 0 coherence equations open`. `python3 scripts/check_statement.py` prints `statements: 33 rows, 0 findings`. `just test-commit` exits 0."

### Unit U47: T011
Paths: LeanCategories/All.lean, docs/releases/v1.25.md, README.md
Budget: 1h
Agent: weaker
- [ ] T011 id = "T011"
    order = 46
    prerequisites = ["T015"]
    requirements = ["FR-009", "FR-012", "FR-014", "FR-016"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the route answers. Role: formalization. Agent: weaker. Proves: the contract and the kernel can pin the answers. Full text: [records/v1.12.md](records/v1.12.md), section T011."
    acceptance = "The commands under `Inspect:` print what is stated there. `just test-push` exits 0 on the outgoing commits, and `just test-ci` exits 0."

## Milestone v1.14: Resolve the preferred module of an algebra and reproduce the route from a fixed registry
Deliverable: The open pair on associative algebras has a preferred module choice row, and a tracked snapshot of all registry rows with an additivity checker protects the published baseline.
Inspect: Run the associative-algebra route report and the additivity check on `docs/transport/base-A.snapshot.json`.
Acceptance: just test-ci

### Unit U48: T016
Paths: LeanCategories/Catalogue/Semantics/Algebra/RouteAnswers.lean, LeanCategories/Catalogue/Semantics/Algebra/RouteAnswerTests.lean, docs/releases/v1.26.md
Budget: 1h
Agent: weaker
- [ ] T016 id = "T016"
    order = 47
    prerequisites = ["T011", "dzackgarza/lean-categories#275:T022", "dzackgarza/lean-cas-dsl-leaves#17:T003"]
    requirements = ["FR-010", "FR-016"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the preferred module of an algebra. Role: formalization. Items: `075.forget-to-modules`, `026.regular-section`. Agent: weaker. Proves: an answer of an implementation becomes the same for everybody without a change of its meaning. Full text: [records/v1.14.md](records/v1.14.md), section T016."
    acceptance = "The command under `Inspect:` prints what is stated there. `lake exe cas-catalogue-routes --all | tail -2` prints `left to implementations: 0` and `result: 0 unanswered, 0 coherence equations open`."

### Unit U49: T049
Paths: docs/transport/base-A.toml, docs/transport/base-A.snapshot.json, tests/Registry/check_additive.py
Budget: 1h
Agent: weaker
- [ ] T049 id = "T049"
    order = 48
    prerequisites = ["dzackgarza/lean-categories#264:T011", "T016"]
    requirements = ["FR-019"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Record the formal baseline and write the additivity check. Role: formalization. Agent: weaker. Proves: later mathematics is compared with a fixed baseline by a script. Full text: [../010-public-api-functorial-transport/records/v1.15.md](../010-public-api-functorial-transport/records/v1.15.md), section T049."
    acceptance = "- `python3 tests/Registry/check_additive.py --self-test` prints `additive self-test: 3 cases ok`.\n- The command of the field Inspect prints a line that starts with `additive:` and ends with `, 0 rows added`.\n- `grep -cE '\"(mor\\.pointed_sets\\.diagonal|cat\\.arrows_pointed_sets|obj\\.enumerated_sets\\.ranked_rationals)\"' docs/transport/base-A.snapshot.json` prints `0`."

<!-- itree-task-document:v1:end -->
