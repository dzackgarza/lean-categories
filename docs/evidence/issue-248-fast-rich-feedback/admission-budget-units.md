# Admission duration units and the delivery gate (issue #248)

## The defect

`scripts/lean-admission.sh` parsed only `ms` and `s` suffixes. The delivery gate
(`just test`) has always requested `LEAN_ADMISSION_BUDGET="${LEAN_GATE_BUDGET:-1h}"`
and sets `LEAN_ADMISSION_BOUNDARY=delivery`, so every `just test` invocation on
`main` and on this branch stopped before acquiring the slot:

```
lean-admission: expected a positive duration such as 60s, 300s or 0.1s; got '1h'
error: recipe `test` failed with exit code 1
```

The shared admission parser was written for focused producers; the gate's own
default was never expressible. This is a defect in this branch's admission work:
the required "run `just test` before a push" gate could not run at all.

## The repair

`scripts/lean-admission.sh` accepts `m` and `h` in addition to `ms` and `s`
(`units = {"ms": 1, "s": 1000, "m": 60_000, "h": 3_600_000}`). Nothing else
changes: the ordinary 600,000 ms entry-to-completion cap and the explicit
`LEAN_ADMISSION_BOUNDARY=delivery` exemption are untouched, so `1h` remains
refused for every ordinary caller.

Recorded matrix (real script output, private lock so it does not queue behind the
delivery gate): [`logs/admission-budget-units.log`](logs/admission-budget-units.log).

| Budget | Boundary | Result |
| --- | --- | --- |
| `600s` | ordinary | accepted, `budget_ms=600000` |
| `601s` | ordinary | refused, exit 2 |
| `10m` | ordinary | accepted as `budget_ms=600000` |
| `1h` | ordinary | refused, exit 2 |
| `1h` | delivery | accepted, `budget_ms=3600000` |
| `250ms` | ordinary | accepted, `budget_ms=250` |
| `0` | ordinary | refused, exit 1 |
| `abc` | ordinary | refused, exit 1 |

## The gate now runs

`just test` on this branch, after the repair (working tree at `61392a4b` plus the
uncommitted parser repair; the Lean tree is identical to the committed branch):

```
Build completed successfully (13094 jobs).   # default target
build-timing: exit status 0
Build completed successfully (13096 jobs).   # LeanCategories.All
build-timing: exit status 0
build-timing: exit status 0                  # no-sorry, vacuity, mathlib-lint, unused, axiom stages
lean-admission: finished_ms=2871120 elapsed_ms=1113510 status=0
```

The axiom audit reports 233 declarations, all with exactly
`[propext, Classical.choice, Quot.sound]` and zero `SorryAx`. Raw output:
`/tmp` is not durable, so the per-stage timing logs are retained as the tracked
`build-timings/61392a4b…052824*` records committed with this note.
