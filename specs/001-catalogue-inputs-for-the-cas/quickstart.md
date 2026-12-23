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
| Inspection, speculation, checkpoint, dependent refresh | client operations of the pinned upstream `lean-beam` against the **admitted workspace owner** | D-52.3's matrix with a non-empty classified real-source `todo`, returned semantic traces and per-request timings (native fields where present, otherwise the probe's `wall_ms`), and one bounded alternative row: at least two sequential position-bound alternatives with distinct payloads at the same or distinct positions at one accepted version in one admitted owner, bound by invocation with one success and one semantic failure and stale `contentModified`/`documentVersionMismatch` with expected and accepted versions; no second server, backend or external build; doctor memory/disk/process observations before and after, and the caller interval within 600,000 ms; continuation is optional, with `lean-beam release` for unneeded handles and fresh roots after edit/update/sync/close/restart; checkpoints are not batch authority and may retain warnings or invalid content |

The resident owner is started and stopped **only** by the repository's admitted lifecycle owner, so
its producer sits inside the shared admission slot; its identity and settled release are recorded.
Starting a raw `lean-beam serve`, `lean-beam-mcp`, or any replacement lifecycle is prohibited — it
would run Lean outside that slot and race an ordinary build.

Worker/backend recovery for explicit `workerExited`/`workerCrashed` replies uses
`error.data.recovery.kind`: `sync` reopens the affected `uri` from
saved source and establishes current-version diagnostics; `newHelper` creates a fresh helper on the
next request but requires save-state inspection before a repeated save; `newBackend` creates a fresh
backend after confirmed exit but does not establish completion of the failed request; and
`restartWorkspace` means backend exit was unconfirmed, so the owning session stops with a recorded
release and confirmed cleanup before a new owner. A no-reply crash supplies no recovery kind: stop
the session and confirm cleanup without inventing one. Worker loss is tooling failure, not
mathematical failure, timeout inflation or cache destruction.

Only the stale-sync/direct-dependency sequence uses `error.data.recovery_plan`, with exact workspace
root, `target_path` and `save_deps`; supported saves/refreshes run in order through the owning
integration, stopping at the first failure and never guessing missing dependencies. An unresolved
close-save rejects `update`, `sync`, `refresh`, plain `close` and new saves with `documentClosing`.
Record that admission if observed and never manufacture or bypass it; supplied `saved`/
`operation_response` receipts and `error.data.original_data` are kept with their phase. No recovery
hint authorizes automatic replay, rollback or cleanup bypass.

Effective batch-only `moreLeanArgs` and deferred compilation (`compiler.postponeCompile`, including
declaration-scoped settings) reject checkpointing with `saveUnsupportedSetup` before artifacts or
Lake traces change; `readiness.reason: "deferredCompilation"` identifies the latter where applicable.
Stop and confirm cleanup, then use ordinary independently built verification whenever setup or
server-sensitive elaboration could change the result. Checkpoint saves also compare Lake traces of
every workspace module in the **loaded import closure**, not only direct imports. Changed traces
refuse with `saveImportsChanged` and `error.data.changed_imports`; unresolved or unrecorded traces
refuse with `error.data.unresolved_imports` where known. Either array may be empty. Prior artifacts,
traces and `error.data.sync` are preserved and a rejected `close-save` document stays open. Refresh
the refused target and retry save; Shake does not substitute for this checkpoint control, and an
external build never races a live owner. A stale or substituted eligible checkpoint does not count;
valid warm workspaces and checkpoints remain the default, not a cold build for every probe.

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
| Native profiling | private owner, at a real expensive declaration | existing `profile` recipe | elaboration, instance-synthesis and unification observations with the actual cumulative table read as data, never a threshold or campaign |
| Independent formal | delivery boundary | `lake env leanexport <Module> > export.ndjson && lake check --from-export export.ndjson --json` | `judgement: accepted` **and `sandboxed: true`**, with successful `check_axioms`/`kernel_reports` entries reporting only permitted axioms as a **subset** (proper subsets, or no such axioms, including `propext`, `Classical.choice`, `Quot.sound`, are sound), and the exact source and toolchain identity of the checked tree retained with the artifact. An unsandboxed replay is supporting evidence only; a sandbox operational failure is not a Lean rejection; `lake comparator` remains conditional on a real trusted challenge statement at its owner and is never manufactured |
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

## Source and reuse search before authorship (M8, LC-09)

Before elaborating an intended signature, run the repository's existing reuse gate
([reuse-gate.md](../../docs/agents/reuse-gate.md), constitution M8/LC-09, record fields in
`specs/002-foundational-corpus-sweeps/plan.md:125-147`): pinned Mathlib and canonical declarations,
then the live formalization-corpus API through `scripts/formalization_corpus.py`, then applicable
Loogle/LeanSearch/other source discovery. Open each plausible candidate at its exact
repository/commit/path and compare hypotheses, instances, imports and generality; check its signature
in the actual environment through the loop's own `hover`/`run-at` rows. Keep the date, object, surface,
exact query, candidates and the reason each fails, the reuse decision and realised full intended generality at
its owner/category in the place M8 assigns — for this feature in
[`source-derived-repair.md`](../../docs/evidence/issue-248-fast-rich-feedback/source-derived-repair.md)
§"Source and reuse record", completed under T357. A hit is a candidate, never mathematical authority;
an unreachable surface is a boundary, not a negative; and accepted search evidence is reused only where
surface, query and pinned inputs are identical, so a pin change re-confirms declarations and re-issues
live searches instead of quoting earlier counts.
