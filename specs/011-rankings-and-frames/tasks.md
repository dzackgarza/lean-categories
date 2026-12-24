# Tasks for [rankings, product traversal and frames](https://github.com/dzackgarza/lean-categories/issues/275)

The tasks below are the authority for the work of this feature. The first list was rendered from the records in [records/](records/), which hold the full text of each task. Boxes and evidence are changed by the workflow only; ids are never reused. The [roadmap](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/roadmap.md) lists the milestones of all versions, and [plan/milestones.tsv](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/plan/milestones.tsv) has one row for each milestone with its title, its features and its task counts. The repository is pushed after the last task of each `## Milestone` section, when `just test-push` has passed, and at no other point.

<!-- itree-task-document:v1:start -->
## Milestone v1.6: Rankings and the one product traversal
Deliverable: A computable traversal of every finite power of an enumerated set, with proved closed formulas for the position of a tuple and the tuple at a position, registered in the category of enumerated sets.
Inspect: `lake env lean LeanCategories/Demo/Rankings.lean` prints the first eight positions of ℤ, ℤ² and {0, 1, 2}², the position 204 of `(7, -3)` in ℤ², and that `{0, 1, 2}²` has no position 9.
Acceptance: just test-push

### Unit 1: T046

Paths: `LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatDecidableRealized.lean`
Budget: 1h

- [ ] T046 id = "T046"
    order = 0
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T046 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EnumeratedSetCat.decidableRealized`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatDecidableRealized.lean` proves `EnumeratedSetCat.decidableRealized`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T046.md](records/units/T046.md)."
    acceptance = "just test-file on EnumeratedSetCatDecidableRealized.lean passes, and the check command of the record prints `accepted`."

### Unit 2: T047

Paths: `LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatRealizedEncode.lean`
Budget: 1h

- [ ] T047 id = "T047"
    order = 1
    prerequisites = ["T046"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T047 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EnumeratedSetCat.realized_encode`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatRealizedEncode.lean` proves `EnumeratedSetCat.realized_encode`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T047.md](records/units/T047.md)."
    acceptance = "just test-file on EnumeratedSetCatRealizedEncode.lean passes, and the check command of the record prints `accepted`."

### Unit 3: T048

Paths: `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂OfLt.lean`
Budget: 1h

- [ ] T048 id = "T048"
    order = 2
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T048 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankingData.toEncodableFin_decode₂_of_lt`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂OfLt.lean` proves `RankingData.toEncodableFin_decode₂_of_lt`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T048.md](records/units/T048.md)."
    acceptance = "just test-file on RankingDataToEncodableFinDecode₂OfLt.lean passes, and the check command of the record prints `accepted`."

### Unit 4: T049

Paths: `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂IsSomeIff.lean`
Budget: 1h

- [ ] T049 id = "T049"
    order = 3
    prerequisites = ["T048"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T049 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankingData.toEncodableFin_decode₂_isSome_iff`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂IsSomeIff.lean` proves `RankingData.toEncodableFin_decode₂_isSome_iff`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T049.md](records/units/T049.md)."
    acceptance = "just test-file on RankingDataToEncodableFinDecode₂IsSomeIff.lean passes, and the check command of the record prints `accepted`."

### Unit 5: T050

Paths: `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableNatDecode₂.lean`
Budget: 1h

- [ ] T050 id = "T050"
    order = 4
    prerequisites = ["T048", "T049"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T050 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankingData.toEncodableNat_decode₂`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableNatDecode₂.lean` proves `RankingData.toEncodableNat_decode₂`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T050.md](records/units/T050.md)."
    acceptance = "just test-file on RankingDataToEncodableNatDecode₂.lean passes, and the check command of the record prints `accepted`."

### Unit 6: T001
Paths: LeanCategories/Foundation/Sets.lean, LeanCategories/Foundation/RankingDataTests.lean, LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean, `LeanCategories/Foundation/ExactDecoding.lean`, `LeanCategories/All.lean`
Budget: 3h
- [ ] T001 id = "T001"
    order = 5
    prerequisites = ["dzackgarza/lean-categories#264:T011", "T046", "T047", "T048", "T049", "T050"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define realized positions by the exact partial inverse of the encoding. Role: formalization. Items: `046.realized-positions`, `046.nth`, `046.rank`, `046.from-encoding`. Agent: frontier. Proves: the element at a position and the position of an element are inverse to each other on every enumerated object. Full text: [records/v1.6.md](records/v1.6.md), section T001."
    acceptance = "- `just test-file LeanCategories/Foundation/Sets.lean` exits 0.\n- `just test-file LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean` exits 0.\n- `grep -n 'decode X.carrier\\|decode_isSome' LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean` prints nothing.\n- `lake build LeanCategories` exits 0: every use of `realizedPositions` in the library compiles with the new definition."

### Unit 7: T027

Paths: `LeanCategories/Foundation/RankedSet/RankedSetRealizedIndexOf.lean`
Budget: 1h

- [ ] T027 id = "T027"
    order = 6
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T027 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.realized_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetRealizedIndexOf.lean` proves `RankedSet.realized_indexOf`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T027.md](records/units/T027.md)."
    acceptance = "just test-file on RankedSetRealizedIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit 8: T028

Paths: `LeanCategories/Foundation/RankedSet/RankedSetIndexOfNth.lean`
Budget: 1h

- [x] T028 id = "T028"
    order = 7
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T028 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_nth`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetIndexOfNth.lean` proves `RankedSet.indexOf_nth`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T028.md](records/units/T028.md)."
    acceptance = "just test-file on RankedSetIndexOfNth.lean passes, and the check command of the record prints `accepted`."

### Unit 9: T029

Paths: `LeanCategories/Foundation/RankedSet/RankedSetNthIndexOf.lean`
Budget: 1h

- [ ] T029 id = "T029"
    order = 8
    prerequisites = ["T027"]
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T029 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.nth_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetNthIndexOf.lean` proves `RankedSet.nth_indexOf`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T029.md](records/units/T029.md)."
    acceptance = "just test-file on RankedSetNthIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit 10: T030

Paths: `LeanCategories/Foundation/RankedSet/RankedSetNthInjective.lean`
Budget: 1h

- [ ] T030 id = "T030"
    order = 9
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T030 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.nth_injective`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetNthInjective.lean` proves `RankedSet.nth_injective`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T030.md](records/units/T030.md)."
    acceptance = "just test-file on RankedSetNthInjective.lean passes, and the check command of the record prints `accepted`."

### Unit 11: T031

Paths: `LeanCategories/Foundation/RankedSet/RankedSetIndexOfInjective.lean`
Budget: 1h

