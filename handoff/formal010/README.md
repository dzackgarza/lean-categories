# Landing records for T024, T025 and T011 of feature 010

State of 25 December 2026, 01:30 (UTC+8). This directory exists only on the branch `work/formal010-t024-t025-t011`. Never merge it into `main`: it holds copies of run records, which `main` ignores.

T041, T042 and T001 to T008 are on `main` and ticked; T008 is `25fcc478`. The next tasks are T024, T025, T011 and T040, in that order after the planning commit below.

## What the branch holds

One commit for each step, on top of `25fcc478`. Find them with `git log --oneline 25fcc478..origin/work/formal010-t024-t025-t011`.

| Step | Commit subject | Checked | Not checked |
| --- | --- | --- | --- |
| T024 | feat(catalogue): name the functors and print the registry snapshot | At the earlier base `277340f4` (same T008, same Mathlib) the whole library compiled with it. | The library audit was cut off by a time limit before it gave a result. No acceptance command, no `just test-commit`. |
| T025 | feat(catalogue): give an isomorphism of sets by two inverse maps | An earlier session recorded one `lake build` of all changed modules with exit code 0, for all tasks together. | No audit, no acceptance command, no `just test-commit` for this commit alone. |
| Planning | docs(010): put the consumer task before the toolchain task | It applies to `25fcc478` without conflict. | The effect of a changed plan on the open run `fce05f2c`. |
| T011 | feat(catalogue): check the published interface from a separate package | Nothing on this base. | Everything. `Integration/RegistryConsumer/lake-manifest.json` still names an old revision. |

The commits were made without the commit check, to save the state. They tick no box in `tasks.md`; the landing does that.

## Restore the approval

An implementation run starts or continues only under a sealed commission. The one for this work is `runs/e4b0e87f/commission.json` (seal `259faecc56e1...`). It admits T041, T042, T001 to T008, T024, T025 and T011, and not T040. It is valid only in a checkout at the exact path `/home/claude/lc-land`, because the seal covers this path. Without it, every start asks for a new investigation and an independent review.

```bash
git clone https://github.com/dzackgarza/ai ~/ai
git clone https://github.com/dzackgarza/ai-review-ci ~/ai-review-ci
(cd ~/ai/spec-kit/workflows/formal && lake build flow)          # again after each change of ai
mkdir -p ~/.local/bin /home/claude
ln -sfn ~/ai/scripts/speckit-flow ~/.local/bin/speckit-flow
git clone https://github.com/dzackgarza/lean-categories /home/claude/lc-land
cd /home/claude/lc-land
git config speckit.nativeGit true                               # without it the commission is refused
ln -s ~/ai-review-ci/repo-hooks/pre-commit .git/hooks/pre-commit
ln -s ~/ai-review-ci/repo-hooks/pre-push .git/hooks/pre-push
git archive origin/work/formal010-t024-t025-t011 handoff/formal010 | tar x -C ~            # gives ~/handoff/formal010
mkdir -p .specify/workflows/runs
cp -r ~/handoff/formal010/runs/. .specify/workflows/runs/
lake exe cache get
```

The hooks need the Python environment of `~/ai-review-ci` (`uv sync` there); a hook names what is missing.

Tested on 25 December in a fresh clone of `main` mounted at that path, with `speckit-flow` of ai `550f6ea2`: `speckit-flow next fce05f2c` prints the gate `task-loop:execute:8`, and

```bash
speckit-flow bind fce05f2c --feature specs/010-public-api-functorial-transport
```

accepts the commission and stops only at `unit 11 (T024) requires dzackgarza/ai-review-ci#589:T009`. Not run again for this test: the clone lines, the hook links (the checkout that landed T001 to T008 has the same links) and `lake exe cache get`.

The copies differ from the originals in three ways. Messages of the owner are left out of the request files and of `runs/e4b0e87f/state.json`. `dependencies.dot` is left out, because `speckit-flow` writes it again. `commission.json` is unchanged. Do not edit any of them: they are records of what happened.

## Land T024

Condition: T009 of `specs/005-lean-tiers-and-suite-guard/tasks.md` is ticked on `main` of ai-review-ci. It is the lint check that two acceptance cases of T024 test. Read it with

```bash
git -C ~/ai-review-ci fetch && git -C ~/ai-review-ci show origin/main:specs/005-lean-tiers-and-suite-guard/tasks.md | grep 'T009 id'
```

Then pull ai-review-ci and ai, build `flow` again, and in `/home/claude/lc-land` on a clean and current `main`:

```bash
C=$(git log --format=%h --grep='name the functors and print' 25fcc478..origin/work/formal010-t024-t025-t011)
STAGE=prep bash ~/handoff/formal010/land/land.sh T024 $C
```

`prep` binds the run, applies the commit, ticks the box, writes the two files that the gate reads and builds the library. Then run the acceptance commands of section T024 of `specs/010-public-api-functorial-transport/records/v1.3.md`, all of them, the two lint cases in a scratch clone. If one fails, correct the files, `git add` them, and run it again. Then

```bash
STAGE=adv bash ~/handoff/formal010/land/land.sh T024 $C
```

`adv` runs the commit check, commits, and pushes. T024 is landed when `git ls-remote origin main` shows the new commit and its box is ticked there. With an ai older than `7e0badb` each task is pushed at once; from `7e0badb` the push waits for the end of the milestone, which is T025. So `main` may show T024 only together with T025.

This sequence landed T001 to T008. The script here is a shorter form of the one that was used; its binding step was run, its later steps were not.

## Land T025

Condition: T024 is ticked in the checkout. The same two calls with `T025` and

