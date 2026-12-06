# Fresh verification at `a4f6cf83` (2026-12-06)

This record re-runs the focused loop at the current `itree/248` head, because the earlier public-surface
and selector captures predate the delivery revision (`domain-reader-review-ea32dc76.md` §3 caveats 1–2
and §4 item 4). It does not replace the merged implementation or the earlier acceptance files; it adds
current-revision observations. Raw timing logs are untracked by design; the numbers below are the
admission and `build-timing` summaries printed by the commands.

## Identity

| item | value |
| --- | --- |
| branch / head | `itree/248` / `a4f6cf838f5f84ebe7eb1e529f6a913b1fd41150` (`origin/itree/248` identical) |
| base | `origin/main` = `6953a384` (the merge of PR #249); branch is 9 commits ahead |
| branch delta | evidence and `build-timings/` only; `git diff --name-only origin/main..HEAD -- LeanCategories lean-toolchain lakefile.toml lake-manifest.json justfile scripts specs .github README.md AGENTS.md` is empty |
| toolchain | `leanprover/lean4:v4.37.0-rc2` (`lean-toolchain`) |
| Mathlib pin | `f32678fb6cd34a4a6cd8eb0f89cab6197b079716` (`lake-manifest.json`) |
| host | `runnervm5g69j` |

The implementation itself is already on `main` from PR #249; this branch head changes no Lean source,
workflow, recipe or instruction.

## Public surface and selector controls at this head

```
$ just --list
Available recipes:
    check-file *FILES # Versioned Beam diagnostics for one repository-relative Lean source path.
    test-file *FILES  # Elaborate one small Lean file, rejecting missing, empty or multiple selectors.
```

Exactly the two documented focused selectors are public; every other recipe keeps `[private]`.

| selector | result |
| --- | --- |
| `just test-file` | exit 2, `expected exactly one .lean source path` |
| `just test-file a.lean b.lean` | exit 2, `expected exactly one .lean source path` |
| `just test-file nope.lean` | exit 2, `no such Lean file` |
| `just test-file .tmp/empty.lean` | exit 2, empty file selects no elaboration case |
| `just check-file` | exit 2, `expected exactly one .lean source path` |
| `just check-file LeanCategories` (a directory) | exit 2, `expected one .lean source path` |
| `just check-file docs/README.md` | exit 2, `expected one .lean source path` |

This is the current-revision replacement for the older `verify-3122-just-list.txt` and
`native-recovery-selectors.log` captures.

## Beam diagnostics on the changed definition

```
$ just check-file LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean
... "version": 1, "diagnostics": {"counts": {"error": 0, "warning": 0, "total": 0}, "items": []},
    "readiness": {"blocking_error_count": 0, "save_ready": true, "reason": "ok"}
beam check: exit=0 elapsed_ms=29440
```

The first run also replayed the pinned import closure; the returned document is version 1, save-ready,
with no blocking diagnostics. It is a Beam checkpoint/diagnostic result, not an acceptance verdict.

## Focused elaboration of the edit and its dependents

| command | jobs | admission summary | wall |
| --- | --- | --- | --- |
| `just test-file .../Foundation/Cardinality.lean` | 5,858 | `elapsed_ms=2420 status=0` | 2.4 s |
| `just test-file .../Foundation/FiniteSubsetLiterals.lean` | 6,654 | `elapsed_ms=26970 status=0` | 27.0 s |
| `just test-file .../FiniteSubsetLiteralTests.lean` | 6,656 | `elapsed_ms=3160 status=0` | 3.2 s |

Each is one real admitted module elaboration under the 60-second focused budget, with the selector and
job count preserved in the output. The second run replayed a larger stale import closure; that is setup
inside the same interval, not a second producer.

## Targeted invalidation and an independent batch build

Removing the built `Cardinality` artifact and running the ordinary batch build re-elaborated exactly
that module and then confirmed its dependents:

```
$ rm .lake/build/lib/lean/LeanCategories/Catalogue/Semantics/Foundation/Cardinality.olean ...
$ LEAN_ADMISSION_BUDGET=600s scripts/lean-admission.sh scripts/build-timing.sh \
    LeanCategories.Catalogue.Semantics.Foundation.Cardinality \
    LeanCategories.Catalogue.Semantics.Foundation.FiniteSubsetLiterals \
    LeanCategories.Catalogue.Semantics.FiniteSubsetLiteralTests
✔ [6651/6656] Built LeanCategories.Catalogue.Semantics.Foundation.Cardinality (946ms)
Build completed successfully (6656 jobs).
build-timing: 1 timed module jobs -> build-timings/a4f6cf83...tsv
build-timing: exit status 0
lean-admission: finished_ms=494710 elapsed_ms=2400 status=0
```

A second batch with the artifacts already present returned `0 timed module jobs`, exit 0, at the same
three targets. Lake therefore treats the unchanged dependents as up to date rather than rebuilding the
world. The earlier fresh dependent build at `3122a91d` (8,585 jobs, 145 s) remains the from-scratch
independent elaboration for the actual definition change; no source has changed since `6953a384`.

## Delivery attempt

```
$ gh pr create --base main --head itree/248 \
    --title "Fast, rich Lean Beam/Lake feedback for formalization (#248)" \
    --body-file docs/evidence/issue-248-fast-rich-feedback/PR_BODY_REOPENED.md
pull request create failed: GraphQL: GitHub Actions is not permitted to create or approve pull requests (createPullRequest)

$ gh pr list --head itree/248 --state all
249  Fast, rich Lean Beam/Lake feedback for formalization (#248)  itree/248  MERGED
$ gh pr list --state open --json headRefName
[{"headRefName":"formal/limit-rows-typed-inputs", ...}, {"headRefName":"formal/binder-integral-domain", ...}]
$ gh api repos/dzackgarza/lean-categories --jq .permissions
{"admin":false,"maintain":false,"pull":false,"push":false,"triage":false}
```

The ready body `PR_BODY_REOPENED.md` contains `Closes #248`. The missing object is the pull request; no
branch change can create it under this credential. See `delivery-blocker.md` for the full history and
the two recovery routes (the repository setting, or the external `app/open-math-os`/human identity).

## Limits

- This is an execution record, not a mathematical acceptance or an independent review. The full
  delivery gate was not re-run because the Lean, toolchain, dependency and recipe inputs are identical
  to the recorded gate at `ea32dc76`; only evidence files differ.
- The Beam check is the supported CLI path. It is not an independent kernel check and does not replace
  `just test-ci` or the `lean-cas-dsl` acceptance suite.
- The independent batch above was warm; the from-scratch dependent build remains the `3122a91d` record.
