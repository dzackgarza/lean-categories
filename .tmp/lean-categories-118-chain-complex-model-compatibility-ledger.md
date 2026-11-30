# Debug ledger: lean-categories-118-chain-complex-model-compatibility

## Red boundary

- Native run: `9ea94d5a`, at `defect-first/reproduce`.
- Assignment and reproduction head: `d7323481612d27bb37d6145d2d622ac535c444a3`.
- Mathlib: `e5c22707fb09aec4979c1180a35373a7ad3c365a`; Lean: `v4.37.0-rc1`.
- Assigned target: only `LeanCategories/Modules/ChainComplexModel.lean`; concurrent source changes are excluded.
- Original CI evidence: `.tmp/main-ci-46478100682-failed.log`, lines 15715–15757.
- Fresh exact target build: `flock .tmp/lean.lock lake build LeanCategories.Modules.ChainComplexModel`.
- Output: `.tmp/chain-complex-model-unfixed-target-red.log`, exit 1 in 38.25 seconds.
- Fresh direct elaboration: `flock .tmp/lean.lock lake env lean LeanCategories/Modules/ChainComplexModel.lean`.
- Output: `.tmp/chain-complex-model-unfixed-direct-red.log`, exit 1 with the same three application/type errors.
- The public `cochainAugmentation` construction is the red regression boundary. Its statement and all declaration statements remain unchanged; no artificial test declaration is introduced.
- The red source checkpoint removes source comments and docstrings without changing code or proofs.

## Acceptance

The unchanged direct elaboration and exact target build must pass after the compatibility repair. Axiom closure of repaired principal declarations must contain only `propext`, `Classical.choice`, and `Quot.sound`.
