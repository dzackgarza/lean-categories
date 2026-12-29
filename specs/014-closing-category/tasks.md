# Tasks for sets with injective maps, formal part [dzackgarza/lean-categories#277](https://github.com/dzackgarza/lean-categories/issues/277)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `014-closing-category`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v1.27: Category of injections and preservation laws
Deliverable: Sets and injective maps form the full intended category; its functors and their limit and filtered-colimit preservation laws are proved.
Inspect: Check the category, core equivalence, cardinality triangle and preservation declarations in `LeanCategories/Foundation/MonoSets.lean`.
Acceptance: just test-ci

### Unit U01: T002
Paths: docs/roles/formalization.md, AGENTS.md
Budget: 1h
Agent: weaker
- [ ] T002 id = "T002"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#264:T017"]
    requirements = ["FR-006"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Run the commands of the formalization role document. Role: integration. Agent: weaker. Proves: a new author can work in this repository from one document. Full text: [records/v1.19.md](records/v1.19.md), section T002."
    acceptance = "- `test \"$(wc -l < docs/roles/formalization.md)\" -lt 150` exits 0.\n- Every command of the document has been run; the commit message lists each with its first output line.\n- `just test-commit` exits 0."

### Unit U02: T008
Paths: LeanCategories/Foundation/MonoSets/HomInjective.lean
Budget: 1h
Agent: open-standard
- [x] T008 id = "T008"
    order = 1
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T008 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `hom_injective`. Role: formalization. Agent: open-standard. Every morphism is an injective function. It is part of T001. Full text: [records/units/T008.md](records/units/T008.md)."
    acceptance = "just test-file on HomInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U03: T009
Paths: LeanCategories/Foundation/MonoSets/InjectionId.lean
Budget: 1h
Agent: open-standard
- [x] T009 id = "T009"
    order = 2
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T009 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injection_id`. Role: formalization. Agent: open-standard. The identity function gives the identity morphism. It is part of T001. Full text: [records/units/T009.md](records/units/T009.md)."
    acceptance = "just test-file on InjectionId.lean passes, and the check command of the record prints `accepted`."

### Unit U04: T010
Paths: LeanCategories/Foundation/MonoSets/InjectionComp.lean
Budget: 1h
Agent: open-standard
- [x] T010 id = "T010"
    order = 3
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T010 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injection_comp`. Role: formalization. Agent: open-standard. The composite of two injections is the injection of the composite function. It is part of T001. Full text: [records/units/T010.md](records/units/T010.md)."
    acceptance = "just test-file on InjectionComp.lean passes, and the check command of the record prints `accepted`."

### Unit U05: T011
Paths: LeanCategories/Foundation/MonoSets/InjectiveOfComp.lean
Budget: 1h
Agent: open-standard
- [x] T011 id = "T011"
    order = 4
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T011 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injective_of_comp`. Role: formalization. Agent: open-standard. If `g ∘ f` is injective, then `f` is injective. It is part of T001. Full text: [records/units/T011.md](records/units/T011.md)."
    acceptance = "just test-file on InjectiveOfComp.lean passes, and the check command of the record prints `accepted`."

### Unit U06: T012
Paths: LeanCategories/Foundation/MonoSets/InstDecidableInjectiveOfFintypeOfDecidableEq.lean
Budget: 1h
Agent: open-standard
- [x] T012 id = "T012"
    order = 5
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T012 and the passing recipes of its acceptance"}
    goals = []
    description = "Decide whether a map from a finite set is injective. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSets/InstDecidableInjectiveOfFintypeOfDecidableEq.lean` proves `instance [Fintype X] [DecidableEq X] [DecidableEq Y] (f : X → Y) : Decidable (Function.Injective f)`, a statement of the section T001 of records/v1.19.md. It is part of T001. Full text: [records/units/T012.md](records/units/T012.md)."
    acceptance = "just test-file on InstDecidableInjectiveOfFintypeOfDecidableEq.lean passes, and the check command of the record prints `accepted`."

### Unit U07: T013
Paths: LeanCategories/Foundation/MonoSets/ToSetsObjBijective.lean
Budget: 1h
Agent: open-standard
- [x] T013 id = "T013"
    order = 6
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T013 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toSets_obj_bijective`. Role: formalization. Agent: open-standard. Every set is the underlying set of exactly one object. It is part of T001. Full text: [records/units/T013.md](records/units/T013.md)."
    acceptance = "just test-file on ToSetsObjBijective.lean passes, and the check command of the record prints `accepted`."

### Unit U08: T014
Paths: LeanCategories/Foundation/MonoSets/ToSetsNotFull.lean
Budget: 1h
Agent: open-standard
- [x] T014 id = "T014"
    order = 7
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T014 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toSets_not_full`. Role: formalization. Agent: open-standard. The functor to sets is not full: a constant map on two elements is not injective. It is part of T001. Full text: [records/units/T014.md](records/units/T014.md)."
    acceptance = "just test-file on ToSetsNotFull.lean passes, and the check command of the record prints `accepted`."

### Unit U09: T015
Paths: LeanCategories/Foundation/MonoSets/NoBinaryProduct.lean
Budget: 1h
Agent: open-standard
- [x] T015 id = "T015"
    order = 8
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T015 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `no_binary_product`. Role: formalization. Agent: open-standard. The set with two elements has no product with itself in the category of injective maps. It is part of T001. Full text: [records/units/T015.md](records/units/T015.md)."
    acceptance = "just test-file on NoBinaryProduct.lean passes, and the check command of the record prints `accepted`."

### Unit U10: T016
Paths: LeanCategories/Foundation/MonoSets/CoreToMonoEssSurjIso.lean
Budget: 1h
Agent: open-standard
- [x] T016 id = "T016"
    order = 9
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T016 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `coreToMono_essSurj_iso`. Role: formalization. Agent: open-standard. Every isomorphism of the category of injective maps comes from a bijection. It is part of T001. Full text: [records/units/T016.md](records/units/T016.md)."
    acceptance = "just test-file on CoreToMonoEssSurjIso.lean passes, and the check command of the record prints `accepted`."

### Unit U11: T017
Paths: LeanCategories/Foundation/MonoSets/CoreTriangleApp.lean
Budget: 1h
Agent: open-standard
- [x] T017 id = "T017"
    order = 10
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T017 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `coreTriangle_app`. Role: formalization. Agent: open-standard. The comparison of the two functors is the identity function at every set. It is part of T001. Full text: [records/units/T017.md](records/units/T017.md)."
    acceptance = "just test-file on CoreTriangleApp.lean passes, and the check command of the record prints `accepted`."

### Unit U12: T018
Paths: LeanCategories/Foundation/MonoSets/MkLeMkIff.lean
Budget: 1h
Agent: open-standard
- [x] T018 id = "T018"
    order = 11
    prerequisites = ["T008"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T018 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mk_le_mk_iff`. Role: formalization. Agent: open-standard. `|X| ≤ |Y|` holds exactly when there is an injection from `X` to `Y`. It is part of T001. Full text: [records/units/T018.md](records/units/T018.md)."
    acceptance = "just test-file on MkLeMkIff.lean passes, and the check command of the record prints `accepted`."

### Unit U13: T019
Paths: LeanCategories/Foundation/MonoSets/ToCardinalitiesSurjective.lean
Budget: 1h
Agent: open-standard
- [x] T019 id = "T019"
    order = 12
    prerequisites = ["T008"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T019 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toCardinalities_surjective`. Role: formalization. Agent: open-standard. Every cardinal number is the cardinality of a set. It is part of T001. Full text: [records/units/T019.md](records/units/T019.md)."
    acceptance = "just test-file on ToCardinalitiesSurjective.lean passes, and the check command of the record prints `accepted`."

### Unit U14: T020
Paths: LeanCategories/Foundation/MonoSets/ToCardinalitiesNotFaithful.lean
Budget: 1h
Agent: open-standard
- [x] T020 id = "T020"
    order = 13
    prerequisites = ["T008"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T020 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toCardinalities_not_faithful`. Role: formalization. Agent: open-standard. The functor to cardinal numbers is not faithful: the set with two elements has two bijections to itself. It is part of T001. Full text: [records/units/T020.md](records/units/T020.md)."
    acceptance = "just test-file on ToCardinalitiesNotFaithful.lean passes, and the check command of the record prints `accepted`."

### Unit U15: T021
Paths: LeanCategories/Foundation/MonoSets/NoCardinalityOnMaps.lean
Budget: 1h
Agent: open-standard
- [x] T021 id = "T021"
    order = 14
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T021 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `no_cardinality_on_maps`. Role: formalization. Agent: open-standard. No functor on all maps has the cardinality as its value on every set, because a map from two elements to one element exists. It is part of T001. Full text: [records/units/T021.md](records/units/T021.md)."
    acceptance = "just test-file on NoCardinalityOnMaps.lean passes, and the check command of the record prints `accepted`."

### Unit U16: T059
Paths: LeanCategories/Foundation/MonoSets/HomEquivEmbedding.lean
Budget: 1h
Agent: open-standard
- [x] T059 id = "T059"
    order = 15
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T059 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `homEquivEmbedding`. Role: formalization. Agent: open-standard. The morphisms of the category of sets with injective maps are the embeddings: a morphism and its embedding are the same function. It is part of T001. Full text: [records/units/T059.md](records/units/T059.md)."
    acceptance = "just test-file on HomEquivEmbedding.lean passes, and the check command of the record prints `accepted`."

### Unit U17: T061
Paths: LeanCategories/Foundation/MonoSets/CoreMonoEquivalence.lean
Budget: 1h
Agent: open-standard
- [x] T061 id = "T061"
    order = 16
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T061 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `coreMonoEquivalence`. Role: formalization. Agent: open-standard. The groupoid of sets is the core of the category of sets with injective maps: the functor to the core is the one that `coreToMono` gives, its inverse is the inclusion into sets on isomorphisms, and unit and counit are identities. It is part of T001. Full text: [records/units/T061.md](records/units/T061.md)."
    acceptance = "just test-file on CoreMonoEquivalence.lean passes, and the check command of the record prints `accepted`."

### Unit U18: T062
Paths: LeanCategories/Foundation/MonoSets/CardinalityTriangle.lean
Budget: 1h
Agent: open-standard
- [x] T062 id = "T062"
    order = 17
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T062 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `cardinalityTriangle`. Role: formalization. Agent: open-standard. The cardinality of a set agrees with its cardinality as an object of the category of sets with injective maps. It is part of T001. Full text: [records/units/T062.md](records/units/T062.md)."
    acceptance = "just test-file on CardinalityTriangle.lean passes, and the check command of the record prints `accepted`."

### Unit U19: T001
Paths: LeanCategories/Foundation/MonoSets.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T001 id = "T001"
    order = 18
    prerequisites = ["T002", "T008", "T009", "T010", "T011", "T012", "T013", "T014", "T015", "T016", "T017", "T018", "T019", "T020", "T021", "T059", "T061", "T062"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the category of sets and injective maps with its first functors. Role: formalization. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`. Agent: weaker. Proves: an author outside the first development can define a category from its catalogue file. Full text: [records/v1.19.md](records/v1.19.md), section T001."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSets.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSets.lean` prints a number of at least 10.\n- `just test-commit` exits 0."

### Unit U20: T053
Paths: LeanCategories/Foundation/MonoLimits/InstPreservesLimitsOfShapeMonoSetCatWalkingCospanToSets.lean
Budget: 1h
Agent: open-standard
- [x] T053 id = "T053"
    order = 19
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T053 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : PreservesLimitsOfShape WalkingCospan toSets.{u}`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoLimits/InstPreservesLimitsOfShapeMonoSetCatWalkingCospanToSets.lean` proves `instance : PreservesLimitsOfShape WalkingCospan toSets.{u}`, a statement of the section T007 of records/v1.19.md. It is part of T007. Full text: [records/units/T053.md](records/units/T053.md)."
    acceptance = "just test-file on InstPreservesLimitsOfShapeMonoSetCatWalkingCospanToSets.lean passes, and the check command of the record prints `accepted`."

### Unit U21: T054
Paths: LeanCategories/Foundation/MonoLimits/InstPreservesLimitsOfShapeMonoSetCatWalkingParallelPairToSets.lean
Budget: 1h
Agent: open-standard
- [x] T054 id = "T054"
    order = 20
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T054 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : PreservesLimitsOfShape WalkingParallelPair toSets.{u}`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoLimits/InstPreservesLimitsOfShapeMonoSetCatWalkingParallelPairToSets.lean` proves `instance : PreservesLimitsOfShape WalkingParallelPair toSets.{u}`, a statement of the section T007 of records/v1.19.md. It is part of T007. Full text: [records/units/T054.md](records/units/T054.md)."
    acceptance = "just test-file on InstPreservesLimitsOfShapeMonoSetCatWalkingParallelPairToSets.lean passes, and the check command of the record prints `accepted`."

### Unit U22: T055
Paths: LeanCategories/Foundation/MonoLimits/InstPreservesFilteredColimitsMonoSetCatToSets.lean
Budget: 1h
Agent: open-standard
- [x] T055 id = "T055"
    order = 21
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T055 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : PreservesFilteredColimits toSets.{u}`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoLimits/InstPreservesFilteredColimitsMonoSetCatToSets.lean` proves `instance : PreservesFilteredColimits toSets.{u}`, a statement of the section T007 of records/v1.19.md. It is part of T007. Full text: [records/units/T055.md](records/units/T055.md)."
    acceptance = "just test-file on InstPreservesFilteredColimitsMonoSetCatToSets.lean passes, and the check command of the record prints `accepted`."

### Unit U23: T007
Paths: LeanCategories/Foundation/MonoLimits.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T007 id = "T007"
    order = 22
    prerequisites = ["T001", "T053", "T054", "T055"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove which limits and colimits the functor to sets preserves. Role: formalization. Items: `087.to-sets`. Agent: weaker. Proves: an author outside the first development can prove a universal property from the library. Full text: [records/v1.19.md](records/v1.19.md), section T007."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoLimits.lean` exits 0 without a warning.\n- `grep -c \"^instance : Preserves\" LeanCategories/Foundation/MonoLimits.lean` prints `3`.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoLimits.lean` prints a number of at least 1.\n- `just test-commit` exits 0."

## Milestone v1.28: Subsets, partial inverses and injection counts
Deliverable: The category has natural fixed-size subset operations, partial and total inverses, and proved finite injection-count formulas.
Inspect: Evaluate the image of a two-element subset, a partial inverse, and the finite injection count examples.
Acceptance: just test-ci

### Unit U24: T022
Paths: LeanCategories/Foundation/MonoSubsets/MapInjective.lean
Budget: 1h
Agent: open-standard
- [x] T022 id = "T022"
    order = 23
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T022 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `map_injective`. Role: formalization. Agent: open-standard. The map on subsets with `k` elements that an injection gives is injective. It is part of T003. Full text: [records/units/T022.md](records/units/T022.md)."
    acceptance = "just test-file on MapInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U25: T023
Paths: LeanCategories/Foundation/MonoSubsets/KSubsets.lean
Budget: 1h
Agent: open-standard
- [x] T023 id = "T023"
    order = 24
    prerequisites = ["T022"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T023 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `kSubsets`. Role: formalization. Agent: open-standard. The functor that sends a set to its subsets with `k` elements. No set is assumed finite. It is part of T003. Full text: [records/units/T023.md](records/units/T023.md)."
    acceptance = "just test-file on KSubsets.lean passes, and the check command of the record prints `accepted`."

### Unit U26: T024
Paths: LeanCategories/Foundation/MonoSubsets/ImageNatural.lean
Budget: 1h
Agent: open-standard
- [x] T024 id = "T024"
    order = 25
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T024 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `image_natural`. Role: formalization. Agent: open-standard. Taking the image commutes with every injection of the target. It is part of T003. Full text: [records/units/T024.md](records/units/T024.md)."
    acceptance = "just test-file on ImageNatural.lean passes, and the check command of the record prints `accepted`."

### Unit U27: T025
Paths: LeanCategories/Foundation/MonoSubsets/ImagePerm.lean
Budget: 1h
Agent: open-standard
- [x] T025 id = "T025"
    order = 26
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T025 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `image_perm`. Role: formalization. Agent: open-standard. The image does not change when the `k` elements are permuted. It is part of T003. Full text: [records/units/T025.md](records/units/T025.md)."
    acceptance = "just test-file on ImagePerm.lean passes, and the check command of the record prints `accepted`."

### Unit U28: T026
Paths: LeanCategories/Foundation/MonoSubsets/ImageSurjective.lean
Budget: 1h
Agent: open-standard
- [x] T026 id = "T026"
    order = 27
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T026 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `image_surjective`. Role: formalization. Agent: open-standard. Every subset with `k` elements is the image of an injection from `[k]`. It is part of T003. Full text: [records/units/T026.md](records/units/T026.md)."
    acceptance = "just test-file on ImageSurjective.lean passes, and the check command of the record prints `accepted`."

### Unit U29: T027
Paths: LeanCategories/Foundation/MonoSubsets/CardKSubsets.lean
Budget: 1h
Agent: open-standard
- [x] T027 id = "T027"
    order = 28
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T027 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `card_kSubsets`. Role: formalization. Agent: open-standard. A finite set `X` has `|X|` choose `k` subsets with `k` elements. It is part of T003. Full text: [records/units/T027.md](records/units/T027.md)."
    acceptance = "just test-file on CardKSubsets.lean passes, and the check command of the record prints `accepted`."

### Unit U30: T028
Paths: LeanCategories/Foundation/MonoSubsets/KSubsetsZero.lean
Budget: 1h
Agent: open-standard
- [x] T028 id = "T028"
    order = 29
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T028 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `kSubsetsZero`. Role: formalization. Agent: open-standard. Every set has exactly one subset with no element. It is part of T003. Full text: [records/units/T028.md](records/units/T028.md)."
    acceptance = "just test-file on KSubsetsZero.lean passes, and the check command of the record prints `accepted`."

### Unit U31: T029
Paths: LeanCategories/Foundation/MonoSubsets/NoTwoSubsetsOnMaps.lean
Budget: 1h
Agent: open-standard
- [x] T029 id = "T029"
    order = 30
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T029 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `no_two_subsets_on_maps`. Role: formalization. Agent: open-standard. No functor on all maps has the subsets with two elements as its value on every set: a map from two elements to one element would give a map to the empty set. It is part of T003. Full text: [records/units/T029.md](records/units/T029.md)."
    acceptance = "just test-file on NoTwoSubsetsOnMaps.lean passes, and the check command of the record prints `accepted`."

### Unit U32: T030
Paths: LeanCategories/Foundation/MonoSubsets/SizeDecompositionNatural.lean
Budget: 1h
Agent: open-standard
- [x] T030 id = "T030"
    order = 31
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T030 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `sizeDecomposition_natural`. Role: formalization. Agent: open-standard. The decomposition of the finite subsets by size commutes with injections. It is part of T003. Full text: [records/units/T030.md](records/units/T030.md)."
    acceptance = "just test-file on SizeDecompositionNatural.lean passes, and the check command of the record prints `accepted`."

### Unit U33: T031
Paths: LeanCategories/Foundation/MonoSubsets/NotPowerSet.lean
Budget: 1h
Agent: open-standard
- [x] T031 id = "T031"
    order = 32
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T031 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `not_power_set`. Role: formalization. Agent: open-standard. The finite subsets of `ℕ` are not all subsets of `ℕ`: the first set is countable and the second is not. It is part of T003. Full text: [records/units/T031.md](records/units/T031.md)."
    acceptance = "just test-file on NotPowerSet.lean passes, and the check command of the record prints `accepted`."

### Unit U34: T032
Paths: LeanCategories/Foundation/MonoSubsets/IndicatorInjective.lean
Budget: 1h
Agent: open-standard
- [x] T032 id = "T032"
    order = 33
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T032 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `indicator_injective`. Role: formalization. Agent: open-standard. A finite subset is determined by its indicator function. It is part of T003. Full text: [records/units/T032.md](records/units/T032.md)."
    acceptance = "just test-file on IndicatorInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U35: T033
Paths: LeanCategories/Foundation/MonoSubsets/IndicatorMap.lean
Budget: 1h
Agent: open-standard
- [x] T033 id = "T033"
    order = 34
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T033 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `indicator_map`. Role: formalization. Agent: open-standard. The indicator function of the image of `A`, restricted along the injection, is the indicator function of `A`. It is part of T003. Full text: [records/units/T033.md](records/units/T033.md)."
    acceptance = "just test-file on IndicatorMap.lean passes, and the check command of the record prints `accepted`."

### Unit U36: T034
Paths: LeanCategories/Foundation/MonoSubsets/MemDagger.lean
Budget: 1h
Agent: open-standard
- [x] T034 id = "T034"
    order = 35
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T034 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mem_dagger`. Role: formalization. Agent: open-standard. The partial inverse sends `y` to `x` exactly when `f x = y`. It is part of T003. Full text: [records/units/T034.md](records/units/T034.md)."
    acceptance = "just test-file on MemDagger.lean passes, and the check command of the record prints `accepted`."

### Unit U37: T035
Paths: LeanCategories/Foundation/MonoSubsets/DaggerDom.lean
Budget: 1h
Agent: open-standard
- [x] T035 id = "T035"
    order = 36
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `dagger_dom`. Role: formalization. Agent: open-standard. The domain of the partial inverse is the image. It is part of T003. Full text: [records/units/T035.md](records/units/T035.md)."
    acceptance = "just test-file on DaggerDom.lean passes, and the check command of the record prints `accepted`."

### Unit U38: T036
Paths: LeanCategories/Foundation/MonoSubsets/DaggerTrans.lean
Budget: 1h
Agent: open-standard
- [x] T036 id = "T036"
    order = 37
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T036 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `dagger_trans`. Role: formalization. Agent: open-standard. The partial inverse of a composite is the composite of the partial inverses in the other order. It is part of T003. Full text: [records/units/T036.md](records/units/T036.md)."
    acceptance = "just test-file on DaggerTrans.lean passes, and the check command of the record prints `accepted`."

### Unit U39: T037
Paths: LeanCategories/Foundation/MonoSubsets/DaggerCompSelf.lean
Budget: 1h
Agent: open-standard
- [x] T037 id = "T037"
    order = 38
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `dagger_comp_self`. Role: formalization. Agent: open-standard. An injection followed by its partial inverse is the identity. It is part of T003. Full text: [records/units/T037.md](records/units/T037.md)."
    acceptance = "just test-file on DaggerCompSelf.lean passes, and the check command of the record prints `accepted`."

### Unit U40: T038
Paths: LeanCategories/Foundation/MonoSubsets/SelfCompDaggerIff.lean
Budget: 1h
Agent: open-standard
- [x] T038 id = "T038"
    order = 39
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T038 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `self_comp_dagger_iff`. Role: formalization. Agent: open-standard. The partial inverse followed by the injection is the identity exactly when the injection is surjective. It is part of T003. Full text: [records/units/T038.md](records/units/T038.md)."
    acceptance = "just test-file on SelfCompDaggerIff.lean passes, and the check command of the record prints `accepted`."

### Unit U41: T039
Paths: LeanCategories/Foundation/MonoSubsets/PartialInverse.lean
Budget: 1h
Agent: open-standard
- [x] T039 id = "T039"
    order = 40
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T039 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `partialInverse`. Role: formalization. Agent: open-standard. The functor that sends an injection to its partial inverse in the category of partial functions. It is part of T003. Full text: [records/units/T039.md](records/units/T039.md)."
    acceptance = "just test-file on PartialInverse.lean passes, and the check command of the record prints `accepted`."

### Unit U42: T040
Paths: LeanCategories/Foundation/MonoSubsets/TotalInverseEqInlIff.lean
Budget: 1h
Agent: open-standard
- [x] T040 id = "T040"
    order = 41
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T040 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `totalInverse_eq_inl_iff`. Role: formalization. Agent: open-standard. The value at `y` is the element `x` exactly when `f x = y`. It is part of T003. Full text: [records/units/T040.md](records/units/T040.md)."
    acceptance = "just test-file on TotalInverseEqInlIff.lean passes, and the check command of the record prints `accepted`."

### Unit U43: T041
Paths: LeanCategories/Foundation/MonoSubsets/TotalInverseEqInrIff.lean
Budget: 1h
Agent: open-standard
- [x] T041 id = "T041"
    order = 42
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T041 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `totalInverse_eq_inr_iff`. Role: formalization. Agent: open-standard. The value at `y` is the added element exactly when `y` is not in the image. It is part of T003. Full text: [records/units/T041.md](records/units/T041.md)."
    acceptance = "just test-file on TotalInverseEqInrIff.lean passes, and the check command of the record prints `accepted`."

### Unit U44: T042
Paths: LeanCategories/Foundation/MonoSubsets/TotalInverseTrans.lean
Budget: 1h
Agent: open-standard
- [x] T042 id = "T042"
    order = 43
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T042 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `totalInverse_trans`. Role: formalization. Agent: open-standard. The inverse of a composite is found by inverting one factor after the other. It is part of T003. Full text: [records/units/T042.md](records/units/T042.md)."
    acceptance = "just test-file on TotalInverseTrans.lean passes, and the check command of the record prints `accepted`."

### Unit U45: T043
Paths: LeanCategories/Foundation/MonoSubsets/TotalInverseCompSelf.lean
Budget: 1h
Agent: open-standard
- [x] T043 id = "T043"
    order = 44
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T043 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `totalInverse_comp_self`. Role: formalization. Agent: open-standard. The inverse at `f x` is `x`. It is part of T003. Full text: [records/units/T043.md](records/units/T043.md)."
    acceptance = "just test-file on TotalInverseCompSelf.lean passes, and the check command of the record prints `accepted`."

### Unit U46: T044
Paths: LeanCategories/Foundation/MonoSubsets/CardInjections.lean
Budget: 1h
Agent: open-standard
- [x] T044 id = "T044"
    order = 45
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T044 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `card_injections`. Role: formalization. Agent: open-standard. Between finite sets with `m` and `n` elements there are `n (n - 1) ⋯ (n - m + 1)` injections. It is part of T003. Full text: [records/units/T044.md](records/units/T044.md)."
    acceptance = "just test-file on CardInjections.lean passes, and the check command of the record prints `accepted`."

### Unit U47: T045
Paths: LeanCategories/Foundation/MonoSubsets/InjectionsTorsor.lean
Budget: 1h
Agent: open-standard
- [x] T045 id = "T045"
    order = 46
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T045 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injections_torsor`. Role: formalization. Agent: open-standard. Two injections from `[k]` have the same image exactly when one permutation of `[k]` takes the first to the second, and that permutation is unique. It is part of T003. Full text: [records/units/T045.md](records/units/T045.md)."
    acceptance = "just test-file on InjectionsTorsor.lean passes, and the check command of the record prints `accepted`."

### Unit U48: T046
Paths: LeanCategories/Foundation/MonoSubsets/InfiniteInjections.lean
Budget: 1h
Agent: open-standard
- [x] T046 id = "T046"
    order = 47
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T046 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `infinite_injections`. Role: formalization. Agent: open-standard. There are infinitely many injections from a set with one element to `ℕ`, so the count needs a finite target. It is part of T003. Full text: [records/units/T046.md](records/units/T046.md)."
    acceptance = "just test-file on InfiniteInjections.lean passes, and the check command of the record prints `accepted`."

### Unit U49: T056
Paths: LeanCategories/Foundation/MonoSubsets/InjectionWords/InjectionWordsNodup.lean
Budget: 1h
Agent: open-standard
- [x] T056 id = "T056"
    order = 48
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T056 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `injectionWords_nodup`. Role: formalization. Agent: open-standard. No word occurs twice. It is part of T003. Full text: [records/units/T056.md](records/units/T056.md)."
    acceptance = "just test-file on InjectionWordsNodup.lean passes, and the check command of the record prints `accepted`."

### Unit U50: T057
Paths: LeanCategories/Foundation/MonoSubsets/InjectionWords/MemInjectionWords.lean
Budget: 1h
Agent: open-standard
- [x] T057 id = "T057"
    order = 49
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T057 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mem_injectionWords`. Role: formalization. Agent: open-standard. The list has exactly the injective words. It is part of T003. Full text: [records/units/T057.md](records/units/T057.md)."
    acceptance = "just test-file on MemInjectionWords.lean passes, and the check command of the record prints `accepted`."

### Unit U51: T058
Paths: LeanCategories/Foundation/MonoSubsets/InjectionWords/LengthInjectionWords.lean
Budget: 1h
Agent: open-standard
- [x] T058 id = "T058"
    order = 50
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T058 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `length_injectionWords`. Role: formalization. Agent: open-standard. The list has `n (n - 1) ⋯ (n - k + 1)` words. It is part of T003. Full text: [records/units/T058.md](records/units/T058.md)."
    acceptance = "just test-file on LengthInjectionWords.lean passes, and the check command of the record prints `accepted`."

### Unit U52: T003
Paths: LeanCategories/Foundation/MonoSubsets.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T003 id = "T003"
    order = 51
    prerequisites = ["T001", "T022", "T023", "T024", "T025", "T026", "T027", "T028", "T029", "T030", "T031", "T032", "T033", "T034", "T035", "T036", "T037", "T038", "T039", "T040", "T041", "T042", "T043", "T044", "T045", "T046", "T056", "T057", "T058"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define subsets of fixed size, partial inverses and the list of injections. Role: formalization. Items: `087.k-subsets`, `087.k-subsets-inclusion`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: an author outside the first development can define constructions with their laws and algorithms. Full text: [records/v1.19.md](records/v1.19.md), section T003."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSubsets.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSubsets.lean` prints a number of at least 10.\n- `just test-commit` exits 0."

## Milestone v1.19: Published category of sets with injective maps
Deliverable: Disjoint union, its failure to be a coproduct in this category, and all twelve catalogue items are proved and registered in a published revision.
Inspect: `lake env lean LeanCategories/Demo/MonoSets.lean` prints the injection, subset, inverse and copairing examples; the route report has no unanswered pair.
Acceptance: just test-push

### Unit U53: T047
Paths: LeanCategories/Foundation/MonoSums/DisjointUnion.lean
Budget: 1h
Agent: open-standard
- [x] T047 id = "T047"
    order = 52
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T047 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `disjointUnion`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSums/DisjointUnion.lean` proves `disjointUnion`, a statement of the section T005 of records/v1.19.md. It is part of T005. Full text: [records/units/T047.md](records/units/T047.md)."
    acceptance = "just test-file on DisjointUnion.lean passes, and the check command of the record prints `accepted`."

### Unit U54: T048
Paths: LeanCategories/Foundation/MonoSums/EmptyIsInitial.lean
Budget: 1h
Agent: open-standard
- [x] T048 id = "T048"
    order = 53
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T048 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `emptyIsInitial`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSums/EmptyIsInitial.lean` proves `emptyIsInitial`, a statement of the section T005 of records/v1.19.md. It is part of T005. Full text: [records/units/T048.md](records/units/T048.md)."
    acceptance = "just test-file on EmptyIsInitial.lean passes, and the check command of the record prints `accepted`."

### Unit U55: T049
Paths: LeanCategories/Foundation/MonoSums/CopairInjectiveIff.lean
Budget: 1h
Agent: open-standard
- [x] T049 id = "T049"
    order = 54
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T049 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `copair_injective_iff`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSums/CopairInjectiveIff.lean` proves `copair_injective_iff`, a statement of the section T005 of records/v1.19.md. It is part of T005. Full text: [records/units/T049.md](records/units/T049.md)."
    acceptance = "just test-file on CopairInjectiveIff.lean passes, and the check command of the record prints `accepted`."

### Unit U56: T050
Paths: LeanCategories/Foundation/MonoSums/DisjointUnionNotCoproduct.lean
Budget: 1h
Agent: open-standard
- [x] T050 id = "T050"
    order = 55
    prerequisites = ["T047"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T050 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `disjointUnion_not_coproduct`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSums/DisjointUnionNotCoproduct.lean` proves `disjointUnion_not_coproduct`, a statement of the section T005 of records/v1.19.md. It is part of T005. Full text: [records/units/T050.md](records/units/T050.md)."
    acceptance = "just test-file on DisjointUnionNotCoproduct.lean passes, and the check command of the record prints `accepted`."

### Unit U57: T051
Paths: LeanCategories/Foundation/MonoSums/AmalgamInjective.lean
Budget: 1h
Agent: open-standard
- [x] T051 id = "T051"
    order = 56
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T051 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `amalgam_injective`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSums/AmalgamInjective.lean` proves `amalgam_injective`, a statement of the section T005 of records/v1.19.md. It is part of T005. Full text: [records/units/T051.md](records/units/T051.md)."
    acceptance = "just test-file on AmalgamInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U58: T052
Paths: LeanCategories/Foundation/MonoSums/AmalgamNotPushout.lean
Budget: 1h
Agent: open-standard
- [x] T052 id = "T052"
    order = 57
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T052 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `amalgam_not_pushout`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/MonoSums/AmalgamNotPushout.lean` proves `amalgam_not_pushout`, a statement of the section T005 of records/v1.19.md. It is part of T005. Full text: [records/units/T052.md](records/units/T052.md)."
    acceptance = "just test-file on AmalgamNotPushout.lean passes, and the check command of the record prints `accepted`."

### Unit U59: T063
Paths: LeanCategories/Foundation/MonoSums/DisjointUnionToSets.lean
Budget: 1h
Agent: open-standard
- [x] T063 id = "T063"
    order = 58
    prerequisites = ["T047"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T063 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `disjointUnionToSets`. Role: formalization. Agent: open-standard. The disjoint union of sets with injective maps goes to the disjoint union of sets, by the identity function at every pair. It is part of T005. Full text: [records/units/T063.md](records/units/T063.md)."
    acceptance = "just test-file on DisjointUnionToSets.lean passes, and the check command of the record prints `accepted`."

### Unit U60: T064
Paths: LeanCategories/Foundation/MonoSums/MonomorphismsIsStableUnderBraiding.lean
Budget: 1h
Agent: open-standard
- [x] T064 id = "T064"
    order = 59
    prerequisites = []
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T064 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `monomorphisms_isStableUnderBraiding`. Role: formalization. Agent: open-standard. Injective maps are stable under the symmetric monoidal structure that finite coproducts give to sets, so sets with injective maps have it too. It is part of T005. Full text: [records/units/T064.md](records/units/T064.md)."
    acceptance = "just test-file on MonomorphismsIsStableUnderBraiding.lean passes, and the check command of the record prints `accepted`."

### Unit U61: T065
Paths: LeanCategories/Foundation/MonoSums/TensorIso.lean
Budget: 1h
Agent: open-standard
- [x] T065 id = "T065"
    order = 60
    prerequisites = ["T047", "T064"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T065 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `tensorIso`. Role: formalization. Agent: open-standard. The monoidal product of sets with injective maps is their disjoint union, by Mathlib's comparison of the chosen coproduct with the sum type. It is part of T005. Full text: [records/units/T065.md](records/units/T065.md)."
    acceptance = "just test-file on TensorIso.lean passes, and the check command of the record prints `accepted`."

### Unit U62: T066
Paths: LeanCategories/Foundation/MonoSums/TensorIsoNaturality.lean
Budget: 1h
Agent: open-standard
- [x] T066 id = "T066"
    order = 61
    prerequisites = ["T047", "T064", "T065"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T066 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `tensorIso_naturality`. Role: formalization. Agent: open-standard. The comparison of the monoidal product with the disjoint union is natural in both sets. It is part of T005. Full text: [records/units/T066.md](records/units/T066.md)."
    acceptance = "just test-file on TensorIsoNaturality.lean passes, and the check command of the record prints `accepted`."

### Unit U63: T067
Paths: LeanCategories/Foundation/MonoSums/UnitIsInitial.lean
Budget: 1h
Agent: open-standard
- [x] T067 id = "T067"
    order = 62
    prerequisites = ["T064"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T067 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `unitIsInitial`. Role: formalization. Agent: open-standard. The unit of the monoidal structure on sets with injective maps is an initial object. It is part of T005. Full text: [records/units/T067.md](records/units/T067.md)."
    acceptance = "just test-file on UnitIsInitial.lean passes, and the check command of the record prints `accepted`."

### Unit U64: T068
Paths: LeanCategories/Foundation/MonoSums/ToSetsMonoidal.lean
Budget: 1h
Agent: open-standard
- [x] T068 id = "T068"
    order = 63
    prerequisites = ["T064"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "the commit that implements T068 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `toSetsMonoidal`. Role: formalization. Agent: open-standard. The inclusion of sets with injective maps into sets is strong monoidal for the disjoint union, and its comparison maps are identities. It is part of T005. Full text: [records/units/T068.md](records/units/T068.md)."
    acceptance = "just test-file on ToSetsMonoidal.lean passes, and the check command of the record prints `accepted`."

### Unit U65: T005
Paths: LeanCategories/Foundation/MonoSums.lean, LeanCategories/All.lean
Budget: 3h
Agent: weaker
- [ ] T005 id = "T005"
    order = 64
    prerequisites = ["T001", "T047", "T048", "T049", "T050", "T051", "T052", "T063", "T064", "T065", "T066", "T067", "T068"]
    requirements = ["FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the disjoint union of injections and prove the coproduct counterexample. Role: formalization. Items: `087.disjoint-union`. Agent: weaker. Proves: an author outside the first development can use a monoidal structure of the library. Full text: [records/v1.19.md](records/v1.19.md), section T005."
    acceptance = "- `just test-file LeanCategories/Foundation/MonoSums.lean` exits 0 without a warning.\n- `grep -c \"^example\" LeanCategories/Foundation/MonoSums.lean` prints a number of at least 2.\n- `just test-commit` exits 0."

### Unit U66: T004
Paths: LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean, LeanCategories/All.lean
Budget: 4h
Agent: weaker
- [ ] T004 id = "T004"
    order = 65
    prerequisites = ["T001", "T003", "T005", "T007"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the category, its functors, constructors and obligations. Role: formalization. Items: `087.injection`, `087.to-sets`, `087.core-inclusion`, `087.disjoint-union`, `087.core-triangle`, `087.cardinality`, `087.cardinality-triangle`, `087.k-subsets`, `087.k-subsets-inclusion`, `087.two-subsets-comparison`, `087.partial-inverse`, `087.count-injections`. Agent: weaker. Proves: a category enters the catalogue by rows alone. Full text: [records/v1.19.md](records/v1.19.md), section T004."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean` exits 0 without a warning.\n- `lake exe cas-catalogue-snapshot | grep -oE '087\\.[a-z-]+' | sort -u | wc -l` prints `9`.\n- `just test-commit` exits 0."

### Unit U67: T006
Paths: LeanCategories/Catalogue/Semantics/Foundation/MonoSets.lean, LeanCategories/Demo/MonoSets.lean, tests/Registry/MonoSets.lean, LeanCategories/All.lean, docs/releases/v1.19.md
Budget: 3h
Agent: weaker
- [ ] T006 id = "T006"
    order = 66
    prerequisites = ["T004"]
    requirements = ["FR-001", "FR-004", "FR-005", "FR-007", "SC-001", "SC-002", "SC-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Answer the routes of the category, test its rows and publish it. Role: formalization. Items: `087.core-triangle`, `087.cardinality-triangle`, `087.two-subsets-comparison`. Agent: weaker. Proves: a published category has no unanswered pair of routes and states its regions. Full text: [records/v1.19.md](records/v1.19.md), section T006."
    acceptance = "- `just test-file tests/Registry/MonoSets.lean` exits 0 without a warning.\n- `lake env lean LeanCategories/Demo/MonoSets.lean` prints the text of item 4.\n- `lake exe cas-catalogue-routes --category cat.mono_sets` prints `routes from cat.mono_sets` first and `result: 0 unanswered, 0 coherence equations open` last; the same last line for `--all`.\n- `python3 scripts/check_statement.py --catalogue specs/012-category-interfaces/items` prints `statements: <n> rows, 0 findings`.\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-B.snapshot.json .tmp-new.json` prints a line that starts with `additive:` and exits 0.\n- `just test-push` exits 0."

<!-- itree-task-document:v1:end -->
