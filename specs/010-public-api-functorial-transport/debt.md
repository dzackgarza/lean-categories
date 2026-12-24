# Debt: feature 010

Review findings that hold no loop open, per the workflow runbook's *Review findings* disposition. Each row names its owner.

| Finding | Consequence | Owner |
|---|---|---|
| ai-review-ci feature 000, spec.md, plan.md and research.md, says that T014 completes the adoption of recorded checks before the mathematical T001 (run 8b2d8cc9 analysis 1, D2). T014 is in version 2 and T001 has no such prerequisite. | Only the prose of a consumer: tasks.md here decides the order, and T001 waits for T042 only. | ai-review-ci planning. |

Settled: N3 and the edge of D2 (cas-dsl has neither the sentence in T171 nor the edge any more), D4 (plan.md has no sentence on first-unchecked selection), D5 (T016 lists T023 only), O1 (T026, T028, T029 and T031 to T033 follow the mathematics that they use at the end of version 2; T030 is in version 3 and T034 in version 4), O5 (FR-011 requires T042) and D3 (the header of tasks.md states the order of pushes that the workflow follows: it holds a milestone back only while a unit of it is unfinished).