- [ ] T031 id = "T031"
    order = 10
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T031 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_injective`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetIndexOfInjective.lean` proves `RankedSet.indexOf_injective`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T031.md](records/units/T031.md)."
    acceptance = "just test-file on RankedSetIndexOfInjective.lean passes, and the check command of the record prints `accepted`."

### Unit 12: T032

Paths: `LeanCategories/Foundation/RankedSet/RankedSetNthVal.lean`
Budget: 1h

- [ ] T032 id = "T032"
    order = 11
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T032 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.nth_val`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetNthVal.lean` proves `RankedSet.nth_val`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T032.md](records/units/T032.md)."
    acceptance = "just test-file on RankedSetNthVal.lean passes, and the check command of the record prints `accepted`."

### Unit 13: T033

Paths: `LeanCategories/Foundation/RankedSet/RankedSetMapNth.lean`
Budget: 1h

- [ ] T033 id = "T033"
    order = 12
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T033 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.map_nth`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetMapNth.lean` proves `RankedSet.map_nth`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T033.md](records/units/T033.md)."
    acceptance = "just test-file on RankedSetMapNth.lean passes, and the check command of the record prints `accepted`."

### Unit 14: T034

Paths: `LeanCategories/Foundation/RankedSet/InstFullRankedSetEnumeratedSetCatEnumeratedFunctor.lean`
Budget: 1h

- [ ] T034 id = "T034"
    order = 13
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T034 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : RankedSet.enumeratedFunctor.Full`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/InstFullRankedSetEnumeratedSetCatEnumeratedFunctor.lean` proves `instance : RankedSet.enumeratedFunctor.Full`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T034.md](records/units/T034.md)."
    acceptance = "just test-file on InstFullRankedSetEnumeratedSetCatEnumeratedFunctor.lean passes, and the check command of the record prints `accepted`."

### Unit 15: T035

Paths: `LeanCategories/Foundation/RankedSet/InstFaithfulRankedSetEnumeratedSetCatEnumeratedFunctor.lean`
Budget: 1h

- [ ] T035 id = "T035"
    order = 14
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : RankedSet.enumeratedFunctor.Faithful`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/InstFaithfulRankedSetEnumeratedSetCatEnumeratedFunctor.lean` proves `instance : RankedSet.enumeratedFunctor.Faithful`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T035.md](records/units/T035.md)."
    acceptance = "just test-file on InstFaithfulRankedSetEnumeratedSetCatEnumeratedFunctor.lean passes, and the check command of the record prints `accepted`."

### Unit 16: T036

Paths: `LeanCategories/Foundation/RankedSet/RankedSetToEnumeratedCarrier.lean`
Budget: 1h

- [ ] T036 id = "T036"
    order = 15
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T036 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.toEnumerated_carrier`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetToEnumeratedCarrier.lean` proves `RankedSet.toEnumerated_carrier`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T036.md](records/units/T036.md)."
    acceptance = "just test-file on RankedSetToEnumeratedCarrier.lean passes, and the check command of the record prints `accepted`."

### Unit 17: T037

Paths: `LeanCategories/Foundation/RankedSet/RankedSetRealizedIff.lean`
Budget: 1h

- [ ] T037 id = "T037"
    order = 16
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.realized_iff`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetRealizedIff.lean` proves `RankedSet.realized_iff`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T037.md](records/units/T037.md)."
    acceptance = "just test-file on RankedSetRealizedIff.lean passes, and the check command of the record prints `accepted`."

### Unit 18: T038

Paths: `LeanCategories/Foundation/RankedSet/RankedSetIndexOfEqIndexMap.lean`
Budget: 1h

- [ ] T038 id = "T038"
    order = 17
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T038 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_eq_indexMap`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetIndexOfEqIndexMap.lean` proves `RankedSet.indexOf_eq_indexMap`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T038.md](records/units/T038.md)."
    acceptance = "just test-file on RankedSetIndexOfEqIndexMap.lean passes, and the check command of the record prints `accepted`."

### Unit 19: T039

Paths: `LeanCategories/Foundation/RankedSet/RankedFinStdIndexOf.lean`
Budget: 1h

- [ ] T039 id = "T039"
    order = 18
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T039 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedFinStd_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedFinStdIndexOf.lean` proves `rankedFinStd_indexOf`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T039.md](records/units/T039.md)."
    acceptance = "just test-file on RankedFinStdIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit 20: T040

Paths: `LeanCategories/Foundation/RankedSet/RankedFinStdRealized.lean`
Budget: 1h

- [ ] T040 id = "T040"
    order = 19
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T040 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedFinStd_realized`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedFinStdRealized.lean` proves `rankedFinStd_realized`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T040.md](records/units/T040.md)."
    acceptance = "just test-file on RankedFinStdRealized.lean passes, and the check command of the record prints `accepted`."

### Unit 21: T041

Paths: `LeanCategories/Foundation/RankedSet/IntRankingOfNat.lean`
Budget: 1h

- [ ] T041 id = "T041"
    order = 20
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T041 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `intRanking_ofNat`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/IntRankingOfNat.lean` proves `intRanking_ofNat`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T041.md](records/units/T041.md)."
    acceptance = "just test-file on IntRankingOfNat.lean passes, and the check command of the record prints `accepted`."

### Unit 22: T042

Paths: `LeanCategories/Foundation/RankedSet/IntRankingNegSucc.lean`
Budget: 1h

- [ ] T042 id = "T042"
    order = 21
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T042 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `intRanking_negSucc`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/IntRankingNegSucc.lean` proves `intRanking_negSucc`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T042.md](records/units/T042.md)."
    acceptance = "just test-file on IntRankingNegSucc.lean passes, and the check command of the record prints `accepted`."

### Unit 23: T043

Paths: `LeanCategories/Foundation/RankedSet/IntRankingEqDenumerable.lean`
Budget: 1h

- [ ] T043 id = "T043"
    order = 22
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T043 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `intRanking_eq_denumerable`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/IntRankingEqDenumerable.lean` proves `intRanking_eq_denumerable`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T043.md](records/units/T043.md)."
    acceptance = "just test-file on IntRankingEqDenumerable.lean passes, and the check command of the record prints `accepted`."

### Unit 24: T044

Paths: `LeanCategories/Foundation/RankedSet/RankedSetCardEq.lean`
Budget: 1h

- [ ] T044 id = "T044"
    order = 23
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T044 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.card_eq`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetCardEq.lean` proves `RankedSet.card_eq`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T044.md](records/units/T044.md)."
    acceptance = "just test-file on RankedSetCardEq.lean passes, and the check command of the record prints `accepted`."

### Unit 25: T045

Paths: `LeanCategories/Foundation/RankedSet/RankedSetInfinite.lean`
Budget: 1h

