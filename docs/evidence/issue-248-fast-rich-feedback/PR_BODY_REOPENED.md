## Summary

Delivers the reopened domain and delivery acceptance for issue #248 on `itree/248`, on top of the
already-merged implementation PR #249 (`6953a384`, no source delta). This PR adds the inlined
current-revision domain acceptance record, the retained gate summary and the raw Beam envelopes;
the handoff's uncited multi-megabyte build logs are left untracked as the record says.

`docs/evidence/issue-248-fast-rich-feedback/domain-acceptance-ea32dc76.md` assesses the delivered
implementation at `ea32dc76` against all five original acceptance bullets, using fresh commands run
on the host at that head and the branch's retained artifacts:

- raw rc2 Beam envelopes on the repaired definition (goals, successful and failed `run-at`, handle
  continuation with `run-with`, checkpoint artifacts, dependent refresh, `contentModified`
  stale-version refusal);
- ten selector rejection controls with distinct messages;
- targeted invalidation rebuilding exactly `Cardinality` before its dependent;
- `lake lint --code-quality`, `lake shake --explain`, `lake check --from-export` and
  `lake query --json` consumed as machine-readable data;
- the fresh full delivery gate: unit tests 8/16/4, `LeanCategories.All` 13,094 jobs,
  vacuity/Mathlib-lint/unused/axiom all zero, final `status=0`.

The record corrects overstated or contradictory text at its owner and retains a fresh non-author
reader report. The programme-side coordinator/Open Math OS allocation and signed receipt are an
external orchestration action and are not claimed here; T088 stays open for that independent M10
step.

## Scope

Only evidence documents and build-timing records change here. No Lean source, workflow, recipe or
instruction change is included.

## Verification

| Check | Result |
| --- | --- |
| Lean source delta since merged #249 head | none (`ea32dc76..HEAD` has no source/workflow path) |
| Hosted CI at `ea32dc76` | `Run repository QC in the shared research image`: success |
| Hosted CI at merged `6953a384` | success |
| Fresh delivery gate | unit 8/16/4, `LeanCategories.All` 13,094 jobs, audits zero, `status=0` |
| Beam rc2 loop | update/goals/run-at success+failure/handle/run-with/save/refresh/stale |
| `just --list` | exactly `check-file` and `test-file` |

## Known limits

- The rc2 `lake check --from-export` replay is unsandboxed because this VM's `/run` is read-only;
  the result is labelled and CI performs the sandboxed check.
- The reader report was static; the executable observations are from a non-author session and are
  not a signed external receipt.
- Tracked build-timing records are retained rather than deleted because the evidence documents cite
  them.

Closes #248
