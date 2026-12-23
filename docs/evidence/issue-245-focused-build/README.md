# lean-categories#245 — pinned Lean and build-store preservation in focused builds

The issue body is the controlling contract, and the independent review of
`d8c440ab` (issue comment 7392903709) is the second one. This file is the
durable record: starting revision, reproduced defects, repair, red/green
evidence with exact selectors and logs, what the review found still false, and
what remains open.

## Request and starting revision

| Item | Value |
| --- | --- |
| Work unit | `lean-categories-245-focused-build-recipes` |
| Owning issue | lean-categories#245 (raised by feature 005 T001) |
| Starting revision | `4250e45fe95b5afa0e1c99e642d80548aaf1b732` (`git ls-remote omm main` at the first push) |
| Worktree | `.scratch/wt245-focused-build`, branch `wt245-focused-build` |
| Toolchain / Mathlib | `leanprover/lean4:v4.37.0-rc1` / `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (unchanged) |
| Spec Kit run | `speckit-flow start lean-categories-245-focused-build-recipes` → owner-sdd run `9b6676fb` |
| Pre-existing work | none in the worktree at creation; the shared checkout's dirty tree, the T001 files and every production Lean module were not touched |

Scope: the focused-build entry points and their tests — `justfile`,
`scripts/cache-get.sh`, `scripts/lean-toolchain-bin.sh`, `tests/focused_build/`
and this directory. No Lean module, manifest, `lakefile.toml` or `lean-toolchain`
change.

## The defects

1. **Wrong compiler.** `$HOME/.elan/bin` does not exist on this host.
   `justfile` prepended `$ELAN_HOME/bin` to `PATH`, the prepend supplied
   nothing, and `lake` resolved to `/opt/lean/bin/lake` (4.33.1) while
   `lean-toolchain` pins `leanprover/lean4:v4.37.0-rc1`. The focused build failed
   inside the dependencies on that compiler's own objects.
2. **Destroyed store entries.** `scripts/cache-get.sh` keyed validity on the
   `.complete` marker: no marker meant "cold", and the refill path deleted the
   entry (`rm -rf`) before a replacement existed. With Mathlib's cache executable
   failing at the pin (`Cache/Requests.lean:1008`), the run aborted after the
   deletion.
3. **A marker without a Lake check** (found by the review of `d8c440ab`).
   `certify` returned success when `pkg_root_module` found no namesake root
   module, `adopt` read that as certification, and the caller wrote `.complete`.
   The real `checkdecls` package has `Main.lean`, so the rehearsal marked it
   "Lake certifies it" with no Lake result for it in the log — a false claim
   about an actually resolved package.
4. **A restoration that could lose the entry** (also from the review). `seed`
   moved the old entry to `$e.old.$$` and restored it with an unchecked `mv`; a
   failing restoration left the only copy under the temporary name and nothing
   at `$e`.
5. **A run that certified nothing and reported success** (review of
   `ab41fe90`). `certify` refused an unresolvable root, but `certify_all`
   printed and `continue`d instead of recording a failure, `fill` returned
   success with an empty tree, and `seed` returned success with no oleans. A
   package whose root cannot be resolved therefore passed every gate.

## Root cause

All five are one class: a step treats the absence of information as a positive
answer. No Elan shim directory meant "use the system compiler"; no marker meant
"invalid entry"; no namesake root module meant "nothing to check, so fine"; a
failed rename meant "restore it, and if that also fails, carry on"; and a package
with nothing to check was skipped by the aggregate gate, so a run could certify
nothing and exit 0.

## Repair

- `scripts/lean-toolchain-bin.sh` prints the pinned toolchain's `bin`, resolved
  from `lean-toolchain` and `ELAN_HOME`
  (`leanprover/lean4:v4.37.0-rc1` → `$ELAN_HOME/toolchains/leanprover--lean4---v4.37.0-rc1/bin`).
  A missing installation fails there, naming the directory and
  `elan toolchain install <pin>`; there is no fallback to another Lean.
- `justfile` `loop`, `test-file` and `test` (`:29`, `:68`, `:82`) put that
  directory on `PATH`; `scripts/cache-get.sh` resolves it itself, because
  `just cache` and `just build` call it directly.
- An entry without `.complete` is a candidate: relinked, certified by Lake, and
  adopted only when Lake certifies it (`cache-get.sh:613-619`). When Lake does
  not, the entry stays where it is and a replacement is filled.
- `pkg_root_module` (`:124-166`) finds the namesake `.lean`, then the root the
  package's lakefile declares (`checkdecls` is `lean_exe` rooted at `Main`), then
  `Main.lean`. `certify` (`:204`) fails when there is no root module to check
  (`:206-209`), and `certify_all` (`:228`) names the packages it skips, whose entries
  are never adopted.
- `seed` certifies the tree it is about to install and writes `.complete` only
  over a certified tree, so a marker always means a Lake check passed. The
  refill path no longer deletes an entry, and the install is guarded: rename the
  old entry aside, and on a failed install rename it back, else restore the same
  inodes with a hardlink copy under the entry's own name, else say where the
  entry is. No branch returns success after losing it.
- Cache preparation fails closed. `certify_all` (`:223`) records every package's
  certification, so an unresolvable root is a failed package and not a skipped
  one; `fill` (`:262-270`) fails when there is no root module to build instead
  of leaving an empty tree; `seed` (`:295-302`) fails when its tree holds no
  oleans instead of returning success for having handed out nothing.

Retention is unchanged: `gc` still drops entries no worktree's manifest names
(`lean-categories#149`'s disk rule). That is eviction of abandoned revisions, not
invalidation of a revision a worktree resolves.

