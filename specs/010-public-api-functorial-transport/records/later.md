# Milestone v2.10: Timing records of every run of this repository
Deliverable: Every setup, build and check of this repository leaves one record in the shared format, which is published with the next commit of the workflow and which the shared reader compares with earlier runs.
Inspect: `just timing-history test-file` prints one line for each recorded run of `just test-file` with its revision, result and duration.
Acceptance: just test-push

The recorder, the reader and the publication are not written here. The recorder and the reader are the release of ai-review-ci 000 T009 (`ai-review-ci timing-publish` and `tool-artifacts/scripts/pytest_history.py`). The publication is the native Git stage of the workflow of the repository `ai` (ai 000 T004), which copies the finished records of a clone into `records/timing/` and stages them. This repository adds no second recorder, parser, scheduler, history store or publication, and no switch that turns recording off.

A record contains the source revision and the state of the working tree, the Lean toolchain, the Mathlib revision, the actual inputs, the parent run, the start, the end and the exit status. Of an environment variable it contains the name, whether it is unset, empty or set, and a fingerprint; it never contains the value, and no error message prints the value. A module that Lake replays is recorded as replayed and not as new work. A run that has not finished is recorded as pending and not as interrupted.

The mathematical tasks of this feature do not depend on this milestone.

## T018: Publish timing records through the native Git stage
Role: integration
Agent: weaker
Budget: 1h
Prerequisites: ai 000 T004
Paths: records/timing/**, docs/build-timings.md
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: records of a run reach the published history without a further CI step

### Write
1. Run `just test-commit` once through the commit stage of the workflow of this repository. The workflow uses its native Git stage here, so the stage copies the finished records into `records/timing/` and stages every record file that `HEAD` does not track.
2. Commit the record files that the stage added. Do not edit them.
3. Add the section `## Published records` to `docs/build-timings.md` with these statements: the records of the workflow runs are in `records/timing/`; the native Git stage of the workflow publishes them; the CI artifact `build-timings` is a copy for download with a lifetime of 90 days and is not the history.

### Accept
- `git ls-tree -r --name-only HEAD records/timing/ | wc -l` prints a positive number.
- `git check-ignore records/timing/x.jsonl` prints nothing.
- `just test-commit` exits 0.

## T019: Use the released recorder and reader of ai-review-ci
Role: integration
Agent: weaker
Budget: 1h
Prerequisites: ai-review-ci 000 T009, T018
Paths: justfile, docs/build-timings.md
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: this repository reads its history with the shared reader

### Write
1. Make the present recipe `test-projection` private, because only `test-file` and `check-file` are for direct use. Add the private recipe `timing-history *WORDS` to `justfile`. It runs `uv run "$HOME/ai-review-ci/tool-artifacts/scripts/pytest_history.py" records/timing/ {{WORDS}}` and returns its exit status. It has a `[doc("…")]` line with its caller.
2. Name in the section `## Published records` of `docs/build-timings.md` the revision of ai-review-ci that contains the release of its feature 000 T009, the two programs of the release and this recipe.

### Accept
- `just timing-history test-commit` exits 0 and lists the run that T018 published, with its revision, result and duration.
- `just --list` prints `test-file` and `check-file` and no other recipe.
- `just test-commit` exits 0.

## T014: Record every entry point of this repository
Role: integration
Agent: frontier
Budget: 4h
Prerequisites: T018, T019
Paths: justfile, scripts/build-timing.sh, scripts/lean-admission.sh, docs/build-timings.md, .github/workflows/ci.yml, tests/test_lean_admission.py, tests/focused_build/**, records/timing/**
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: one invocation leaves one complete record

### Write
1. `scripts/build-timing.sh` calls the shared recorder at the start and at the end of a run and for every child: the admission wait, `lake build` with one child per module that Lake reports, `lake lean`, the cache preparation and each audit. The recipes `test-file`, `check-file`, `loop`, `build`, `test`, `test-commit`, `test-push` and `test-ci` all pass through it already or are changed to do so. The files in `build-timings/` stay as they are.
2. The selection of files, the admission slot, the time limits, the exit status and the printed output of every caller stay unchanged. The recorder never starts a computation.
3. In `.github/workflows/ci.yml` the step that uploads `build-timings/` stays; no step that commits records is added.
4. `LeanAdmissionTest.test_shared_recording_ingress` in `tests/test_lean_admission.py`: in a fresh copy of the repository with prepared dependencies and with the real Lean and Lake, in which `LeanCategories.CategoryTheory.OneCat.Universes` is not built, run `just test-file LeanCategories/CategoryTheory/OneCat/Universes.lean` exactly once. Assert the exit status 0 and one record with the revision, the toolchain, the Mathlib revision, the input path, the child for the admission, the child for this module with a positive duration, and the state finished. The test reads the record; it does not run the recipe a second time.
5. Rewrite the sections "What is recorded, and by whom" and "Reading a record" of `docs/build-timings.md` for the shared format and the recipe of T019.

### Accept
- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_shared_recording_ingress` prints `Ran 1 test` and `OK`.
- `python3 -m unittest discover -s tests -p test_lean_admission.py` ends with `OK`; the tests that existed before are unchanged.
- `just test-commit` exits 0.

## T600: Test repeated runs and the published history
Role: test
Agent: weaker
Budget: 3h
Prerequisites: T014
Paths: tests/test_lean_admission.py, tests/focused_build/**
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: a repeated run is recorded as reuse and is published once

### Write
`LeanAdmissionTest.test_shared_recording_reuse_publication`, in a copy of the repository as in T014 with a local bare repository as remote.
1. Run `just test-file LeanCategories/CategoryTheory/OneCat/Universes.lean` twice. The first record has the module as new work, the second one as replayed; the two run identities differ.
2. Read both runs from the clone before any publication. Then run the native Git stage once with a commit and read them again from a fresh clone of the remote. The identities, durations and results are equal to those read before, and each run occurs exactly once.
3. Set `LEAN_TEST_MARKER=secret-value-1` for the second run, a variable that the recipe passes to its child. The record has its name, the state set and a fingerprint; no file of the clone below `records/`, `build-logs/` and `build-timings/` contains `secret-value-1`. With `LEAN_TEST_MARKER=` the state is empty, and without the variable it is unset.

### Accept
- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_shared_recording_reuse_publication` prints `Ran 1 test` and `OK`.
- `just test-commit` exits 0.

## T601: Test the records of a failed and of an interrupted run
Role: test
Agent: weaker
Budget: 3h
Prerequisites: T600
Paths: tests/test_lean_admission.py, tests/focused_build/**
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: a failure and a time limit are recorded with their cause

### Write
1. `LeanAdmissionTest.test_shared_recording_elaboration_failure`: a copy of `Universes.lean` with the appended line `#check formalRecordingMissingDeclaration`. `just test-file` on it exits with a nonzero status and prints the message of Lean for an unknown identifier with this name. The record has the same exit status, the state finished and the child that failed.
2. `LeanAdmissionTest.test_shared_recording_interruption`: a Lean file outside `LeanCategories/` with the line `#eval IO.sleep 5000`, run by `LEAN_TEST_TIMEOUT=1s just test-file FILE`. The exit status is the one of the time limit, the record has the state interrupted, and the admission slot is free after the run.
Each test runs its recipe once and reads the record of this run.

### Accept
- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_shared_recording` ends with `Ran 4 tests` and `OK`.
- `just test-push` exits 0.

# Milestone v2.11: A resident Lean process for the finite core
Deliverable: One resident Lean process serves checks, edits and refreshes of a file and its importers, and every lost, stale or failed request is reported with its cause.
Inspect: `scripts/beam-loop.sh status` prints the process id and the lock of the owner after `scripts/beam-loop.sh serve`; the tests of `AdmissionOwnershipTest` whose names begin with `test_core_resident` pass.
Acceptance: just test-push

The resident process and its recovery are written by feature 001 (T364, T600, T351, T350). This milestone qualifies them on a file of the finite core and its importer, `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` and `LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean`, and records every request in the format of v2.10. All tests use the real Lean, Lake and Beam of the pinned toolchain in an isolated copy of the repository; none uses a recorded reply in place of the process.

## T015: Qualify the resident process on the finite core
Role: integration
Agent: frontier
Budget: 4h
Prerequisites: T014, lean-categories 001 T350, lean-categories 001 T360, lean-categories 001 T600
Paths: scripts/beam-loop.sh, scripts/beam_probe.py, scripts/lean-admission.sh, scripts/beam-release-workspace.sh, docs/beam-feedback.md, tests/test_lean_admission.py
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: one owner stays loaded over many requests

### Write
1. Each request to the resident process is a child of the run of its owner in the shared record. The owner record has the workspace, the revision, the toolchain and options, the Mathlib revision, the process id, the identity of the lock (`stat -c %d:%i`), and the times of acquisition and release. The first request after the start is marked `cold`, the later ones `warm`.
2. `AdmissionOwnershipTest.test_core_resident_feedback`: with the owner started and `Cardinality.lean` prepared, one `check` of this file returns the diagnostics with the version of the document and the same process id and lock identity as the owner record. The test makes one request.
3. `AdmissionOwnershipTest.test_core_resident_refresh_and_identity`: one `check`; then the line `example : (2 : Nat) + 2 = 4 := rfl` is appended to `Cardinality.lean`; then `sync`, a saved checkpoint, and `refresh` of `FiniteSubsetLiterals.lean`. Both files report no error at the new version, and all replies have the same process id and lock identity.
4. In `docs/beam-feedback.md` the section on the resident process names these two tests and the fields of the record.
A client never starts a process of its own, and an unchanged input is not prepared again.

### Accept
- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_core_resident` ends with `Ran 2 tests` and `OK`.
- `just test-commit` exits 0.

## T602: Test stale, incomplete and failing requests
Role: test
Agent: weaker
Budget: 3h
Prerequisites: T015
Paths: tests/test_lean_admission.py, tests/focused_build/**
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: an old or partial answer is never reported as a success

### Write
1. `AdmissionOwnershipTest.test_core_resident_stale_or_incomplete`: a request with the version before the last edit is refused with the reason `documentVersionMismatch` and exits with a nonzero status; a request whose synchronization ends at its deadline is reported as incomplete, with another reason and a nonzero status. Neither prints diagnostics as if they were current.
2. `AdmissionOwnershipTest.test_core_resident_semantic_error`: after the line `example : (2 : Nat) + 2 = 5 := rfl` is appended, `sync` returns the error of Lean at this line and a nonzero status; no checkpoint is saved; after the line is removed, `sync` reports no error with the same process id.

### Accept
- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_core_resident` ends with `Ran 4 tests` and `OK`.
- `just test-commit` exits 0.

## T603: Test the loss of the resident process
Role: test
Agent: weaker
Budget: 3h
Prerequisites: T015
Paths: tests/test_lean_admission.py, tests/focused_build/**
Requirements: FR-009
Catalogue items: none, infrastructure
Proves: after a loss no second process runs beside the first one

### Write
1. `AdmissionOwnershipTest.test_core_resident_reported_loss`: end the worker of the open file with `SIGKILL`. The next request reports `workerExited` or `workerCrashed` with the recovery that the process names; the wrapper performs this recovery, and the request after it succeeds.
2. `AdmissionOwnershipTest.test_core_resident_no_reply_cleanup`: stop the owner with `SIGSTOP` and make a request with a deadline of 5 seconds. The request ends with a nonzero status and the reason that no reply came. The wrapper stops the owner, confirms that the process has ended and that the lock is free, and only then starts a new owner.
In both tests the record of the old owner has its final status and the time of the release, and at no moment do two owners of the workspace run.

### Accept
- `python3 -m unittest discover -s tests -p test_lean_admission.py -k test_core_resident` ends with `Ran 6 tests` and `OK`.
- `just test-push` exits 0.

# Milestone v2.12a: Measured feedback on an edit of the finite core
Deliverable: A table with the measured times of one real edit of a published module, its check and the refresh of its importer.
Inspect: open the section "Measured edit of the finite core" of `docs/beam-feedback.md`.
Acceptance: just test-push

## T013: Measure one edit of a published module and its importers
Role: formalization
Agent: weaker
Budget: 4h
Prerequisites: T009, T011, T015, T021, T022, T602, T603
Paths: LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensions.lean, LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean, docs/beam-feedback.md, COMPLAINTS.md, records/timing/**
Requirements: FR-009
Catalogue items: 001.diagonal, 062.limits
Proves: the time of an edit of a definition file is known

### Write
The edit is a new law of the diagonal of T009. With the owner of T015 running:
1. Record the state before the edit: the revision, and that `PublicTransportExtensions.lean` has no declaration `diagonal_swap`.
2. Append to `PublicTransportExtensions.lean`, first a theorem of the same name with the wrong statement `pointedPair (pointedSnd P P) (pointedFst P P) = 𝟙 P`, and synchronize. Record the error: the two sides have different types.
3. Replace it by
   ```lean
   theorem diagonal_swap (P : pointedSetsCategory.{0}) :
       diagonal P ≫ pointedPair (pointedSnd P P) (pointedFst P P) = diagonal P
   ```
   The proof is `diagonal_unique` applied to the left side; both of its projections are the identity by `diagonal_fst` and `diagonal_snd`. Read the goals of the proof from the resident process before writing it.
4. Synchronize, save the checkpoint and refresh `PublicTransportExtensionChecks.lean`. Append there an example for the pointed set with carrier `Fin 2` and point 0: the carrier map of the left side sends 1 to the pair (1, 1).
5. Run `just test-file` on both files after the owner has been released.
6. Write the section "Measured edit of the finite core" of `docs/beam-feedback.md`: one row for each of the steps 2 to 5 with the revision, the toolchain, `cold` or `warm`, the duration from the shared record and the run identity. The time for step 5 includes the admission wait.

No limit is changed. The result of this task is the measurement, whether the time is below the limit or not. A step that needs more than 60 seconds is reported in the table with this time and the result `over the limit`, and is entered in `COMPLAINTS.md` with the module that takes it. In this case SC-007 of the [specification](../spec.md) stays open, and the section of `docs/beam-feedback.md` says so. The task that wrote the slow module owns the correction: T009, T010 or T608 for `PublicTransportExtensions.lean`, T012 for `PublicTransportExtensionChecks.lean`, and the task in the column "Written by" of the interface for a module below them. The workflow adds a task that divides this module and repeats T013.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/Foundation/PublicTransportExtensionChecks.lean` exits 0. If it ends with `No result` at its limit instead, then `LEAN_TEST_TIMEOUT=600s just test-file` with the same file exits 0, the row of step 5 has the result `over the limit`, and `COMPLAINTS.md` has the entry.
- The section has the five recorded run identities, and `just timing-history test-file` lists the runs of step 5.
- `just test-commit` exits 0.

# Milestone v2.12b: The changed library used in the separate project
Deliverable: The table of the measured edit with two more rows, the use of the changed library in the separate package before and after the update of its revision.
Inspect: open the section "Measured edit of the finite core" of `docs/beam-feedback.md`; the two rows name the revision of the library that each run used.
Acceptance: just test-registry-consumer

This is a milestone of its own, because the package can only pin a pushed revision and the commit of T013 is pushed at the end of v2.12a.

## T604: Use the edited module in the separate project
Role: integration
Agent: weaker
Budget: 2h
Prerequisites: T013
Paths: Integration/RegistryConsumer/**, docs/beam-feedback.md, records/timing/**
Requirements: FR-009
Catalogue items: 001.diagonal
Proves: a changed library is used at its new revision and never at an old one

### Write
1. Before the update add to `Integration/RegistryConsumer/RegistryConsumer.lean`, at the revision before T013, an `example` that uses `diagonal_swap`. Run `just test-registry-consumer` and record that it fails with an unknown identifier: the old build does not contain the law.
2. Update the revision of lean-categories in `lake-manifest.json` with `LEAN_ADMISSION_BUDGET=300s scripts/lean-admission.sh env -C Integration/RegistryConsumer MATHLIB_NO_CACHE_ON_UPDATE=1 lake update lean_categories` to the pushed revision of v2.12a, which contains the commit of T013, and run `just test-registry-consumer` again; it passes.
3. Add both runs to the table of T013, with the revision of the library that each of them used.

The time of an answer of the language on the changed library is measured by cas-dsl 002 T288 with a limit of 2 seconds after the start of the session. It is a separate time and is not added to the times of this table.

### Accept
- `just test-registry-consumer` exits 0 at the new revision.
- `just test-push` exits 0.

# Milestone v2.107: Categories with chosen data and the functors that forget the choice
Deliverable: For six pairs of an existence category and a category with chosen data, checked statements that the functor forgets the choice, that it is or is not an equivalence, and that no functor in the other direction exists where this is claimed.
Inspect: open the files `LeanCategories/Catalogue/Semantics/ChosenData/*Tests.lean`; each has one section "functor", one "other direction" and one "example".
Acceptance: just test-push

The functors are items of the [category catalogue](../../012-category-interfaces/spec.md), and the generated tasks of their milestones define, prove and register them. The tasks here are the closing tests for the pairs of [existence-and-choice.md](../../012-category-interfaces/existence-and-choice.md). They define no functor again. A test imports only `LeanCategories.All` and finds a functor by its registry row.

Three rules hold for every pair. An operation that reads the chosen data is a row of the category with chosen data and of no other one. A structural functor goes from the chosen data to the existence category, and none goes back; a functor that exists by the axiom of choice is registered without a computation and is not structural. Every pair of routes that a structural functor creates has its answer in the report of parallel routes, `lake exe cas-catalogue-routes` (lean-categories 013 T007): an identity cell where the composites are equal, and `distinct` where they are not isomorphic.

Each test module is imported in `LeanCategories/All.lean`.

The entry `catalogue items` in the prerequisites stands for the tasks that formalize the items of the field `Catalogue items`. The milestone follows the last of them. The pair of sets and well-ordered sets needs items of version 3 and is tested in v3.108; the pair of bilinear modules is tested in v4.48.

## T026: Test finite sets with and without a chosen order of the elements
Role: test
Agent: weaker
Budget: 2h
Prerequisites: catalogue items, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/FiniteSetsTests.lean, LeanCategories/All.lean
Requirements: FR-004
Catalogue items: 046.enumeration, 046.forget-to-countable, 046.forget-to-sets, 005.countable-triangle, 045.no-canonical-enumeration
Proves: a finite set is not a finite set with a list of its elements

### Write
The existence category is finite sets with all maps. The chosen data are enumerated sets `(X, N, e)` with N finite, a full subcategory of enumerated sets.
1. Functor: `(X, N, e) ↦ X`, `f ↦ f` restricted to finite N is full, faithful and surjective on objects. Its composite with the inclusion of finite sets into countable sets and into sets is the functor of enumerated sets, by identity cells.
2. Other direction: there is no functor T from finite sets and bijections to enumerated sets with the maps that preserve positions, with T(X) = (X, N, e) and T(f) = f. The proof uses the exchange of 0 and 1 on Fin 2: an automorphism that preserves positions is the identity.
3. Example: E = (Fin 3, 3, the identity) and E′ = (Fin 3, 3, k ↦ 2 − k) have the same image X. The element at position 0 is 0 for E and 2 for E′; the position of 2 is 2 for E and 0 for E′; the cardinality is 3 for both and is computed from X. The rows of the element at a position, of the position of an element and of the list of elements have enumerated sets as source category; no such row exists for finite sets.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/FiniteSetsTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-commit` exits 0.

## T028: Test countable sets with and without a chosen enumeration
Role: test
Agent: weaker
Budget: 2h
Prerequisites: catalogue items, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/CountableSetsTests.lean, LeanCategories/All.lean
Requirements: FR-004
Catalogue items: 045.countable, 045.forget-to-sets, 045.choose-enumeration, 045.no-canonical-enumeration, 046.forget-to-countable, 046.forget-triangle, 046.nth, 046.rank
Proves: the n-th element belongs to the enumeration and not to the set

### Write
1. Functor: W from enumerated sets with all maps to countable sets is full, faithful and surjective on objects; its composite with the inclusion into sets is the functor to sets, by an identity cell.
2. Other direction: the functor S of a choice has W ∘ S = id and id ≅ S ∘ W; its row has no computation and is not structural. No functor into the enumerated sets with maps that preserve positions exists, already on bijections.
3. Example on the set of the integers: e(n) = 0, 1, −1, 2, −2, … (e(2k − 1) = k and e(2k) = −k) and e′(n) = 0, −1, 1, −2, 2, … (e′(2k − 1) = −k and e′(2k) = k). Both have the image ℤ. The element at position 3 is 2 for e and −2 for e′; the position of −2 is 4 for e and 3 for e′. The identity of ℤ is a map between the two objects that does not preserve positions.
4. The rows of the n-th element and of the rank have enumerated sets as source category. No such row exists for countable sets or for sets.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/CountableSetsTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-commit` exits 0.

## T029: Test nonempty sets and pointed sets
Role: test
Agent: weaker
Budget: 2h
Prerequisites: catalogue items, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/PointedSetsTests.lean, LeanCategories/All.lean
Requirements: FR-002, FR-004
Catalogue items: 062.pointed-set, 062.point, 062.forget, 062.add-point, 062.coslice-forget, 062.smash
Proves: to add a point is not to choose a point

### Write
1. Functor: U(X, x) = X is faithful and not full; its image is the nonempty sets. The witness that it is not full is the exchange of 0 and 1 on (Fin 2, 0).
2. The functor F(X) = X ⊔ {∗} is left adjoint to U: pointed maps F(X) → (Y, y) correspond to maps X → Y, naturally in both. F is not structural.
3. Other direction: there is no functor T from nonempty sets and bijections to pointed sets with U ∘ T the inclusion.
4. Example: U(F(Fin 2)) has 3 elements and U(F(∅)) has one element, so U ∘ F is not isomorphic to the identity. The pointed maps F(Fin 2) → (Fin 3, 0) are 9 in number, as many as the maps Fin 2 → Fin 3; the pointed maps (Fin 2, 0) → (Fin 3, 0) are 3 in number.
5. The rows of the point, of pointed maps and of the smash product have pointed sets as source category; no such row exists for sets.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/PointedSetsTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-commit` exits 0.

## T031: Test free modules and modules with a chosen basis
Role: test
Agent: weaker
Budget: 3h
Prerequisites: catalogue items, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/BasesTests.lean, LeanCategories/All.lean
Requirements: FR-004
Catalogue items: 053.to-free, 053.standard, 053.forget-square, 054.to-finite-free, 055.from-based, 055.forget-to-free, 056.from-based, 056.forget-to-finite-free, 056.matrix-of-map, 057.choose-basis, 059.choose-basis
Proves: coordinates belong to the basis and not to the module

### Write
R is a ring; the existence categories are free modules and, for finite bases, finite free modules.
1. Four functors forget the basis: from modules with a basis and maps that send basis vectors to basis vectors, indexed (`053.to-free`) and finite (`054.to-finite-free`), and from modules with a basis and all linear maps, indexed (`055.forget-to-free`) and finite (`056.forget-to-finite-free`). The last two are full, faithful and surjective on objects, hence equivalences. The first two are not full for R = ℤ: the map e₀ ↦ 2e₀ of ℤ is not in the image.
2. The square of routes to modules, through generating families and through free modules, has an identity cell. The free module with its standard basis is a functor from sets with all maps, I ↦ (I, R^(I)).
3. Other direction: the choice of a basis is a functor into the modules with a basis and all linear maps, without a computation. For R = ℤ there is no functor from finite free modules and isomorphisms to modules with a basis and maps that respect the bases, which keeps the module and the map: the isomorphism −1 of ℤ sends no basis vector, 1 or −1, to itself.
4. Example: on ℤ² the bases (e₀, e₁) and (e₀, e₀ + e₁). The vector (2, 3) has the coordinates (2, 3) and (−1, 3). The map with e₀ ↦ e₁, e₁ ↦ e₀ has the matrix (0, 1; 1, 0) in the first basis and (−1, 0; 1, 1) in the second one. Rank 2, determinant −1 and trace 0 agree.
5. The rows of the coordinates, the matrix of a map and the dual basis have the categories with a basis as source; no such row exists for free modules.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/BasesTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-commit` exits 0.

## T032: Test finitely generated modules and modules with chosen generators
Role: test
Agent: weaker
Budget: 3h
Prerequisites: catalogue items, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/GeneratorsTests.lean, LeanCategories/All.lean
Requirements: FR-004
Catalogue items: 051.forget-to-modules, 051.canonical-cover, 052.forget-to-finitely-generated, 052.forget-square, 054.to-free-cover, 058.choose-cover, 058.forget-to-modules, 059.forget-to-finitely-generated
Proves: relations belong to the generators and not to the module

### Write
1. Functors: `(n, M, q) ↦ M` from modules with n chosen generators to finitely generated modules is surjective on objects and not full; for an arbitrary index set the functor goes to all modules. Finite free modules are finitely generated by an inclusion that agrees with the route through a basis and its generators. The square of the routes to modules has an identity cell.
2. A module with an arbitrary generating family has the functorial family of all its elements, which is a section of the functor and right adjoint to it. For finite families over ℤ there is no functor from finitely generated modules with all linear maps to modules with chosen generators and maps that send generators to generators: a chosen nonzero generator a of ℤ would have the infinitely many multiples ka, k ≥ 1, among the finitely many generators.
3. Example: ℤ/6 with the generator 1 and with the generators (2, 3). The relation modules are 6ℤ and {(x, y) : 6 divides 2x + 3y} = {(x, y) : 3 divides x and 2 divides y}, with the basis (3, 0), (0, 2). The invariant factor 6 and the order 6 agree, and the presentation matrices are (6) and (3, 0; 0, 2).
4. The rows of the generators, of the relation module and of the presentation matrix have the categories with generators as source; no such row exists for finitely generated modules.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/GeneratorsTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-commit` exits 0.

## T033: Test ideals and ideals with chosen generators
Role: test
Agent: weaker
Budget: 2h
Prerequisites: catalogue items, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/IdealGeneratorsTests.lean, LeanCategories/All.lean
Requirements: FR-004
Catalogue items: generated-ideals.from-family, generated-ideals.forget-generators, generated-ideals.lift, generated-ideals.syzygies, generated-ideals.cover-ideal-comparison
Proves: an ideal is not a list of generators

### Write
R is a commutative ring. An object of the category with chosen data is a family a : S → R; a morphism from a to b is a matrix r of finite support in each row with a_s = Σ_t r_st b_t.
1. Functor: a ↦ I_a, r ↦ (I_a ⊆ I_b) is full and surjective on objects. It is not faithful if b has a nonzero relation.
2. The family of all elements is a functorial choice of generators for every ideal; a finite family exists for every ideal exactly over a Noetherian ring and is a choice without a computation.
3. Example over ℤ: the families (6, 10, 15) and (1) have the ideal ℤ, and the families (4, 6) and (2) have the ideal 2ℤ. The relation module of (4, 6) is generated by (3, −2), so two morphisms (2) → (4, 6) are (−1, 1) and (2, −1): −4 + 6 = 2 and 8 − 6 = 2. The relation module of (2) is 0. Membership of 14 in 2ℤ and equality of ideals do not read the family.
4. The rows of the list of generators, of a lift and of the relations have the category with generators as source; no such row exists for ideals.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/IdealGeneratorsTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-push` exits 0.

# Milestone v3.108: Sets, well-ordered sets and ordinals
Deliverable: Checked statements that the least element of a well-ordered set belongs to the order, and that no functor chooses a well-order for every set.
Inspect: open `LeanCategories/Catalogue/Semantics/ChosenData/WellOrderedSetsTests.lean`; it has one section "functor", one "other direction" and one "example".
Acceptance: just test-push

The rules of v2.107 hold for this milestone. The test stands in version 3, because the well-ordering theorem and the functor from ordinals to well-ordered sets are formalized there.

## T030: Test sets, well-ordered sets and ordinals
Role: test
Agent: weaker
Budget: 2h
Prerequisites: catalogue items, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/WellOrderedSetsTests.lean, LeanCategories/All.lean
Requirements: FR-004
Catalogue items: 065.is-well-ordered, 065.forget-to-linear-orders, 065.least-element, 065.well-ordering-theorem, 068.to-well-ordered-sets, 068.cardinality, 009.forget-to-sets
Proves: the least element belongs to the order and not to the set

### Write
1. Functors: well-ordered sets → linear orders is a full inclusion; linear orders → partial orders → sets forgets the order. Ordinals with ≤ → well-ordered sets sends α to {β : β < α} and α ≤ β to the inclusion as initial segment. The set of an ordinal is the composite.
2. Every set has a well-order, by the axiom of choice. No functor from sets and bijections to well-ordered sets with order isomorphisms that keeps the set and the map exists: the exchange of 0 and 1 on Fin 2 would be an order isomorphism of a well-order, and the only one is the identity.
3. Example: on the set {0, 1, 2} the orders 0 < 1 < 2 and 2 < 1 < 0 have the same set and the least elements 0 and 2; both have the order type 3. On ℕ the usual order has the type ω, and the order in which 0 is placed after all other numbers has the type ω + 1; both sets have the cardinality ℵ₀, and ω < ω + 1.
4. The rows of the least element, the order type and the successor have well-ordered sets or ordinals as source category; no such row exists for sets.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/WellOrderedSetsTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-push` exits 0.

# Milestone v4.48: Bilinear modules and their Gram matrices
Deliverable: Checked statements that a Gram matrix belongs to a bilinear module with a basis and that its congruence class belongs to the bilinear module.
Inspect: open `LeanCategories/Catalogue/Semantics/ChosenData/GramMatrixTests.lean`.
Acceptance: just test-push

The rules of v2.107 hold for this milestone.

## T034: Test bilinear modules with and without a basis
Role: test
Agent: weaker
Budget: 3h
Prerequisites: catalogue items, T031, lean-categories 013 T007
Paths: LeanCategories/Catalogue/Semantics/ChosenData/GramMatrixTests.lean, LeanCategories/All.lean
Requirements: FR-004
Catalogue items: 032.forget, 032.gram-point, based-lattices.gram, based-lattices.to-gram-matrix, based-lattices.forget-basis, matrices-r.congruence-gram
Proves: the Gram matrix belongs to the basis and not to the form

### Write
R is a commutative ring. A bilinear module is (M, b) with values in R. The category with chosen data has the objects (M, b, e) with b symmetric, e = (e_1, …, e_n) a basis and the Gram matrix G_ij = b(e_i, e_j) of determinant different from 0.
1. Functor: (M, b, e) ↦ (M, b) forgets the basis. With all linear maps that preserve the form it is full and faithful. The two routes to modules, through (M, b) and through (M, e), have an identity cell.
2. For a family v : I → M that is not a basis the matrix b(v_i, v_j) is the row `032.gram-point` with the family as argument. For the basis e′ = eP the matrix is PᵀGP and det(PᵀGP) = (det P)² det G; over ℤ, where det P = ±1, the determinant does not change.
3. Other direction: for R = ℤ no functor from these bilinear modules with isometries to the modules with a basis and isometries that send basis vectors to basis vectors keeps the module and the map: −1 is an isometry of ℤ with b(x, y) = 2xy and sends the only possible basis vectors 1 and −1 to each other.
4. Example over ℤ: G = (2, −1; −1, 2) and P = (1, 1; 0, 1) give PᵀGP = (2, 1; 1, 2). Both have the determinant 3. The two matrices are different, and P is an isometry between the two bilinear modules.
5. The row of the Gram matrix of a basis has the category with a basis as source; no such row exists for bilinear modules.

### Accept
- `just test-file LeanCategories/Catalogue/Semantics/ChosenData/GramMatrixTests.lean` exits 0 without a warning.
- `lake exe cas-catalogue-routes --all | tail -1` prints `result: 0 unanswered, 0 coherence equations open`.
- `just test-push` exits 0.
