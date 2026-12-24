# Product design: specs/010-public-api-functorial-transport:T041

## Purpose, user and goal

- **User:** a maintainer or agent of lean-categories who pushes a milestone of feature 010 (lean-categories#264). Before a push, `just test-push` compiles every outgoing module and its direct importers.
- **Situation:** the repository pins Mathlib `d9b52be35d67acc443d5524b8c8766ce6c777716` (`lake-manifest.json`). At that revision `CategoryTheory.Aut X` is `structure Aut (X : C) where of :: asIso : X ≅ X` (`.lake/packages/mathlib/Mathlib/CategoryTheory/Endomorphism.lean:125`).
- **Goal:** the two examples of `LeanCategories/Catalogue/Semantics/Algebra/MonoidOperationsTests.lean` state the same facts they stated before the Mathlib change, so that the file compiles and the push check can pass.
- **Expected result:** `just test-file` on the file exits 0; nothing else in the library changes.

## Why this is a mechanical restoration

The examples already establish the intended behaviour: the inherited identity of the automorphism monoid is the identity automorphism, and the inherited multiplication keeps Mathlib's composition order (`b ≫ a` for `a * b`). Mathlib only changed the representation of `Aut` from `X ≅ X` to a one-field structure. The restoration states the same two facts through the new constructor `Aut.of` and the field `.asIso`; the proofs stay `rfl`. No design alternative changes what the examples assert, so none is invented.

Evidence:
- Failure at HEAD: `.specify/workflows/runs/e4b0e87f/evidence/monoid-tests-at-cddca42.log` (errors at lines 46 and 51-52: `CategoryTheory.Aut.hom` is not in the environment).
- With only the two statements of the record replaced: `.specify/workflows/runs/e4b0e87f/evidence/monoid-tests-patched.log`, exit 0.
- The owning record: `specs/010-public-api-functorial-transport/records/v1.1.md`, section T041, which gives the two statements verbatim.
- Mathlib's own uses of the new form: `Endomorphism.lean:145` (`inv e := .of (e.asIso.symm)`), the conventional baseline that the restoration follows.
- Causal investigation e4b0e87f, accepted by independent review run f8411d93.

## Compared designs

1. **Selected: state the two examples through `Aut.of` and `.asIso`** (the statements in records/v1.1.md T041). Smallest change; keeps both facts and their `rfl` proofs; follows Mathlib's own idiom at `Endomorphism.lean:145`.
2. **Use Mathlib's equivalence `Aut.isoEquiv : Aut X ≃ (X ≅ X)` (`.lake/packages/mathlib/Mathlib/CategoryTheory/Endomorphism.lean`, after line 125) instead of the fields.** Rejected: introduces a conversion lemma that the examples do not need; `Aut.of`/`.asIso` are the constructor and field, which `rfl` sees directly.
3. **Delete the two examples.** Rejected: removes the only checks that the inherited monoid uses the identity automorphism and Mathlib's composition order.
4. **Pin an older Mathlib where `Aut X = (X ≅ X)`.** Rejected: owner constraint that all repositories share Mathlib d9b52be (T040, docs/toolchain.md); would undo the toolchain milestone.

## Walkthrough (caller journey)

- Before: a maintainer runs `just test-push` on a milestone whose outgoing modules include MonoidOperationsTests.lean or anything it imports; the check fails with `CategoryTheory.Aut.hom` errors in a file they did not touch.
- Action: none beyond the push they intended; the check compiles the file.
- After: the file compiles; `just test-file LeanCategories/Catalogue/Semantics/Algebra/MonoidOperationsTests.lean` exits 0 in about 3.5 s; the push check's result depends only on the milestone's own changes.
- Repeated use: no new prerequisite, configuration or concept; the documentation comments of both examples stay.

## Decisions

- Owner decision: one Mathlib for all repositories (T040); one commit per task, T041 before T042.
- Inferred design decision: none beyond following the record's statements.
