# lean-categories#245 — pinned Lean and build-store preservation in focused builds

The issue body is the controlling contract. This file is the durable record: the
starting revision, the two reproduced defects, their root cause, the repair, the
red/green evidence with exact selectors and logs, and what remains open.

## Request and starting revision

| Item | Value |
| --- | --- |
| Work unit | `lean-categories-245-focused-build-recipes` |
| Owning issue | lean-categories#245 (raised by feature 005 T001) |
| Starting revision | `4250e45fe95b5afa0e1c99e642d80548aaf1b732` (`git ls-remote omm main`) |
| Worktree | `.scratch/wt245-focused-build`, branch `wt245-focused-build` |
| Toolchain / Mathlib | `leanprover/lean4:v4.37.0-rc1` / `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (unchanged) |
| Spec Kit run | `speckit-flow start lean-categories-245-focused-build-recipes` → owner-sdd run `9b6676fb` |
| Pre-existing work | none in the worktree at creation; the shared checkout's dirty tree and the `docs/evidence/feature-005-t001/` files were not touched |

Scope: the focused-build entry points and their tests — `justfile`,
`scripts/cache-get.sh`, a new `scripts/lean-toolchain-bin.sh`, and
`tests/focused_build/`. No Lean module, no manifest, no toolchain file changed.

## The two defects, as observed at `4250e45`

Feature 005 T001 recorded both (`docs/evidence/feature-005-t001/README.md`,
environment defects 1 and 3).

1. **Wrong compiler.** `$HOME/.elan/bin` does not exist on this host.
   `justfile:29,67,80` prepend `$ELAN_HOME/bin` to `PATH`, so the prepend
   supplies nothing and `lake` resolves to `/opt/lean/bin/lake` (Lean 4.33.1)
   while `lean-toolchain` pins `leanprover/lean4:v4.37.0-rc1`. The focused build
   then fails inside the dependencies on that compiler's own objects and never
   reaches the target module.
2. **Destroyed store entries.** `scripts/cache-get.sh` keyed validity on the
   `.complete` marker (`:500`): an entry without it was treated as cold
   (`:508-509`), and the refill path deleted the entry outright (`:546`,
   `rm -rf "$(entry …)"`) before any replacement existed, with `seed` (`:243`)
   also removing the old entry before installing the new one. When Mathlib's
   cache executable failed at the pin (`Cache/Requests.lean:1008`), the run
   aborted after the deletion, so the store lost entries it could still have
   handed out.

## Root cause

Both are the same class: a recipe decides a *dependency* is absent and
substitutes or destroys its neighbours instead of failing on the dependency.

- Toolchain: nothing in the recipe ever reads `lean-toolchain`. `PATH` order is
  the whole selection mechanism, so any ambient Lean wins when the expected
  Elan shim directory is missing.
- Store: the marker is taken as proof of validity, the absence of proof as
  proof of invalidatation, and deletion precedes verification — the refill and
  seed paths write the replacement *after* removing what it replaces.

## Repair plan

1. `scripts/lean-toolchain-bin.sh` resolves the toolchain `lean-toolchain`
   pins: `$ELAN_HOME/toolchains/<pin with `/`→`--`, `:`→`---`>/bin`. If that
   directory is absent it exits non-zero naming the missing installation and
   the command that installs it; it never falls back to a system Lean.
2. `justfile` `loop`, `test-file` and `test` put that directory on `PATH`
   instead of `$ELAN_HOME/bin`. `scripts/cache-get.sh` resolves it too, because
   `just cache` and `just build` call it directly.
3. `scripts/cache-get.sh`: an entry that exists without `.complete` is a
   *candidate*, verified with Lake (`lake build --no-build`) and adopted when it
   certifies (the marker is then written); when it does not certify it is left
   in place and a replacement is filled. No path deletes an entry before a
   verified replacement exists: the refill loop no longer removes the entry, and
   `seed` moves the old entry aside and restores it if the install fails.

Retention unchanged: `gc` still drops entries no worktree's manifest names
(`lean-categories#149`'s disk rule). That is eviction of abandoned revisions,
not invalidation of a revision a worktree resolves, and #245 does not ask for a
different disk policy.

