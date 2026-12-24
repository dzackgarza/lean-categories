# Tasks for [catalogue inputs for the computer-algebra roadmap](https://github.com/dzackgarza/lean-categories/issues/248)

Input: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md), [data-model.md](data-model.md), [contracts/registry-additions.md](contracts/registry-additions.md).

The file is an [itree v1 task document](https://github.com/dzackgarza/itree/blob/e32c566/src/itree/tasks.py). Each milestone has a deliverable that a person can open. Each unit is one commit; its budget is the time in which a run is stopped. All paths start at the repository root.

Rules for every task of this file:

- A declaration that is already on `main` is used again. The task adds the part that is missing and the tests of its acceptance.
- Before a new declaration is written, the sources that the record names are read. Each name was found in the pinned Mathlib or in this repository. A result that covers the statement is used and not proved again.
- The tests are Lean statements through the registered rows, in the named test module. A new module is imported in `LeanCategories/All.lean`, and that file belongs to the paths of its task.
- During work run `just test-file FILE`; before the commit run `just test-commit`; at the end of the milestone run the recipe after `Acceptance:`.
- If a file of the task holds a declaration that a generated record of [feature 012](../012-category-interfaces/spec.md) also names, the two are one declaration.

A numeral, a literal or a written form has a meaning only at the category of its row. A choice (a basis, a generating family, an order, a square root) is an argument or a result with its own name and is never made by the registry.

The former tasks of this file that are not listed here are in [replaced-tasks.md](replaced-tasks.md) with their successors.

<!-- itree-task-document:v1:start -->

## Milestone v0.1: Feedback recipes, algebra tower and power sets

Deliverable: the recipes loop, beam, profile and imports with recorded evidence, the operations of the algebra tower and the interface of power sets
Inspect: just --list, then open LeanCategories/Catalogue/Registry/OperationBindingTests.lean and docs/evidence/issue-248-fast-rich-feedback/
Acceptance: just test-ci

This milestone is delivered. A record states what was delivered; a later milestone that replaces a part is named in the record.

### Unit 1: T001

Paths: `justfile`, `scripts/build-timing.sh`, `scripts/lean-admission.sh`
Budget: 2h

- [x] T001 id = "T001"
    order = 0
    prerequisites = []
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "673eacb20ae1cdb681f0b9cf86e4ff2b9ce4d158", "url": "https://github.com/dzackgarza/lean-categories/commit/673eacb20ae1cdb681f0b9cf86e4ff2b9ce4d158"}]}
    goals = []
    description = "Add the recipe `loop` (`just loop MODULE …`): it builds the imports of each module, elaborates the module afresh through the shared admission slot and stops at the first error. `just test-file` is the public recipe for one file; it takes the same slot and a time limit of 60 s from `LEAN_TEST_TIMEOUT` that includes the wait."
    acceptance = "just loop on LeanCategories/Catalogue/Registry/OperationBindingTests.lean ends in less than 300 s with the shared cache; after an edit of an imported module the same command rebuilds that module first."

### Unit 2: T002

Paths: `justfile`, `scripts/build-timing.sh`
Budget: 2h

- [x] T002 id = "T002"
    order = 1
    prerequisites = ["T001"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "210f9ebc277b255c2e45dad7d063a2da687e0442", "url": "https://github.com/dzackgarza/lean-categories/commit/210f9ebc277b255c2e45dad7d063a2da687e0442"}]}
    goals = []
    description = "Write a durable log of each run of `just loop` and `just test` to `build-logs/<commit>-<start time>.log`."
    acceptance = "After a run the log holds every elaborated module and its messages."

### Unit 3: T003

Paths: `scripts/build-timing.sh`, `.gitignore`, `docs/build-timings.md`
Budget: 2h

- [x] T003 id = "T003"
    order = 2
    prerequisites = ["T002"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "585614495911dff5537a00185a3eb0394594e90b", "url": "https://github.com/dzackgarza/lean-categories/commit/585614495911dff5537a00185a3eb0394594e90b"}]}
    goals = []
    description = "Record the environment (toolchain, Mathlib revision, host) and the module list in each timing record, record `just loop` as well, and track `build-timings/` in Git."
    acceptance = "One committed record per run holds run, revision, environment and input."

### Unit 4: T084

Paths: `LeanCategories/Catalogue.lean`, `LeanCategories/Catalogue/Semantics/Foundation/PowerSetsTests.lean`, `LeanCategories/Catalogue/Semantics/Foundation/FiniteOrdersTests.lean`
Budget: 2h

- [x] T084 id = "T084"
    order = 3
    prerequisites = []
    requirements = ["FR-052"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "c98f0b8225b683cf93afb44876b81510fa3ad10f", "url": "https://github.com/dzackgarza/lean-categories/commit/c98f0b8225b683cf93afb44876b81510fa3ad10f"}]}
    goals = []
    description = "Import the two test modules in `Catalogue.lean` and repair what they report (decision D29)."
    acceptance = "Both modules are in the import closure of Catalogue.lean, which just test builds."

### Unit 5: T030

Paths: `plan.md`
Budget: 2h

