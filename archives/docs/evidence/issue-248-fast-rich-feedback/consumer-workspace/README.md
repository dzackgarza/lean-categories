# Compatible consumer workspace

This is a separate Lake package whose `path` dependency is this repository. It uses the same pinned
toolchain (`leanprover/lean4:v4.37.0-rc2`) and the repository's package store, so it consumes the
changed declaration without a release, without a duplicate package tree, and without becoming an
input to this repository's formal gate.

Run from this directory:

```sh
export ELAN_HOME="${ELAN_HOME:-$HOME/.elan}"
export PATH="$(../../../../scripts/lean-toolchain-bin.sh):$PATH"
unset LEAN_PATH LEAN_SRC_PATH
lake env lean Consumer.lean
```

The run prints the types of `CardinalLiteral.denote_finite` and
`CardinalLiteral.denote_inj`, then elaborates the positive and the two separating examples.
`consumer-workspace-run.log` records the run and its exit status.
