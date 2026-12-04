# Debug ledger: lean-categories-118-sheaf-localization-compatibility

## Scope and revision

- Native run: `cab1c59f`.
- Assignment and starting revision: `78405969b8bbef3beeab9cebc849cf7d513b8cc9`, equal to `origin/main` at intake.
- Lean: `v4.37.0-rc1`; Mathlib: `e5c22707fb09aec4979c1180a35373a7ad3c365a`.
- Authorized source paths: only `LeanCategories/Homological/SheafAB4StarCounterexample.lean` and `LeanCategories/AlgebraicGeometry/Modules/GradedAlgebra/Localization.lean`.
- Starting source SHA-256: `8bddaebbd3cecac749e3da29cb6e4b1b29b9aab5b9ef81fd156ce9c7f714ac07` and `f0c173319323024153542aaf74caf6f5aadae1cb040884ddaff3db5dca860fad`.
- Pre-existing modified `LeanCategories/RingTheory/GradedAlgebra/Homogeneous/Maps.lean`, two other ledgers, and extensive unrelated scratch files are excluded.

## Original failures

- `.tmp/main-ci-46478100682-failed.log` reports `SheafAB4StarCounterexample.lean:488:11: type class instance expected` and Localization errors at 142 and 159.
- `.tmp/accepted-three-ci-failed.log` repeats the same three diagnostics.
- The public declarations and their build boundaries are the regression tests. No artificial declaration, statement change, suppression, or compatibility shim is authorized.

## Fresh red reproduction

- Reproduction revision after concurrent commits: `42173299df5f0e11fb3152cc1a610c0ea7a42a57`; both authorized source files remain byte-identical to the assignment hashes.
- `.tmp/sheaf-localization-red-sheaf-final-elaboration.log`: direct elaboration under the Lean lock fails in 19.95 seconds at 488 with `type class instance expected`, exit 1.
- `.tmp/sheaf-localization-red-localization-final-elaboration.log`: direct elaboration under the Lean lock fails in 21.71 seconds at 142 with `Function.toLinearMap` invalid and at 159 with the restriction-map mismatch, exit 1.
- The targeted Localization Lake build is corroborated by `.tmp/sheaf-localization-red-localization-target-fail-fast.log`: the same two errors, exit 1.
- These failures are the actual public elaboration boundary. Earlier failures caused only by unbuilt imports, an unsupported Lake `-j` option, and disk pressure were discarded as regression evidence rather than mistaken for the assigned defects.

## Upstream contracts and repair bounds

- `Mathlib/CategoryTheory/Limits/Shapes/Products.lean:478-494` defines `HasProducts` as a class with field `hasLimitsOfShape_discrete`. `Mathlib/Topology/Sheaves/Limits.lean:43-51` supplies sheaf limits from target-category limits. Construct the instance with `⟨fun _ => inferInstance⟩`, as in the independently accepted `GrothendieckAB4Star.lean`.
- `Mathlib/Algebra/Algebra/Hom.lean:38-42` defines `AlgHom` by extending `RingHom` with `commutes'` and a defaulted `map_smul'`. Its canonical structure update `{ f.toRingHom with commutes' := ... }` uses that public structure and derives the scalar law from `map_smul_of_commutes`.
- `Mathlib/Algebra/Algebra/Hom.lean:298-301` defines `AlgHom.toLinearMap` from the same map and laws. `Mathlib/Algebra/Algebra/Hom.lean:405-416` defines the tower `AlgHom`; `Sections.lean:310-329` proves that graded restriction has the same underlying function as plain restriction. The final `LinearMap.ext` must identify exactly these maps.
- Public documentation checked: https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Products.html and https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Algebra/Hom.html.
- Upstream causes: mathlib4 `fe0ec487f2e009295208c65fdad2629ecaedd72c` (PR #46107) changed `HasProducts` from an abbrev to a class; `2cca941ae0c49731afdfd7955a5d443c198c3808` (PR #46255) added `map_smul'` to `AlgHom` and prescribes `{ }` constructors because anonymous constructors do not support optional fields. API history is in `.tmp/sheaf-localization-upstream-products-history.log` and `.tmp/sheaf-localization-upstream-alghom-history.log`.
- LC-09 searches: `.tmp/sheaf-localization-corpus-products.log`, `.tmp/sheaf-localization-corpus-alghom.log`, `.tmp/sheaf-localization-corpus-constructor.log`.
- Generic constructor definitional equality probe: `.tmp/sheaf-localization-constructor-defeq.lean`; it compares the full current `AlgHom.mk` with the structure update by `rfl`.

## Acceptance

Run fresh direct elaboration of both source files and the targeted Lake build under `flock .tmp/lean.lock`. Recheck the unchanged red boundaries, standard axiom closure of the changed and consuming principal declarations, exact statement preservation, final source hashes, and native completed state. Make no green commit, push, issue mutation, or unrelated source edit.
