# Delivery blocker: the Actions token cannot open the pull request

> Task IDs in this historical record predate the integration of main's own #248 umbrella task.
> `T094` below is now `T348`; `T091`/`T092` are now `T345`/`T346`.

The branch `itree/248` is pushed and every change is committed. The remaining delivery step is
opening the pull request with `Closes #248`, and this environment cannot do it.

## Observed

On `runnervm5g69j`, `2026-12-05`, the only credential is the Actions installation token
(`github-actions[bot]`, `ghs_…`, also installed as the git `extraheader`):

```
$ gh pr create --base main --head itree/248 --body-file .tmp/pr-body.md
pull request create failed: GraphQL: GitHub Actions is not permitted to create or approve pull requests (createPullRequest)

$ gh api -X POST repos/dzackgarza/lean-categories/pulls ...
HTTP 403: {"message":"GitHub Actions is not permitted to create or approve pull requests.", ...}

$ gh api -X PUT repos/dzackgarza/lean-categories/actions/permissions/workflow \
    -F can_approve_pull_request_reviews=true
HTTP 403: {"message":"Resource not accessible by integration", ...}
```

`gh pr list --head itree/248` returns nothing, and
`GET /repos/.../pulls?state=all&head=dzackgarza:itree/248` is empty, so this is not an existing
pull request that merely failed to load.

## Cause

`dzackgarza/ai-review-ci` documents the prerequisite (README, "Opening a pull request"): the
caller repository must allow GitHub Actions to create pull requests
(Settings → Actions → General, or the `PUT …/actions/permissions/workflow` call above). That
setting is disabled here, and the installation token does not carry admin permission to change
it. The worker workflow already requests `pull-requests: write`; the repository policy overrides
it.

## Exact recovery (admin, once)

```bash
gh api -X PUT repos/dzackgarza/lean-categories/actions/permissions/workflow \
  -F can_approve_pull_request_reviews=true
gh pr create --base main --head itree/248 \
  --title "Fast, rich Lean Beam/Lake feedback for formalization (#248)" \
  --body-file docs/evidence/issue-248-fast-rich-feedback/PR_BODY.md
```

The ready body is retained at [`PR_BODY.md`](PR_BODY.md); it contains `Closes #248`. No code,
evidence or history change is required to complete delivery. The worker's prior retries stop with
`complete-without-pr` for exactly this reason.

This is a delivery/tooling blocker, not a mathematical or acceptance result. It does not change
the verified state of the branch and is recorded here so it is not mistaken for unfinished work.

## State at the final retry

- The pushed branch head is `2c78f63878b9ef4238972182ab6ca93ab34ec771`; the commits after it
  add only verification records (this note, [`verification-2c78f638.md`](verification-2c78f638.md)
  and the raw `build-timings/` output), so the Lean tree is unchanged. The working tree is
  clean, and no open or closed pull request exists for the head.
- `just test` is green end to end on this tree: default-target and `LeanCategories.All` builds,
  no-sorry, vacuity, mathlib-lint, unused-variable and axiom stages all `exit status 0`; only
  `propext`, `Classical.choice`, `Quot.sound`, zero `SorryAx`
  ([`verification-2c78f638.md`](verification-2c78f638.md),
  [`admission-budget-units.md`](admission-budget-units.md), `build-timings/`).
- The focused selectors are green at the same head: three `just test-file` runs (1.4–1.5 s each
  under the 60 s budget) and one `just check-file` from a pinned Beam session (version 1, zero
  diagnostics, 4.3 s).
- The same three 403s reproduce unchanged (`pr create`, `POST /pulls`, `PUT
  /actions/permissions/workflow`). `GET /actions/permissions/workflow` is also `403`, so the
  token cannot even read the setting.

## Re-confirmation at `437adeb4`

A later worker session on the same host repeated the delivery attempt and the focused checks at
the current branch head `437adeb405b2fed76a49c6df1ea99f1b941e0d1e`; the commits after
`2c78f638` add verification records only.

- `gh pr create --base main --head itree/248 --body-file
  docs/evidence/issue-248-fast-rich-feedback/PR_BODY.md` still stops with `GraphQL: GitHub
  Actions is not permitted to create or approve pull requests (createPullRequest)`.
  `gh pr list --head itree/248 --state all` is `[]`; `GET
  /repos/dzackgarza/lean-categories/actions/permissions/workflow` is still `403 Resource not
  accessible by integration`. `gh api repos/dzackgarza/lean-categories` reports
  `permissions.admin=false`.
