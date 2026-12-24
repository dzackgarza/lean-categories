# Reconstruction of the assignment

Sources read: original-request.md; request.json; lean-categories at cddca42b8f434c2c38348e6705630a027a2d2f2e (AGENTS.md; specs/010-public-api-functorial-transport/tasks.md; records/v1.1.md); dzackgarza/ai at 146fb3ac, spec-kit/workflows/README.md, section "Systemic investigation and repair commissions" (lines 588-634).

## The product assignment that the investigation serves

R1. Implement feature 010 (public API functorial transport, lean-categories#264), which cas-dsl consumes, by the repository's spec, tasks and AGENTS.md. Locator: original-request.md, "Original request".

R2. The plan of feature 010 is the records in specs/010-public-api-functorial-transport/records; tasks.md is generated from them. One task per unit, one commit per task in record order, one push at the end of each milestone, after `just test-push` has passed. Locators: original-request.md, Corrections, first item; tasks.md line 3; AGENTS.md "Size of the work".

R3. The records of T001-T003 are not changed by this work. Locator: original-request.md, Corrections, second item.

R4. Landing order: T041, T042, T040, then T001 onward (tasks.md order fields 0..13 give T041, T042, T040, T001-T008, T024, T025, then T011 in milestone v1.3b). Locators: original-request.md, Corrections, fourth item; tasks.md lines 11-181.

R5. T041: adapt the last two examples of LeanCategories/Catalogue/Semantics/Algebra/MonoidOperationsTests.lean to `Aut` being a structure (`Aut.of`, `.asIso`) at the pinned Mathlib; acceptance is `just test-file` on that file exits 0, the LeanCategories diff names only that file, and `just test-commit` exits 0. Locators: records/v1.1.md "T041" (Write, Accept); tasks.md Unit 1.

R6. T042: replace the `test-push` script in justfile so that all outgoing modules and direct importers are built by one `lake build`, files outside the library are elaborated with `lake lean`, the `lean-no-sorry` line and the 600 s limit stay; acceptance includes one `test-push: compile ` line for Catalogue/Id.lean naming it and its direct importers once each, and failing runs for the four listed faulty commits. Locators: records/v1.1.md "T042" (Write, Accept); tasks.md Unit 2; original-request.md, Corrections, third item.

R7. Anything a unit needs that is not in place becomes its own step or a task routed to the owning repository, never a reported blocker. Locator: original-request.md, "Original request"; AGENTS.md "Reporting a defect".

R8. Commit directly to main; no pull requests, no upstream PRs (fork or absorb). Locator: original-request.md, "Original request".

R9. Verify by running builds and checks within their duration; a run that ends with `No result` hit its limit and is not evidence. Locators: original-request.md, "Original request"; AGENTS.md "Size of the work".

## The investigation route this review covers

R10. Start owner-sdd for T041; if the start stops at a missing commission, take the route that the refusal names, with fresh agents as reviewers. The refusal named `speckit-flow start --workflow systemic-investigation dzackgarza/lean-categories#264`. Locators: original-request.md, Corrections, fifth item, and "Refusal that started this investigation".

R11. Implementation routes, `owner-sdd` execute among them, require a matching valid commission; an uncommissioned issue takes the investigation route. The investigation writes typed incident, configuration, claim and owner records from raw evidence; a predicate-unsettled case gets an independent causal assessment before any commission; `commission-owner` then seals a commission for the exact owner, assignment, route and delivery. When tasks.md links the issue, one commission naming the issue and several tasks admits each run of those tasks in its workflow. Locator: ai@146fb3ac spec-kit/workflows/README.md, "Systemic investigation and repair commissions".

R12. This causal phase must therefore establish, from evidence and with rivals eliminated, the cause of the missing behavior and its structural owner, so that the commission can name the owner (tasks.md of feature 010) and the assignment (T041, T042, then the remaining units in order). The review question for it is CAU-01: whether the premises, live rival explanations, predictions, discriminating observations and eliminations in causal-record.json support the conclusion and owner in request.json, with every cited evidence locator read, and no contradicted or symptom-only owner. Locators: policies.json CAU-01; request.json "claim" and "owner".
