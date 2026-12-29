# Tasks for rankings, product traversal and frames [dzackgarza/lean-categories#275](https://github.com/dzackgarza/lean-categories/issues/275)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `011-rankings-and-frames`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v1.6: Ranked sets and integer positions
Deliverable: Ranked finite sets and integers have computable inverse position operations, with the distinction between realized positions and gaps proved.
Inspect: `lake env lean LeanCategories/Foundation/RankedSet.lean` checks the ranked integer and finite-set definitions.
Acceptance: just test-push

### Unit U01: T046
Paths: LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatDecidableRealized.lean
Budget: 1h
Agent: open-standard
- [x] T046 id = "T046"
    order = 0
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T046 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EnumeratedSetCat.decidableRealized`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatDecidableRealized.lean` proves `EnumeratedSetCat.decidableRealized`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T046.md](records/units/T046.md)."
    acceptance = "just test-file on EnumeratedSetCatDecidableRealized.lean passes, and the check command of the record prints `accepted`."

### Unit U02: T047
Paths: LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatRealizedEncode.lean
Budget: 1h
Agent: open-standard
- [x] T047 id = "T047"
    order = 1
    prerequisites = ["T046"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T047 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `EnumeratedSetCat.realized_encode`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/EnumeratedSetCatRealizedEncode.lean` proves `EnumeratedSetCat.realized_encode`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T047.md](records/units/T047.md)."
    acceptance = "just test-file on EnumeratedSetCatRealizedEncode.lean passes, and the check command of the record prints `accepted`."

### Unit U03: T048
Paths: LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂OfLt.lean
Budget: 1h
Agent: open-standard
- [x] T048 id = "T048"
    order = 2
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T048 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankingData.toEncodableFin_decode₂_of_lt`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂OfLt.lean` proves `RankingData.toEncodableFin_decode₂_of_lt`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T048.md](records/units/T048.md)."
    acceptance = "just test-file on RankingDataToEncodableFinDecode₂OfLt.lean passes, and the check command of the record prints `accepted`."

### Unit U04: T049
Paths: LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂IsSomeIff.lean
Budget: 1h
Agent: open-standard
- [x] T049 id = "T049"
    order = 3
    prerequisites = ["T048"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T049 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankingData.toEncodableFin_decode₂_isSome_iff`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableFinDecode₂IsSomeIff.lean` proves `RankingData.toEncodableFin_decode₂_isSome_iff`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T049.md](records/units/T049.md)."
    acceptance = "just test-file on RankingDataToEncodableFinDecode₂IsSomeIff.lean passes, and the check command of the record prints `accepted`."

### Unit U05: T050
Paths: LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableNatDecode₂.lean
Budget: 1h
Agent: open-standard
- [x] T050 id = "T050"
    order = 4
    prerequisites = ["T048", "T049"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that implements T050 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankingData.toEncodableNat_decode₂`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/ExactDecoding/RankingDataToEncodableNatDecode₂.lean` proves `RankingData.toEncodableNat_decode₂`, a statement of the section T001 of records/v1.6.md. It is part of T001. Full text: [records/units/T050.md](records/units/T050.md)."
    acceptance = "just test-file on RankingDataToEncodableNatDecode₂.lean passes, and the check command of the record prints `accepted`."

### Unit U06: T001
Paths: LeanCategories/Foundation/Sets.lean, LeanCategories/Foundation/RankingDataTests.lean, LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean, LeanCategories/Foundation/ExactDecoding.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T001 id = "T001"
    order = 5
    prerequisites = ["dzackgarza/lean-categories#264:T011", "T046", "T047", "T048", "T049", "T050"]
    requirements = ["FR-001"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define realized positions by the exact partial inverse of the encoding. Role: formalization. Items: `046.realized-positions`, `046.nth`, `046.rank`, `046.from-encoding`. Agent: frontier. Proves: the element at a position and the position of an element are inverse to each other on every enumerated object. Full text: [records/v1.6.md](records/v1.6.md), section T001."
    acceptance = "- `just test-file LeanCategories/Foundation/Sets.lean` exits 0.\n- `just test-file LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean` exits 0.\n- `grep -n 'decode X.carrier\\|decode_isSome' LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean` prints nothing.\n- `lake build LeanCategories` exits 0: every use of `realizedPositions` in the library compiles with the new definition."

### Unit U07: T027
Paths: LeanCategories/Foundation/RankedSet/RankedSetRealizedIndexOf.lean
Budget: 1h
Agent: open-standard
- [x] T027 id = "T027"
    order = 6
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T027 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.realized_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetRealizedIndexOf.lean` proves `RankedSet.realized_indexOf`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T027.md](records/units/T027.md)."
    acceptance = "just test-file on RankedSetRealizedIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit U08: T028
Paths: LeanCategories/Foundation/RankedSet/RankedSetIndexOfNth.lean
Budget: 1h
Agent: open-standard
- [x] T028 id = "T028"
    order = 7
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T028 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_nth`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetIndexOfNth.lean` proves `RankedSet.indexOf_nth`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T028.md](records/units/T028.md)."
    acceptance = "just test-file on RankedSetIndexOfNth.lean passes, and the check command of the record prints `accepted`."

### Unit U09: T029
Paths: LeanCategories/Foundation/RankedSet/RankedSetNthIndexOf.lean
Budget: 1h
Agent: open-standard
- [x] T029 id = "T029"
    order = 8
    prerequisites = ["T027"]
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T029 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.nth_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetNthIndexOf.lean` proves `RankedSet.nth_indexOf`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T029.md](records/units/T029.md)."
    acceptance = "just test-file on RankedSetNthIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit U10: T030
Paths: LeanCategories/Foundation/RankedSet/RankedSetNthInjective.lean
Budget: 1h
Agent: open-standard
- [x] T030 id = "T030"
    order = 9
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T030 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.nth_injective`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetNthInjective.lean` proves `RankedSet.nth_injective`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T030.md](records/units/T030.md)."
    acceptance = "just test-file on RankedSetNthInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U11: T031
Paths: LeanCategories/Foundation/RankedSet/RankedSetIndexOfInjective.lean
Budget: 1h
Agent: open-standard
- [x] T031 id = "T031"
    order = 10
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T031 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_injective`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetIndexOfInjective.lean` proves `RankedSet.indexOf_injective`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T031.md](records/units/T031.md)."
    acceptance = "just test-file on RankedSetIndexOfInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U12: T032
Paths: LeanCategories/Foundation/RankedSet/RankedSetNthVal.lean
Budget: 1h
Agent: open-standard
- [x] T032 id = "T032"
    order = 11
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T032 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.nth_val`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetNthVal.lean` proves `RankedSet.nth_val`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T032.md](records/units/T032.md)."
    acceptance = "just test-file on RankedSetNthVal.lean passes, and the check command of the record prints `accepted`."

### Unit U13: T033
Paths: LeanCategories/Foundation/RankedSet/RankedSetMapNth.lean
Budget: 1h
Agent: open-standard
- [x] T033 id = "T033"
    order = 12
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T033 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.map_nth`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetMapNth.lean` proves `RankedSet.map_nth`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T033.md](records/units/T033.md)."
    acceptance = "just test-file on RankedSetMapNth.lean passes, and the check command of the record prints `accepted`."

### Unit U14: T034
Paths: LeanCategories/Foundation/RankedSet/InstFullRankedSetEnumeratedSetCatEnumeratedFunctor.lean
Budget: 1h
Agent: open-standard
- [x] T034 id = "T034"
    order = 13
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T034 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : RankedSet.enumeratedFunctor.Full`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/InstFullRankedSetEnumeratedSetCatEnumeratedFunctor.lean` proves `instance : RankedSet.enumeratedFunctor.Full`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T034.md](records/units/T034.md)."
    acceptance = "just test-file on InstFullRankedSetEnumeratedSetCatEnumeratedFunctor.lean passes, and the check command of the record prints `accepted`."

### Unit U15: T035
Paths: LeanCategories/Foundation/RankedSet/InstFaithfulRankedSetEnumeratedSetCatEnumeratedFunctor.lean
Budget: 1h
Agent: open-standard
- [x] T035 id = "T035"
    order = 14
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `instance : RankedSet.enumeratedFunctor.Faithful`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/InstFaithfulRankedSetEnumeratedSetCatEnumeratedFunctor.lean` proves `instance : RankedSet.enumeratedFunctor.Faithful`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T035.md](records/units/T035.md)."
    acceptance = "just test-file on InstFaithfulRankedSetEnumeratedSetCatEnumeratedFunctor.lean passes, and the check command of the record prints `accepted`."

### Unit U16: T036
Paths: LeanCategories/Foundation/RankedSet/RankedSetToEnumeratedCarrier.lean
Budget: 1h
Agent: open-standard
- [x] T036 id = "T036"
    order = 15
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T036 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.toEnumerated_carrier`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetToEnumeratedCarrier.lean` proves `RankedSet.toEnumerated_carrier`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T036.md](records/units/T036.md)."
    acceptance = "just test-file on RankedSetToEnumeratedCarrier.lean passes, and the check command of the record prints `accepted`."

### Unit U17: T037
Paths: LeanCategories/Foundation/RankedSet/RankedSetRealizedIff.lean
Budget: 1h
Agent: open-standard
- [x] T037 id = "T037"
    order = 16
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.realized_iff`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetRealizedIff.lean` proves `RankedSet.realized_iff`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T037.md](records/units/T037.md)."
    acceptance = "just test-file on RankedSetRealizedIff.lean passes, and the check command of the record prints `accepted`."

### Unit U18: T038
Paths: LeanCategories/Foundation/RankedSet/RankedSetIndexOfEqIndexMap.lean
Budget: 1h
Agent: open-standard
- [x] T038 id = "T038"
    order = 17
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T038 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_eq_indexMap`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetIndexOfEqIndexMap.lean` proves `RankedSet.indexOf_eq_indexMap`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T038.md](records/units/T038.md)."
    acceptance = "just test-file on RankedSetIndexOfEqIndexMap.lean passes, and the check command of the record prints `accepted`."

### Unit U19: T039
Paths: LeanCategories/Foundation/RankedSet/RankedFinStdIndexOf.lean
Budget: 1h
Agent: open-standard
- [x] T039 id = "T039"
    order = 18
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T039 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedFinStd_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedFinStdIndexOf.lean` proves `rankedFinStd_indexOf`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T039.md](records/units/T039.md)."
    acceptance = "just test-file on RankedFinStdIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit U20: T040
Paths: LeanCategories/Foundation/RankedSet/RankedFinStdRealized.lean
Budget: 1h
Agent: open-standard
- [x] T040 id = "T040"
    order = 19
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T040 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedFinStd_realized`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedFinStdRealized.lean` proves `rankedFinStd_realized`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T040.md](records/units/T040.md)."
    acceptance = "just test-file on RankedFinStdRealized.lean passes, and the check command of the record prints `accepted`."

### Unit U21: T041
Paths: LeanCategories/Foundation/RankedSet/IntRankingOfNat.lean
Budget: 1h
Agent: open-standard
- [x] T041 id = "T041"
    order = 20
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T041 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `intRanking_ofNat`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/IntRankingOfNat.lean` proves `intRanking_ofNat`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T041.md](records/units/T041.md)."
    acceptance = "just test-file on IntRankingOfNat.lean passes, and the check command of the record prints `accepted`."

### Unit U22: T042
Paths: LeanCategories/Foundation/RankedSet/IntRankingNegSucc.lean
Budget: 1h
Agent: open-standard
- [x] T042 id = "T042"
    order = 21
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T042 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `intRanking_negSucc`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/IntRankingNegSucc.lean` proves `intRanking_negSucc`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T042.md](records/units/T042.md)."
    acceptance = "just test-file on IntRankingNegSucc.lean passes, and the check command of the record prints `accepted`."

### Unit U23: T043
Paths: LeanCategories/Foundation/RankedSet/IntRankingEqDenumerable.lean
Budget: 1h
Agent: open-standard
- [x] T043 id = "T043"
    order = 22
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T043 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `intRanking_eq_denumerable`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/IntRankingEqDenumerable.lean` proves `intRanking_eq_denumerable`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T043.md](records/units/T043.md)."
    acceptance = "just test-file on IntRankingEqDenumerable.lean passes, and the check command of the record prints `accepted`."

### Unit U24: T044
Paths: LeanCategories/Foundation/RankedSet/RankedSetCardEq.lean
Budget: 1h
Agent: open-standard
- [x] T044 id = "T044"
    order = 23
    prerequisites = []
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T044 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.card_eq`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetCardEq.lean` proves `RankedSet.card_eq`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T044.md](records/units/T044.md)."
    acceptance = "just test-file on RankedSetCardEq.lean passes, and the check command of the record prints `accepted`."

