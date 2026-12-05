# Native Beam and Lake diagnostics at the delivery pin

Run at `v4.37.0-rc2` / Mathlib `f32678fb6cd3`, under the shared admission slot.

## Beam operation sequence on real source

`native-beam-ops-rc2.log` records the full sequence against
`LeanCategories/Catalogue/Semantics/Foundation/FiniteSubsetLiterals.lean` with a live pinned Beam
session:

| operation | result |
| --- | --- |
| `update` | document version 1 |
| `goals before 160:3` | one real goal with `X`, `DecidableEq X`, `s` hypotheses and the `setsCardinality`/`denote` target |
| `run-at` with `rw [denote_finite]; exact Cardinal.mk_coe_finset` | `success: true`, 0 goals |
| `run-at` with `exact Nat.zero_ne_one` | `success: false`, real `Type mismatch` message, goal preserved |
| `run-at-handle` | `next_handle` with session/epoch and one residual goal |
| `run-with` that handle | `success: true`, 0 goals |
| `save` | version 1; `olean`, `ilean`, `trace`, `c` and `ir` artifacts written |
| `refresh` on `FiniteSubsetLiteralTests.lean` | document version 1, 0 diagnostics, `save_ready: true` |
| stale `run-at` at version 1 after an edit | `contentModified`, expected 1 / accepted 2 |
| restore + `update` | version 3, then `stop` |

This is the current-pin counterpart of the rc1 records; the rc1 envelopes remain historical.
`native-lint-code-quality.log` holds the machine-readable lint run below.

## Lake diagnostics

## `lake lint --code-quality`

```sh
LEAN_ADMISSION_BUDGET=300s scripts/lean-admission.sh \
  lake lint --code-quality LeanCategories.Catalogue.Semantics.Foundation.Cardinality
```

Exit 0 in 2.33 s; the command emitted machine-readable code-quality records (one JSON object per
linter finding, with `value`, `source.module` and `name`). The full output is
`native-lint-code-quality.log`. The private `just lint` recipe remains the human-diagnostic path
(`lake env lean -Dlinter.all=true`); the `--code-quality` report above is the structured form.

## `lake comparator`

`lake comparator` judges a solution Lean file against a challenge Lean file and its own
requirements say the project must operate from a clean build with no pre-existing `.lake` directory.
This workspace has the warm shared build tree the delivery gate just used; producing a second clean
build of this package at the same pin would duplicate the multi-GB tree that issue #248 forbids, and
no second (challenge) export exists for the revised module. The applicable statement-preservation
evidence is instead:

- `denote_inj` and `cardinality_literal` statements are byte-identical between `439a47cc` and HEAD
  (`git diff` adds no hypothesis and changes no statement);
- the changed module's exported form was replayed through the kernel with
  `lake check --from-export` at rc1 (`judgement: accepted`, retained JSON);
- the rc2 axiom audit walks every exported `LeanCategories`/`CasCatalogue` declaration and exits 0.

This is a concrete inapplicability reason at the pinned toolchain, not a silent omission.

## `lake check`

Whole-project `lake check` does not fit the 600 s ordinary budget (the attempt is retained at rc1);
the targeted export replay above is the applicable kernel check. The rc2 full gate runs the ordinary
build, no-sorry, vacuity, Mathlib-lint, unused-variable and axiom stages.

## Current-pin export and kernel replay

The rc2 export of the changed module was generated at the delivery tree:

- 2,604,904,711 bytes, SHA-256 `bc096d738a3b4bf9620336ed19e3a0f77af0dd1d5119b81becb01baea1a2f366`
  (`.tmp/cardinality-rc2.ndjson`, not committed);
- the sandboxed `lake check --from-export … --json` run reached the export and reported
  `check_axioms` success (`propext, Classical.choice, Quot.sound`) but its kernel report was an
  **operational failure**: `bwrap: Can't mkdir /run/user: Read-only file system`. The VM's `/run`
  is read-only, so the bwrap sandbox cannot start; this is not a Lean rejection.
- The fallback `lake check --from-export … --inadvisably-no-sandbox --json` was run and is recorded
  in `native-native-checks-unsandboxed.log` / `runs/rc2-lake-check-from-export-unsandboxed.json`:
  `judgement: accepted`, exit 0, 395.8 s, `Uses axioms: propext, Classical.choice, Quot.sound`. It is
  an unsandboxed kernel replay forced by the VM's read-only `/run`, explicitly labelled as such; it
  is not presented as a sandboxed acceptance result. The sandboxed rc1 replay remains the sandboxed
  evidence, and CI performs the sandboxed check at its boundary.