- [ ] T045 id = "T045"
    order = 24
    prerequisites = ["T044"]
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T045 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.infinite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetInfinite.lean` proves `RankedSet.infinite`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T045.md](records/units/T045.md)."
    acceptance = "just test-file on RankedSetInfinite.lean passes, and the check command of the record prints `accepted`."

### Unit 26: T002
Paths: LeanCategories/Foundation/RankedSet.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T002 id = "T002"
    order = 25
    prerequisites = ["T001", "T027", "T028", "T029", "T030", "T031", "T032", "T033", "T034", "T035", "T036", "T037", "T038", "T039", "T040", "T041", "T042", "T043", "T044", "T045"]
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define ranked sets, the standard finite one and the ranked integers. Role: formalization. Items: `046.enumeration`, `046.nth`, `046.rank`, `046.integers-traversal`, `046.initial-segment`, `046.cardinality`. Agent: frontier. Proves: an enumeration is data, given by a bijection with an initial segment of the natural numbers. Full text: [records/v1.6.md](records/v1.6.md), section T002."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedSet.lean` exits 0.\n- `printf '%s\\n' 'import LeanCategories.Foundation.RankedSet' 'open LeanCategories.Foundation' '#eval (rankedIntegers.nth 3 trivial : ℤ)' '#eval rankedIntegers.indexOf (-41)' | lake env lean --stdin` prints `-2` and `81`."

### Unit 27: T051

Paths: `LeanCategories/Foundation/Tuples/TuplesExt.lean`
Budget: 1h

- [ ] T051 id = "T051"
    order = 26
    prerequisites = []
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that implements T051 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `tuples_ext`. Role: formalization. Agent: open-standard. Two tuples with equal components are equal. It is part of T003. Full text: [records/units/T051.md](records/units/T051.md)."
    acceptance = "just test-file on TuplesExt.lean passes, and the check command of the record prints `accepted`."

### Unit 28: T052

Paths: `LeanCategories/Foundation/Tuples/TupleComponentMap.lean`
Budget: 1h

- [ ] T052 id = "T052"
    order = 27
    prerequisites = ["T051"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that implements T052 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `tupleComponent_map`. Role: formalization. Agent: open-standard. Applying a function in every component and then reading one component is reading the component and then applying the function. It is part of T003. Full text: [records/units/T052.md](records/units/T052.md)."
    acceptance = "just test-file on TupleComponentMap.lean passes, and the check command of the record prints `accepted`."

### Unit 29: T003
Paths: LeanCategories/Foundation/Tuples.lean, LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/All.lean
Budget: 2h
- [ ] T003 id = "T003"
    order = 28
    prerequisites = ["T002", "T051", "T052"]
    requirements = ["FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Identify tuples with the registered finite powers of a set. Role: formalization. Items: `001.map`. Agent: weaker. Proves: a tuple is an element of a set and carries no order. Full text: [records/v1.6.md](records/v1.6.md), section T003."
    acceptance = "- `just test-file LeanCategories/Foundation/Tuples.lean` and `just test-file LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean` exit 0.\n- `grep -c '\"Tuples\"' LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean` prints `1`.\n- `lake exe cas-catalogue-snapshot | grep -c '\"obj.sets.vectors\"'` prints `1`."

### Unit 30: T053

Paths: `LeanCategories/Foundation/RankedPower/MixedRadixVal.lean`
Budget: 1h

- [ ] T053 id = "T053"
    order = 29
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T053 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mixedRadix_val`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/MixedRadixVal.lean` proves `mixedRadix_val`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T053.md](records/units/T053.md)."
    acceptance = "just test-file on MixedRadixVal.lean passes, and the check command of the record prints `accepted`."

### Unit 31: T054

Paths: `LeanCategories/Foundation/RankedPower/MixedRadixSymmVal.lean`
Budget: 1h

- [ ] T054 id = "T054"
    order = 30
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T054 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mixedRadix_symm_val`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/MixedRadixSymmVal.lean` proves `mixedRadix_symm_val`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T054.md](records/units/T054.md)."
    acceptance = "just test-file on MixedRadixSymmVal.lean passes, and the check command of the record prints `accepted`."

### Unit 32: T055

Paths: `LeanCategories/Foundation/RankedPower/LengthAntidiagonalTuple.lean`
Budget: 1h

- [ ] T055 id = "T055"
    order = 31
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T055 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `length_antidiagonalTuple`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/LengthAntidiagonalTuple.lean` proves `length_antidiagonalTuple`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T055.md](records/units/T055.md)."
    acceptance = "just test-file on LengthAntidiagonalTuple.lean passes, and the check command of the record prints `accepted`."

### Unit 33: T056

Paths: `LeanCategories/Foundation/RankedPower/DiagonalOffsetSucc.lean`
Budget: 1h

- [ ] T056 id = "T056"
    order = 32
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T056 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalOffset_succ`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/DiagonalOffsetSucc.lean` proves `diagonalOffset_succ`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T056.md](records/units/T056.md)."
    acceptance = "just test-file on DiagonalOffsetSucc.lean passes, and the check command of the record prints `accepted`."

### Unit 34: T057

Paths: `LeanCategories/Foundation/RankedPower/DiagonalTotalSpec.lean`
Budget: 1h

- [ ] T057 id = "T057"
    order = 33
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T057 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalTotal_spec`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/DiagonalTotalSpec.lean` proves `diagonalTotal_spec`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T057.md](records/units/T057.md)."
    acceptance = "just test-file on DiagonalTotalSpec.lean passes, and the check command of the record prints `accepted`."

### Unit 35: T004
Paths: LeanCategories/Foundation/RankedPower.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T004 id = "T004"
    order = 34
    prerequisites = ["T003", "T053", "T054", "T055", "T056", "T057"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove the mixed-radix bijection and count tuples by their sum. Role: formalization. Items: `046.product-traversal`. Agent: frontier. Proves: the positions in a finite power and the number of tuples below a given sum have closed formulas. Full text: [records/v1.6.md](records/v1.6.md), section T004."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedPower.lean` exits 0.\n- `grep -c 'NeZero n' LeanCategories/Foundation/RankedPower.lean` prints a number that is at least 3."

### Unit 36: T058

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRank.lean`
Budget: 1h

- [ ] T058 id = "T058"
    order = 35
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T058 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRank.lean` proves `diagonalRank`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T058.md](records/units/T058.md)."
    acceptance = "just test-file on DiagonalRank.lean passes, and the check command of the record prints `accepted`."

### Unit 37: T059

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankApply.lean`
Budget: 1h

- [ ] T059 id = "T059"
    order = 36
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T059 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_apply`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankApply.lean` proves `diagonalRank_apply`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T059.md](records/units/T059.md)."
    acceptance = "just test-file on DiagonalRankApply.lean passes, and the check command of the record prints `accepted`."

### Unit 38: T060

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankSymmApply.lean`
Budget: 1h