### Unit U25: T045
Paths: LeanCategories/Foundation/RankedSet/RankedSetInfinite.lean
Budget: 1h
Agent: open-standard
- [x] T045 id = "T045"
    order = 24
    prerequisites = ["T044"]
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "the commit that implements T045 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.infinite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedSet/RankedSetInfinite.lean` proves `RankedSet.infinite`, a statement of the section T002 of records/v1.6.md. It is part of T002. Full text: [records/units/T045.md](records/units/T045.md)."
    acceptance = "just test-file on RankedSetInfinite.lean passes, and the check command of the record prints `accepted`."

### Unit U26: T002
Paths: LeanCategories/Foundation/RankedSet.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T002 id = "T002"
    order = 25
    prerequisites = ["T001", "T027", "T028", "T029", "T030", "T031", "T032", "T033", "T034", "T035", "T036", "T037", "T038", "T039", "T040", "T041", "T042", "T043", "T044", "T045"]
    requirements = ["FR-002", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define ranked sets, the standard finite one and the ranked integers. Role: formalization. Items: `046.enumeration`, `046.nth`, `046.rank`, `046.integers-traversal`, `046.initial-segment`, `046.cardinality`. Agent: frontier. Proves: an enumeration is data, given by a bijection with an initial segment of the natural numbers. Full text: [records/v1.6.md](records/v1.6.md), section T002."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedSet.lean` exits 0.\n- `printf '%s\\n' 'import LeanCategories.Foundation.RankedSet' 'open LeanCategories.Foundation' '#eval (rankedIntegers.nth 3 trivial : ℤ)' '#eval rankedIntegers.indexOf (-41)' | lake env lean --stdin` prints `-2` and `81`."

## Milestone v1.20: One traversal for finite powers
Deliverable: Tuples of every finite power of a ranked set have a single traversal and closed formulas for tuple positions in both directions.
Inspect: Evaluate the proved mixed-radix and diagonal-rank examples, including the position of `(7, -3)` in ℤ².
Acceptance: just test-ci

### Unit U27: T051
Paths: LeanCategories/Foundation/Tuples/TuplesExt.lean
Budget: 1h
Agent: open-standard
- [x] T051 id = "T051"
    order = 26
    prerequisites = []
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that implements T051 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `tuples_ext`. Role: formalization. Agent: open-standard. Two tuples with equal components are equal. It is part of T003. Full text: [records/units/T051.md](records/units/T051.md)."
    acceptance = "just test-file on TuplesExt.lean passes, and the check command of the record prints `accepted`."

### Unit U28: T052
Paths: LeanCategories/Foundation/Tuples/TupleComponentMap.lean
Budget: 1h
Agent: open-standard
- [x] T052 id = "T052"
    order = 27
    prerequisites = ["T051"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that implements T052 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `tupleComponent_map`. Role: formalization. Agent: open-standard. Applying a function in every component and then reading one component is reading the component and then applying the function. It is part of T003. Full text: [records/units/T052.md](records/units/T052.md)."
    acceptance = "just test-file on TupleComponentMap.lean passes, and the check command of the record prints `accepted`."

### Unit U29: T003
Paths: LeanCategories/Foundation/Tuples.lean, LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/All.lean
Budget: 2h
Agent: weaker
- [ ] T003 id = "T003"
    order = 28
    prerequisites = ["T002", "T051", "T052"]
    requirements = ["FR-003"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Identify tuples with the registered finite powers of a set. Role: formalization. Items: `001.map`. Agent: weaker. Proves: a tuple is an element of a set and carries no order. Full text: [records/v1.6.md](records/v1.6.md), section T003."
    acceptance = "- `just test-file LeanCategories/Foundation/Tuples.lean` and `just test-file LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean` exit 0.\n- `grep -c '\"Tuples\"' LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean` prints `1`.\n- `lake exe cas-catalogue-snapshot | grep -c '\"obj.sets.vectors\"'` prints `1`."

### Unit U30: T053
Paths: LeanCategories/Foundation/RankedPower/MixedRadixVal.lean
Budget: 1h
Agent: open-standard
- [x] T053 id = "T053"
    order = 29
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T053 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mixedRadix_val`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/MixedRadixVal.lean` proves `mixedRadix_val`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T053.md](records/units/T053.md)."
    acceptance = "just test-file on MixedRadixVal.lean passes, and the check command of the record prints `accepted`."

### Unit U31: T054
Paths: LeanCategories/Foundation/RankedPower/MixedRadixSymmVal.lean
Budget: 1h
Agent: open-standard
- [x] T054 id = "T054"
    order = 30
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T054 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mixedRadix_symm_val`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/MixedRadixSymmVal.lean` proves `mixedRadix_symm_val`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T054.md](records/units/T054.md)."
    acceptance = "just test-file on MixedRadixSymmVal.lean passes, and the check command of the record prints `accepted`."

### Unit U32: T055
Paths: LeanCategories/Foundation/RankedPower/LengthAntidiagonalTuple.lean
Budget: 1h
Agent: open-standard
- [x] T055 id = "T055"
    order = 31
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T055 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `length_antidiagonalTuple`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/LengthAntidiagonalTuple.lean` proves `length_antidiagonalTuple`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T055.md](records/units/T055.md)."
    acceptance = "just test-file on LengthAntidiagonalTuple.lean passes, and the check command of the record prints `accepted`."

### Unit U33: T056
Paths: LeanCategories/Foundation/RankedPower/DiagonalOffsetSucc.lean
Budget: 1h
Agent: open-standard
- [x] T056 id = "T056"
    order = 32
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T056 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalOffset_succ`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/DiagonalOffsetSucc.lean` proves `diagonalOffset_succ`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T056.md](records/units/T056.md)."
    acceptance = "just test-file on DiagonalOffsetSucc.lean passes, and the check command of the record prints `accepted`."

### Unit U34: T057
Paths: LeanCategories/Foundation/RankedPower/DiagonalTotalSpec.lean
Budget: 1h
Agent: open-standard
- [x] T057 id = "T057"
    order = 33
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T057 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalTotal_spec`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/DiagonalTotalSpec.lean` proves `diagonalTotal_spec`, a statement of the section T004 of records/v1.6.md. It is part of T004. Full text: [records/units/T057.md](records/units/T057.md)."
    acceptance = "just test-file on DiagonalTotalSpec.lean passes, and the check command of the record prints `accepted`."

### Unit U35: T004
Paths: LeanCategories/Foundation/RankedPower.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T004 id = "T004"
    order = 34
    prerequisites = ["T003", "T053", "T054", "T055", "T056", "T057"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove the mixed-radix bijection and count tuples by their sum. Role: formalization. Items: `046.product-traversal`. Agent: frontier. Proves: the positions in a finite power and the number of tuples below a given sum have closed formulas. Full text: [records/v1.6.md](records/v1.6.md), section T004."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedPower.lean` exits 0.\n- `grep -c 'NeZero n' LeanCategories/Foundation/RankedPower.lean` prints a number that is at least 3."

### Unit U36: T058
Paths: LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRank.lean
Budget: 1h
Agent: open-standard
- [x] T058 id = "T058"
    order = 35
    prerequisites = []
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T058 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRank.lean` proves `diagonalRank`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T058.md](records/units/T058.md)."
    acceptance = "just test-file on DiagonalRank.lean passes, and the check command of the record prints `accepted`."

### Unit U37: T059
Paths: LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankApply.lean
Budget: 1h
Agent: open-standard
- [x] T059 id = "T059"
    order = 36
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T059 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_apply`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankApply.lean` proves `diagonalRank_apply`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T059.md](records/units/T059.md)."
    acceptance = "just test-file on DiagonalRankApply.lean passes, and the check command of the record prints `accepted`."

### Unit U38: T060
Paths: LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankSymmApply.lean
Budget: 1h
Agent: open-standard
- [x] T060 id = "T060"
    order = 37
    prerequisites = ["T058", "T059"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T060 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_symm_apply`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankSymmApply.lean` proves `diagonalRank_symm_apply`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T060.md](records/units/T060.md)."
    acceptance = "just test-file on DiagonalRankSymmApply.lean passes, and the check command of the record prints `accepted`."

### Unit U39: T061
Paths: LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankTwo.lean
Budget: 1h
Agent: open-standard
- [x] T061 id = "T061"
    order = 38
    prerequisites = ["T058", "T059", "T060"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T061 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_two`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/DiagonalRankTwo.lean` proves `diagonalRank_two`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T061.md](records/units/T061.md)."
    acceptance = "just test-file on DiagonalRankTwo.lean passes, and the check command of the record prints `accepted`."

### Unit U40: T062
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerCarrier.lean
Budget: 1h
Agent: open-standard
- [x] T062 id = "T062"
    order = 39
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T062 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_carrier`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerCarrier.lean` proves `RankedSet.power_carrier`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T062.md](records/units/T062.md)."
    acceptance = "just test-file on RankedSetPowerCarrier.lean passes, and the check command of the record prints `accepted`."

### Unit U41: T063
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerShape.lean
Budget: 1h
Agent: open-standard
- [x] T063 id = "T063"
    order = 40
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T063 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_shape`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerShape.lean` proves `RankedSet.power_shape`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T063.md](records/units/T063.md)."
    acceptance = "just test-file on RankedSetPowerShape.lean passes, and the check command of the record prints `accepted`."

### Unit U42: T064
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedZero.lean
Budget: 1h
Agent: open-standard
- [x] T064 id = "T064"
    order = 41
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T064 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_realized_zero`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedZero.lean` proves `RankedSet.power_realized_zero`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T064.md](records/units/T064.md)."
    acceptance = "just test-file on RankedSetPowerRealizedZero.lean passes, and the check command of the record prints `accepted`."

### Unit U43: T065
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedFinite.lean
Budget: 1h
Agent: open-standard
- [x] T065 id = "T065"
    order = 42
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T065 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_realized_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedFinite.lean` proves `RankedSet.power_realized_finite`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T065.md](records/units/T065.md)."
    acceptance = "just test-file on RankedSetPowerRealizedFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U44: T066
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedOmega.lean
Budget: 1h
Agent: open-standard
- [x] T066 id = "T066"
    order = 43
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T066 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_realized_omega`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerRealizedOmega.lean` proves `RankedSet.power_realized_omega`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T066.md](records/units/T066.md)."
    acceptance = "just test-file on RankedSetPowerRealizedOmega.lean passes, and the check command of the record prints `accepted`."

### Unit U45: T067
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerZeroIndexOf.lean
Budget: 1h
Agent: open-standard
- [x] T067 id = "T067"
    order = 44
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T067 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_zero_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerZeroIndexOf.lean` proves `RankedSet.power_zero_indexOf`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T067.md](records/units/T067.md)."
    acceptance = "just test-file on RankedSetPowerZeroIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit U46: T068
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerOneIndexOf.lean
Budget: 1h
Agent: open-standard
- [x] T068 id = "T068"
    order = 45
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T068 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_one_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerOneIndexOf.lean` proves `RankedSet.power_one_indexOf`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T068.md](records/units/T068.md)."
    acceptance = "just test-file on RankedSetPowerOneIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit U47: T069
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfFinite.lean
Budget: 1h
Agent: open-standard
- [x] T069 id = "T069"
    order = 46
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T069 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_indexOf_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfFinite.lean` proves `RankedSet.power_indexOf_finite`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T069.md](records/units/T069.md)."
    acceptance = "just test-file on RankedSetPowerIndexOfFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U48: T070
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfOmega.lean
Budget: 1h
Agent: open-standard
- [x] T070 id = "T070"
    order = 47
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T070 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_indexOf_omega`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetPowerIndexOfOmega.lean` proves `RankedSet.power_indexOf_omega`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T070.md](records/units/T070.md)."
    acceptance = "just test-file on RankedSetPowerIndexOfOmega.lean passes, and the check command of the record prints `accepted`."

### Unit U49: T071
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthFinite.lean
Budget: 1h
Agent: open-standard
- [x] T071 id = "T071"
    order = 48
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T071 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_power_nth_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthFinite.lean` proves `RankedSet.indexOf_power_nth_finite`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T071.md](records/units/T071.md)."
    acceptance = "just test-file on RankedSetIndexOfPowerNthFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U50: T072
