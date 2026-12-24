# Repairs from the independent contribution audit (`smxahdrwz`, Kimi K3.1 Pro)

The reviewer returned `tasks_appended` on frozen `49824b76` with five blocking findings. Each is
corrected at its owner here; the run then re-converges and is re-reviewed.

## M1-01 — false source identities in the historical acceptance record

`acceptance-22b20c24.md` named three object ids that are not objects in this repository. They are
replaced with the ids `git rev-parse 22b20c24:<path>` actually returns:

| file | corrected blob |
| --- | --- |
| `…/Foundation/Cardinality.lean` | `a8dbbcf493016db83eae6eaa796ab9b137e48488` |
| `…/Foundation/FiniteSubsetLiterals.lean` | `1cc19247fc6d9550a3eed2e3d6149eeefc60c18b` |
| `…/FiniteSubsetLiteralTests.lean` | `4fa584197c5b68f482f149733af441b437f284a9` |

The export identity record now names the producing revision and source blob, so the 2.6 GB export
input is established even though the export itself is not committed. A correction note is at the
top of the document. The final source is `423d9abb…` at `c9cf1384` and is not relabelled as the
`22b20c24` blob.

## M1-02 — forbidden paired/statistical timing remained active

- `tasks.md` Phase-51 umbrella now requires "single bounded edit-to-result observations of the
  demonstrated edits (no paired timing experiment, statistical report or latency target)".
- `docs/beam-feedback.md` replaces the median/p95 rows with single delivery-pin observations
  (focused run 1.31 s, Beam check 3.81 s, one-module rebuild 0.967 s); the rc1 per-version,
  checkpoint and refresh values remain as single values.
- `acceptance-22b20c24.md` removes the n/min/median/p95 table and the `#paired-measurements` link;
  the raw sample file stays as a clearly historical record, not acceptance evidence. Its
  acceptance map now names single bounded observations.
- `PR_BODY.md` uses the delivery-pin single-observation table only.

## M1-03 — missing dependent consumer

Added `consumer-workspace/` (now `archives/docs/evidence/issue-248-fast-rich-feedback/consumer-workspace/`): a separate Lake package whose `lakefile.toml` declares a `path`
dependency on this repository, its own `lean-toolchain` at `v4.37.0-rc2`, the same package store,
and `Consumer.lean` with the changed declarations, one positive and two separating examples. Run
from that directory, `lake env lean Consumer.lean` exits 0 (4.1 s first run, 1.09 s warm) and prints both signatures
(`consumer-workspace/consumer-workspace-run.log`, `lake-manifest.json`). It is not imported by this
package and not an input to `just test-ci`. The actual dependent contract consumer,
`dzackgarza/lean-cas-dsl-leaf-contracts` at `1c598685`, also builds `CasContract` against this
worktree through a path dependency on the same pin and store: 5,879 jobs, exit 0; its
`InterfaceTests.lean` imports the changed module and checks the registered cardinality functor
(`downstream-contract-consumer.md`).

## M1-04 — `reference-graph` ran full-library Lean outside admission

The private recipe now captures its entry instant, releases a resident Beam owner, and runs
`lake env lean scripts/reference_graph.lean` through `scripts/lean-admission.sh` and
`scripts/build-timing.sh` under a 300 s ordinary budget. It was not executed here because it
rewrites a tracked artifact; the recipe parses and the admission path is the same exercised one.

## M1-05 — any heavy-gate marker counted as the Lean slot

`scripts/lean-admission.sh` now reads the shared slot files and inherits only when the exported
`AI_REVIEW_CI_HEAVY_GATE_HELD` pid is recorded in the Lean slot itself. A parent in slot-2 while
slot-1 is held by another producer now acquires the Lean slot and waits (or expires); an
unidentifiable marker is refused. Witness with two real slot holders:

- parent in slot-2, slot-1 held: `admission_timed_out`, `producer_was_not_started=true`, exit 124;
- parent in slot-1: `inherited_heavy_gate_pid=…`, `wait_ms=0`, exit 0;
- unknown marker: exit 2.

Full transcript appended to `native-recovery-focused-controls.log`.

## Additional reports from the same review (`m2`, `m3`)

Both returned `tasks_appended`; their findings are also corrected here.

### Candidate isolation (`test-commit`, `test-push`)

- `test-commit` now refuses a selected staged Lean file whose worktree blob differs, and refuses any
  unstaged or untracked Lean file while a staged candidate is being checked.