- [ ] T060 id = "T060"
    order = 37
    prerequisites = ["T058", "T059"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T060 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_symm_apply`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankSymmApply.lean` proves `diagonalRank_symm_apply`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T060.md](records/units/T060.md)."
    acceptance = "just test-file on DiagonalRankSymmApply.lean passes, and the check command of the record prints `accepted`."

### Unit 39: T061

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankTwo.lean`
Budget: 1h

- [ ] T061 id = "T061"
    order = 38
    prerequisites = ["T058", "T059", "T060"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T061 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_two`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankTwo.lean` proves `diagonalRank_two`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T061.md](records/units/T061.md)."
    acceptance = "just test-file on DiagonalRankTwo.lean passes, and the check command of the record prints `accepted`."

### Unit 40: T062

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerCarrier.lean`
Budget: 1h

- [ ] T062 id = "T062"
    order = 39
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T062 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_carrier`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerCarrier.lean` proves `RankedSet.power_carrier`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T062.md](records/units/T062.md)."
    acceptance = "just test-file on RankedSetPowerCarrier.lean passes, and the check command of the record prints `accepted`."

### Unit 41: T063

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerShape.lean`
Budget: 1h

- [ ] T063 id = "T063"
    order = 40
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T063 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_shape`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerShape.lean` proves `RankedSet.power_shape`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T063.md](records/units/T063.md)."
    acceptance = "just test-file on RankedSetPowerShape.lean passes, and the check command of the record prints `accepted`."

### Unit 42: T064

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedZero.lean`
Budget: 1h

- [ ] T064 id = "T064"
    order = 41
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T064 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_realized_zero`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedZero.lean` proves `RankedSet.power_realized_zero`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T064.md](records/units/T064.md)."
    acceptance = "just test-file on RankedSetPowerRealizedZero.lean passes, and the check command of the record prints `accepted`."

### Unit 43: T065

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedFinite.lean`
Budget: 1h

- [ ] T065 id = "T065"
    order = 42
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T065 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_realized_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedFinite.lean` proves `RankedSet.power_realized_finite`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T065.md](records/units/T065.md)."
    acceptance = "just test-file on RankedSetPowerRealizedFinite.lean passes, and the check command of the record prints `accepted`."

### Unit 44: T066

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedOmega.lean`
Budget: 1h

- [ ] T066 id = "T066"
    order = 43
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T066 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_realized_omega`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedOmega.lean` proves `RankedSet.power_realized_omega`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T066.md](records/units/T066.md)."
    acceptance = "just test-file on RankedSetPowerRealizedOmega.lean passes, and the check command of the record prints `accepted`."

### Unit 45: T067

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerZeroIndexOf.lean`
Budget: 1h

- [ ] T067 id = "T067"
    order = 44
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T067 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_zero_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerZeroIndexOf.lean` proves `RankedSet.power_zero_indexOf`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T067.md](records/units/T067.md)."
    acceptance = "just test-file on RankedSetPowerZeroIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit 46: T068

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerOneIndexOf.lean`
Budget: 1h

- [ ] T068 id = "T068"
    order = 45
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T068 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_one_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerOneIndexOf.lean` proves `RankedSet.power_one_indexOf`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T068.md](records/units/T068.md)."
    acceptance = "just test-file on RankedSetPowerOneIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit 47: T069

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfFinite.lean`
Budget: 1h

- [ ] T069 id = "T069"
    order = 46
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T069 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_indexOf_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfFinite.lean` proves `RankedSet.power_indexOf_finite`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T069.md](records/units/T069.md)."
    acceptance = "just test-file on RankedSetPowerIndexOfFinite.lean passes, and the check command of the record prints `accepted`."

### Unit 48: T070

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfOmega.lean`
Budget: 1h

- [ ] T070 id = "T070"
    order = 47
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T070 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_indexOf_omega`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfOmega.lean` proves `RankedSet.power_indexOf_omega`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T070.md](records/units/T070.md)."
    acceptance = "just test-file on RankedSetPowerIndexOfOmega.lean passes, and the check command of the record prints `accepted`."

### Unit 49: T071

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthFinite.lean`
Budget: 1h

- [ ] T071 id = "T071"
    order = 48
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T071 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_power_nth_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthFinite.lean` proves `RankedSet.indexOf_power_nth_finite`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T071.md](records/units/T071.md)."
    acceptance = "just test-file on RankedSetIndexOfPowerNthFinite.lean passes, and the check command of the record prints `accepted`."

### Unit 50: T072

Paths: `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthOmega.lean`
Budget: 1h

- [ ] T072 id = "T072"
    order = 49
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T072 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_power_nth_omega`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthOmega.lean` proves `RankedSet.indexOf_power_nth_omega`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T072.md](records/units/T072.md)."
    acceptance = "just test-file on RankedSetIndexOfPowerNthOmega.lean passes, and the check command of the record prints `accepted`."

### Unit 51: T005
Paths: LeanCategories/Foundation/RankedPower.lean
Budget: 4h
- [ ] T005 id = "T005"
    order = 50
    prerequisites = ["T004", "T058", "T059", "T060", "T061", "T062", "T063", "T064", "T065", "T066", "T067", "T068", "T069", "T070", "T071", "T072"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the power of a ranked set and prove its position formulas. Role: formalization. Items: `046.product-traversal`, `046.initial-segment`, `046.cardinality`. Agent: frontier. Proves: the traversal of a power is one definition, expressed by the two operations of the factor. Full text: [records/v1.6.md](records/v1.6.md), section T005."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedPower.lean` exits 0.\n- `printf '%s\\n' 'import LeanCategories.Foundation.RankedPower' 'open LeanCategories.Foundation' '#eval ((rankedIntegers.power 2).nth 4 (by decide) : Fin 2 → ℤ)' '#eval (rankedIntegers.power 2).indexOf ![7, -3]' | lake env lean --stdin` prints `![-1, -1]` and `204`."

### Unit 52: T073

Paths: `LeanCategories/Foundation/RankedTransport/RankedSetTransportRealized.lean`
Budget: 1h

- [ ] T073 id = "T073"
    order = 51
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T073 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_realized`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportRealized.lean` proves `RankedSet.transport_realized`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T073.md](records/units/T073.md)."
    acceptance = "just test-file on RankedSetTransportRealized.lean passes, and the check command of the record prints `accepted`."

### Unit 53: T074

Paths: `LeanCategories/Foundation/RankedTransport/RankedSetTransportIndexOf.lean`
Budget: 1h

