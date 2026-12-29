# Tasks for catalogue inputs for the computer-algebra roadmap [dzackgarza/lean-categories#248](https://github.com/dzackgarza/lean-categories/issues/248)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `001-catalogue-inputs-for-the-cas`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v0.1: Edit a declaration and trace the feedback to the exact source
Deliverable: A contributor can inspect an edit in a resident session, profile the check and compare the results for two packages.
Inspect: Run just --list and follow the logs, timings, probe results and second-package example under docs/evidence/issue-248-fast-rich-feedback/.
Acceptance: just test-ci

### Unit U01: T001
Paths: justfile, scripts/build-timing.sh, scripts/lean-admission.sh
Budget: 2h
Agent: standard
- [x] T001 id = "T001"
    order = 0
    prerequisites = []
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "673eacb20ae1cdb681f0b9cf86e4ff2b9ce4d158", "url": "https://github.com/dzackgarza/lean-categories/commit/673eacb20ae1cdb681f0b9cf86e4ff2b9ce4d158"}]}
    goals = []
    description = "Add the recipe `loop` (`just loop MODULE …`): it builds the imports of each module, elaborates the module afresh through the shared admission slot and stops at the first error. `just test-file` is the public recipe for one file; it takes the same slot and a time limit of 60 s from `LEAN_TEST_TIMEOUT` that includes the wait."
    acceptance = "just loop on LeanCategories/Catalogue/Registry/OperationBindingTests.lean ends in less than 300 s with the shared cache; after an edit of an imported module the same command rebuilds that module first."

### Unit U02: T002
Paths: justfile, scripts/build-timing.sh
Budget: 2h
Agent: standard
- [x] T002 id = "T002"
    order = 1
    prerequisites = ["T001"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "210f9ebc277b255c2e45dad7d063a2da687e0442", "url": "https://github.com/dzackgarza/lean-categories/commit/210f9ebc277b255c2e45dad7d063a2da687e0442"}]}
    goals = []
    description = "Write a durable log of each run of `just loop` and `just test` to `build-logs/<commit>-<start time>.log`."
    acceptance = "After a run the log holds every elaborated module and its messages."

### Unit U03: T003
Paths: scripts/build-timing.sh, .gitignore, docs/build-timings.md
Budget: 2h
Agent: standard
- [x] T003 id = "T003"
    order = 2
    prerequisites = ["T002"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "585614495911dff5537a00185a3eb0394594e90b", "url": "https://github.com/dzackgarza/lean-categories/commit/585614495911dff5537a00185a3eb0394594e90b"}]}
    goals = []
    description = "Record the environment (toolchain, Mathlib revision, host) and the module list in each timing record, record `just loop` as well, and track `build-timings/` in Git."
    acceptance = "One committed record per run holds run, revision, environment and input."

