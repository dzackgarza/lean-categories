# Registry consumer (#49)

A minimal downstream package that consumes the `lean-categories` semantic registry the way a
language frontend does: through the **head of `main` of the remote repository**, at elaboration
time, resolving rows by stable ID.

## Dependency

`lakefile.toml` requires the library by the branch of the remote:

```toml
[[require]]
name = "lean_categories"
git = "https://github.com/dzackgarza/lean-categories.git"
rev = "main"
```

The dependency is a branch of the remote, not the working tree: that makes the package a
downstream consumer and not a second copy of the library. There is no path into a working tree,
no generated Sage correspondence, no Python seed, no hand-authored DOT file and no research branch
artifact anywhere in the resolution. `lake update` moves `lake-manifest.json` to the head of
`main`; the manifest records the commit of the last update.

## Reproduce

The toolchain is that of the library at `main`: `lean-toolchain` is a copy of the file of the same
name at the root of the repository. Mathlib is at the revision that the library pins. From the root
of the repository:

```console
$ just test-registry-consumer
```

The recipe fetches the Mathlib cache for this package, compiles the library from the revision that
`lake-manifest.json` names, and then elaborates the consumer module. The `run_meta` commands and
the examples of `RegistryConsumer.lean` fail the build if any of the following does not hold.

## What the consumer establishes

1. **Stable-ID resolution.** `cat.sets`, `fun.sets.list` and `cell.sets.list.unit` resolve
   through `RegistrySnapshot.declarationNames?` to declarations that exist *in the consumed
   library*, and the first name a row resolves to, its own declaration, is a `CasCatalogue.*`
   or `LeanCategories.*` declaration — the consumer cannot invent one. A category row resolves
   to both its declaration and its realization; a limit row names after its declaration the
   Mathlib constructions of its diagram and cone.
2. **Named layers are populated.** `cat.`, `fun.`, `cell.`, `obj.`, `op.` and `mor.` each hold
   rows in the consumed revision, so a release can name the surface it exposes.
3. **Lookup is a real lookup.** An ID the revision does not carry (`cat.does_not_exist`) is
   absent, so the checks above are not satisfied by a constant-true stub.
4. **Fail-loud folds.** Re-registering a checked stable ID is refused, and a derived row over an
   unregistered category is refused. The consumer may add rows; it may not overwrite checked
   meaning or hang an edge on a row the revision does not carry.
5. **The rows of feature 010.** Every row of section 9 of
   [`interface.md`](../../specs/010-public-api-functorial-transport/interface.md) resolves as in
   item 1. The method row `meth.cardinality` names no declaration of its own; it exists, and its
   functor row `fun.sets.cardinality` names `CasCatalogue.Foundation.Cardinality.setsCardinality`.
6. **The published bodies of feature 010.** For each of the twelve derivations of section 10,
   `checkedComputationDerivations` returns the listed identifier for its target, with the listed
   slots in order; the plan has the type of the target, the correctness proof states the
   equation of plan and target, and the template applied to the published families is the plan.
   The package reads the types through this interface and writes no copy of a signature. The
   examples at the end of `RegistryConsumer.lean` apply the published declarations to finite
   sets: copairing, pairing, free pointing, the pointed product, the two points selected by the
   identity of `K`, the parts of an arrow, and `coreMk` of the exchange of `Fin 2` with its
   image under the cardinality of finite sets.

Stages 2 (typed expressions) and 3 (operation/method ownership) of the contract in the top-level
`README.md` remain gated on #31/#54 and #28/#53; this package currently certifies stage 1.