- [ ] T074 id = "T074"
    order = 52
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T074 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportIndexOf.lean` proves `RankedSet.transport_indexOf`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T074.md](records/units/T074.md)."
    acceptance = "just test-file on RankedSetTransportIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit 54: T075

Paths: `LeanCategories/Foundation/RankedTransport/RankedSetTransportNth.lean`
Budget: 1h

- [ ] T075 id = "T075"
    order = 53
    prerequisites = ["T073"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T075 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_nth`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportNth.lean` proves `RankedSet.transport_nth`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T075.md](records/units/T075.md)."
    acceptance = "just test-file on RankedSetTransportNth.lean passes, and the check command of the record prints `accepted`."

### Unit 55: T076

Paths: `LeanCategories/Foundation/RankedTransport/RankedSetTransportRefl.lean`
Budget: 1h

- [ ] T076 id = "T076"
    order = 54
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T076 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_refl`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportRefl.lean` proves `RankedSet.transport_refl`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T076.md](records/units/T076.md)."
    acceptance = "just test-file on RankedSetTransportRefl.lean passes, and the check command of the record prints `accepted`."

### Unit 56: T077

Paths: `LeanCategories/Foundation/RankedTransport/RankedSetTransportTrans.lean`
Budget: 1h

- [ ] T077 id = "T077"
    order = 55
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T077 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_trans`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportTrans.lean` proves `RankedSet.transport_trans`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T077.md](records/units/T077.md)."
    acceptance = "just test-file on RankedSetTransportTrans.lean passes, and the check command of the record prints `accepted`."

### Unit 57: T078

Paths: `LeanCategories/Foundation/RankedTransport/RankedSetPowerTransport.lean`
Budget: 1h

- [ ] T078 id = "T078"
    order = 56
    prerequisites = ["T058"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T078 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_transport`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetPowerTransport.lean` proves `RankedSet.power_transport`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T078.md](records/units/T078.md)."
    acceptance = "just test-file on RankedSetPowerTransport.lean passes, and the check command of the record prints `accepted`."

### Unit 58: T079

Paths: `LeanCategories/Foundation/RankedTransport/PowerIndexOfCastLE.lean`
Budget: 1h

- [ ] T079 id = "T079"
    order = 57
    prerequisites = ["T058"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T079 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `power_indexOf_castLE`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/PowerIndexOfCastLE.lean` proves `power_indexOf_castLE`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T079.md](records/units/T079.md)."
    acceptance = "just test-file on PowerIndexOfCastLE.lean passes, and the check command of the record prints `accepted`."

### Unit 59: T080

Paths: `LeanCategories/Foundation/RankedTransport/DiagonalRankNotAssociative.lean`
Budget: 1h

- [ ] T080 id = "T080"
    order = 58
    prerequisites = ["T058"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T080 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_not_associative`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/DiagonalRankNotAssociative.lean` proves `diagonalRank_not_associative`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T080.md](records/units/T080.md)."
    acceptance = "just test-file on DiagonalRankNotAssociative.lean passes, and the check command of the record prints `accepted`."

### Unit 60: T081

Paths: `LeanCategories/Foundation/RankedTransport/MixedRadixAppend.lean`
Budget: 1h

- [ ] T081 id = "T081"
    order = 59
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T081 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mixedRadix_append`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/MixedRadixAppend.lean` proves `mixedRadix_append`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T081.md](records/units/T081.md)."
    acceptance = "just test-file on MixedRadixAppend.lean passes, and the check command of the record prints `accepted`."

### Unit 61: T006
Paths: LeanCategories/Foundation/RankedSet.lean, LeanCategories/Foundation/RankedPower.lean
Budget: 2h
- [ ] T006 id = "T006"
    order = 60
    prerequisites = ["T005", "T073", "T074", "T075", "T076", "T077", "T078", "T079", "T080", "T081"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Transport a ranking along a bijection and test functoriality. Role: formalization. Items: `046.transport`, `046.change-of-enumeration`, `046.product-traversal`. Agent: weaker. Proves: a set in bijection with an enumerated set is enumerated without a new traversal. Full text: [records/v1.6.md](records/v1.6.md), section T006."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedSet.lean` and `just test-file LeanCategories/Foundation/RankedPower.lean` exit 0.\n- `grep -cE 'theorem (transport_(realized|indexOf|nth|refl|trans)|power_indexOf_castLE|diagonalRank_not_associative|mixedRadix_append|RankedSet.power_transport|power_transport)' LeanCategories/Foundation/RankedSet.lean LeanCategories/Foundation/RankedPower.lean` prints counts with the sum 9."

### Unit 62: T082

Paths: `LeanCategories/Foundation/EnumerationChoice/EnumeratedToCountableCompIncl.lean`
Budget: 1h

- [ ] T082 id = "T082"
    order = 61
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T082 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `enumeratedToCountable_comp_incl`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/EnumeratedToCountableCompIncl.lean` proves `enumeratedToCountable_comp_incl`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T082.md](records/units/T082.md)."
    acceptance = "just test-file on EnumeratedToCountableCompIncl.lean passes, and the check command of the record prints `accepted`."

### Unit 63: T083

Paths: `LeanCategories/Foundation/EnumerationChoice/CountableToEnumeratedComp.lean`
Budget: 1h

- [ ] T083 id = "T083"
    order = 62
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T083 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `countableToEnumerated_comp`. Role: formalization. Agent: open-standard. Choosing an encoding and then forgetting it is the identity. It is part of T007. Full text: [records/units/T083.md](records/units/T083.md)."
    acceptance = "just test-file on CountableToEnumeratedComp.lean passes, and the check command of the record prints `accepted`."

### Unit 64: T084

Paths: `LeanCategories/Foundation/EnumerationChoice/EnumeratedToCountableCompIsoApply.lean`
Budget: 1h

- [ ] T084 id = "T084"
    order = 63
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T084 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `enumeratedToCountableCompIso_apply`. Role: formalization. Agent: open-standard. Each component of the isomorphism is the identity function. It is part of T007. Full text: [records/units/T084.md](records/units/T084.md)."
    acceptance = "just test-file on EnumeratedToCountableCompIsoApply.lean passes, and the check command of the record prints `accepted`."

### Unit 65: T085

Paths: `LeanCategories/Foundation/EnumerationChoice/RankedSetEnumeratedFunctorEssSurj.lean`
Budget: 1h

- [ ] T085 id = "T085"
    order = 64
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T085 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.enumeratedFunctor_essSurj`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/RankedSetEnumeratedFunctorEssSurj.lean` proves `RankedSet.enumeratedFunctor_essSurj`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T085.md](records/units/T085.md)."
    acceptance = "just test-file on RankedSetEnumeratedFunctorEssSurj.lean passes, and the check command of the record prints `accepted`."

### Unit 66: T086

Paths: `LeanCategories/Foundation/EnumerationChoice/DescendsOfEncodingIndependent.lean`
Budget: 1h

- [ ] T086 id = "T086"
    order = 65
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T086 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `descends_of_encoding_independent`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/DescendsOfEncodingIndependent.lean` proves `descends_of_encoding_independent`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T086.md](records/units/T086.md)."
    acceptance = "just test-file on DescendsOfEncodingIndependent.lean passes, and the check command of the record prints `accepted`."