### Unit U11: T342
Paths: scripts/beam-loop.sh, scripts/setup-beam.sh, justfile
Budget: 2h
Agent: standard
- [x] T342 id = "T342"
    order = 3
    prerequisites = ["T001"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Add the Beam session script, the installation script of the `lean-beam` skill and the recipes `doctor`, `beam` and `check-file` (issue #248). The session runs in the foreground and stops with its caller; T364 replaces this lifecycle."
    acceptance = "just doctor reports toolchain, cache, resources and Beam; just beam doctor --json and just beam status run in the workspace; setup refuses a raw MCP registration."

### Unit U12: T343
Paths: scripts/beam_probe.py, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 2h
Agent: standard
- [x] T343 id = "T343"
    order = 4
    prerequisites = ["T342"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Add the probe script that prints one JSON result with a class for each outcome, and record inspection, one successful and one failed probe, invalidation after an edit and refresh of an importer. T350 and T601 record several alternatives at one version; T357 records source and reuse."
    acceptance = "The records show real module names, versions, goals and diagnostics, one failed and one successful probe and the result of the unchanged importer; every handle is released."

### Unit U13: T344
Paths: justfile, scripts/build-timing.sh
Budget: 2h
Agent: standard
- [x] T344 id = "T344"
    order = 5
    prerequisites = ["T001"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Add the recipes `profile`, `imports`, `lint`, `test-commit` and `test-push`; `imports` runs `lake shake --explain` without `--fix`."
    acceptance = "Each recipe runs on a real module and writes a log; test-ci stays the full gate."

### Unit U14: T345
Paths: docs/beam-feedback.md, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 2h
Agent: standard
- [x] T345 id = "T345"
    order = 6
    prerequisites = ["T343", "T344"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Record the time from an edit to its first diagnostic and to the end of the check, with source, dependency, toolchain, platform and option values, for one edit of a definition and one repair of a proof."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/acceptance-22b20c24.md names the unchanged importer and the negative controls and separates setup from edit time."

### Unit U15: T346
Paths: docs/beam-feedback.md, specs/001-catalogue-inputs-for-the-cas/quickstart.md
Budget: 2h
Agent: standard
- [x] T346 id = "T346"
    order = 7
    prerequisites = ["T342"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Document work with a second package that imports this one with the same toolchain and store; the gates of this repository do not depend on it."
    acceptance = "The documented command checks a changed declaration against the package consumer-workspace/ (exit 0); just test-ci runs without it."

### Unit U16: T347
Paths: specs/001-catalogue-inputs-for-the-cas/**
Budget: 2h
Agent: standard
- [x] T347 id = "T347"
    order = 8
    prerequisites = ["T343", "T344"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Update the records of this feature so that they name the feedback recipes and their evidence."
    acceptance = "The records name commands that exist in justfile."

### Unit U17: T348
Paths: docs/evidence/issue-248-fast-rich-feedback/**
Budget: 2h
Agent: standard
- [x] T348 id = "T348"
    order = 9
    prerequisites = ["T345", "T346", "T347"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "ea32dc76034a42254990c6e51996258e39613ad6", "url": "https://github.com/dzackgarza/lean-categories/commit/ea32dc76034a42254990c6e51996258e39613ad6"}]}
    goals = []
    description = "Verify and publish the feedback tools of issue #248."
    acceptance = "The commit is on main; docs/evidence/issue-248-fast-rich-feedback/ holds the recorded outputs of the gates."

## Milestone v0.2: Name the objects in a finite diagram
Deliverable: A finite limit or colimit describes each vertex of the indexing shape by name.
Inspect: Compare LimitEntry.objectNames with the objects of each finite shape in the registration tests.
Acceptance: just test-ci

### Unit U05: T030
Paths: plan.md
Budget: 2h
Agent: standard
- [x] T030 id = "T030"
    order = 10
    prerequisites = []
    requirements = ["FR-014"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3970e0111b4a7c7e385531ba77b46d38b9d3fd03", "url": "https://github.com/dzackgarza/lean-categories/commit/3970e0111b4a7c7e385531ba77b46d38b9d3fd03"}]}
    goals = []
    description = "Record the search for the names of finite shapes (issue #187) in the issue: [record](https://github.com/dzackgarza/lean-categories/issues/187#issuecomment-7364481235)."
    acceptance = "The record names each query, surface and hit."

### Unit U06: T031
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean
Budget: 2h
Agent: standard
- [x] T031 id = "T031"
    order = 11
    prerequisites = ["T030"]
    requirements = ["FR-014"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "8c8e454ae332a5178d95275cace29707f4a742e9", "url": "https://github.com/dzackgarza/lean-categories/commit/8c8e454ae332a5178d95275cace29707f4a742e9"}]}
    goals = []
    description = "Add `LimitEntry.objectNames` and fill it on every limit and colimit row with a finite shape (issue #187, decision D11)."
    acceptance = "In LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean: the leg at one of a pullback is the leg at WalkingCospan.one; a name outside the shape is refused."

## Milestone v0.3: Resolve multiplication and addition throughout the algebra tower
Deliverable: The actions inherited from magmas and additive magmas agree with those of the higher structures.
Inspect: Compare the operation bindings in LeanCategories/Catalogue/Registry/OperationBindingTests.lean.
Acceptance: just test-ci

### Unit U07: T004
Paths: plan.md
Budget: 2h
Agent: standard
- [x] T004 id = "T004"
    order = 12
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "a881c204a61a77af9f70dee599e42ed4e140f194", "url": "https://github.com/dzackgarza/lean-categories/commit/a881c204a61a77af9f70dee599e42ed4e140f194"}]}
    goals = []
    description = "Record the search for the operations of the algebra tower (issue #193) in the issue."
    acceptance = "The record names each query, surface and hit."

### Unit U08: T005
Paths: LeanCategories/Catalogue/Semantics/Algebra/**, LeanCategories/Catalogue/Registry/OperationBindingTests.lean
Budget: 2h
Agent: standard
- [x] T005 id = "T005"
    order = 13
    prerequisites = ["T004"]
    requirements = ["FR-001"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "6fc0a7de1d9d90849a682cf7097f34cb8d9eab54", "url": "https://github.com/dzackgarza/lean-categories/commit/6fc0a7de1d9d90849a682cf7097f34cb8d9eab54"}]}
    goals = []
    description = "Declare `op.magmas.mul` and `op.additive_magmas.add`; make every row of monoids, semigroups, groups, semirings, rings and modules a restriction of them with its agreement theorem; register the structural functors additive monoids → additive semigroups → additive magmas → sets and semirings → additive commutative monoids; add the negation row at `cat.additive_groups`; add `cell.rings.additive_monoid.routes`; give `cat.magmaswithtwooperations` its two magmas (issue #193, decision D1)."
    acceptance = "In LeanCategories/Catalogue/Registry/OperationBindingTests.lean: on ℤ the product resolves to op.magmas.mul at the multiplicative magma of ℤ; no composite of functors gives a product to an additive group; cat.additive_magmas and cat.additive_semigroups reach cat.sets."

## Milestone v0.4: Compute direct and inverse images of subsets
Deliverable: The power-set operations include membership, extent and transpose. Both catalogue test modules load with their declarations.
Inspect: Check the image and transpose equations in PowerSetsTests.lean and the finite-order examples imported with it.
Acceptance: just test-ci

### Unit U09: T012
Paths: plan.md
Budget: 2h
Agent: standard
- [x] T012 id = "T012"
    order = 14
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "6a8373cbbc48f0019c619458d15a45c8c5145de2", "url": "https://github.com/dzackgarza/lean-categories/commit/6a8373cbbc48f0019c619458d15a45c8c5145de2"}]}
    goals = []
    description = "Record the search for power sets (issue #191) in the issue: [record](https://github.com/dzackgarza/lean-categories/issues/191#issuecomment-7452166072)."
    acceptance = "The record names each query, surface and hit."

### Unit U10: T013
Paths: LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean, LeanCategories/Catalogue/Semantics/Foundation/Subsets.lean, LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean, LeanCategories/Catalogue/Semantics/Foundation/PowerSetsTests.lean
Budget: 2h
Agent: standard
- [x] T013 id = "T013"
    order = 15
    prerequisites = ["T012"]
    requirements = ["FR-005"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "256093958a0409e806838fb262bb510a24b78395", "url": "https://github.com/dzackgarza/lean-categories/commit/256093958a0409e806838fb262bb510a24b78395"}]}
    goals = []
    description = "Register membership, extent, direct image, inverse image and transpose of power sets, with the inverse laws and the naturality of the transpose, the adjunction of direct and inverse image, the image factorization and the theorem `member_extent_contains` (issue #191, decision D5)."
    acceptance = "In LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean, for the map f = 0 from Fin 2 to Fin 1, A = {0} and B = Fin 1: 1 is not in A, f[A] = Fin 1, the inverse image of B is Fin 2; the images of n ↦ 2n and n ↦ −2n agree and differ from the image of n ↦ 2n + 1."

### Unit U04: T084
Paths: LeanCategories/Catalogue.lean, LeanCategories/Catalogue/Semantics/Foundation/PowerSetsTests.lean, LeanCategories/Catalogue/Semantics/Foundation/FiniteOrdersTests.lean
Budget: 2h
Agent: standard
- [x] T084 id = "T084"
    order = 16
    prerequisites = []
    requirements = ["FR-052"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "c98f0b8225b683cf93afb44876b81510fa3ad10f", "url": "https://github.com/dzackgarza/lean-categories/commit/c98f0b8225b683cf93afb44876b81510fa3ad10f"}]}
    goals = []
    description = "Import the two test modules in `Catalogue.lean` and repair what they report (decision D29)."
    acceptance = "Both modules are in the import closure of Catalogue.lean, which just test builds."

## Milestone v2.4: Inspect successive library edits in one resident Lean session
Deliverable: a Beam owner that starts once behind the shared admission slot, stays warm over many edits and is released with a record
Inspect: just beam serve in one terminal, just beam status and two just beam run-at calls in another, then stop the owner and read the release line that the admission record holds
Acceptance: just test-push

### Unit U18: T364
Paths: scripts/beam-loop.sh, scripts/beam-release-workspace.sh, docs/beam-feedback.md, tests/test_lean_admission.py
Budget: 4h
Agent: standard
- [ ] T364 id = "T364"
    order = 17
    prerequisites = ["T342"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T364 and the passing recipes of its acceptance"}
    goals = []
    description = "Replace the foreground Beam session that ends with its caller by one resident admitted owner per workspace (issue #248, FR-053a, plan D-52.1). In `scripts/beam-loop.sh`: (1) `serve` acquires the shared admission slot once, records `acquired_ms`, and does not `exec` past the wrapper, so that on settlement or workspace stop it writes the release timestamp with `status=0` and removes its `$lock.owner` marker. (2) Every other subcommand attaches to the running owner; none starts a server for one operation. (3) The caller writes source edits to disk; the owner only synchronizes, checkpoints and refreshes. (4) A second owner for the same workspace and a raw `lean-beam serve` are refused with a nonzero status and a message that names the running owner. (5) Toolchain, store and readiness checks run only when their inputs changed, not before every operation. Document the life cycle in `docs/beam-feedback.md`."
    acceptance = "A recorded session in docs/evidence/issue-248-fast-rich-feedback/runs/ shows one owner start, two client operations with the same owner process id, an edit by the caller followed by sync, checkpoint and refresh, and a release line with status=0. A second serve in the same workspace exits nonzero and starts no process. The focused tests of tests/test_lean_admission.py pass under just test-commit."

### Unit U19: T600
Paths: scripts/beam-loop.sh, scripts/beam_probe.py, docs/beam-feedback.md, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T600 id = "T600"
    order = 18
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T600 and the passing recipes of its acceptance"}
    goals = []
    description = "Handle worker loss and refused checkpoints by the reported cause (issue #248, FR-053a, FR-053c, plan D-52.1). For an explicit `workerExited` or `workerCrashed` reply act on `error.data.recovery.kind`: `sync` reopens the affected `uri`; `newHelper` inspects the save state before a save is repeated; `newBackend` creates a new backend after the confirmed exit and does not report the failed request as finished; `restartWorkspace` stops the owner, records the release and admits a new owner only after cleanup is confirmed. A crash without a reply has no kind: stop and confirm cleanup. A `documentClosing` refusal is reported and never bypassed; `saved`, `operation_response` and the original error data are kept with their phase. Checkpoints with nonempty effective `moreLeanArgs` or with `compiler.postponeCompile` end in `saveUnsupportedSetup` before any artifact or trace changes. A save whose loaded import closure changed ends in `saveImportsChanged`, with the module lists `changed_imports` and `unresolved_imports` as given (either may be empty); prior artifacts, the Lake trace and `error.data.sync` are unchanged and the document stays open. The repair is a refresh of the refused target and a second save."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/runs/ holds one recorded reply for each of the four recovery kinds, produced by replaying fixed replies through scripts/beam_probe.py, and one real saveImportsChanged refusal followed by refresh and a successful save of the same target. The artifact and trace hashes before and after the refusal are equal."

### Unit U20: T351
Paths: scripts/beam-loop.sh, scripts/beam_probe.py, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 3h
Agent: standard
- [ ] T351 id = "T351"
    order = 19
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T351 and the passing recipes of its acceptance"}
    goals = []
    description = "Give every wrapper subcommand one status contract (issue #248, FR-053k, plan D-52.2). `check`, `run-at*`, `sync` and `refresh` exit nonzero when the reply has `success: false` or a nonempty list of blocking diagnostics; the default branch of `scripts/beam-loop.sh` no longer calls `exec` without mapping the reply. Read `result.success`, `result.proof_state.goals`, `result.diagnostics.counts` and `items` (with `save_blocking`), `readiness.save_ready`, `readiness.blocking_error_count`, `readiness.blocking_messages`, `error.code` and `error.data`. An open goal is reported separately from semantic success. `scripts/beam_probe.py` classifies `sync` and `refresh` by the same rule."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/runs/ holds eight recorded calls: check, sync, refresh and run-at, each once on a clean document (exit 0) and once on a document with a blocking error (exit nonzero), each with the fields above."

### Unit U21: T350
Paths: scripts/beam-loop.sh, scripts/beam_probe.py, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T350 id = "T350"
    order = 20
    prerequisites = ["T351"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T350 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the inspection matrix on one real catalogue module at the delivered revision (issue #248, FR-053j, plan D-52.3): signature, definitions, references, goals, document symbols, workspace symbols and `todo`. Keep the counts per severity and the items apart from readiness, and record `revision` and `toolchain` in every row. The operations and the wrapper calls are listed in plan D-52.3."
    acceptance = "The signature row contains the universe binders and the instance arguments of the declaration. The references row has a hit outside the range of the declaration. The goals row shows hypotheses and a target. Both symbol rows have entries. The todo row names kind, range and file of a finding in unmodified repository source. A readiness flag alone is not accepted for any row."

### Unit U22: T601
Paths: docs/evidence/issue-248-fast-rich-feedback/**, scripts/beam_probe.py
Budget: 3h
Agent: standard
- [ ] T601 id = "T601"
    order = 21
    prerequisites = ["T350", "T600"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T601 and the passing recipes of its acceptance"}
    goals = []
    description = "Show independent alternatives at one document version (issue #248, FR-053c, FR-053j, plan D-52.3). With the owner of T364 running and one real module synchronized, issue two `run-at` calls one after the other with different payloads, with no update, sync, refresh or save between them. Record for each call the file, the accepted version, the zero-based line and UTF-16 character, the payload, `result.success`, the goals and the messages. Then advance the version by a real edit and repeat one call at the old version. Record the admission entry of the owner, free memory and disk space, and the process list before and after, and the time from the first request to the last result."
    acceptance = "One alternative succeeds and one fails with a Lean error; the call at the old version is refused with contentModified and error.data.reason documentVersionMismatch with the expected, accepted and current versions; the process lists show no second server and no second lake build; the interval is below 600,000 ms."

### Unit U23: T349
Paths: scripts/setup-beam.sh, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 3h
Agent: standard
- [ ] T349 id = "T349"
    order = 22
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T349 and the passing recipes of its acceptance"}
    goals = []
    description = "Install the complete pinned `lean-beam` skill where the agent harness loads it (issue #248, FR-053i, plan D-52.1). `scripts/setup-beam.sh` installs the skill, prints the harness, the resolved skill path and the identity of the bundle, and refuses a raw MCP registration. The script reads the generated configuration of the harness and prints each file that registers a `lean-lsp-mcp` server or instructs an agent to use an `mcp__lean-lsp__` tool; the `ai` repository owns these files and removes the entries in its sources."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/setup-beam-skill.log holds the output of the script and one call of the installed skill on a repository file with the document version and the diagnostics that it returned. The script exits nonzero on a fixture configuration that contains mcp__lean-lsp__ and names the file."

### Unit U24: T352
Paths: docs/evidence/issue-248-fast-rich-feedback/**, docs/beam-feedback.md
Budget: 3h
Agent: standard
- [ ] T352 id = "T352"
    order = 23
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T352 and the passing recipes of its acceptance"}
    goals = []
    description = "Show that a failed cache preparation keeps the certified shared entry (issue #248, FR-053l, plan D-52.4). Run `scripts/cache-get.sh adopt` and `seed` once with an input that fails and show that the marker, the first diagnostic and the nonzero status are kept, that nothing in the store is deleted, and that no unrelated module is elaborated again. Record the key: sources, dependencies, toolchain, platform, effective options. Change one of them and show the affected rebuild; keep all and show the reuse."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/ holds the failure and the reuse of the same entry, and one rebuild that follows a changed identity, each with the complete key."

### Unit U25: T602
Paths: docs/beam-feedback.md, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 2h
Agent: standard
- [ ] T602 id = "T602"
    order = 24
    prerequisites = ["T352"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T602 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the use of the artifact cache of Lake at the pinned toolchain (issue #248, FR-053l, plan D-52.4): `enableArtifactCache`, `LAKE_ARTIFACT_CACHE`, the input to output mapping, restoration on demand, restoration of a package, `restoreAllArtifacts`. Run each operation once against the existing store and the consumer `lean-cas-dsl-leaf-contracts`. The repository keeps its present store; no second cache protocol is added."
    acceptance = "A table in docs/beam-feedback.md has one row per operation with the command, its exit status, the number of restored files and the sentence that states whether the recipes use it."

### Unit U26: T360
Paths: scripts/lean-admission.sh, tests/test_lean_admission.py, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T360 id = "T360"
    order = 25
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T360 and the passing recipes of its acceptance"}
    goals = []
    description = "Make the ordinary time limit of a Lean producer a constant of the script (issue #248, FR-053t, plan D-52.7). `scripts/lean-admission.sh` refuses an ordinary request above 600,000 ms with status 3 before the producer starts, whatever value `LEAN_ADMISSION_MAX_BUDGET_MS` has. A request with `LEAN_ADMISSION_BOUNDARY=delivery` keeps its larger allowance. Add the regression tests with `LEAN_ADMISSION_MAX_BUDGET_MS=3600000`, `LEAN_ADMISSION_BUDGET=1h` and the boundary once `ordinary` and once `delivery`, and record the matrix of requests and statuses."
    acceptance = "The ordinary request ends with status 3 and starts no producer; the delivery request is admitted; a request of 60 s is admitted; docs/evidence/issue-248-fast-rich-feedback/logs/admission-budget-units.log shows the three statuses."

### Unit U27: T605
Paths: scripts/lean-admission.sh, scripts/beam-loop.sh, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 3h
Agent: standard
- [ ] T605 id = "T605"
    order = 26
    prerequisites = ["T360"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T605 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the two witnesses of shared admission (issue #248, FR-053t, plan D-52.14) in `docs/evidence/issue-248-fast-rich-feedback/admission-d01-e02.md`. Every producer record has the `dev:inode` of the lock (`stat -c %d:%i`), `cwd`, `pid`, `revision`, and for the holder the release time and `status=0`. Witness D01: a batch producer in one worktree and a resident owner in another record the same `dev:inode`. Witness E02: a waiter that acquires has `waiter.entry_ms < holder.released_ms ≤ waiter.acquired_ms` and status 0; a waiter that expires has `holder.acquired_ms < waiter.entry_ms`, status 124, `admission_timed_out`, `producer_was_not_started=true` and no `acquired_ms`, and the holder still ends with its successful result."
    acceptance = "The file holds the four records with all fields; a script line in it recomputes the inequalities from the records and prints ok twice."

## Milestone v2.5: Reproduce the build and trust checks for a particular library revision
Deliverable: one evidence file that a reader can follow from the commit to every gate result of issue #248
Inspect: open docs/evidence/issue-248-fast-rich-feedback/final-integration-<rev>.md and run the commands that it lists at that revision
Acceptance: just test-ci

### Unit U28: T353
Paths: justfile, build-timings/**, docs/beam-feedback.md, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 3h
Agent: standard
- [ ] T353 id = "T353"
    order = 27
    prerequisites = ["T351"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T353 and the passing recipes of its acceptance"}
    goals = []
    description = "Record target, profile and lint data in machine-readable form (issue #248, FR-053m, plan D-52.13). (1) `lake query --json` for one real target, with its build behaviour. (2) The profile of one expensive declaration of that target, with elaboration, instance synthesis and unification times read from the cumulative table. (3) A report of the builtin linters of `lake lint` on one module with `--code-quality`. A report that is missing, malformed or truncated is a failure and never counts as no finding. The reading of the report is a function in `scripts/beam_probe.py`."
    acceptance = "Three artifacts are cited in docs/beam-feedback.md. The reader exits nonzero on a missing file, on a truncated file and on a file without the module entry, and prints the number of findings of the complete report."

### Unit U29: T603
Paths: docs/evidence/issue-248-fast-rich-feedback/**, justfile
Budget: 3h
Agent: standard
- [ ] T603 id = "T603"
    order = 28
    prerequisites = ["T353"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T603 and the passing recipes of its acceptance"}
    goals = []
    description = "Run the independent check of the compiled declarations in the sandbox (issue #248, FR-053m, plan D-52.13). The accepted record has `judgement: accepted`, `sandboxed: true`, successful `check_axioms` and `kernel_reports` entries whose axioms are a subset of the three permitted ones, and the exact target, source revision and toolchain. A record with `sandboxed: false` is supporting data only. An operational failure of the sandbox is reported as such and not as a rejection by Lean."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/ holds the record with the fields above for one real target, or the identity of the CI artifact that holds it, and docs/beam-feedback.md cites it."

### Unit U30: T354
Paths: justfile, README.md, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 3h
Agent: standard
- [ ] T354 id = "T354"
    order = 29
    prerequisites = ["T353"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T354 and the passing recipes of its acceptance"}
    goals = []
    description = "Document the recipes and close the public surface (issue #248, FR-053u, FR-053e, plan D-52.9). Every private recipe has a `[doc(\"…\")]` line that states its owner and caller; every alias of a private recipe is private; `README.md` states which caller runs each tier and which recipe delegates to the shared Lean profile. `test-ci` calls the shared profile and keeps the image check and the audits of this repository; the production build comes before the setup of external programs. Run the listing check last and record its output with the version of `just`."
    acceptance = "just --list prints test-file and check-file and no other recipe; the check fails on a fixture justfile with a public alias of a private recipe; docs/evidence/issue-248-fast-rich-feedback/just-privacy.log holds the output for the final justfile."

### Unit U31: T355
Paths: README.md, AGENTS.md
Budget: 1.5h
Agent: standard
- [ ] T355 id = "T355"
    order = 30
    prerequisites = ["T354"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T355 and the passing recipes of its acceptance"}
    goals = []
    description = "Name one ordinary route in the documents for authors (issue #248, FR-053o, plan D-52.10): Beam with `check-file` and `test-file`, `test-prepare` after a changed input, the other tiers at their callers. Remove the instruction in `README.md` to run `just cache` and `just build` before ordinary work."
    acceptance = "grep -nE \"just (cache|build)\" README.md AGENTS.md prints only lines that name the caller of these recipes."

### Unit U32: T358
Paths: LeanCategories/Tools/AxiomAudit.lean, LeanCategories/Tools/AxiomAudit/Core.lean, LeanCategories/All.lean, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T358 id = "T358"
    order = 31
    prerequisites = []
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T358 and the passing recipes of its acceptance"}
    goals = []
    description = "Emit the axiom audit as data over two fixed populations (issue #248, FR-053r, plan D-52.5 and D-52.5a). `LeanCategories/Tools/AxiomAudit/Core.lean` imports only `Lean.Util.CollectAxioms` and `Lean.Elab.Command` and declares `permitted`, `inRejection`, `inCount`, `observedAxioms`, `reject`, `emitSummary`. Rejection covers every constant with prefix `LeanCategories` or `CasCatalogue` and every constant whose defining module is a `LeanCategories` module, recursors included. The count covers the constants of `LeanCategories` modules except `LeanCategories.Tools.*` and recursors; the observed axiom set is taken over the count population. `LeanCategories/Tools/AxiomAudit.lean` keeps its import of `LeanCategories.All` and calls the new module; `just _lean-axiom-audit` stays its caller."
    acceptance = "just _lean-axiom-audit prints one JSON object with revision, count, observed axioms and rejected constants; the rejected list is empty on main; the observed axioms are a subset of propext, Classical.choice and Quot.sound."

### Unit U33: T604
Paths: LeanCategories/Tools/AxiomControls/**, tests/test_axiom_audit.py, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T604 id = "T604"
    order = 32
    prerequisites = ["T358"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T604 and the passing recipes of its acceptance"}
    goals = []
    description = "Write the control modules of the axiom audit (issue #248, FR-053r, plan D-52.5a), none of them imported by `LeanCategories/All.lean`: `ContentClean` (two theorems `True`, no axiom), `ContentPropext` (`(True ∧ True) = True` by `propext`), `ContentViolating` (`axiom NonPermitted : Prop`, `def Carrier : Prop := NonPermitted`), `ContentRecursor` (`inductive Wire : Type | mk : Carrier → Wire`), `OutsidePrefix` (the namespace `PublicContract` with an axiom `OutsideNonPermitted` and `outsideCarrier`), `ToolsViolating` (the namespace `LeanCategories.Tools.AxiomControls` with an axiom and one definition). The negative runner imports the core and the four violating modules, first writes the membership table and then rejects. The complete table (constant, module, kind, axioms, in rejection, in count) is in plan D-52.5a. `tests/test_axiom_audit.py` compares the written table with the one of the plan and runs the parser on a truncated and on an unreadable summary."
    acceptance = "The clean runners exit 0 with axiom sets [] and [propext]; the negative runner writes its table and exits nonzero; Wire.rec and the two Tools constants are rejected and not counted, every other constant of the table is rejected and counted; both damaged summaries are refused."

### Unit U34: T359
Paths: LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T359 id = "T359"
    order = 33
    prerequisites = []
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T359 and the passing recipes of its acceptance"}
    goals = []
    description = "Run `lake shake` on fresh artifacts of `LeanCategories.Catalogue.Semantics.Foundation.Cardinality` and its complete import closure (issue #248, FR-053s, plan D-52.6). For every suggestion write one row: a missing direct import is added by an edit of the import list only; an import that provides an interface, an instance, an attribute, a notation, a registration or a metaprogram stays, with that reason; an unused import without such a reason is removed. State the compilation boundary of the module and its consumers: stable statements below frequently edited consumers, tests and profiling modules separate from production."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/ holds the command, its output and a table with one row and one action per suggestion (an empty output gives an empty table). Every module whose imports changed and one consumer of it pass just check-file."

### Unit U35: T357
Paths: LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T357 id = "T357"
    order = 34
    prerequisites = ["T351"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T357 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the definition edit and the proof repair of the feedback example (issue #248, FR-053q, FR-053d, plan D-52.11). Record the failing control of `cardinality_literal` with its rewrite removed. In `FiniteSubsetLiteralTests.lean` let `expectRefused` report a failed evaluation and an open goal as two different results. Correct the docstring in `Cardinality.lean` that names `Cardinal.mk_fin` where the proof uses `Cardinal.mk_fintype`. Build `CasContract.InterfaceTests` of `lean-cas-dsl-leaf-contracts` against this revision without a replay. The statements stay unchanged; the notions come from Mathlib (`Cardinal.mk_fintype`), and no substitute for the registered cardinality is written."
    acceptance = "The two statements are byte-identical to commit 439a47cc; a test shows both refusal results; the record of the consumer build names its revision and contains compiled, not replayed, modules."

### Unit U36: T356
Paths: docs/evidence/issue-248-fast-rich-feedback/**
Budget: 2h
Agent: standard
- [ ] T356 id = "T356"
    order = 35
    prerequisites = ["T357"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T356 and the passing recipes of its acceptance"}
    goals = []
    description = "Make every retained record support its claim (issue #248, FR-053p, plan D-52.12): remove the empty file `logs/failed-gate-race.err` or fill it from its run, mark a replayed consumer build as a replay, replace the old selector log, give each checkpoint the save event it came from, and mark the export digest and the CI conclusions as externally verified."
    acceptance = "find EVIDENCE -size 0 prints nothing, and every statement in the evidence index names an existing file that contains the stated result."

### Unit U37: T361
Paths: docs/beam-feedback.md, docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T361 id = "T361"
    order = 36
    prerequisites = ["T354", "T360"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T361 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the hooks at their actual callers (issue #248, FR-053n, plan D-52.8 and D-52.9). Install the shared hook of ai-review-ci with its installer; record one `git commit` that runs `test-commit` on the staged index and one `git push` that runs `test-push` on the outgoing commits. The pre-push input is checked: a missing or malformed ref line, an unknown local or remote object and an unusable range each fail with a message before any success is printed; a valid empty range is reported as valid and empty. Record the refusals of the selectors: missing, zero, several files, directory, other extension, comment-only file, untracked Lean file."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/ holds one record per case with its exit status: 0 for the commit, the push and the empty range, nonzero for every refusal."

### Unit U38: T362
Paths: docs/evidence/issue-248-fast-rich-feedback/**
Budget: 4h
Agent: standard
- [ ] T362 id = "T362"
    order = 37
    prerequisites = ["T356", "T361", "T604", "T605", "T602", "T603", "T359", "T355", "T349", "T601"]
    requirements = ["FR-053", "SC-012"]
    evidence = {"pending": "the commit that implements T362 and the passing recipes of its acceptance"}
    goals = []
    description = "Integrate issue #248 at one revision (plan D-52.15). Write `docs/evidence/issue-248-fast-rich-feedback/final-integration-<rev>.md` for `<rev> = git rev-parse HEAD` with the real exit status of: the batch build of the changed `LeanCategories` targets through `scripts/build-timing.sh` under `LEAN_BATCH_BUDGET=600s`; `just test-ci` with its call of the shared Lean profile; the axiom summary of T358; the independent check of T603; the listing check of T354; the build of `CasContract` in `lean-cas-dsl-leaf-contracts` through `scripts/lean-admission.sh`."
    acceptance = "Every command has its exit status, time and output at this revision in the file, and just test-ci exits 0."

### Unit U39: T363
Paths: docs/evidence/issue-248-fast-rich-feedback/**
Budget: 1.5h
Agent: standard
- [ ] T363 id = "T363"
    order = 38
    prerequisites = ["T362"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T363 and the passing recipes of its acceptance"}
    goals = []
    description = "Reconcile the evidence index with the integration record of T362 (issue #248, plan D-52.12). Relabel older records as history; delete none."
    acceptance = "Every row of the index that describes the present state cites the revision of T362."

### Unit U40: T088
Paths: specs/001-catalogue-inputs-for-the-cas/**, docs/beam-feedback.md
Budget: 1h
Agent: standard
- [ ] T088 id = "T088"
    order = 39
    prerequisites = ["T363"]
    requirements = ["FR-053", "SC-012", "SC-014"]
    evidence = {"pending": "the commit that implements T088 and the passing recipes of its acceptance"}
    goals = []
    description = "Close the feedback requirement of issue #248: compare each requirement FR-053a to FR-053u with its record of T349 to T363 and T600 to T605, and write the table requirement, record, file into `docs/beam-feedback.md`."
    acceptance = "The table has 21 rows, FR-053a to FR-053u, each with an existing evidence file whose result supports the requirement."

## Milestone v2.740: Evaluate finite subsets, strings and maps from literals
Deliverable: A literal determines the same values as its explicit construction, including membership and each edge of a function graph.
Inspect: Compare the evaluations and refusals in FiniteSubsetLiteralTests.lean and the literal evidence tests.
Acceptance: just test-ci

### Unit U41: T089
Paths: LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean, LeanCategories/Catalogue/Semantics/Foundation/FiniteObjects.lean, LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetsTests.lean
Budget: 4h
Agent: standard
- [ ] T089 id = "T089"
    order = 40
    prerequisites = ["T012", "T013"]
    requirements = ["FR-054", "SC-011"]
    evidence = {"pending": "the commit that implements T089 and the passing recipes of its acceptance"}
    goals = []
    description = "Finish the finite subset literals (FR-054). In `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean` give `FiniteSubsetLiterals.literal` its object in the registered category instead of a bare carrier with an instance. For the `Finset` of a literal expose the subset it denotes (its extent), the finiteness witness, the inclusion into the ambient set and the comparison with the finite presentation. Compare the value of the registered cardinality functor with the cardinal of the `Finset`. Use the predicate and extent rows of T012 and T013; add no second row for them."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetsTests.lean: the empty literal, a literal with a repeated entry and a literal of arbitrary length n denote the extent of their Finset; the inclusion is a monomorphism; the cardinal of the extent is Finset.card; membership and equality through the registered predicate agree with the Finset for two equal and for two distinct extents."

### Unit U42: T606
Paths: LeanCategories/Catalogue/Semantics/Foundation/Objects.lean, LeanCategories/Catalogue/Semantics/Foundation/Morphisms.lean, LeanCategories/Catalogue/Semantics/Foundation/GraphMapsTests.lean
Budget: 4h
Agent: standard
- [ ] T606 id = "T606"
    order = 41
    prerequisites = ["T089"]
    requirements = ["FR-054", "SC-011"]
    evidence = {"pending": "the commit that implements T606 and the passing recipes of its acceptance"}
    goals = []
    description = "Finish the strings and the maps given by graphs (FR-054). In `LeanCategories/Catalogue/Semantics/Foundation/Objects.lean` expose the set of strings with its literal points; prove that distinct literals are distinct points and that the set is infinite. In `LeanCategories/Catalogue/Semantics/Foundation/Morphisms.lean` expose the map with a given total single-valued graph, its defining relation, extensional equality, identity, composition, and the pair of equations of a supplied inverse."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/GraphMapsTests.lean: evaluation of a graph map at each point of Fin 3; two maps with equal graphs are equal; composition of two graph maps has the composed graph; a permutation of Fin 3 and its inverse satisfy both equations. Refused by their hypotheses: a graph with a missing argument, a graph with two values at one argument, a false inverse equation."

## Milestone v2.741: Use the integers as a countable set
Deliverable: The object for the integers carries its countability witness through the forgetful map to sets.
Inspect: In CountableObjectsTests.lean compare the registered object with ℤ and inspect the countability proof.
Acceptance: just test-ci

### Unit U43: T665
Paths: LeanCategories/Catalogue/Semantics/Foundation/CountableObjects.lean
Budget: 0.5h
Agent: open-standard
- [x] T665 id = "T665"
    order = 42
    prerequisites = []
    requirements = ["FR-054"]
    evidence = {"pending": "the commit that implements T665 and the passing recipes of its acceptance"}
    goals = []
    description = "The integers as an object of the countable sets. Agent: open-standard. The set ℤ is an object of the category of countable sets, with ℤ as its underlying set. Its cardinal is ℵ₀. The finite set Fin n is an object of the same category with the cardinal n, and it is not isomorphic to ℤ there. These are the two declarations of T095 with the cardinals of its acceptance; T095 adds the row to this file. The file, its statements, hints and check are given in full. Full text: [records/units/T665.md](records/units/T665.md)."
    acceptance = "just test-file on CountableObjects.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the cardinals of ℤ and of Fin n and on the missing isomorphism."

### Unit U44: T095
Paths: LeanCategories/Catalogue/Semantics/Foundation/CountableObjects.lean, LeanCategories/Catalogue/Semantics/Foundation/CountableObjectsTests.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T095 id = "T095"
    order = 43
    prerequisites = ["T665"]
    requirements = ["FR-054"]
    evidence = {"pending": "the commit that implements T095 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the integers as an object of the category of countable sets (issue #4). Agent: frontier. The file `LeanCategories/Catalogue/Semantics/Foundation/CountableObjects.lean` defines `abbrev countableIntegers : CountableSetCat.{0} := CountableSetCat.of ℤ` (the property only, no chosen enumeration) and `countableIntegersIdentification : (countableSets.forget.toFunctor).obj countableIntegers ≅ Objects.integers := Iso.refl _`, as `finiteFinIdentification` does for `Fin n` in `Foundation/FiniteObjects.lean`. Register `obj.countable_sets.integers` with base `obj.sets.integers`, route `#[.classifierForget ClassifierId.setsCountable]` and this identification. Import the module into `Catalogue/Semantics.lean`, so that the row is public. Delivered by units: the file with the two declarations, the cardinals of ℤ and Fin n and the missing isomorphism (T665). This task adds the row to this file, imports it and tests the row."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/CountableObjectsTests.lean, through import LeanCategories.Catalogue: the row resolves with its declaration, base, route and identification; the forgetful image of countableIntegers has the cardinal of CardinalLiteral.aleph0, by Cardinal.mk_int; the forgetful image of Foundation.finiteToCountable.obj (Foundation.FiniteObjects.finiteFin 2) has the cardinal of CardinalLiteral.finite 2; the two cardinals are different; finiteToCountable keeps the registration of Fin 2 as a finite set."

## Milestone v2.6: Reject an operation on objects lacking its required structure
Deliverable: Every declaration acts on all objects of its declared category. An unsupported operation is rejected at registration.
Inspect: Run just test-file LeanCategories/Catalogue/Semantics/TotalityProbes.lean and compare the accepted rows with the refused rows.
Acceptance: just test-ci

### Unit U45: T083
Paths: LeanCategories/Catalogue/Registry/Totality.lean, LeanCategories/Catalogue/Semantics/TotalityProbes.lean
Budget: 4h
Agent: standard
- [ ] T083 id = "T083"
    order = 44
    prerequisites = []
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T083 and the passing recipes of its acceptance"}
    goals = []
    description = "Drive the totality gate from one table (FR-051 (d), decision D27). `LeanCategories/Catalogue/Registry/Totality.lean` holds the table of D27: the functions that Mathlib extends by a value without meaning outside their domain, with the domain on which each has its mathematical meaning. The gate refuses a row that declares such a function on a larger object, and its docstring states exactly which functions it covers."
    acceptance = "In LeanCategories/Catalogue/Semantics/TotalityProbes.lean: a row that declares Polynomial.roots on all of R[x] is refused and the registered row on the nonzero polynomials is accepted; the same pair of a refused and an accepted row exists for each of the other five functions of FR-051."

### Unit U46: T087
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/TotalityProbes.lean, CONTRIBUTING.md, COMPLAINTS.md
Budget: 4h
Agent: standard
- [ ] T087 id = "T087"
    order = 45
    prerequisites = ["T083"]
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T087 and the passing recipes of its acceptance"}
    goals = []
    description = "Refuse a row whose declaration needs structure that its category does not give (FR-051 (e), issue #31). For an operation, a method or an endofunctor the registry compares the type of the declaration with the declared category: the declaration takes the object of that category and no further instance argument on its carrier. `CONTRIBUTING.md` LC-16 names the gate and one example."
    acceptance = "In LeanCategories/Catalogue/Semantics/TotalityProbes.lean: a row of the inverse at cat.monoids is refused with a message that names the missing instance; the row at cat.groups is accepted."

### Unit U47: T079
Paths: LeanCategories/Catalogue/Semantics/BinderTests.lean, LeanCategories/Catalogue/Semantics/**, COMPLAINTS.md
Budget: 4h
Agent: standard
- [ ] T079 id = "T079"
    order = 46
    prerequisites = ["T087", "T089"]
    requirements = ["FR-047"]
    evidence = {"pending": "the commit that implements T079 and the passing recipes of its acceptance"}
    goals = []
    description = "Move every catalogue declaration with a binder `(X : Type …) [inst]` to an object of the category that carries the structure (FR-047, plan.md \"Catalogue defects recorded in COMPLAINTS.md\"). `LeanCategories/Catalogue/Semantics/BinderTests.lean` lists every registered declaration and inspects its type for a carrier variable with an instance argument; it is written first and gives the list of declarations to change. Units and operations are read along the structural functors."
    acceptance = "LeanCategories/Catalogue/Semantics/BinderTests.lean reports 0 declarations with a bare carrier, and refuses a test declaration with the binder (X : Type) [Group X]; the entry of COMPLAINTS.md closes with this result."

### Unit U48: T607
Paths: LeanCategories/Catalogue/Semantics/TotalityProbes.lean, LeanCategories/Catalogue/Semantics/**, COMPLAINTS.md
Budget: 4h
Agent: standard
- [ ] T607 id = "T607"
    order = 47
    prerequisites = ["T079"]
    requirements = ["FR-048"]
    evidence = {"pending": "the commit that implements T607 and the passing recipes of its acceptance"}
    goals = []
    description = "Make every operation of the entry \"Catalogue rows in violation of LC-13, LC-14 and LC-15\" of `COMPLAINTS.md` total on its object (FR-048). For each row of the entry the operation has the subobject on which it is defined as its source, or the row is removed with its reason. Rows that are already total get a probe and no other change."
    acceptance = "LeanCategories/Catalogue/Semantics/TotalityProbes.lean has one accepted probe per row of the entry, and one refused probe for each row whose old form was partial; the entry closes with the list of probes."

## Milestone v2.742: Recover products, automorphism groups and stabilizers from categorical data
Deliverable: A construction records its category, the arrows that determine it and the identification of its resulting object or map.
Inspect: Read the product cone in GroupProductTests.lean, the isomorphism in UnitInverseTests.lean and the automorphism and stabilizer examples in the registry.
Acceptance: just test-ci

### Unit U49: T082
Paths: LeanCategories/Catalogue/Semantics/Limits/Registration.lean, LeanCategories/Algebra/GroupProductTests.lean, COMPLAINTS.md
Budget: 2h
Agent: standard
- [ ] T082 id = "T082"
    order = 48
    prerequisites = []
    requirements = ["FR-050"]
    evidence = {"pending": "the commit that implements T082 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the registered row `lim.groups.product` (FR-050): `standardization := diagramIsoPair`, `dataConstructor := BinaryFan.mk`, with the cone `groupProductFan` and its proof `groupProductIsLimit`. The row and its two fields are already in `LeanCategories/Catalogue/Semantics/Limits/Registration.lean`; the task writes the test file named in the acceptance and corrects the row only where a test fails."
    acceptance = "In LeanCategories/Algebra/GroupProductTests.lean: the value of the row at ℤ/2 and ℤ/3 is ℤ/2 × ℤ/3 with both projections; a pair of homomorphisms from a group T gives exactly one homomorphism to it; the entry of COMPLAINTS.md closes."

### Unit U50: T085
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Semantics/Algebra/Units.lean, LeanCategories/Catalogue/Semantics/UnitInverseTests.lean, COMPLAINTS.md
Budget: 3h
Agent: standard
- [ ] T085 id = "T085"
    order = 49
    prerequisites = ["T079"]
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T085 and the passing recipes of its acceptance"}
    goals = []
    description = "Give rows of objects and maps that are values of a functor their identification (FR-051 (b), decision D26, issue #28). The type `ObjectFunctorPresentation` of `LeanCategories/Catalogue/Registry/Entry.lean` and the field `functorPresentation` hold it (`data-model.md`); `obj.sets.units` and `mor.sets.units_inverse` cite the comparison with the underlying set of the units functor on monoids and with the inversion of its group."
    acceptance = "In LeanCategories/Catalogue/Semantics/UnitInverseTests.lean: from the row a test reads the isomorphism of Units M with the underlying set of the group of units of M and proves that it carries inversion to inversion; the entry of COMPLAINTS.md closes."

### Unit U51: T086
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/Algebra/Automorphisms.lean, LeanCategories/Catalogue/Registry/GenericConstructionTests.lean, COMPLAINTS.md
Budget: 4h
Agent: standard
- [ ] T086 id = "T086"
    order = 50
    prerequisites = ["T085"]
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T086 and the passing recipes of its acceptance"}
    goals = []
    description = "Register automorphism groups and stabilizers as constructions with the category as a parameter (FR-051 (a), decision D25, issues #28 and #53). `ConstructionEntry` gets the category parameter of `data-model.md`; the present rows for single categories become applications of the generic row. A functor does not carry the automorphism group of an object to that of its image by a structural route; the comparison homomorphism Aut(X) → Aut(F X) is an explicit declaration."
    acceptance = "In LeanCategories/Catalogue/Registry/GenericConstructionTests.lean: Aut of ℤ/3 in groups has 2 elements and is isomorphic to ℤ/2; Aut of its underlying set is the symmetric group on 3 points, with 6 elements; the search for structural routes finds none between the two; the entry of COMPLAINTS.md closes."

## Milestone v2.7: Prove or refute primality, invertibility and polynomial identities
Deliverable: Closed algebraic questions produce proof terms. Transport of a polynomial along a ring map respects the kernel of that map.
Inspect: In EvidenceTests.lean verify a Pratt certificate, a nonunit and a polynomial under a noninjective map.
Acceptance: just test-ci

### Unit U52: T080
Paths: LeanCategories/Catalogue/Semantics/Algebra/Semirings.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 4h
Agent: standard
- [ ] T080 id = "T080"
    order = 51
    prerequisites = ["T083"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T080 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove primality of closed natural numbers by Pratt certificates (FR-049 (a), decision D28). The procedure computes the factorization of `p − 1` and a primitive root and builds the proof with `lucas_primality` of Mathlib (`Mathlib/NumberTheory/LucasPrimality.lean`)."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean, with the default recursion depth: 2^31 − 1 is proved prime; 2^31 − 3 is refuted by its factor 5; the statement with a free variable stays unsettled."

### Unit U53: T608
Paths: LeanCategories/Catalogue/Semantics/Algebra/Units.lean, LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 4h
Agent: standard
- [ ] T608 id = "T608"
    order = 52
    prerequisites = ["T080"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T608 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove and refute that a closed element is a unit (FR-049 (b), decision D28), by the characterizations: a polynomial over a commutative ring is a unit exactly when its constant coefficient is a unit and the others are nilpotent; an element of a product is a unit exactly when both components are; a Gaussian integer is a unit exactly when its norm is 1; a square matrix is a unit exactly when its transpose is."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 1 + 2x is a unit of (ℤ/4)[x], (u, v) of M × N for units u and v, i of ℤ[i], and the transpose of a unit matrix; 2x is refuted over ℤ."

### Unit U54: T081
Paths: LeanCategories/Catalogue/Semantics/Algebra/PolynomialEvidence.lean, LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 4h
Agent: standard
- [ ] T081 id = "T081"
    order = 53
    prerequisites = ["T608", "dzackgarza/lean-categories#1:T4419"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T081 and the passing recipes of its acceptance"}
    goals = []
    description = "Settle polynomial statements under a ring map that is not injective (FR-049 (d), decision D28): the procedures compute the image polynomial first and read degree, leading coefficient and vanishing from the image."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: the image of x² + 5 in (ℤ/5)[x] is nonzero; the image of 6x² + x in (ℤ/5)[x] is monic of degree 2; the image of 5x² + x has degree 1."

## Milestone v2.743: Certify nonvanishing and regularity of real functions
Deliverable: Rational intervals justify a nonzero test. Proofs on pieces and at the exceptional points determine continuity and smoothness of the whole function.
Inspect: Read the positive and negative cases in EvidenceTests.lean and compare their dependencies with the complete axiom audit and timing record.
Acceptance: just test-ci

### Unit U55: T609
Paths: LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 4h
Agent: standard
- [ ] T609 id = "T609"
    order = 54
    prerequisites = ["T081"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T609 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that a closed real number is not zero by a rational interval that contains it and not 0 (FR-049 (c), decision D28). Use the certified bounds of Mathlib, for example `Real.pi_gt_three` and `Real.pi_lt_four`; the procedure never decides equality to 0."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: π − 3 ≠ 0 and √2 − 1 ≠ 0 are proved; for π − π the procedure returns unsettled and no proof."

### Unit U56: T610
Paths: LeanCategories/Catalogue/Semantics/Algebra/Calculus.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean, COMPLAINTS.md
Budget: 4h
Agent: standard
- [ ] T610 id = "T610"
    order = 55
    prerequisites = ["T609"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T610 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove continuity and smoothness of a function given by cases and of a function with a removable gap (FR-049 (e), decision D28): on each closed piece the function is continuous and the values at the common boundary agree; at a removable point the value is the limit."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: x ↦ x for x ≥ 0 and −x for x ≤ 0 is continuous on ℝ and is not differentiable at 0; x ↦ (x² − 1)/(x − 1) for x ≠ 1 with value 2 at 1 is smooth; with value 3 at 1 it is not continuous. The entry \"Membership evidence (LC-18)\" of COMPLAINTS.md closes with these results."

### Unit U57: T042
Paths: docs/evidence/issue-248-fast-rich-feedback/**, build-timings/**
Budget: 2h
Agent: standard
- [ ] T042 id = "T042"
    order = 56
    prerequisites = ["T086", "T610", "T082", "T607", "T606", "T095", "T088"]
    requirements = ["SC-003"]
    evidence = {"pending": "the commit that implements T042 and the passing recipes of its acceptance"}
    goals = []
    description = "Run `just test-ci` on the complete candidate and keep its log and timing. Confirm the same result at the published revision on `main`. The rejection population of FR-053r contains the new declarations of T079 to T095."
    acceptance = "just test-ci exits 0, the axiom summary of T358 lists no rejected constant, and the log and the timing record are committed."

## Milestone v2.22: Read the same map or subset through its different presentations
Deliverable: A written application, finite position, function graph or whole subset can be evaluated through its declared map, with the correct domain and comparison.
Inspect: Compare the two directions of the subset comparison, the admitted finite positions and graph literals in AcceptanceProbes.lean and EvidenceTests.lean.
Acceptance: just test-ci

### Unit U58: T700
Paths: LeanCategories/Foundation/SubsetsWholeDomain.lean
Budget: 0.5h
Agent: open-standard
- [x] T700 id = "T700"
    order = 57
    prerequisites = []
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that implements T700 and the passing recipes of its acceptance"}
    goals = []
    description = "The whole subset and then the domain is the identity, and the reverse order is not. Agent: open-standard. The functor X ↦ (X ⊆ X) followed by the domain (A ⊆ X) ↦ A is naturally isomorphic to the identity of the category of sets, with identity maps as components. The composite in the other order sends A ⊆ X to A ⊆ A and is not isomorphic to the identity, because ∅ ⊆ {0} goes to ∅ ⊆ ∅. The isomorphism is the invertible cell that T007 registers, and the second statement is the theorem that T007 asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T700.md](records/units/T700.md)."
    acceptance = "just test-file on SubsetsWholeDomain.lean passes, and the check command of the record prints `accepted`. It repeats that the components are identities and that the other composite is not isomorphic to the identity, with the subset ∅ ⊆ {0}."

### Unit U59: T007
Paths: LeanCategories/Catalogue/Semantics/Foundation/Subsets.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/RouteSearchCompleteness.lean, LeanCategories/All.lean
Budget: 2.5h
Agent: frontier
- [ ] T007 id = "T007"
    order = 58
    prerequisites = ["T700"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that implements T007 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the comparison of the whole subset with its set (issue #200, FR-002, decision D2). Agent: frontier. Delivered by units: the theorem that dom ∘ whole is isomorphic to the identity of Sets with identity components and that whole ∘ dom is not isomorphic to the identity of the category of subsets (T700). Here add the invertible cell `cell.sets.whole_subset.domain` from dom ∘ whole to the identity functor of Sets, with identity components, from the isomorphism of T700. The reason why there is no second cell is in T700: whole ∘ dom sends the subset ∅ of {0} to the whole subset of ∅. The domain functor is structural. The functor X ↦ (X ⊆ X) is a declared functor and not a structural one, because a structural functor that closes a cycle of structural functors is refused by the route audit of feature 010 (T007 there). Sources: Mathlib `CategoryTheory.Subobject`, `CategoryTheory.MonoOver`, `Subobject.underlying`, `Subobject.mk`, `Subobject.underlyingIso`; `wholeSubset` and `subsetCarrier` of `Foundation/Subsets.lean`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/RouteSearchCompleteness.lean: the composite of whole and dom is identified with the identity by the one cell; a test registration that declares whole as structural is refused with the cycle in the message; the theorem on ∅ ⊆ {0} is proved."

### Unit U60: T009
Paths: LeanCategories/Catalogue/Registry/Computation.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/ComputationProbes.lean
Budget: 2h
Agent: standard
- [ ] T009 id = "T009"
    order = 59
    prerequisites = []
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that implements T009 and the passing recipes of its acceptance"}
    goals = []
    description = "Name the application of an object by its row (issue #185, FR-003, decision D3). Add `ComputationRef.application (object : ObjectId)`; it resolves to `ObjectEntry.application` of the row, and derivations accept it as target and as prerequisite. Sources: the evaluation map Y^X × X → Y of a cartesian closed category; its instances here are `Polynomial.eval₂` and `Matrix.mulVec` of Mathlib."
    acceptance = "In LeanCategories/Catalogue/Registry/ComputationProbes.lean: a derivation with target obj.sets.polynomials#application and a derivation with it as prerequisite are accepted; a reference to an object without an application is refused."

### Unit U61: T011
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/Foundation/Morphisms.lean, LeanCategories/Catalogue/Semantics/Foundation/FiniteObjects.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 3h
Agent: standard
- [ ] T011 id = "T011"
    order = 60
    prerequisites = ["T009"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T011 and the passing recipes of its acceptance"}
    goals = []
    description = "Read a position of Fin n as an admitted natural number (issue #183, FR-004 (a), decision D24). Replace the numeral row `num.sets.fin` by the inclusion Fin n → ℕ and the admission `finPoint` with its evidence k < n on `obj.sets.fin`, proved by a procedure for closed k and n. The numeral k of a ring is total and has no evidence: ℤ/n accepts every k. Sources: Mathlib `ZMod.natCast_self`, `Fin`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 7 is a numeral of ℤ/7 and equals 0; the admission of 7 into Fin 7 is refuted; the admission of 7 into Fin 12 is proved; no numeral row of the snapshot has a parameter that is a proposition."

### Unit U62: T611
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, LeanCategories/Catalogue/Semantics/Foundation/FiniteObjects.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 3h
Agent: standard
- [ ] T611 id = "T611"
    order = 61
    prerequisites = ["T011"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T611 and the passing recipes of its acceptance"}
    goals = []
    description = "Name the proof procedures of graph literals and of literal evaluation (issue #183, FR-004 (b) and (c), decision D4). `GraphLiteralEntry.evidence` names the procedure for totality and distinct arguments on a finite domain; `LiteralEntry.closing` names the procedure for the closed statement that a literal evaluation leaves. Source: Mathlib `Fintype.decidableForallFintype`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 7 < 12 is proved; the graph literal 0 ↦ 1, 1 ↦ 2, 2 ↦ 0 on Fin 3 is proved total and single-valued, and the graph without a value at 2 is refuted; a statement with a free variable stays unsettled."

### Unit U81: T025
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean, LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean, LeanCategories/Catalogue/Registry/AcceptanceProbes.lean
Budget: 4h
Agent: standard
- [ ] T025 id = "T025"
    order = 62
    prerequisites = ["T007"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T025 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the readings of a written term as another one (issue #188, FR-011, decision D9). `ReadingEntry` has a typed source, a typed target, the map and the identification (`data-model.md`). Rows: `read.global_point` (a map 1 → X as its point), `read.carrier` (an object as its carrier along the chosen structural functor), `read.whole_subset` (a set as a subset of Y, only with a declared inclusion, as its image) and `read.own_evaluation` (p(a) for p ∈ R[x], a ∈ R, at (R, id_R), by `evaluation_own`). Sources: Mathlib `Polynomial.eval`, `Polynomial.aeval`, `Set.range`."
    acceptance = "In LeanCategories/Catalogue/Registry/AcceptanceProbes.lean: the two maps 1 → {0, 1} give the points 0 and 1 and their images the subsets {0} and {1}; a set with no declared inclusion into Y has no reading as a subset of Y; p(a) with a ∈ R reads at (R, id_R)."

## Milestone v2.744: Interpret numerals, subtraction and arithmetic progressions in their domains
Deliverable: A numeral uses the additive structure and chosen unit of its object. Subtraction and progression notation give the specified elements and sets.
Inspect: Compare the zero and unit in the numeral examples and test membership in the odd-number progression in FiniteSubsetLiteralTests.lean.
Acceptance: just test-ci

### Unit U63: T015
Paths: LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 2h
Agent: standard
- [ ] T015 id = "T015"
    order = 63
    prerequisites = ["T011"]
    requirements = ["FR-006"]
    evidence = {"pending": "the commit that implements T015 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `num.additive_monoids`: the one numeral 0 of an additive monoid is the image of the unique map from the zero monoid (issue #186, FR-006, decision D6). Source: Mathlib `AddMonCat`. Additive maps preserve it."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 0 in ℚ^n is the zero vector for every n, including n = 0; an additive map sends 0 to 0; the numeral 1 has no row at an additive monoid."

### Unit U64: T017
Paths: LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 3h
Agent: standard
- [ ] T017 id = "T017"
    order = 64
    prerequisites = ["T015"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that implements T017 and the passing recipes of its acceptance"}
    goals = []
    description = "Register additive monoids with a chosen element 1 (issue #194, FR-007, decision D6): `obj.additive_monoids.naturals`, the category `cat.additive_monoids_with_one` as the coslice of `cat.additive_monoids` under ℕ with the structural forgetful functor of `ctor.coslice`, and its numeral row, the image of k under the unique map from ℕ that sends 1 to the chosen element. Sources: Mathlib `AddMonoidWithOne`, `Nat.castAddMonoidHom`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: a map of the coslice preserves every numeral k; in (ℤ, 1) and (ℤ, 2) the numeral 3 is 3 and 6; cat.coslice_sets reaches cat.sets by the coslice functor."

### Unit U65: T612
Paths: LeanCategories/Catalogue/Semantics/Algebra/Semirings.lean, LeanCategories/Catalogue/Semantics/Algebra/NamedRings.lean, LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean
Budget: 3h
Agent: standard
- [ ] T612 id = "T612"
    order = 65
    prerequisites = ["T017"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that implements T612 and the passing recipes of its acceptance"}
    goals = []
    description = "Derive the numerals of semirings and rings from the coslice (issue #194, FR-007): the functor S ↦ (additive monoid of S, 1), the theorem that `num.semirings` is the restriction of the coslice numerals along it, and the theorem that the numerals k ∈ ℕ of `num.rings` are the restriction along the functor from rings to semirings. Sources: Mathlib `Int.cast_natCast`, `Nat.cast_zero`, `Nat.cast_one`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: for every ring R and every k ∈ ℕ the numeral of R equals the numeral of its semiring, as one theorem with R and k as variables; 0 and 1 are the zero and the one."

### Unit U72: T039
Paths: LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean, LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean
Budget: 4h
Agent: standard
- [ ] T039 id = "T039"
    order = 66
    prerequisites = ["T612"]
    requirements = ["FR-018"]
    evidence = {"pending": "the commit that implements T039 and the passing recipes of its acceptance"}
    goals = []
    description = "Register arithmetic progressions and subtraction (issue #199, FR-018, decision D15). The progression with first term a and difference d in an additive monoid is the image of ℕ under k ↦ a + k·d, with its finite sections and this map as chosen enumeration (which repeats values when it is not injective). The statement that the written terms of an ellipsis have one constant difference has a procedure for closed terms. Register `op.additive_groups.sub`, a − b = a + (−b), with the ring row as its restriction, and `op.naturals.sub` on the pairs with b ≤ a. Source: Mathlib `Set.range`."
    acceptance = "In LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean: {1, 3, …} is {1 + 2k : k ∈ ℕ} with enumeration k ↦ 1 + 2k; {1, 2, 4, …} is refuted; the progression with a = 0, d = 2 in ℤ/6 has 3 elements; 5 − 2 = 3 in ℕ; the admission of (2, 5) to the subtraction of ℕ is refuted."

## Milestone v2.745: Construct polynomial rings on several variables and compute their dimension
Deliverable: The registered polynomial ring has the proved commutative-ring structure and the stated Krull dimension under the noetherian hypothesis.
Inspect: Compare the ring and dimension checks in PolynomialContractTests.lean with the hypotheses of MvPolynomialDimension.
Acceptance: just test-ci

### Unit U66: T636
Paths: LeanCategories/Catalogue/Semantics/Algebra/CommutativeMvPolynomials.lean
Budget: 1h
Agent: open-high
- [x] T636 id = "T636"
    order = 67
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T636 and the passing recipes of its acceptance"}
    goals = []
    description = "Polynomials in several variables form a commutative ring. Agent: open-high. For a commutative ring R and an index type σ the ring R[x_s : s ∈ σ] is an object of the commutative rings. For n variables its underlying ring is the registered ring, and it is the ring of the registered R-algebra. The assignment is a functor in R with a natural map from the constants, and a map out of R[x_s : s ∈ σ] is given by a map on R and the images of the variables. T021 registers `commutativeMvPolynomials` with `ringIdentification` as its refinement. The file, its statements, hints and check are given in full. Full text: [records/units/T636.md](records/units/T636.md)."
    acceptance = "just test-file on CommutativeMvPolynomials.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two comparisons with the registered rows and on the maps out of the polynomial ring."

### Unit U67: T637
Paths: LeanCategories/Catalogue/Semantics/Algebra/MvPolynomialDimension.lean
Budget: 0.5h
Agent: open-high
- [x] T637 id = "T637"
    order = 68
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T637 and the passing recipes of its acceptance"}
    goals = []
    description = "The Krull dimension of polynomial rings over a noetherian ring. Agent: open-high. For a noetherian commutative ring R the ring R[x₀, …, xₙ₋₁] has the dimension dim R + n. In particular dim ℚ[x, y] = 2 and dim ℤ[x, y] = 3, for the registered map `dimension`. The value for ℚ[x, y] is an acceptance value of T021; the one for ℤ[x, y] fails when the number of variables is taken for the dimension. The file, its statements, hints and check are given in full. Full text: [records/units/T637.md](records/units/T637.md)."
    acceptance = "just test-file on MvPolynomialDimension.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the general formula, on ℚ[x, y] and on ℤ[x, y]."

### Unit U68: T021
Paths: LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean, LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean, LeanCategories/Catalogue/Semantics/Algebra/CommutativeMvPolynomials.lean, LeanCategories/Catalogue/Semantics/Algebra/MvPolynomialDimension.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 1h
Agent: frontier
- [ ] T021 id = "T021"
    order = 69
    prerequisites = ["T636", "T637"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T021 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `obj.commutative_rings.mv_polynomials` for a commutative ring R and an index type σ (issue #189, FR-009), refined to `obj.rings.mv_polynomials`, with the comparison to `obj.algebras.mv_polynomials`. Agent: frontier. Sources: Mathlib `MvPolynomial`, `ringKrullDim`. Delivered by units: the ring for an index type σ, the n-variable ring, the comparisons with the registered ring and algebra, the functor in R and the maps out of the ring (T636); the dimension over a noetherian ring, with 2 for ℚ[x, y] (T637). This task adds the row to the file of T636, imports both files and tests the row. The registered rows for rings and algebras have the variables x₀, …, xₙ₋₁, so the comparisons are stated for σ = Fin n."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: the underlying ring of the row is obj.rings.mv_polynomials with the identity as comparison; ringKrullDim applies to ℚ[x, y] through the row."

## Milestone v2.746: Change the value module of a lattice form
Deliverable: Changing the module of values along a homomorphism acts functorially on a valued lattice.
Inspect: Trace the form 2xy from ℤ to ℚ, then compare identity and composite changes of values.
Acceptance: just test-ci

### Unit U69: T710
Paths: LeanCategories/Lattices/Valued/ValueFibers.lean
Budget: 0.5h
Agent: open-standard
- [x] T710 id = "T710"
    order = 70
    prerequisites = []
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that implements T710 and the passing recipes of its acceptance"}
    goals = []
    description = "Lattices with values in a module form a functor of the module. Agent: open-standard. For a commutative ring R the assignment W ↦ (lattices over R with values in W) is a functor from R-modules to categories: a linear map f : W → W′ acts by b ↦ f ∘ b, the identity acts as the identity and g ∘ f acts as the composite. The inclusion of lattices in bilinear forms is natural in W. T029 asks for the three functors for bilinear forms, quadratic forms and lattices; the first two exist as `valueFibers` and `quadraticValueFibers`, and this is the third. The file, its statements, hints and check are given in full. Full text: [records/units/T710.md](records/units/T710.md)."
    acceptance = "just test-file on ValueFibers.lean passes, and the check command of the record prints `accepted`. It repeats the laws for the identity and for composites and the formula f(b(x, y)) for the changed pairing."

### Unit U70: T711
Paths: LeanCategories/Lattices/Valued/ChangeValueRational.lean
Budget: 1h
Agent: open-high
- [x] T711 id = "T711"
    order = 71
    prerequisites = []
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that implements T711 and the passing recipes of its acceptance"}
    goals = []
    description = "The change of values from ℤ to ℚ for the form 2xy. Agent: open-high. Along the inclusion ℤ → ℚ the form (x, y) ↦ 2xy on ℤ becomes a form on the same module ℤ with values in ℚ. Its value at (1, 1) is 2, and no pair of integers has the value 1/2. The same holds for the lattice and for the quadratic form 2x². This is the example of the acceptance of T029 for the three functors, and it separates the change of values from the change of the ring, which would change the module. The file, its statements, hints and check are given in full. Full text: [records/units/T711.md](records/units/T711.md)."
    acceptance = "just test-file on ChangeValueRational.lean passes, and the check command of the record prints `accepted`. It repeats the value 2 at (1, 1) for the bilinear form and the lattice, the formula 2x² for the quadratic form, and that 1/2 is not a value."

### Unit U71: T029
Paths: LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ChangeValueLifts.lean, LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ChangeValueTests.lean, LeanCategories/Catalogue/Semantics/Modules/Quadratic/Valued/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T029 id = "T029"
    order = 72
    prerequisites = ["T710", "T711"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that implements T029 and the passing recipes of its acceptance"}
    goals = []
    description = "Take the change of values along a morphism of modules (issue #192, FR-013, decision D10). Agent: frontier. Delivered by units: the functor W ↦ (lattices with values in W) with its map to W ↦ Bil_R(W) (T710), and the form 2xy along ℤ → ℚ, with the value 2 at (1, 1) (T711). The parameter of `fun.bilin_module.change_value`, `lift.bilin_module.change_value_restriction`, `fun.quad_module.change_value` and `fun.lattice.change_value` is a morphism of `ModuleCat R`. The three functors from modules to categories are `valueFibers`, `quadraticValueFibers` and `latticeValueFibers` (T710), each with `changeValue_id` and `changeValue_comp`; use them for the rows and declare no second copy. Sources: Mathlib `ModuleCat.ofHom`, `ModuleCat.Hom.hom`, `LinearMap.compr₂`, `LinearMap.BilinForm`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ChangeValueTests.lean: a linear map admitted by admitLinear is accepted by all four rows; along ℤ → ℚ the form (x, y) ↦ 2xy on ℤ gets the value 2 at (1, 1) in ℚ; the identity and the composition theorem hold for all four rows."

## Milestone v2.747: Resolve written forms and binders through their registered operations
Deliverable: Written expressions and binders identify the operation that interprets them, including the infinite sum identities.
Inspect: Read PresentationProbes.lean and BinderProbes.lean. Match every displayed expression with its row and the real and complex series identities.
Acceptance: just test-ci

### Unit U73: T019
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/PresentationProbes.lean
Budget: 4h
Agent: standard
- [ ] T019 id = "T019"
    order = 73
    prerequisites = []
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that implements T019 and the passing recipes of its acceptance"}
    goals = []
    description = "Give rows one structured field for a written form that is not a function call (issue #184, FR-008, decision D7). `NotationForm` and the field `notation` are as in `data-model.md`, with the contextual patterns of a construction. The registry projects an index from written forms to rows. It refuses two rows with the same form at the same category and a form that equals the call form of `name`. A written form adds no structure to its operation."
    acceptance = "In LeanCategories/Catalogue/Registry/PresentationProbes.lean: a second row with the form of a registered row at the same category is refused; a form equal to the call form of name is refused; the same form at two categories with no common object kind is accepted and the index returns both rows."

### Unit U74: T626
Paths: LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean, LeanCategories/Catalogue/Semantics/Algebra/Differentials.lean, LeanCategories/Catalogue/Semantics/Algebra/Calculus.lean, LeanCategories/Catalogue/Semantics/Algebra/Units.lean, LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean, LeanCategories/Catalogue/Registry/PresentationProbes.lean
Budget: 4h
Agent: standard
- [ ] T626 id = "T626"
    order = 74
    prerequisites = ["T019"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that implements T626 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the written forms of the present rows (issue #184, FR-008): |x| for `mor.sets.complex_abs` and the absolute value of the reals, √x for the square root of a nonnegative real, |X| for `meth.cardinality`, f(A) for `mor.sets.direct_image`, [t^n] f for `mor.sets.power_series_coefficient`, f′ and d/dx for the derivative, and the infix / for `mor.sets.divide`."
    acceptance = "In LeanCategories/Catalogue/Registry/PresentationProbes.lean: |x| at a real number gives the absolute value and |X| at a finite set the cardinality; each of the seven forms resolves to its row; x / y at ℚ resolves to mor.sets.divide with the second argument in the units."

### Unit U82: T027
Paths: LeanCategories/Catalogue/Registry/Computation.lean, LeanCategories/Catalogue/Registry/BinderProbes.lean, LeanCategories/Catalogue/Semantics/Algebra/FiniteSums.lean
Budget: 3h
Agent: standard
- [ ] T027 id = "T027"
    order = 75
    prerequisites = ["T009"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that implements T027 and the passing recipes of its acceptance"}
    goals = []
    description = "Name the operation of each binder by its row (issue #190, FR-012, decision D3). Add `ComputationRef.binder (id : BinderId)`; each of the eight binder rows is one family with its parameters and its object of maps. Register the derivations `sumOver_eq_sum` and `prodOver_eq_prod`: the sum and the product over a finite subset A are the values at A of the finite sum and product. Source: Mathlib `Finset.prod` and its additive form `Finset.sum`."
    acceptance = "In LeanCategories/Catalogue/Registry/BinderProbes.lean: each of the eight binders resolves to a family; both identities are accepted as derivations; the sum over the empty subset is 0 and the product is 1."

### Unit U83: T615
Paths: LeanCategories/Catalogue/Semantics/Algebra/Calculus.lean, LeanCategories/Catalogue/Semantics/Algebra/Series.lean, LeanCategories/Catalogue/Semantics/Algebra/RealLimits.lean, LeanCategories/Catalogue/Registry/BinderProbes.lean
Budget: 3h
Agent: standard
- [ ] T615 id = "T615"
    order = 76
    prerequisites = ["T027"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that implements T615 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the identities of the infinite binders (issue #190, FR-012): `realSeriesSum_eq` and `complexSeriesSum_eq` (the sum of a summable family in a Hausdorff commutative topological monoid), `powerSeriesSum_eq` (the same in R[[t]]), `limit_eq`, and the uniqueness of the limit in a Hausdorff space. Sources: Mathlib `Filter.Tendsto`, `tendsto_nhds_unique`, `intervalIntegral`, `PowerSeries`."
    acceptance = "In LeanCategories/Catalogue/Registry/BinderProbes.lean: the four identities are accepted as derivations with their summability or convergence hypotheses as arguments; the family 1/2^k is admitted and has sum 2; the constant family 1 is refused by its hypothesis; two limits of one function at one filter are equal."

## Milestone v2.23: Form opposite and slice categories and interpret relative Spec
Deliverable: Contravariance and the structure map of a relative spectrum are determined by registered constructors and their universal data.
Inspect: Compare the arrow reversal and the relative structure map in PolynomialPresentationEvidenceTests.lean with the comparison roles in ComparisonProbes.lean.
Acceptance: just test-ci

### Unit U75: T727
Paths: LeanCategories/AlgebraicGeometry/SpecContravariance.lean
Budget: 0.5h
Agent: open-high
- [x] T727 id = "T727"
    order = 77
    prerequisites = []
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T727 and the passing recipes of its acceptance"}
    goals = []
    description = "Spec reverses the direction of ring maps. Agent: open-high. Spec(g ∘ f) = Spec f ∘ Spec g and Spec(id) = id for the functor from the opposite of commutative rings to schemes; on points Spec f is the preimage of prime ideals; two ring maps with the same map of spectra are equal; Spec ℚ → Spec ℤ has the zero ideal as its value. In the opposite category op reverses composition, and the opposite of the opposite of C is equivalent to C with op(op X) ↦ X. The file, its statements, hints and check are given in full. Full text: [records/units/T727.md](records/units/T727.md)."
    acceptance = "just test-file on SpecContravariance.lean passes, and the check command of the record prints `accepted`. It repeats the laws, the formula for points, the injectivity and the example ℤ → ℚ, and that source and target are reversed."

### Unit U76: T023
Paths: LeanCategories/Catalogue/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T023 id = "T023"
    order = 78
    prerequisites = ["T727"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T023 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the opposite category as a constructor `ctor.opposite` with op and unop, and Spec as a functor from the opposite of commutative rings to schemes (issue #198, FR-010, decision D8). Agent: frontier. Delivered by units: the laws of the functor Spec on the opposite of commutative rings, its values on points, and the equivalence of the opposite of the opposite of C with C (T727). Sources: Mathlib `Opposite`, `AlgebraicGeometry.Scheme.Spec`, `AlgebraicGeometry.Spec.map`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean: for f : A → B and g : B → C the functor gives Spec(g ∘ f) = Spec f ∘ Spec g, with sources and targets reversed; unop ∘ op is the identity; opposite(opposite(C)) compares with C."

### Unit U77: T728
Paths: LeanCategories/AlgebraicGeometry/SpecOverBase.lean
Budget: 1h
Agent: open-high
- [x] T728 id = "T728"
    order = 79
    prerequisites = []
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T728 and the passing recipes of its acceptance"}
    goals = []
    description = "The spectrum of an algebra over the spectrum of its base ring. Agent: open-high. The Mathlib functor `algSpec R` sends an R-algebra A to Spec A → Spec R. After forgetting the structure map it is Spec of the ring A, and its value at R[x] is the affine line over Spec R that is registered as `obj.schemes_over.spec_polynomials`. Two objects X → S with the same X are equal exactly when the maps to S are equal; the identity and the complex conjugation give two different objects over Spec ℂ with the same scheme. The file, its statements, hints and check are given in full. Full text: [records/units/T728.md](records/units/T728.md)."
    acceptance = "just test-file on SpecOverBase.lean passes, and the check command of the record prints `accepted`. It repeats the comparison after forgetting the base, the value at the polynomial ring, the criterion for equal objects and the example over Spec ℂ."

### Unit U78: T613
Paths: LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean, LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T613 id = "T613"
    order = 80
    prerequisites = ["T728", "T023"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T613 and the passing recipes of its acceptance"}
    goals = []
    description = "Register objects of a slice and relative Spec (issue #198, FR-010, decision D8): the object of C/Y built from X and X → Y, which keeps both; the structural functor C/Y → C; the functor from the opposite of K-algebras to schemes over Spec K; the presentation of each registered spectrum as a value of Spec or relative Spec; the structural inclusion of the fibre in `family.schemes_over_ring`. Agent: frontier. Delivered by units: the comparison of the functor from the opposite of K-algebras to schemes over Spec K with Spec after forgetting the base, its value at K[x], and two different objects over Spec ℂ with the same scheme (T728). The functor to schemes over Spec K exists in Mathlib as `AlgebraicGeometry.algSpec`; use it and declare no second copy. Sources: Mathlib `AlgebraicGeometry.algSpec`, `CategoryTheory.Over.mk`, `CategoryTheory.Over.forget`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean: obj.schemes_over.spec_polynomials is the value of relative Spec at K[x]; two structure maps on one scheme give two different objects with the same image in schemes; cat.schemes_over and cat.schemes_over_ring reach cat.schemes."

### Unit U88: T035
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComparisonProbes.lean
Budget: 4h
Agent: standard
- [ ] T035 id = "T035"
    order = 81
    prerequisites = ["T017", "T613"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Let each constructor state the universal data that identify it (issue #196, FR-016, decision D13): `ConstructorRole` and `ConstructorEntry.role` of `data-model.md`. Arrow category: domain, codomain and the bijection of its objects with the morphisms of C. Core: the structural inclusion and the bijection Iso_C(X, Y) ≅ Hom(X, Y) in the core. The validator finds a constructor by its role; the test of the name `core` in `LeanCategories/Catalogue/Registry/Semantic.lean` is deleted. Sources: Mathlib `CategoryTheory.Arrow.leftFunc`, `CategoryTheory.Core.inclusion`."
    acceptance = "In LeanCategories/Catalogue/Registry/ComparisonProbes.lean: the validator finds the core row after a test renames its identifier; the seven categories cat.core_* reach their base category; the two functors Core(Grp) → Mon, through Grp and through Core(Mon), agree by the registered cell."

### Unit U89: T617
Paths: LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Registry/ComparisonProbes.lean
Budget: 3h
Agent: standard
- [ ] T617 id = "T617"
    order = 82
    prerequisites = ["T035"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T617 and the passing recipes of its acceptance"}
    goals = []
    description = "Add the universal data of the other constructors, each natural in C (issue #196, FR-016): slice and coslice (forgetful functor and structure map), category of elements (projection and point), subobjects (domain and inclusion), functor category (evaluation), opposite (op and unop). Sources: Mathlib `CategoryTheory.Over.forget`, `CategoryTheory.CategoryOfElements.π`, `CategoryTheory.Subobject.underlying`."
    acceptance = "In LeanCategories/Catalogue/Registry/ComparisonProbes.lean: each of the seven roles has exactly one registered constructor; for a functor F : C → D the induced functors on slices, arrows and opposites commute with the data of the role."

## Milestone v2.748: Restrict an object or a category by evidence of a property
Deliverable: A proof admits an object to a refinement. The inclusion of nonzero elements and the two group structures on one carrier retain their distinct data.
Inspect: Follow the admission of a nonzero element and the positive and negative property checks in PropertySubcategoryAtomTests.lean.
Acceptance: just test-ci

### Unit U79: T729
Paths: LeanCategories/Algebra/NonzeroElements.lean
Budget: 0.5h
Agent: open-high
- [x] T729 id = "T729"
    order = 83
    prerequisites = []
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T729 and the passing recipes of its acceptance"}
    goals = []
    description = "The nonzero elements and the maps that preserve them. Agent: open-high. For a set X with a zero X ∖ {0} → X is the inclusion. A map f with f(x) ≠ 0 for x ≠ 0 restricts to X ∖ {0} → Y ∖ {0}, and this respects identities and composites. A ring homomorphism has this property exactly when it is injective; R → R[x] has it, and ℤ → ℤ/2 does not, because 2 goes to 0. The file, its statements, hints and check are given in full. Full text: [records/units/T729.md](records/units/T729.md)."
    acceptance = "just test-file on NonzeroElements.lean passes, and the check command of the record prints `accepted`. It repeats the laws, the criterion for ring homomorphisms and the two examples."

### Unit U80: T614
Paths: LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T614 id = "T614"
    order = 84
    prerequisites = ["T729", "T613", "T019"]
    requirements = ["FR-010", "FR-008"]
    evidence = {"pending": "the commit that implements T614 and the passing recipes of its acceptance"}
    goals = []
    description = "Register X ∖ {0} for an object X with a zero as one construction with its inclusion and its admission x ≠ 0, and declare the written forms X ∖ 0, Spec A and X in C/Y on their constructions (issue #198, FR-010). Agent: frontier. Delivered by units: X ∖ {0} with its inclusion, the maps that preserve nonzero elements with their laws, and the statement that a ring homomorphism is such a map exactly when it is injective (T729). The construction is on objects and on maps that send nonzero elements to nonzero elements. The set `nonzeroElements` of `UniqueFactorization.lean` for commutative rings becomes a value of it. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean: the registered set of nonzero polynomials is the value of the construction at R[x]; an injective ring map induces a map of the nonzero elements; the reduction ℤ → ℤ/2 is refused, because it sends 2 to 0."

### Unit U84: T725
Paths: LeanCategories/Catalogue/Refinement.lean
Budget: 1h
Agent: open-high
- [x] T725 id = "T725"
    order = 85
    prerequisites = []
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T725 and the passing recipes of its acceptance"}
    goals = []
    description = "The refinement of an object along a property classifier. Agent: open-high. For a classifier A over C and an object X with a proof of `Holds` the object `refineAlong` of A lies over X. If A is a property classifier, then for any two objects of A over X there is exactly one morphism, and exactly one isomorphism, over the identity of X. So the refinement is unique up to a unique isomorphism over X. The ring ℤ refines to a commutative ring over it. The file, its statements, hints and check are given in full. Full text: [records/units/T725.md](records/units/T725.md)."
    acceptance = "just test-file on Refinement.lean passes, and the check command of the record prints `accepted`. It repeats the existence, the two uniqueness statements and the example ℤ."

### Unit U85: T726
Paths: LeanCategories/Algebra/GroupStructureClassifier.lean
Budget: 1h
Agent: open-high
- [x] T726 id = "T726"
    order = 86
    prerequisites = []
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T726 and the passing recipes of its acceptance"}
    goals = []
    description = "Two group structures on one set, not comparable over the set. Agent: open-high. The functor from groups to sets is a structure classifier and no property classifier. On the set {false, true} the exclusive or with unit false and the equality with unit true are two group structures. The groups are isomorphic by the exchange, and there is no homomorphism between them over the identity of the set. This is the reason why T033 refuses a refinement row for the classifier of group structures. The file, its statements, hints and check are given in full. Full text: [records/units/T726.md](records/units/T726.md)."
    acceptance = "just test-file on GroupStructureClassifier.lean passes, and the check command of the record prints `accepted`. It repeats the isomorphism of the two groups, the absence of a homomorphism over the set and the two statements on the classifier."

### Unit U86: T033
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T033 id = "T033"
    order = 87
    prerequisites = ["T725", "T726"]
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T033 and the passing recipes of its acceptance"}
    goals = []
    description = "Refine an object by a proof of a registered property (issue #197, FR-015, decision D12). Agent: frontier. Delivered by units: `refineAlong` with the unique isomorphism over X of any two refinements (T725, in `LeanCategories/Catalogue/Refinement.lean`), and two group structures on one set without a homomorphism over the set (T726). For a property classifier p : A → C and an object X with a proof of `Holds`, `refineAlong` gives X̃ with p(X̃) = X, unique up to a unique isomorphism over X; two refinements exist side by side with their comparison. The registry refuses a refinement row for a structure classifier. Sources: Mathlib `CategoryTheory.ObjectProperty.FullSubcategory`, `CategoryTheory.Functor.Fiber`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean: a ring with a proof of commutativity refines to a commutative ring over it; two refinements of one ring have exactly one comparison over the identity; a refinement row for the classifier of group structures on a set is refused."

### Unit U87: T616
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Semantics/Foundation/Finiteness.lean, LeanCategories/Catalogue/Semantics/Algebra/Properties.lean, LeanCategories/Catalogue/Semantics/Lattices/**, LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean
Budget: 3h
Agent: standard
- [ ] T616 id = "T616"
    order = 88
    prerequisites = ["T033"]
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T616 and the passing recipes of its acceptance"}
    goals = []
    description = "Name in `PropertyEntry.evidence` the procedure that proves or refutes each of the five properties `is_finite`, `is_commutative`, `is_abelian`, `is_lattice` and `is_alternating` for a closed object (issue #197, FR-015, decision D12)."
    acceptance = "In LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean: {1, 2, 3} is proved finite and ℕ refuted; ℤ/6 is proved commutative and the 2 × 2 matrices over ℤ/2 refuted; ℤ/3 is proved abelian and the symmetric group on 3 points refuted; the form (x, y) ↦ x₁y₂ − x₂y₁ on ℤ² is proved alternating and (x, y) ↦ x₁y₁ + x₂y₂ refuted; ℤ² is proved a lattice."

## Milestone v2.24: Carry a chosen generating family, basis or free cover through a calculation
Deliverable: A later operation keeps the chosen point of a fibre and can distinguish it from another admissible choice for the same object.
Inspect: Compare the free presentations induced by two choices for the same module in ChoiceFibreTests.lean.
Acceptance: just test-ci

### Unit U90: T037
Paths: LeanCategories/Catalogue/Registry/Entry.lean, LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Lift.lean, LeanCategories/Catalogue/Semantics/Modules/Rank.lean, LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean
Budget: 4h
Agent: standard
- [ ] T037 id = "T037"
    order = 89
    prerequisites = []
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "State for each operation whether its value is determined or chosen (issue #182, FR-017, decision D14). `ResultKind` is `fixed` or `choice`; a `choice` operation declares its `ChoiceFibre`: the family of candidates over each input, the condition that admits a candidate, and the type of every later construction as a family over the fibre (`data-model.md`). The rank `fun.modules.rank` is `fixed`, although its definition uses `Classical.choice`. A row that types a later construction over the module alone is refused. Sources: Mathlib `Module.Basis`, `Module.rank`."
    acceptance = "In LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean: #print axioms of the rank lists Classical.choice and its row is fixed; a choice row without a fibre is refused; a construction typed over the module in place of the chosen basis is refused."

### Unit U91: T618
Paths: LeanCategories/Modules/TruncatedResolutions.lean, LeanCategories/Modules/Bilinear/Valued/Based.lean, LeanCategories/Catalogue/Semantics/Modules/Rank.lean, LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean
Budget: 4h
Agent: standard
- [ ] T618 id = "T618"
    order = 90
    prerequisites = ["T037"]
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T618 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the fibres of generators, bases and free covers (issue #182, FR-017): for a finitely generated module M the pairs of n ∈ ℕ and an epimorphism R^n → M; for a finite free module its bases; for a module M the pairs of a set I and an epimorphism R^(I) → M. The fibre inclusions of `fam.based_module`, `fam.free_cover` and `fam.coord_indexed` are structural. Sources: Mathlib `Module.Finite`, `Module.Free`, `Submodule.span`."
    acceptance = "In LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean: the bases (e₁, e₂) and (e₁, e₁ + e₂) of ℚ² are two different admissible points; the family (e₁, 2e₁) is not admissible; the zero module has the generating family with n = 0; both generating families 1 and (2, 3) of ℤ are admissible."

### Unit U92: T619
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Modules/Bilinear/Valued/Based.lean, LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean
Budget: 4h
Agent: standard
- [ ] T619 id = "T619"
    order = 91
    prerequisites = ["T618"]
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T619 and the passing recipes of its acceptance"}
    goals = []
    description = "Type every later construction over the chosen point (issue #182, FR-017): a generating family gives its free cover and the epimorphism to M; a basis b : I → M gives the isomorphism R^(I) ≅ M, its inverse, the coordinates of an element and the matrix of a linear map; a free cover gives its kernel with the inclusion into the free module. `LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean` enumerates every registered construction that takes one of these fibres and checks the types of its arguments and its result."
    acceptance = "In LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean: the coordinates of (1, 1) are (1, 1) in the basis (e₁, e₂) and (0, 1) in the basis (e₁, e₁ + e₂); the matrix of a map refuses a basis of another module and refuses a second basis without a given change of basis; every enumerated construction passes the type check."

## Milestone v2.749: Forget order structure and compare the order types of well-orders
Deliverable: Every order structure has one registration. The forgetful routes agree, duality exchanges joins and meets, and isomorphic well-orders have the same ordinal.
Inspect: Check the composites and the max operation on ℤ in OrderTowerTests.lean, then compare two order types by initial segments.
Acceptance: just test-ci

### Unit U93: T712
Paths: LeanCategories/ForMathlib/Order/Category/JoinSemilat.lean
Budget: 0.5h
Agent: open-high
- [x] T712 id = "T712"
    order = 92
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T712 and the passing recipes of its acceptance"}
    goals = []
    description = "The category of join-semilattices without bounds. Agent: open-high. The objects are the partial orders in which every two elements have a supremum, the morphisms are the maps f with f(x ∨ y) = f(x) ∨ f(y). There is a faithful functor to partial orders and a faithful functor from lattices, which forgets the meet. T041 registers this category; the Mathlib category `SemilatSupCat` asks for a least element and does not contain (ℤ, max). The file, its statements, hints and check are given in full. Full text: [records/units/T712.md](records/units/T712.md)."
    acceptance = "just test-file on JoinSemilat.lean passes, and the check command of the record prints `accepted`. It repeats that a morphism preserves joins and is monotone and that the two functors are faithful and keep the elements."

### Unit U94: T713
Paths: LeanCategories/ForMathlib/Order/Category/MeetSemilat.lean
Budget: 0.5h
Agent: open-high
- [x] T713 id = "T713"
    order = 93
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T713 and the passing recipes of its acceptance"}
    goals = []
    description = "The category of meet-semilattices without bounds. Agent: open-high. The objects are the partial orders in which every two elements have a greatest lower bound, the morphisms are the maps f with f(x ∧ y) = f(x) ∧ f(y). There is a faithful functor to partial orders and a faithful functor from lattices, which forgets the join. T041 registers this category; the Mathlib category `SemilatInfCat` asks for a greatest element and does not contain (ℤ, min). The file, its statements, hints and check are given in full. Full text: [records/units/T713.md](records/units/T713.md)."
    acceptance = "just test-file on MeetSemilat.lean passes, and the check command of the record prints `accepted`. It repeats that a morphism preserves meets and is monotone and that the two functors are faithful and keep the elements."

### Unit U95: T717
Paths: LeanCategories/Orders/Operations.lean
Budget: 1h
Agent: open-high
- [x] T717 id = "T717"
    order = 94
    prerequisites = ["T712", "T713"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T717 and the passing recipes of its acceptance"}
    goals = []
    description = "The operations of preorders and of semilattices. Agent: open-high. The maps ≤, < : P × P → Prop for a preorder P, the join X × X → X of a join-semilattice and the meet of a meet-semilattice, as morphisms of sets. x < y means x ≤ y and not y ≤ x. Monotone maps preserve ≤, morphisms of semilattices commute with join and meet, and a monotone map need not preserve <: take {0,1} → {0}. T041 registers these operations, and `<` can only be registered as an operation at each object. The file, its statements, hints and check are given in full. Full text: [records/units/T717.md](records/units/T717.md)."
    acceptance = "just test-file on Operations.lean passes, and the check command of the record prints `accepted`. It repeats the formulas of the four operations, their behaviour under morphisms and the counterexample for <."

### Unit U96: T041
Paths: LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean, LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T041 id = "T041"
    order = 95
    prerequisites = ["T712", "T713", "T717"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T041 and the passing recipes of its acceptance"}
    goals = []
    description = "Register each kind of order once (issue #195, FR-019, decision D16): `cat.preorders`, `cat.partial_orders`, `cat.linear_orders`, `cat.join_semilattices`, `cat.meet_semilattices`, `cat.order_lattices`, `cat.bounded_order_lattices`, `cat.boolean_algebras`. Agent: frontier. Delivered by units: the category of join-semilattices without bounds (T712), the category of meet-semilattices without bounds (T713), each with its functors from lattices and to partial orders, and the maps ≤, <, join and meet with their behaviour under morphisms (T717). The semilattices have no bounds; the Mathlib categories `SemilatSupCat` and `SemilatInfCat` have bounds, so the two categories without bounds are those of T712 and T713. A monotone map does not preserve <, so < is an operation at each object and no natural family (T717). Operations: ≤ and < at preorders, join and meet at the semilattices, min and max of a linear order as its meet and join, ⊥ and ⊤ at bounded lattices. Other sources: Mathlib `Preord`, `PartOrd`, `Lat`, `BddLat`, `BoolAlg`, `SupHom`, `InfHom`, `LatticeHom`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean: 0 ≤ 1 in the linear order Fin 5 is the relation of its preorder; (ℤ, max) is a join-semilattice and has no ⊥; the lattice of subsets of {0, 1} is a Boolean algebra whose join is the union."

### Unit U97: T714
Paths: LeanCategories/Orders/LatticeRoutes.lean
Budget: 0.5h
Agent: open-standard
- [x] T714 id = "T714"
    order = 96
    prerequisites = ["T712", "T713"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T714 and the passing recipes of its acceptance"}
    goals = []
    description = "The two ways from lattices to partial orders agree. Agent: open-standard. The composite lattices → join-semilattices → partial orders and the composite lattices → meet-semilattices → partial orders are both naturally isomorphic to the Mathlib functor from lattices to partial orders, with identity components. For a linear order the join is the maximum and the meet is the minimum, and for the Boolean algebra of the subsets of X the join is the union. T620 registers the square between the two composites, and `joinRoute ≪≫ meetRoute.symm` is its cell. The file, its statements, hints and check are given in full. Full text: [records/units/T714.md](records/units/T714.md)."
    acceptance = "just test-file on LatticeRoutes.lean passes, and the check command of the record prints `accepted`. It repeats that the comparison is the identity at every lattice and the formulas for linear orders and for subsets."

### Unit U98: T715
Paths: LeanCategories/Orders/SemilatticeDuality.lean
Budget: 0.5h
Agent: open-high
- [x] T715 id = "T715"
    order = 97
    prerequisites = ["T712", "T713"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T715 and the passing recipes of its acceptance"}
    goals = []
    description = "The opposite order is an equivalence between join-semilattices and meet-semilattices. Agent: open-high. X ↦ X with the opposite order is an equivalence of categories from join-semilattices to meet-semilattices; it keeps the underlying maps, and the meet of the opposite order is the join of X. With it a statement about joins gives the statement about meets. The file, its statements, hints and check are given in full. Full text: [records/units/T715.md](records/units/T715.md)."
    acceptance = "just test-file on SemilatticeDuality.lean passes, and the check command of the record prints `accepted`. It repeats that the two functors are inverse equivalences and that the meet of the dual is the join."

### Unit U99: T716
Paths: LeanCategories/Orders/JoinSemilatticeExamples.lean
Budget: 1h
Agent: open-high
- [x] T716 id = "T716"
    order = 98
    prerequisites = ["T712"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T716 and the passing recipes of its acceptance"}
    goals = []
    description = "The integers with max have no least element, and a monotone map that is no morphism of join-semilattices. Agent: open-high. (ℤ, max) is a join-semilattice without least element, so no object of the Mathlib category `SemilatSupCat` has its partial order. The map {0,1}² → {0,1}, (a, b) ↦ min(a, b), is monotone and does not preserve joins: (1,0) ∨ (0,1) = (1,1) goes to 1 and both elements go to 0. These are the mathematical parts of the acceptance tests of T041 and T620. The file, its statements, hints and check are given in full. Full text: [records/units/T716.md](records/units/T716.md)."
    acceptance = "just test-file on JoinSemilatticeExamples.lean passes, and the check command of the record prints `accepted`. It repeats the four statements for (ℤ, max), for the monotone map and for Fin 5."

### Unit U100: T620
Paths: LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean, LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean, LeanCategories/All.lean
Budget: 3h
Agent: frontier
- [ ] T620 id = "T620"
    order = 99
    prerequisites = ["T714", "T715", "T716", "T041"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T620 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the forgetful functors between the kinds of orders and one cell for every pair of parallel composites (issue #195, FR-019): linear orders → order lattices; order lattices → join-semilattices → partial orders and order lattices → meet-semilattices → partial orders; partial orders → preorders → sets; Boolean algebras → bounded order lattices → order lattices. Agent: frontier. Delivered by units: the two natural isomorphisms of the composites from lattices to partial orders with the Mathlib functor (T714), the duality of join-semilattices and meet-semilattices by the opposite order (T715), and the examples (ℤ, max) without least element and a monotone map that does not preserve joins (T716). Each functor is structural and each square has its cell. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean: every ordered pair of categories of the list has at most one class of composites under the cells; the two composites from order lattices to partial orders agree on (ℤ, ≤) with the identity as component; a monotone map of lattices that does not preserve joins is not a morphism of join-semilattices."

### Unit U101: T621
Paths: LeanCategories/Foundation/Sets.lean, LeanCategories/Foundation/WellOrderedSets.lean, LeanCategories/Catalogue/Semantics/Foundation/WellOrderedSetsRegistration.lean, LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean
Budget: 3h
Agent: standard
- [ ] T621 id = "T621"
    order = 100
    prerequisites = ["T620"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T621 and the passing recipes of its acceptance"}
    goals = []
    description = "Remove the second registrations of orders (issue #195, FR-019, decision D16): delete `cat.partially_ordered_sets`, `cat.totally_ordered_sets`, their functors and the second definition of the functor from linear to partial orders; put the well-order classifier on `cat.linear_orders`; make the two functors of `cat.enumerated_monotone_sets` structural, with their cell."
    acceptance = "grep finds neither removed identifier in LeanCategories/; in LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean cat.well_ordered_sets and cat.enumerated_monotone_sets reach cat.sets, each by one class of composites."

### Unit U102: T622
Paths: LeanCategories/Catalogue/Semantics/Foundation/Ordinals.lean, LeanCategories/Catalogue/Semantics/Foundation/WellOrderedSets.lean, LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean
Budget: 3h
Agent: standard
- [ ] T622 id = "T622"
    order = 101
    prerequisites = ["T621"]
    requirements = ["FR-019", "SC-013"]
    evidence = {"pending": "the commit that implements T622 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the order type of a well-order and its action on isomorphisms, and the comparison of ordinals by initial segments (issue #195, FR-019): α ≤ β exactly when there is an initial segment embedding of a well-order of type α into one of type β. Addition and multiplication of order types are the ordinary ones, which are not commutative; the commutative natural operations are other operations with other names."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean: isomorphic well-orders have equal order types; Fin 3 is an initial segment of ℕ; the monotone map k ↦ k + 1 of ℕ is refused as an initial segment embedding; 1 + ω = ω and ω + 1 ≠ ω."

## Milestone v2.29: Finite limits, colimits and images of sets with their mediators
Deliverable: chosen limits, colimits and images of finite diagrams of sets with every leg, mediator and comparison
Inspect: open LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Release.lean and run just test-file on it
Acceptance: just test-ci

### Unit U103: T718
Paths: LeanCategories/Foundation/FiniteDiagrams.lean
Budget: 1h
Agent: open-high
- [x] T718 id = "T718"
    order = 102
    prerequisites = []
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T718 and the passing recipes of its acceptance"}
    goals = []
    description = "The chosen limit and colimit of a diagram of sets. Agent: open-high. For every diagram D : J → Sets with J small the set of the compatible families (x_j), D(f)(x_i) = x_j, with its coordinates is a limit cone, and the quotient of the disjoint union of the sets D(j) by the relation generated by (i, x) ~ (j, D(f)(x)) is a colimit cocone. The two legs are explicit maps, the mediator is explicit and unique. For finite J and finite sets D(j) both are finite. This is the general construction that `selectedConstructors` of T434 quantifies over, and its universal property is the first half of T435. The file, its statements, hints and check are given in full. Full text: [records/units/T718.md](records/units/T718.md)."
    acceptance = "just test-file on FiniteDiagrams.lean passes, and the check command of the record prints `accepted`. It repeats the formulas of the legs and of the mediators and the two finiteness statements."

### Unit U104: T719
Paths: LeanCategories/Foundation/ProductsOfSets.lean
Budget: 1h
Agent: open-high
- [x] T719 id = "T719"
    order = 103
    prerequisites = ["T718"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T719 and the passing recipes of its acceptance"}
    goals = []
    description = "The empty diagram, products and coproducts among the chosen limits and colimits of sets. Agent: open-high. The chosen limit of the empty diagram has exactly one element, its chosen colimit has none. The chosen limit of a pair X, Y is in bijection with X × Y and its chosen colimit with X ⊔ Y, so that |lim| = |X| · |Y| and |colim| = |X| + |Y|; for 2 and 3 elements this is 6 and 5. The file, its statements, hints and check are given in full. Full text: [records/units/T719.md](records/units/T719.md)."
    acceptance = "just test-file on ProductsOfSets.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the empty diagram, the formulas of the bijections and the numbers 6 and 5."

### Unit U105: T720
Paths: LeanCategories/Foundation/EqualizersOfSets.lean
Budget: 1h
Agent: open-high
- [x] T720 id = "T720"
    order = 104
    prerequisites = ["T718"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T720 and the passing recipes of its acceptance"}
    goals = []
    description = "Equalizers and coequalizers among the chosen limits and colimits of sets. Agent: open-high. The chosen limit of f, g : X → Y is in bijection with {x : f(x) = g(x)} and the chosen colimit with the quotient of Y by the relation generated by f(x) ~ g(x). For the points 0 and 1 of {0, 1, 2} the first has 0 elements and the second has 2. The file, its statements, hints and check are given in full. Full text: [records/units/T720.md](records/units/T720.md)."
    acceptance = "just test-file on EqualizersOfSets.lean passes, and the check command of the record prints `accepted`. It repeats the formulas of the two bijections and the numbers 0 and 2."

### Unit U106: T721
Paths: LeanCategories/Foundation/PullbacksOfSets.lean
Budget: 1h
Agent: open-high
- [x] T721 id = "T721"
    order = 105
    prerequisites = ["T718"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T721 and the passing recipes of its acceptance"}
    goals = []
    description = "Pullbacks and pushouts among the chosen limits and colimits of sets. Agent: open-high. The chosen limit of f : X → Z ← Y : g is in bijection with {(x, y) : f(x) = g(y)} and the chosen colimit of X ← Z → Y with the quotient of X ⊔ Y by the relation generated by f(z) ~ g(z). The pullback of {0,1} → {0} ← {0,1,2} has 6 elements, the pullback of two different points has none, and sets with 2 and 3 elements glued at one point have 4 elements. The file, its statements, hints and check are given in full. Full text: [records/units/T721.md](records/units/T721.md)."
    acceptance = "just test-file on PullbacksOfSets.lean passes, and the check command of the record prints `accepted`. It repeats the formulas of the two bijections and the numbers 6, 0 and 4."

### Unit U107: T434
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Constructors.lean, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T434 id = "T434"
    order = 106
    prerequisites = ["T718", "T719", "T720", "T721"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T434 and the passing recipes of its acceptance"}
    goals = []
    description = "Construct the chosen limit cone and colimit cocone of every finite diagram D : J → Sets, with every leg and its commutativity equations. Agent: frontier. Delivered by units: for every diagram D : J → Sets the chosen limit cone and the chosen colimit cocone with their legs and their universal properties (T718), the empty diagram, products and coproducts (T719), equalizers and coequalizers (T720), pullbacks and pushouts (T721), each with the number of elements in examples. Include the empty diagram, finite products and coproducts, equalizers and coequalizers, pullbacks and pushouts. Here state `selectedConstructors`, which quantifies over all finite J and all D, and prove it from `selectedLimit` and `selectedColimit` of T718. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Constructors.lean passes. The limit of the empty diagram has one element and the colimit none; the product of Fin 2 and Fin 3 has 6 elements and the coproduct 5; the pullback of Fin 2 → Fin 1 ← Fin 3 has 6 elements."

### Unit U108: T723
Paths: LeanCategories/Foundation/ImageFactorization.lean
Budget: 0.5h
Agent: open-high
- [x] T723 id = "T723"
    order = 107
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T723 and the passing recipes of its acceptance"}
    goals = []
    description = "The image factorization of a map of sets. Agent: open-high. Every map f : X → Y of sets is the composite of X → f(X), an epimorphism, and the inclusion f(X) → Y, a monomorphism with set of values f(X). The image of the empty set is empty, and the map {0,1,2} → {0,1,2} with values 0, 0, 1 has an image with 2 elements. This part of T623 needs neither T434 nor feature 005. The file, its statements, hints and check are given in full. Full text: [records/units/T723.md](records/units/T723.md)."
    acceptance = "just test-file on ImageFactorization.lean passes, and the check command of the record prints `accepted`. It repeats the factorization, the two properties and the examples."

### Unit U109: T623
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Images.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T623 id = "T623"
    order = 108
    prerequisites = ["T723", "T434", "dzackgarza/lean-categories#30:T192"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T623 and the passing recipes of its acceptance"}
    goals = []
    description = "Construct for every map f : X → Y of sets the image I with e : X → I and i : I → Y, i ∘ e = f, e an epimorphism, i a monomorphism. Agent: frontier. Delivered by units: the image with the epimorphism X → I and the monomorphism I → Y, the empty image, and the map with values 0, 0, 1 (T723). Here the monomorphism i is given as an object of the category of monomorphisms by the constructor of 005 T192. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Images.lean passes. The empty map ∅ → Y has empty image; the map Fin 3 → Fin 3 with values 0, 0, 1 has an image with 2 elements; the inclusion of the image is the registered inclusion of the direct image of the whole set."

### Unit U110: T722
Paths: LeanCategories/Foundation/FiniteDiagramMaps.lean
Budget: 1h
Agent: open-high
- [x] T722 id = "T722"
    order = 109
    prerequisites = ["T718"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T722 and the passing recipes of its acceptance"}
    goals = []
    description = "The chosen limit and colimit of sets are functors of the diagram. Agent: open-high. A natural transformation α : D → E gives lim D → lim E, (x_j) ↦ (α_j(x_j)), and colim D → colim E, [j, x] ↦ [j, α_j(x)]. Both assignments preserve identities and composites, commute with the legs, and are the only maps that do. This is `diagramActions` of T435. The file, its statements, hints and check are given in full. Full text: [records/units/T722.md](records/units/T722.md)."
    acceptance = "just test-file on FiniteDiagramMaps.lean passes, and the check command of the record prints `accepted`. It repeats the two formulas, the equations with the legs and the uniqueness."

### Unit U111: T435
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Actions.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T435 id = "T435"
    order = 110
    prerequisites = ["T722", "T434"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T435 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the universal properties. Agent: frontier. Delivered by units: the functors D ↦ lim D and D ↦ colim D with their equations with the legs and the uniqueness of the induced maps (T722). The existence and uniqueness of the mediators is in T718, a unit of T434. State and prove `universalMediators`: for every compatible cone (cocone) there is exactly one map to (from) the chosen object that satisfies all equations of the legs. `diagramActions`: a natural transformation of diagrams induces a map of limits and of colimits, which satisfies its defining equations and preserves identities and composites. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Actions.lean passes. For the empty diagram the mediator is the unique map to the one-element set, respectively from the empty set. A pair of maps that does not commute with the diagram is refused as a cone."

### Unit U112: T724
Paths: LeanCategories/Foundation/FactorsThroughMono.lean
Budget: 1h
Agent: open-high
- [x] T724 id = "T724"
    order = 111
    prerequisites = ["T723"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T724 and the passing recipes of its acceptance"}
    goals = []
    description = "Maps through a monomorphism of sets, and the image as a quotient. Agent: open-high. For a monomorphism j : J → Y and h : W → Y there is a map k with j ∘ k = h exactly when im(h) ⊆ im(j), and it is unique. For f : X → Y the map from the quotient of X by the relation f(x) = f(y) to the image of f has a two-sided inverse. For the points 0 and 1 of {0, 1}: 1 does not factor through 0, and 0 factors in one way. These are `monoFactorIff` and `coimageImageComparison` of T624. The file, its statements, hints and check are given in full. Full text: [records/units/T724.md](records/units/T724.md)."
    acceptance = "just test-file on FactorsThroughMono.lean passes, and the check command of the record prints `accepted`. It repeats the criterion, both equations of the inverse and the two examples."

### Unit U113: T624
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Factors.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T624 id = "T624"
    order = 112
    prerequisites = ["T724", "T623", "T435"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T624 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `monoFactorIff`: for a monomorphism j : J → Y and h : W → Y a map k with j ∘ k = h exists exactly when im(h) ⊆ im(j), and it is unique. Agent: frontier. Delivered by units: both theorems as statements on sets, and the two examples with one point (T724). Prove `coimageImageComparison`: for f with kernel pair quotient q : X → C the comparison c : C → I with c ∘ q = e has an inverse that satisfies both equations. The factor operation takes the containment as a hypothesis. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Factors.lean passes. For j : Fin 1 → Fin 2 with value 0 and h : Fin 1 → Fin 2 with value 1 there is no k; for h with value 0 there is exactly one. The proof of the comparison gives the inverse and does not use cardinalities."

### Unit U114: T436
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Release.lean, Integration/RegistryConsumer/**
Budget: 4h
Agent: standard
- [ ] T436 id = "T436"
    order = 113
    prerequisites = ["T624"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T436 and the passing recipes of its acceptance"}
    goals = []
    description = "Register and publish the declarations of T434, T623, T435 and T624, and apply them from a separate package. The statement `publicPublication` resolves each registered row and applies it. Derived operations have their body published by the existing `normalized_computation_derivation` with equality for the whole family. Add the controls: both empty constructions; a map that is neither injective nor surjective; two choices of a limit with the comparison isomorphism and its inverse; a cone that does not commute; a map out of a coequalizer diagram that does not coequalize; the missing factor of T624."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Release.lean passes, and lake lean RegistryConsumer.lean in Integration/RegistryConsumer, after its dependency update to this revision, resolves and applies each row."

## Milestone v2.33: Powers of cardinals and the order by embeddings
Deliverable: the power of cardinals, the cardinal of a power set and the arithmetic of the order of cardinals
Inspect: open LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean
Acceptance: just test-push

### Unit U115: T640
Paths: LeanCategories/Catalogue/Semantics/Foundation/CardinalPower.lean
Budget: 1h
Agent: open-high
- [x] T640 id = "T640"
    order = 114
    prerequisites = []
    requirements = ["FR-033"]
    evidence = {"pending": "the commit that implements T640 and the passing recipes of its acceptance"}
    goals = []
    description = "Powers of cardinals and the cardinal of a power set. Agent: open-high. For cardinals κ and μ the power κ^μ is an object of the discrete category of cardinals; for sets X and Y it is the cardinal of the set of maps Y → X. On finite cardinals it is the power of natural numbers, with 0^0 = 1. The power set of A has the cardinal 2^|A|, which is greater than |A|. `power` is the declaration that T065 registers as `op.cardinals.power`, and the values 8 and more than ℵ₀ are its acceptance values. The file, its statements, hints and check are given in full. Full text: [records/units/T640.md](records/units/T640.md)."
    acceptance = "just test-file on CardinalPower.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the set of maps, on finite powers, on the two laws of exponents, on the power set and on its cardinal for three elements and for ℕ."

### Unit U116: T065
Paths: LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean, LeanCategories/Catalogue/Semantics/Foundation/CardinalPower.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T065 id = "T065"
    order = 115
    prerequisites = ["T640"]
    requirements = ["FR-033"]
    evidence = {"pending": "the commit that implements T065 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `op.cardinals.power` at `cat.cardinals` (issue #216, FR-033): κ^λ is the cardinal of the set of maps from a set with λ elements to one with κ elements, given by the power operation of Mathlib on `Cardinal`. Agent: frontier. Prove its value on finite cardinals and |P(A)| = 2^|A| for every set A, by `Cardinal.mk_set`. Delivered by units: the operation, the set of maps, the value on finite cardinals, the two laws of exponents and |P(A)| = 2^|A| (T640). This task adds the row to the file of the unit, imports it and tests the values through the row."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean, through the row: 2^3 = 8; 0^0 = 1; |P(A)| = 8 for a set A with three elements; the power set of ℕ has a cardinal strictly greater than ℵ₀."

### Unit U117: T641
Paths: LeanCategories/Catalogue/Semantics/Foundation/CardinalOrderedArithmetic.lean
Budget: 1h
Agent: open-high
- [x] T641 id = "T641"
    order = 116
    prerequisites = []
    requirements = ["FR-033", "SC-013"]
    evidence = {"pending": "the commit that implements T641 and the passing recipes of its acceptance"}
    goals = []
    description = "Sum, product and power as functors on the ordered cardinals. Agent: open-high. In the category of cardinals ordered by ≤ a map |X| → |Y| exists exactly when X embeds into Y. Sum and product are functors in both arguments, κ ↦ κ^μ is a functor, and μ ↦ κ^μ is a functor for κ ≠ 0. For κ = 0 it is not, because 0 ≤ 1 and 0^0 = 1 is not below 0^1 = 0. T625 registers these functors; it needs no proof beside them. The file, its statements, hints and check are given in full. Full text: [records/units/T641.md](records/units/T641.md)."
    acceptance = "just test-file on CardinalOrderedArithmetic.lean passes, and the check command of the record prints `accepted`. It repeats the statements on embeddings, on the exponent law for the base 0, on ℵ₀ and on the finite set Fin 2."

### Unit U118: T625
Paths: LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean, LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean, LeanCategories/Catalogue/Semantics/Foundation/CardinalOrderedArithmetic.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 3h
Agent: frontier
- [ ] T625 id = "T625"
    order = 117
    prerequisites = ["T065", "T641"]
    requirements = ["FR-033", "SC-013"]
    evidence = {"pending": "the commit that implements T625 and the passing recipes of its acceptance"}
    goals = []
    description = "Register sum and product of cardinals as functors on the ordered category of cardinals and prove that κ ≤ λ exactly when a set with κ elements embeds into one with λ elements (FR-033). Agent: frontier. The power is monotone in the base; it is monotone in the exponent for a nonzero base. Delivered by units: the comparison of maps with embeddings, the functors sum, product and power, the refusal of the exponent functor at 0 and the values at ℵ₀ (T641). This task adds the rows of the functors to the file of the unit, imports it and tests them."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean: ℵ₀ + ℵ₀ = ℵ₀ and ℵ₀ · ℵ₀ = ℵ₀; 2 ≤ 3 has the embedding Fin 2 → Fin 3; 0^0 = 1 and 0^1 = 0 show that the exponent law needs a nonzero base; a countable set need not be infinite: Fin 2 is countable and its cardinal is not ℵ₀."

## Milestone v2.71: Ring operations and the scalar action in every universe
Deliverable: the operations of rings and the scalar action of modules, declared once for all universes
Inspect: open LeanCategories/Catalogue/Registry/OperationBindingTests.lean
Acceptance: just test-push

### Unit U119: T638
Paths: LeanCategories/Catalogue/Semantics/Algebra/RingOperations.lean
Budget: 0.5h
Agent: open-standard
- [x] T638 id = "T638"
    order = 118
    prerequisites = []
    requirements = ["FR-032"]
    evidence = {"pending": "the commit that implements T638 and the passing recipes of its acceptance"}
    goals = []
    description = "The operations of a ring in every universe. Agent: open-standard. For a ring R in any universe the addition, the multiplication, the negation and the powers of R are maps of sets. Each commutes with the ring maps, and the addition and the negation are those of the additive group of R. T064 replaces the declarations at universe 0 in `NamedRings.lean` by these; the check compares them there by `rfl`. The file, its statements, hints and check are given in full. Full text: [records/units/T638.md](records/units/T638.md)."
    acceptance = "just test-file on RingOperations.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the naturality of the four operations, on the comparison with the additive group and on ℤ/6 in universe 1."

### Unit U120: T639
Paths: LeanCategories/Catalogue/Semantics/Modules/ScalarAction.lean
Budget: 0.5h
Agent: open-standard
- [x] T639 id = "T639"
    order = 119
    prerequisites = []
    requirements = ["FR-032"]
    evidence = {"pending": "the commit that implements T639 and the passing recipes of its acceptance"}
    goals = []
    description = "The scalar action of a module in a larger universe than its ring. Agent: open-standard. For a ring R in universe u and an R-module M in universe max u v the scalar action R × M → M is a map of sets. It commutes with linear maps and with the restriction of scalars, and (r s) • m = r • (s • m). T064 replaces the registered scalar action, which needs one common universe, by this one. A module in universe 1 over ℤ is a case that the present declaration refuses. The file, its statements, hints and check are given in full. Full text: [records/units/T639.md](records/units/T639.md)."
    acceptance = "just test-file on ScalarAction.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the naturality, on the restriction of scalars, on products of scalars and on ℤ/5 in universe 1."

### Unit U121: T064
Paths: LeanCategories/Catalogue/Semantics/Algebra/NamedRings.lean, LeanCategories/Catalogue/Semantics/Modules/Operations.lean, LeanCategories/Catalogue/Registry/OperationBindingTests.lean, LeanCategories/Catalogue/Semantics/Algebra/RingOperations.lean, LeanCategories/Catalogue/Semantics/Modules/ScalarAction.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 3h
Agent: frontier
- [ ] T064 id = "T064"
    order = 120
    prerequisites = ["T638", "T639"]
    requirements = ["FR-032"]
    evidence = {"pending": "the commit that implements T064 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare `NamedRings.add`, `mul`, `neg`, `pow` for `R : Rings.{u}` and `Operations.scalarAction` for `R : RingCat.{u}` and `M : ModuleCat.{max u v} R`, with the registered rows at that generality (issue #211, FR-032). Agent: frontier. R × M lies in the larger of the two universes and must be sent to M, so M lies in a universe that is at least that of R; two independent universes are not possible. The case of a module in universe 1 over a ring in universe 0 is contained. Delivered by units: the four operations of a ring in every universe, with naturality and the additive group (T638); the scalar action, with naturality and restriction of scalars (T639). This task lets `NamedRings.lean` and `Operations.lean` use these declarations, moves the rows and the agreement theorems to them and tests both. The present declarations at universe 0, or at one common universe, are instances by `rfl`."
    acceptance = "In LeanCategories/Catalogue/Registry/OperationBindingTests.lean: the product of a ring in universe 1 resolves to the ring row; the scalar action of a module in universe 1 over a ring in universe 0 is the registered one; the agreement theorems of the operations are stated with the universe variables."

## Milestone v3.1: Approximate real and complex values by rationals at a requested precision
Deliverable: An admitted approximation carries the requested error guarantee in the real and complex cases.
Inspect: Inspect the error bounds on the rational components in NumberSystemsTests.lean.
Acceptance: just test-ci

### Unit U122: T643
Paths: LeanCategories/Catalogue/Semantics/Algebra/RealApproximation.lean
Budget: 1h
Agent: open-high
- [x] T643 id = "T643"
    order = 121
    prerequisites = []
    requirements = ["FR-034", "FR-017"]
    evidence = {"pending": "the commit that implements T643 and the passing recipes of its acceptance"}
    goals = []
    description = "Rational approximations of a real number. Agent: open-high. An approximation for x ∈ ℝ and ε ∈ ℚ, ε > 0, is a pair (a, δ) of rational numbers with 0 < δ ≤ ε and |x − a| < δ. The set of all tuples ((x, ε), (a, δ)) maps onto the set of the inputs, because every input has an approximation with δ = ε. Two approximations (a, δ) and (b, η) of x satisfy |a − b| < δ + η. T066 registers this set with its map to the inputs as the choice; the values for √2 are its acceptance values. The file, its statements, hints and check are given in full. Full text: [records/units/T643.md](records/units/T643.md)."
    acceptance = "just test-file on RealApproximation.lean passes, and the check command of the record prints `accepted`. It repeats the statements on existence, on the map to the inputs, on the distance of two approximations and on the four values for √2."

### Unit U123: T066
Paths: LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean, LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean, LeanCategories/Catalogue/Semantics/Algebra/RealApproximation.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 3h
Agent: frontier
- [ ] T066 id = "T066"
    order = 122
    prerequisites = ["T037", "T643"]
    requirements = ["FR-034", "FR-017"]
    evidence = {"pending": "the commit that implements T066 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `mor.sets.real_approximation`, a rational approximation of a real number, as a chosen value (issue #212, FR-034). Agent: frontier. The input is (x, ε) with x ∈ ℝ and ε ∈ ℚ, ε > 0; the fibre is the set of (a, δ) ∈ ℚ × ℚ with 0 < δ ≤ ε and |x − a| < δ; it is nonempty with δ = ε by `exists_rat_btwn`. The result keeps x, ε, a and δ. Other sources: Mathlib `Rat.cast`, `abs_sub_lt_iff`. Delivered by units: the set of approximations with its maps to the input and to a, the existence with δ = ε, the distance of two approximations and the values for √2 (T643). This task declares the choice of T037 on this set, adds the row to the file of the unit, imports it and tests it."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: 1414/1000 and 1415/1000, both with δ = 1/1000, are admissible for √2 and ε = 1/1000; a = 1 is refused for √2 and ε = 1/10; δ = 1/5 is refused for ε = 1/10."

### Unit U124: T644
Paths: LeanCategories/Catalogue/Semantics/Algebra/ComplexApproximation.lean
Budget: 1h
Agent: open-high
- [x] T644 id = "T644"
    order = 123
    prerequisites = []
    requirements = ["FR-034", "FR-017"]
    evidence = {"pending": "the commit that implements T644 and the passing recipes of its acceptance"}
    goals = []
    description = "Rational approximations of a complex number. Agent: open-high. An approximation for z ∈ ℂ and ε ∈ ℚ, ε > 0, is a pair ((a, b), δ) of a point of ℚ² and a rational number with 0 < δ ≤ ε and |z − (a + ib)| < δ. Every input has an approximation with δ = ε, and the coordinates a and b approximate Re z and Im z with error below δ. T627 registers this set with its maps to the inputs and to the value a + ib ∈ ℂ. The file, its statements, hints and check are given in full. Full text: [records/units/T644.md](records/units/T644.md)."
    acceptance = "just test-file on ComplexApproximation.lean passes, and the check command of the record prints `accepted`. It repeats the statements on existence, on the map to the inputs, on the coordinates and on the two values for 1 + i."

### Unit U125: T627
Paths: LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean, LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean, LeanCategories/Catalogue/Semantics/Algebra/ComplexApproximation.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T627 id = "T627"
    order = 124
    prerequisites = ["T066", "T644"]
    requirements = ["FR-034", "FR-017"]
    evidence = {"pending": "the commit that implements T627 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the approximation of a complex number (FR-034). Agent: frontier. The input is (z, ε) with ε ∈ ℚ, ε > 0; the fibre is the set of ((a, b), δ) ∈ ℚ² × ℚ with 0 < δ ≤ ε and |z − (a + ib)| < δ. It is nonempty: approximate Re z and Im z with error below ε/2 and use the triangle inequality. The result keeps z, ε, a, b and δ and its value a + ib ∈ ℂ. Delivered by units: the set of approximations with its maps to the input and to a + ib, the existence, the coordinates and the values for 1 + i (T644). This task declares the choice as in T066, adds the row to the file of the unit, imports it and tests it."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: ((1, 1), 1/10) is admissible for z = 1 + i and ε = 1/10; ((1, 0), 1/2) is refused for the same z and ε = 1/2, because the distance is 1; the value projection gives a + ib."

## Milestone v3.740: Recover a factorization and greatest common divisor up to associates
Deliverable: An integer or an element of a unique factorization domain has a factorization with multiplicities. The primality and irreducibility predicates distinguish the specified cases.
Inspect: Compare the two quadratic examples and verify the meet of the factor classes in FactorizationTests.lean.
Acceptance: just test-ci

### Unit U128: T645
Paths: LeanCategories/Catalogue/Semantics/Algebra/UniqueFactorization.lean
Budget: 1h
Agent: open-high
- [x] T645 id = "T645"
    order = 125
    prerequisites = []
    requirements = ["FR-036"]
    evidence = {"pending": "the commit that implements T645 and the passing recipes of its acceptance"}
    goals = []
    description = "The factorization in a unique factorization domain. Agent: open-high. Let R be a unique factorization domain with a normalization. An element a ≠ 0 is the product of a unit u and of a multiset of normalized irreducible elements. Both are unique: every pair of a unit and a multiset of normalized irreducible elements with product a is the pair of a. `factorization` is the declaration of T068, and uniqueness lets every closed factorization be proved by a multiplication. The file, its statements, hints and check are given in full. Full text: [records/units/T645.md](records/units/T645.md)."
    acceptance = "just test-file on UniqueFactorization.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the product, on the factors, on uniqueness and on the element 1."

### Unit U129: T646
Paths: LeanCategories/Catalogue/Semantics/Algebra/IntegerFactorization.lean
Budget: 0.5h
Agent: open-high
- [x] T646 id = "T646"
    order = 126
    prerequisites = ["T645"]
    requirements = ["FR-036"]
    evidence = {"pending": "the commit that implements T646 and the passing recipes of its acceptance"}
    goals = []
    description = "The factorization of integers. Agent: open-high. Over ℤ the unit in the factorization of n ≠ 0 is 1 for n > 0 and −1 for n < 0. The factorization of −12 is −1 · 2 · 2 · 3. This is the acceptance value of T068. A definition that forgets the unit or the multiplicity of 2 fails it. The file, its statements, hints and check are given in full. Full text: [records/units/T646.md](records/units/T646.md)."
    acceptance = "just test-file on IntegerFactorization.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the unit of an integer and on −12."

### Unit U130: T068
Paths: LeanCategories/Catalogue/Semantics/Algebra/NamedCommutativeRings.lean, LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean, LeanCategories/Catalogue/Semantics/Algebra/UniqueFactorization.lean, LeanCategories/Catalogue/Semantics/Algebra/IntegerFactorization.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 1.5h
Agent: frontier
- [ ] T068 id = "T068"
    order = 127
    prerequisites = ["T645", "T646"]
    requirements = ["FR-036"]
    evidence = {"pending": "the commit that implements T068 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `mor.sets.ufd_factorization` (issue #213, FR-036, decision D22): for a unique factorization domain R with a normalization and a ≠ 0, the pair of a unit u and the multiset of normalized irreducible factors with a = u · ∏ factors. Agent: frontier. Sources: Mathlib `UniqueFactorizationMonoid.normalizedFactors`, `NormalizationMonoid`. Delivered by units: the map a ↦ (u, factors), the product, the irreducible normalized factors, uniqueness and the value at 1 (T645); the unit of an integer and the value at −12 (T646). This task adds the row to the file of T645, imports both files and tests the row; a = 0 is refused by the domain `nonzeroElements`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean: −12 ∈ ℤ gives the unit −1 and the multiset {2, 2, 3}; 1 gives the unit 1 and the empty multiset; the product equation is one theorem for all R and a ≠ 0; a = 0 is refused."

### Unit U131: T647
Paths: LeanCategories/Catalogue/Semantics/Algebra/PrimeElements.lean
Budget: 0.5h
Agent: open-high
- [x] T647 id = "T647"
    order = 128
    prerequisites = []
    requirements = ["FR-037"]
    evidence = {"pending": "the commit that implements T647 and the passing recipes of its acceptance"}
    goals = []
    description = "Prime elements of a commutative ring. Agent: open-high. An element of a commutative ring is prime when it is not 0, not a unit, and divides a factor of every product that it divides. For x ≠ 0 this means that (x) is a prime ideal. Over ℤ it is the registered primality of the natural number |x|. In ℤ the element −7 is prime and 0, 1, 6 are not; in ℚ no element is prime. `isPrimeElement` is the predicate that T069 registers, and `isPrimeElement_integers` is the equation that its procedure uses. The file, its statements, hints and check are given in full. Full text: [records/units/T647.md](records/units/T647.md)."
    acceptance = "just test-file on PrimeElements.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the definition, on the prime ideal and the ideal (0), on ℤ, on associated elements and on the values."

### Unit U132: T069
Paths: LeanCategories/Catalogue/Semantics/Algebra/NamedCommutativeRings.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean, LeanCategories/Catalogue/Semantics/Algebra/PrimeElements.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T069 id = "T069"
    order = 129
    prerequisites = ["T647"]
    requirements = ["FR-037"]
    evidence = {"pending": "the commit that implements T069 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the predicate `mor.sets.is_prime` on the elements of a commutative ring (issue #214, FR-037): x is not 0, not a unit, and x ∣ ab implies x ∣ a or x ∣ b; equivalently (x) is a nonzero prime ideal. Agent: frontier. Its procedure over ℤ uses the absolute value and `mor.sets.nat_is_prime`. Sources: Mathlib `Prime`, `Int.prime_iff_natAbs_prime`, `Ideal.span_singleton_prime`. Delivered by units: the predicate, the comparison with the ideal (x) for x ≠ 0, the criterion over ℤ and the four values (T647). This task adds the row to the file of the unit, writes the procedure over ℤ from `isPrimeElement_integers`, imports the file and tests both."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: −7 is proved prime; 0, 1 and 6 are refuted; the equivalence with the ideal is one theorem with the hypothesis x ≠ 0."

### Unit U133: T648
Paths: LeanCategories/Catalogue/Semantics/Algebra/IrreducibleElements.lean
Budget: 1h
Agent: open-high
- [x] T648 id = "T648"
    order = 130
    prerequisites = []
    requirements = ["FR-037"]
    evidence = {"pending": "the commit that implements T648 and the passing recipes of its acceptance"}
    goals = []
    description = "Irreducible elements and two quadratic polynomials. Agent: open-high. In a unique factorization domain the irreducible elements are the prime elements. The polynomial x² + 1 is irreducible in ℤ[x] and not in ℂ[x]; x² − 1 is not irreducible in ℤ[x]. `isIrreducible` is the predicate that T630 registers, with its acceptance values. The file, its statements, hints and check are given in full. Full text: [records/units/T648.md](records/units/T648.md)."
    acceptance = "just test-file on IrreducibleElements.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the definition, on prime elements and on the three polynomials."

### Unit U134: T649
Paths: LeanCategories/Catalogue/Semantics/Algebra/GreatestCommonDivisor.lean
Budget: 1h
Agent: open-high
- [x] T649 id = "T649"
    order = 131
    prerequisites = []
    requirements = ["FR-037"]
    evidence = {"pending": "the commit that implements T649 and the passing recipes of its acceptance"}
    goals = []
    description = "The greatest common divisor as a meet of classes of associated elements. Agent: open-high. In a unique factorization domain R the classes of associated elements are ordered by divisibility, and gcd(a, b) is the meet of the classes of a and b. Its multiplicities are the minima of the multiplicities, and gcd(0, b) is the class of b. In a principal ideal domain it is the class of the generators of (a, b). In ℤ[x] the class of gcd(2, x) is that of 1, and (2, x) is not the unit ideal. `gcdClass` is the declaration that T630 registers, and the example over ℤ[x] shows that the comparison with ideals needs its hypothesis. The file, its statements, hints and check are given in full. Full text: [records/units/T649.md](records/units/T649.md)."
    acceptance = "just test-file on GreatestCommonDivisor.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the universal property, on 0, on multiplicities, on principal ideal domains and on the two examples in ℤ[x]."

### Unit U135: T630
Paths: LeanCategories/Catalogue/Semantics/Algebra/NamedCommutativeRings.lean, LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean, LeanCategories/Catalogue/Semantics/Algebra/IrreducibleElements.lean, LeanCategories/Catalogue/Semantics/Algebra/GreatestCommonDivisor.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T630 id = "T630"
    order = 132
    prerequisites = ["T068", "T069", "T648", "T649"]
    requirements = ["FR-037"]
    evidence = {"pending": "the commit that implements T630 and the passing recipes of its acceptance"}
    goals = []
    description = "Register irreducibility and the greatest common divisor of a unique factorization domain R (FR-037). Agent: frontier. The greatest common divisor is the meet in the partial order of classes of associate elements under divisibility; 0 is the greatest class; for nonzero a and b its factors have the minima of the multiplicities. State the comparison with the generator of the ideal (a, b) only for principal ideal domains. Sources: Mathlib `GCDMonoid`, `NormalizedGCDMonoid`, `UniqueFactorizationMonoid.toGCDMonoid`, `Associates`. Delivered by units: the predicate of irreducible elements, prime elements and the polynomials x² + 1 and x² − 1 (T648); the greatest common divisor as the meet of classes, with 0, multiplicities, principal ideal domains, gcd(x² − 1, x² − x) and gcd(2, x) (T649). This task adds the two rows to the files of the units, imports them and tests the rows; gcd(0, x) is the case of `gcdClass_zero`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean, in ℤ[x]: x² + 1 is irreducible and x² − 1 is not; gcd(x² − 1, x² − x) is the class of x − 1; gcd(0, x) is the class of x; gcd(2, x) is the class of 1 and the ideal (2, x) is not the unit ideal."

## Milestone v3.741: Find polynomial roots with multiplicity and select a square-root branch
Deliverable: The multiset counts each root with its proved multiplicity. A principal square root is distinguished from the full set of solutions.
Inspect: Compare the examples over ℤ/8 and ℚ × ℚ with the two complex roots and the nonnegative real branch in the number systems and root tests.
Acceptance: just test-ci

### Unit U126: T642
Paths: LeanCategories/Catalogue/Semantics/Algebra/NonnegativeRealSqrt.lean
Budget: 1h
Agent: open-high
- [x] T642 id = "T642"
    order = 133
    prerequisites = []
    requirements = ["FR-035"]
    evidence = {"pending": "the commit that implements T642 and the passing recipes of its acceptance"}
    goals = []
    description = "The square root on the nonnegative real numbers. Agent: open-high. The square root is a map from the set of the nonnegative real numbers to itself, and it is the inverse of squaring. For x ≥ 0 there is exactly one y ≥ 0 with y² = x. The registered total map ℝ → ℝ restricts to it; that map sends −4 to 0, so (√x)² = x fails for it. These are the four declarations of T067 (set, inclusion, admission, radical) with the theorems that its acceptance asks for. The file, its statements, hints and check are given in full. Full text: [records/units/T642.md](records/units/T642.md)."
    acceptance = "just test-file on NonnegativeRealSqrt.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the two inverse equations, on uniqueness, on the restriction of the total map, on √4 = 2 and on −4."

### Unit U127: T067
Paths: LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean, LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean, LeanCategories/Catalogue/Semantics/Algebra/NonnegativeRealSqrt.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 3h
Agent: frontier
- [ ] T067 id = "T067"
    order = 134
    prerequisites = ["T642"]
    requirements = ["FR-035"]
    evidence = {"pending": "the commit that implements T067 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the radical its domain (issue #215, FR-035, decision D21). Agent: frontier. Register `obj.sets.nonnegative_reals` = {x ∈ ℝ : 0 ≤ x} with inclusion and admission. Change `mor.sets.real_sqrt` to the map √ of the nonnegative reals to themselves with (√x)² = x and √(x²) = x. Keep the total map ℝ → ℝ, which is 0 on negative numbers, as `mor.sets.real_sqrt_totalized` with the theorem that its restriction is the radical. Sources: Mathlib `Real.sqrt`, `NNReal.sqrt`, `NNReal.sq_sqrt`, `NNReal.sqrt_sq`, `Real.coe_sqrt`. Delivered by units: the set of the nonnegative reals with inclusion and admission, the radical, the two inverse equations, uniqueness, the restriction of the total map, √4 = 2 and the value at −4 (T642). This task adds the rows of the set, the inclusion, the admission and the radical to the file of the unit, points `mor.sets.real_sqrt` to the radical, gives `NumberSystems.sqrt` the identifier `mor.sets.real_sqrt_totalized`, imports the file and tests the rows."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: √4 = 2; the admission of −4 is refuted; the total map sends −4 to 0; the two inverse equations hold for every nonnegative x."

### Unit U136: T650
Paths: LeanCategories/Catalogue/Semantics/Algebra/PolynomialRootMultiplicity.lean
Budget: 0.5h
Agent: open-standard
- [x] T650 id = "T650"
    order = 135
    prerequisites = []
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T650 and the passing recipes of its acceptance"}
    goals = []
    description = "The multiplicity of a root over a commutative ring. Agent: open-standard. For a polynomial p ≠ 0 over a commutative ring R and a ∈ R the number k is at most the multiplicity of a exactly when (x − a)^k divides p, and the roots are the elements of multiplicity at least 1. The pairs of p and a proof that its set of roots is finite form a set with an admission. Over an integral domain every p ≠ 0 belongs to it, and the finite set is the registered set of roots. These are the three declarations that T070 registers, with the theorems that connect them. The file, its statements, hints and check are given in full. Full text: [records/units/T650.md](records/units/T650.md)."
    acceptance = "just test-file on PolynomialRootMultiplicity.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the greatest power, on the roots, on finiteness over a domain and on the registered set of roots."

### Unit U137: T651
Paths: LeanCategories/Catalogue/Semantics/Algebra/PolynomialRootExamples.lean
Budget: 1h
Agent: open-high
- [x] T651 id = "T651"
    order = 136
    prerequisites = ["T650"]
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T651 and the passing recipes of its acceptance"}
    goals = []
    description = "Roots over ℤ/8 and over ℚ × ℚ. Agent: open-high. Over ℤ/8 the polynomial x² − 1 has the roots 1, 3, 5 and 7, each of multiplicity 1. Over ℚ × ℚ the polynomial (1, 0) x has the roots (0, b), which are infinitely many, so it is not in the domain of the finite set of roots. These are the acceptance values of T070. They show that a polynomial of degree 2 can have four roots and that finiteness is a condition. The file, its statements, hints and check are given in full. Full text: [records/units/T651.md](records/units/T651.md)."
    acceptance = "just test-file on PolynomialRootExamples.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the four roots, on their multiplicity and on the infinite set of roots over ℚ × ℚ."

### Unit U138: T070
Paths: LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean, LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean, LeanCategories/Catalogue/Semantics/Algebra/PolynomialRootMultiplicity.lean, LeanCategories/Catalogue/Semantics/Algebra/PolynomialRootExamples.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T070 id = "T070"
    order = 137
    prerequisites = ["T650", "T651"]
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T070 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the multiplicity of a root over every commutative ring (issue #218, FR-038): for p ≠ 0 and a ∈ R the greatest k such that (X − a)^k divides p, `mor.sets.polynomial_root_multiplicity`, and the set of roots {a : p(a) = 0}, which are the a with multiplicity ≥ 1, `mor.sets.polynomial_general_root_support`. Agent: frontier. Register the pairs (p, h) with h a proof that this set is finite, `obj.sets.finite_root_polynomials`, with admission `mor.sets.polynomial_finite_root_admit`. Sources: Mathlib `Polynomial.rootMultiplicity`, `Polynomial.rootSet`. Delivered by units: the multiplicity, the set of roots, the polynomials with finitely many roots, their admission and the case of an integral domain (T650); the examples over ℤ/8 and ℚ × ℚ (T651). This task adds the four rows to the file of T650, imports both files and tests the rows; the zero polynomial is refused by the domain `nonzeroPolynomials`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: X² − 1 over ℤ/8 has the roots 1, 3, 5, 7, each with multiplicity 1; the polynomial (1, 0)·X over ℚ × ℚ has infinitely many roots (0, b) and is refused by the admission; the zero polynomial is refused."

### Unit U139: T652
Paths: LeanCategories/Catalogue/Semantics/Algebra/PolynomialRootMultisets.lean
Budget: 1h
Agent: open-high
- [x] T652 id = "T652"
    order = 138
    prerequisites = ["T650"]
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T652 and the passing recipes of its acceptance"}
    goals = []
    description = "The multiset of the roots of a polynomial. Agent: open-high. For a polynomial with finitely many roots over a commutative ring the multiset of the roots contains each root as often as its multiplicity. Over an integral domain it is Mathlib's `Polynomial.roots`. The polynomial (x − 1)²(x + 2) over ℚ has the roots 1, 1, −2, which is not the multiset of the set {1, −2}. `rootMultiset` is the declaration that T629 registers, with its characterization by the counts. The file, its statements, hints and check are given in full. Full text: [records/units/T652.md](records/units/T652.md)."
    acceptance = "just test-file on PolynomialRootMultisets.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the counts, on the elements, on `Polynomial.roots` and on the cubic over ℚ."

### Unit U140: T653
Paths: LeanCategories/Catalogue/Semantics/Foundation/MultisetOccurrences.lean
Budget: 1h
Agent: open-high
- [x] T653 id = "T653"
    order = 139
    prerequisites = []
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T653 and the passing recipes of its acceptance"}
    goals = []
    description = "The occurrences of a multiset. Agent: open-high. For a finite multiset M of elements of X an occurrence is a pair (x, i) with i < count(x, M). The set of the occurrences is finite with card(M) elements, and the map (x, i) ↦ x has count(x, M) elements over x and the elements of M as its image. T629 registers this set with its map; it turns a multiset into a family without a choice of an order. The file, its statements, hints and check are given in full. Full text: [records/units/T653.md](records/units/T653.md)."
    acceptance = "just test-file on MultisetOccurrences.lean passes, and the check command of the record prints `accepted`. It repeats the statements on finiteness, on the two cardinals, on the image and on {1, 1, −2}."

### Unit U141: T629
Paths: LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean, LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean, LeanCategories/Catalogue/Semantics/Algebra/PolynomialRootMultisets.lean, LeanCategories/Catalogue/Semantics/Foundation/MultisetOccurrences.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T629 id = "T629"
    order = 140
    prerequisites = ["T070", "T652", "T653"]
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T629 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the multiset of roots `mor.sets.polynomial_root_multiset` on the domain of T070 (FR-038): the count at a is the multiplicity of a. Agent: frontier. Prove that over an integral domain it equals `Polynomial.roots` and that its set of distinct elements is `mor.sets.polynomial_roots`. For a multiset M register the set of pairs (x, i) with i < count(M, x), its map to the labels x, and the theorem that it has card(M) elements. Sources: Mathlib `Polynomial.count_roots`, `Polynomial.mem_roots`. Delivered by units: the multiset of roots, its counts, the comparison with `Polynomial.roots` and the roots 1, 1, −2 (T652); the pairs (x, i) of a multiset, their number card(M) and the map to the labels (T653). This task adds the rows to the files of the units, imports them, proves that the distinct elements over an integral domain are `mor.sets.polynomial_roots`, proves the count 4 for x² − 1 over ℤ/8 from T651 and tests the rows."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: (X − 1)²(X + 2) over ℚ has the roots 1, 1, −2, with count 2 at 1 and count 1 at −2 and 3 pairs; this multiset is not the multiset of the set {1, −2}; the multiset of X² − 1 over ℤ/8 has 4 elements."

### Unit U142: T654
Paths: LeanCategories/Catalogue/Semantics/Algebra/ComplexSquareRoots.lean
Budget: 1h
Agent: open-high
- [x] T654 id = "T654"
    order = 141
    prerequisites = []
    requirements = ["FR-035"]
    evidence = {"pending": "the commit that implements T654 and the passing recipes of its acceptance"}
    goals = []
    description = "The two square roots of a complex number and the principal one. Agent: open-high. The radical of z ∈ ℂ is the multiset of the roots of x² − z. It is {w, −w} for every w with w² = z, it has two elements with multiplicity, and they are different exactly for z ≠ 0. The principal square root is the only w with w² = z and Re w > 0, or Re w = 0 and Im w ≥ 0. For z = −4 the radical is {2i, −2i} and the principal root is 2i. `complexSqrt` and `complexRadical` are the two declarations that T628 registers. The file, its statements, hints and check are given in full. Full text: [records/units/T654.md](records/units/T654.md)."
    acceptance = "just test-file on ComplexSquareRoots.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the square, on the half plane and uniqueness, on the radical {w, −w}, on its cardinal and on the values at −4 and 0."

### Unit U143: T628
Paths: LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean, LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean, LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean, LeanCategories/Catalogue/Semantics/Algebra/ComplexSquareRoots.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T628 id = "T628"
    order = 142
    prerequisites = ["T067", "T629", "T654"]
    requirements = ["FR-035"]
    evidence = {"pending": "the commit that implements T628 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the two complex radicals (FR-035, decision D21). Agent: frontier. `mor.sets.complex_radical` sends z to the multiset of roots of X² − z, which has 2 elements with multiplicity. `mor.sets.complex_sqrt` is the principal branch: the unique w with w² = z and (Re w > 0, or Re w = 0 and Im w ≥ 0). A written √z with z ∈ ℂ resolves to neither; the call names one of them. Sources: Mathlib `Complex.cpow`, `Complex.cpow_nat_inv_pow`, `Polynomial.roots`. Delivered by units: both maps, the characterization of the principal root, the radical {w, −w}, its cardinal, the case of two different elements and the values at −4 and 0 (T654). This task adds the two rows to the file of the unit, imports it, settles that a written √z names neither, and tests the rows."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: the radical of −4 is {2i, −2i} and its principal root is 2i; the radical of −3 has two different elements; the radical of 0 is 0 with multiplicity 2; for z ≠ 0 with a square root w the radical is {w, −w}."

## Milestone v3.742: Truncate a power series and extend its coefficients
Deliverable: Truncation is an algebra map to the indicated quotient. An injection of coefficient rings induces the registered inclusion of series.
Inspect: Inspect truncation modulo tⁿ and compare the images of coefficients in SeriesTests.lean.
Acceptance: just test-ci

### Unit U144: T655
Paths: LeanCategories/Catalogue/Semantics/Algebra/PowerSeriesTruncation.lean
Budget: 1h
Agent: open-high
- [x] T655 id = "T655"
    order = 143
    prerequisites = []
    requirements = ["FR-039"]
    evidence = {"pending": "the commit that implements T655 and the passing recipes of its acceptance"}
    goals = []
    description = "The truncation of a power series. Agent: open-high. The truncation R[[t]] → R[[t]]/(tⁿ) is a map of R-algebras. Two series have the same truncation exactly when their coefficients below n agree, and the polynomials of degree less than n map bijectively and R-linearly onto the target. For n = 0 the target is the zero ring. `truncation` and `polynomialClass` are the two declarations that T071 registers. The file, its statements, hints and check are given in full. Full text: [records/units/T655.md](records/units/T655.md)."
    acceptance = "just test-file on PowerSeriesTruncation.lean passes, and the check command of the record prints `accepted`. It repeats the statements on equal truncations, on the bijection with the polynomials of degree less than n, on ∑ (k + 1) t^k for n = 3 and on n = 0."

### Unit U145: T071
Paths: LeanCategories/Catalogue/Semantics/Algebra/Series.lean, LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean, LeanCategories/Catalogue/Semantics/Algebra/PowerSeriesTruncation.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T071 id = "T071"
    order = 144
    prerequisites = ["T019", "T655"]
    requirements = ["FR-039"]
    evidence = {"pending": "the commit that implements T071 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the truncation R[[t]] → R[[t]]/(tⁿ) as a morphism of R-algebras, `mor.sets.power_series_truncation` (issue #219, FR-039), with the isomorphism of R-modules of its target with the polynomials of degree < n and the written form Σ_{k<n} a_k t^k + O(tⁿ). Agent: frontier. Sources: Mathlib `PowerSeries.trunc`, `PowerSeries.X`, `Ideal.Quotient.mkₐ`, `Ideal.span`. Delivered by units: the morphism of R-algebras, equality by the coefficients below n, the linear bijection with the polynomials of degree less than n, the example at n = 3 and the case n = 0 (T655). This task adds the row and the written form to the file of the unit, imports it and tests both."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean: the truncation of Σ (k + 1) t^k at n = 3 is 1 + 2t + 3t² + O(t³); two series have equal truncations exactly when their coefficients below n agree; the case n = 0 gives the zero ring."

### Unit U146: T656
Paths: LeanCategories/Catalogue/Semantics/Algebra/PowerSeriesInclusions.lean
Budget: 0.5h
Agent: open-high
- [x] T656 id = "T656"
    order = 145
    prerequisites = []
    requirements = ["FR-040"]
    evidence = {"pending": "the commit that implements T656 and the passing recipes of its acceptance"}
    goals = []
    description = "Inclusions of power series rings. Agent: open-high. A map of commutative rings f : R → S acts on the coefficients of power series, functorially. The map R[[t]] → S[[t]] is a monomorphism of sets exactly when f is injective. This gives the inclusion ℚ[[t]] ⊆ ℝ[[t]], and the reduction ℤ → ℤ/2 gives none. `powerSeriesInclusion` is the declaration that T072 registers as `incl.sets.power_series_map`. The file, its statements, hints and check are given in full. Full text: [records/units/T656.md](records/units/T656.md)."
    acceptance = "just test-file on PowerSeriesInclusions.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the coefficients, on identity and composition, on monomorphisms and on the two examples."

### Unit U147: T072
Paths: LeanCategories/Catalogue/Semantics/Algebra/Series.lean, LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean, LeanCategories/Catalogue/Semantics/Algebra/PowerSeriesInclusions.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 1h
Agent: frontier
- [ ] T072 id = "T072"
    order = 146
    prerequisites = ["T656"]
    requirements = ["FR-040"]
    evidence = {"pending": "the commit that implements T072 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the inclusion R[[t]] → S[[t]] of an injective ring map R → S, `incl.sets.power_series_map` (issue #220, FR-040). Agent: frontier. Source: Mathlib `PowerSeries.map`. Delivered by units: the map on coefficients, functoriality, the criterion for a monomorphism, ℚ[[t]] ⊆ ℝ[[t]] and the refusal of ℤ → ℤ/2 (T656). This task adds the row to the file of the unit, imports it and tests the row."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean: ℚ[[t]] ⊆ ℝ[[t]] is a registered inclusion that keeps each coefficient; the reduction ℤ → ℤ/2 is refused, because it is not injective."

## Milestone v3.2: Recover the rank and kernel of a linear map given by a formula
Deliverable: A formula determines its matrix where applicable. The rank, kernel, determinant and invertibility tests distinguish different base fields, including the derivative examples.
Inspect: Compare (x + y, x − y) over ℚ and ℤ/2 and the kernels of differentiation in LinearMapsTests.lean.
Acceptance: just test-push

### Unit U148: T657
Paths: LeanCategories/Catalogue/Semantics/Algebra/MatrixUnits.lean
Budget: 0.5h
Agent: open-standard
- [x] T657 id = "T657"
    order = 147
    prerequisites = []
    requirements = ["FR-041"]
    evidence = {"pending": "the commit that implements T657 and the passing recipes of its acceptance"}
    goals = []
    description = "The units among the square matrices. Agent: open-standard. An n × n matrix over a commutative ring R is a unit exactly when its determinant is a unit of R: over ℚ when it is not 0, over ℤ when it is 1 or −1. The matrix (1, 2; 3, 4) of determinant −2 is a unit over ℚ and not over ℤ, (1, 2; 2, 4) is no unit over ℚ, and the empty matrix is a unit. `matrixIsUnit` is the predicate that T073 registers, and `matrixIsUnit_rationals` is the criterion of its procedure. The file, its statements, hints and check are given in full. Full text: [records/units/T657.md](records/units/T657.md)."
    acceptance = "just test-file on MatrixUnits.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the inverse, on the determinant over R, ℚ and ℤ, on the four matrices and on the empty matrix."

### Unit U149: T073
Paths: LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/Catalogue/Semantics/EvidenceTests.lean, LeanCategories/Catalogue/Semantics/Algebra/MatrixUnits.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T073 id = "T073"
    order = 148
    prerequisites = ["T657"]
    requirements = ["FR-041"]
    evidence = {"pending": "the commit that implements T073 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the predicate `mor.sets.matrix_is_unit` on n × n matrices over a commutative ring R (issue #221, FR-041): M is a unit exactly when det M is a unit of R. Agent: frontier. The procedure computes det M for a closed matrix over ℚ; no procedure is stated for other rings. Sources: Mathlib `IsUnit`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.det`. Delivered by units: the predicate, the criterion by the determinant over R, ℚ and ℤ and the values (T657). This task adds the row to the file of the unit, writes the procedure from `matrixIsUnit_rationals`, imports the file and tests both."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: the matrix (1, 2; 3, 4) over ℚ is proved a unit (determinant −2) and (1, 2; 2, 4) is refuted; over ℤ the matrix (1, 2; 3, 4) is not a unit; the empty matrix (n = 0) is a unit."

### Unit U150: T658
Paths: LeanCategories/Catalogue/Semantics/Modules/FormulaLinearMaps.lean
Budget: 1h
Agent: open-high
- [x] T658 id = "T658"
    order = 149
    prerequisites = []
    requirements = ["FR-042"]
    evidence = {"pending": "the commit that implements T658 and the passing recipes of its acceptance"}
    goals = []
    description = "The matrix of a linear map given by a formula. Agent: open-high. Let R be a commutative ring. A function f : Rⁿ → Rᵐ is R-linear exactly when each coordinate of f(x) is a sum of constants times the variables x_j. A linear f is the registered morphism of the matrix with the columns f(e_j), and the matrix is determined by f. T074 registers the matrix of a formula; the criterion is what its procedure uses to accept a formula. The file, its statements, hints and check are given in full. Full text: [records/units/T658.md](records/units/T658.md)."
    acceptance = "just test-file on FormulaLinearMaps.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values, on the matrix, on the criterion and on the recovery of M."

### Unit U151: T659
Paths: LeanCategories/Catalogue/Semantics/Modules/FormulaLinearMapExamples.lean
Budget: 1h
Agent: open-high
- [x] T659 id = "T659"
    order = 150
    prerequisites = ["T658"]
    requirements = ["FR-042"]
    evidence = {"pending": "the commit that implements T659 and the passing recipes of its acceptance"}
    goals = []
    description = "The formula (x, y) ↦ (x + y, x − y) over ℚ and over ℤ/2. Agent: open-high. The formula defines a linear map over every commutative ring, with the matrix (1, 1; 1, −1). Its kernel is given by y = −x and 2x = 0: it is 0 over ℚ and {(0, 0), (1, 1)} over ℤ/2. The formulas (xy, 0) and (x + 1, y) do not define linear maps over ℚ. These are the acceptance values of T074. The kernel over ℤ/2 shows that the ring belongs to the data of the map. The file, its statements, hints and check are given in full. Full text: [records/units/T659.md](records/units/T659.md)."
    acceptance = "just test-file on FormulaLinearMapExamples.lean passes, and the check command of the record prints `accepted`. It repeats the statements on linearity, on the matrix, on the kernel over R, ℚ and ℤ/2 and on the two refused formulas."

### Unit U152: T074
Paths: LeanCategories/Catalogue/Semantics/Modules/LinearMaps.lean, LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean, LeanCategories/Catalogue/Semantics/Modules/FormulaLinearMaps.lean, LeanCategories/Catalogue/Semantics/Modules/FormulaLinearMapExamples.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T074 id = "T074"
    order = 151
    prerequisites = ["T658", "T659", "dzackgarza/lean-categories#1:T4417"]
    requirements = ["FR-042"]
    evidence = {"pending": "the commit that implements T074 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `mor.modules.formula_linear_map` (issue #217, FR-042, decision D23): a function f : Rⁿ → Rᵐ together with a proof that it is R-linear gives a morphism of R-modules with the same values. Agent: frontier. A procedure proves linearity when each coordinate is a sum of constants times variables. Prove that the matrix of the result is the matrix of the existing matrix rows. Sources: Mathlib `IsLinearMap`, `LinearMap.pi`, `LinearMap.toMatrix'`, `Matrix.toLin'`. Delivered by units: the morphism of a linear formula, its matrix and the criterion by coordinates (T658); the formula (x + y, x − y) with its kernel over ℚ and ℤ/2 and the two refusals (T659). The registered admission of linear functions and the procedure `linearEvidence` exist in `Modules/LinearMaps.lean`; this task connects the new row with them, adds it to the file of T658, imports both files and tests the row."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: (x, y) ↦ (x + y, x − y) on ℚ² is admitted and its kernel is 0 by the kernel row; the same formula over ℤ/2 is admitted and its kernel is {(0, 0), (1, 1)}; (x, y) ↦ (xy, 0) and (x, y) ↦ (x + 1, y) are refused."

### Unit U153: T660
Paths: LeanCategories/Catalogue/Semantics/Algebra/MatrixRankNullity.lean
Budget: 1h
Agent: open-high
- [x] T660 id = "T660"
    order = 152
    prerequisites = []
    requirements = ["FR-042"]
    evidence = {"pending": "the commit that implements T660 and the passing recipes of its acceptance"}
    goals = []
    description = "Rank, kernel and determinant of a matrix over a field. Agent: open-high. For an n × n matrix over a field the rank plus the dimension of the kernel is n, and the rank is n exactly when the determinant is not 0. Over ℚ the matrix (1, 2; 2, 4) has rank 1, and the span of (1, 0), (0, 1) and (1, 1) in ℚ² has dimension 2. T631 compares the rank of a linear map with these registered numbers; the two values are its acceptance values. The file, its statements, hints and check are given in full. Full text: [records/units/T660.md](records/units/T660.md)."
    acceptance = "just test-file on MatrixRankNullity.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the dimension of the kernel, on the determinant, on (1, 2; 2, 4) and on the span of three vectors."

### Unit U154: T631
Paths: LeanCategories/Catalogue/Semantics/Modules/LinearMaps.lean, LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean, LeanCategories/Catalogue/Semantics/Modules/Rank.lean, LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean, LeanCategories/Catalogue/Semantics/Algebra/MatrixRankNullity.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T631 id = "T631"
    order = 153
    prerequisites = ["T074", "T660"]
    requirements = ["FR-042"]
    evidence = {"pending": "the commit that implements T631 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the rank of a linear map over a field as the cardinal rank of its image, the composite of the image row and the rank row (FR-042). Agent: frontier. Compare it with the natural-valued rank of a matrix and with the natural-valued dimension of a span through the map from ℕ to cardinals. The map and its image remain results of their own rows. Sources: Mathlib `LinearMap.range`, `LinearMap.rank`, `Matrix.rank_eq_finrank_range_toLin`. Delivered by units: the dimension of the kernel, the criterion by the determinant, the rank 1 of (1, 2; 2, 4) and the dimension 2 of the span (T660). That the cardinal rank of the image is the registered rank of a square matrix is proved on `main` as `rank_cardinal_image`. This task adds the row, imports the file of the unit and tests both rows."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: over ℚ the matrix (1, 2; 2, 4) has rank 1 by both rows; the span of (1, 0), (0, 1), (1, 1) in ℚ² has dimension 2; the zero map has rank 0."

### Unit U159: T663
Paths: LeanCategories/Catalogue/Semantics/Algebra/PolynomialDerivativeMap.lean
Budget: 1h
Agent: open-high
- [x] T663 id = "T663"
    order = 154
    prerequisites = []
    requirements = ["FR-044"]
    evidence = {"pending": "the commit that implements T663 and the passing recipes of its acceptance"}
    goals = []
    description = "The derivative of polynomials as a map of modules. Agent: open-high. For a commutative ring R the derivative R[x] → R[x] is a map of R-modules, the only one that sends x^n to n x^(n−1). Its underlying map is the registered one. Over a domain of characteristic 0 its kernel is the set of the constants; over ℤ/2 it contains x². For R ≠ 0 no map of rings has its values. `derivativeMap` is the declaration that T076 registers, with the comparison and the refusal of its acceptance. The file, its statements, hints and check are given in full. Full text: [records/units/T663.md](records/units/T663.md)."
    acceptance = "just test-file on PolynomialDerivativeMap.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the registered map, on the kernel in characteristic 0 and over ℤ/2, on uniqueness and on the refusal as a map of rings."

### Unit U160: T076
Paths: LeanCategories/Catalogue/Semantics/Algebra/Differentials.lean, LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean, LeanCategories/Catalogue/Semantics/Algebra/PolynomialDerivativeMap.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 1h
Agent: frontier
- [ ] T076 id = "T076"
    order = 155
    prerequisites = ["T663"]
    requirements = ["FR-044"]
    evidence = {"pending": "the commit that implements T076 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the derivative R[x] → R[x] as a morphism of R-modules, `mor.modules.polynomial_derivative` (issue #223, FR-044), with the theorem that its underlying map is `mor.sets.polynomial_derivative`. Agent: frontier. Source: Mathlib `Polynomial.derivative`. Delivered by units: the map of modules, its underlying map, uniqueness, the kernels and the refusal as a map of rings (T663). This task adds the row to the file of the unit, imports it and tests the kernels through the kernel row."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: over ℚ its kernel, by the kernel row, is the set of constants; over ℤ/2 the kernel contains x²; it is refused as a morphism of rings, because (x · x)′ = 2x and x′ · x′ = 1 differ over ℚ."

## Milestone v3.743: Relate a cyclic module to its annihilator and generators
Deliverable: A user can form ℤ/n, identify its annihilator, and compare a principal ideal with the ideal of a finite family using its gcd.
Inspect: Compare the registered cyclicity witness, the annihilator of ℤ/n and the two generating families in IdealTests.lean.
Acceptance: just test-push

### Unit U155: T661
Paths: LeanCategories/Catalogue/Semantics/Modules/ResidueModuleAnnihilators.lean
Budget: 1h
Agent: open-high
- [x] T661 id = "T661"
    order = 156
    prerequisites = []
    requirements = ["FR-043", "FR-046"]
    evidence = {"pending": "the commit that implements T661 and the passing recipes of its acceptance"}
    goals = []
    description = "The annihilator of the integer module ℤ/n. Agent: open-high. The annihilator of the ℤ-module ℤ/n is the principal ideal (n). Two integers generate the same ideal exactly when they are equal up to the sign, so (4) = (−4); the number 12 is in (4) and 6 is not. The module ℤ/n is 0 exactly for n = 1, and ℤ/0 is ℤ. T075 needs the annihilator and the cases n = 0 and n = 1; T078 needs the case n = 4 and the ideal (4). The file, its statements, hints and check are given in full. Full text: [records/units/T661.md](records/units/T661.md)."
    acceptance = "just test-file on ResidueModuleAnnihilators.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the annihilator, on two generators of an ideal, on (4) and on n = 0 and n = 1."

### Unit U156: T075
Paths: LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean, LeanCategories/Catalogue/Semantics/Modules/ResidueModuleAnnihilators.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T075 id = "T075"
    order = 157
    prerequisites = ["T019", "T661"]
    requirements = ["FR-043"]
    evidence = {"pending": "the commit that implements T075 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `obj.modules.integers_mod`, the ℤ-module ℤ/n, with its written form ℤ/n in Modules(ℤ) and its underlying set (issue #222, FR-043). Agent: frontier. Prove that it is the restriction of scalars along ℤ → ℤ/n of the regular module of ℤ/n, with the same action, and that its annihilator is the ideal (n). Sources: Mathlib `ZMod`, `AddCommGroup.toIntModule`, `ModuleCat.restrictScalars`. Delivered by units: the annihilator (n), and the cases n = 0 and n = 1 (T661). The module `integerResidueModule` and its action `action_formula` exist in `Modules/IntegerResidueModules.lean`, where it is defined by the restriction of scalars. This task registers the row and its written form, imports the file of the unit and tests them."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: ℤ/4 in Modules(ℤ) reads to the row and 5 · 1 = 1 in it; ℤ/0 is ℤ; ℤ/1 is the zero module."

### Unit U157: T662
Paths: LeanCategories/Catalogue/Semantics/Modules/CyclicModules.lean
Budget: 1h
Agent: open-high
- [x] T662 id = "T662"
    order = 158
    prerequisites = []
    requirements = ["FR-043"]
    evidence = {"pending": "the commit that implements T662 and the passing recipes of its acceptance"}
    goals = []
    description = "Cyclic modules over a ring. Agent: open-high. A left module M over a ring R is cyclic when an epimorphism from the regular module R onto M exists, that is, when all elements of M are the multiples of one element. The property is closed under isomorphisms and under images of epimorphisms. The ℤ-modules ℤ/n and ℤ/2 × ℤ/3 are cyclic, and ℤ/2 × ℤ/2 is not. `cyclicModules` and its inclusion are the category and the functor that T632 registers. The file, its statements, hints and check are given in full. Full text: [records/units/T662.md](records/units/T662.md)."
    acceptance = "just test-file on CyclicModules.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the criterion by a generator, on epimorphisms and isomorphisms, on ℤ/n and on the two products."

### Unit U158: T632
Paths: LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean, LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean, LeanCategories/Catalogue/Semantics/Modules/CyclicModules.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T632 id = "T632"
    order = 159
    prerequisites = ["T075", "T662"]
    requirements = ["FR-043"]
    evidence = {"pending": "the commit that implements T632 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the full subcategory of cyclic R-modules for a ring R (FR-043): the property is the existence of an epimorphism from the regular module R to M, equivalently of m ∈ M with r ↦ rm surjective. Agent: frontier. The property contains no chosen generator; a module with a chosen epimorphism R → M is a separate category with a forgetful functor to the subcategory. The forgetful inclusion into R-modules is structural. Delivered by units: the property, the full subcategory with its inclusion, the criterion by a generator, quotients, ℤ/n, ℤ/2 × ℤ/3 and ℤ/2 × ℤ/2 (T662). This task adds the row to the file of the unit, declares the category of modules with a chosen epimorphism, imports the file and tests both on ℤ/4."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: ℤ/n is cyclic with the quotient map as proof; ℤ/2 × ℤ/3 is cyclic and ℤ/2 × ℤ/2 is refuted; the generators 1 and 3 of ℤ/4 give one object of the subcategory and two objects of the category with chosen epimorphism."

### Unit U161: T078
Paths: LeanCategories/Catalogue/Semantics/Modules/Operations.lean, LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean, LeanCategories/Catalogue/Semantics/Modules/ResidueModuleAnnihilators.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 2h
Agent: frontier
- [ ] T078 id = "T078"
    order = 160
    prerequisites = ["T019", "T661"]
    requirements = ["FR-046"]
    evidence = {"pending": "the commit that implements T078 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the principal ideal (a) of a commutative ring with its written form (issue #225, FR-046), as an object of the category in which the annihilator of a module takes its value, and prove Ann_ℤ(ℤ/4) = (4) for `fun.modules.annihilator`. Agent: frontier. Sources: Mathlib `Ideal.span`, `Module.annihilator`. Delivered by units: the annihilator of ℤ/n, equality of principal ideals of ℤ and the ideal (4) (T661). This task registers the row and its written form and tests them."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean: (4) reads to the principal ideal of ℤ; the annihilator theorem holds; (4) = (−4); 6 is not in (4)."

### Unit U162: T664
Paths: LeanCategories/Catalogue/Semantics/Modules/FinitelyGeneratedIdeals.lean
Budget: 1h
Agent: open-high
- [x] T664 id = "T664"
    order = 161
    prerequisites = []
    requirements = ["FR-046", "FR-017"]
    evidence = {"pending": "the commit that implements T664 and the passing recipes of its acceptance"}
    goals = []
    description = "The ideal generated by a finite family and its generator over ℤ. Agent: open-high. A family a₁, …, aₙ in a commutative ring R gives the map Rⁿ → R, v ↦ ∑ v_i a_i, and the ideal generated by the family is its image. Every ideal of ℤ has exactly one generator g ≥ 0. For the ideal of a family it is the greatest common divisor of the family: (12, 18, 30) gives 6, (−4) gives 4 and the empty family gives 0. `familyMap`, `familyIdeal` and `integerGenerator` are the declarations that T633 registers. The file, its statements, hints and check are given in full. Full text: [records/units/T664.md](records/units/T664.md)."
    acceptance = "just test-file on FinitelyGeneratedIdeals.lean passes, and the check command of the record prints `accepted`. It repeats the statements on the values of the map, on the ideal as its image, on the generator of an ideal of ℤ, on common divisors and on the three families."

### Unit U163: T633
Paths: LeanCategories/Catalogue/Semantics/Modules/Operations.lean, LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean, LeanCategories/Catalogue/Semantics/Modules/FinitelyGeneratedIdeals.lean, LeanCategories/Catalogue/Semantics.lean
Budget: 3h
Agent: frontier
- [ ] T633 id = "T633"
    order = 162
    prerequisites = ["T078", "T618", "T664", "T649"]
    requirements = ["FR-046", "FR-017"]
    evidence = {"pending": "the commit that implements T633 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the ideal generated by a finite family a₁, …, aₙ of a commutative ring R (FR-046): it is the image of Rⁿ → R, e_i ↦ a_i, with this epimorphism onto the ideal and the inclusion into R, and the family is a point of its fibre of generating families. Agent: frontier. Over ℤ register the generator g ≥ 0 of an ideal as the chosen generator; the greatest common divisor of a finite family is the composite. Sources: Mathlib `Finsupp.range_linearCombination`, `Ideal.span_singleton_generator`, `span_gcd`. Delivered by units: the map Rⁿ → R, the ideal as its image, the generator g ≥ 0 over ℤ with its divisibility property and the three families (T664). This task adds the rows to the file of the unit, declares the generator as a choice, proves that (2, x) in ℤ[x] is not principal from T649, imports the file and tests the rows."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean: the family (12, 18, 30) gives the ideal (6) and the number 6; (−4) gives 4; the empty family gives the ideal 0 and the number 0; (2, x) in ℤ[x] is generated by 2 elements and is not principal."

## Milestone v3.86: Forget scheme and metric structure through topological spaces
Deliverable: Schemes reach sets through their underlying spaces. A nonexpanding metric map gives the expected continuous map.
Inspect: In ScaffoldingReachTests.lean compare the scheme path and the metric maps x ↦ x/2 and x ↦ 2x on ℝ.
Acceptance: just test-push

### Unit U164: T046
Paths: LeanCategories/Catalogue/Semantics/Foundation/TopologicalSpaces.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Budget: 3h
Agent: standard
- [ ] T046 id = "T046"
    order = 163
    prerequisites = ["T613"]
    requirements = ["FR-023"]
    evidence = {"pending": "the commit that implements T046 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the category of topological spaces with continuous maps and its structural functor to sets, and the structural functor from schemes to topological spaces (issue #202, FR-023, decision D18). Sources: Mathlib `TopCat`, `AlgebraicGeometry.Scheme.forgetToTop`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.schemes reaches cat.sets through topological spaces and cat.schemes_over reaches it through its functor to schemes; the map ℝ → ℝ that is 0 for x < 0 and 1 for x ≥ 0 is refused as a map of spaces."

### Unit U165: T634
Paths: LeanCategories/Catalogue/Semantics/Foundation/TopologicalSpaces.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Budget: 3h
Agent: standard
- [ ] T634 id = "T634"
    order = 164
    prerequisites = ["T046"]
    requirements = ["FR-023"]
    evidence = {"pending": "the commit that implements T634 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the category of metric spaces with maps f such that d(f x, f y) ≤ d(x, y), its identities and composition, and the structural functor to topological spaces. A topological space carries no metric. Sources: Mathlib `LipschitzWith` with constant 1, `LipschitzWith.comp`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: x ↦ x/2 on ℝ is a morphism and x ↦ 2x is refused; the image of ℝ in topological spaces is ℝ with its usual topology; the registry has no functor from topological spaces to metric spaces."

## Milestone v4.740: View an ideal as a subobject of the regular module
Deliverable: Inclusions of ideals induce the corresponding maps of subobjects. The underlying objects can be recovered along the refinement and order routes.
Inspect: Trace an inclusion of ideals through the subobject and refinement edges in ScaffoldingReachTests.lean.
Acceptance: just test-push

### Unit U166: T703
Paths: LeanCategories/CategoryTheory/CorePartialOrder.lean
Budget: 0.5h
Agent: open-high
- [x] T703 id = "T703"
    order = 165
    prerequisites = []
    requirements = ["FR-024"]
    evidence = {"pending": "the commit that implements T703 and the passing recipes of its acceptance"}
    goals = []
    description = "The core of a partial order is the discrete category on its elements. Agent: open-high. For a partial order P, seen as a category, the maximal groupoid Core(P) is equivalent to the discrete category on the elements of P. The equivalence and its inverse fix every element. In a preorder x and y are isomorphic exactly when x ≤ y and y ≤ x, so antisymmetry is needed. For the ideals of a ring this is the comparison of the ideals with inclusions and `cat.ideals_r`, which T048 states. The file, its statements, hints and check are given in full. Full text: [records/units/T703.md](records/units/T703.md)."
    acceptance = "just test-file on CorePartialOrder.lean passes, and the check command of the record prints `accepted`. It repeats that the equivalence and its inverse fix every element, and the criterion for isomorphic elements of a preorder."

### Unit U167: T701
Paths: LeanCategories/Modules/IdealSubobjects.lean
Budget: 0.5h
Agent: open-high
- [x] T701 id = "T701"
    order = 166
    prerequisites = []
    requirements = ["FR-024"]
    evidence = {"pending": "the commit that implements T701 and the passing recipes of its acceptance"}
    goals = []
    description = "An ideal is a subobject of the regular module, as a functor. Agent: open-high. For every ring R the assignment I ↦ (I ↪ R) is a functor from the left ideals of R, ordered by inclusion, to the category of monomorphisms of R-modules. An inclusion I ≤ J goes to the commutative square with the inclusion I → J on the left and the identity of R on the right. This is the functor that T048 registers from ideals to subobjects of modules. The file, its statements, hints and check are given in full. Full text: [records/units/T701.md](records/units/T701.md)."
    acceptance = "just test-file on IdealSubobjects.lean passes, and the check command of the record prints `accepted`. It repeats that the subobject of I has the image I, that the left side of the square of I ≤ J is the inclusion, and that its right side is the identity of R."

### Unit U168: T702
Paths: LeanCategories/Modules/IdealSubobjectMaps.lean
Budget: 1h
Agent: open-high
- [x] T702 id = "T702"
    order = 167
    prerequisites = ["T701"]
    requirements = ["FR-024"]
    evidence = {"pending": "the commit that implements T702 and the passing recipes of its acceptance"}
    goals = []
    description = "The maps of subobjects over the identity are the inclusions of ideals. Agent: open-high. For ideals I and J of a ring R, I ≤ J holds exactly when there is a map of subobjects from I ↪ R to J ↪ R whose right side is the identity of R. The functor from ideals to subobjects is faithful. It is not full: multiplication by 2 is a map from the subobject ℤ to the subobject (2) of ℤ, and ℤ is not contained in (2). The square of (4) ⊆ (2) sends 4 to 4. The acceptance of T048 uses this square, and the refused direction shows which maps the functor does not reach. The file, its statements, hints and check are given in full. Full text: [records/units/T702.md](records/units/T702.md)."
    acceptance = "just test-file on IdealSubobjectMaps.lean passes, and the check command of the record prints `accepted`. It repeats the criterion for I ≤ J, that the functor is faithful and not full, and the value 4 of the square of (4) ⊆ (2)."

### Unit U169: T048
Paths: LeanCategories/Catalogue/Semantics/Modules/Operations.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T048 id = "T048"
    order = 168
    prerequisites = ["T701", "T702", "T703"]
    requirements = ["FR-024"]
    evidence = {"pending": "the commit that implements T048 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor from `cat.ideal_inclusions_r` to `cat.subobjects_modules_r` that sends an ideal I of R to the monomorphism I → R of R-modules and an inclusion of ideals to its triangle (issue #203, FR-024). Agent: frontier. Delivered by units: the functor `idealToSubobject` from the ideals of a ring R, ordered by inclusion, to the monomorphisms of R-modules (T701), the criterion that I ≤ J holds exactly when I → R factors through J → R over the identity, with the example (4) ⊆ (2) (T702), and the equivalence of the core of a partial order with its discrete category, which compares the core of the inclusions with `cat.ideals_r` (T703). Sources: Mathlib `Submodule.subtype`, `CategoryTheory.Subobject.mk`. Import the files of the units in `LeanCategories/All.lean`. The category `cat.ideal_inclusions_r` has no row yet: the library has `cat.ideals_r`, the discrete category of the ideals, and the partial order `Ideal R` as a category. Register the partial order here first. The functor is faithful and not full, because the monomorphisms of modules have more maps than the inclusions."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.ideal_inclusions_r reaches cat.sets through the subobjects of the regular module; the core of this partial order compares with cat.ideals_r; the inclusion (4) ⊆ (2) of ideals of ℤ goes to the triangle over ℤ."

### Unit U170: T050
Paths: LeanCategories/Catalogue/Registry/Semantic.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Budget: 3h
Agent: standard
- [ ] T050 id = "T050"
    order = 169
    prerequisites = []
    requirements = ["FR-025"]
    evidence = {"pending": "the commit that implements T050 and the passing recipes of its acceptance"}
    goals = []
    description = "Derive the functor from a refinement category to its base in `CasCatalogue.SemanticState.structuralEdges`, and refuse a functor row that restates it (issue #204, FR-025, decision D17). Source: Mathlib `CategoryTheory.ObjectProperty.ι`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: each of the seven refinement categories has the derived functor to its base; a test row that restates one of them is refused and the message names the derived functor."

## Milestone v4.1: Recover the module and base ring of a bilinear or quadratic form
Deliverable: The two routes to the base ring agree after forgetting a bilinear or quadratic form and restricting the base category.
Inspect: Compare the two composites from modules over rings in ScaffoldingReachTests.lean, retaining the value module in the form example.
Acceptance: just test-push

### Unit U171: T704
Paths: LeanCategories/Lattices/Valued/ModuleOverRings.lean
Budget: 1h
Agent: open-high
- [x] T704 id = "T704"
    order = 170
    prerequisites = []
    requirements = ["FR-026"]
    evidence = {"pending": "the commit that implements T704 and the passing recipes of its acceptance"}
    goals = []
    description = "The functor from bilinear forms over rings to modules over rings that keeps the module. Agent: open-high. A bilinear form over a varying commutative ring is (R, M, W, b) with b : M × M → W. The assignment (R, M, W, b) ↦ (R, M) is a functor to the modules over varying commutative rings with extension of scalars. Over the category of commutative rings it is the identity. This is the functor that T052 registers. It is the map of Grothendieck constructions given by the projections of each fibre to the module, because base change sends the module M to S ⊗ M. The file, its statements, hints and check are given in full. Full text: [records/units/T704.md](records/units/T704.md)."
    acceptance = "just test-file on ModuleOverRings.lean passes, and the check command of the record prints `accepted`. It repeats that the functor lies over the category of commutative rings and that it sends (R, X) to (R, module of X)."

### Unit U172: T705
Paths: LeanCategories/Lattices/Valued/ModuleAndValues.lean
Budget: 1h
Agent: open-high
- [x] T705 id = "T705"
    order = 171
    prerequisites = ["T704"]
    requirements = ["FR-026"]
    evidence = {"pending": "the commit that implements T705 and the passing recipes of its acceptance"}
    goals = []
    description = "The module and the values of a bilinear form are different functors. Agent: open-high. The form b(x, y) = x₀y₀ on ℤ² with values in ℤ goes to (ℤ, ℤ²) by the functor (R, M, W, b) ↦ (R, M) and to (ℤ, ℤ) by the functor (R, M, W, b) ↦ (R, W); the ranks are 2 and 1. The two functors are not isomorphic: the zero form on the zero module with values in ℤ goes to (ℤ, 0) and to (ℤ, ℤ). This is the acceptance of T052 that the new functor differs from the registered one. The file, its statements, hints and check are given in full. Full text: [records/units/T705.md](records/units/T705.md)."
    acceptance = "just test-file on ModuleAndValues.lean passes, and the check command of the record prints `accepted`. It repeats the images ℤ² and ℤ with the ranks 2 and 1, and that the two functors are not isomorphic."

### Unit U173: T052
Paths: LeanCategories/Catalogue/Semantics/FibrationRegistration.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T052 id = "T052"
    order = 172
    prerequisites = ["T704", "T705"]
    requirements = ["FR-026"]
    evidence = {"pending": "the commit that implements T052 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor (R, M, W, b) ↦ (R, M) from `cat.bilin_forms_over_rings` to `cat.modules_over_rings_ext` (issue #205, FR-026). Agent: frontier. Delivered by units: the functor `BilinFormsOverRings.module`, (R, M, W, b) ↦ (R, M) over the identity of the rings (T704), and the object with ranks 2 and 1 that separates it from the functor to (R, W) (T705). Sources: Mathlib `LinearMap.BilinMap`, `CategoryTheory.Grothendieck.forget`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: the row is structural and differs from fun.bilin_forms.values, which sends the same object to (R, W); on (ℤ, ℤ², ℤ, b) the results have ranks 2 and 1."

### Unit U174: T706
Paths: LeanCategories/Modules/Quadratic/Valued/ModuleOverRings.lean
Budget: 1h
Agent: open-high
- [x] T706 id = "T706"
    order = 173
    prerequisites = []
    requirements = ["FR-027"]
    evidence = {"pending": "the commit that implements T706 and the passing recipes of its acceptance"}
    goals = []
    description = "The functor from quadratic forms over rings to modules over rings that keeps the module. Agent: open-high. A quadratic form over a varying commutative ring is (R, M, W, q) with a quadratic map q : M → W. The assignment (R, M, W, q) ↦ (R, M) is a functor to the modules over varying commutative rings with extension of scalars, and its composite with the functor to rings is the functor (R, M, W, q) ↦ R. This is the functor that T054 registers, with the equation of its acceptance. The file, its statements, hints and check are given in full. Full text: [records/units/T706.md](records/units/T706.md)."
    acceptance = "just test-file on ModuleOverRings.lean passes, and the check command of the record prints `accepted`. It repeats that the composite with the functor to rings is the ring of the form and that the functor sends (R, X) to (R, module of X)."

### Unit U175: T054
Paths: LeanCategories/Catalogue/Semantics/QuadFibrationRegistration.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T054 id = "T054"
    order = 174
    prerequisites = ["T706"]
    requirements = ["FR-027"]
    evidence = {"pending": "the commit that implements T054 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor (R, M, W, q) ↦ (R, M) from `cat.quad_forms_over_rings` to `cat.modules_over_rings_ext` (issue #206, FR-027). Agent: frontier. Delivered by units: the functor `QuadFormsOverRings.module`, (R, M, W, q) ↦ (R, M), and its composite with the functor to rings (T706). Source: Mathlib `QuadraticMap`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: the row is structural and its composite with the functor to rings is fun.quad_forms.ring."

### Unit U176: T056
Paths: LeanCategories/Catalogue/Semantics/FibrationRegistration.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Budget: 4h
Agent: standard
- [ ] T056 id = "T056"
    order = 175
    prerequisites = ["T052", "T054"]
    requirements = ["FR-028"]
    evidence = {"pending": "the commit that implements T056 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor from `cat.modules_over_rings_ext` to `cat.modules_total` over the functor from commutative rings to rings (issue #207, FR-028, decision D19). It keeps the module; on maps it is the bijection between S ⊗_R M → N and M → f*N. Source: Mathlib `ModuleCat.extendRestrictScalarsAdj`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.modules_over_rings_ext, cat.bilin_forms_over_rings and cat.quad_forms_over_rings reach cat.sets; for ℤ → ℚ the map ℚ ⊗ ℤ → ℚ, 1 ⊗ 1 ↦ 1/2 goes to ℤ → ℚ, 1 ↦ 1/2; identities and composites are preserved."

### Unit U177: T635
Paths: LeanCategories/Catalogue/Semantics/FibrationRegistration.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Budget: 3h
Agent: standard
- [ ] T635 id = "T635"
    order = 176
    prerequisites = ["T056"]
    requirements = ["FR-028"]
    evidence = {"pending": "the commit that implements T635 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that the functor of T056 commutes with `fun.modules_ext.ring` and `fun.modules.projection`, with the functor from commutative rings to rings between the bases, as one natural isomorphism with identity components, and register the cell."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: the two composites from cat.modules_over_rings_ext to cat.rings are identified by the registered cell; its component at (ℚ, ℚ²) is the identity of ℚ."

## Milestone v4.741: Recover the integral lattice of a cusp or a lattice with additional properties
Deliverable: A cusp, a definite or indefinite lattice and each specified full subcategory give the required underlying lattice and its carrier.
Inspect: Inspect the cusp projection and the definite, indefinite, even and unimodular inclusions in ScaffoldingReachTests.lean.
Acceptance: just test-push

### Unit U178: T707
Paths: LeanCategories/Lattices/Valued/CuspLattice.lean
Budget: 0.5h
Agent: open-standard
- [x] T707 id = "T707"
    order = 177
    prerequisites = []
    requirements = ["FR-029"]
    evidence = {"pending": "the commit that implements T707 and the passing recipes of its acceptance"}
    goals = []
    description = "The functor from cusp objects to integral lattices. Agent: open-standard. An object of the category of cusps is a pair (L, Γ) of an integral lattice and a subgroup of finite index of its isometry group. The assignment (L, Γ) ↦ L is a faithful functor to integral lattices. For Γ ⊆ Δ the identity of L is a morphism (L, Γ) → (L, Δ), and the functor sends it to the identity of L, so all subgroups of one lattice have the same image. This is the functor that T058 registers. The file, its statements, hints and check are given in full. Full text: [records/units/T707.md](records/units/T707.md)."
    acceptance = "just test-file on CuspLattice.lean passes, and the check command of the record prints `accepted`. It repeats that the functor is faithful, that (L, Γ) goes to L for every Γ, and that the enlargement of Γ goes to the identity."

### Unit U179: T058
Paths: LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T058 id = "T058"
    order = 178
    prerequisites = ["T707"]
    requirements = ["FR-029"]
    evidence = {"pending": "the commit that implements T058 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor from `cat.cusps` to `cat.integral_lattice` that sends a pair (L, Γ) of a lattice and a subgroup of finite index of its isometry group to L, and a morphism of cusps to its embedding (issue #208, FR-029, decision D20). Agent: frontier. Delivered by units: the functor `cuspLattice`, (L, Γ) ↦ L, which is faithful, and two subgroups of one lattice with the same image (T707). Source: `cuspLattice` of T707; the library had only the field `lattice` of `LeanCategories.Lattices.Valued.CuspObject` and no functor. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.cusps reaches cat.sets; the image of (L, Γ) is L; two subgroups Γ of one lattice give the same image."

### Unit U180: T708
Paths: LeanCategories/Lattices/Valued/DefiniteExamples.lean
Budget: 1h
Agent: open-high
- [x] T708 id = "T708"
    order = 179
    prerequisites = []
    requirements = ["FR-030"]
    evidence = {"pending": "the commit that implements T708 and the passing recipes of its acceptance"}
    goals = []
    description = "A definite lattice, an indefinite lattice and a lattice that is neither. Agent: open-high. The lattice ℤ² with the form 2x₀y₀ + 2x₁y₁ has the signature (2, 0, 0) and is definite. The hyperbolic plane with the form x₀y₁ + x₁y₀ is indefinite and not definite. The lattice ℤ with the zero form is neither. T060 needs the first two lattices as objects of the two registered categories, and the third shows that the two full subcategories do not cover all lattices. The file, its statements, hints and check are given in full. Full text: [records/units/T708.md](records/units/T708.md)."
    acceptance = "just test-file on DefiniteExamples.lean passes, and the check command of the record prints `accepted`. It repeats that ℤ² with 2x₀y₀ + 2x₁y₁ is definite, that the hyperbolic plane is indefinite and not definite, and that ℤ with the zero form is neither."

### Unit U181: T060
Paths: LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean, LeanCategories/All.lean
Budget: 1h
Agent: frontier
- [ ] T060 id = "T060"
    order = 180
    prerequisites = ["T708"]
    requirements = ["FR-030"]
    evidence = {"pending": "the commit that implements T060 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `definiteForget` and `indefiniteForget` of `LeanCategories/Lattices/Valued/DefiniteIndefinite.lean` as structural functors into `cat.finite_projective_lattice` at (ℤ, ℤ) (issue #209, FR-030, decision D20). Agent: frontier. Delivered by units: the lattice ℤ² with 2x₁y₁ + 2x₂y₂ as a definite lattice, the hyperbolic plane as an indefinite one, and the zero form, which is neither (T708). Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: both categories reach cat.sets; the lattice ℤ² with form 2x₁y₁ + 2x₂y₂ is an object of the first category and the plane with form x₁y₂ + x₂y₁ an object of the second."

### Unit U182: T709
Paths: LeanCategories/Lattices/Valued/RankOneExamples.lean
Budget: 1h
Agent: open-high
- [x] T709 id = "T709"
    order = 181
    prerequisites = []
    requirements = ["FR-031"]
    evidence = {"pending": "the commit that implements T709 and the passing recipes of its acceptance"}
    goals = []
    description = "Even and unimodular lattices of rank one. Agent: open-high. For an integer a let L(a) be ℤ with the form axy. L(a) is finite and free. It is even exactly when 2 divides a. For a ≠ 0 it is unimodular exactly when a is a unit. So L(1) is unimodular and not even, and L(2) is even and not unimodular. These are the examples in the acceptance of T062; they separate the three full subcategories. The file, its statements, hints and check are given in full. Full text: [records/units/T709.md](records/units/T709.md)."
    acceptance = "just test-file on RankOneExamples.lean passes, and the check command of the record prints `accepted`. It repeats the criteria for a and that ℤ with xy is unimodular and not even and ℤ with 2xy is even and not unimodular."

### Unit U183: T062
Paths: LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean, LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean, LeanCategories/All.lean
Budget: 2h
Agent: frontier
- [ ] T062 id = "T062"
    order = 182
    prerequisites = ["T709"]
    requirements = ["FR-031"]
    evidence = {"pending": "the commit that implements T062 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the inclusions of the three full subcategories of finite free, even and unimodular lattices as structural functors with the parameters of each family (issue #210, FR-031, decision D20). Agent: frontier. Delivered by units: for the lattices of rank one (ℤ, a·xy): finite free, even exactly when 2 divides a, unimodular exactly when a is a unit, with the examples a = 1 and a = 2 (T709). The three targets differ: the finite free lattices go to all lattices (`finiteFreeToLattice`), the even ones to the integral lattices (`evenForget`), the unimodular ones to the finite projective lattices whose form is perfect over the field of fractions (`unimodularForget`). The declarations are in `LeanCategories/Lattices/Valued/Arithmetic.lean`, `ScaleAndEvenness.lean` and `MetricDual.lean`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.finite_free_lattice, cat.even_lattice and cat.unimodular_lattice reach cat.sets; ℤ with the form xy is unimodular and not even; ℤ with 2xy is even and not unimodular."

<!-- itree-task-document:v1:end -->
