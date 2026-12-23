# Debt: feature 010

Review findings that hold no loop open, per the workflow runbook's *Review findings* disposition. Each row names its owner.

| Finding | Consequence | Owner |
|---|---|---|
| cas-dsl [0c67913 tasks.md](https://github.com/dzackgarza/cas-dsl/blob/0c67913/specs/001-categorical-research-language/tasks.md) T171 says lean-categories feature010 T014 completes recorder adoption before mathematical T001 (run 8b2d8cc9 plan review 2, N3). | Stale prose in a consumer; T001 here has no prerequisites. | cas-dsl planning ([cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2)). |
| cas-dsl [`core-dependencies.dot`](https://github.com/dzackgarza/cas-dsl/blob/a733e94c91436a0536306de3338f32952aab20d6/specs/001-categorical-research-language/core-dependencies.dot) has the edge `f_first_recording -> f_initial` (T014 before T001–T008) and lacks ai feature000 T004 → T014; ai-review-ci feature000 T009 (main 440e53d) says T014 completes before mathematical T001 (run 8b2d8cc9 analysis 1, D2). | Readers of the cited graph and of QC T009 take T001 to wait for T014; this list imports only edges that pass through another repository's task, so dispatch here is unaffected. | cas-dsl planning ([cas-dsl#2](https://github.com/dzackgarza/cas-dsl/issues/2)); ai-review-ci planning ([ai-review-ci#573](https://github.com/dzackgarza/ai-review-ci/issues/573)). |
| plan.md *Owner task dispatch* says first-unchecked Unit selection is not the dispatcher for bound research assignments, while tasks.md's header names `speckit-flow assign` (analysis 1, D4). | Wording only: exact-ID assignment respects the same prerequisites. | This feature's next planning revision. |
| T016 lists T012 and T013, which its description does not name as inputs; both are already implied through T023 (analysis 1, D5). | None for dispatch order. | This feature's next planning revision. |