## Red evidence, round 1 — the two original defects

`python3 -m pytest tests/focused_build -q -p no:cacheprovider`,
`logs/red-regressions.log`: exit 1, **4 failed / 1 passed in 20.17 s**
(20.390 s wall).

| Selector | Behaviour before the repair |
| --- | --- |
| `just test-file LeanCategories/CategoryTheory/OneCat/Universes.lean` with `HOME` lacking `.elan` (`logs/red-toolchain-recipe-manual.log`) | exit 1, 21.37 s; the trace shows `/opt/lean/bin/lean`; `Batteries/Lean/Meta/DiscrTree.lean:42`, `ProofWidgets/Data/Html/Elab.lean:6`, `Mathlib/Tactic/Linter/Header.lean:429` fail on the system compiler's missing objects |
| `test_focused_recipe_reports_the_missing_pinned_toolchain` | exit 1; the failure names no missing installation and `/opt/lean` is in the trace |
| `test_entry_without_a_marker_is_verified_and_adopted` | exit 1; the entry is treated as cold and cache preparation is attempted for a certifying entry |
| `test_failed_cache_preparation_preserves_a_marked_entry` | exit 1; the entry went from two files to `{}` — deleted before its replacement existed |
| `test_failed_cache_preparation_preserves_an_unmarked_entry` | passed; a guard, not a witness (the cold path left the entry on disk) |

## Green evidence, round 1

5 passed in 0.52 s (that log has since been replaced by the round-2 run below).

## Red evidence, round 2 — what the review found still false

`logs/red-review-2-regressions.log`: exit 1, **3 failed / 8 passed in 1.34 s**
(1.567 s wall), on the published code.

| Selector | Behaviour before this repair |
| --- | --- |
| `test_adoption_of_a_package_whose_root_is_not_its_name` | a `Main.lean` package is adopted and marked with **no** `build --no-build` line in the Lake call log |
| `test_adoption_refuses_an_uncertified_entry_without_a_namesake_root` | the one Lake check asked answers failure, and `.complete` is written anyway |
| `test_seed_restore_failure_keeps_the_entry_at_its_path` | a failed restoration leaves nothing at `$e`; the entry survives only as `$e.old.$$` |

`test_seed_installs_a_verified_replacement`, the first-move failure and the
install-with-working-restore regression passed on the published code: they are
guards for behaviour that already held, so the restored path is shown working
before its failure modes mean anything.

The fixture answers `build --no-build` per call (`STUB_CERTIFY_SEQ`), creates the
olean the cache step would, and carries an `mv` that fails on named occurrences
only — which is how the three `seed` branches are reached without pretending the
filesystem failed.

## Green evidence, round 2

`python3 -m pytest tests/focused_build -q -p no:cacheprovider`,
`logs/green-regressions.log`: exit 0, **11 passed in 1.36 s** (1.590 s wall).

The focused module through its real recipe, at the repaired revision
`ec55c235380df70a51928779cb1b64102e69c648`, with the compiler the recipe
resolved recorded first (`logs/green-recipe-universes.log`):

```
resolved toolchain bin: …/.elan/toolchains/leanprover--lean4---v4.37.0-rc1/bin
Lean (version 4.37.0-rc1, x86_64-unknown-linux-gnu, commit 0b77e12…, Release)
revision: ec55c235380df70a51928779cb1b64102e69c648
Build completed successfully (1348 jobs).
build-timing: exit status 0
real 0m0.509s
```

## Red evidence, round 3 — the aggregate no-op

`logs/red-review-3-regressions.log`: exit 1, **2 failed / 11 passed in 1.68 s**
(1.890 s wall), on `ab41fe90`. Both drive the real aggregate and cold paths with
a package that has no namesake source, no `Main.lean` and no lakefile root, and
the failing run prints the chain that produced a false success:

```
cache-get: mathlib: no root module; leaving its tree empty
cache-get: mathlib: no root module, so nothing to certify; its entries are never adopted
cache-get: mathlib: nothing built, so nothing to seed
```

| Selector | Behaviour before this repair |
| --- | --- |
| `test_cold_preparation_fails_without_a_resolvable_root` | exit **0** with no entry, nothing built and nothing certified |
| `test_unresolvable_root_never_adopts_or_marks` | exit **0** again; the pre-existing entry is left unmarked (correct) but the run claims success without checking or replacing anything |

## Green evidence, round 3

`logs/green-regressions.log`: exit 0, **13 passed in 1.54 s** (1.740 s wall) —
the 11 accepted guards plus the two fail-closed regressions.