- `test-push` refuses any tracked Lean change or untracked Lean file before selecting the outgoing
  range. The actual `ai-review-ci/repo-hooks/pre-push` caller was run on the final candidate and
  exits 0 after elaborating the consumer file: `ai-review-ci-pre-push.log`.
- A Lean file outside `LeanCategories/` is elaborated standalone (`lake env lean`) instead of being
  treated as an unrooted library module; this is what the consumer package needs.

### Stale marker and nested producers

The marker alone is no longer trusted. On acquiring the lock the producer writes an owner token and
exports it; a nested call passes only when the token matches that record and the lock is still held.
`build-timing.sh` and `cache-get.sh` call `--verify-group` instead of testing whether the variable is
nonempty. A stale marker with a free lock or with an unrelated holder is refused (witness in
`native-recovery-focused-controls.log`).

### Heavy-gate budget

The inherited-group path computes the remaining entry-to-exit time and exits 124 when it has already
expired; a live group gets only the remaining budget (`remaining_ms=1940` for a 2 s budget).

### Hooks and the existing privacy guard

The issue names `just-privacy.py`; it is not in the research image, but it is in `dzackgarza/ai` at
commit `26275f9a…`. It was run with the `just 1.58.0` it requires: it denies `just test`, `just
build`, `just _lean-axiom-audit` and `bash -c "just test"`, and allows `just test-file` and
`just check-file` (`just-privacy.log`). The actual `ai-review-ci` pre-push hook was run and exits 0
(`ai-review-ci-pre-push.log`). The pre-commit hook additionally needs the ai-review-ci Python venv,
which this image does not carry; that shared check is exercised through the hook recipe path it
calls.

### Native diagnostics and documentation

- `lake lint --code-quality` ran on the changed module, exit 0 in 2.33 s, with machine-readable
  records (`native-lint-code-quality.log`, `native-native-checks.md`). `lake comparator` is recorded
  as inapplicable at this pin: it needs a challenge/solution pair and a clean second build, which
  issue #248 forbids duplicating; statement preservation is covered by byte-identical statements,
  the retained `lake check --from-export` and the axiom audit.
- `just check` references are now `just check-file`, the section source names the pinned rc2
  toolchain, the duplicate feedback success criterion is SC-014, and the quickstart no longer calls
  preparation public.

### Structured budget refusal and candidate-scope regressions

- The ordinary-budget refusal now exits 3 (policy refusal), distinct from 2 (usage) and 124
  (expiry). `test_ordinary_budget_cap` asserts that status and that the producer did not run,
  instead of matching error prose.
- Candidate-scope red/green witnesses with a temporary index (`native-candidate-scope.log`):
  a staged Lean blob that differs from the worktree is refused; an unselected dirty imported
  dependency is refused; and a staged candidate identical to the worktree compiles and exits 0.

## Second re-review (`smxai4nrh`)

### D2-01 — empty pre-push stdin was a vacuous green

`test-push` now rejects an empty ref stream before running the shared checks or claiming a
zero-file success: `test-push: no ref lines on stdin; refusing to guess the outgoing candidate`,
exit 2. The actual `ai-review-ci` pre-push hook was rerun with full output:
- valid new-branch refs: exit 0, outgoing range c87b8134..HEAD, consumer `Consumer.lean` elaborated
  standalone (`ai-review-ci-pre-push.log`);
- empty stdin: hook exits 1 with the same refusal.
`just test-push </dev/null` independently exits 2.

### D3-01 — actual downstream contract consumer

The public `dzackgarza/lean-cas-dsl-leaf-contracts` repository at revision `1c598685` is the actual
dependent contract consumer. It builds `CasContract` against this worktree through a Lake path
dependency on the same rc2 toolchain and package store: `Build completed successfully (5879 jobs)`,
exit 0; `CasContract/InterfaceTests.lean` imports the changed `Foundation.Cardinality` module and
checks the registered `setsCardinality` functor and object families. The exact revision, override,
command and log are in `downstream-contract-consumer.md`; the checkout is scratch, not vendored, and
not an input to `just test-ci`. The local consumer package remains as the explicit
positive/separating use.

### M2-03/M2-04 — current-pin Beam and native checks

