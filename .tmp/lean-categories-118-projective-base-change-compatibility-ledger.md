# Debug ledger: lean-categories-118-projective-base-change-constructor-compatibility

## Scope and revision

- Native run: `142ae29c`.
- Assigned `origin/main`: `e2b38f00a6f9592792d2da85914f003bca495a0d`.
- Reproduction HEAD after unrelated existing checkpoints: `4903270c3ce0cbdf554fe51400a4fed1505c7507`.
- Authorized production path: only `LeanCategories/AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean`.
- Starting source SHA-256: `0b04cf3626bf183053ea31a2fc1cf9a754fdf57a41d87d64a2d308d4a0006aa6`.
- CI log SHA-256: `5e296e6cadb70a8a548a1860c0e04878346a83e39060fb0e0a83a8d808f55d51`.
- Accepted generic semantic review SHA-256: `0e5f1b80d9c2b246343aaa0678ffff01f7b881c6d0be7e035746a4adc32ca27e`.
- Lean: `v4.37.0-rc1`; Mathlib: `e5c22707fb09aec4979c1180a35373a7ad3c365a`.
- Existing FoldingAEGS production edits and all unrelated scratch paths are excluded.

## Original failures

- CI46506720887 failed at line 282 because the two-field `AlgHom.mk f.toRingHom hfR` is under-applied on the current constructor, making `.toLinearMap` invalid.
- The same CI run timed out in `isPullback_map_of_isBaseChange` at line 292 while elaborating the malformed argument.
- The original declarations, `IsBaseChange` predicate, chart maps, `f`, `hfR`, `hf`, and pullback proof are the fixed public contract. No theorem statement or proof weakening is authorized.

## Fresh red reproduction

- The first direct elaboration found unbuilt imports and was rejected as defect evidence.
- `.tmp/projective-base-change-unfixed-target-red.log`: the targeted Lake build first built the real dependencies and then failed at the two assigned diagnostics, exit 1 in 2:30.78. The source itself elaborated for 79 seconds beforefailure.
- `.tmp/projective-base-change-unfixed-red.log`: direct elaboration of the same unchanged source after dependency construction fails at line 282 with the under-applied constructor and at line 292 with the `isDefEq` heartbeat timeout, exit 1 in 1:39.92.
- `.tmp/projective-base-change-red-test.py` invokes that unchanged public elaboration path under the shared Lean lock and asserts successful elaboration.
- The first red checkpoint, `10419881`, preceded production but its isolated Lake wrapper could not enter its temporary candidate directory; that runner failure is not treated as defect evidence. The direct failure above is the actual red proof. The focused runner now invokes the pinned Lean binary directly with the real dependency path so its result tests the assigned source defect.

## Semantic comparison and acceptance

- `.tmp/projective-base-change-constructor-defeq.lean` compares the explicitly defaulted old constructor against `{ f.toRingHom with commutes' := hfR }` using the source's current `CommRing` arguments and `f`/`hfR`/`hf` binders. The checks cover the algebra homomorphisms, their linear maps, the `IsBaseChange` proposition, both inverse identities, the irrelevant-ideal operation, and the complete quantified pullback proposition.
- `.tmp/projective-base-change-axioms.lean` audits the constructor-consuming projective declarations and their graded-base-change dependencies using exact `#print axioms` commands.
- Required corrected constructor: `({ f.toRingHom with commutes' := hfR } : A →ₐ[R] B).toLinearMap`.
- Acceptance requires fresh direct elaboration, the targeted Lake build, definitional-equality checks, standard-only axiom closure, retained declarations, final hashes, and native run state. No green commit, push, full-repository build, or acceptance claim is authorized.