Real store, markers removed again (`logs/real-cache-adoption.log`): exit 0,
16.35 s, eleven adoptions, `checkdecls: All targets up-to-date (4 jobs)`.

Real focused module at the repaired revision `87352b81d4ac3b8bcca100153863813d19ea2659`
(`logs/green-recipe-universes.log`): resolved toolchain `…/leanprover--lean4---v4.37.0-rc1/bin`,
`Lean (version 4.37.0-rc1, …)`, `revision: 87352b81…`,
`Build completed successfully (1348 jobs)`, exit status 0.

## Real-environment rehearsal

The store was reseeded marker-less from this worktree's pinned trees — the state
T001 found — and `just cache` was run (`logs/real-cache-adoption.log`, exit 0,
15.63 s):

- every package shows Lake's own result before its adoption, `checkdecls`
  included: `cache-get: checkdecls: All targets up-to-date (4 jobs).` then
  `cache-get: checkdecls: adopted … (no .complete marker; Lake certifies it)`;
- no `lake exe cache get` and no build beyond certification;
- `store: every entry is named by some worktree's manifest`, and the store
  reports oleans per package (mathlib 8757, checkdecls 1), so later focused
  builds link instead of decompressing.

`lake exe cache get` *succeeds* on this host at this pin, so the cache tool's
failure — and a live wipe — cannot be reproduced here; the regressions supply
that failure and run the repository's own script against a worktree-shaped
workspace and store.

## Acceptance, item by item

| Acceptance clause | Where |
| --- | --- |
| Focused recipe uses the pinned toolchain | `scripts/lean-toolchain-bin.sh`; `justfile:29,68,82`; `scripts/cache-get.sh:79-85` |
| Missing Elan fails with the actual missing dependency, no system Lean | `scripts/lean-toolchain-bin.sh:36-56`; the two recipe selectors |
| Missing `.complete` is not proof of invalidity | `scripts/cache-get.sh:613-619` |
| Adoption claims Lake's word only after a Lake check | `pkg_root_module` `:124`, `certify` `:204-217`, `adopt` `:250-260`, marker `:610`; `test_adoption_of_a_package_whose_root_is_not_its_name`, `test_adoption_refuses_an_uncertified_entry_without_a_namesake_root` |
| Old entries preserved until a verified replacement exists | `seed` (certify first, move aside, guarded restore); refill path without `rm -rf` |
| A failed install leaves the entry usable at its own path | the guarded restore branch; the three `seed` regressions |
| An unresolvable root fails the run instead of passing it | `certify_all` `:223-231`, `fill` `:262-270`, `seed` `:295-302`; `test_cold_preparation_fails_without_a_resolvable_root`, `test_unresolvable_root_never_adopts_or_marks` |
| Failed cache preparation leaves pre-existing entries intact | the two `test_failed_cache_preparation_…` selectors |
| Red regressions committed before each fix | `89a45492` (round 1), `f469aa9f` (round 2), `a56b6c69` (round 3) |
| Pins unchanged, no install, no purge, no destructive git, no rewrite | `git diff 4250e45..HEAD` touches `justfile`, `scripts/`, `tests/`, this directory only |
| Affected module through its real recipe, compiler proven | `logs/green-recipe-universes.log` (revised per round) |

Frontier Simplify (`measure.sh '^(docs|scripts|specs|build-timings|build-logs|\.github|site|Tools|tests)/' '^LeanCategories/'`)
was run at the red commit `89a45492`: machinery 1572224 LOC against product
279872 LOC, an inherited standing ratio; this unit adds one 54-line resolver and
one test module and removes a destructive branch.

## Workflow state

`9b6676fb` (owner-sdd, work unit `lean-categories-245-focused-build-recipes`):
`intake` → `bug`; `defect-first/reproduce` → `red_committed`;
`defect-first/plan-repair` → `planned`; `delivery-loop/0/execute` → `executed`;
`delivery-loop/0/converge` → `converged`;
`delivery-loop/0/audit-if-converged/audit-contribution` → blocked dependency
(no subagent mechanism in this session). The review of `d8c440ab` came back NOT
MET, so the run went round the delivery loop on those findings (red `f469aa9f`,
repair `ec55c235`, evidence `ab41fe90`); the review of `ab41fe90` came back NOT
MET on the aggregate no-op, so it went round again: red `a56b6c69`, repair
`87352b81`, evidence this commit. Fresh independent review of the new revision
is required and #245 stays open.

## Remaining defect and limits

- `gc` still evicts revisions no worktree's manifest names, marker or no marker
  (`lean-categories#149`'s disk rule). If T001's loss came from that rule rather
  than from the refill `rm -rf`, this repair does not prevent it; it removes the
  refill deletion and the marker-based invalidation, and says which is which.
- A package with no resolvable root module now fails cache preparation at
  `certify_all`, `fill` and `seed` rather than passing it. No package in the
  current manifest is in that state (`checkdecls` resolves to `Main`); a future
  one would need its lakefile root to be readable.
- The cache executable's failure at `Cache/Requests.lean:1008` is a Mathlib
  defect at the pin, not repaired here: dependency pins are out of scope, but
  the recipes now survive it without losing the store.