- `LEAN_TEST_TIMEOUT=600s just test-file` on `Foundation/Cardinality.lean`,
  `Foundation/FiniteSubsetLiterals.lean` and `FiniteSubsetLiteralTests.lean` exited 0 with
  `elapsed_ms=33000`, `41040`, `4350` and `Build completed successfully` at 5,854, 6,650 and
  6,652 jobs respectively.
- `just check-file LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` returned
  Beam document `version: 1`, `save_ready: true`, all diagnostic counts zero and
  `beam check: exit=0 elapsed_ms=5867`.

This confirms the blocked delivery step is the repository setting, not a change to the branch,
the toolchain, or the focused loop.

## Integration of `main` and verification at `82d91540`

`origin/main` had advanced to `7cb2ce37` while this branch was at `6c0db0f4`. That change removed
constitution article E9 (Construction cost) and its rows from the four feature plans, and reduced
the plan-template references to `E1-E8`. The merge was performed rather than left as a conflict
for whoever opens the pull request:

- `git merge --no-ff origin/main` produced one conflict, the `E1-E9` row in
  `specs/001-catalogue-inputs-for-the-cas/plan.md`. It was resolved to main's `E1-E8`, keeping this
  feature's `E10` row and its #248 notes. The branch had no other `E9` reference, so the owner's
  removal is now consistent across the constitution and all four plans.
- The same resolution corrected a pre-existing false reference: the plan attributed "durable
  handoff of decisions and evidence" to article M12, whose actual subject is "Defect records and
  workarounds", and paraphrased M13 as "Non-authoritative computational tools" rather than
  "Evidence model". The rows now name the real articles and state the corresponding check; the
  Beam diagnostics remain explicitly non-authoritative.
- `scripts/lean-admission.sh` auto-merged: main removed comments only, and this branch's nested
  producer-group logic is intact. `bash -n` passes on every changed shell script.

Fresh evidence at the merged head `82d915407ed6`:

- `LEAN_TEST_TIMEOUT=600s just test-file` on `Foundation/Cardinality.lean`,
  `Foundation/FiniteSubsetLiterals.lean` and `FiniteSubsetLiteralTests.lean`: exit 0, `Build
  completed successfully` at 5,854, 6,650 and 6,652 jobs, `elapsed_ms=1960`, `2040`, `2050`.
- `just check-file LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean`: Beam document
  `version: 1`, `save_ready: true`, all diagnostic counts zero, `beam check: exit=0
  elapsed_ms=5557`.

The pull-request block below is unchanged by the merge: `gh pr create` still stops with the same
policy error, so `T094` remains open pending the administrator setting.

## Reopened delivery at `1c58fc96`

PR #249 was later opened by the `app/open-math-os` GitHub App (not the Actions token) and merged at
`2026-12-05T16:46:39Z` as `6953a384`, closing #248. The issue was then reopened because the merge
carried no inlined current-revision domain acceptance. Commits were added on `itree/248` on top
of the merged head: `b1b27d30` (the
[domain/delivery acceptance record](domain-acceptance-ea32dc76.md) and the reader report),
`551f9ef0` (the gate timing records captured by the worker handoff), `77c4d26b` (this reopened
delivery record and the ready PR body) and `1c58fc96` (removing the handoff's uncited timing
files again). None changes Lean source, workflows, recipes or instructions: `git diff
ea32dc76..HEAD` touches only evidence and `build-timings/`.

The worker handoff had committed 30 uncited timing files (19.7 MB, including the 8.4 MB gate log
that `domain-acceptance-ea32dc76.md` explicitly says stays untracked). They are removed again in a
delivery commit so the PR diff carries only the cited summary and the raw Beam envelopes; the
handoff's add-then-delete leaves no net change against `origin/main`.

A new open PR from `itree/248` is still the only unmet delivery step, and the Actions token still
cannot create it:

```
$ git rev-parse HEAD
1c58fc967ddb9c2ba6bc97c6c711eb45b69ffa95          # head at capture; later commits touch only this record

$ gh pr list --head itree/248 --state open --json url
[]

$ gh pr list --head itree/248 --state all --json number,state,url
[{"number":249,"state":"MERGED",...}]              # a merged PR cannot be reopened

$ gh pr create --base main --head itree/248 --body-file docs/evidence/issue-248-fast-rich-feedback/PR_BODY_REOPENED.md
pull request create failed: GraphQL: GitHub Actions is not permitted to create or approve pull requests (createPullRequest)

$ POST https://api.github.com/repos/dzackgarza/lean-categories/pulls   # also with draft=true
HTTP 403 {"message":"GitHub Actions is not permitted to create or approve pull requests."}

$ GraphQL createPullRequest (with repositoryId)
UNPROCESSABLE: GitHub Actions is not permitted to create or approve pull requests

$ gh api -X PUT repos/dzackgarza/lean-categories/actions/permissions/workflow \
    -F can_approve_pull_request_reviews=true
HTTP 403 {"message":"Resource not accessible by integration"}
```

`git merge-tree` reports no conflict against `origin/main`, and
`git diff --name-only ea32dc76..HEAD -- LeanCategories lean-toolchain lakefile.toml
lake-manifest.json justfile scripts specs .github README.md AGENTS.md` is empty, so every commit
since the merged head is evidence only.

The ready body for the reopened delivery is retained at
[`PR_BODY_REOPENED.md`](PR_BODY_REOPENED.md); it contains `Closes #248`. The exact recovery is the
same administrator setting as above, followed by either of:

```bash
gh pr create --base main --head itree/248 \
  --title "Domain and delivery acceptance for fast Beam/Lake feedback (#248)" \
  --body-file docs/evidence/issue-248-fast-rich-feedback/PR_BODY_REOPENED.md
# or, from the Open Math OS app that opened #249:
POST /repos/dzackgarza/lean-categories/pulls  {head: "itree/248", base: "main", body: <...>}
```

No branch, code, evidence or history change is required to complete delivery; only the PR object is
missing. This remains a delivery/tooling blocker, not a mathematical or acceptance result.

## Why another worker session cannot clear it

The worker's own workflow fixes the identity that hits the policy, so no change on `itree/248` can
alter the outcome:

- `.github/workflows/issue-worker.yml` calls the reusable workflow with `pull-requests: write`.
- `dzackgarza/ai-review-ci/.github/workflows/_opencode.yml` nevertheless sets
  `GH_TOKEN: ${{ github.token }}` for the `Run the OpenCode goal` step, i.e. the
  `github-actions[bot]` installation token that the repository setting rejects.
- The reusable workflow's only post-worker job (`handoff`) has `issues: write` and `actions: write`
  and runs `gh issue comment` plus `gh workflow run`; it has no pull-request step and no app token.

PR #249 was therefore opened by the external `app/open-math-os` identity, not by this workflow. A
new worker run retries the same token, reaches `complete-without-pr`, and comments the same
handoff; that repetition is the loop this record exists to stop. The recovery is an administrator
setting change, or an external app/human opening the PR with the retained body.

## Re-confirmation at `c169efe2` (post-`origin/main` merge, 2026-12-05)

`origin/main` had advanced to the `6953a384` merge of #249, so `itree/248` was merged with it at
`c169efe2`; the merge is clean and the branch is now strictly ahead of `origin/main`. The net
diff against `origin/main` is still evidence only (`git diff --name-only origin/main..HEAD` lists
only `docs/evidence/issue-248-fast-rich-feedback/` paths), so the Lean implementation on `main` is
unchanged.

The focused loop was exercised again in this session at `c169efe2` on this host:

```
$ just --list
Available recipes:
    check-file *FILES # Versioned Beam diagnostics for one repository-relative Lean source path.
    test-file *FILES  # Elaborate one small Lean file, rejecting missing, empty or multiple selectors.

$ just test-file LeanCategories/Catalogue/Id.lean
lean-admission: acquired_ms=354070 wait_ms=140 remaining_ms=59860
✔ [3/4] Built LeanCategories.Catalogue.Id (477ms)
Build completed successfully (4 jobs).
lean-admission: finished_ms=355480 elapsed_ms=1550 status=0

$ just check-file LeanCategories/Catalogue/Id.lean
{"ok": true, "result": {..., "version": 1, "readiness": {"blocking_error_count": 0, "save_ready": true, ...}}}
beam check: exit=0 elapsed_ms=3430

$ just test-file            -> "expected exactly one .lean source path" (exit 2)
$ just test-file no/such.lean -> "no such Lean file" (exit 2)
$ just test-file A.lean B.lean -> "expected exactly one .lean source path" (exit 2)
$ just test-file README.md  -> "expected one .lean source path" (exit 2)
```

