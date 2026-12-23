# Debug ledger: lean-categories-118-dg-derham-ab4star-compatibility

## Red boundary

- Native run: `09d610a0`, currently at `defect-first/reproduce`.
- Assignment head: `2b4b7453978a76bfb278df5c5789f47d6f7183fd`; reproduction head after concurrent commits: `3ab11cfa1bc8d0989e13178969984552e4ac6532`.
- Mathlib: `e5c22707fb09aec4979c1180a35373a7ad3c365a`; Lean: `v4.37.0-rc1`.
- The three assigned targets began unchanged. Concurrent Hessian, RealForm, graded, and other work is excluded.
- Original CI evidence: `.tmp/main-ci-46478100682-failed.log`.
- Fresh reproduction command: `flock .tmp/lean.lock lake build LeanCategories.Homological.DGHochschildHomology LeanCategories.Homological.AlgebraicDeRham LeanCategories.Homological.GrothendieckAB4Star`.
- Output: `.tmp/homological-compatibility-unfixed-red.log`, exit 1 in 35.66 seconds.
- This proves that the public build boundary fails to provide `tensorSignsDownInt`, `algebraicDeRhamComplexMap`, and `chainComplexAddCommGrpHasProducts` under the pinned dependency.

## Contracts

| Boundary | Pinned source contract | Failing path |
| --- | --- | --- |
| DG sign | `Int.negOnePow_succ n : (n + 1).negOnePow = -n.negOnePow`, `Mathlib/Algebra/Ring/NegOnePow.lean:45-46`; public docs https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/GroupPower/NegOnePow.html | `dsimp` exposes `Multiplicative.ofAdd` representations, so the successor rewrite has no matching integer expression |
| de Rham map | `ModuleCat.hom_comp : (f ≫ g).hom = g.hom.comp f.hom`, `Mathlib/Algebra/Category/ModuleCat/Basic.lean:142-144`; `map_differential`, `LeanCategories/ForMathlib/AlgebraDeRhamLemmas.lean:128-131` | The `change` reverses the two categorical composites and takes the upstream identity in the wrong direction |
| products | `HasProducts` is a class with field `hasLimitsOfShape_discrete`, `Mathlib/CategoryTheory/Limits/Shapes/Products.lean:478-494` | A bare function is not the required class value |

## Search and repair bounds

- Corpus searches: `.tmp/homological-compatibility-corpus-neg-one-pow.log`, `.tmp/homological-compatibility-corpus-de-rham.log`, `.tmp/homological-compatibility-corpus-products.log`.
- Preserve every public declaration and statement. Use only the pinned sign, composition, map-compatibility, and structure-constructor APIs. Do not change instance priorities, add suppression, introduce transports, or add axioms.
- Acceptance: the same three-target command passes; direct elaboration of each target passes; axiom closure of the repaired declarations contains only `propext`, `Classical.choice`, and `Quot.sound`.