```bash
C=$(git log --format=%h --grep='isomorphism of sets by two inverse maps' 25fcc478..origin/work/formal010-t024-t025-t011)
```

Its acceptance is section T025 of the same record. `lake env lean LeanCategories/Demo/PointedSets.lean` must print the text of item 4 exactly.

T025 ends milestone v1.3a. After its push, `git rev-parse origin/main` is the revision that T011 needs.

## Land the planning commit

It must be on `main` before T011, because on the present `main` T040 is unit 13 and T011 is unit 14. Only the first unfinished unit can be bound, and T040 waits for T023 of `lean-cas-dsl-leaf-contracts` 002, which is open. The commit changes only files of `specs/010-public-api-functorial-transport`, so the commit check treats it as documentation:

```bash
git cherry-pick $(git log --format=%h --grep='consumer task before the toolchain task' 25fcc478..origin/work/formal010-t024-t025-t011)
git push origin main
```

Make it only when no unit is bound, thus after the push of T025. Not tested: whether run `fce05f2c` continues after it. The workflow has a route for a changed plan; if `bind` refuses, follow the command that the refusal names.

## Land T011

Conditions: v1.3a is pushed and the planning commit is on `main`. The record says `Agent: frontier`.

1. `STAGE=prep` with `T011` and `C=$(git log --format=%h --grep='interface from a separate package' 25fcc478..origin/work/formal010-t024-t025-t011)`.
2. Write the manifest, in the root of the repository:

   ```bash
   LEAN_ADMISSION_BUDGET=300s scripts/lean-admission.sh env -C Integration/RegistryConsumer MATHLIB_NO_CACHE_ON_UPDATE=1 lake update lean_categories
   ```

   It must then name the pushed revision of T025 for `lean_categories`, and the Mathlib revision of the manifest in the root.
3. `git add Integration/RegistryConsumer/lake-manifest.json`, and add this path to `.specify/workflows/runs/fce05f2c/commit-paths.txt`.
4. Run the acceptance of section T011. `just test-registry-consumer` compiles the library again from the pushed revision, so it is a long build. Run it once, after the short commands pass.
5. Advance. The script answers `task_done`, which is right while units of the assignment remain. T011 is the last task that the commission admits, so the answer may have to be `executed`. This was not tested; the gate text of `speckit-flow next fce05f2c` decides.

T040 needs T023 of the contracts repository and a new commission.

## Continue run 0145a7d1 (T041)

T041 is on `main` as `f6dc64b6`. Its run stands at `execute` after a review that asked for two missing check results and no file change; both results are in `runs/0145a7d1/evidence`. Until ai `a1dee9bc` no command could continue it. The next step, not run yet, is

```bash
speckit-flow advance 0145a7d1 implementation-authorized/delivery-loop/1/task-loop/0/execute executed
```

Then follow `speckit-flow next 0145a7d1`: a review of the contribution by a fresh agent comes after it. When the run is completed, say so on dzackgarza/ai issue 204, which stays open for this.

Run `2c793fb1` was the first run of T042 and holds an old binding. T042 landed through `fce05f2c`. Its record is not copied here, and nothing depends on it.

## What the workflow does not explain

Each line was met during the landing of T042 and T001 to T008.

1. Only the first unfinished unit of `tasks.md` can start or bind. `speckit-flow start --feature specs/010-public-api-functorial-transport --tasks T024 dzackgarza/lean-categories#264` before T008 was ticked answered `The first unfinished assignment is ...:T008, not [...:T024]`.
2. The same start for the first unfinished task in a fresh clone answers `no matching valid commission admits owner-sdd`. The refusal names a new investigation. It does not say that a commission may exist in the untracked run directory of another checkout, that the seal covers the path of the checkout, or that `speckit.nativeGit` must be `true`. All three give the same message.
3. No start command for T024 was found that skips the design and specification stages. A new run for one task or for the issue goes through intake, authorization, product design, specification, two independent reviews and the analysis loop before the first `execute`, although the plan of the feature is accepted. That is why the open run `fce05f2c` is continued here.
4. A run that was started on an issue stores no feature. The first `bind` needs `--feature DIR`.
5. `bind` also refuses while a task of another repository that the unit names is unticked on that repository's `main`.
6. Before `advance ... task_done` four things must exist: the staged change, the ticked box in `tasks.md`, and `commit-paths.txt` and `commit-message.txt` in the run directory. `tasks.md` is not listed in `commit-paths.txt`. The occurrence id is in the output of `speckit-flow next RUN`, and it changes after each unit.
7. The commit check compiles under a short budget. In a checkout where the library is not built it ends without a result. Run `LEAN_BATCH_BUDGET=560s just _lean-mathlib-lint-audit` on the staged change first; this builds the library.
8. `advance` returns after the commit check and the push check. In an agent shell with a time limit on commands, call it with the limit's route for long builds (`long_build speckit-flow advance ...`; see `docs/feedback-loops.md` in ai). If it is cut off, continue with `speckit-flow resume RUN`. Never commit or push the unit by hand, because the run then does not know that it landed.
9. Builds write untracked files `build-timings/*.log` and `*.tsv`. `bind` wants a clean checkout, so move them away before each unit.
10. Call `just` recipes with `</dev/null`, with the toolchain directory on `PATH`, and with `UV_NATIVE_TLS` unset.
11. A rehearsal clone pushes to GitHub like the real one. Before a rehearsal, run `git remote set-url --push origin <local bare repository>`. One rehearsal without this put T042 on `main` as `213336ff`; its content is the accepted change.
12. `speckit-flow` is a compiled program. After a change in ai it keeps its old behaviour until `lake build flow` is run in `spec-kit/workflows/formal`.