- [x] T030 id = "T030"
    order = 4
    prerequisites = []
    requirements = ["FR-014"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3970e0111b4a7c7e385531ba77b46d38b9d3fd03", "url": "https://github.com/dzackgarza/lean-categories/commit/3970e0111b4a7c7e385531ba77b46d38b9d3fd03"}]}
    goals = []
    description = "Record the search for the names of finite shapes (issue #187) in the issue: [record](https://github.com/dzackgarza/lean-categories/issues/187#issuecomment-7364481235)."
    acceptance = "The record names each query, surface and hit."

### Unit 6: T031

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean`
Budget: 2h

- [x] T031 id = "T031"
    order = 5
    prerequisites = ["T030"]
    requirements = ["FR-014"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "8c8e454ae332a5178d95275cace29707f4a742e9", "url": "https://github.com/dzackgarza/lean-categories/commit/8c8e454ae332a5178d95275cace29707f4a742e9"}]}
    goals = []
    description = "Add `LimitEntry.objectNames` and fill it on every limit and colimit row with a finite shape (issue #187, decision D11)."
    acceptance = "In LeanCategories/Catalogue/Registry/LimitShapeNameTests.lean: the leg at one of a pullback is the leg at WalkingCospan.one; a name outside the shape is refused."

### Unit 7: T004

Paths: `plan.md`
Budget: 2h

- [x] T004 id = "T004"
    order = 6
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "a881c204a61a77af9f70dee599e42ed4e140f194", "url": "https://github.com/dzackgarza/lean-categories/commit/a881c204a61a77af9f70dee599e42ed4e140f194"}]}
    goals = []
    description = "Record the search for the operations of the algebra tower (issue #193) in the issue."
    acceptance = "The record names each query, surface and hit."

### Unit 8: T005

Paths: `LeanCategories/Catalogue/Semantics/Algebra/**`, `LeanCategories/Catalogue/Registry/OperationBindingTests.lean`
Budget: 2h

- [x] T005 id = "T005"
    order = 7
    prerequisites = ["T004"]
    requirements = ["FR-001"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "6fc0a7de1d9d90849a682cf7097f34cb8d9eab54", "url": "https://github.com/dzackgarza/lean-categories/commit/6fc0a7de1d9d90849a682cf7097f34cb8d9eab54"}]}
    goals = []
    description = "Declare `op.magmas.mul` and `op.additive_magmas.add`; make every row of monoids, semigroups, groups, semirings, rings and modules a restriction of them with its agreement theorem; register the structural functors additive monoids → additive semigroups → additive magmas → sets and semirings → additive commutative monoids; add the negation row at `cat.additive_groups`; add `cell.rings.additive_monoid.routes`; give `cat.magmaswithtwooperations` its two magmas (issue #193, decision D1)."
    acceptance = "In LeanCategories/Catalogue/Registry/OperationBindingTests.lean: on ℤ the product resolves to op.magmas.mul at the multiplicative magma of ℤ; no composite of functors gives a product to an additive group; cat.additive_magmas and cat.additive_semigroups reach cat.sets."

### Unit 9: T012

Paths: `plan.md`
Budget: 2h

- [x] T012 id = "T012"
    order = 8
    prerequisites = []
    requirements = ["FR-005"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "6a8373cbbc48f0019c619458d15a45c8c5145de2", "url": "https://github.com/dzackgarza/lean-categories/commit/6a8373cbbc48f0019c619458d15a45c8c5145de2"}]}
    goals = []
    description = "Record the search for power sets (issue #191) in the issue: [record](https://github.com/dzackgarza/lean-categories/issues/191#issuecomment-7452166072)."
    acceptance = "The record names each query, surface and hit."

### Unit 10: T013

Paths: `LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean`, `LeanCategories/Catalogue/Semantics/Foundation/Subsets.lean`, `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean`, `LeanCategories/Catalogue/Semantics/Foundation/PowerSetsTests.lean`
Budget: 2h

- [x] T013 id = "T013"
    order = 9
    prerequisites = ["T012"]
    requirements = ["FR-005"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "256093958a0409e806838fb262bb510a24b78395", "url": "https://github.com/dzackgarza/lean-categories/commit/256093958a0409e806838fb262bb510a24b78395"}]}
    goals = []
    description = "Register membership, extent, direct image, inverse image and transpose of power sets, with the inverse laws and the naturality of the transpose, the adjunction of direct and inverse image, the image factorization and the theorem `member_extent_contains` (issue #191, decision D5)."
    acceptance = "In LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean, for the map f = 0 from Fin 2 to Fin 1, A = {0} and B = Fin 1: 1 is not in A, f[A] = Fin 1, the inverse image of B is Fin 2; the images of n ↦ 2n and n ↦ −2n agree and differ from the image of n ↦ 2n + 1."

### Unit 11: T342

Paths: `scripts/beam-loop.sh`, `scripts/setup-beam.sh`, `justfile`
Budget: 2h

- [x] T342 id = "T342"
    order = 10
    prerequisites = ["T001"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Add the Beam session script, the installation script of the `lean-beam` skill and the recipes `doctor`, `beam` and `check-file` (issue #248). The session runs in the foreground and stops with its caller; T364 replaces this lifecycle."
    acceptance = "just doctor reports toolchain, cache, resources and Beam; just beam doctor --json and just beam status run in the workspace; setup refuses a raw MCP registration."

### Unit 12: T343

Paths: `scripts/beam_probe.py`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 2h

- [x] T343 id = "T343"
    order = 11
    prerequisites = ["T342"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Add the probe script that prints one JSON result with a class for each outcome, and record inspection, one successful and one failed probe, invalidation after an edit and refresh of an importer. T350 and T601 record several alternatives at one version; T357 records source and reuse."
    acceptance = "The records show real module names, versions, goals and diagnostics, one failed and one successful probe and the result of the unchanged importer; every handle is released."

### Unit 13: T344

Paths: `justfile`, `scripts/build-timing.sh`
Budget: 2h

- [x] T344 id = "T344"
    order = 12
    prerequisites = ["T001"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Add the recipes `profile`, `imports`, `lint`, `test-commit` and `test-push`; `imports` runs `lake shake --explain` without `--fix`."
    acceptance = "Each recipe runs on a real module and writes a log; test-ci stays the full gate."

### Unit 14: T345

Paths: `docs/beam-feedback.md`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 2h

- [x] T345 id = "T345"
    order = 13
    prerequisites = ["T343", "T344"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Record the time from an edit to its first diagnostic and to the end of the check, with source, dependency, toolchain, platform and option values, for one edit of a definition and one repair of a proof."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/acceptance-22b20c24.md names the unchanged importer and the negative controls and separates setup from edit time."

### Unit 15: T346

Paths: `docs/beam-feedback.md`, `specs/001-catalogue-inputs-for-the-cas/quickstart.md`
Budget: 2h

- [x] T346 id = "T346"
    order = 14
    prerequisites = ["T342"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Document work with a second package that imports this one with the same toolchain and store; the gates of this repository do not depend on it."
    acceptance = "The documented command checks a changed declaration against the package consumer-workspace/ (exit 0); just test-ci runs without it."

### Unit 16: T347

Paths: `specs/001-catalogue-inputs-for-the-cas/**`
Budget: 2h

- [x] T347 id = "T347"
    order = 15
    prerequisites = ["T343", "T344"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "3642851631a3ee5e7d3bd4d38548be4d443d7835", "url": "https://github.com/dzackgarza/lean-categories/commit/3642851631a3ee5e7d3bd4d38548be4d443d7835"}]}
    goals = []
    description = "Update the records of this feature so that they name the feedback recipes and their evidence."
    acceptance = "The records name commands that exist in justfile."

### Unit 17: T348

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 2h

- [x] T348 id = "T348"
    order = 16
    prerequisites = ["T345", "T346", "T347"]
    requirements = ["FR-053"]
    evidence = {"resolved": [{"kind": "commit", "repository": "dzackgarza/lean-categories", "sha": "ea32dc76034a42254990c6e51996258e39613ad6", "url": "https://github.com/dzackgarza/lean-categories/commit/ea32dc76034a42254990c6e51996258e39613ad6"}]}
    goals = []
    description = "Verify and publish the feedback tools of issue #248."
    acceptance = "The commit is on main; docs/evidence/issue-248-fast-rich-feedback/ holds the recorded outputs of the gates."

## Milestone v2.4: One resident Lean session serves many edits

Deliverable: a Beam owner that starts once behind the shared admission slot, stays warm over many edits and is released with a record
Inspect: just beam serve in one terminal, just beam status and two just beam run-at calls in another, then stop the owner and read the release line that the admission record holds
Acceptance: just test-push

Role: formalization (tooling of this repository). Agent: frontier. The complete requirements are FR-053a to FR-053u of [spec.md](spec.md) and the designs D-52.1 to D-52.15 of [plan.md](plan.md); each record names the ones that it realizes. Evidence files are written below `docs/evidence/issue-248-fast-rich-feedback/` .

### Unit 18: T364

Paths: `scripts/beam-loop.sh`, `scripts/beam-release-workspace.sh`, `docs/beam-feedback.md`, `tests/test_lean_admission.py`
Budget: 4h

- [ ] T364 id = "T364"
    order = 17
    prerequisites = ["T342"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T364 and the passing recipes of its acceptance"}
    goals = []
    description = "Replace the foreground Beam session that ends with its caller by one resident admitted owner per workspace (issue #248, FR-053a, plan D-52.1). In `scripts/beam-loop.sh`: (1) `serve` acquires the shared admission slot once, records `acquired_ms`, and does not `exec` past the wrapper, so that on settlement or workspace stop it writes the release timestamp with `status=0` and removes its `$lock.owner` marker. (2) Every other subcommand attaches to the running owner; none starts a server for one operation. (3) The caller writes source edits to disk; the owner only synchronizes, checkpoints and refreshes. (4) A second owner for the same workspace and a raw `lean-beam serve` are refused with a nonzero status and a message that names the running owner. (5) Toolchain, store and readiness checks run only when their inputs changed, not before every operation. Document the life cycle in `docs/beam-feedback.md`."
    acceptance = "A recorded session in docs/evidence/issue-248-fast-rich-feedback/runs/ shows one owner start, two client operations with the same owner process id, an edit by the caller followed by sync, checkpoint and refresh, and a release line with status=0. A second serve in the same workspace exits nonzero and starts no process. The focused tests of tests/test_lean_admission.py pass under just test-commit."

### Unit 19: T600

Paths: `scripts/beam-loop.sh`, `scripts/beam_probe.py`, `docs/beam-feedback.md`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T600 id = "T600"
    order = 18
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T600 and the passing recipes of its acceptance"}
    goals = []
    description = "Handle worker loss and refused checkpoints by the reported cause (issue #248, FR-053a, FR-053c, plan D-52.1). For an explicit `workerExited` or `workerCrashed` reply act on `error.data.recovery.kind`: `sync` reopens the affected `uri`; `newHelper` inspects the save state before a save is repeated; `newBackend` creates a new backend after the confirmed exit and does not report the failed request as finished; `restartWorkspace` stops the owner, records the release and admits a new owner only after cleanup is confirmed. A crash without a reply has no kind: stop and confirm cleanup. A `documentClosing` refusal is reported and never bypassed; `saved`, `operation_response` and the original error data are kept with their phase. Checkpoints with nonempty effective `moreLeanArgs` or with `compiler.postponeCompile` end in `saveUnsupportedSetup` before any artifact or trace changes. A save whose loaded import closure changed ends in `saveImportsChanged`, with the module lists `changed_imports` and `unresolved_imports` as given (either may be empty); prior artifacts, the Lake trace and `error.data.sync` are unchanged and the document stays open. The repair is a refresh of the refused target and a second save."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/runs/ holds one recorded reply for each of the four recovery kinds, produced by replaying fixed replies through scripts/beam_probe.py, and one real saveImportsChanged refusal followed by refresh and a successful save of the same target. The artifact and trace hashes before and after the refusal are equal."

### Unit 20: T351

Paths: `scripts/beam-loop.sh`, `scripts/beam_probe.py`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 3h

- [ ] T351 id = "T351"
    order = 19
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T351 and the passing recipes of its acceptance"}
    goals = []
    description = "Give every wrapper subcommand one status contract (issue #248, FR-053k, plan D-52.2). `check`, `run-at*`, `sync` and `refresh` exit nonzero when the reply has `success: false` or a nonempty list of blocking diagnostics; the default branch of `scripts/beam-loop.sh` no longer calls `exec` without mapping the reply. Read `result.success`, `result.proof_state.goals`, `result.diagnostics.counts` and `items` (with `save_blocking`), `readiness.save_ready`, `readiness.blocking_error_count`, `readiness.blocking_messages`, `error.code` and `error.data`. An open goal is reported separately from semantic success. `scripts/beam_probe.py` classifies `sync` and `refresh` by the same rule."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/runs/ holds eight recorded calls: check, sync, refresh and run-at, each once on a clean document (exit 0) and once on a document with a blocking error (exit nonzero), each with the fields above."

### Unit 21: T350

Paths: `scripts/beam-loop.sh`, `scripts/beam_probe.py`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T350 id = "T350"
    order = 20
    prerequisites = ["T351"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T350 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the inspection matrix on one real catalogue module at the delivered revision (issue #248, FR-053j, plan D-52.3): signature, definitions, references, goals, document symbols, workspace symbols and `todo`. Keep the counts per severity and the items apart from readiness, and record `revision` and `toolchain` in every row. The operations and the wrapper calls are listed in plan D-52.3."
    acceptance = "The signature row contains the universe binders and the instance arguments of the declaration. The references row has a hit outside the range of the declaration. The goals row shows hypotheses and a target. Both symbol rows have entries. The todo row names kind, range and file of a finding in unmodified repository source. A readiness flag alone is not accepted for any row."

### Unit 22: T601

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`, `scripts/beam_probe.py`
Budget: 3h

- [ ] T601 id = "T601"
    order = 21
    prerequisites = ["T350", "T600"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T601 and the passing recipes of its acceptance"}
    goals = []
    description = "Show independent alternatives at one document version (issue #248, FR-053c, FR-053j, plan D-52.3). With the owner of T364 running and one real module synchronized, issue two `run-at` calls one after the other with different payloads, with no update, sync, refresh or save between them. Record for each call the file, the accepted version, the zero-based line and UTF-16 character, the payload, `result.success`, the goals and the messages. Then advance the version by a real edit and repeat one call at the old version. Record the admission entry of the owner, free memory and disk space, and the process list before and after, and the time from the first request to the last result."
    acceptance = "One alternative succeeds and one fails with a Lean error; the call at the old version is refused with contentModified and error.data.reason documentVersionMismatch with the expected, accepted and current versions; the process lists show no second server and no second lake build; the interval is below 600,000 ms."

### Unit 23: T349

Paths: `scripts/setup-beam.sh`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 3h

- [ ] T349 id = "T349"
    order = 22
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T349 and the passing recipes of its acceptance"}
    goals = []
    description = "Install the complete pinned `lean-beam` skill where the agent harness loads it (issue #248, FR-053i, plan D-52.1). `scripts/setup-beam.sh` installs the skill, prints the harness, the resolved skill path and the identity of the bundle, and refuses a raw MCP registration. The script reads the generated configuration of the harness and prints each file that registers a `lean-lsp-mcp` server or instructs an agent to use an `mcp__lean-lsp__` tool; the `ai` repository owns these files and removes the entries in its sources."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/setup-beam-skill.log holds the output of the script and one call of the installed skill on a repository file with the document version and the diagnostics that it returned. The script exits nonzero on a fixture configuration that contains mcp__lean-lsp__ and names the file."

### Unit 24: T352

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`, `docs/beam-feedback.md`
Budget: 3h

- [ ] T352 id = "T352"
    order = 23
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T352 and the passing recipes of its acceptance"}
    goals = []
    description = "Show that a failed cache preparation keeps the certified shared entry (issue #248, FR-053l, plan D-52.4). Run `scripts/cache-get.sh adopt` and `seed` once with an input that fails and show that the marker, the first diagnostic and the nonzero status are kept, that nothing in the store is deleted, and that no unrelated module is elaborated again. Record the key: sources, dependencies, toolchain, platform, effective options. Change one of them and show the affected rebuild; keep all and show the reuse."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/ holds the failure and the reuse of the same entry, and one rebuild that follows a changed identity, each with the complete key."

### Unit 25: T602

Paths: `docs/beam-feedback.md`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 2h

- [ ] T602 id = "T602"
    order = 24
    prerequisites = ["T352"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T602 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the use of the artifact cache of Lake at the pinned toolchain (issue #248, FR-053l, plan D-52.4): `enableArtifactCache`, `LAKE_ARTIFACT_CACHE`, the input to output mapping, restoration on demand, restoration of a package, `restoreAllArtifacts`. Run each operation once against the existing store and the consumer `lean-cas-dsl-leaf-contracts`. The repository keeps its present store; no second cache protocol is added."
    acceptance = "A table in docs/beam-feedback.md has one row per operation with the command, its exit status, the number of restored files and the sentence that states whether the recipes use it."

### Unit 26: T360

Paths: `scripts/lean-admission.sh`, `tests/test_lean_admission.py`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T360 id = "T360"
    order = 25
    prerequisites = ["T364"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T360 and the passing recipes of its acceptance"}
    goals = []
    description = "Make the ordinary time limit of a Lean producer a constant of the script (issue #248, FR-053t, plan D-52.7). `scripts/lean-admission.sh` refuses an ordinary request above 600,000 ms with status 3 before the producer starts, whatever value `LEAN_ADMISSION_MAX_BUDGET_MS` has. A request with `LEAN_ADMISSION_BOUNDARY=delivery` keeps its larger allowance. Add the regression tests with `LEAN_ADMISSION_MAX_BUDGET_MS=3600000`, `LEAN_ADMISSION_BUDGET=1h` and the boundary once `ordinary` and once `delivery`, and record the matrix of requests and statuses."
    acceptance = "The ordinary request ends with status 3 and starts no producer; the delivery request is admitted; a request of 60 s is admitted; docs/evidence/issue-248-fast-rich-feedback/logs/admission-budget-units.log shows the three statuses."

### Unit 27: T605

Paths: `scripts/lean-admission.sh`, `scripts/beam-loop.sh`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 3h

- [ ] T605 id = "T605"
    order = 26
    prerequisites = ["T360"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T605 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the two witnesses of shared admission (issue #248, FR-053t, plan D-52.14) in `docs/evidence/issue-248-fast-rich-feedback/admission-d01-e02.md`. Every producer record has the `dev:inode` of the lock (`stat -c %d:%i`), `cwd`, `pid`, `revision`, and for the holder the release time and `status=0`. Witness D01: a batch producer in one worktree and a resident owner in another record the same `dev:inode`. Witness E02: a waiter that acquires has `waiter.entry_ms < holder.released_ms ≤ waiter.acquired_ms` and status 0; a waiter that expires has `holder.acquired_ms < waiter.entry_ms`, status 124, `admission_timed_out`, `producer_was_not_started=true` and no `acquired_ms`, and the holder still ends with its successful result."
    acceptance = "The file holds the four records with all fields; a script line in it recomputes the inequalities from the records and prints ok twice."

## Milestone v2.5: Cache, profile, audit and hook evidence at one revision

Deliverable: one evidence file that a reader can follow from the commit to every gate result of issue #248
Inspect: open docs/evidence/issue-248-fast-rich-feedback/final-integration-<rev>.md and run the commands that it lists at that revision
Acceptance: just test-ci

Role: formalization (tooling of this repository). Agent: frontier. The shared recipes of ai-review-ci own the tiers; the recipes here only delegate to them and add the audits of this repository.

### Unit 28: T353

Paths: `justfile`, `build-timings/**`, `docs/beam-feedback.md`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 3h

- [ ] T353 id = "T353"
    order = 27
    prerequisites = ["T351"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T353 and the passing recipes of its acceptance"}
    goals = []
    description = "Record target, profile and lint data in machine-readable form (issue #248, FR-053m, plan D-52.13). (1) `lake query --json` for one real target, with its build behaviour. (2) The profile of one expensive declaration of that target, with elaboration, instance synthesis and unification times read from the cumulative table. (3) A report of the builtin linters of `lake lint` on one module with `--code-quality`. A report that is missing, malformed or truncated is a failure and never counts as no finding. The reading of the report is a function in `scripts/beam_probe.py`."
    acceptance = "Three artifacts are cited in docs/beam-feedback.md. The reader exits nonzero on a missing file, on a truncated file and on a file without the module entry, and prints the number of findings of the complete report."

### Unit 29: T603

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`, `justfile`
Budget: 3h

- [ ] T603 id = "T603"
    order = 28
    prerequisites = ["T353"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T603 and the passing recipes of its acceptance"}
    goals = []
    description = "Run the independent check of the compiled declarations in the sandbox (issue #248, FR-053m, plan D-52.13). The accepted record has `judgement: accepted`, `sandboxed: true`, successful `check_axioms` and `kernel_reports` entries whose axioms are a subset of the three permitted ones, and the exact target, source revision and toolchain. A record with `sandboxed: false` is supporting data only. An operational failure of the sandbox is reported as such and not as a rejection by Lean."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/ holds the record with the fields above for one real target, or the identity of the CI artifact that holds it, and docs/beam-feedback.md cites it."

### Unit 30: T354

Paths: `justfile`, `README.md`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 3h

- [ ] T354 id = "T354"
    order = 29
    prerequisites = ["T353"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T354 and the passing recipes of its acceptance"}
    goals = []
    description = "Document the recipes and close the public surface (issue #248, FR-053u, FR-053e, plan D-52.9). Every private recipe has a `[doc(\"…\")]` line that states its owner and caller; every alias of a private recipe is private; `README.md` states which caller runs each tier and which recipe delegates to the shared Lean profile. `test-ci` calls the shared profile and keeps the image check and the audits of this repository; the production build comes before the setup of external programs. Run the listing check last and record its output with the version of `just`."
    acceptance = "just --list prints test-file and check-file and no other recipe; the check fails on a fixture justfile with a public alias of a private recipe; docs/evidence/issue-248-fast-rich-feedback/just-privacy.log holds the output for the final justfile."

### Unit 31: T355

Paths: `README.md`, `AGENTS.md`
Budget: 1.5h

- [ ] T355 id = "T355"
    order = 30
    prerequisites = ["T354"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T355 and the passing recipes of its acceptance"}
    goals = []
    description = "Name one ordinary route in the documents for authors (issue #248, FR-053o, plan D-52.10): Beam with `check-file` and `test-file`, `test-prepare` after a changed input, the other tiers at their callers. Remove the instruction in `README.md` to run `just cache` and `just build` before ordinary work."
    acceptance = "grep -nE \"just (cache|build)\" README.md AGENTS.md prints only lines that name the caller of these recipes."

### Unit 32: T358

Paths: `LeanCategories/Tools/AxiomAudit.lean`, `LeanCategories/Tools/AxiomAudit/Core.lean`, `LeanCategories/All.lean`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T358 id = "T358"
    order = 31
    prerequisites = []
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T358 and the passing recipes of its acceptance"}
    goals = []
    description = "Emit the axiom audit as data over two fixed populations (issue #248, FR-053r, plan D-52.5 and D-52.5a). `LeanCategories/Tools/AxiomAudit/Core.lean` imports only `Lean.Util.CollectAxioms` and `Lean.Elab.Command` and declares `permitted`, `inRejection`, `inCount`, `observedAxioms`, `reject`, `emitSummary`. Rejection covers every constant with prefix `LeanCategories` or `CasCatalogue` and every constant whose defining module is a `LeanCategories` module, recursors included. The count covers the constants of `LeanCategories` modules except `LeanCategories.Tools.*` and recursors; the observed axiom set is taken over the count population. `LeanCategories/Tools/AxiomAudit.lean` keeps its import of `LeanCategories.All` and calls the new module; `just _lean-axiom-audit` stays its caller."
    acceptance = "just _lean-axiom-audit prints one JSON object with revision, count, observed axioms and rejected constants; the rejected list is empty on main; the observed axioms are a subset of propext, Classical.choice and Quot.sound."

### Unit 33: T604

Paths: `LeanCategories/Tools/AxiomControls/**`, `tests/test_axiom_audit.py`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T604 id = "T604"
    order = 32
    prerequisites = ["T358"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T604 and the passing recipes of its acceptance"}
    goals = []
    description = "Write the control modules of the axiom audit (issue #248, FR-053r, plan D-52.5a), none of them imported by `LeanCategories/All.lean`: `ContentClean` (two theorems `True`, no axiom), `ContentPropext` (`(True ∧ True) = True` by `propext`), `ContentViolating` (`axiom NonPermitted : Prop`, `def Carrier : Prop := NonPermitted`), `ContentRecursor` (`inductive Wire : Type | mk : Carrier → Wire`), `OutsidePrefix` (the namespace `PublicContract` with an axiom `OutsideNonPermitted` and `outsideCarrier`), `ToolsViolating` (the namespace `LeanCategories.Tools.AxiomControls` with an axiom and one definition). The negative runner imports the core and the four violating modules, first writes the membership table and then rejects. The complete table (constant, module, kind, axioms, in rejection, in count) is in plan D-52.5a. `tests/test_axiom_audit.py` compares the written table with the one of the plan and runs the parser on a truncated and on an unreadable summary."
    acceptance = "The clean runners exit 0 with axiom sets [] and [propext]; the negative runner writes its table and exits nonzero; Wire.rec and the two Tools constants are rejected and not counted, every other constant of the table is rejected and counted; both damaged summaries are refused."

### Unit 34: T359

Paths: `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T359 id = "T359"
    order = 33
    prerequisites = []
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T359 and the passing recipes of its acceptance"}
    goals = []
    description = "Run `lake shake` on fresh artifacts of `LeanCategories.Catalogue.Semantics.Foundation.Cardinality` and its complete import closure (issue #248, FR-053s, plan D-52.6). For every suggestion write one row: a missing direct import is added by an edit of the import list only; an import that provides an interface, an instance, an attribute, a notation, a registration or a metaprogram stays, with that reason; an unused import without such a reason is removed. State the compilation boundary of the module and its consumers: stable statements below frequently edited consumers, tests and profiling modules separate from production."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/ holds the command, its output and a table with one row and one action per suggestion (an empty output gives an empty table). Every module whose imports changed and one consumer of it pass just check-file."

### Unit 35: T357

Paths: `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T357 id = "T357"
    order = 34
    prerequisites = ["T351"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T357 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the definition edit and the proof repair of the feedback example (issue #248, FR-053q, FR-053d, plan D-52.11). Record the failing control of `cardinality_literal` with its rewrite removed. In `FiniteSubsetLiteralTests.lean` let `expectRefused` report a failed evaluation and an open goal as two different results. Correct the docstring in `Cardinality.lean` that names `Cardinal.mk_fin` where the proof uses `Cardinal.mk_fintype`. Build `CasContract.InterfaceTests` of `lean-cas-dsl-leaf-contracts` against this revision without a replay. The statements stay unchanged; the notions come from Mathlib (`Cardinal.mk_fintype`), and no substitute for the registered cardinality is written."
    acceptance = "The two statements are byte-identical to commit 439a47cc; a test shows both refusal results; the record of the consumer build names its revision and contains compiled, not replayed, modules."

### Unit 36: T356

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 2h

- [ ] T356 id = "T356"
    order = 35
    prerequisites = ["T357"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T356 and the passing recipes of its acceptance"}
    goals = []
    description = "Make every retained record support its claim (issue #248, FR-053p, plan D-52.12): remove the empty file `logs/failed-gate-race.err` or fill it from its run, mark a replayed consumer build as a replay, replace the old selector log, give each checkpoint the save event it came from, and mark the export digest and the CI conclusions as externally verified."
    acceptance = "find EVIDENCE -size 0 prints nothing, and every statement in the evidence index names an existing file that contains the stated result."

### Unit 37: T361

Paths: `docs/beam-feedback.md`, `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T361 id = "T361"
    order = 36
    prerequisites = ["T354", "T360"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T361 and the passing recipes of its acceptance"}
    goals = []
    description = "Record the hooks at their actual callers (issue #248, FR-053n, plan D-52.8 and D-52.9). Install the shared hook of ai-review-ci with its installer; record one `git commit` that runs `test-commit` on the staged index and one `git push` that runs `test-push` on the outgoing commits. The pre-push input is checked: a missing or malformed ref line, an unknown local or remote object and an unusable range each fail with a message before any success is printed; a valid empty range is reported as valid and empty. Record the refusals of the selectors: missing, zero, several files, directory, other extension, comment-only file, untracked Lean file."
    acceptance = "docs/evidence/issue-248-fast-rich-feedback/logs/ holds one record per case with its exit status: 0 for the commit, the push and the empty range, nonzero for every refusal."

### Unit 38: T362

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 4h

- [ ] T362 id = "T362"
    order = 37
    prerequisites = ["T356", "T361", "T604", "T605", "T602", "T603", "T359", "T355", "T349", "T601"]
    requirements = ["FR-053", "SC-012"]
    evidence = {"pending": "the commit that implements T362 and the passing recipes of its acceptance"}
    goals = []
    description = "Integrate issue #248 at one revision (plan D-52.15). Write `docs/evidence/issue-248-fast-rich-feedback/final-integration-<rev>.md` for `<rev> = git rev-parse HEAD` with the real exit status of: the batch build of the changed `LeanCategories` targets through `scripts/build-timing.sh` under `LEAN_BATCH_BUDGET=600s`; `just test-ci` with its call of the shared Lean profile; the axiom summary of T358; the independent check of T603; the listing check of T354; the build of `CasContract` in `lean-cas-dsl-leaf-contracts` through `scripts/lean-admission.sh`."
    acceptance = "Every command has its exit status, time and output at this revision in the file, and just test-ci exits 0."

### Unit 39: T363

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`
Budget: 1.5h

- [ ] T363 id = "T363"
    order = 38
    prerequisites = ["T362"]
    requirements = ["FR-053"]
    evidence = {"pending": "the commit that implements T363 and the passing recipes of its acceptance"}
    goals = []
    description = "Reconcile the evidence index with the integration record of T362 (issue #248, plan D-52.12). Relabel older records as history; delete none."
    acceptance = "Every row of the index that describes the present state cites the revision of T362."

### Unit 40: T088

Paths: `specs/001-catalogue-inputs-for-the-cas/**`, `docs/beam-feedback.md`
Budget: 1h

- [ ] T088 id = "T088"
    order = 39
    prerequisites = ["T363"]
    requirements = ["FR-053", "SC-012", "SC-014"]
    evidence = {"pending": "the commit that implements T088 and the passing recipes of its acceptance"}
    goals = []
    description = "Close the feedback requirement of issue #248: compare each requirement FR-053a to FR-053u with its record of T349 to T363 and T600 to T605, and write the table requirement, record, file into `docs/beam-feedback.md`."
    acceptance = "The table has 21 rows, FR-053a to FR-053u, each with an existing evidence file whose result supports the requirement."

## Milestone v2.6: The registry refuses rows that are not defined on their category

Deliverable: a registry that refuses partial operations and bare carriers, and evidence procedures for the present partial cases
Inspect: open LeanCategories/Catalogue/Semantics/TotalityProbes.lean and read the accepted and the refused rows; run just test-file on it
Acceptance: just test-ci

Role: formalization. Agent: frontier. The decisions D25 to D29 of [research.md](research.md) hold. Each closed entry of `COMPLAINTS.md` cites the test that shows the repaired behaviour.

### Unit 41: T089

Paths: `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean`, `LeanCategories/Catalogue/Semantics/Foundation/FiniteObjects.lean`, `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetsTests.lean`
Budget: 4h

- [ ] T089 id = "T089"
    order = 40
    prerequisites = ["T012", "T013"]
    requirements = ["FR-054", "SC-011"]
    evidence = {"pending": "the commit that implements T089 and the passing recipes of its acceptance"}
    goals = []
    description = "Finish the finite subset literals (FR-054). In `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean` give `FiniteSubsetLiterals.literal` its object in the registered category instead of a bare carrier with an instance. For the `Finset` of a literal expose the subset it denotes (its extent), the finiteness witness, the inclusion into the ambient set and the comparison with the finite presentation. Compare the value of the registered cardinality functor with the cardinal of the `Finset`. Use the predicate and extent rows of T012 and T013; add no second row for them."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetsTests.lean: the empty literal, a literal with a repeated entry and a literal of arbitrary length n denote the extent of their Finset; the inclusion is a monomorphism; the cardinal of the extent is Finset.card; membership and equality through the registered predicate agree with the Finset for two equal and for two distinct extents."

### Unit 42: T606

Paths: `LeanCategories/Catalogue/Semantics/Foundation/Objects.lean`, `LeanCategories/Catalogue/Semantics/Foundation/Morphisms.lean`, `LeanCategories/Catalogue/Semantics/Foundation/GraphMapsTests.lean`
Budget: 4h

- [ ] T606 id = "T606"
    order = 41
    prerequisites = ["T089"]
    requirements = ["FR-054", "SC-011"]
    evidence = {"pending": "the commit that implements T606 and the passing recipes of its acceptance"}
    goals = []
    description = "Finish the strings and the maps given by graphs (FR-054). In `LeanCategories/Catalogue/Semantics/Foundation/Objects.lean` expose the set of strings with its literal points; prove that distinct literals are distinct points and that the set is infinite. In `LeanCategories/Catalogue/Semantics/Foundation/Morphisms.lean` expose the map with a given total single-valued graph, its defining relation, extensional equality, identity, composition, and the pair of equations of a supplied inverse."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/GraphMapsTests.lean: evaluation of a graph map at each point of Fin 3; two maps with equal graphs are equal; composition of two graph maps has the composed graph; a permutation of Fin 3 and its inverse satisfy both equations. Refused by their hypotheses: a graph with a missing argument, a graph with two values at one argument, a false inverse equation."

### Unit 43: T095

Paths: `LeanCategories/Catalogue/Semantics/Foundation/CountableObjects.lean`, `LeanCategories/Catalogue/Semantics/Foundation/CountableObjectsTests.lean`, `LeanCategories/Catalogue/Semantics.lean`
Budget: 3h

- [ ] T095 id = "T095"
    order = 42
    prerequisites = []
    requirements = ["FR-054"]
    evidence = {"pending": "the commit that implements T095 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the integers as an object of the category of countable sets (issue #4). In a new `LeanCategories/Catalogue/Semantics/Foundation/CountableObjects.lean` define `abbrev countableIntegers : CountableSetCat.{0} := CountableSetCat.of ℤ` (the property only, no chosen enumeration) and `countableIntegersIdentification : (countableSets.forget.toFunctor).obj countableIntegers ≅ Objects.integers := Iso.refl _`, as `finiteFinIdentification` does for `Fin n` in `Foundation/FiniteObjects.lean`. Register `obj.countable_sets.integers` with base `obj.sets.integers`, route `#[.classifierForget ClassifierId.setsCountable]` and this identification. Import the module into `Catalogue/Semantics.lean`, so that the row is public."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/CountableObjectsTests.lean, through import LeanCategories.Catalogue: the row resolves with its declaration, base, route and identification; the forgetful image of countableIntegers has the cardinal of CardinalLiteral.aleph0, by Cardinal.mk_int; the forgetful image of Foundation.finiteToCountable.obj (Foundation.FiniteObjects.finiteFin 2) has the cardinal of CardinalLiteral.finite 2; the two cardinals are different; finiteToCountable keeps the registration of Fin 2 as a finite set."

### Unit 44: T083

Paths: `LeanCategories/Catalogue/Registry/Totality.lean`, `LeanCategories/Catalogue/Semantics/TotalityProbes.lean`
Budget: 4h

- [ ] T083 id = "T083"
    order = 43
    prerequisites = []
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T083 and the passing recipes of its acceptance"}
    goals = []
    description = "Drive the totality gate from one table (FR-051 (d), decision D27). `LeanCategories/Catalogue/Registry/Totality.lean` holds the table of D27: the functions that Mathlib extends by a value without meaning outside their domain, with the domain on which each has its mathematical meaning. The gate refuses a row that declares such a function on a larger object, and its docstring states exactly which functions it covers."
    acceptance = "In LeanCategories/Catalogue/Semantics/TotalityProbes.lean: a row that declares Polynomial.roots on all of R[x] is refused and the registered row on the nonzero polynomials is accepted; the same pair of a refused and an accepted row exists for each of the other five functions of FR-051."

### Unit 45: T087

Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/TotalityProbes.lean`, `CONTRIBUTING.md`, `COMPLAINTS.md`
Budget: 4h

- [ ] T087 id = "T087"
    order = 44
    prerequisites = ["T083"]
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T087 and the passing recipes of its acceptance"}
    goals = []
    description = "Refuse a row whose declaration needs structure that its category does not give (FR-051 (e), issue #31). For an operation, a method or an endofunctor the registry compares the type of the declaration with the declared category: the declaration takes the object of that category and no further instance argument on its carrier. `CONTRIBUTING.md` LC-16 names the gate and one example."
    acceptance = "In LeanCategories/Catalogue/Semantics/TotalityProbes.lean: a row of the inverse at cat.monoids is refused with a message that names the missing instance; the row at cat.groups is accepted."

### Unit 46: T079

Paths: `LeanCategories/Catalogue/Semantics/BinderTests.lean`, `LeanCategories/Catalogue/Semantics/**`, `COMPLAINTS.md`
Budget: 4h

- [ ] T079 id = "T079"
    order = 45
    prerequisites = ["T087", "T089"]
    requirements = ["FR-047"]
    evidence = {"pending": "the commit that implements T079 and the passing recipes of its acceptance"}
    goals = []
    description = "Move every catalogue declaration with a binder `(X : Type …) [inst]` to an object of the category that carries the structure (FR-047, plan.md \"Catalogue defects recorded in COMPLAINTS.md\"). `LeanCategories/Catalogue/Semantics/BinderTests.lean` lists every registered declaration and inspects its type for a carrier variable with an instance argument; it is written first and gives the list of declarations to change. Units and operations are read along the structural functors."
    acceptance = "LeanCategories/Catalogue/Semantics/BinderTests.lean reports 0 declarations with a bare carrier, and refuses a test declaration with the binder (X : Type) [Group X]; the entry of COMPLAINTS.md closes with this result."

### Unit 47: T607

Paths: `LeanCategories/Catalogue/Semantics/TotalityProbes.lean`, `LeanCategories/Catalogue/Semantics/**`, `COMPLAINTS.md`
Budget: 4h

- [ ] T607 id = "T607"
    order = 46
    prerequisites = ["T079"]
    requirements = ["FR-048"]
    evidence = {"pending": "the commit that implements T607 and the passing recipes of its acceptance"}
    goals = []
    description = "Make every operation of the entry \"Catalogue rows in violation of LC-13, LC-14 and LC-15\" of `COMPLAINTS.md` total on its object (FR-048). For each row of the entry the operation has the subobject on which it is defined as its source, or the row is removed with its reason. Rows that are already total get a probe and no other change."
    acceptance = "LeanCategories/Catalogue/Semantics/TotalityProbes.lean has one accepted probe per row of the entry, and one refused probe for each row whose old form was partial; the entry closes with the list of probes."

### Unit 48: T082

Paths: `LeanCategories/Catalogue/Semantics/Limits/Registration.lean`, `LeanCategories/Algebra/GroupProductTests.lean`, `COMPLAINTS.md`
Budget: 2h

- [ ] T082 id = "T082"
    order = 47
    prerequisites = []
    requirements = ["FR-050"]
    evidence = {"pending": "the commit that implements T082 and the passing recipes of its acceptance"}
    goals = []
    description = "Complete the registered row `lim.groups.product` (FR-050): `standardization := diagramIsoPair`, `dataConstructor := BinaryFan.mk`, with the cone `groupProductFan` and its proof `groupProductIsLimit`. The row and its two fields are already in `LeanCategories/Catalogue/Semantics/Limits/Registration.lean`; the task writes the test file named in the acceptance and corrects the row only where a test fails."
    acceptance = "In LeanCategories/Algebra/GroupProductTests.lean: the value of the row at ℤ/2 and ℤ/3 is ℤ/2 × ℤ/3 with both projections; a pair of homomorphisms from a group T gives exactly one homomorphism to it; the entry of COMPLAINTS.md closes."

### Unit 49: T085

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Units.lean`, `LeanCategories/Catalogue/Semantics/UnitInverseTests.lean`, `COMPLAINTS.md`
Budget: 3h

- [ ] T085 id = "T085"
    order = 48
    prerequisites = ["T079"]
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T085 and the passing recipes of its acceptance"}
    goals = []
    description = "Give rows of objects and maps that are values of a functor their identification (FR-051 (b), decision D26, issue #28). The type `ObjectFunctorPresentation` of `LeanCategories/Catalogue/Registry/Entry.lean` and the field `functorPresentation` hold it (`data-model.md`); `obj.sets.units` and `mor.sets.units_inverse` cite the comparison with the underlying set of the units functor on monoids and with the inversion of its group."
    acceptance = "In LeanCategories/Catalogue/Semantics/UnitInverseTests.lean: from the row a test reads the isomorphism of Units M with the underlying set of the group of units of M and proves that it carries inversion to inversion; the entry of COMPLAINTS.md closes."

### Unit 50: T086

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Automorphisms.lean`, `LeanCategories/Catalogue/Registry/GenericConstructionTests.lean`, `COMPLAINTS.md`
Budget: 4h

- [ ] T086 id = "T086"
    order = 49
    prerequisites = ["T085"]
    requirements = ["FR-051"]
    evidence = {"pending": "the commit that implements T086 and the passing recipes of its acceptance"}
    goals = []
    description = "Register automorphism groups and stabilizers as constructions with the category as a parameter (FR-051 (a), decision D25, issues #28 and #53). `ConstructionEntry` gets the category parameter of `data-model.md`; the present rows for single categories become applications of the generic row. A functor does not carry the automorphism group of an object to that of its image by a structural route; the comparison homomorphism Aut(X) → Aut(F X) is an explicit declaration."
    acceptance = "In LeanCategories/Catalogue/Registry/GenericConstructionTests.lean: Aut of ℤ/3 in groups has 2 elements and is isomorphic to ℤ/2; Aut of its underlying set is the symmetric group on 3 points, with 6 elements; the search for structural routes finds none between the two; the entry of COMPLAINTS.md closes."

## Milestone v2.7: Closed units, primes and real inequalities are settled by proof

Deliverable: evidence procedures that prove or refute closed statements about primes, units, polynomials, real numbers and functions given by cases
Inspect: open LeanCategories/Catalogue/Semantics/EvidenceTests.lean and read each statement with its proof or refutation; run just test-file on it
Acceptance: just test-ci

Role: formalization. Agent: frontier. Decision D28 of [research.md](research.md) fixes the lemmas. A procedure that settles neither a statement nor its negation says so; this is never read as false.

### Unit 51: T080

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Semirings.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 4h

- [ ] T080 id = "T080"
    order = 50
    prerequisites = ["T083"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T080 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove primality of closed natural numbers by Pratt certificates (FR-049 (a), decision D28). The procedure computes the factorization of `p − 1` and a primitive root and builds the proof with `lucas_primality` of Mathlib (`Mathlib/NumberTheory/LucasPrimality.lean`)."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean, with the default recursion depth: 2^31 − 1 is proved prime; 2^31 − 3 is refuted by its factor 5; the statement with a free variable stays unsettled."

### Unit 52: T608

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Units.lean`, `LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 4h

- [ ] T608 id = "T608"
    order = 51
    prerequisites = ["T080"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T608 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove and refute that a closed element is a unit (FR-049 (b), decision D28), by the characterizations: a polynomial over a commutative ring is a unit exactly when its constant coefficient is a unit and the others are nilpotent; an element of a product is a unit exactly when both components are; a Gaussian integer is a unit exactly when its norm is 1; a square matrix is a unit exactly when its transpose is."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 1 + 2x is a unit of (ℤ/4)[x], (u, v) of M × N for units u and v, i of ℤ[i], and the transpose of a unit matrix; 2x is refuted over ℤ."

### Unit 53: T081

Paths: `LeanCategories/Catalogue/Semantics/Algebra/PolynomialEvidence.lean`, `LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 4h

- [ ] T081 id = "T081"
    order = 52
    prerequisites = ["T608"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T081 and the passing recipes of its acceptance"}
    goals = []
    description = "Settle polynomial statements under a ring map that is not injective (FR-049 (d), decision D28): the procedures compute the image polynomial first and read degree, leading coefficient and vanishing from the image."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: the image of x² + 5 in (ℤ/5)[x] is nonzero; the image of 6x² + x in (ℤ/5)[x] is monic of degree 2; the image of 5x² + x has degree 1."

### Unit 54: T609

Paths: `LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 4h

- [ ] T609 id = "T609"
    order = 53
    prerequisites = ["T081"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T609 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that a closed real number is not zero by a rational interval that contains it and not 0 (FR-049 (c), decision D28). Use the certified bounds of Mathlib, for example `Real.pi_gt_three` and `Real.pi_lt_four`; the procedure never decides equality to 0."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: π − 3 ≠ 0 and √2 − 1 ≠ 0 are proved; for π − π the procedure returns unsettled and no proof."

### Unit 55: T610

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Calculus.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`, `COMPLAINTS.md`
Budget: 4h

- [ ] T610 id = "T610"
    order = 54
    prerequisites = ["T609"]
    requirements = ["FR-049"]
    evidence = {"pending": "the commit that implements T610 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove continuity and smoothness of a function given by cases and of a function with a removable gap (FR-049 (e), decision D28): on each closed piece the function is continuous and the values at the common boundary agree; at a removable point the value is the limit."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: x ↦ x for x ≥ 0 and −x for x ≤ 0 is continuous on ℝ and is not differentiable at 0; x ↦ (x² − 1)/(x − 1) for x ≠ 1 with value 2 at 1 is smooth; with value 3 at 1 it is not continuous. The entry \"Membership evidence (LC-18)\" of COMPLAINTS.md closes with these results."

### Unit 56: T042

Paths: `docs/evidence/issue-248-fast-rich-feedback/**`, `build-timings/**`
Budget: 2h

- [ ] T042 id = "T042"
    order = 55
    prerequisites = ["T086", "T610", "T082", "T607", "T606", "T095", "T088"]
    requirements = ["SC-003"]
    evidence = {"pending": "the commit that implements T042 and the passing recipes of its acceptance"}
    goals = []
    description = "Run `just test-ci` on `main` after this milestone and keep its log and timing. The rejection population of FR-053r contains the new declarations of T079 to T095."
    acceptance = "just test-ci exits 0, the axiom summary of T358 lists no rejected constant, and the log and the timing record are committed."

## Milestone v2.22: Numerals, literals and written forms have one registered meaning

Deliverable: registry rows for the numerals of additive monoids, semirings and rings, for literals with a proof of admission, for written forms and for progressions
Inspect: open LeanCategories/Catalogue/Registry/PresentationProbes.lean and LeanCategories/Catalogue/Semantics/EvidenceTests.lean; each written form is next to the row it means, each refused one next to its message
Acceptance: just test-ci

Role: formalization. Agent: weaker, except where a record of this milestone changes `LeanCategories/Catalogue/Registry/Semantic.lean`: these are for a frontier agent. The full statement of each requirement is in [spec.md](spec.md), the file and row list in [plan.md](plan.md), the decision in [research.md](research.md).

### Unit 57: T007

Paths: `LeanCategories/Catalogue/Semantics/Foundation/Subsets.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/RouteSearchCompleteness.lean`
Budget: 3h

- [ ] T007 id = "T007"
    order = 56
    prerequisites = []
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that implements T007 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the comparison of the whole subset with its set (issue #200, FR-002, decision D2). Add the invertible cell `cell.sets.whole_subset.domain` from dom ∘ whole to the identity functor of Sets, with identity components, and the theorem that whole ∘ dom is not isomorphic to the identity of the category of subsets: the subset ∅ of {0} goes to the whole subset of ∅. The domain functor is structural. The functor X ↦ (X ⊆ X) is a declared functor and not a structural one, because a structural functor that closes a cycle of structural functors is refused by the route audit of feature 010 (T007 there). Sources: Mathlib `CategoryTheory.Subobject`, `CategoryTheory.MonoOver`, `Subobject.underlying`, `Subobject.mk`, `Subobject.underlyingIso`; `wholeSubset` and `subsetCarrier` of `Foundation/Subsets.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/RouteSearchCompleteness.lean: the composite of whole and dom is identified with the identity by the one cell; a test registration that declares whole as structural is refused with the cycle in the message; the theorem on ∅ ⊆ {0} is proved."

### Unit 58: T009

Paths: `LeanCategories/Catalogue/Registry/Computation.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/ComputationProbes.lean`
Budget: 2h

- [ ] T009 id = "T009"
    order = 57
    prerequisites = []
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that implements T009 and the passing recipes of its acceptance"}
    goals = []
    description = "Name the application of an object by its row (issue #185, FR-003, decision D3). Add `ComputationRef.application (object : ObjectId)`; it resolves to `ObjectEntry.application` of the row, and derivations accept it as target and as prerequisite. Sources: the evaluation map Y^X × X → Y of a cartesian closed category; its instances here are `Polynomial.eval₂` and `Matrix.mulVec` of Mathlib."
    acceptance = "In LeanCategories/Catalogue/Registry/ComputationProbes.lean: a derivation with target obj.sets.polynomials#application and a derivation with it as prerequisite are accepted; a reference to an object without an application is refused."

### Unit 59: T011

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/Foundation/Morphisms.lean`, `LeanCategories/Catalogue/Semantics/Foundation/FiniteObjects.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 3h

- [ ] T011 id = "T011"
    order = 58
    prerequisites = ["T009"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T011 and the passing recipes of its acceptance"}
    goals = []
    description = "Read a position of Fin n as an admitted natural number (issue #183, FR-004 (a), decision D24). Replace the numeral row `num.sets.fin` by the inclusion Fin n → ℕ and the admission `finPoint` with its evidence k < n on `obj.sets.fin`, proved by a procedure for closed k and n. The numeral k of a ring is total and has no evidence: ℤ/n accepts every k. Sources: Mathlib `ZMod.natCast_self`, `Fin`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 7 is a numeral of ℤ/7 and equals 0; the admission of 7 into Fin 7 is refuted; the admission of 7 into Fin 12 is proved; no numeral row of the snapshot has a parameter that is a proposition."

### Unit 60: T611

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `LeanCategories/Catalogue/Semantics/Foundation/FiniteObjects.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 3h

- [ ] T611 id = "T611"
    order = 59
    prerequisites = ["T011"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that implements T611 and the passing recipes of its acceptance"}
    goals = []
    description = "Name the proof procedures of graph literals and of literal evaluation (issue #183, FR-004 (b) and (c), decision D4). `GraphLiteralEntry.evidence` names the procedure for totality and distinct arguments on a finite domain; `LiteralEntry.closing` names the procedure for the closed statement that a literal evaluation leaves. Source: Mathlib `Fintype.decidableForallFintype`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 7 < 12 is proved; the graph literal 0 ↦ 1, 1 ↦ 2, 2 ↦ 0 on Fin 3 is proved total and single-valued, and the graph without a value at 2 is refuted; a statement with a free variable stays unsettled."

### Unit 61: T015

Paths: `LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 2h

- [ ] T015 id = "T015"
    order = 60
    prerequisites = ["T011"]
    requirements = ["FR-006"]
    evidence = {"pending": "the commit that implements T015 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `num.additive_monoids`: the one numeral 0 of an additive monoid is the image of the unique map from the zero monoid (issue #186, FR-006, decision D6). Source: Mathlib `AddMonCat`. Additive maps preserve it."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: 0 in ℚ^n is the zero vector for every n, including n = 0; an additive map sends 0 to 0; the numeral 1 has no row at an additive monoid."

### Unit 62: T017

Paths: `LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean`, `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 3h

- [ ] T017 id = "T017"
    order = 61
    prerequisites = ["T015"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that implements T017 and the passing recipes of its acceptance"}
    goals = []
    description = "Register additive monoids with a chosen element 1 (issue #194, FR-007, decision D6): `obj.additive_monoids.naturals`, the category `cat.additive_monoids_with_one` as the coslice of `cat.additive_monoids` under ℕ with the structural forgetful functor of `ctor.coslice`, and its numeral row, the image of k under the unique map from ℕ that sends 1 to the chosen element. Sources: Mathlib `AddMonoidWithOne`, `Nat.castAddMonoidHom`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: a map of the coslice preserves every numeral k; in (ℤ, 1) and (ℤ, 2) the numeral 3 is 3 and 6; cat.coslice_sets reaches cat.sets by the coslice functor."

### Unit 63: T612

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Semirings.lean`, `LeanCategories/Catalogue/Semantics/Algebra/NamedRings.lean`, `LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 3h

- [ ] T612 id = "T612"
    order = 62
    prerequisites = ["T017"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that implements T612 and the passing recipes of its acceptance"}
    goals = []
    description = "Derive the numerals of semirings and rings from the coslice (issue #194, FR-007): the functor S ↦ (additive monoid of S, 1), the theorem that `num.semirings` is the restriction of the coslice numerals along it, and the theorem that the numerals k ∈ ℕ of `num.rings` are the restriction along the functor from rings to semirings. Sources: Mathlib `Int.cast_natCast`, `Nat.cast_zero`, `Nat.cast_one`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: for every ring R and every k ∈ ℕ the numeral of R equals the numeral of its semiring, as one theorem with R and k as variables; 0 and 1 are the zero and the one."

### Unit 64: T021

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean`, `LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean`
Budget: 2h

- [ ] T021 id = "T021"
    order = 63
    prerequisites = []
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that implements T021 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `obj.commutative_rings.mv_polynomials` for a commutative ring R and an index type σ (issue #189, FR-009), refined to `obj.rings.mv_polynomials`, with the comparison to `obj.algebras.mv_polynomials`. Sources: Mathlib `MvPolynomial`, `ringKrullDim`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: the underlying ring of the row is obj.rings.mv_polynomials with the identity as comparison; ringKrullDim applies to ℚ[x, y] through the row."

### Unit 65: T029

Paths: `LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ChangeValueLifts.lean`, `LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ChangeValueTests.lean`, `LeanCategories/Catalogue/Semantics/Modules/Quadratic/Valued/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean`
Budget: 4h

- [ ] T029 id = "T029"
    order = 64
    prerequisites = []
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that implements T029 and the passing recipes of its acceptance"}
    goals = []
    description = "Take the change of values along a morphism of modules (issue #192, FR-013, decision D10). The parameter of `fun.bilin_module.change_value`, `lift.bilin_module.change_value_restriction`, `fun.quad_module.change_value` and `fun.lattice.change_value` is a morphism of `ModuleCat R`. Declare the functors W ↦ Bil_R(W), W ↦ Quad_R(W) and W ↦ lattices with values in W from modules to categories, with `changeValue_id` and `changeValue_comp`. Sources: Mathlib `ModuleCat.ofHom`, `ModuleCat.Hom.hom`, `LinearMap.compr₂`, `LinearMap.BilinForm`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ChangeValueTests.lean: a linear map admitted by admitLinear is accepted by all four rows; along ℤ → ℚ the form (x, y) ↦ 2xy on ℤ gets the value 2 at (1, 1) in ℚ; the identity and the composition theorem hold for all four rows."

### Unit 66: T039

Paths: `LeanCategories/Catalogue/Semantics/Algebra/AdditiveOperations.lean`, `LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean`
Budget: 4h

- [ ] T039 id = "T039"
    order = 65
    prerequisites = ["T612"]
    requirements = ["FR-018"]
    evidence = {"pending": "the commit that implements T039 and the passing recipes of its acceptance"}
    goals = []
    description = "Register arithmetic progressions and subtraction (issue #199, FR-018, decision D15). The progression with first term a and difference d in an additive monoid is the image of ℕ under k ↦ a + k·d, with its finite sections and this map as chosen enumeration (which repeats values when it is not injective). The statement that the written terms of an ellipsis have one constant difference has a procedure for closed terms. Register `op.additive_groups.sub`, a − b = a + (−b), with the ring row as its restriction, and `op.naturals.sub` on the pairs with b ≤ a. Source: Mathlib `Set.range`."
    acceptance = "In LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean: {1, 3, …} is {1 + 2k : k ∈ ℕ} with enumeration k ↦ 1 + 2k; {1, 2, 4, …} is refuted; the progression with a = 0, d = 2 in ℤ/6 has 3 elements; 5 − 2 = 3 in ℕ; the admission of (2, 5) to the subtraction of ℕ is refuted."

### Unit 67: T019

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/PresentationProbes.lean`
Budget: 4h

- [ ] T019 id = "T019"
    order = 66
    prerequisites = []
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that implements T019 and the passing recipes of its acceptance"}
    goals = []
    description = "Give rows one structured field for a written form that is not a function call (issue #184, FR-008, decision D7). `NotationForm` and the field `notation` are as in `data-model.md`, with the contextual patterns of a construction. The registry projects an index from written forms to rows. It refuses two rows with the same form at the same category and a form that equals the call form of `name`. A written form adds no structure to its operation."
    acceptance = "In LeanCategories/Catalogue/Registry/PresentationProbes.lean: a second row with the form of a registered row at the same category is refused; a form equal to the call form of name is refused; the same form at two categories with no common object kind is accepted and the index returns both rows."

### Unit 68: T626

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Differentials.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Calculus.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Units.lean`, `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean`, `LeanCategories/Catalogue/Registry/PresentationProbes.lean`
Budget: 4h

- [ ] T626 id = "T626"
    order = 67
    prerequisites = ["T019"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that implements T626 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the written forms of the present rows (issue #184, FR-008): |x| for `mor.sets.complex_abs` and the absolute value of the reals, √x for the square root of a nonnegative real, |X| for `meth.cardinality`, f(A) for `mor.sets.direct_image`, [t^n] f for `mor.sets.power_series_coefficient`, f′ and d/dx for the derivative, and the infix / for `mor.sets.divide`."
    acceptance = "In LeanCategories/Catalogue/Registry/PresentationProbes.lean: |x| at a real number gives the absolute value and |X| at a finite set the cardinality; each of the seven forms resolves to its row; x / y at ℚ resolves to mor.sets.divide with the second argument in the units."

## Milestone v2.23: Opposites, slices, readings, binders and refinements are declared data

Deliverable: constructors with their universal data, reading rules with their maps, binder operations with their identities, and refinement along a property
Inspect: open LeanCategories/Catalogue/Registry/AcceptanceProbes.lean, BinderProbes.lean, ComparisonProbes.lean and PropertySubcategoryAtomTests.lean
Acceptance: just test-ci

Role: formalization. Agent: weaker, except where a record of this milestone changes `LeanCategories/Catalogue/Registry/Semantic.lean`: these are for a frontier agent. The full statement of each requirement is in [spec.md](spec.md), the file and row list in [plan.md](plan.md), the decision in [research.md](research.md).

### Unit 69: T023

Paths: `LeanCategories/Catalogue/Constructors.lean`, `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean`
Budget: 4h

- [ ] T023 id = "T023"
    order = 68
    prerequisites = []
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T023 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the opposite category as a constructor `ctor.opposite` with op and unop, and Spec as a functor from the opposite of commutative rings to schemes (issue #198, FR-010, decision D8). Sources: Mathlib `Opposite`, `AlgebraicGeometry.Scheme.Spec`, `AlgebraicGeometry.Spec.map`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean: for f : A → B and g : B → C the functor gives Spec(g ∘ f) = Spec f ∘ Spec g, with sources and targets reversed; unop ∘ op is the identity; opposite(opposite(C)) compares with C."

### Unit 70: T613

Paths: `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean`, `LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean`
Budget: 4h

- [ ] T613 id = "T613"
    order = 69
    prerequisites = ["T023"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that implements T613 and the passing recipes of its acceptance"}
    goals = []
    description = "Register objects of a slice and relative Spec (issue #198, FR-010, decision D8): the object of C/Y built from X and X → Y, which keeps both; the structural functor C/Y → C; the functor from the opposite of K-algebras to schemes over Spec K; the presentation of each registered spectrum as a value of Spec or relative Spec; the structural inclusion of the fibre in `family.schemes_over_ring`. Sources: Mathlib `CategoryTheory.Over.mk`, `CategoryTheory.Over.forget`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean: obj.schemes_over.spec_polynomials is the value of relative Spec at K[x]; two structure maps on one scheme give two different objects with the same image in schemes; cat.schemes_over and cat.schemes_over_ring reach cat.schemes."

### Unit 71: T614

Paths: `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean`, `LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean`
Budget: 3h

- [ ] T614 id = "T614"
    order = 70
    prerequisites = ["T613", "T019"]
    requirements = ["FR-010", "FR-008"]
    evidence = {"pending": "the commit that implements T614 and the passing recipes of its acceptance"}
    goals = []
    description = "Register X ∖ {0} for an object X with a zero as one construction with its inclusion and its admission x ≠ 0, and declare the written forms X ∖ 0, Spec A and X in C/Y on their constructions (issue #198, FR-010). The construction is on objects and on maps that send nonzero elements to nonzero elements."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialPresentationEvidenceTests.lean: the registered set of nonzero polynomials is the value of the construction at R[x]; an injective ring map induces a map of the nonzero elements; the reduction ℤ → ℤ/2 is refused, because it sends 2 to 0."

### Unit 72: T025

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean`, `LeanCategories/Catalogue/Registry/AcceptanceProbes.lean`
Budget: 4h

- [ ] T025 id = "T025"
    order = 71
    prerequisites = ["T007"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that implements T025 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the readings of a written term as another one (issue #188, FR-011, decision D9). `ReadingEntry` has a typed source, a typed target, the map and the identification (`data-model.md`). Rows: `read.global_point` (a map 1 → X as its point), `read.carrier` (an object as its carrier along the chosen structural functor), `read.whole_subset` (a set as a subset of Y, only with a declared inclusion, as its image) and `read.own_evaluation` (p(a) for p ∈ R[x], a ∈ R, at (R, id_R), by `evaluation_own`). Sources: Mathlib `Polynomial.eval`, `Polynomial.aeval`, `Set.range`."
    acceptance = "In LeanCategories/Catalogue/Registry/AcceptanceProbes.lean: the two maps 1 → {0, 1} give the points 0 and 1 and their images the subsets {0} and {1}; a set with no declared inclusion into Y has no reading as a subset of Y; p(a) with a ∈ R reads at (R, id_R)."

### Unit 73: T027

Paths: `LeanCategories/Catalogue/Registry/Computation.lean`, `LeanCategories/Catalogue/Registry/BinderProbes.lean`, `LeanCategories/Catalogue/Semantics/Algebra/FiniteSums.lean`
Budget: 3h

- [ ] T027 id = "T027"
    order = 72
    prerequisites = ["T009"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that implements T027 and the passing recipes of its acceptance"}
    goals = []
    description = "Name the operation of each binder by its row (issue #190, FR-012, decision D3). Add `ComputationRef.binder (id : BinderId)`; each of the eight binder rows is one family with its parameters and its object of maps. Register the derivations `sumOver_eq_sum` and `prodOver_eq_prod`: the sum and the product over a finite subset A are the values at A of the finite sum and product. Source: Mathlib `Finset.prod` and its additive form `Finset.sum`."
    acceptance = "In LeanCategories/Catalogue/Registry/BinderProbes.lean: each of the eight binders resolves to a family; both identities are accepted as derivations; the sum over the empty subset is 0 and the product is 1."

### Unit 74: T615

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Calculus.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Series.lean`, `LeanCategories/Catalogue/Semantics/Algebra/RealLimits.lean`, `LeanCategories/Catalogue/Registry/BinderProbes.lean`
Budget: 3h

- [ ] T615 id = "T615"
    order = 73
    prerequisites = ["T027"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that implements T615 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the identities of the infinite binders (issue #190, FR-012): `realSeriesSum_eq` and `complexSeriesSum_eq` (the sum of a summable family in a Hausdorff commutative topological monoid), `powerSeriesSum_eq` (the same in R[[t]]), `limit_eq`, and the uniqueness of the limit in a Hausdorff space. Sources: Mathlib `Filter.Tendsto`, `tendsto_nhds_unique`, `intervalIntegral`, `PowerSeries`."
    acceptance = "In LeanCategories/Catalogue/Registry/BinderProbes.lean: the four identities are accepted as derivations with their summability or convergence hypotheses as arguments; the family 1/2^k is admitted and has sum 2; the constant family 1 is refused by its hypothesis; two limits of one function at one filter are equal."

### Unit 75: T033

Paths: `LeanCategories/Catalogue/Holds.lean`, `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean`
Budget: 4h

- [ ] T033 id = "T033"
    order = 74
    prerequisites = []
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T033 and the passing recipes of its acceptance"}
    goals = []
    description = "Refine an object by a proof of a registered property (issue #197, FR-015, decision D12). For a property classifier p : A → C and an object X with a proof of `Holds`, `refineAlong` gives X̃ with p(X̃) = X, unique up to a unique isomorphism over X; two refinements exist side by side with their comparison. The registry refuses a refinement row for a structure classifier. Sources: Mathlib `CategoryTheory.ObjectProperty.FullSubcategory`, `CategoryTheory.Functor.Fiber`."
    acceptance = "In LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean: a ring with a proof of commutativity refines to a commutative ring over it; two refinements of one ring have exactly one comparison over the identity; a refinement row for the classifier of group structures on a set is refused."

### Unit 76: T616

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Semantics/Foundation/Finiteness.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Properties.lean`, `LeanCategories/Catalogue/Semantics/Lattices/**`, `LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean`
Budget: 3h

- [ ] T616 id = "T616"
    order = 75
    prerequisites = ["T033"]
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that implements T616 and the passing recipes of its acceptance"}
    goals = []
    description = "Name in `PropertyEntry.evidence` the procedure that proves or refutes each of the five properties `is_finite`, `is_commutative`, `is_abelian`, `is_lattice` and `is_alternating` for a closed object (issue #197, FR-015, decision D12)."
    acceptance = "In LeanCategories/Catalogue/Registry/PropertySubcategoryAtomTests.lean: {1, 2, 3} is proved finite and ℕ refuted; ℤ/6 is proved commutative and the 2 × 2 matrices over ℤ/2 refuted; ℤ/3 is proved abelian and the symmetric group on 3 points refuted; the form (x, y) ↦ x₁y₂ − x₂y₁ on ℤ² is proved alternating and (x, y) ↦ x₁y₁ + x₂y₂ refuted; ℤ² is proved a lattice."

### Unit 77: T035

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Registry/ComparisonProbes.lean`
Budget: 4h

- [ ] T035 id = "T035"
    order = 76
    prerequisites = ["T017", "T613"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T035 and the passing recipes of its acceptance"}
    goals = []
    description = "Let each constructor state the universal data that identify it (issue #196, FR-016, decision D13): `ConstructorRole` and `ConstructorEntry.role` of `data-model.md`. Arrow category: domain, codomain and the bijection of its objects with the morphisms of C. Core: the structural inclusion and the bijection Iso_C(X, Y) ≅ Hom(X, Y) in the core. The validator finds a constructor by its role; the test of the name `core` in `LeanCategories/Catalogue/Registry/Semantic.lean` is deleted. Sources: Mathlib `CategoryTheory.Arrow.leftFunc`, `CategoryTheory.Core.inclusion`."
    acceptance = "In LeanCategories/Catalogue/Registry/ComparisonProbes.lean: the validator finds the core row after a test renames its identifier; the seven categories cat.core_* reach their base category; the two functors Core(Grp) → Mon, through Grp and through Core(Mon), agree by the registered cell."

### Unit 78: T617

Paths: `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`, `LeanCategories/Catalogue/Registry/ComparisonProbes.lean`
Budget: 3h

- [ ] T617 id = "T617"
    order = 77
    prerequisites = ["T035"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that implements T617 and the passing recipes of its acceptance"}
    goals = []
    description = "Add the universal data of the other constructors, each natural in C (issue #196, FR-016): slice and coslice (forgetful functor and structure map), category of elements (projection and point), subobjects (domain and inclusion), functor category (evaluation), opposite (op and unop). Sources: Mathlib `CategoryTheory.Over.forget`, `CategoryTheory.CategoryOfElements.π`, `CategoryTheory.Subobject.underlying`."
    acceptance = "In LeanCategories/Catalogue/Registry/ComparisonProbes.lean: each of the seven roles has exactly one registered constructor; for a functor F : C → D the induced functors on slices, arrows and opposites commute with the data of the role."

## Milestone v2.24: Chosen generators, bases and orders are kept as chosen

Deliverable: operations that return a choice with its admissible candidates, and one registered category for each kind of order
Inspect: open LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean and LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean
Acceptance: just test-ci

Role: formalization. Agent: weaker, except where a record of this milestone changes `LeanCategories/Catalogue/Registry/Semantic.lean`: these are for a frontier agent. The full statement of each requirement is in [spec.md](spec.md), the file and row list in [plan.md](plan.md), the decision in [research.md](research.md).

### Unit 79: T037

Paths: `LeanCategories/Catalogue/Registry/Entry.lean`, `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Lift.lean`, `LeanCategories/Catalogue/Semantics/Modules/Rank.lean`, `LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean`
Budget: 4h

- [ ] T037 id = "T037"
    order = 78
    prerequisites = []
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T037 and the passing recipes of its acceptance"}
    goals = []
    description = "State for each operation whether its value is determined or chosen (issue #182, FR-017, decision D14). `ResultKind` is `fixed` or `choice`; a `choice` operation declares its `ChoiceFibre`: the family of candidates over each input, the condition that admits a candidate, and the type of every later construction as a family over the fibre (`data-model.md`). The rank `fun.modules.rank` is `fixed`, although its definition uses `Classical.choice`. A row that types a later construction over the module alone is refused. Sources: Mathlib `Module.Basis`, `Module.rank`."
    acceptance = "In LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean: #print axioms of the rank lists Classical.choice and its row is fixed; a choice row without a fibre is refused; a construction typed over the module in place of the chosen basis is refused."

### Unit 80: T618

Paths: `LeanCategories/Modules/TruncatedResolutions.lean`, `LeanCategories/Modules/Bilinear/Valued/Based.lean`, `LeanCategories/Catalogue/Semantics/Modules/Rank.lean`, `LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean`
Budget: 4h

- [ ] T618 id = "T618"
    order = 79
    prerequisites = ["T037"]
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T618 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare the fibres of generators, bases and free covers (issue #182, FR-017): for a finitely generated module M the pairs of n ∈ ℕ and an epimorphism R^n → M; for a finite free module its bases; for a module M the pairs of a set I and an epimorphism R^(I) → M. The fibre inclusions of `fam.based_module`, `fam.free_cover` and `fam.coord_indexed` are structural. Sources: Mathlib `Module.Finite`, `Module.Free`, `Submodule.span`."
    acceptance = "In LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean: the bases (e₁, e₂) and (e₁, e₁ + e₂) of ℚ² are two different admissible points; the family (e₁, 2e₁) is not admissible; the zero module has the generating family with n = 0; both generating families 1 and (2, 3) of ℤ are admissible."

### Unit 81: T619

Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Modules/Bilinear/Valued/Based.lean`, `LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean`, `LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean`
Budget: 4h

- [ ] T619 id = "T619"
    order = 80
    prerequisites = ["T618"]
    requirements = ["FR-017"]
    evidence = {"pending": "the commit that implements T619 and the passing recipes of its acceptance"}
    goals = []
    description = "Type every later construction over the chosen point (issue #182, FR-017): a generating family gives its free cover and the epimorphism to M; a basis b : I → M gives the isomorphism R^(I) ≅ M, its inverse, the coordinates of an element and the matrix of a linear map; a free cover gives its kernel with the inclusion into the free module. `LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean` enumerates every registered construction that takes one of these fibres and checks the types of its arguments and its result."
    acceptance = "In LeanCategories/Catalogue/Registry/ChoiceFibreTests.lean: the coordinates of (1, 1) are (1, 1) in the basis (e₁, e₂) and (0, 1) in the basis (e₁, e₁ + e₂); the matrix of a map refuses a basis of another module and refuses a second basis without a given change of basis; every enumerated construction passes the type check."

### Unit 82: T041

Paths: `LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean`, `LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean`, `LeanCategories/ForMathlib/Order/Category/**`, `LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean`
Budget: 4h

- [ ] T041 id = "T041"
    order = 81
    prerequisites = []
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T041 and the passing recipes of its acceptance"}
    goals = []
    description = "Register each kind of order once (issue #195, FR-019, decision D16): `cat.preorders`, `cat.partial_orders`, `cat.linear_orders`, `cat.join_semilattices`, `cat.meet_semilattices`, `cat.order_lattices`, `cat.bounded_order_lattices`, `cat.boolean_algebras`. The semilattices have no bounds; the Mathlib categories `SemilatSupCat` and `SemilatInfCat` have bounds, so the two categories without bounds are written in `LeanCategories/ForMathlib/Order/Category/`. Operations: ≤ and < at preorders, join and meet at the semilattices, min and max of a linear order as its meet and join, ⊥ and ⊤ at bounded lattices. Other sources: Mathlib `Preord`, `PartOrd`, `Lat`, `BddLat`, `BoolAlg`, `SupHom`, `InfHom`, `LatticeHom`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean: 0 ≤ 1 in the linear order Fin 5 is the relation of its preorder; (ℤ, max) is a join-semilattice and has no ⊥; the lattice of subsets of {0, 1} is a Boolean algebra whose join is the union."

### Unit 83: T620

Paths: `LeanCategories/Catalogue/Semantics/Foundation/PowerSets.lean`, `LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean`
Budget: 4h

- [ ] T620 id = "T620"
    order = 82
    prerequisites = ["T041"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T620 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the forgetful functors between the kinds of orders and one cell for every pair of parallel composites (issue #195, FR-019): linear orders → order lattices; order lattices → join-semilattices → partial orders and order lattices → meet-semilattices → partial orders; partial orders → preorders → sets; Boolean algebras → bounded order lattices → order lattices. Each functor is structural and each square has its cell."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean: every ordered pair of categories of the list has at most one class of composites under the cells; the two composites from order lattices to partial orders agree on (ℤ, ≤) with the identity as component; a monotone map of lattices that does not preserve joins is not a morphism of join-semilattices."

### Unit 84: T621

Paths: `LeanCategories/Foundation/Sets.lean`, `LeanCategories/Foundation/WellOrderedSets.lean`, `LeanCategories/Catalogue/Semantics/Foundation/WellOrderedSetsRegistration.lean`, `LeanCategories/Catalogue/Semantics/Foundation/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean`
Budget: 3h

- [ ] T621 id = "T621"
    order = 83
    prerequisites = ["T620"]
    requirements = ["FR-019"]
    evidence = {"pending": "the commit that implements T621 and the passing recipes of its acceptance"}
    goals = []
    description = "Remove the second registrations of orders (issue #195, FR-019, decision D16): delete `cat.partially_ordered_sets`, `cat.totally_ordered_sets`, their functors and the second definition of the functor from linear to partial orders; put the well-order classifier on `cat.linear_orders`; make the two functors of `cat.enumerated_monotone_sets` structural, with their cell."
    acceptance = "grep finds neither removed identifier in LeanCategories/; in LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean cat.well_ordered_sets and cat.enumerated_monotone_sets reach cat.sets, each by one class of composites."

### Unit 85: T622

Paths: `LeanCategories/Catalogue/Semantics/Foundation/Ordinals.lean`, `LeanCategories/Catalogue/Semantics/Foundation/WellOrderedSets.lean`, `LeanCategories/Catalogue/Semantics/Foundation/OrderTowerTests.lean`
Budget: 3h

- [ ] T622 id = "T622"
    order = 84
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

Role: formalization. Agent: weaker. The arrows of the category of monomorphisms come from T192 to T194 of [feature 005](../005-catalogue-foundation-and-release/tasks.md), milestone v2.28. The namespace is `CasCatalogue.CategoryVersionChecks.SelectedFiniteConstructions`; `Statements.lean` in the same directory holds the propositions as definitions and imports no proof. The constructions are those of the generated tasks of the catalogue items `001.limit`, `001.colimit`, `001.image` and `001.factor-through-mono`; the records here add the general statements on mediators and the comparison of image and coimage.

### Unit 86: T434

Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Constructors.lean`, `LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean`
Budget: 4h

- [ ] T434 id = "T434"
    order = 85
    prerequisites = []
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T434 and the passing recipes of its acceptance"}
    goals = []
    description = "Construct the chosen limit cone and colimit cocone of every finite diagram D : J → Sets, with every leg and its commutativity equations. Include the empty diagram, finite products and coproducts, equalizers and coequalizers, pullbacks and pushouts. The statement `selectedConstructors` quantifies over all finite J and all D."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Constructors.lean passes. The limit of the empty diagram has one element and the colimit none; the product of Fin 2 and Fin 3 has 6 elements and the coproduct 5; the pullback of Fin 2 → Fin 1 ← Fin 3 has 6 elements."

### Unit 87: T623

Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Images.lean`
Budget: 3h

- [ ] T623 id = "T623"
    order = 86
    prerequisites = ["T434", "dzackgarza/lean-categories#30:T192"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T623 and the passing recipes of its acceptance"}
    goals = []
    description = "Construct for every map f : X → Y of sets the image I with e : X → I and i : I → Y, i ∘ e = f, e an epimorphism, i a monomorphism. The monomorphism i is given as an object of the category of monomorphisms by the constructor of 005 T192."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Images.lean passes. The empty map ∅ → Y has empty image; the map Fin 3 → Fin 3 with values 0, 0, 1 has an image with 2 elements; the inclusion of the image is the registered inclusion of the direct image of the whole set."

### Unit 88: T435

Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Actions.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean`
Budget: 4h

- [ ] T435 id = "T435"
    order = 87
    prerequisites = ["T434"]
    requirements = ["FR-005", "FR-014"]
    evidence = {"pending": "the commit that implements T435 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove the universal properties. `universalMediators`: for every compatible cone (cocone) there is exactly one map to (from) the chosen object that satisfies all equations of the legs. `diagramActions`: a natural transformation of diagrams induces a map of limits and of colimits, which satisfies its defining equations and preserves identities and composites."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Actions.lean passes. For the empty diagram the mediator is the unique map to the one-element set, respectively from the empty set. A pair of maps that does not commute with the diagram is refused as a cone."

### Unit 89: T624

Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Factors.lean`, `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean`
Budget: 4h

- [ ] T624 id = "T624"
    order = 88
    prerequisites = ["T623", "T435"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that implements T624 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove `monoFactorIff`: for a monomorphism j : J → Y and h : W → Y a map k with j ∘ k = h exists exactly when im(h) ⊆ im(j), and it is unique. Prove `coimageImageComparison`: for f with kernel pair quotient q : X → C the comparison c : C → I with c ∘ q = e has an inverse that satisfies both equations. The factor operation takes the containment as a hypothesis."
    acceptance = "just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Factors.lean passes. For j : Fin 1 → Fin 2 with value 0 and h : Fin 1 → Fin 2 with value 1 there is no k; for h with value 0 there is exactly one. The proof of the comparison gives the inverse and does not use cardinalities."

### Unit 90: T436

Paths: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Release.lean`, `Integration/RegistryConsumer/**`
Budget: 4h

- [ ] T436 id = "T436"
    order = 89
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

Role: formalization. Agent: weaker. The discrete category of cardinals and the category of cardinals with one arrow for each inequality are different categories; an operation states which one it uses.

### Unit 91: T065

Paths: `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean`
Budget: 3h

- [ ] T065 id = "T065"
    order = 90
    prerequisites = []
    requirements = ["FR-033"]
    evidence = {"pending": "the commit that implements T065 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `op.cardinals.power` at `cat.cardinals` (issue #216, FR-033): κ^λ is the cardinal of the set of maps from a set with λ elements to one with κ elements, given by the power operation of Mathlib on `Cardinal`. Prove its value on finite cardinals and |P(A)| = 2^|A| for every set A, by `Cardinal.mk_set`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean, through the row: 2^3 = 8; 0^0 = 1; |P(A)| = 8 for a set A with three elements; the power set of ℕ has a cardinal strictly greater than ℵ₀."

### Unit 92: T625

Paths: `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`, `LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean`
Budget: 4h

- [ ] T625 id = "T625"
    order = 91
    prerequisites = ["T065"]
    requirements = ["FR-033", "SC-013"]
    evidence = {"pending": "the commit that implements T625 and the passing recipes of its acceptance"}
    goals = []
    description = "Register sum and product of cardinals as functors on the ordered category of cardinals and prove that κ ≤ λ exactly when a set with κ elements embeds into one with λ elements (FR-033). The power is monotone in the base; it is monotone in the exponent for a nonzero base."
    acceptance = "In LeanCategories/Catalogue/Semantics/Foundation/CardinalArithmeticTests.lean: ℵ₀ + ℵ₀ = ℵ₀ and ℵ₀ · ℵ₀ = ℵ₀; 2 ≤ 3 has the embedding Fin 2 → Fin 3; 0^0 = 1 and 0^1 = 0 show that the exponent law needs a nonzero base; a countable set need not be infinite: Fin 2 is countable and its cardinal is not ℵ₀."

## Milestone v2.71: Ring operations and the scalar action in every universe

Deliverable: the operations of rings and the scalar action of modules, declared once for all universes
Inspect: open LeanCategories/Catalogue/Registry/OperationBindingTests.lean
Acceptance: just test-push

Role: formalization. Agent: weaker.

### Unit 93: T064

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NamedRings.lean`, `LeanCategories/Catalogue/Semantics/Modules/Operations.lean`, `LeanCategories/Catalogue/Registry/OperationBindingTests.lean`
Budget: 4h

- [ ] T064 id = "T064"
    order = 92
    prerequisites = []
    requirements = ["FR-032"]
    evidence = {"pending": "the commit that implements T064 and the passing recipes of its acceptance"}
    goals = []
    description = "Declare `NamedRings.add`, `mul`, `neg`, `pow` for `R : Rings.{u}` and `Operations.scalarAction` for `R : RingCat.{u}` and `M : ModuleCat.{v} R`, with the registered rows at that generality (issue #211, FR-032). The declarations at universe 0 are instances of these."
    acceptance = "In LeanCategories/Catalogue/Registry/OperationBindingTests.lean: the product of a ring in universe 1 resolves to the ring row; the scalar action of a module in universe 1 over a ring in universe 0 is the registered one; the agreement theorems of the operations are stated with the universe variables."

## Milestone v3.1: Approximation, radicals, factorization and series

Deliverable: choice of a rational approximation, the radical and its branches, factorization, primes, roots with multiplicity and truncated series
Inspect: open LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean, FactorizationTests.lean and SeriesTests.lean
Acceptance: just test-ci

Role: formalization. Agent: weaker. A generated task of the category catalogue that names one of these maps uses the declaration of this milestone. A task whose declaration exists already on `main` adds only the missing statements.

### Unit 94: T066

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean`, `LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean`
Budget: 4h

- [ ] T066 id = "T066"
    order = 93
    prerequisites = ["T037"]
    requirements = ["FR-034", "FR-017"]
    evidence = {"pending": "the commit that implements T066 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `mor.sets.real_approximation`, a rational approximation of a real number, as a chosen value (issue #212, FR-034). The input is (x, ε) with x ∈ ℝ and ε ∈ ℚ, ε > 0; the fibre is the set of (a, δ) ∈ ℚ × ℚ with 0 < δ ≤ ε and |x − a| < δ; it is nonempty with δ = ε by `exists_rat_btwn`. The result keeps x, ε, a and δ. Other sources: Mathlib `Rat.cast`, `abs_sub_lt_iff`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: 1414/1000 and 1415/1000, both with δ = 1/1000, are admissible for √2 and ε = 1/1000; a = 1 is refused for √2 and ε = 1/10; δ = 1/5 is refused for ε = 1/10."

### Unit 95: T627

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean`, `LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean`
Budget: 3h

- [ ] T627 id = "T627"
    order = 94
    prerequisites = ["T066"]
    requirements = ["FR-034", "FR-017"]
    evidence = {"pending": "the commit that implements T627 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the approximation of a complex number (FR-034). The input is (z, ε) with ε ∈ ℚ, ε > 0; the fibre is the set of ((a, b), δ) ∈ ℚ² × ℚ with 0 < δ ≤ ε and |z − (a + ib)| < δ. It is nonempty: approximate Re z and Im z with error below ε/2 and use the triangle inequality. The result keeps z, ε, a, b and δ and its value a + ib ∈ ℂ."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: ((1, 1), 1/10) is admissible for z = 1 + i and ε = 1/10; ((1, 0), 1/2) is refused for the same z and ε = 1/2, because the distance is 1; the value projection gives a + ib."

### Unit 96: T067

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean`, `LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean`
Budget: 4h

- [ ] T067 id = "T067"
    order = 95
    prerequisites = []
    requirements = ["FR-035"]
    evidence = {"pending": "the commit that implements T067 and the passing recipes of its acceptance"}
    goals = []
    description = "Give the radical its domain (issue #215, FR-035, decision D21). Register `obj.sets.nonnegative_reals` = {x ∈ ℝ : 0 ≤ x} with inclusion and admission. Change `mor.sets.real_sqrt` to the map √ of the nonnegative reals to themselves with (√x)² = x and √(x²) = x. Keep the total map ℝ → ℝ, which is 0 on negative numbers, as `mor.sets.real_sqrt_totalized` with the theorem that its restriction is the radical. Sources: Mathlib `Real.sqrt`, `NNReal.sqrt`, `NNReal.sq_sqrt`, `NNReal.sqrt_sq`, `Real.coe_sqrt`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: √4 = 2; the admission of −4 is refuted; the total map sends −4 to 0; the two inverse equations hold for every nonnegative x."

### Unit 97: T068

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NamedCommutativeRings.lean`, `LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean`
Budget: 3h

- [ ] T068 id = "T068"
    order = 96
    prerequisites = []
    requirements = ["FR-036"]
    evidence = {"pending": "the commit that implements T068 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `mor.sets.ufd_factorization` (issue #213, FR-036, decision D22): for a unique factorization domain R with a normalization and a ≠ 0, the pair of a unit u and the multiset of normalized irreducible factors with a = u · ∏ factors. Sources: Mathlib `UniqueFactorizationMonoid.normalizedFactors`, `NormalizationMonoid`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean: −12 ∈ ℤ gives the unit −1 and the multiset {2, 2, 3}; 1 gives the unit 1 and the empty multiset; the product equation is one theorem for all R and a ≠ 0; a = 0 is refused."

### Unit 98: T069

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NamedCommutativeRings.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 3h

- [ ] T069 id = "T069"
    order = 97
    prerequisites = []
    requirements = ["FR-037"]
    evidence = {"pending": "the commit that implements T069 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the predicate `mor.sets.is_prime` on the elements of a commutative ring (issue #214, FR-037): x is not 0, not a unit, and x ∣ ab implies x ∣ a or x ∣ b; equivalently (x) is a nonzero prime ideal. Its procedure over ℤ uses the absolute value and `mor.sets.nat_is_prime`. Sources: Mathlib `Prime`, `Int.prime_iff_natAbs_prime`, `Ideal.span_singleton_prime`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: −7 is proved prime; 0, 1 and 6 are refuted; the equivalence with the ideal is one theorem with the hypothesis x ≠ 0."

### Unit 99: T630

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NamedCommutativeRings.lean`, `LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean`
Budget: 4h

- [ ] T630 id = "T630"
    order = 98
    prerequisites = ["T068", "T069"]
    requirements = ["FR-037"]
    evidence = {"pending": "the commit that implements T630 and the passing recipes of its acceptance"}
    goals = []
    description = "Register irreducibility and the greatest common divisor of a unique factorization domain R (FR-037). The greatest common divisor is the meet in the partial order of classes of associate elements under divisibility; 0 is the greatest class; for nonzero a and b its factors have the minima of the multiplicities. State the comparison with the generator of the ideal (a, b) only for principal ideal domains. Sources: Mathlib `GCDMonoid`, `NormalizedGCDMonoid`, `UniqueFactorizationMonoid.toGCDMonoid`, `Associates`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/FactorizationTests.lean, in ℤ[x]: x² + 1 is irreducible and x² − 1 is not; gcd(x² − 1, x² − x) is the class of x − 1; gcd(0, x) is the class of x; gcd(2, x) is the class of 1 and the ideal (2, x) is not the unit ideal."

### Unit 100: T070

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean`, `LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean`
Budget: 4h

- [ ] T070 id = "T070"
    order = 99
    prerequisites = []
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T070 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the multiplicity of a root over every commutative ring (issue #218, FR-038): for p ≠ 0 and a ∈ R the greatest k such that (X − a)^k divides p, `mor.sets.polynomial_root_multiplicity`, and the set of roots {a : p(a) = 0}, which are the a with multiplicity ≥ 1, `mor.sets.polynomial_general_root_support`. Register the pairs (p, h) with h a proof that this set is finite, `obj.sets.finite_root_polynomials`, with admission `mor.sets.polynomial_finite_root_admit`. Sources: Mathlib `Polynomial.rootMultiplicity`, `Polynomial.rootSet`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: X² − 1 over ℤ/8 has the roots 1, 3, 5, 7, each with multiplicity 1; the polynomial (1, 0)·X over ℚ × ℚ has infinitely many roots (0, b) and is refused by the admission; the zero polynomial is refused."

### Unit 101: T629

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean`, `LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean`
Budget: 4h

- [ ] T629 id = "T629"
    order = 100
    prerequisites = ["T070"]
    requirements = ["FR-038"]
    evidence = {"pending": "the commit that implements T629 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the multiset of roots `mor.sets.polynomial_root_multiset` on the domain of T070 (FR-038): the count at a is the multiplicity of a. Prove that over an integral domain it equals `Polynomial.roots` and that its set of distinct elements is `mor.sets.polynomial_roots`. For a multiset M register the set of pairs (x, i) with i < count(M, x), its map to the labels x, and the theorem that it has card(M) elements. Sources: Mathlib `Polynomial.count_roots`, `Polynomial.mem_roots`."
    acceptance = "In LeanCategories/Catalogue/Semantics/PolynomialContractTests.lean: (X − 1)²(X + 2) over ℚ has the roots 1, 1, −2, with count 2 at 1 and count 1 at −2 and 3 pairs; this multiset is not the multiset of the set {1, −2}; the multiset of X² − 1 over ℤ/8 has 4 elements."

### Unit 102: T628

Paths: `LeanCategories/Catalogue/Semantics/Algebra/NumberSystems.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Polynomials.lean`, `LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean`
Budget: 4h

- [ ] T628 id = "T628"
    order = 101
    prerequisites = ["T067", "T629"]
    requirements = ["FR-035"]
    evidence = {"pending": "the commit that implements T628 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the two complex radicals (FR-035, decision D21). `mor.sets.complex_radical` sends z to the multiset of roots of X² − z, which has 2 elements with multiplicity. `mor.sets.complex_sqrt` is the principal branch: the unique w with w² = z and (Re w > 0, or Re w = 0 and Im w ≥ 0). A written √z with z ∈ ℂ resolves to neither; the call names one of them. Sources: Mathlib `Complex.cpow`, `Complex.cpow_nat_inv_pow`, `Polynomial.roots`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/NumberSystemsTests.lean: the radical of −4 is {2i, −2i} and its principal root is 2i; the radical of −3 has two different elements; the radical of 0 is 0 with multiplicity 2; for z ≠ 0 with a square root w the radical is {w, −w}."

### Unit 103: T071

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Series.lean`, `LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean`
Budget: 3h

- [ ] T071 id = "T071"
    order = 102
    prerequisites = ["T019"]
    requirements = ["FR-039"]
    evidence = {"pending": "the commit that implements T071 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the truncation R[[t]] → R[[t]]/(tⁿ) as a morphism of R-algebras, `mor.sets.power_series_truncation` (issue #219, FR-039), with the isomorphism of R-modules of its target with the polynomials of degree < n and the written form Σ_{k<n} a_k t^k + O(tⁿ). Sources: Mathlib `PowerSeries.trunc`, `PowerSeries.X`, `Ideal.Quotient.mkₐ`, `Ideal.span`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean: the truncation of Σ (k + 1) t^k at n = 3 is 1 + 2t + 3t² + O(t³); two series have equal truncations exactly when their coefficients below n agree; the case n = 0 gives the zero ring."

### Unit 104: T072

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Series.lean`, `LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean`
Budget: 2h

- [ ] T072 id = "T072"
    order = 103
    prerequisites = []
    requirements = ["FR-040"]
    evidence = {"pending": "the commit that implements T072 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the inclusion R[[t]] → S[[t]] of an injective ring map R → S, `incl.sets.power_series_map` (issue #220, FR-040). Source: Mathlib `PowerSeries.map`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Algebra/SeriesTests.lean: ℚ[[t]] ⊆ ℝ[[t]] is a registered inclusion that keeps each coefficient; the reduction ℤ → ℤ/2 is refused, because it is not injective."

## Milestone v3.2: Linear maps from formulas, cyclic modules and principal ideals

Deliverable: units of matrix rings, linear maps given by formulas with kernel, image and rank, cyclic modules, the derivative and generated ideals
Inspect: open LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean and IdealTests.lean
Acceptance: just test-push

Role: formalization. Agent: weaker. A generated task of the category catalogue that names one of these maps uses the declaration of this milestone.

### Unit 105: T073

Paths: `LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean`, `LeanCategories/Catalogue/Semantics/EvidenceTests.lean`
Budget: 3h

- [ ] T073 id = "T073"
    order = 104
    prerequisites = []
    requirements = ["FR-041"]
    evidence = {"pending": "the commit that implements T073 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the predicate `mor.sets.matrix_is_unit` on n × n matrices over a commutative ring R (issue #221, FR-041): M is a unit exactly when det M is a unit of R. The procedure computes det M for a closed matrix over ℚ; no procedure is stated for other rings. Sources: Mathlib `IsUnit`, `Matrix.isUnit_iff_isUnit_det`, `Matrix.det`."
    acceptance = "In LeanCategories/Catalogue/Semantics/EvidenceTests.lean: the matrix (1, 2; 3, 4) over ℚ is proved a unit (determinant −2) and (1, 2; 2, 4) is refuted; over ℤ the matrix (1, 2; 3, 4) is not a unit; the empty matrix (n = 0) is a unit."

### Unit 106: T074

Paths: `LeanCategories/Catalogue/Semantics/Modules/LinearMaps.lean`, `LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean`, `LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean`
Budget: 4h

- [ ] T074 id = "T074"
    order = 105
    prerequisites = []
    requirements = ["FR-042"]
    evidence = {"pending": "the commit that implements T074 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `mor.modules.formula_linear_map` (issue #217, FR-042, decision D23): a function f : Rⁿ → Rᵐ together with a proof that it is R-linear gives a morphism of R-modules with the same values. A procedure proves linearity when each coordinate is a sum of constants times variables. Prove that the matrix of the result is the matrix of the existing matrix rows. Sources: Mathlib `IsLinearMap`, `LinearMap.pi`, `LinearMap.toMatrix'`, `Matrix.toLin'`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: (x, y) ↦ (x + y, x − y) on ℚ² is admitted and its kernel is 0 by the kernel row; the same formula over ℤ/2 is admitted and its kernel is {(0, 0), (1, 1)}; (x, y) ↦ (xy, 0) and (x, y) ↦ (x + 1, y) are refused."

### Unit 107: T631

Paths: `LeanCategories/Catalogue/Semantics/Modules/LinearMaps.lean`, `LeanCategories/Catalogue/Semantics/Algebra/LinearAlgebra.lean`, `LeanCategories/Catalogue/Semantics/Modules/Rank.lean`, `LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean`
Budget: 3h

- [ ] T631 id = "T631"
    order = 106
    prerequisites = ["T074"]
    requirements = ["FR-042"]
    evidence = {"pending": "the commit that implements T631 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the rank of a linear map over a field as the cardinal rank of its image, the composite of the image row and the rank row (FR-042). Compare it with the natural-valued rank of a matrix and with the natural-valued dimension of a span through the map from ℕ to cardinals. The map and its image remain results of their own rows. Sources: Mathlib `LinearMap.range`, `LinearMap.rank`, `Matrix.rank_eq_finrank_range_toLin`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: over ℚ the matrix (1, 2; 2, 4) has rank 1 by both rows; the span of (1, 0), (0, 1), (1, 1) in ℚ² has dimension 2; the zero map has rank 0."

### Unit 108: T075

Paths: `LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean`
Budget: 3h

- [ ] T075 id = "T075"
    order = 107
    prerequisites = ["T019"]
    requirements = ["FR-043"]
    evidence = {"pending": "the commit that implements T075 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `obj.modules.integers_mod`, the ℤ-module ℤ/n, with its written form ℤ/n in Modules(ℤ) and its underlying set (issue #222, FR-043). Prove that it is the restriction of scalars along ℤ → ℤ/n of the regular module of ℤ/n, with the same action, and that its annihilator is the ideal (n). Sources: Mathlib `ZMod`, `AddCommGroup.toIntModule`, `ModuleCat.restrictScalars`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: ℤ/4 in Modules(ℤ) reads to the row and 5 · 1 = 1 in it; ℤ/0 is ℤ; ℤ/1 is the zero module."

### Unit 109: T632

Paths: `LeanCategories/Catalogue/Semantics/Modules/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean`
Budget: 3h

- [ ] T632 id = "T632"
    order = 108
    prerequisites = ["T075"]
    requirements = ["FR-043"]
    evidence = {"pending": "the commit that implements T632 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the full subcategory of cyclic R-modules for a ring R (FR-043): the property is the existence of an epimorphism from the regular module R to M, equivalently of m ∈ M with r ↦ rm surjective. The property contains no chosen generator; a module with a chosen epimorphism R → M is a separate category with a forgetful functor to the subcategory. The forgetful inclusion into R-modules is structural."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: ℤ/n is cyclic with the quotient map as proof; ℤ/2 × ℤ/3 is cyclic and ℤ/2 × ℤ/2 is refuted; the generators 1 and 3 of ℤ/4 give one object of the subcategory and two objects of the category with chosen epimorphism."

### Unit 110: T076

Paths: `LeanCategories/Catalogue/Semantics/Algebra/Differentials.lean`, `LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean`
Budget: 2h

- [ ] T076 id = "T076"
    order = 109
    prerequisites = []
    requirements = ["FR-044"]
    evidence = {"pending": "the commit that implements T076 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the derivative R[x] → R[x] as a morphism of R-modules, `mor.modules.polynomial_derivative` (issue #223, FR-044), with the theorem that its underlying map is `mor.sets.polynomial_derivative`. Source: Mathlib `Polynomial.derivative`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/LinearMapsTests.lean: over ℚ its kernel, by the kernel row, is the set of constants; over ℤ/2 the kernel contains x²; it is refused as a morphism of rings, because (x · x)′ = 2x and x′ · x′ = 1 differ over ℚ."

### Unit 111: T078

Paths: `LeanCategories/Catalogue/Semantics/Modules/Operations.lean`, `LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean`
Budget: 3h

- [ ] T078 id = "T078"
    order = 110
    prerequisites = ["T019"]
    requirements = ["FR-046"]
    evidence = {"pending": "the commit that implements T078 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the principal ideal (a) of a commutative ring with its written form (issue #225, FR-046), as an object of the category in which the annihilator of a module takes its value, and prove Ann_ℤ(ℤ/4) = (4) for `fun.modules.annihilator`. Sources: Mathlib `Ideal.span`, `Module.annihilator`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean: (4) reads to the principal ideal of ℤ; the annihilator theorem holds; (4) = (−4); 6 is not in (4)."

### Unit 112: T633

Paths: `LeanCategories/Catalogue/Semantics/Modules/Operations.lean`, `LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean`
Budget: 4h

- [ ] T633 id = "T633"
    order = 111
    prerequisites = ["T078", "T618"]
    requirements = ["FR-046", "FR-017"]
    evidence = {"pending": "the commit that implements T633 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the ideal generated by a finite family a₁, …, aₙ of a commutative ring R (FR-046): it is the image of Rⁿ → R, e_i ↦ a_i, with this epimorphism onto the ideal and the inclusion into R, and the family is a point of its fibre of generating families. Over ℤ register the generator g ≥ 0 of an ideal as the chosen generator; the greatest common divisor of a finite family is the composite. Sources: Mathlib `Finsupp.range_linearCombination`, `Ideal.span_singleton_generator`, `span_gcd`."
    acceptance = "In LeanCategories/Catalogue/Semantics/Modules/IdealTests.lean: the family (12, 18, 30) gives the ideal (6) and the number 6; (−4) gives 4; the empty family gives the ideal 0 and the number 0; (2, x) in ℤ[x] is generated by 2 elements and is not principal."

## Milestone v3.86: Schemes reach sets through topological spaces

Deliverable: topological spaces and metric spaces with their maps, and the space of a scheme
Inspect: open LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Acceptance: just test-push

Role: formalization. Agent: weaker.

### Unit 113: T046

Paths: `LeanCategories/Catalogue/Semantics/Foundation/TopologicalSpaces.lean`, `LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 3h

- [ ] T046 id = "T046"
    order = 112
    prerequisites = ["T613"]
    requirements = ["FR-023"]
    evidence = {"pending": "the commit that implements T046 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the category of topological spaces with continuous maps and its structural functor to sets, and the structural functor from schemes to topological spaces (issue #202, FR-023, decision D18). Sources: Mathlib `TopCat`, `AlgebraicGeometry.Scheme.forgetToTop`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.schemes reaches cat.sets through topological spaces and cat.schemes_over reaches it through its functor to schemes; the map ℝ → ℝ that is 0 for x < 0 and 1 for x ≥ 0 is refused as a map of spaces."

### Unit 114: T634

Paths: `LeanCategories/Catalogue/Semantics/Foundation/TopologicalSpaces.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 3h

- [ ] T634 id = "T634"
    order = 113
    prerequisites = ["T046"]
    requirements = ["FR-023"]
    evidence = {"pending": "the commit that implements T634 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the category of metric spaces with maps f such that d(f x, f y) ≤ d(x, y), its identities and composition, and the structural functor to topological spaces. A topological space carries no metric. Sources: Mathlib `LipschitzWith` with constant 1, `LipschitzWith.comp`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: x ↦ x/2 on ℝ is a morphism and x ↦ 2x is refused; the image of ℝ in topological spaces is ℝ with its usual topology; the registry has no functor from topological spaces to metric spaces."

## Milestone v4.1: Every category of forms and lattices reaches sets

Deliverable: structural functors from ideals, modules with forms, cusps and lattices to their underlying categories
Inspect: open LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Acceptance: just test-push

Role: formalization. Agent: weaker. Each functor forgets data only; none gives a structure to its source that the registered declaration does not have.

### Unit 115: T048

Paths: `LeanCategories/Catalogue/Semantics/Modules/Operations.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 3h

- [ ] T048 id = "T048"
    order = 114
    prerequisites = []
    requirements = ["FR-024"]
    evidence = {"pending": "the commit that implements T048 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor from `cat.ideal_inclusions_r` to `cat.subobjects_modules_r` that sends an ideal I of R to the monomorphism I → R of R-modules and an inclusion of ideals to its triangle (issue #203, FR-024). Sources: Mathlib `Submodule.subtype`, `CategoryTheory.Subobject.mk`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.ideal_inclusions_r reaches cat.sets through the subobjects of the regular module; the core of this partial order compares with cat.ideals_r; the inclusion (4) ⊆ (2) of ideals of ℤ goes to the triangle over ℤ."

### Unit 116: T050

Paths: `LeanCategories/Catalogue/Registry/Semantic.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 3h

- [ ] T050 id = "T050"
    order = 115
    prerequisites = []
    requirements = ["FR-025"]
    evidence = {"pending": "the commit that implements T050 and the passing recipes of its acceptance"}
    goals = []
    description = "Derive the functor from a refinement category to its base in `CasCatalogue.SemanticState.structuralEdges`, and refuse a functor row that restates it (issue #204, FR-025, decision D17). Source: Mathlib `CategoryTheory.ObjectProperty.ι`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: each of the seven refinement categories has the derived functor to its base; a test row that restates one of them is refused and the message names the derived functor."

### Unit 117: T052

Paths: `LeanCategories/Catalogue/Semantics/FibrationRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 2h

- [ ] T052 id = "T052"
    order = 116
    prerequisites = []
    requirements = ["FR-026"]
    evidence = {"pending": "the commit that implements T052 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor (R, M, W, b) ↦ (R, M) from `cat.bilin_forms_over_rings` to `cat.modules_over_rings_ext` (issue #205, FR-026). Sources: Mathlib `LinearMap.BilinMap`, `CategoryTheory.Grothendieck.forget`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: the row is structural and differs from fun.bilin_forms.values, which sends the same object to (R, W); on (ℤ, ℤ², ℤ, b) the results have ranks 2 and 1."

### Unit 118: T054

Paths: `LeanCategories/Catalogue/Semantics/QuadFibrationRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 2h

- [ ] T054 id = "T054"
    order = 117
    prerequisites = []
    requirements = ["FR-027"]
    evidence = {"pending": "the commit that implements T054 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor (R, M, W, q) ↦ (R, M) from `cat.quad_forms_over_rings` to `cat.modules_over_rings_ext` (issue #206, FR-027). Source: Mathlib `QuadraticMap`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: the row is structural and its composite with the functor to rings is fun.quad_forms.ring."

### Unit 119: T056

Paths: `LeanCategories/Catalogue/Semantics/FibrationRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 4h

- [ ] T056 id = "T056"
    order = 118
    prerequisites = ["T052", "T054"]
    requirements = ["FR-028"]
    evidence = {"pending": "the commit that implements T056 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor from `cat.modules_over_rings_ext` to `cat.modules_total` over the functor from commutative rings to rings (issue #207, FR-028, decision D19). It keeps the module; on maps it is the bijection between S ⊗_R M → N and M → f*N. Source: Mathlib `ModuleCat.extendRestrictScalarsAdj`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.modules_over_rings_ext, cat.bilin_forms_over_rings and cat.quad_forms_over_rings reach cat.sets; for ℤ → ℚ the map ℚ ⊗ ℤ → ℚ, 1 ⊗ 1 ↦ 1/2 goes to ℤ → ℚ, 1 ↦ 1/2; identities and composites are preserved."

### Unit 120: T635

Paths: `LeanCategories/Catalogue/Semantics/FibrationRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 3h

- [ ] T635 id = "T635"
    order = 119
    prerequisites = ["T056"]
    requirements = ["FR-028"]
    evidence = {"pending": "the commit that implements T635 and the passing recipes of its acceptance"}
    goals = []
    description = "Prove that the functor of T056 commutes with `fun.modules_ext.ring` and `fun.modules.projection`, with the functor from commutative rings to rings between the bases, as one natural isomorphism with identity components, and register the cell."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: the two composites from cat.modules_over_rings_ext to cat.rings are identified by the registered cell; its component at (ℚ, ℚ²) is the identity of ℚ."

### Unit 121: T058

Paths: `LeanCategories/Lattices/Valued/Cusps.lean`, `LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 2h

- [ ] T058 id = "T058"
    order = 120
    prerequisites = []
    requirements = ["FR-029"]
    evidence = {"pending": "the commit that implements T058 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the structural functor from `cat.cusps` to `cat.integral_lattice` that sends a pair (L, Γ) of a lattice and a subgroup of finite index of its isometry group to L, and a morphism of cusps to its embedding (issue #208, FR-029, decision D20). Source: the field `lattice` of `LeanCategories.Lattices.Valued.CuspObject`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.cusps reaches cat.sets; the image of (L, Γ) is L; two subgroups Γ of one lattice give the same image."

### Unit 122: T060

Paths: `LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 2h

- [ ] T060 id = "T060"
    order = 121
    prerequisites = []
    requirements = ["FR-030"]
    evidence = {"pending": "the commit that implements T060 and the passing recipes of its acceptance"}
    goals = []
    description = "Register `definiteForget` and `indefiniteForget` of `LeanCategories/Lattices/Valued/DefiniteIndefinite.lean` as structural functors into `cat.finite_projective_lattice` at (ℤ, ℤ) (issue #209, FR-030, decision D20)."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: both categories reach cat.sets; the lattice ℤ² with form 2x₁y₁ + 2x₂y₂ is an object of the first category and the plane with form x₁y₂ + x₂y₁ an object of the second."

### Unit 123: T062

Paths: `LeanCategories/Catalogue/Semantics/Lattices/Valued/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 3h

- [ ] T062 id = "T062"
    order = 122
    prerequisites = []
    requirements = ["FR-031"]
    evidence = {"pending": "the commit that implements T062 and the passing recipes of its acceptance"}
    goals = []
    description = "Register the inclusions of the three full subcategories of finite free, even and unimodular lattices as structural functors with the parameters of each family (issue #210, FR-031, decision D20). The declarations are in `LeanCategories/Lattices/Valued/Arithmetic.lean`, `ScaleAndEvenness.lean` and `MetricDual.lean`."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.finite_free_lattice, cat.even_lattice and cat.unimodular_lattice reach cat.sets; ℤ with the form xy is unimodular and not even; ℤ with 2xy is even and not unimodular."

## Milestone v5.27: Crystals are a registered category

Deliverable: the category of crystals with its functor to sets
Inspect: open LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean
Acceptance: just test-push

Role: formalization. Agent: weaker.

### Unit 124: T044

Paths: `LeanCategories/Catalogue/Semantics/Exceptional/Catalogue.lean`, `LeanCategories/Catalogue/Semantics/Exceptional/CatalogueRegistration.lean`, `LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean`
Budget: 3h

- [ ] T044 id = "T044"
    order = 123
    prerequisites = []
    requirements = ["FR-022"]
    evidence = {"pending": "the commit that implements T044 and the passing recipes of its acceptance"}
    goals = []
    description = "Replace the opaque expression of `cat.crystals` by the registered category of crystals and register the structural functor to sets declared by `crystalsToSets` of `LeanCategories/Exceptional/Mathlib.lean` (issue #201, FR-022, decision D20). Delete `oport.crystals.sets` and its realization."
    acceptance = "In LeanCategories/Catalogue/Registry/ScaffoldingReachTests.lean: cat.crystals reaches cat.sets; grep finds no oport.crystals.sets in LeanCategories/."

<!-- itree-task-document:v1:end -->