### Unit 67: T087

Paths: `LeanCategories/Foundation/EnumerationChoice/NatCardEncodingIndependent.lean`
Budget: 1h

- [ ] T087 id = "T087"
    order = 66
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T087 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `nat_card_encoding_independent`. Role: formalization. Agent: open-standard. The number of elements does not depend on the encoding. It is part of T007. Full text: [records/units/T087.md](records/units/T087.md)."
    acceptance = "just test-file on NatCardEncodingIndependent.lean passes, and the check command of the record prints `accepted`."

### Unit 68: T088

Paths: `LeanCategories/Foundation/EnumerationChoice/NthNotEncodingIndependent.lean`
Budget: 1h

- [ ] T088 id = "T088"
    order = 67
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T088 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `nth_not_encoding_independent`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/NthNotEncodingIndependent.lean` proves `nth_not_encoding_independent`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T088.md](records/units/T088.md)."
    acceptance = "just test-file on NthNotEncodingIndependent.lean passes, and the check command of the record prints `accepted`."

### Unit 69: T089

Paths: `LeanCategories/Foundation/EnumerationChoice/NthNotNatural.lean`
Budget: 1h

- [ ] T089 id = "T089"
    order = 68
    prerequisites = ["T088"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T089 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `nth_not_natural`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/NthNotNatural.lean` proves `nth_not_natural`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T089.md](records/units/T089.md)."
    acceptance = "just test-file on NthNotNatural.lean passes, and the check command of the record prints `accepted`."

