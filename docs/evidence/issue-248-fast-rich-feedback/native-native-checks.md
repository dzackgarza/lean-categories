# Native Lake diagnostics on the changed declaration

Run at `v4.37.0-rc2` / Mathlib `f32678fb6cd3`, under the shared admission slot.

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
