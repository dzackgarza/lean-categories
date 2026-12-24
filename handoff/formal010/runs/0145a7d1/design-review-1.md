# Design review 1 (fresh independent reviewer, agent aed761d6dcd706053)

Verdict: accepted. No holding finding; one debt finding.

Baseline written before reading the design: the user is a maintainer or agent of lean-categories who pushes a milestone of feature 010. Mathlib d9b52be changed CategoryTheory.Aut X to `structure Aut (X : C) where of :: asIso : X ≅ X` (Endomorphism.lean:125). The last two examples of MonoidOperationsTests.lean (lines 43-52) still use Aut G as an Iso, so the file does not compile and test-push fails whenever it or an import is outgoing; nothing imports the file. Expected: no change to the user's workflow; the file compiles and states the same two facts (LC-01, preserve the source obligation). Simplest conventional design: restate each use in the new API (Aut.of, .asIso), following Mathlib (one := .of (Iso.refl X); inv e := .of (e.asIso.symm), line 145; mul x y := .of (y.asIso.trans x.asIso)) and this repository (AutomorphismArrows.lean:47, Automorphisms.lean:128, :250). Cover test: no word or mark on any screen; nothing fails it.

Comparison: the candidate equals the baseline. Citations checked: Endomorphism.lean:125 and :145; failure log errors at lines 46, 51, 52 and exit 1; patched log exit 0 in 3520 ms. Walkthrough: before, a push fails in an untouched file; action, none beyond the push or test-file; after, the file builds; repeated use adds no concept, prerequisite, configuration or decision. Rejected alternatives hold (deleting breaks LC-01; older Mathlib breaks T040).

Score questions for D1: outcome no; consequence no.

| ID | Source | Location | Finding | Outcome | Consequence | Class | Correction |
| --- | --- | --- | --- | --- | --- | --- | --- |
| D1 | COPY012 ("Every named entity carries a link to its definition") | product-design.md, Compared designs, item 2 | Names `Aut.toIso`, which does not exist at the pinned Mathlib; the equivalence is `Aut.isoEquiv : Aut X ≃ (X ≅ X)`. | no | no | debt | Replace with `Aut.isoEquiv` and give its locator. |
