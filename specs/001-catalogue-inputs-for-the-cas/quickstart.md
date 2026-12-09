# Validation guide

Prerequisites: the research image (constitution E5) and the pinned toolchain's bundled Beam
(`scripts/beam-env.sh` resolves `lean-beam` from the pinned toolchain and never falls back to an
ambient Lean); no other Lean process (`pgrep -a -x 'lean|lake'`). There is **no cache or
preparation prerequisite for an ordinary edit**: required inputs are prepared by their private
owner only when those inputs actually change. Before harness installation is accepted, its owner
inventories existing Lean/LSP skills and any older `lean-lsp-mcp` registration, migrates or disables
conflicting registrations and dependent instructions at their actual owners, and records evidence of
one supported default: the pinned upstream CLI. The current inventory and exact legacy owners are in
[plan.md](plan.md) D-52.1; refusal to add a new MCP server alone does not discharge that reconciliation.

## Ordinary edit loop (the agent's public route)

| Step | Command | Expected outcome |
| --- | --- | --- |
| Edit diagnostics | `just check-file <OneFile.lean>` | pinned Beam update+sync diagnostics for that one file, with the returned document version and readiness; 60 s entry-to-completion covering admission wait and producer time |
| Focused check | `just test-file <OneFile.lean>` | elaborates that file and its import closure only, under the same 60 s bound; rejects missing, non-`.lean`, directory, multiple and union selectors |
| Inspection, speculation, checkpoint, dependent refresh | client operations of the pinned upstream `lean-beam` against the **admitted workspace owner** | D-52.3's matrix, including a non-empty classified real-source `todo`; continuation is optional, and if used, unneeded handles are dropped with `lean-beam release` and reacquired after edit/update/sync/close/restart; a checkpoint is not batch authority and may retain warnings or invalid content |

The resident owner is started and stopped **only** by the repository's admitted lifecycle owner, so
its producer sits inside the shared admission slot; its identity and settled release are recorded.
Starting a raw `lean-beam serve`, `lean-beam-mcp`, or any replacement lifecycle is prohibited — it
would run Lean outside that slot and race an ordinary build.

After an explicit `workerExited` or `workerCrashed`, the client uses `sync` to reopen the affected
saved document with its exact workspace root and document URI/version; the failed speculation is not
replayed automatically. If no worker-failure reply arrives, the owning session stops and confirms
cleanup before another starts (`restartWorkspace`), which is not an ordinary stale update. Recovery
uses supported `error.data.recovery_plan`, `target_path` and `save_deps` data in sequence. A dead
worker is tooling failure, not mathematical failure, and never grounds timeout inflation or cache
destruction.

Effective batch-only `moreLeanArgs` and deferred compilation (`compiler.postponeCompile`, including
declaration-scoped settings) reject checkpointing with `saveUnsupportedSetup` before artifacts or
Lake traces change; `readiness.reason: "deferredCompilation"` identifies the latter where applicable.
Stop and confirm cleanup, then use ordinary independently built verification whenever setup or
server-sensitive elaboration could change the result. A stale or substituted eligible checkpoint
does not discharge this control; valid warm workspaces and checkpoints remain the default, not a
cold build for every probe.

`test-prepare TARGET` is the private preparation owner. It runs only when the actual required
inputs changed; it is never a step of the edit loop and is never hidden inside a focused selector.

## Task-level check

| Step | Command | Expected outcome |
| --- | --- | --- |
| Complete dependent check | `just loop <modules>` (T001) for each changed module and its test modules, **after** the edit loop | the test module's `#guard_msgs` and `example` checks hold; under 300 s |

## Checks at their owners' boundaries (not agent hot-loop steps)

| Boundary | Owner | Command | Expected outcome |
| --- | --- | --- | --- |
| Commit | pre-commit hook | `just test-commit` (private, staged index only) | bounded staged-index checks, not an aggregate build or unstaged working-tree content |
| Push | pre-push hook | `just test-push` (private, outgoing refs only) | shared hook input/base contract; malformed, invalid, unresolved or otherwise unusable inputs fail with diagnostics and non-zero status before any success; an empty valid outgoing change set is explicitly distinct from invalid input |
| CI / delivery | CI | `just test-ci` (private; delegates to the shared Lean QC `just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . test-ci` and retains the repository `test-image-lock test`) / `just test` | exact candidate; production compiled early before expensive engine setup; shared-profile behavior plus all repository-specific mathematical audits; every relevant stdout/stderr, exit status and elapsed result preserved |
| Independent formal | delivery boundary | `lake env leanexport <Module> > export.ndjson && lake check --from-export export.ndjson --json` | `judgement: accepted` **and `sandboxed: true`**, with successful `check_axioms`/`kernel_reports` entries reporting only `propext`, `Classical.choice`, `Quot.sound`, and the exact source and toolchain identity of the checked tree retained with the artifact. An unsandboxed replay is supporting evidence only; a sandbox operational failure is not a Lean rejection |
| Registry state | delivery boundary | elaborate `Catalogue/Registry/SnapshotTests.lean` | the new rows are in the snapshot |
| Downstream consumer | `lean-cas-dsl-leaf-contracts` owner | `lake build CasContract` there, at its pinned revision with a path dependency on this repository | the changed interface reaches the contract consumer; this repository's gate never depends on it |

The acceptance scenarios of [spec.md](spec.md) are the assertions of the test modules named in
[plan.md](plan.md).

## Rich feedback (issue #248)

T088 extends T001. The ordinary one-owner development path is the pinned upstream Beam workflow —
explicit project root, real source updates, completed current-version diagnostics — followed by the
public focused check and, at its own boundary, independent Lake verification. A Beam checkpoint
captures the server-accepted environment and is not batch authority. The focused selectors run on
one real Lean file under the 60-second entry-to-completion budget, which is distinct from T001's
300-second complete dependent check. Cross-worktree and cross-repository admission use the
machine-wide shared QC slot. Reuse is keyed by the actual source, dependency, toolchain, platform and
effective-option tuple; the complete dependency tuple and external consumer identity are retained,
an affected rebuild is demonstrated on tuple change, unchanged compatible entries are reused, and
independent mutable traces are preserved. **Only the two focused selectors are public.** Setup,
profile, build, server lifecycle (including
the private lifecycle wrapper), broad lint, hooks, CI and changed-input preparation stay private at
the callers named above: this guide names them only as owners, never as an agent step, and the
ordinary route above is upstream Beam plus `check-file`/`test-file` alone.

The D01/E02 red witnesses and subsequent behavioural controls are retained under
`docs/evidence/issue-248-fast-rich-feedback/`. The durable record of the loop, its public/private
surface and the recorded evidence is [`docs/beam-feedback.md`](../../docs/beam-feedback.md); the
source-derived definition/proof repair and its dependent evidence are in
[`source-derived-repair.md`](../../docs/evidence/issue-248-fast-rich-feedback/source-derived-repair.md).
They do not replace the complete #248 acceptance or the independent review.