### Unit 70: T007
Paths: LeanCategories/Foundation/EnumerationChoice.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T007 id = "T007"
    order = 69
    prerequisites = ["T006", "T082", "T083", "T084", "T085", "T086", "T087", "T088", "T089"]
    requirements = ["FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Separate the existence of an enumeration from a chosen one. Role: formalization. Items: `045.countable`, `045.choose-enumeration`, `046.forget-to-countable`, `046.forget-to-sets`, `046.forget-triangle`, `046.cardinality`. Agent: frontier. Proves: a countable set has no selected element at a position, and what is independent of the enumeration descends. Full text: [records/v1.6.md](records/v1.6.md), section T007."
    acceptance = "- `just test-file LeanCategories/Foundation/EnumerationChoice.lean` exits 0.\n- `grep -c 'noncomputable def countableToEnumerated' LeanCategories/Foundation/EnumerationChoice.lean` prints `1`."

### Unit 71: T008
Paths: LeanCategories/Demo/Rankings.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean, LeanCategories/Catalogue/Semantics/Foundation/Expressions.lean, LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean, LeanCategories/Catalogue.lean, LeanCategories/All.lean, FOUNDATIONS.md
Budget: 3h
- [ ] T008 id = "T008"
    order = 70
    prerequisites = ["T007"]
    requirements = ["FR-001", "FR-004", "FR-005", "FR-013"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the ranked objects and publish the laws of rankings. Role: formalization. Items: `046.enumeration`, `046.nth`, `046.rank`, `046.integers-traversal`, `046.product-traversal`, `046.transport`, `046.realized-positions`, `045.choose-enumeration`. Agent: frontier. Proves: a program finds the traversal under one owner and needs two operations for all powers. Full text: [records/v1.6.md](records/v1.6.md), section T008."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean` and `just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` exit 0.\n- `lake exe cas-catalogue-snapshot | grep -oE 'obj\\.enumerated_sets\\.ranked_(ordinal|integers|power|transport)' | sort -u` prints four lines.\n- `lake exe cas-catalogue-snapshot | grep -oE '\"name\": ?\"(EnumeratedMap|EnumeratedToCountable|CountableToSets|EnumeratedToSets)\"' | sort -u | wc -l` prints `4`.\n- `lake env lean LeanCategories/Demo/Rankings.lean` prints the text of item 9.\n- `just test-projection` exits 0.\n- `just test-push` exits 0."

## Milestone v1.8: Framed modules and the comparisons between forgetful routes
Deliverable: A left module over any ring with a chosen finite basis is sent to an enumerated set by one functor, the composite of the coordinate bijection of modules and the product traversal of sets; a module is built from an action, and an action that is not a ring homomorphism is refused; the comparisons between the forgetful routes of rings, algebras and modules are registered.
Inspect: `lake env lean LeanCategories/Demo/Frames.lean` prints the first ten elements of ℤ² with their positions in the standard and in the exchanged basis, and the products `x·(1, 2) = (-2, 1)` and `x·(x·(1, 2)) = (-1, -2)` in the module over ℤ[x]/(x² + 1) that the quarter turn defines on ℤ².
Acceptance: just test-ci

### Unit 72: T023
Paths: LeanCategories/Modules/TruncatedResolutions.lean, LeanCategories/Modules/AugmentedObjects.lean, LeanCategories/Modules/AugmentedObjectsTests.lean, LeanCategories/Modules/Bilinear/Valued/Based.lean, LeanCategories/Modules/Quadratic/Valued/Based.lean, LeanCategories/Lattices/Valued/Based.lean, LeanCategories/Homological/FiniteFreeResolution.lean, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/Modules/**, LeanCategories/Catalogue/Semantics/Lattices/Valued/**
Budget: 4h
- [ ] T023 id = "T023"
    order = 71
    prerequisites = ["T008"]
    requirements = ["FR-006", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "State modules with a chosen basis over arbitrary rings. Role: formalization. Items: `054.basis`, `053.from-basis`, `056.from-based`. Agent: frontier. Proves: a chosen basis needs no commutativity of the coefficients. Full text: [records/v1.8.md](records/v1.8.md), section T023."
    acceptance = "`lake build LeanCategories` exits 0. `grep -n 'CommRing' LeanCategories/Modules/TruncatedResolutions.lean` prints only lines of declarations whose docstring gives the reason. `lake exe cas-catalogue-snapshot | grep -c '\"commRingIndexType\"'` prints 0. `just test-commit` exits 0."

### Unit 73: T009
Paths: LeanCategories/Modules/BasedVectors.lean
Budget: 2h
- [ ] T009 id = "T009"
    order = 72
    prerequisites = ["T023"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the standard and the permuted framed module Rⁿ. Role: formalization. Items: `054.basis`, `056.from-based`. Agent: frontier. Proves: a chosen basis is data of the object. Full text: [records/v1.8.md](records/v1.8.md), section T009."
    acceptance = "`lake build LeanCategories.Modules.BasedVectors` exits 0 and `just test-commit` exits 0."

### Unit 74: T010
Paths: LeanCategories/Modules/FrameComparison.lean
Budget: 3h
- [ ] T010 id = "T010"
    order = 73
    prerequisites = ["T009"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove the coordinate bijection of a framed module and its laws. Role: formalization. Items: `054.coordinates`, `056.coordinates`. Agent: frontier. Proves: the module side of the enumeration is only a coordinate bijection. Full text: [records/v1.8.md](records/v1.8.md), section T010."
    acceptance = "`lake build LeanCategories.Modules.FrameComparison` exits 0; `grep -ciE 'rank(ing|ed)|enumerat|\\bposition|traversal' LeanCategories/Modules/FrameComparison.lean` prints `0`; `just test-commit` exits 0."

### Unit 75: T011
Paths: LeanCategories/Foundation/Enumeration/OfCoordinates.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T011 id = "T011"
    order = 74
    prerequisites = ["T010"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the frame enumeration functor and prove its forgetful equation. Role: formalization. Items: `054.enumeration`, `054.transport`, `046.transport`. Agent: frontier. Proves: ℤⁿ is enumerated by a composite of a fact on modules and a fact on sets. Full text: [records/v1.8.md](records/v1.8.md), section T011."
    acceptance = "`lake build LeanCategories.Foundation.Enumeration.OfCoordinates` exits 0 with the five examples. `grep -rlE 'RankedSet|EnumeratedSetCat' LeanCategories/Modules` prints nothing. `just test-commit` exits 0."

### Unit 76: T012
Paths: LeanCategories/Algebra/PowerRing.lean
Budget: 3h
- [ ] T012 id = "T012"
    order = 75
    prerequisites = ["T011"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the power ring and the power algebra with their projections. Role: formalization. Items: `022.limit`, `022.function-ring`, `075.product`. Agent: weaker. Proves: ring structure on ℤⁿ belongs to a product ring, not to the module. Full text: [records/v1.8.md](records/v1.8.md), section T012."
    acceptance = "`lake build LeanCategories.Algebra.PowerRing` exits 0; `just test-commit` exits 0."

### Unit 77: T013
Paths: LeanCategories/Algebra/ForgetfulRoutes.lean
Budget: 3h
- [ ] T013 id = "T013"
    order = 76
    prerequisites = ["T012"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove the comparisons of ring, algebra and module routes to sets. Role: formalization. Items: `020.additive-group`, `020.multiplicative-monoid`, `020.forget-to-sets`, `020.carrier-agreement`, `075.underlying-set-cell`. Agent: frontier. Proves: one underlying set along every forgetful route. Full text: [records/v1.8.md](records/v1.8.md), section T013."
    acceptance = "`lake build LeanCategories.Algebra.ForgetfulRoutes` exits 0; `just test-commit` exits 0."

### Unit 78: T014
Paths: LeanCategories/Modules/FrameComparison.lean
Budget: 2h
- [ ] T014 id = "T014"
    order = 77
    prerequisites = ["T013"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compare the free module on Fin n with the module of functions. Role: formalization. Items: `025.free-to-functions`. Agent: weaker. Proves: finitely supported and all functions agree only for a finite index set. Full text: [records/v1.8.md](records/v1.8.md), section T014."
    acceptance = "`lake build LeanCategories.Modules.FrameComparison` exits 0; `just test-commit` exits 0."

### Unit 79: T015
Paths: LeanCategories/Modules/FromAction.lean, LeanCategories/All.lean
Budget: 3.5h
- [ ] T015 id = "T015"
    order = 78
    prerequisites = ["T014"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Build a module from an action and prove uniqueness over the integers. Role: formalization. Items: `025.from-action`, `025.integer-modules`. Agent: frontier. Proves: a module is an abelian group with a ring homomorphism to its endomorphisms, and nothing weaker. Full text: [records/v1.8.md](records/v1.8.md), section T015."
    acceptance = "`lake build LeanCategories.Modules.FromAction` exits 0; `just test-commit` exits 0."

### Unit 80: T026
Paths: LeanCategories/Modules/FromAction.lean, LeanCategories/Catalogue/Semantics/Modules/FromAction.lean, LeanCategories/Catalogue/Semantics/Modules/FromActionTests.lean, LeanCategories/All.lean
Budget: 2.5h
- [ ] T026 id = "T026"
    order = 79
    prerequisites = ["T015"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Build modules over a power ring from matrices and register them. Role: formalization. Items: `025.from-action`. Agent: frontier. Proves: finite data define a module only when they satisfy the two equations of an action. Full text: [records/v1.8.md](records/v1.8.md), section T026."
    acceptance = "`lake build LeanCategories.Modules.FromAction` and `lake build LeanCategories.Catalogue.Semantics.Modules.FromActionTests` exit 0; `lake exe cas-catalogue-snapshot | grep -c 'obj.modules.from_power_action'` prints a number that is at least 1, and with `grep -c 'op.modules.of_action.smul'` it does so too; `just test-commit` exits 0."

### Unit 81: T016
Paths: LeanCategories/Catalogue/Semantics/Modules/Frames.lean, LeanCategories/Catalogue/Semantics/Modules/FramesTests.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinates.lean, LeanCategories/Catalogue/Registry/**, LeanCategories/All.lean
Budget: 4h
- [ ] T016 id = "T016"
    order = 80
    prerequisites = ["T026"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register frames, power objects and route comparisons with refusal tests. Role: formalization. Items: `054.enumeration`, `056.coordinates`, `075.forget-to-rings`, `075.forget-to-modules`. Agent: frontier. Proves: the comparison is owned by framed modules and the traversal by sets. Full text: [records/v1.8.md](records/v1.8.md), section T016."
    acceptance = "`lake build LeanCategories.Catalogue.Semantics.Modules.FramesTests` exits 0. `lake exe cas-catalogue-snapshot | grep -cE '(cmp\\.coord\\.based_carrier|fun\\.coord\\.frame_enumeration|obj\\.based_module\\.vectors)'` prints a number that is at least 3. `lake exe cas-catalogue-snapshot --owned-by cat.enumerated_sets | grep -cE '^(cmp\\.coord|fun\\.coord|obj\\.based_module)'` prints `0`. `just test-commit` exits 0."

### Unit 82: T017
Paths: LeanCategories/Demo/Frames.lean, LeanCategories/All.lean, docs/releases/v1.8.md
Budget: 2h
- [ ] T017 id = "T017"
    order = 81
    prerequisites = ["T016"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the framed modules and the route comparisons. Role: formalization. Agent: weaker. Proves: downstream repositories can pin the frame interface. Full text: [records/v1.8.md](records/v1.8.md), section T017."
    acceptance = "`lake env lean LeanCategories/Demo/Frames.lean` prints the text above. `just test-push` exits 0 on the outgoing commits, and the acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.14: Finite-support traversal and the polynomial module
Deliverable: The set of finitely supported functions from ℕ to a ranked set has a proved ranking, by prime exponents for a denumerable set and by digits for a finite one; the polynomials over R, whose basis of monomials is infinite, are enumerated through it; and R[x] has its universal property as the free commutative algebra on one element.
Inspect: `lake env lean LeanCategories/Demo/Polynomials.lean` prints the polynomials at the positions 0 to 11 over ℤ and over ℤ/2ℤ, among them `-1 - x` and `1 + x^2` at position 5.
Acceptance: just test-ci

### Unit 83: T020
Paths: LeanCategories/Foundation/RankedFinSupp.lean
Budget: 4h
- [ ] T020 id = "T020"
    order = 82
    prerequisites = ["dzackgarza/lean-categories#276:T011"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Rank the finitely supported functions on ℕ by prime factorization. Role: formalization. Items: `046.finite-support-traversal`, `001.finitely-supported-functions`. Agent: frontier. Proves: a set-level traversal that needs no finite index set. Full text: [records/v1.14.md](records/v1.14.md), section T020."
    acceptance = "`lake build LeanCategories.Foundation.RankedFinSupp` exits 0 with the nine value theorems; `just test-commit` exits 0."

### Unit 84: T024
Paths: LeanCategories/Foundation/RankedFinSupp.lean, LeanCategories/Foundation/RankedFinSuppTests.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T024 id = "T024"
    order = 83
    prerequisites = ["T020", "dzackgarza/lean-categories#276:T012"]
    requirements = ["FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Rank the finitely supported functions with values in a finite set. Role: formalization. Items: `046.finite-support-traversal`, `001.finitely-supported-functions`. Agent: frontier. Proves: finite coefficients need another bijection, and exactly these cases give a finite set. Full text: [records/v1.14.md](records/v1.14.md), section T024."
    acceptance = "`lake build LeanCategories.Foundation.RankedFinSupp LeanCategories.Foundation.RankedFinSuppTests` exits 0; `just test-commit` exits 0."

### Unit 85: T021
Paths: LeanCategories/Modules/IndexedFrames.lean, LeanCategories/Foundation/Enumeration/OfCoordinates.lean, LeanCategories/Foundation/Enumeration/OfCoordinatesTests.lean, LeanCategories/All.lean
Budget: 4h
- [ ] T021 id = "T021"
    order = 84
    prerequisites = ["T024"]
    requirements = ["FR-011"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Enumerate the polynomial module through its basis of monomials. Role: formalization. Items: `053.from-basis`, `053.coordinates`, `053.enumeration`, `022.polynomial-ring`. Agent: frontier. Proves: a module that is not finitely generated has the same frame mechanism. Full text: [records/v1.14.md](records/v1.14.md), section T021."
    acceptance = "`lake build LeanCategories.Modules.IndexedFrames LeanCategories.Foundation.Enumeration.OfCoordinatesTests` exits 0. `grep -rlE 'RankedSet|EnumeratedSetCat' LeanCategories/Modules` prints nothing. `just test-commit` exits 0."

### Unit 86: T025
Paths: LeanCategories/Algebra/PolynomialFree.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T025 id = "T025"
    order = 85
    prerequisites = ["T021"]
    requirements = ["FR-015"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove that K[x] is the free commutative algebra on one element. Role: formalization. Items: `022.polynomial-ring`. Agent: frontier. Proves: the polynomial ring is determined by its maps, and its basis is a consequence. Full text: [records/v1.14.md](records/v1.14.md), section T025."
    acceptance = "`lake build LeanCategories.Algebra.PolynomialFree` exits 0 with the two values and the example of non-commuting matrices; `just test-commit` exits 0."

### Unit 87: T022
Paths: LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/Catalogue/Semantics/Modules/Frames.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinates.lean, LeanCategories/Catalogue/Semantics/Modules/FramesTests.lean, LeanCategories/Demo/Polynomials.lean, LeanCategories/All.lean, docs/releases/v1.14.md
Budget: 3h
- [ ] T022 id = "T022"
    order = 86
    prerequisites = ["T025"]
    requirements = ["FR-010", "FR-011", "FR-015"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the finite-support ranking and the polynomial frame and publish. Role: formalization. Items: `046.finite-support-traversal`, `053.enumeration`, `022.polynomial-ring`. Agent: frontier. Proves: the infinite frame uses the published vocabulary without a new kind of row. Full text: [records/v1.14.md](records/v1.14.md), section T022."
    acceptance = "`lake env lean LeanCategories/Demo/Polynomials.lean` prints the text above;\n`lake exe cas-catalogue-routes --all` exits 0 and its last line is `result: 0 unanswered, 0 coherence equations open`; `lake exe cas-catalogue-snapshot | grep -cE '(ranked_finsupp|sparse_frame_enumeration|based_module_indexed\\.polynomials)'` prints a number that is at least 3; `just test-push` exits 0; the acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.17: The traversal of the rationals
Deliverable: A published bijection between ℚ and ℕ given by counting codes, with the first positions proved.
Inspect: `lake env lean LeanCategories/Demo/Rationals.lean` prints the first eight rationals `0, -1, -1/2, 1, 1/2, -1/3, 1/3, -2` with their codes, and the numbers below 13 that are no codes.
Acceptance: just test-push

### Unit 88: T018
Paths: LeanCategories/Foundation/RankedRationals.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/All.lean
Budget: 3h
- [ ] T018 id = "T018"
    order = 87
    prerequisites = ["T002", "T008", "dzackgarza/lean-categories#264:T022"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the ranking of the rationals and prove its first values. Role: formalization. Items: `046.rationals-traversal`, `046.nth`, `046.rank`. Agent: frontier. Proves: a new enumerated object is added without a change to the traversal of products. Full text: [records/v1.17.md](records/v1.17.md), section T018."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedRationals.lean` exits 0 without a warning.\n- `just test-commit` exits 0 on the staged files."

### Unit 89: T019
Paths: LeanCategories/Demo/Rationals.lean, docs/releases/v1.17.md
Budget: 1h
- [ ] T019 id = "T019"
    order = 88
    prerequisites = ["T018"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the ranked rationals. Role: formalization. Items: `046.rationals-traversal`. Agent: weaker. Proves: the ranked rationals can be used by other repositories and change no earlier row. Full text: [records/v1.17.md](records/v1.17.md), section T019."
    acceptance = "- `lake env lean LeanCategories/Demo/Rationals.lean` prints the text above.\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-A.snapshot.json .tmp-new.json` exits 0 and prints a line that starts with `additive:`.\n- `lake exe cas-catalogue-snapshot | grep -c 'obj.enumerated_sets.ranked_rationals'` prints a positive number.\n- `just test-push` exits 0."

<!-- itree-task-document:v1:end -->
