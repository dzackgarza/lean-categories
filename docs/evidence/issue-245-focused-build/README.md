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