Paths: LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthOmega.lean
Budget: 1h
Agent: open-standard
- [x] T072 id = "T072"
    order = 49
    prerequisites = ["T058"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "the commit that implements T072 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_power_nth_omega`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedPower/Diagonal/RankedSetIndexOfPowerNthOmega.lean` proves `RankedSet.indexOf_power_nth_omega`, a statement of the section T005 of records/v1.6.md. It is part of T005. Full text: [records/units/T072.md](records/units/T072.md)."
    acceptance = "just test-file on RankedSetIndexOfPowerNthOmega.lean passes, and the check command of the record prints `accepted`."

### Unit U51: T005
Paths: LeanCategories/Foundation/RankedPower.lean
Budget: 4h
Agent: frontier
- [ ] T005 id = "T005"
    order = 50
    prerequisites = ["T004", "T058", "T059", "T060", "T061", "T062", "T063", "T064", "T065", "T066", "T067", "T068", "T069", "T070", "T071", "T072"]
    requirements = ["FR-003", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the power of a ranked set and prove its position formulas. Role: formalization. Items: `046.product-traversal`, `046.initial-segment`, `046.cardinality`. Agent: frontier. Proves: the traversal of a power is one definition, expressed by the two operations of the factor. Full text: [records/v1.6.md](records/v1.6.md), section T005."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedPower.lean` exits 0.\n- `printf '%s\\n' 'import LeanCategories.Foundation.RankedPower' 'open LeanCategories.Foundation' '#eval ((rankedIntegers.power 2).nth 4 (by decide) : Fin 2 → ℤ)' '#eval (rankedIntegers.power 2).indexOf ![7, -3]' | lake env lean --stdin` prints `![-1, -1]` and `204`."

## Milestone v1.21: Transport a ranking and distinguish a chosen enumeration from countability
Deliverable: Rankings transport along bijections; the distinction between existence and choice of enumeration is proved, and the ranked objects and power traversal are registered and demonstrated.
Inspect: `lake env lean LeanCategories/Demo/Rankings.lean` prints the required ℤ, ℤ² and finite-power tables and refuses a gap.
Acceptance: just test-push

### Unit U52: T073
Paths: LeanCategories/Foundation/RankedTransport/RankedSetTransportRealized.lean
Budget: 1h
Agent: open-standard
- [x] T073 id = "T073"
    order = 51
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T073 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_realized`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportRealized.lean` proves `RankedSet.transport_realized`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T073.md](records/units/T073.md)."
    acceptance = "just test-file on RankedSetTransportRealized.lean passes, and the check command of the record prints `accepted`."

### Unit U53: T074
Paths: LeanCategories/Foundation/RankedTransport/RankedSetTransportIndexOf.lean
Budget: 1h
Agent: open-standard
- [x] T074 id = "T074"
    order = 52
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T074 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_indexOf`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportIndexOf.lean` proves `RankedSet.transport_indexOf`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T074.md](records/units/T074.md)."
    acceptance = "just test-file on RankedSetTransportIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit U54: T075
Paths: LeanCategories/Foundation/RankedTransport/RankedSetTransportNth.lean
Budget: 1h
Agent: open-standard
- [x] T075 id = "T075"
    order = 53
    prerequisites = ["T073"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T075 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_nth`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportNth.lean` proves `RankedSet.transport_nth`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T075.md](records/units/T075.md)."
    acceptance = "just test-file on RankedSetTransportNth.lean passes, and the check command of the record prints `accepted`."

### Unit U55: T076
Paths: LeanCategories/Foundation/RankedTransport/RankedSetTransportRefl.lean
Budget: 1h
Agent: open-standard
- [x] T076 id = "T076"
    order = 54
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T076 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_refl`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportRefl.lean` proves `RankedSet.transport_refl`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T076.md](records/units/T076.md)."
    acceptance = "just test-file on RankedSetTransportRefl.lean passes, and the check command of the record prints `accepted`."

### Unit U56: T077
Paths: LeanCategories/Foundation/RankedTransport/RankedSetTransportTrans.lean
Budget: 1h
Agent: open-standard
- [x] T077 id = "T077"
    order = 55
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T077 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.transport_trans`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetTransportTrans.lean` proves `RankedSet.transport_trans`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T077.md](records/units/T077.md)."
    acceptance = "just test-file on RankedSetTransportTrans.lean passes, and the check command of the record prints `accepted`."

### Unit U57: T078
Paths: LeanCategories/Foundation/RankedTransport/RankedSetPowerTransport.lean
Budget: 1h
Agent: open-standard
- [x] T078 id = "T078"
    order = 56
    prerequisites = ["T058"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T078 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.power_transport`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/RankedSetPowerTransport.lean` proves `RankedSet.power_transport`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T078.md](records/units/T078.md)."
    acceptance = "just test-file on RankedSetPowerTransport.lean passes, and the check command of the record prints `accepted`."

### Unit U58: T079
Paths: LeanCategories/Foundation/RankedTransport/PowerIndexOfCastLE.lean
Budget: 1h
Agent: open-standard
- [x] T079 id = "T079"
    order = 57
    prerequisites = ["T058"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T079 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `power_indexOf_castLE`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/PowerIndexOfCastLE.lean` proves `power_indexOf_castLE`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T079.md](records/units/T079.md)."
    acceptance = "just test-file on PowerIndexOfCastLE.lean passes, and the check command of the record prints `accepted`."

### Unit U59: T080
Paths: LeanCategories/Foundation/RankedTransport/DiagonalRankNotAssociative.lean
Budget: 1h
Agent: open-standard
- [x] T080 id = "T080"
    order = 58
    prerequisites = ["T058"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T080 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `diagonalRank_not_associative`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/DiagonalRankNotAssociative.lean` proves `diagonalRank_not_associative`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T080.md](records/units/T080.md)."
    acceptance = "just test-file on DiagonalRankNotAssociative.lean passes, and the check command of the record prints `accepted`."

### Unit U60: T081
Paths: LeanCategories/Foundation/RankedTransport/MixedRadixAppend.lean
Budget: 1h
Agent: open-standard
- [x] T081 id = "T081"
    order = 59
    prerequisites = []
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T081 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `mixedRadix_append`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedTransport/MixedRadixAppend.lean` proves `mixedRadix_append`, a statement of the section T006 of records/v1.6.md. It is part of T006. Full text: [records/units/T081.md](records/units/T081.md)."
    acceptance = "just test-file on MixedRadixAppend.lean passes, and the check command of the record prints `accepted`."

### Unit U61: T006
Paths: LeanCategories/Foundation/RankedSet.lean, LeanCategories/Foundation/RankedPower.lean
Budget: 2h
Agent: weaker
- [ ] T006 id = "T006"
    order = 60
    prerequisites = ["T005", "T073", "T074", "T075", "T076", "T077", "T078", "T079", "T080", "T081"]
    requirements = ["FR-004"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Transport a ranking along a bijection and test functoriality. Role: formalization. Items: `046.transport`, `046.change-of-enumeration`, `046.product-traversal`. Agent: weaker. Proves: a set in bijection with an enumerated set is enumerated without a new traversal. Full text: [records/v1.6.md](records/v1.6.md), section T006."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedSet.lean` and `just test-file LeanCategories/Foundation/RankedPower.lean` exit 0.\n- `grep -cE 'theorem (transport_(realized|indexOf|nth|refl|trans)|power_indexOf_castLE|diagonalRank_not_associative|mixedRadix_append|RankedSet.power_transport|power_transport)' LeanCategories/Foundation/RankedSet.lean LeanCategories/Foundation/RankedPower.lean` prints counts with the sum 9."

### Unit U62: T082
Paths: LeanCategories/Foundation/EnumerationChoice/EnumeratedToCountableCompIncl.lean
Budget: 1h
Agent: open-standard
- [x] T082 id = "T082"
    order = 61
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T082 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `enumeratedToCountable_comp_incl`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/EnumeratedToCountableCompIncl.lean` proves `enumeratedToCountable_comp_incl`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T082.md](records/units/T082.md)."
    acceptance = "just test-file on EnumeratedToCountableCompIncl.lean passes, and the check command of the record prints `accepted`."

### Unit U63: T083
Paths: LeanCategories/Foundation/EnumerationChoice/CountableToEnumeratedComp.lean
Budget: 1h
Agent: open-standard
- [x] T083 id = "T083"
    order = 62
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T083 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `countableToEnumerated_comp`. Role: formalization. Agent: open-standard. Choosing an encoding and then forgetting it is the identity. It is part of T007. Full text: [records/units/T083.md](records/units/T083.md)."
    acceptance = "just test-file on CountableToEnumeratedComp.lean passes, and the check command of the record prints `accepted`."

### Unit U64: T084
Paths: LeanCategories/Foundation/EnumerationChoice/EnumeratedToCountableCompIsoApply.lean
Budget: 1h
Agent: open-standard
- [x] T084 id = "T084"
    order = 63
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T084 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `enumeratedToCountableCompIso_apply`. Role: formalization. Agent: open-standard. Each component of the isomorphism is the identity function. It is part of T007. Full text: [records/units/T084.md](records/units/T084.md)."
    acceptance = "just test-file on EnumeratedToCountableCompIsoApply.lean passes, and the check command of the record prints `accepted`."

### Unit U65: T085
Paths: LeanCategories/Foundation/EnumerationChoice/RankedSetEnumeratedFunctorEssSurj.lean
Budget: 1h
Agent: open-standard
- [x] T085 id = "T085"
    order = 64
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T085 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.enumeratedFunctor_essSurj`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/RankedSetEnumeratedFunctorEssSurj.lean` proves `RankedSet.enumeratedFunctor_essSurj`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T085.md](records/units/T085.md)."
    acceptance = "just test-file on RankedSetEnumeratedFunctorEssSurj.lean passes, and the check command of the record prints `accepted`."

### Unit U66: T086
Paths: LeanCategories/Foundation/EnumerationChoice/DescendsOfEncodingIndependent.lean
Budget: 1h
Agent: open-standard
- [x] T086 id = "T086"
    order = 65
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T086 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `descends_of_encoding_independent`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/DescendsOfEncodingIndependent.lean` proves `descends_of_encoding_independent`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T086.md](records/units/T086.md)."
    acceptance = "just test-file on DescendsOfEncodingIndependent.lean passes, and the check command of the record prints `accepted`."

### Unit U67: T087
Paths: LeanCategories/Foundation/EnumerationChoice/NatCardEncodingIndependent.lean
Budget: 1h
Agent: open-standard
- [x] T087 id = "T087"
    order = 66
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T087 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `nat_card_encoding_independent`. Role: formalization. Agent: open-standard. The number of elements does not depend on the encoding. It is part of T007. Full text: [records/units/T087.md](records/units/T087.md)."
    acceptance = "just test-file on NatCardEncodingIndependent.lean passes, and the check command of the record prints `accepted`."

### Unit U68: T088
Paths: LeanCategories/Foundation/EnumerationChoice/NthNotEncodingIndependent.lean
Budget: 1h
Agent: open-standard
- [x] T088 id = "T088"
    order = 67
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T088 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `nth_not_encoding_independent`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/NthNotEncodingIndependent.lean` proves `nth_not_encoding_independent`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T088.md](records/units/T088.md)."
    acceptance = "just test-file on NthNotEncodingIndependent.lean passes, and the check command of the record prints `accepted`."

### Unit U69: T089
Paths: LeanCategories/Foundation/EnumerationChoice/NthNotNatural.lean
Budget: 1h
Agent: open-standard
- [x] T089 id = "T089"
    order = 68
    prerequisites = ["T088"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T089 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `nth_not_natural`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/EnumerationChoice/NthNotNatural.lean` proves `nth_not_natural`, a statement of the section T007 of records/v1.6.md. It is part of T007. Full text: [records/units/T089.md](records/units/T089.md)."
    acceptance = "just test-file on NthNotNatural.lean passes, and the check command of the record prints `accepted`."