## Red evidence (before the repair)

`logs/red-regressions.log`, `python3 -m pytest tests/focused_build -q`, exit 1,
4 failed / 1 passed, 1.54 s (the second red run; the first, `logs/` of the
first attempt, poisoned the shared trees with 4.33.1 objects and was discarded
after the trees were relinked).

| Selector | Behaviour before the repair |
| --- | --- |
| `just test-file LeanCategories/CategoryTheory/OneCat/Universes.lean` with `HOME` lacking `.elan` (`logs/red-toolchain-recipe-manual.log`) | exit 1, 21.37 s; the trace shows `/opt/lean/bin/lean`; `Batteries/Lean/Meta/DiscrTree.lean:42`, `ProofWidgets/Data/Html/Elab.lean:6` and `Mathlib/Tactic/Linter/Header.lean:429` fail on the system compiler's missing objects |
| `test_focused_recipe_reports_the_missing_pinned_toolchain` | exit 1; failure names no missing installation, `/opt/lean` in the trace |
| `test_entry_without_a_marker_is_verified_and_adopted` | exit 1; `cache-get: … leaving its tree empty`, cache preparation attempted for a certifying entry, no `.complete` written |
| `test_failed_cache_preparation_preserves_a_marked_entry` | exit 1; entry went from two files to `{}` — deleted before the replacement existed |
| `test_failed_cache_preparation_preserves_an_unmarked_entry` | passed; guard, not a witness (the cold path leaves the entry on disk) |

`logs/repro-cache-get-pinned.log` records that `lake exe cache get` *succeeds*
on this host at the pin (`No files to download`, `Already decompressed 9160
file(s)`, 2.98 s), because the pinned Mathlib tree already carries its built
cache executable. The observed elaboration failure at `Cache/Requests.lean:1008`
therefore cannot be reproduced here; the regressions supply that failure
condition (one `lake exe cache get` exit and its message) and run the
repository's own script against a worktree-shaped workspace and store.

## Green evidence (after the repair)

Same test file, same selectors: `python3 -m pytest tests/focused_build -q`,
exit 0, 5 passed in 0.52 s (`logs/green-regressions.log`).

| Selector | Behaviour after the repair |
| --- | --- |
| `just test-file …/OneCat/Universes.lean` with `HOME` lacking `.elan` | exit 1 in under a second, naming `$HOME/.elan/toolchains/leanprover--lean4---v4.37.0-rc1/bin` and `elan toolchain install leanprover/lean4:v4.37.0-rc1`; nothing from `/opt/lean` runs |
| `test_toolchain_script_resolves_the_pin` | `scripts/lean-toolchain-bin.sh` prints the toolchain's `bin`, and its `lean --version` reports `4.37.0-rc1` |
| `test_entry_without_a_marker_is_verified_and_adopted` | exit 0; entry relinked and certified, `.complete` written, no cache preparation attempted, entry's files unchanged |
| `test_failed_cache_preparation_preserves_a_marked_entry` | exit non-zero with the cache failure exercised, entry byte-identical, and a later run over the same store adopts it and exits 0 |
| `test_failed_cache_preparation_preserves_an_unmarked_entry` | exit non-zero, entry byte-identical |

The focused module through its real recipe, pinned toolchain installed:

| Command | Result | Elapsed |
| --- | --- | --- |
| `just test-file LeanCategories/CategoryTheory/OneCat/Universes.lean` | exit 0, `Build completed successfully (1348 jobs)` (`logs/green-recipe-universes.log`) | 0.47 s |

The recipe keeps its `timeout 60s` bound (`LEAN_TEST_TIMEOUT`); the wrapper
process bound in the regression is 600 s so that the *unfixed* recipe fails on
its own behaviour rather than on the harness.

## Real-environment rehearsal

The shared store was empty after T001 (48 KB of lock directories). It was
reseeded by hardlink from this worktree's pinned trees **without** any
`.complete` marker — the state T001 found — and then `just cache` was run:

- all eleven packages adopted: `cache-get: mathlib: adopted … (no .complete
  marker; Lake certifies it)`, likewise BrauerGroup, plausible,
  LeanSearchClient, importGraph, proofwidgets, aesop, Qq, batteries, checkdecls,
  Cli (`logs/real-cache-adoption.log`);
- exit 0 in 16.29 s, no `lake exe cache get` and no `lake build` beyond
  certification, `store: every entry is named by some worktree's manifest`;
- the store now carries `.complete` for every entry and reports oleans per
  package (mathlib 8757), so later focused builds link instead of decompressing.

`lake exe cache get` *succeeds* on this host at this pin, so the destructive
path could not be rehearsed live: the failure it needs (`Cache/Requests.lean:1008`)
is not reproducible while the pinned Mathlib tree carries a built cache
executable. The destructive path is witnessed by the fixture instead, and that
is the honest split: real script, real store layout, supplied cache-tool
failure.

## Acceptance, item by item

| Acceptance clause | Where |
| --- | --- |
| Focused recipe uses the pinned toolchain | `scripts/lean-toolchain-bin.sh`; `justfile:28-30,67-69,81-83`; `scripts/cache-get.sh:79-85` |
| Missing Elan fails with the actual missing dependency, no system Lean | `scripts/lean-toolchain-bin.sh:36-56`; red/green recipe selectors above |
| Missing `.complete` is not proof of invalidity | `scripts/cache-get.sh:553-561` (adopt) |
| Old entries preserved until a verified replacement exists | `scripts/cache-get.sh:266-289` (`seed` moves aside, restores on failure); `:595-604` (no `rm -rf` in the refill) |
| Failed cache preparation leaves pre-existing entries intact | `test_failed_cache_preparation_preserves_a_marked_entry`, `…_an_unmarked_entry` |
| Focused red regressions committed before the fix | `89a45492` (rebased onto `fde01271` before delivery; it was `d74b2b55` on `4250e45`) |
| Smallest repair, unchanged tests green | `47171484`; the only test edit is the snapshot assertion that forbade the marker adoption writes, and red was re-run with it |
| Pins unchanged, no install, no purge, no destructive git, no rewrite | `git diff 4250e45..HEAD` touches `justfile`, `scripts/`, `tests/`, this directory only |
| Affected module through its real recipe | `just test-file …/OneCat/Universes.lean`, exit 0, 0.47 s |

Frontier Simplify (`measure.sh '^(docs|scripts|specs|build-timings|build-logs|\.github|site|Tools|tests)/' '^LeanCategories/'`)
was run at the red commit `89a45492`: machinery 1572224 LOC against product 279872 LOC, an
inherited standing ratio; this unit adds one 54-line resolver and one test
module, and deletes a destructive branch, so it moves the ratio toward the
product.

## Workflow state

`9b6676fb` (owner-sdd, work unit `lean-categories-245-focused-build-recipes`):
`intake` → route `bug`; `defect-first/reproduce` → `red_committed`;
`defect-first/plan-repair` → `planned`; `delivery-loop/0/execute` → `executed`.
The `audit-contribution` stage requires a fresh, independent, non-author
subagent, which this session cannot spawn; the review is obtained by the
orchestrator and the run stops there rather than self-approving.

## Remaining defect and limits

- `gc`'s eviction is unchanged: an entry whose revision **no** worktree's
  manifest names is still dropped, marker or no marker, because that is
  `lean-categories#149`'s disk bound and this issue asks for preservation of
  entries the workspace resolves. If the T001 store loss was caused by that
  rule rather than by the refill `rm -rf`, this repair does not prevent the
  former; it removes the latter and the marker-based invalidation, and names
  the difference rather than claiming a broader fix.
- The cache executable's failure at `Cache/Requests.lean:1008` is a Mathlib
  defect at the pin, unfixed here (dependency pins are out of scope). The
  recipes now survive it without losing the store.
- `lake exe cache get` succeeding here means the real store is now populated
  and marked; a later `just update` to a new Mathlib head will seed a second
  entry and gc the old head exactly as before.
