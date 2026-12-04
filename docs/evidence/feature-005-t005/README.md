# Feature 005 / T005 evidence

Task: `specs/005-catalogue-foundation-and-release/tasks.md` T005 (FR-006, issue #30).

## What was implemented

- `LeanCategories/Catalogue/Registry/Entry.lean`: added `ClassifierAliasEntry` as presentation
  metadata (a spelling alias naming a canonical classifier target), not an independent classifier row.
- `LeanCategories/Catalogue/Registry/Semantic.lean`: registry now carries classifier aliases;
  `persistSemanticEntry`/`validateSemanticEntryDeclaration` and `validatePersistedSemanticState`
  refuse a second classifier row with the same semantic declaration on the same host, refuse an
  alias whose target is missing/another alias/collides with a classifier row, and refuse duplicate
  alias IDs. Classifier declaration kind check accepts `Classifier` applications (universe-parameterized).
- `LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`: records the fourteen historical
  Sage-seed collision fixtures from #30 (additive, associative, commutative, domain, finite,
  finitelygenerated on LambdaBracketAlgebras(R) and Magmas, finiterank, graded, infinite, inverse,
  relativedimension(1), unital, withbasis). For registered canonical rows the test proves: the
  canonical row registers once; a second spelling is accepted only as a `ClassifierAliasEntry`; a
  duplicate classifier row with the same semantic identity and host is refused. Synthetic carriers
  exercise the same refusal/alias mechanism for the collision labels whose canonical host row is not
  present in this snapshot.
- `LeanCategories/Orders/LatticeClassifiers.lean`: defines the six lattice-poset classifier meanings
  (`Semidistributive`, `Extremal`, `Trim`, `Stone`, `CongruenceUniform`, `ChainGraded`) from actual
  operations/diagrams (meet/join semidistributivity laws, irreducible-count/height extremality,
  left-modular maximal chain, pseudocomplement + Stone identity, interval-doubling constructibility
  witness, `GradeOrder ℤ`), not as primitive Sage labels.

## Verification

Focused checks (no other Lean/lake process running):

- `just test-file LeanCategories/Orders/LatticeClassifiers.lean` — PASS (`build-timings/f784ed84f492-20261204T103855.938010405Z.tsv`, exit 0).
- `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` — PASS (`build-timings/f784ed84f492-20261204T104153.359026089Z.tsv`, exit 0).

Both runs were on revision `f784ed84f492849985252b1ad127419ca307fe6f` (then the local working tree)
with `leanprover/lean4:v4.37.0-rc1`.