### Unit U70: T007
Paths: LeanCategories/Foundation/EnumerationChoice.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T007 id = "T007"
    order = 69
    prerequisites = ["T006", "T082", "T083", "T084", "T085", "T086", "T087", "T088", "T089"]
    requirements = ["FR-005"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Separate the existence of an enumeration from a chosen one. Role: formalization. Items: `045.countable`, `045.choose-enumeration`, `046.forget-to-countable`, `046.forget-to-sets`, `046.forget-triangle`, `046.cardinality`. Agent: frontier. Proves: a countable set has no selected element at a position, and what is independent of the enumeration descends. Full text: [records/v1.6.md](records/v1.6.md), section T007."
    acceptance = "- `just test-file LeanCategories/Foundation/EnumerationChoice.lean` exits 0.\n- `grep -c 'noncomputable def countableToEnumerated' LeanCategories/Foundation/EnumerationChoice.lean` prints `1`."

### Unit U71: T008
Paths: LeanCategories/Demo/Rankings.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/Catalogue/Semantics/Foundation/Rankings.lean, LeanCategories/Catalogue/Semantics/Foundation/Expressions.lean, LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean, LeanCategories/Catalogue.lean, LeanCategories/All.lean, FOUNDATIONS.md
Budget: 3h
Agent: frontier
- [ ] T008 id = "T008"
    order = 70
    prerequisites = ["T007"]
    requirements = ["FR-001", "FR-004", "FR-005", "FR-013"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the ranked objects and publish the laws of rankings. Role: formalization. Items: `046.enumeration`, `046.nth`, `046.rank`, `046.integers-traversal`, `046.product-traversal`, `046.transport`, `046.realized-positions`, `045.choose-enumeration`. Agent: frontier. Proves: a program finds the traversal under one owner and needs two operations for all powers. Full text: [records/v1.6.md](records/v1.6.md), section T008."
    acceptance = "- `just test-file LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean` and `just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` exit 0.\n- `lake exe cas-catalogue-snapshot | grep -oE 'obj\\.enumerated_sets\\.ranked_(ordinal|integers|power|transport)' | sort -u` prints four lines.\n- `lake exe cas-catalogue-snapshot | grep -oE '\"name\": ?\"(EnumeratedMap|EnumeratedToCountable|CountableToSets|EnumeratedToSets)\"' | sort -u | wc -l` prints `4`.\n- `lake env lean LeanCategories/Demo/Rankings.lean` prints the text of item 9.\n- `just test-projection` exits 0.\n- `just test-push` exits 0."

## Milestone v1.8: Framed modules enumerate through coordinates
Deliverable: A module over any ranked ring with a chosen finite basis is enumerated through its coordinate bijection and the published product traversal.
Inspect: `lake env lean LeanCategories/Foundation/Enumeration/OfCoordinates.lean` checks the standard and exchanged frame positions.
Acceptance: just test-ci

### Unit U72: T023
Paths: LeanCategories/Modules/TruncatedResolutions.lean, LeanCategories/Modules/AugmentedObjects.lean, LeanCategories/Modules/AugmentedObjectsTests.lean, LeanCategories/Modules/Bilinear/Valued/Based.lean, LeanCategories/Modules/Quadratic/Valued/Based.lean, LeanCategories/Lattices/Valued/Based.lean, LeanCategories/Homological/FiniteFreeResolution.lean, LeanCategories/Catalogue/Syntax.lean, LeanCategories/Catalogue/Realization.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/Modules/**, LeanCategories/Catalogue/Semantics/Lattices/Valued/**
Budget: 4h
Agent: frontier
- [ ] T023 id = "T023"
    order = 71
    prerequisites = ["T008"]
    requirements = ["FR-006", "FR-014"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "State modules with a chosen basis over arbitrary rings. Role: formalization. Items: `054.basis`, `053.from-basis`, `056.from-based`. Agent: frontier. Proves: a chosen basis needs no commutativity of the coefficients. Full text: [records/v1.8.md](records/v1.8.md), section T023."
    acceptance = "`lake build LeanCategories` exits 0. `grep -n 'CommRing' LeanCategories/Modules/TruncatedResolutions.lean` prints only lines of declarations whose docstring gives the reason. `lake exe cas-catalogue-snapshot | grep -c '\"commRingIndexType\"'` prints 0. `just test-commit` exits 0."

### Unit U73: T148
Paths: LeanCategories/Modules/BasedVectors/BasedVecFrame.lean
Budget: 1h
Agent: open-standard
- [x] T148 id = "T148"
    order = 72
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T148 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedVec_frame`. Role: formalization. Agent: open-standard. The basis vector with the number i is eᵢ. It is part of T009. Full text: [records/units/T148.md](records/units/T148.md)."
    acceptance = "just test-file on BasedVecFrame.lean passes, and the check command of the record prints `accepted`."

### Unit U74: T149
Paths: LeanCategories/Modules/BasedVectors/PermutedBasedVecFrame.lean
Budget: 1h
Agent: open-standard
- [x] T149 id = "T149"
    order = 73
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T149 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `permutedBasedVec_frame`. Role: formalization. Agent: open-standard. The basis vector with the number i of the permuted basis is e_{σ(i)}. It is part of T009. Full text: [records/units/T149.md](records/units/T149.md)."
    acceptance = "just test-file on PermutedBasedVecFrame.lean passes, and the check command of the record prints `accepted`."

### Unit U75: T150
Paths: LeanCategories/Modules/BasedVectors/PermutedBasedVecOne.lean
Budget: 1h
Agent: open-standard
- [x] T150 id = "T150"
    order = 74
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T150 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `permutedBasedVec_one`. Role: formalization. Agent: open-standard. The identity permutation gives the standard basis. It is part of T009. Full text: [records/units/T150.md](records/units/T150.md)."
    acceptance = "just test-file on PermutedBasedVecOne.lean passes, and the check command of the record prints `accepted`."

### Unit U76: T151
Paths: LeanCategories/Modules/BasedVectors/PermutedBasedVecInj.lean
Budget: 1h
Agent: open-standard
- [x] T151 id = "T151"
    order = 75
    prerequisites = ["T149"]
    requirements = []
    evidence = {"pending": "the commit that implements T151 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `permutedBasedVec_inj`. Role: formalization. Agent: open-standard. Two permutations give the same object only when they are equal. The zero ring is excluded, because every permuted basis is the standard one there. It is part of T009. Full text: [records/units/T151.md](records/units/T151.md)."
    acceptance = "just test-file on PermutedBasedVecInj.lean passes, and the check command of the record prints `accepted`."

### Unit U77: T152
Paths: LeanCategories/Modules/BasedVectors/PermutedBasedVecNe.lean
Budget: 1h
Agent: open-standard
- [x] T152 id = "T152"
    order = 76
    prerequisites = ["T150", "T151"]
    requirements = []
    evidence = {"pending": "the commit that implements T152 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `permutedBasedVec_ne`. Role: formalization. Agent: open-standard. A permutation that moves an index gives another object on the same module: the basis is data. It is part of T009. Full text: [records/units/T152.md](records/units/T152.md)."
    acceptance = "just test-file on PermutedBasedVecNe.lean passes, and the check command of the record prints `accepted`."

### Unit U78: T009
Paths: LeanCategories/Modules/BasedVectors.lean
Budget: 2h
Agent: frontier
- [ ] T009 id = "T009"
    order = 77
    prerequisites = ["T023", "T148", "T149", "T150", "T151", "T152"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the standard and the permuted framed module Rⁿ. Role: formalization. Items: `054.basis`, `056.from-based`. Agent: frontier. Proves: a chosen basis is data of the object. Full text: [records/v1.8.md](records/v1.8.md), section T009."
    acceptance = "`lake build LeanCategories.Modules.BasedVectors` exits 0 and `just test-commit` exits 0."

### Unit U79: T153
Paths: LeanCategories/Modules/FrameComparison/BasedCarrierBasedVec.lean
Budget: 1h
Agent: open-standard
- [x] T153 id = "T153"
    order = 78
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T153 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedCarrier_basedVec`. Role: formalization. Agent: open-standard. In the standard basis of Rⁿ a tuple is its own coordinates. It is part of T010. Full text: [records/units/T153.md](records/units/T153.md)."
    acceptance = "just test-file on BasedCarrierBasedVec.lean passes, and the check command of the record prints `accepted`."

### Unit U80: T154
Paths: LeanCategories/Modules/FrameComparison/BasedCarrierPermuted.lean
Budget: 1h
Agent: open-standard
- [x] T154 id = "T154"
    order = 79
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T154 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedCarrier_permuted`. Role: formalization. Agent: open-standard. In the permuted basis the coordinate with the number i is the entry σ(i). It is part of T010. Full text: [records/units/T154.md](records/units/T154.md)."
    acceptance = "just test-file on BasedCarrierPermuted.lean passes, and the check command of the record prints `accepted`."

### Unit U81: T155
Paths: LeanCategories/Modules/FrameComparison/BasedCarrierSymmApply.lean
Budget: 1h
Agent: open-standard
- [x] T155 id = "T155"
    order = 80
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T155 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedCarrier_symm_apply`. Role: formalization. Agent: open-standard. The element with the coordinates a is the sum of the basis vectors with the coefficients a. It is part of T010. Full text: [records/units/T155.md](records/units/T155.md)."
    acceptance = "just test-file on BasedCarrierSymmApply.lean passes, and the check command of the record prints `accepted`."

### Unit U82: T156
Paths: LeanCategories/Modules/FrameComparison/BasedCarrierLinear.lean
Budget: 1h
Agent: open-standard
- [x] T156 id = "T156"
    order = 81
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T156 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedCarrier_linear`. Role: formalization. Agent: open-standard. The coordinates are linear. It is part of T010. Full text: [records/units/T156.md](records/units/T156.md)."
    acceptance = "just test-file on BasedCarrierLinear.lean passes, and the check command of the record prints `accepted`."

### Unit U83: T157
Paths: LeanCategories/Modules/FrameComparison/BasedCarrierStrictNatural.lean
Budget: 1h
Agent: open-standard
- [x] T157 id = "T157"
    order = 82
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T157 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedCarrier_strict_natural`. Role: formalization. Agent: open-standard. A morphism that carries basis to basis keeps the coordinates. It is part of T010. Full text: [records/units/T157.md](records/units/T157.md)."
    acceptance = "just test-file on BasedCarrierStrictNatural.lean passes, and the check command of the record prints `accepted`."

### Unit U84: T158
Paths: LeanCategories/Modules/FrameComparison/BasedCarrierNotNatural.lean
Budget: 1h
Agent: open-standard
- [x] T158 id = "T158"
    order = 83
    prerequisites = ["T153"]
    requirements = []
    evidence = {"pending": "the commit that implements T158 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedCarrier_not_natural`. Role: formalization. Agent: open-standard. A linear map changes the coordinates in general: v ↦ 2v on ℤ¹ at v = 1. It is part of T010. Full text: [records/units/T158.md](records/units/T158.md)."
    acceptance = "just test-file on BasedCarrierNotNatural.lean passes, and the check command of the record prints `accepted`."

### Unit U85: T010
Paths: LeanCategories/Modules/FrameComparison.lean
Budget: 3h
Agent: frontier
- [ ] T010 id = "T010"
    order = 84
    prerequisites = ["T009", "T153", "T154", "T155", "T156", "T157", "T158"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove the coordinate bijection of a framed module and its laws. Role: formalization. Items: `054.coordinates`, `056.coordinates`. Agent: frontier. Proves: the module side of the enumeration is only a coordinate bijection. Full text: [records/v1.8.md](records/v1.8.md), section T010."
    acceptance = "`lake build LeanCategories.Modules.FrameComparison` exits 0; `grep -ciE 'rank(ing|ed)|enumerat|\\bposition|traversal' LeanCategories/Modules/FrameComparison.lean` prints `0`; `just test-commit` exits 0."

### Unit U86: T164
Paths: LeanCategories/Foundation/Enumeration/OfCoordinates/CoordFrameEnumerationForget.lean
Budget: 1h
Agent: open-standard
- [x] T164 id = "T164"
    order = 85
    prerequisites = ["T058"]
    requirements = []
    evidence = {"pending": "the commit that implements T164 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Coord.frameEnumeration_forget`. Role: formalization. Agent: open-standard. Without the enumeration the result is the underlying set of the module: the two forgetful routes to sets are equal. It is part of T011. Full text: [records/units/T164.md](records/units/T164.md)."
    acceptance = "just test-file on CoordFrameEnumerationForget.lean passes, and the check command of the record prints `accepted`."

### Unit U87: T165
Paths: LeanCategories/Foundation/Enumeration/OfCoordinates/CoordFrameEnumerationIndex.lean
Budget: 1h
Agent: open-standard
- [x] T165 id = "T165"
    order = 86
    prerequisites = ["T058", "T164"]
    requirements = []
    evidence = {"pending": "the commit that implements T165 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Coord.frameEnumeration_index`. Role: formalization. Agent: open-standard. The position of an element is the position of its tuple of coordinates. It is part of T011. Full text: [records/units/T165.md](records/units/T165.md)."
    acceptance = "just test-file on CoordFrameEnumerationIndex.lean passes, and the check command of the record prints `accepted`."

### Unit U88: T166
Paths: LeanCategories/Foundation/Enumeration/OfCoordinates/CoordFrameEnumerationNth.lean
Budget: 1h
Agent: open-standard
- [x] T166 id = "T166"
    order = 87
    prerequisites = ["T058", "T165"]
    requirements = []
    evidence = {"pending": "the commit that implements T166 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Coord.frameEnumeration_nth`. Role: formalization. Agent: open-standard. The element at a position is the element whose coordinates are the tuple at this position. It is part of T011. Full text: [records/units/T166.md](records/units/T166.md)."
    acceptance = "just test-file on CoordFrameEnumerationNth.lean passes, and the check command of the record prints `accepted`."

### Unit U89: T011
Paths: LeanCategories/Foundation/Enumeration/OfCoordinates.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T011 id = "T011"
    order = 88
    prerequisites = ["T010", "T164", "T165", "T166"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the frame enumeration functor and prove its forgetful equation. Role: formalization. Items: `054.enumeration`, `054.transport`, `046.transport`. Agent: frontier. Proves: ℤⁿ is enumerated by a composite of a fact on modules and a fact on sets. Full text: [records/v1.8.md](records/v1.8.md), section T011."
    acceptance = "`lake build LeanCategories.Foundation.Enumeration.OfCoordinates` exits 0 with the five examples. `grep -rlE 'RankedSet|EnumeratedSetCat' LeanCategories/Modules` prints nothing. `just test-commit` exits 0."

## Milestone v1.22: Power rings and forgetful route comparisons
Deliverable: The power ring and power algebra are defined, their projections and forgetful-route comparisons are proved, and finite free-module comparisons are available.
Inspect: Check the power-ring projections and the proved ring, algebra and module route comparisons.
Acceptance: just test-ci

### Unit U90: T090
Paths: LeanCategories/Algebra/PowerRing/PowerRingFactorLeg.lean
Budget: 1h
Agent: open-standard
- [x] T090 id = "T090"
    order = 89
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T090 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `powerRing.factor_leg`. Role: formalization. Agent: open-standard. The components of the map with given components are the given ones. It is part of T012. Full text: [records/units/T090.md](records/units/T090.md)."
    acceptance = "just test-file on PowerRingFactorLeg.lean passes, and the check command of the record prints `accepted`."

### Unit U91: T091
Paths: LeanCategories/Algebra/PowerRing/PowerRingFactorUnique.lean
Budget: 1h
Agent: open-standard
- [x] T091 id = "T091"
    order = 90
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T091 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `powerRing.factor_unique`. Role: formalization. Agent: open-standard. A map into the power ring is determined by its components. It is part of T012. Full text: [records/units/T091.md](records/units/T091.md)."
    acceptance = "just test-file on PowerRingFactorUnique.lean passes, and the check command of the record prints `accepted`."

### Unit U92: T092
Paths: LeanCategories/Algebra/PowerRing/PowerRingNotDomain.lean
Budget: 1h
Agent: open-standard
- [x] T092 id = "T092"
    order = 91
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T092 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `powerRing_not_domain`. Role: formalization. Agent: open-standard. The square of a nonzero commutative ring has zero divisors. It is part of T012. Full text: [records/units/T092.md](records/units/T092.md)."
    acceptance = "just test-file on PowerRingNotDomain.lean passes, and the check command of the record prints `accepted`."

### Unit U93: T012
Paths: LeanCategories/Algebra/PowerRing.lean
Budget: 3h
Agent: weaker
- [ ] T012 id = "T012"
    order = 92
    prerequisites = ["T011", "T090", "T091", "T092"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the power ring and the power algebra with their projections. Role: formalization. Items: `022.limit`, `022.function-ring`, `075.product`. Agent: weaker. Proves: ring structure on ℤⁿ belongs to a product ring, not to the module. Full text: [records/v1.8.md](records/v1.8.md), section T012."
    acceptance = "`lake build LeanCategories.Algebra.PowerRing` exits 0; `just test-commit` exits 0."

### Unit U94: T093
Paths: LeanCategories/Algebra/ForgetfulRoutes/RingToSetAdditive.lean
Budget: 1h
Agent: open-standard
- [x] T093 id = "T093"
    order = 93
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T093 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ringToSet_additive`. Role: formalization. Agent: open-standard. The set of a ring is the set of its additive group. It is part of T013. Full text: [records/units/T093.md](records/units/T093.md)."
    acceptance = "just test-file on RingToSetAdditive.lean passes, and the check command of the record prints `accepted`."

### Unit U95: T094
Paths: LeanCategories/Algebra/ForgetfulRoutes/RingToSetMultiplicative.lean
Budget: 1h
Agent: open-standard
- [x] T094 id = "T094"
    order = 94
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T094 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ringToSet_multiplicative`. Role: formalization. Agent: open-standard. The set of a ring is the set of its multiplicative monoid. It is part of T013. Full text: [records/units/T094.md](records/units/T094.md)."
    acceptance = "just test-file on RingToSetMultiplicative.lean passes, and the check command of the record prints `accepted`."

### Unit U96: T095
Paths: LeanCategories/Algebra/ForgetfulRoutes/AlgToSetRing.lean
Budget: 1h
Agent: open-standard
- [x] T095 id = "T095"
    order = 95
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T095 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `algToSet_ring`. Role: formalization. Agent: open-standard. The set of an algebra is the set of its ring. It is part of T013. Full text: [records/units/T095.md](records/units/T095.md)."
    acceptance = "just test-file on AlgToSetRing.lean passes, and the check command of the record prints `accepted`."

### Unit U97: T096
Paths: LeanCategories/Algebra/ForgetfulRoutes/AlgToSetModule.lean
Budget: 1h
Agent: open-standard
- [x] T096 id = "T096"
    order = 96
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T096 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `algToSet_module`. Role: formalization. Agent: open-standard. The set of an algebra is the set of its module. It is part of T013. Full text: [records/units/T096.md](records/units/T096.md)."
    acceptance = "just test-file on AlgToSetModule.lean passes, and the check command of the record prints `accepted`."

### Unit U98: T097
Paths: LeanCategories/Algebra/ForgetfulRoutes/AlgebraRingModuleUnderlyingHomApp.lean
Budget: 1h
Agent: open-standard
- [x] T097 id = "T097"
    order = 97
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T097 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `algebraRingModuleUnderlying_hom_app`. Role: formalization. Agent: open-standard. The components of the comparison are identities. It is part of T013. Full text: [records/units/T097.md](records/units/T097.md)."
    acceptance = "just test-file on AlgebraRingModuleUnderlyingHomApp.lean passes, and the check command of the record prints `accepted`."

### Unit U99: T013
Paths: LeanCategories/Algebra/ForgetfulRoutes.lean
Budget: 3h
Agent: frontier
- [ ] T013 id = "T013"
    order = 98
    prerequisites = ["T012", "T093", "T094", "T095", "T096", "T097"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove the comparisons of ring, algebra and module routes to sets. Role: formalization. Items: `020.additive-group`, `020.multiplicative-monoid`, `020.forget-to-sets`, `020.carrier-agreement`, `075.underlying-set-cell`. Agent: frontier. Proves: one underlying set along every forgetful route. Full text: [records/v1.8.md](records/v1.8.md), section T013."
    acceptance = "`lake build LeanCategories.Algebra.ForgetfulRoutes` exits 0; `just test-commit` exits 0."

### Unit U100: T159
Paths: LeanCategories/Modules/FreeOnFinite/FreeFinIsoVecSingle.lean
Budget: 1h
Agent: open-standard
- [x] T159 id = "T159"
    order = 99
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T159 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `freeFinIsoVec_single`. Role: formalization. Agent: open-standard. The isomorphism sends the generator with the number i to eᵢ. It is part of T014. Full text: [records/units/T159.md](records/units/T159.md)."
    acceptance = "just test-file on FreeFinIsoVecSingle.lean passes, and the check command of the record prints `accepted`."

### Unit U101: T160
Paths: LeanCategories/Modules/FreeOnFinite/BasedVecEqOfIso.lean
Budget: 1h
Agent: open-standard
- [x] T160 id = "T160"
    order = 100
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T160 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedVec_eq_ofIso`. Role: formalization. Agent: open-standard. The standard basis of Rⁿ is the one that the isomorphism gives. It is part of T014. Full text: [records/units/T160.md](records/units/T160.md)."
    acceptance = "just test-file on BasedVecEqOfIso.lean passes, and the check command of the record prints `accepted`."

### Unit U102: T161
Paths: LeanCategories/Modules/FreeOnFinite/FinsuppCoeSurjectiveIff.lean
Budget: 1h
Agent: open-standard
- [x] T161 id = "T161"
    order = 101
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T161 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `finsupp_coe_surjective_iff`. Role: formalization. Agent: open-standard. Every function has finite support exactly when the index set is finite. It is part of T014. Full text: [records/units/T161.md](records/units/T161.md)."
    acceptance = "just test-file on FinsuppCoeSurjectiveIff.lean passes, and the check command of the record prints `accepted`."

### Unit U103: T162
Paths: LeanCategories/Modules/FreeOnFinite/SupportGraphApply.lean
Budget: 1h
Agent: open-standard
- [x] T162 id = "T162"
    order = 102
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T162 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `supportGraph_apply`. Role: formalization. Agent: open-standard. The value at a listed index, when no index occurs twice. It is part of T014. Full text: [records/units/T162.md](records/units/T162.md)."
    acceptance = "just test-file on SupportGraphApply.lean passes, and the check command of the record prints `accepted`."

### Unit U104: T163
Paths: LeanCategories/Modules/FreeOnFinite/SupportGraphApplyOfNe.lean
Budget: 1h
Agent: open-standard
- [x] T163 id = "T163"
    order = 103
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T163 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `supportGraph_apply_of_ne`. Role: formalization. Agent: open-standard. The value at an index that is not listed is 0. It is part of T014. Full text: [records/units/T163.md](records/units/T163.md)."
    acceptance = "just test-file on SupportGraphApplyOfNe.lean passes, and the check command of the record prints `accepted`."

### Unit U105: T014
Paths: LeanCategories/Modules/FrameComparison.lean
Budget: 2h
Agent: weaker
- [ ] T014 id = "T014"
    order = 104
    prerequisites = ["T013", "T159", "T160", "T161", "T162", "T163"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Compare the free module on Fin n with the module of functions. Role: formalization. Items: `025.free-to-functions`. Agent: weaker. Proves: finitely supported and all functions agree only for a finite index set. Full text: [records/v1.8.md](records/v1.8.md), section T014."
    acceptance = "`lake build LeanCategories.Modules.FrameComparison` exits 0; `just test-commit` exits 0."

## Milestone v1.23: Apply scalar actions in a chosen frame and compare the two routes
Deliverable: Module structures from ring actions, their refusal examples, and the framed-module route comparisons are registered and published together.
Inspect: `lake env lean LeanCategories/Demo/Frames.lean` prints the two frame traversals and quarter-turn action examples.
Acceptance: just test-push

### Unit U106: T098
Paths: LeanCategories/Modules/FromAction/ModuleFromActionSmul.lean
Budget: 1h
Agent: open-standard
- [x] T098 id = "T098"
    order = 105
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T098 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `moduleFromAction_smul`. Role: formalization. Agent: open-standard. The scalar multiplication of the module from an action is the action. It is part of T015. Full text: [records/units/T098.md](records/units/T098.md)."
    acceptance = "just test-file on ModuleFromActionSmul.lean passes, and the check command of the record prints `accepted`."

### Unit U107: T099
Paths: LeanCategories/Modules/FromAction/ModuleFromActionToAddMonoidEnd.lean
Budget: 1h
Agent: open-standard
- [x] T099 id = "T099"
    order = 106
    prerequisites = ["T098"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T099 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `moduleFromAction_toAddMonoidEnd`. Role: formalization. Agent: open-standard. The module from the action of a module is that module. It is part of T015. Full text: [records/units/T099.md](records/units/T099.md)."
    acceptance = "just test-file on ModuleFromActionToAddMonoidEnd.lean passes, and the check command of the record prints `accepted`."

### Unit U108: T100
Paths: LeanCategories/Modules/FromAction/IntegerActionUnique.lean
Budget: 1h
Agent: open-standard
- [x] T100 id = "T100"
    order = 107
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T100 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `integerAction_unique`. Role: formalization. Agent: open-standard. The integers act on an abelian group in exactly one way. It is part of T015. Full text: [records/units/T100.md](records/units/T100.md)."
    acceptance = "just test-file on IntegerActionUnique.lean passes, and the check command of the record prints `accepted`."

### Unit U109: T101
Paths: LeanCategories/Modules/FromAction/ModuleFromActionInt.lean
Budget: 1h
Agent: open-standard
- [x] T101 id = "T101"
    order = 108
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T101 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `moduleFromAction_int`. Role: formalization. Agent: open-standard. The module over the integers from any action is the abelian group with its only integer module structure. It is part of T015. Full text: [records/units/T101.md](records/units/T101.md)."
    acceptance = "just test-file on ModuleFromActionInt.lean passes, and the check command of the record prints `accepted`."

### Unit U110: T102
Paths: LeanCategories/Modules/FromAction/AdditiveMapLinearIff.lean
Budget: 1h
Agent: open-standard
- [x] T102 id = "T102"
    order = 109
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T102 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `additive_map_linear_iff`. Role: formalization. Agent: open-standard. An additive map between modules is linear exactly when it commutes with the scalars. It is part of T015. Full text: [records/units/T102.md](records/units/T102.md)."
    acceptance = "just test-file on AdditiveMapLinearIff.lean passes, and the check command of the record prints `accepted`."

### Unit U111: T103
Paths: LeanCategories/Modules/FromAction/GeneratorActionRoot.lean
Budget: 1h
Agent: open-standard
- [x] T103 id = "T103"
    order = 110
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T103 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `generatorAction_root`. Role: formalization. Agent: open-standard. The generator acts by the given endomorphism. It is part of T015. Full text: [records/units/T103.md](records/units/T103.md)."
    acceptance = "just test-file on GeneratorActionRoot.lean passes, and the check command of the record prints `accepted`."

### Unit U112: T104
Paths: LeanCategories/Modules/FromAction/GeneratorActionUnique.lean
Budget: 1h
Agent: open-standard
- [x] T104 id = "T104"
    order = 111
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T104 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `generatorAction_unique`. Role: formalization. Agent: open-standard. An action of ℤ[x]/(p) is determined by the endomorphism by which x acts. It is part of T015. Full text: [records/units/T104.md](records/units/T104.md)."
    acceptance = "just test-file on GeneratorActionUnique.lean passes, and the check command of the record prints `accepted`."

### Unit U113: T105
Paths: LeanCategories/Modules/FromAction/NoActionOfNe.lean
Budget: 1h
Agent: open-standard
- [x] T105 id = "T105"
    order = 112
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T105 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `no_action_of_ne`. Role: formalization. Agent: open-standard. An endomorphism that is not a root of p gives no action of ℤ[x]/(p). It is part of T015. Full text: [records/units/T105.md](records/units/T105.md)."
    acceptance = "just test-file on NoActionOfNe.lean passes, and the check command of the record prints `accepted`."

### Unit U114: T106
Paths: LeanCategories/Modules/FromAction/ExchangeNoAction.lean
Budget: 1h
Agent: open-standard
- [x] T106 id = "T106"
    order = 113
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T106 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `exchange_no_action`. Role: formalization. Agent: open-standard. The exchange of the coordinates gives no action of ℤ[x]/(x² + 1), because its square is 1. It is part of T015. Full text: [records/units/T106.md](records/units/T106.md)."
    acceptance = "just test-file on ExchangeNoAction.lean passes, and the check command of the record prints `accepted`."

### Unit U115: T107
Paths: LeanCategories/Modules/FromAction/ZeroNotAction.lean
Budget: 1h
Agent: open-standard
- [x] T107 id = "T107"
    order = 114
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T107 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `zero_not_action`. Role: formalization. Agent: open-standard. The zero map on the integers is not an action, because it does not send 1 to the identity. It is part of T015. Full text: [records/units/T107.md](records/units/T107.md)."
    acceptance = "just test-file on ZeroNotAction.lean passes, and the check command of the record prints `accepted`."

### Unit U116: T108
Paths: LeanCategories/Modules/FromAction/SquareNotAction.lean
Budget: 1h
Agent: open-standard
- [x] T108 id = "T108"
    order = 115
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T108 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `square_not_action`. Role: formalization. Agent: open-standard. Multiplication by the square is not an action, because it is not additive. It is part of T015. Full text: [records/units/T108.md](records/units/T108.md)."
    acceptance = "just test-file on SquareNotAction.lean passes, and the check command of the record prints `accepted`."

### Unit U117: T109
Paths: LeanCategories/Modules/FromAction/QuarterTurnSq.lean
Budget: 1h
Agent: open-standard
- [x] T109 id = "T109"
    order = 116
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T109 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `quarterTurn_sq`. Role: formalization. Agent: open-standard. The square of the quarter turn is multiplication by -1. It is part of T015. Full text: [records/units/T109.md](records/units/T109.md)."
    acceptance = "just test-file on QuarterTurnSq.lean passes, and the check command of the record prints `accepted`."

### Unit U118: T110
Paths: LeanCategories/Modules/FromAction/QuarterTurnNeNeg.lean
Budget: 1h
Agent: open-standard
- [x] T110 id = "T110"
    order = 117
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T110 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `quarterTurn_ne_neg`. Role: formalization. Agent: open-standard. The quarter turn differs from its negative, so the Gaussian integers have two actions on ℤ². It is part of T015. Full text: [records/units/T110.md](records/units/T110.md)."
    acceptance = "just test-file on QuarterTurnNeNeg.lean passes, and the check command of the record prints `accepted`."

### Unit U119: T015
Paths: LeanCategories/Modules/FromAction.lean, LeanCategories/All.lean
Budget: 3.5h
Agent: frontier
- [ ] T015 id = "T015"
    order = 118
    prerequisites = ["T014", "T098", "T099", "T100", "T101", "T102", "T103", "T104", "T105", "T106", "T107", "T108", "T109", "T110"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Build a module from an action and prove uniqueness over the integers. Role: formalization. Items: `025.from-action`, `025.integer-modules`. Agent: frontier. Proves: a module is an abelian group with a ring homomorphism to its endomorphisms, and nothing weaker. Full text: [records/v1.8.md](records/v1.8.md), section T015."
    acceptance = "`lake build LeanCategories.Modules.FromAction` exits 0; `just test-commit` exits 0."

### Unit U120: T026
Paths: LeanCategories/Modules/FromAction.lean, LeanCategories/Catalogue/Semantics/Modules/FromAction.lean, LeanCategories/Catalogue/Semantics/Modules/FromActionTests.lean, LeanCategories/All.lean
Budget: 2.5h
Agent: frontier
- [ ] T026 id = "T026"
    order = 119
    prerequisites = ["T015"]
    requirements = ["FR-009"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Build modules over a power ring from matrices and register them. Role: formalization. Items: `025.from-action`. Agent: frontier. Proves: finite data define a module only when they satisfy the two equations of an action. Full text: [records/v1.8.md](records/v1.8.md), section T026."
    acceptance = "`lake build LeanCategories.Modules.FromAction` and `lake build LeanCategories.Catalogue.Semantics.Modules.FromActionTests` exit 0; `lake exe cas-catalogue-snapshot | grep -c 'obj.modules.from_power_action'` prints a number that is at least 1, and with `grep -c 'op.modules.of_action.smul'` it does so too; `just test-commit` exits 0."

### Unit U121: T016
Paths: LeanCategories/Catalogue/Semantics/Modules/Frames.lean, LeanCategories/Catalogue/Semantics/Modules/FramesTests.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinates.lean, LeanCategories/Catalogue/Registry/**, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T016 id = "T016"
    order = 120
    prerequisites = ["T026"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register frames, power objects and route comparisons with refusal tests. Role: formalization. Items: `054.enumeration`, `056.coordinates`, `075.forget-to-rings`, `075.forget-to-modules`. Agent: frontier. Proves: the comparison is owned by framed modules and the traversal by sets. Full text: [records/v1.8.md](records/v1.8.md), section T016."
    acceptance = "`lake build LeanCategories.Catalogue.Semantics.Modules.FramesTests` exits 0. `lake exe cas-catalogue-snapshot | grep -cE '(cmp\\.coord\\.based_carrier|fun\\.coord\\.frame_enumeration|obj\\.based_module\\.vectors)'` prints a number that is at least 3. `lake exe cas-catalogue-snapshot --owned-by cat.enumerated_sets | grep -cE '^(cmp\\.coord|fun\\.coord|obj\\.based_module)'` prints `0`. `just test-commit` exits 0."

### Unit U122: T017
Paths: LeanCategories/Demo/Frames.lean, LeanCategories/All.lean, docs/releases/v1.23.md
Budget: 2h
Agent: weaker
- [ ] T017 id = "T017"
    order = 121
    prerequisites = ["T016"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the framed modules and the route comparisons. Role: formalization. Agent: weaker. Proves: downstream repositories can pin the frame interface. Full text: [records/v1.8.md](records/v1.8.md), section T017."
    acceptance = "`lake env lean LeanCategories/Demo/Frames.lean` prints the text above. `just test-push` exits 0 on the outgoing commits, and the acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.14: Prime-coded finite-support traversal
Deliverable: Finitely supported maps from ℕ to the ranked integers have a computable prime-coded ranking with proved inverse laws and example positions.
Inspect: Check the first finite-support rankings and their proved inverse laws in `LeanCategories/Foundation/RankedFinSupp.lean`.
Acceptance: just test-ci

### Unit U123: T111
Paths: LeanCategories/Foundation/RankedFinSupp/RankedSetFinSuppRankUnrank.lean
Budget: 1h
Agent: open-standard
- [x] T111 id = "T111"
    order = 122
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T111 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSupp_rank_unrank`. Role: formalization. Agent: open-standard. The position of the function at position `m` is `m`. It is part of T020. Full text: [records/units/T111.md](records/units/T111.md)."
    acceptance = "just test-file on RankedSetFinSuppRankUnrank.lean passes, and the check command of the record prints `accepted`."

### Unit U124: T112
Paths: LeanCategories/Foundation/RankedFinSupp/RankedSetFinSuppUnrankRank.lean
Budget: 1h
Agent: open-standard
- [x] T112 id = "T112"
    order = 123
    prerequisites = ["T111"]
    requirements = []
    evidence = {"pending": "the commit that implements T112 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSupp_unrank_rank`. Role: formalization. Agent: open-standard. The function at the position of `f` is `f`. It is part of T020. Full text: [records/units/T112.md](records/units/T112.md)."
    acceptance = "just test-file on RankedSetFinSuppUnrankRank.lean passes, and the check command of the record prints `accepted`."

### Unit U125: T113
Paths: LeanCategories/Foundation/RankedFinSupp/RankedSetFinSuppIndexOf.lean
Budget: 1h
Agent: open-standard
- [x] T113 id = "T113"
    order = 124
    prerequisites = ["T111", "T112"]
    requirements = []
    evidence = {"pending": "the commit that implements T113 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSupp_indexOf`. Role: formalization. Agent: open-standard. The position plus one is a product of prime powers. It is part of T020. Full text: [records/units/T113.md](records/units/T113.md)."
    acceptance = "just test-file on RankedSetFinSuppIndexOf.lean passes, and the check command of the record prints `accepted`."

### Unit U126: T114
Paths: LeanCategories/Foundation/RankedFinSupp/RankedSetIndexOfFinSuppNth.lean
Budget: 1h
Agent: open-standard
- [x] T114 id = "T114"
    order = 125
    prerequisites = ["T111", "T112"]
    requirements = []
    evidence = {"pending": "the commit that implements T114 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_finSupp_nth`. Role: formalization. Agent: open-standard. The position of a value of the function at position `m` is an exponent of `m + 1`. It is part of T020. Full text: [records/units/T114.md](records/units/T114.md)."
    acceptance = "just test-file on RankedSetIndexOfFinSuppNth.lean passes, and the check command of the record prints `accepted`."

### Unit U127: T115
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppZero.lean
Budget: 1h
Agent: open-standard
- [x] T115 id = "T115"
    order = 126
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T115 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_zero`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppZero.lean` proves `rankedIntegers_finSupp_zero`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T115.md](records/units/T115.md)."
    acceptance = "just test-file on RankedIntegersFinSuppZero.lean passes, and the check command of the record prints `accepted`."

### Unit U128: T116
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppOne.lean
Budget: 1h
Agent: open-standard
- [x] T116 id = "T116"
    order = 127
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T116 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_one`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppOne.lean` proves `rankedIntegers_finSupp_one`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T116.md](records/units/T116.md)."
    acceptance = "just test-file on RankedIntegersFinSuppOne.lean passes, and the check command of the record prints `accepted`."

### Unit U129: T117
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppTwo.lean
Budget: 1h
Agent: open-standard
- [x] T117 id = "T117"
    order = 128
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T117 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_two`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppTwo.lean` proves `rankedIntegers_finSupp_two`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T117.md](records/units/T117.md)."
    acceptance = "just test-file on RankedIntegersFinSuppTwo.lean passes, and the check command of the record prints `accepted`."

### Unit U130: T118
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppThree.lean
Budget: 1h
Agent: open-standard
- [x] T118 id = "T118"
    order = 129
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T118 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_three`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppThree.lean` proves `rankedIntegers_finSupp_three`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T118.md](records/units/T118.md)."
    acceptance = "just test-file on RankedIntegersFinSuppThree.lean passes, and the check command of the record prints `accepted`."

### Unit U131: T119
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppFour.lean
Budget: 1h
Agent: open-standard
- [x] T119 id = "T119"
    order = 130
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T119 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_four`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppFour.lean` proves `rankedIntegers_finSupp_four`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T119.md](records/units/T119.md)."
    acceptance = "just test-file on RankedIntegersFinSuppFour.lean passes, and the check command of the record prints `accepted`."

### Unit U132: T120
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppFive.lean
Budget: 1h
Agent: open-standard
- [x] T120 id = "T120"
    order = 131
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T120 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_five`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppFive.lean` proves `rankedIntegers_finSupp_five`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T120.md](records/units/T120.md)."
    acceptance = "just test-file on RankedIntegersFinSuppFive.lean passes, and the check command of the record prints `accepted`."

### Unit U133: T121
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppX.lean
Budget: 1h
Agent: open-standard
- [x] T121 id = "T121"
    order = 132
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T121 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_x`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppX.lean` proves `rankedIntegers_finSupp_x`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T121.md](records/units/T121.md)."
    acceptance = "just test-file on RankedIntegersFinSuppX.lean passes, and the check command of the record prints `accepted`."

### Unit U134: T122
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppOneSubX.lean
Budget: 1h
Agent: open-standard
- [x] T122 id = "T122"
    order = 133
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T122 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_one_sub_x`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppOneSubX.lean` proves `rankedIntegers_finSupp_one_sub_x`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T122.md](records/units/T122.md)."
    acceptance = "just test-file on RankedIntegersFinSuppOneSubX.lean passes, and the check command of the record prints `accepted`."

### Unit U135: T123
Paths: LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppCubic.lean
Budget: 1h
Agent: open-standard
- [x] T123 id = "T123"
    order = 134
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T123 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `rankedIntegers_finSupp_cubic`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/RankedIntegersFinSuppCubic.lean` proves `rankedIntegers_finSupp_cubic`, a statement of the section T020 of records/v1.14.md. It is part of T020. Full text: [records/units/T123.md](records/units/T123.md)."
    acceptance = "just test-file on RankedIntegersFinSuppCubic.lean passes, and the check command of the record prints `accepted`."

### Unit U136: T020
Paths: LeanCategories/Foundation/RankedFinSupp.lean
Budget: 4h
Agent: frontier
- [ ] T020 id = "T020"
    order = 135
    prerequisites = ["dzackgarza/lean-categories#276:T011", "T111", "T112", "T113", "T114", "T115", "T116", "T117", "T118", "T119", "T120", "T121", "T122", "T123"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Rank the finitely supported functions on ℕ by prime factorization. Role: formalization. Items: `046.finite-support-traversal`, `001.finitely-supported-functions`. Agent: frontier. Proves: a set-level traversal that needs no finite index set. Full text: [records/v1.14.md](records/v1.14.md), section T020."
    acceptance = "`lake build LeanCategories.Foundation.RankedFinSupp` exits 0 with the nine value theorems; `just test-commit` exits 0."

## Milestone v1.26: Generalized finite support and polynomial module
Deliverable: Finite-valued support rankings, the polynomial module through monomial coordinates, the free commutative algebra property, and the registry publication are complete.
Inspect: `lake env lean LeanCategories/Demo/Polynomials.lean` prints the ℤ and ℤ/2ℤ polynomial tables, including their position-5 examples.
Acceptance: just test-push

### Unit U137: T124
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppDigitUnrankRank.lean
Budget: 1h
Agent: open-standard
- [x] T124 id = "T124"
    order = 136
    prerequisites = []
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T124 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSuppDigit_unrank_rank`. Role: formalization. Agent: open-standard. The function at the position of `f` is `f`. It is part of T024. Full text: [records/units/T124.md](records/units/T124.md)."
    acceptance = "just test-file on RankedSetFinSuppDigitUnrankRank.lean passes, and the check command of the record prints `accepted`."

### Unit U138: T125
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppDigitRankUnrank.lean
Budget: 1h
Agent: open-standard
- [x] T125 id = "T125"
    order = 137
    prerequisites = ["T111", "T112", "T124"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T125 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSuppDigit_rank_unrank`. Role: formalization. Agent: open-standard. The position of the function at position `m` is `m`. It is part of T024. Full text: [records/units/T125.md](records/units/T125.md)."
    acceptance = "just test-file on RankedSetFinSuppDigitRankUnrank.lean passes, and the check command of the record prints `accepted`."

### Unit U139: T126
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfCarrier.lean
Budget: 1h
Agent: open-standard
- [x] T126 id = "T126"
    order = 138
    prerequisites = ["T124", "T125"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T126 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSuppOf_carrier`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfCarrier.lean` proves `RankedSet.finSuppOf_carrier`, a statement of the section T024 of records/v1.14.md. It is part of T024. Full text: [records/units/T126.md](records/units/T126.md)."
    acceptance = "just test-file on RankedSetFinSuppOfCarrier.lean passes, and the check command of the record prints `accepted`."

### Unit U140: T127
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfShape.lean
Budget: 1h
Agent: open-standard
- [x] T127 id = "T127"
    order = 139
    prerequisites = ["T124", "T125", "T126"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T127 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSuppOf_shape`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfShape.lean` proves `RankedSet.finSuppOf_shape`, a statement of the section T024 of records/v1.14.md. It is part of T024. Full text: [records/units/T127.md](records/units/T127.md)."
    acceptance = "just test-file on RankedSetFinSuppOfShape.lean passes, and the check command of the record prints `accepted`."

### Unit U141: T128
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfOmega.lean
Budget: 1h
Agent: open-standard
- [x] T128 id = "T128"
    order = 140
    prerequisites = ["T112", "T124", "T125"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T128 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSuppOf_omega`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfOmega.lean` proves `RankedSet.finSuppOf_omega`, a statement of the section T024 of records/v1.14.md. It is part of T024. Full text: [records/units/T128.md](records/units/T128.md)."
    acceptance = "just test-file on RankedSetFinSuppOfOmega.lean passes, and the check command of the record prints `accepted`."

### Unit U142: T129
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfIndexOfFinite.lean
Budget: 1h
Agent: open-standard
- [x] T129 id = "T129"
    order = 141
    prerequisites = ["T124", "T125"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T129 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.finSuppOf_indexOf_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetFinSuppOfIndexOfFinite.lean` proves `RankedSet.finSuppOf_indexOf_finite`, a statement of the section T024 of records/v1.14.md. It is part of T024. Full text: [records/units/T129.md](records/units/T129.md)."
    acceptance = "just test-file on RankedSetFinSuppOfIndexOfFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U143: T130
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetIndexOfFinSuppOfNthFinite.lean
Budget: 1h
Agent: open-standard
- [x] T130 id = "T130"
    order = 142
    prerequisites = ["T124", "T125"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T130 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `RankedSet.indexOf_finSuppOf_nth_finite`. Role: formalization. Agent: open-standard. The file `LeanCategories/Foundation/RankedFinSupp/Digits/RankedSetIndexOfFinSuppOfNthFinite.lean` proves `RankedSet.indexOf_finSuppOf_nth_finite`, a statement of the section T024 of records/v1.14.md. It is part of T024. Full text: [records/units/T130.md](records/units/T130.md)."
    acceptance = "just test-file on RankedSetIndexOfFinSuppOfNthFinite.lean passes, and the check command of the record prints `accepted`."

### Unit U144: T131
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/FinsuppFiniteIff.lean
Budget: 1h
Agent: open-standard
- [x] T131 id = "T131"
    order = 143
    prerequisites = []
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T131 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `finsupp_finite_iff`. Role: formalization. Agent: open-standard. The finitely supported functions are finitely many exactly in three cases: no index, one value, or finitely many of both. It is part of T024. Full text: [records/units/T131.md](records/units/T131.md)."
    acceptance = "just test-file on FinsuppFiniteIff.lean passes, and the check command of the record prints `accepted`."

### Unit U145: T132
Paths: LeanCategories/Foundation/RankedFinSupp/Digits/FinsuppNatFiniteIff.lean
Budget: 1h
Agent: open-standard
- [x] T132 id = "T132"
    order = 144
    prerequisites = []
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T132 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `finsupp_nat_finite_iff`. Role: formalization. Agent: open-standard. The finitely supported functions on ℕ are finitely many exactly when there is one value. It is part of T024. Full text: [records/units/T132.md](records/units/T132.md)."
    acceptance = "just test-file on FinsuppNatFiniteIff.lean passes, and the check command of the record prints `accepted`."

### Unit U146: T024
Paths: LeanCategories/Foundation/RankedFinSupp.lean, LeanCategories/Foundation/RankedFinSuppTests.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T024 id = "T024"
    order = 145
    prerequisites = ["T020", "dzackgarza/lean-categories#276:T012", "T124", "T125", "T126", "T127", "T128", "T129", "T130", "T131", "T132"]
    requirements = ["FR-010"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Rank the finitely supported functions with values in a finite set. Role: formalization. Items: `046.finite-support-traversal`, `001.finitely-supported-functions`. Agent: frontier. Proves: finite coefficients need another bijection, and exactly these cases give a finite set. Full text: [records/v1.14.md](records/v1.14.md), section T024."
    acceptance = "`lake build LeanCategories.Foundation.RankedFinSupp LeanCategories.Foundation.RankedFinSuppTests` exits 0; `just test-commit` exits 0."

### Unit U147: T167
Paths: LeanCategories/Modules/IndexedFrames/BasedPolynomialFrame.lean
Budget: 1h
Agent: open-standard
- [x] T167 id = "T167"
    order = 146
    prerequisites = []
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T167 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedPolynomial_frame`. Role: formalization. Agent: open-standard. The vector of the basis with the number i is X^i. It is part of T021. Full text: [records/units/T167.md](records/units/T167.md)."
    acceptance = "just test-file on BasedPolynomialFrame.lean passes, and the check command of the record prints `accepted`."

### Unit U148: T168
Paths: LeanCategories/Modules/IndexedFrames/IndexedBasedCarrierSymmApply.lean
Budget: 1h
Agent: open-standard
- [x] T168 id = "T168"
    order = 147
    prerequisites = []
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T168 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `indexedBasedCarrier_symm_apply`. Role: formalization. Agent: open-standard. The element of a family of coefficients is the linear combination of the basis vectors with these coefficients. It is part of T021. Full text: [records/units/T168.md](records/units/T168.md)."
    acceptance = "just test-file on IndexedBasedCarrierSymmApply.lean passes, and the check command of the record prints `accepted`."

### Unit U149: T169
Paths: LeanCategories/Modules/IndexedFrames/BasedCarrierEqIndexed.lean
Budget: 1h
Agent: open-standard
- [x] T169 id = "T169"
    order = 148
    prerequisites = []
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T169 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedCarrier_eq_indexed`. Role: formalization. Agent: open-standard. For the index type Fin n the family of coefficients is the tuple of coefficients. It is part of T021. Full text: [records/units/T169.md](records/units/T169.md)."
    acceptance = "just test-file on BasedCarrierEqIndexed.lean passes, and the check command of the record prints `accepted`."

### Unit U150: T170
Paths: LeanCategories/Modules/IndexedFrames/BasedPolynomialCoefficient.lean
Budget: 1h
Agent: open-standard
- [x] T170 id = "T170"
    order = 149
    prerequisites = []
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T170 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `basedPolynomial_coefficient`. Role: formalization. Agent: open-standard. The coordinate of a polynomial with the number i is its coefficient of X^i. It is part of T021. Full text: [records/units/T170.md](records/units/T170.md)."
    acceptance = "just test-file on BasedPolynomialCoefficient.lean passes, and the check command of the record prints `accepted`."

### Unit U151: T172
Paths: LeanCategories/Foundation/Enumeration/OfSparseCoordinates/CoordSparseFrameEnumerationForget.lean
Budget: 1h
Agent: open-standard
- [x] T172 id = "T172"
    order = 150
    prerequisites = ["T125"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T172 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Coord.sparseFrameEnumeration_forget`. Role: formalization. Agent: open-standard. Without the enumeration the result is the underlying set of the module. It is part of T021. Full text: [records/units/T172.md](records/units/T172.md)."
    acceptance = "just test-file on CoordSparseFrameEnumerationForget.lean passes, and the check command of the record prints `accepted`."

### Unit U152: T173
Paths: LeanCategories/Foundation/Enumeration/OfSparseCoordinates/CoordSparseFrameEnumerationIndex.lean
Budget: 1h
Agent: open-standard
- [x] T173 id = "T173"
    order = 151
    prerequisites = ["T172"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T173 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Coord.sparseFrameEnumeration_index`. Role: formalization. Agent: open-standard. The position of an element is the position of its family of coordinates. It is part of T021. Full text: [records/units/T173.md](records/units/T173.md)."
    acceptance = "just test-file on CoordSparseFrameEnumerationIndex.lean passes, and the check command of the record prints `accepted`."

### Unit U153: T174
Paths: LeanCategories/Foundation/Enumeration/OfSparseCoordinates/CoordSparseFrameEnumerationNth.lean
Budget: 1h
Agent: open-standard
- [x] T174 id = "T174"
    order = 152
    prerequisites = ["T172"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T174 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `Coord.sparseFrameEnumeration_nth`. Role: formalization. Agent: open-standard. The element at a position is the element whose coordinates are the family at this position. It is part of T021. Full text: [records/units/T174.md](records/units/T174.md)."
    acceptance = "just test-file on CoordSparseFrameEnumerationNth.lean passes, and the check command of the record prints `accepted`."

### Unit U154: T021
Paths: LeanCategories/Modules/IndexedFrames.lean, LeanCategories/Foundation/Enumeration/OfCoordinates.lean, LeanCategories/Foundation/Enumeration/OfCoordinatesTests.lean, LeanCategories/All.lean
Budget: 4h
Agent: frontier
- [ ] T021 id = "T021"
    order = 153
    prerequisites = ["T024", "T167", "T168", "T169", "T170", "T172", "T173", "T174"]
    requirements = ["FR-011"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Enumerate the polynomial module through its basis of monomials. Role: formalization. Items: `053.from-basis`, `053.coordinates`, `053.enumeration`, `022.polynomial-ring`. Agent: frontier. Proves: a module that is not finitely generated has the same frame mechanism. Full text: [records/v1.14.md](records/v1.14.md), section T021."
    acceptance = "`lake build LeanCategories.Modules.IndexedFrames LeanCategories.Foundation.Enumeration.OfCoordinatesTests` exits 0. `grep -rlE 'RankedSet|EnumeratedSetCat' LeanCategories/Modules` prints nothing. `just test-commit` exits 0."

### Unit U155: T146
Paths: LeanCategories/Algebra/PolynomialFree/PolynomialHomEquivNatural.lean
Budget: 1h
Agent: open-standard
- [x] T146 id = "T146"
    order = 154
    prerequisites = []
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T146 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `polynomialHomEquiv_natural`. Role: formalization. Agent: open-standard. The equivalence commutes with maps of algebras. It is part of T025. Full text: [records/units/T146.md](records/units/T146.md)."
    acceptance = "just test-file on PolynomialHomEquivNatural.lean passes, and the check command of the record prints `accepted`."

### Unit U156: T147
Paths: LeanCategories/Algebra/PolynomialFree/PolynomialUnique.lean
Budget: 1h
Agent: open-standard
- [x] T147 id = "T147"
    order = 155
    prerequisites = []
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T147 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `polynomial_unique`. Role: formalization. Agent: open-standard. A commutative algebra with an element that has this property is K[x], in one way. It is part of T025. Full text: [records/units/T147.md](records/units/T147.md)."
    acceptance = "just test-file on PolynomialUnique.lean passes, and the check command of the record prints `accepted`."

### Unit U157: T171
Paths: LeanCategories/Algebra/PolynomialModule/PolynomialModuleBased.lean
Budget: 1h
Agent: open-standard
- [x] T171 id = "T171"
    order = 156
    prerequisites = []
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T171 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `polynomial_module_based`. Role: formalization. Agent: open-standard. The module of the algebra K[x] is the module with the basis of monomials. It is part of T025. Full text: [records/units/T171.md](records/units/T171.md)."
    acceptance = "just test-file on PolynomialModuleBased.lean passes, and the check command of the record prints `accepted`."

### Unit U158: T025
Paths: LeanCategories/Algebra/PolynomialFree.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T025 id = "T025"
    order = 157
    prerequisites = ["T021", "T146", "T147", "T171"]
    requirements = ["FR-015"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Prove that K[x] is the free commutative algebra on one element. Role: formalization. Items: `022.polynomial-ring`. Agent: frontier. Proves: the polynomial ring is determined by its maps, and its basis is a consequence. Full text: [records/v1.14.md](records/v1.14.md), section T025."
    acceptance = "`lake build LeanCategories.Algebra.PolynomialFree` exits 0 with the two values and the example of non-commuting matrices; `just test-commit` exits 0."

### Unit U159: T022
Paths: LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/Catalogue/Semantics/Modules/Frames.lean, LeanCategories/Catalogue/Semantics/Enumeration/OfCoordinates.lean, LeanCategories/Catalogue/Semantics/Modules/FramesTests.lean, LeanCategories/Demo/Polynomials.lean, LeanCategories/All.lean, docs/releases/v1.26.md
Budget: 3h
Agent: frontier
- [ ] T022 id = "T022"
    order = 158
    prerequisites = ["T025"]
    requirements = ["FR-010", "FR-011", "FR-015"]
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Register the finite-support ranking and the polynomial frame and publish. Role: formalization. Items: `046.finite-support-traversal`, `053.enumeration`, `022.polynomial-ring`. Agent: frontier. Proves: the infinite frame uses the published vocabulary without a new kind of row. Full text: [records/v1.14.md](records/v1.14.md), section T022."
    acceptance = "`lake env lean LeanCategories/Demo/Polynomials.lean` prints the text above;\n`lake exe cas-catalogue-routes --all` exits 0 and its last line is `result: 0 unanswered, 0 coherence equations open`; `lake exe cas-catalogue-snapshot | grep -cE '(ranked_finsupp|sparse_frame_enumeration|based_module_indexed\\.polynomials)'` prints a number that is at least 3; `just test-push` exits 0; the acceptance recipe of the milestone, `just test-ci`, exits 0."

## Milestone v1.17: The traversal of the rationals
Deliverable: A published bijection between ℚ and ℕ given by counting codes, with the first positions proved.
Inspect: `lake env lean LeanCategories/Demo/Rationals.lean` prints the first eight rationals and invalid codes.
Acceptance: just test-push

### Unit U160: T133
Paths: LeanCategories/Foundation/RankedRationals/RatCodeInjective.lean
Budget: 1h
Agent: open-standard
- [x] T133 id = "T133"
    order = 159
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T133 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratCode_injective`. Role: formalization. Agent: open-standard. Two rationals with the same code are equal. It is part of T018. Full text: [records/units/T133.md](records/units/T133.md)."
    acceptance = "just test-file on RatCodeInjective.lean passes, and the check command of the record prints `accepted`."

### Unit U161: T134
Paths: LeanCategories/Foundation/RankedRationals/IsRatCodeIff.lean
Budget: 1h
Agent: open-standard
- [x] T134 id = "T134"
    order = 160
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T134 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `isRatCode_iff`. Role: formalization. Agent: open-standard. The condition `IsRatCode` describes exactly the codes. It is part of T018. Full text: [records/units/T134.md](records/units/T134.md)."
    acceptance = "just test-file on IsRatCodeIff.lean passes, and the check command of the record prints `accepted`."

### Unit U162: T135
Paths: LeanCategories/Foundation/RankedRationals/EncodeRat.lean
Budget: 1h
Agent: open-standard
- [x] T135 id = "T135"
    order = 161
    prerequisites = []
    requirements = []
    evidence = {"pending": "the commit that implements T135 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `encode_rat`. Role: formalization. Agent: open-standard. The code is the one of Mathlib. It is part of T018. Full text: [records/units/T135.md](records/units/T135.md)."
    acceptance = "just test-file on EncodeRat.lean passes, and the check command of the record prints `accepted`."

### Unit U163: T136
Paths: LeanCategories/Foundation/RankedRationals/Decode₂RatIsSome.lean
Budget: 1h
Agent: open-standard
- [x] T136 id = "T136"
    order = 162
    prerequisites = ["T135"]
    requirements = []
    evidence = {"pending": "the commit that implements T136 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `decode₂_rat_isSome`. Role: formalization. Agent: open-standard. Mathlib decodes exactly the codes. It is part of T018. Full text: [records/units/T136.md](records/units/T136.md)."
    acceptance = "just test-file on Decode₂RatIsSome.lean passes, and the check command of the record prints `accepted`."

### Unit U164: T137
Paths: LeanCategories/Foundation/RankedRationals/InfiniteIsRatCode.lean
Budget: 1h
Agent: open-standard
- [x] T137 id = "T137"
    order = 163
    prerequisites = ["T133", "T134"]
    requirements = []
    evidence = {"pending": "the commit that implements T137 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `infinite_isRatCode`. Role: formalization. Agent: open-standard. There are infinitely many codes. It is part of T018. Full text: [records/units/T137.md](records/units/T137.md)."
    acceptance = "just test-file on InfiniteIsRatCode.lean passes, and the check command of the record prints `accepted`."

### Unit U165: T138
Paths: LeanCategories/Foundation/RankedRationals/RatRankingRank.lean
Budget: 1h
Agent: open-standard
- [x] T138 id = "T138"
    order = 164
    prerequisites = ["T133", "T134", "T137"]
    requirements = []
    evidence = {"pending": "the commit that implements T138 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratRanking_rank`. Role: formalization. Agent: open-standard. The position of a rational is the number of codes below its code. It is part of T018. Full text: [records/units/T138.md](records/units/T138.md)."
    acceptance = "just test-file on RatRankingRank.lean passes, and the check command of the record prints `accepted`."

### Unit U166: T139
Paths: LeanCategories/Foundation/RankedRationals/RatCodeUnrank.lean
Budget: 1h
Agent: open-standard
- [x] T139 id = "T139"
    order = 165
    prerequisites = ["T133", "T134", "T137"]
    requirements = []
    evidence = {"pending": "the commit that implements T139 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratCode_unrank`. Role: formalization. Agent: open-standard. The code of the rational at position n is the n-th code. It is part of T018. Full text: [records/units/T139.md](records/units/T139.md)."
    acceptance = "just test-file on RatCodeUnrank.lean passes, and the check command of the record prints `accepted`."

### Unit U167: T140
Paths: LeanCategories/Foundation/RankedRationals/RatRankingEqCard.lean
Budget: 1h
Agent: open-standard
- [x] T140 id = "T140"
    order = 166
    prerequisites = ["T133", "T134", "T137", "T138"]
    requirements = []
    evidence = {"pending": "the commit that implements T140 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratRanking_eq_card`. Role: formalization. Agent: open-standard. The position of a rational is the number of smaller numbers that Mathlib decodes. It is part of T018. Full text: [records/units/T140.md](records/units/T140.md)."
    acceptance = "just test-file on RatRankingEqCard.lean passes, and the check command of the record prints `accepted`."

### Unit U168: T141
Paths: LeanCategories/Foundation/RankedRationals/RatRankingZero.lean
Budget: 1h
Agent: open-standard
- [x] T141 id = "T141"
    order = 167
    prerequisites = ["T133", "T134", "T137"]
    requirements = []
    evidence = {"pending": "the commit that implements T141 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratRanking_zero`. Role: formalization. Agent: open-standard. 0 has position 0. It is part of T018. Full text: [records/units/T141.md](records/units/T141.md)."
    acceptance = "just test-file on RatRankingZero.lean passes, and the check command of the record prints `accepted`."

### Unit U169: T142
Paths: LeanCategories/Foundation/RankedRationals/RatRankingNegOne.lean
Budget: 1h
Agent: open-standard
- [x] T142 id = "T142"
    order = 168
    prerequisites = ["T133", "T134", "T137"]
    requirements = []
    evidence = {"pending": "the commit that implements T142 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratRanking_neg_one`. Role: formalization. Agent: open-standard. -1 has position 1. It is part of T018. Full text: [records/units/T142.md](records/units/T142.md)."
    acceptance = "just test-file on RatRankingNegOne.lean passes, and the check command of the record prints `accepted`."

### Unit U170: T143
Paths: LeanCategories/Foundation/RankedRationals/RatRankingNegHalf.lean
Budget: 1h
Agent: open-standard
- [x] T143 id = "T143"
    order = 169
    prerequisites = ["T133", "T134", "T137"]
    requirements = []
    evidence = {"pending": "the commit that implements T143 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratRanking_neg_half`. Role: formalization. Agent: open-standard. -1/2 has position 2. It is part of T018. Full text: [records/units/T143.md](records/units/T143.md)."
    acceptance = "just test-file on RatRankingNegHalf.lean passes, and the check command of the record prints `accepted`."

### Unit U171: T144
Paths: LeanCategories/Foundation/RankedRationals/RatRankingOne.lean
Budget: 1h
Agent: open-standard
- [x] T144 id = "T144"
    order = 170
    prerequisites = ["T133", "T134", "T137"]
    requirements = []
    evidence = {"pending": "the commit that implements T144 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratRanking_one`. Role: formalization. Agent: open-standard. 1 has position 3. It is part of T018. Full text: [records/units/T144.md](records/units/T144.md)."
    acceptance = "just test-file on RatRankingOne.lean passes, and the check command of the record prints `accepted`."

### Unit U172: T145
Paths: LeanCategories/Foundation/RankedRationals/RatRankingHalf.lean
Budget: 1h
Agent: open-standard
- [x] T145 id = "T145"
    order = 171
    prerequisites = ["T133", "T134", "T137"]
    requirements = []
    evidence = {"pending": "the commit that implements T145 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `ratRanking_half`. Role: formalization. Agent: open-standard. 1/2 has position 4. It is part of T018. Full text: [records/units/T145.md](records/units/T145.md)."
    acceptance = "just test-file on RatRankingHalf.lean passes, and the check command of the record prints `accepted`."

### Unit U173: T018
Paths: LeanCategories/Foundation/RankedRationals.lean, LeanCategories/Catalogue/Semantics/Foundation/RankedConstructions.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T018 id = "T018"
    order = 172
    prerequisites = ["T002", "T008", "dzackgarza/lean-categories#264:T022", "T133", "T134", "T135", "T136", "T137", "T138", "T139", "T140", "T141", "T142", "T143", "T144", "T145"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Define the ranking of the rationals and prove its first values. Role: formalization. Items: `046.rationals-traversal`, `046.nth`, `046.rank`. Agent: frontier. Proves: a new enumerated object is added without a change to the traversal of products. Full text: [records/v1.17.md](records/v1.17.md), section T018."
    acceptance = "- `just test-file LeanCategories/Foundation/RankedRationals.lean` exits 0 without a warning.\n- `just test-commit` exits 0 on the staged files."

### Unit U174: T019
Paths: LeanCategories/Demo/Rationals.lean, docs/releases/v1.17.md
Budget: 1h
Agent: weaker
- [ ] T019 id = "T019"
    order = 173
    prerequisites = ["T018"]
    requirements = []
    evidence = {"pending": "Output of the acceptance commands at the commit of this task."}
    goals = []
    description = "Publish the ranked rationals. Role: formalization. Items: `046.rationals-traversal`. Agent: weaker. Proves: the ranked rationals can be used by other repositories and change no earlier row. Full text: [records/v1.17.md](records/v1.17.md), section T019."
    acceptance = "- `lake env lean LeanCategories/Demo/Rationals.lean` prints the text above.\n- `lake exe cas-catalogue-snapshot > .tmp-new.json && python3 tests/Registry/check_additive.py docs/transport/base-A.snapshot.json .tmp-new.json` exits 0 and prints a line that starts with `additive:`.\n- `lake exe cas-catalogue-snapshot | grep -c 'obj.enumerated_sets.ranked_rationals'` prints a positive number.\n- `just test-push` exits 0."

<!-- itree-task-document:v1:end -->