Every PR-creation route was retried at this head and still fails with the same policy:

```
$ gh pr create --base main --head itree/248 --body-file .../PR_BODY_REOPENED.md
GraphQL: GitHub Actions is not permitted to create or approve pull requests (createPullRequest)

$ POST /repos/dzackgarza/lean-categories/pulls
HTTP 403 {"message":"GitHub Actions is not permitted to create or approve pull requests.", ...}

$ PUT /repos/dzackgarza/lean-categories/actions/permissions/workflow -F can_approve_pull_request_reviews=true
HTTP 403 {"message":"Resource not accessible by integration", ...}

$ gh api repos/dzackgarza/lean-categories --jq .permissions
{"admin":false,"maintain":false,"pull":false,"push":false,"triage":false}
```

`gh pr list --head itree/248 --state all` still returns only the merged #249. The branch is
committed and pushed; the sole missing object is the pull request, and creating it needs either the
administrator setting `can_approve_pull_request_reviews=true` or the `app/open-math-os` identity
(or a human) to open it with [`PR_BODY_REOPENED.md`](PR_BODY_REOPENED.md).

## Retry at `4dce77ba` (2026-12-06)

The focused loop was re-exercised at the current branch head and recorded in
[`verification-a4f6cf83.md`](verification-a4f6cf83.md); the record commit is `4dce77ba` on
`origin/itree/248`. The delivery attempt was repeated immediately after that push:

```
$ git push origin HEAD:refs/heads/itree/248
   a4f6cf83..4dce77ba  HEAD -> itree/248
$ gh pr create --base main --head itree/248 --body-file .../PR_BODY_REOPENED.md
pull request create failed: GraphQL: GitHub Actions is not permitted to create or approve pull requests (createPullRequest)
$ gh pr list --head itree/248 --state all
[{"number":249,"state":"MERGED", ...}]
```

Nothing about the branch, the recipes or the evidence changed the policy answer; the branch is
delivery-ready and the same two recovery routes still apply.

## Native assessment run `da72765f` (2026-12-06)

The owner correction of 2026-12-06T01:49Z required a real read-only coordinator allocation with a
genuine `run_id` and `capture-baseline` occurrence, distinct from the required fresh non-author
Kimi/max reader. That occurrence now exists as a `research-infrastructure` native run:

| item | value |
| --- | --- |
| run | `da72765f` |
| work unit | `lean-categories-248-domain-assessment-ea32dc76` |
| workflow revision | `0c5104e7b558d89eee7d00c15fddfb9760768998` |
| baseline head | `9174ecc1b9af67db3e499df4c435d582021ab43a` (local `itree/248` = `origin/itree/248`) |
| baseline tree | `68c5e8105ce3221103fdf20c13607dcee420380d` |
| completed stages | `capture-baseline`, `intake` (grounded), `freeze-request`, `begin-approach`, `identify-consumer` (established), `choose-supported-remedy` (established), `prepare-approach-review` |
| current stage | `await-approach-review`, execution state `blocked_dependency` |

The run froze the approach request at
`.specify/workflows/runs/da72765f/reviews/5518827b3141430b964f8e99059b83b9` with
`request_sha256=201954eaf7cee924789283d0cea1f1251dad42dd8e146ff373a7322328500376`. Its findings so
far are the actual edit-to-result interaction (one public `check-file`/`test-file` selector under the
single admission slot, versioned diagnostics, checkpoint, dependent refresh) and the supported
mechanism (pinned native Beam CLI + Lake + the existing recipes; the MCP server, a second toolchain
and any bespoke scheduler/daemon are rejected by their sources).

The missing external dependency is exactly the signed independent receipt from the coordinator's
fresh non-author Kimi/max reader. This environment has no signing authority
(`~/.local/state/speckit-review/authority` absent), no `openmath-status`, and no OpenMath chat, so it
cannot produce that receipt; self-signing would be the fabricated receipt the process forbids.
`gh issue comment` is also refused for the same token policy:

```
$ gh issue comment 248 --body-file ...
GraphQL: Resource not accessible by integration (addComment)
```

No product source, task text or acceptance file changed; the branch stays at `9174ecc1` with no new
Lean. Resume after a real receipt exists:

```
speckit-flow unblock da72765f substantive-loop/0/await-approach-review "<receipt evidence>"
speckit-flow advance da72765f substantive-loop/0/await-approach-review received
```