The rc2 Beam sequence on real source (`native-beam-ops-rc2.log`) now covers goals, successful and
failing speculation, handle continuation with `run-with`, checkpoint artifacts, dependent refresh
and a `contentModified` stale control. `just profile` (0.98 s), `lake query --json`,
`lake lint --code-quality` and `just imports` (`lake shake --explain`, exit 1 with suggestions, not
a failure) are recorded at rc2 in `native-native-checks.log`/`native-lint-code-quality.log`; the
export/kernel replay at rc2 is recorded with them.

The stale-owner finding has four negative/positive regressions in
`tests/test_lean_admission.py`: a stale token with a free lock and with an unrelated holder are
refused, `--verify-group` rejects a free heavy slot, and it accepts a real admitted group (7 tests
pass).

## Third re-review (`smxajcg99`)

### D1-01 — nested block comments bypassed the zero-case selectors

`scripts/lean-source-has-content.py` is now a depth-aware scanner: it tracks nested `/- … -/`
comments and leaves comment markers inside string literals as content. `tests/test_selector_content.py`
covers line comments, plain and nested block comments, comment markers in strings and a real
declaration; `just test` runs it. `just test-file` and `just check-file` both reject a nested
comment-only file and accept an ordinary module (witness in the repair record).

### D1-02 — the commit path treated non-package Lean as a library module

`test-commit` now splits package files (`lake build +module`) from files outside `LeanCategories`
(`lake env lean`), as `test-push` already did, while keeping staged-index/worktree identity and the
dirty/untracked refusals. The actual `ai-review-ci` pre-commit hook was run with a temporary index
staging the consumer file: exit 0, standalone elaboration in 1.66 s. The consumer evidence file's
comments were removed because the shared comment policy correctly rejected them.

### D2-01/D2-02 and the final documentation sweep

- A failing producer now records its status: `lean-admission.sh` disables `set -e` around the
  producer, so a `exit 7` child returns 7 and the durable log contains `status=7`
  (`test_producer_failure_is_recorded`, 8 admission tests pass).
- The rc2 `save` envelope is retained complete at `runs/rc2-save-checkpoint.json` (2.4 KB, parses,
  version 1, `save_ready: true`, olean/ilean/ir/c/olean_server/trace); the text log points at it.
- `tasks.md` T342 names `check-file`, and the convergence record now cites the recovered privacy
  guard and the actual hook runs instead of the earlier "not invoked" limit.

### Fourth re-review: the kernel-replay JSON contained trailing prose

`runs/rc2-lake-check-from-export-unsandboxed.json` had the admission and `real/user/sys` lines
appended after the JSON object, so the shared JSON syntax check rejected it and `test-push` failed.
The file now contains only the parsed object (636 bytes); `python3 -m json.tool` accepts it and the
real `test-push` on a valid ref stream exits 0.

### Fourth re-review: resident startup, target query and JSON purity

- Resident Beam startup now acquires the same lock with an explicit wait budget
  (`BEAM_SERVE_WAIT`, default 60 s), writes entry/acquisition diagnostics to a durable
  `*.serve.admission.log`, and records an owner pid/token before exec'ing the server with the
  inherited descriptor. A contended start with a 1 s budget exits 124 with
  `producer_was_not_started=true`; a positive start is `running`, records the owner, and `stop`
  returns `absent` (`native-serve-admission.log`).
- The current-pin target query is retained as `runs/rc2-query-olean.json`: `lake query
  +LeanCategories…Cardinality:olean --json` exits 0 in 0.88 s and outputs the exact olean path as
  valid JSON; warnings are separate in `rc2-query-olean.stderr.log`.
- The kernel-replay `.json` now contains only the parsed object (the admission/timing prose remains
  in the `.log`), so the shared JSON syntax check passes and the real `test-push` exits 0.

### Final review: raw MCP registration would bypass admission

The upstream `lean-beam-mcp` creates its own broker runtime and does not attach to the CLI daemon,
so registering the raw binary would let an MCP client run Lean outside the shared slot. The
supported path here is the CLI; `scripts/setup-beam.sh` now prints the reason and refuses
`--install-mcp` (`setup-beam-mcp-refusal.log`), and the spec/plan/tasks/beam-feedback documents say
so explicitly. The MCP refusal is a lifecycle decision, not a reduction of the CLI requirements.

### MCP-DOC-01: setup-beam header/help reconciled with the refusal

The script header and `--help` text now state that raw MCP is not registered because it would
bypass the shared admission slot and that `--install-mcp` exits 2. `scripts/setup-beam.sh --help`
reproduces the new text; no behavior changed.
