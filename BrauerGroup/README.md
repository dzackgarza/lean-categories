# BrauerGroup (absorbed)

Source: https://github.com/Whysoserioushah/BrauerGroup at commit
`3e643ad7ff61ce41d76d277f09af16ec7a75c7d6`, Apache License 2.0 (`LICENSE` in this directory;
copyright and author notices are kept in each file: in its Apache header, or in its module
documentation where the commit gate's comment rule admits no other place).

Only the import closure of the two modules LeanCategories imports is kept:
`BrauerGroup.RelativeBrauer` (used by `LeanCategories/Algebra/BrauerGroupData.lean`) and
`BrauerGroup.Mathlib.Algebra.CrossProduct.CentralSimple` (used by
`LeanCategories/Algebra/CrossedProductData.lean`). Module names are unchanged.

Upstream has no commit that builds against the Mathlib pinned in `lake-manifest.json`. The local
port changes three files to that Mathlib's API: `Mathlib/RingTheory/TwoSidedIdeal/Operations.lean`,
`Mathlib/Algebra/CrossProduct/Basic.lean` and `Mathlib/RingTheory/SimpleRing/TensorProduct.lean`
(coerced ring homs for `Ideal.map`/`RingHom.ker`, and the reoriented `Finsupp.single_apply`).
The library is built as the `BrauerGroup` lean_lib of this package.
