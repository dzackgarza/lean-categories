# #193 / T004 — reuse search for magma and additive-magma operations

**Task:** feature 001 T004 only. **Starting revision:**
`08dea73bf4b39398d1e4fad285d6d6a81e5a607d`. **Pinned Mathlib:**
`7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`. **Toolchain:** Lean `4.37.0-rc1`.
**Search date:** 2026-12-03. **Native run:** `f8afdd17`, work unit `feature-001-t004-issue-193`.

This record supplies only T004's **Search before authoring** prerequisite. It does not implement T005,
change a registry declaration, or replace FR-001's requirements for one multiplication, one addition,
their structural restrictions, the additive/multiplicative separation, or the comparison cells.

## 1. Bounded conclusion

The required owners already exist in the pinned Mathlib and should be reused directly rather than
redeclared:

| Requirement | Reusable owner and intended use |
| --- | --- |
| multiplication on every magma | `MagmaCat.str`, `MagmaCat.of`; morphisms are `MulHom`s, so naturality is the existing `map_mul` fact. Isolate the binary operation once rather than duplicate it at monoids, semirings and rings. |
| addition on every additive magma | `AddMagmaCat.str`, `AddMagmaCat.of`; the parallel `AddHom`/`map_add` API. |
| semigroup and additive-semigroup restrictions | `Semigrp.hasForgetToMagmaCat`, `AddSemigrp.hasForgetToAddMagmaCat`. |
| monoid and additive-monoid restrictions | `MonCat.hasForgetToSemigroup`, `AddMonCat.hasForgetToAddSemigroup`, both in `Algebra/Category/MonCat/Adjunctions.lean`. |
| semiring's additive commutative monoid | `SemiRingCat.hasForgetToAddCommMonCat`; its multiplicative projection is the separate `SemiRingCat.hasForgetToMonCat`. |
| underlying binary operation of the carrier | `Mul.mul : α → α → α` and `Add.add : α → α → α` (`#check` log below), not one merged operation inferred from a shared carrier. |
| natural power in a monoid | `NPow.npow`, `Monoid.toNPow`, default `npowRecAuto`, and `npow_eq_pow`; additive counterpart `NSMul`/`AddMonoid.toNSMul`. |
| additive/multiplicative distinction | `Additive` and `Multiplicative` type tags, with `to_additive` only generating parallel declarations. `AddGrpCat.toGrp` translates to `Multiplicative X`; it is an equivalence, not the structural forgetful functor that D1 excludes. |

The actual semiring-to-additive-monoid functor and all relevant forgetful maps are therefore importable
as-is. T005's eventual operation rows should be restrictions along these documented maps, with their
whole-family agreement proofs, not fresh operations at the richer categories or a structural route that
renames addition into multiplication. No external package is needed for these owners.

The broader references found are useful provenance, not substitutes: TypeTopology has a full category
of magmas, UniMath has sets with one and two binary operations, and formal-conjectures contains uses of
powers and semirings. Those hits do not undermine the direct pinned-Mathlib reuse route. Every zero-hit
or unknown-identifier observation below is a dated result at one index/query formulation only, not a
claim that no formalization exists.

## 2. Pinned source and local `#find` / `#check`

Source searches used `rg` over the pinned source at
`../wt001-t031/.lake/packages/mathlib/Mathlib` in the T004 worktree, whose checkout hash is the pinned
revision above. This was source inspection only, not a dependency build.

| Required formulation | Exact pinned declaration and line |
| --- | --- |
| `MagmaCat` | `Algebra/Category/Semigrp/Basic.lean:51-55`: carrier plus `[str : Mul carrier]`; `of` at `:71`. |
| `AddMagmaCat` | Same file `:44-47`: carrier plus `[str : Add carrier]`, declared explicitly; `@[to_additive]` on `MagmaCat` at `:50` supplies the parallel counterparts. |
| `Semigrp` | Same file `:220-224`: carrier plus `[str : Semigroup carrier]`. |
| `AddSemigrp` | Same file `:213-218`: carrier plus `[str : AddSemigroup carrier]`. |
| `MonCat` | `Algebra/Category/MonCat/Basic.lean:46-50`: carrier plus `[str : Monoid carrier]`. |
| `AddMonCat` | Same file `:39-43`: carrier plus `[str : AddMonoid carrier]`. |
| `forget₂ SemiRingCat AddCommMonCat` | `Algebra/Category/Ring/Basic.lean:161-165`: `HasForget₂ SemiRingCat AddCommMonCat`, maps through `f.hom.toAddMonoidHom`; multiplicative sibling `hasForgetToMonCat` at `:156-159`. |
| `Mul`, `Add` | `MagmaCat`/`AddMagmaCat` retain these distinct carrier typeclasses. `#check` prints `@Mul.mul : {α} → [Mul α] → α → α → α` and `@Add.add : {α} → [Add α] → α → α → α`. |
| `npow` | `Algebra/Group/Monoid.lean:364-368`: protected `NPow.npow`; `Monoid` at `:386-392` defaults to `npowRecAuto`; `npow_eq_pow` at `:398-400`. `AddMonoid` and `NSMul` are their parallel owners at `:356-362`, `nsmul_eq_smul`, not `Add`-as-`Mul`; `NSMul` is at `:356-359` and `AddMonoid` at `:376-380`. |

Additional structure comparisons inspected:

- `Semigrp.hasForgetToMagmaCat` at `Semigrp/Basic.lean:381-385`, and its generated
  `AddSemigrp.hasForgetToAddMagmaCat`, are genuine forgetful maps to the two magma owners.
- `MonCat.hasForgetToSemigroup` at `MonCat/Adjunctions.lean:50-54`, and generated
  `AddMonCat.hasForgetToAddSemigroup`, complete the additive/multiplicative stage chains. The
  underlying-type maps are the existing concrete-category forgetful functors.
- `Algebra/Group/TypeTags/Basic.lean:37-43` defines `Additive` and `Multiplicative` as type tags that
  transfer structure explicitly. `Multiplicative.monoid` at `:270-273` maps additive natural scaling
  into multiplicative natural power; it does not assert an operation-name equality by accident.
- `AddGrpCat.toGrp` at `Algebra/Category/Grp/EquivalenceGroupAddGroup.lean:52-57` sends `X` to
  `Multiplicative X` and is a categorical equivalence (`groupAddGroupEquivalence`), not a structural
  forgetful functor. The parallel `to_additive` generation supplies declarations, not a proof that
  multiplication and addition are the same operation.
- The older issue-description sentence calls `AddGrpCat.toGrp` structural. Binding research D1, spec FR-001,
  and task T005 explicitly require `fun.additive_groups.to_groups` to be non-structural, precisely because
  this route renames addition into multiplication. This record follows that binding decision without
  rewriting the issue's requirements or treating the older sentence as a different reuse route.
- Present catalogue operations use `MonoidOperations.mul` and `AdditiveOperations.add`, while
  `MonoidOperationAgreement.ring_mul` and `.additive_port` keep multiplicative and additive routes
  apart. The search therefore supports extending existing `refines` rows instead of introducing
  another operation owner or coercing the additive route into `op.magmas.mul`.

The disposable probe and its log are `.tmp-t004-search/Find.lean` and `.tmp-t004-search/find.log`.
It imports `Semigrp/Basic`, `MonCat/Basic`, `MonCat/Adjunctions`, `Ring/Basic`, and
`Algebra/Group/Monoid`, then runs `#find` on all ten required formulations (with `npowRec` as the
recursive implementation query for `npow`) and `#check` on the owner signatures. `MonCat/Adjunctions`
is required for the two monoid-to-semigroup checks. An initial probe without that import failed only
because `MonCat.hasForgetToSemigroup` and `AddMonCat.hasForgetToAddSemigroup` were not in scope; the
correct import made the second run exit 0. No dependency build was run, and the probe is not a T005
source edit.

The final log confirms `MagmaCat.str`, `AddMagmaCat.str`, both semigroup forgetful maps, both monoid
forgetful maps, `SemiRingCat.hasForgetToAddCommMonCat`, `Mul.mul`, `Add.add`, `NPow.npow`, `npowRec`,
`Monoid.toNPow`, and `AddMonoid.toNSMul`.

## 3. Loogle: every required query and namespace refinements

Loogle was queried over HTTP; each full HTML response is under `.tmp-t004-search/loogle/`, with
`loogle-summary.json` indexing them. Its page footer names Loogle revision `9f11169` and serves
Mathlib `24cdd2a3bf355b889ca11132165e97681ef7252f`, newer than the pin. The local declarations above,
not version-independent search snippets, are the authority used here.

| Literal query | Returned / relevant result |
| --- | --- |
| `MagmaCat` | 40 declarations: exact `MagmaCat` owner, `str`, `of`, concrete morphisms, and `Semigrp.hasForgetToMagmaCat`. |
| `AddMagmaCat` | 39: exact additive owner and `AddSemigrp.hasForgetToAddMagmaCat`. |
| `Semigrp` | 45: bundled semigroup owner and its concrete/isomorphism APIs. |
| `AddSemigrp` | 44: bundled additive semigroup and additive forgetful map. |
| `MonCat` | 264: bundled monoid and related concrete-category declarations. |
| `AddMonCat` | 151: bundled additive monoid and related declarations. |
| `forget₂ SemiRingCat AddCommMonCat` | `Unknown identifier forget₂`; Loogle explicitly suggested `CategoryTheory.forget₂`. This is a namespace-resolution outcome, not a missing functor. |
| `CategoryTheory.forget₂ SemiRingCat AddCommMonCat` | 4, including `SemiRingCat.forget₂_addCommMonCat_map` and its limit-preservation declarations. |
| `Mul` | 3,757: exact `Mul`, `Mul.mul`, and instances. |
| `Add` | 3,778: exact `Add`, `Add.add`, and instances. |
| `npow` | `unknown identifier 'npow'`; not a global declaration name in this index. See the following implementation and owner queries. |
| `Monoid.npow` | Also `unknown identifier 'Monoid.npow'`; the source owner is the protected `NPow.npow`, not a literal `Monoid.npow` constant. |
| `npowRec` | 9: exact recursive `npowRec`, its lemmas, and related natural-power declarations. |
| `Monoid` | 5,827: exact `Monoid` and importantly `Monoid.toNPow`, the structure projection used by T005's eventual row. |

Official declaration documentation independently confirmed `AddGrpCat.toGrp` and `npowRecAuto`;
those pages point at the same current Mathlib revision as Loogle. The pinned source lines above were
used for the actual comparison.

## 4. Formalization Corpus

Every literal query below was run as `python3 scripts/formalization_corpus.py --json search '<query>'`.
Raw responses are `.tmp-t004-search/corpus/<nn>.json`, and `corpus-summary.json` records the decoded
matches. `MatchCount` and `FileCount` describe the complete index response; at most 20 files are
returned for inspection. Every returned file is listed in the appendix, including unrelated uses,
so no relevant returned repository has been silently filtered out.

| Query | MatchCount | FileCount | Returned | Relevant owner or external result |
| --- | ---: | ---: | ---: | --- |
| `MagmaCat` | 82 | 3 | 3 | Exact Mathlib `Semigrp/Basic.lean`; TypeTopology `Categories/Examples/Magma.lagda`; another TypeTopology use. |
| `AddMagmaCat` | 18 | 1 | 1 | Exact additive owner in `Semigrp/Basic.lean`. |
| `Semigrp` | 93 | 5 | 5 | Exact owner plus concrete-category tests, aggregate import and `to_additive` implementation. |
| `AddSemigrp` | 16 | 2 | 2 | Exact additive semigroup owner and `MonCat/Adjunctions.lean`. |
| `MonCat` | 477 | 80 | 20 | Exact bundled monoid at index level; UniMath bicategorical `MonCat` developments are references, not replacements. |
| `AddMonCat` | 75 | 15 | 15 | Exact additive monoid plus group/ring examples and TauCeti uses. |
| `forget₂ SemiRingCat AddCommMonCat` | 163 | 1 | 1 | Exact `Ring/Basic.lean` owner and additive/multiplicative forgetful maps. |
| `Mul` | 34,158 | 5,367 | 20 | Index-level exact multiplication class and highly distributed uses; the capped file list contains uses, so take the declaration from the local source, not the parity of returned files. |
| `Add` | 37,585 | 7,036 | 20 | Index-level exact additive class and distributed uses; the capped returned list contains uses, not a source-level owner. |
| `npow` | 5,330 | 1,030 | 20 | Monoid-power implementations and uses, including `MathlibTest/BinPow.lean`; the protected `NPow.npow` owner is distinguished by the local source. |
| `additive magma` | 1,714 | 66 | 10 | `math-xmum/AbstractAlgebra` magma exercises, TauCeti uses, Mizar reference, and other ordinary additive-magma uses. |
| `additive semigroup` | 4,523 | 233 | 8 | Atlas additive-set references, TauCeti numerical semigroups, Rocq semigroup and numerical-semigroup references. |
| `additive monoid` | 13,691 | 867 | 9 | TauCeti `Data/ENat/Monoid.lean`, Fredholm monoid, Agda commutative-monoid enrichment, and other examples. |
| `semiring additive commutative monoid` | 6,554 | 129 | 1 | UniMath `src/ring-theory/semirings.lagda.md`, an independent formalization of the semiring structure. |
| `Magma` | 2,156 | 234 | 17 | `equational_theories/Magma.lean`, `MagmaOp.lean`, 1Lab `Algebra/Magma.lagda.md`, and index-level TypeTopology references (see `MagmaCat` for its returned file); direct alternatives are reference-only. |
| `AddSemigroup` | 269 | 78 | 20 | Index-level exact additive class plus MathComp `nmodule.v`, TauCeti tropical/additive uses; the capped return list is uses, not a source-level owner. |
| `AddMonoid` | 5,623 | 1,399 | 2 | Existing additive-monoid algebra developments; no need for a second bundled additive-magma definition. |
| `Semigroup` | 5,127 | 620 | 15 | Mathematical-semigroup references in TauCeti and Atlas, including quotient/evolution variants distinct from the bundled category. |
| `Monoid` | 16,231 | 2,913 | 20 | Monoid references in TauCeti, Rocq and ACL2; no alternative owner needed. |
| `NPow` | 178 | 41 | 20 | Exact natural-power APIs and Rocq `NPow.v`; no need to invent a natural-power operation. |
| `BinaryOperation` | 111 | 70 | 20 | UniMath `Algebra/BinaryOperations.v` and `IteratedBinaryOperations.v`, plus ordinary use sites. |
| `to_additive` | 2,299 | 363 | 20 | Actual metaprogram uses across TauCeti and UniMath, including group power/additive translations. |
| `forget₂` | 1,498 | 286 | 20 | Forgetful-functor uses across Atlas, TauCeti and other category-theory projects. |

Two dispatch consequences of inspecting the exact responses rather than just counts are worth keeping:
first, `MonCat/Adjunctions.lean`, not only `MonCat/Basic.lean`, is the owner of the monoid-to-semigroup
forgetful maps; second, `Ring/Basic.lean` holds two different forgetful projections (`MonCat` and
`AddCommMonCat`). Both matter to keeping the additive and multiplicative restriction routes distinct.

The focused formal-conjectures refinements were run only after the full-corpus pass above:

| Query | MatchCount | FileCount | Bounded result |
| --- | ---: | ---: | --- |
| `MagmaCat repo:google-deepmind__formal-conjectures` | 0 | 0 | No returned `MagmaCat` in that repository at search time; not a global nonexistence claim. |
| `npow repo:google-deepmind__formal-conjectures` | 2 | 2 | `FormalConjecturesForMathlib/NumberTheory/AntichainPowers.lean` and `FormalConjecturesForMathlib.lean`: use sites, not an alternate bundled-magma owner. |
| `semiring additive commutative monoid repo:google-deepmind__formal-conjectures` | 0 | 0 | No returned phrase in that repository at search time. The separate Linkup result does use `Semiring` in `FormalConjectures/Paper/MonochromaticQuantumGraph.lean`. |
| `list formal-conjectures` | — | 2,221 documents | Index snapshot timestamp `2026-12-03T05:00:12.302558195Z`; the refinement was scoped to that live index. |

## 5. Broader Lean ecosystem and independent references

These were separate web/ecosystem searches, not silently added local declarations. Ceramic returned no
results for its two queries, so Linkup was used as the fallback provider recommended by the tool's
guidance. Their exact queries and outcomes are retained here:

| Provider | Literal query | Relevant outcome |
| --- | --- | --- |
| Ceramic | `Lean 4 MagmaCat AddMagmaCat Semigrp AddSemigrp category theory` | Empty provider result set; no conclusion drawn. |
| Ceramic | `Lean 4 "forget₂ SemiRingCat AddCommMonCat" OR "AddCommMonCat" SemiRingCat` | Empty provider result set; the qualified direct source/Loogle results establish the functor. |
| Linkup | `"MagmaCat" "AddMagmaCat" Lean` | Exact `Semigrp/Basic` docs and Mathlib PRs touching the paired category declarations; older local issue references were treated as history, not owners. |
| Linkup | `"forget₂" "SemiRingCat" "AddCommMonCat"` | Exact `SemiRingCat.hasForgetToAddCommMonCat` and `Ring.Limits` preservation results. |
| Linkup | `"MonCat" "AddMonCat" "npow" Lean Mathlib` | `MonCat.Colimits` displays the `npow` field and `npow_zero`/`npow_succ`; exact `AddMonCat` forgetful uses. |
| Linkup | `"AddGrpCat.toGrp" additive multiplicative Lean` | Official equivalence documentation: `X ↦ Multiplicative X`; supports non-structural renaming, not structural forget. |
| Linkup | `"npowRec" "Monoid.toNPow" Lean Mathlib` | `npowRecAuto` and `Monoid.toNPow` declaration docs; one older PR about `NPow` assumptions was treated as an implementation-history lead only. |
| Linkup | `"Multiplicative" "Additive" "to_additive" Lean magma distinction` | `to_additive` background and official/current references; no conflation of type-tag transfer with structural forgetfulness. |
| Linkup | `site:github.com/google-deepmind/formal-conjectures magma semigroup monoid semiring Lean` | `FormalConjectures/Paper/MonochromaticQuantumGraph.lean` uses a general `Semiring`; this is an application, not another magma definition. Other results are monoid applications. |
| Linkup | `Lean Reservoir MagmaCat AddMagmaCat package` | Current docs and Mathlib owners, but no separate additive-magma package hit that would displace direct reuse. An older similarly named Reservoir project appeared and is not used. |

Actual independent source files opened were:

- TypeTopology `source/Categories/Examples/Magma.lagda`, at HEAD `db22400bcfd34948e7c366d74543845e6777c3d8`
  when fetched. It constructs `MagmaWildCategory`, `MagmaPrecategory`, and `MagmaCategory`, with homomorphisms
  explicitly preserving each binary operation. It is useful reference provenance, not a Lean import route.
- UniMath `UniMath/Algebra/BinaryOperations.v`, at HEAD `11e01f098e50285e9ec93fce1f09e57417342eec`.
  It defines general binary operations, `setwithbinop`, `binopfun`, and the corresponding one- and two-operation
  laws. That confirms reusable independent mathematics, but the pinned bundled categories and forgetful functors
  already supply the shorter direct route in Lean.

The corpus itself spans Lean 4, Agda, Rocq, Mizar, ACL2 and MathComp repositories; hits from those are
classified above as references to retain, not fabricated imports. No unreturned or uninspected query is
being called “no formalization exists”.

## 6. Search integrity and T004 boundary

- All ten plan.md formulations are present in the local source matrix, the Loogle matrix, and the corpus
  matrix, with explicit namespace/implementation refinements for `forget₂` and `npow`.
- Pinned-source declarations were opened and compared at their exact lines; Loogle/docs results are kept
  version-aware. Search-result snippets were not used as proof that a declaration was right for T005.
- The corpus command list is `.tmp-t004-search/corpus-commands.tsv`; the decoded corpus responses,
  Loogle HTML and summary, and `#find` log listed above are the working-tree evidence used for this file.
- Only a lightweight corrected `#find`/`#check` probe was run. There was no broad build, no cache/update,
  no generated catalog output, and no declaration or T005 source edit.
- The output-check guard in AGENTS reported that the previous 20 commits contained no realized definitions;
  it records the recent search/validation history, not a failing declaration here. T004 is the actual reuse
  prerequisite and does not start another repair or a theorem phase.
- This record's conclusion is bounded: direct owners for every required notion were found. Remaining
  negative observations are literal/index/namespace/provider misses only and do not license invention.

## Appendix: every returned Formalization Corpus file


### `MagmaCat` — 82 matches, 3 files; 3 returned

Raw response: `.tmp-t004-search/corpus/MagmaCat.json`.

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Semigrp/Basic.lean` [Lean 4].

- `martinescardo__TypeTopology:source/Categories/Examples/Magma.lagda` [Literate Agda].

- `martinescardo__TypeTopology:source/Categories/AW-MSciProject.lagda` [Literate Agda].


### `AddMagmaCat` — 18 matches, 1 files; 1 returned

Raw response: `.tmp-t004-search/corpus/02.json`.

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Semigrp/Basic.lean` [Lean 4].


### `Semigrp` — 93 matches, 5 files; 5 returned

Raw response: `.tmp-t004-search/corpus/03.json`.

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Semigrp/Basic.lean` [Lean 4].

- `leanprover-community__mathlib4:MathlibTest/CategoryTheory/ConcreteCategory/Semigrp.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Tactic/Translate/ToAdditive.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/MonCat/Adjunctions.lean` [Lean 4].


### `AddSemigrp` — 16 matches, 2 files; 2 returned

Raw response: `.tmp-t004-search/corpus/04.json`.

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Semigrp/Basic.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/MonCat/Adjunctions.lean` [Lean 4].


### `MonCat` — 477 matches, 80 files; 20 returned

Raw response: `.tmp-t004-search/corpus/05.json`.

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/BicatOfWhiskeredMonCats.v` [Rocq Prover].

- `leanprover-community__mathlib4:MathlibTest/MonCat.lean` [Lean 4].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/UnitLayer.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/FinalLayer.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/TensorLayer.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/TensorUnitLayer.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/AssociatorUnitorsLayer.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/EquivalenceMonCatCurried.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/EquivalenceWhiskeredCurried.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Bicategories/MonoidalCategories/UnivalenceMonCat/EquivalenceMonCatNonCurried.v` [Rocq Prover].

- `leanprover-community__mathlib4:Mathlib.lean` [Lean 4].

- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/GroupScheme/MuN.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Sites/Units.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/AlgebraicGeometry/LogStructures.lean` [Lean 4].

- `RobertoZunino__ITPCourse:ITPCourse/Part17_Algebra.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/GroupTheory/CoprodI.lean` [Lean 4].

- `YaelDillies__toric:Toric/Hopf/GrpAlg.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/AlgebraicGeometry/BasicLogCurves.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/CommMonoidColimits.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExtTest/AlgebraicGeometry/LogStructures.lean` [Lean 4].


### `AddMonCat` — 75 matches, 15 files; 15 returned

Raw response: `.tmp-t004-search/corpus/06.json`.

- `RobertoZunino__ITPCourse:ITPCourse/Part17_Algebra.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Grp/Basic.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Monoidal/Cartesian/Ring.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Grp/Limits.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Ring/Limits.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/MonCat/Basic.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/MonCat/Limits.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Semigrp/Basic.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/MonCat/Adjunctions.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/Trivial.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Grp/FilteredColimits.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Ring/FilteredColimits.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/MonCat/FilteredColimits.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/ModuleCat/FilteredColimits.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/MonCat/ForgetCorepresentable.lean` [Lean 4].


### `forget₂ SemiRingCat AddCommMonCat` — 163 matches, 1 files; 1 returned

Raw response: `.tmp-t004-search/corpus/07.json`.

- `leanprover-community__mathlib4:Mathlib/Algebra/Category/Ring/Basic.lean` [Lean 4].


### `Mul` — 34158 matches, 5367 files; 20 returned

Raw response: `.tmp-t004-search/corpus/08.json`.

- `opencompl__lean-mlir:Blase/BlaseTest/Mul.lean` [Lean 4].

- `opencompl__fp-lean:Examples/MulComm.lean` [Lean 4].

- `rocq-prover__stdlib:theories/Sets/Multiset.v` [Rocq Prover].

- `opencompl__fp-lean:Examples/MulOneE3M4.lean` [Lean 4].

- `opencompl__fp-lean:Examples/MulOneE5M2.lean` [Lean 4].

- `cavargar__SHSLib:SHSLib/Gardiner/Ito/Calculus/MulLeft.lean` [Lean 4].

- `cavargar__SHSLib:SHSLib/Gardiner/Ito/Calculus/MulLeftL2.lean` [Lean 4].

- `opencompl__fp-lean:FpSymbolicRewritingTests/Expand/Mul.lean` [Lean 4].

- `opencompl__fp-lean:FpSymbolicRewritingTests/Cancel/Mul.lean` [Lean 4].

- `opencompl__fp-lean:FpSymbolicRewritingTests/ConstFold/Mul.lean` [Lean 4].

- `verse-lab__veil:Veil/Util/Multiprocessing.lean` [Lean 4].

- `leanprover__LNSym:Proofs/MultiInsts.lean` [Lean 4].

- `leanprover__lean-eval:LeanEval/Sandbox/MultiHoleHelpersExample.lean` [Lean 4].

- `mtoohey31__tabular-types:TabularTypes/Lemmas/Type/MultiOpen.lean` [Lean 4].

- `AbsInt__CompCert:flocq/Prop/Mult_error.v` [Rocq Prover].

- `lean-ja__lean-by-example:LeanByExample/Tactic/Grind/MultiPattern.lean` [Lean].

- `strata-org__specimen:SpecimenTest/DeriveArbitrarySuchThat/MultiOutputSTLCTest.lean` [Lean 4].

- `agenticsnz__unsorry:library/Unsorry/SqAddSqEqThreeMulSqS1.lean` [Lean 4].

- `agenticsnz__unsorry:library/Unsorry/SqAddSqEqThreeMulSqS4S1.lean` [Lean 4].

- `agenticsnz__unsorry:library/Unsorry/SqAddSqEqThreeMulSqS4S4.lean` [Lean 4].


### `Add` — 37585 matches, 7036 files; 20 returned

Raw response: `.tmp-t004-search/corpus/09.json`.

- `YaelDillies__cam-combi:CamCombi/StableCombi/AddSet.lean` [Lean 4].

- `siddhartha-gadgil__LeanAide:LeanAide/AddDocs.lean` [Lean 4].

- `argumentcomputer__yatima:Fixtures/Debug/AddComm.lean` [Lean 4].

- `ufmg-smite__lean-smt:Test/BitVec/Add.lean` [Lean 4].

- `opencompl__fp-lean:Examples/AddCommE3M4.lean` [Lean 4].

- `opencompl__fp-lean:Examples/AddCommE5M2.lean` [Lean 4].

- `opencompl__fp-lean:Examples/AddEqMulTwoE3M4.lean` [Lean 4].

- `opencompl__fp-lean:Examples/AddEqMulTwoE5M2.lean` [Lean 4].

- `opencompl__fp-lean:Examples/AddMonotoneE3M4.lean` [Lean 4].

- `opencompl__fp-lean:Examples/AddMonotoneE5M2.lean` [Lean 4].

- `vihdzp__combinatorial-games:CombinatorialGames/Tactic/AddInstances.lean` [Lean 4].

- `opencompl__fp-lean:FpSymbolicRewritingTests/Expand/Add.lean` [Lean 4].

- `opencompl__fp-lean:FpSymbolicRewritingTests/Cancel/Add.lean` [Lean 4].

- `lambdaclass__truth_research:LambdaSat/AddNodeTriple.lean` [Lean 4].

- `NethermindEth__sp1-fv-poc:Examples/AddSub.main.lean` [Lean 4].

- `opencompl__fp-lean:FpSymbolicRewritingTests/ConstFold/Add.lean` [Lean 4].

- `lean-ja__lean-by-example:LeanByExample/Declarative/AddAesopRules.lean` [Lean 4].

- `bergmannjg__regex:Regex/Compiler/Lemmas/AddState.lean` [Lean 4].

- `intgrah__qdt:Qdt/Lsp/Test/AddRemoveImport.lean` [Lean 4].

- `formal-applied-math__formal-mathfin:MathFin/Risk/Additivity.lean` [Lean].


### `npow` — 5330 matches, 1030 files; 20 returned

Raw response: `.tmp-t004-search/corpus/10.json`.

- `QudeLeap__Lean-QuantumAlg:QuantumAlg/Util/FinPow.lean` [Lean 4].

- `leanprover-community__mathlib4:MathlibTest/BinPow.lean` [Lean 4].

- `CBirkbeck__AINTLIB:projects/HasseWeil/HasseWeil/NTorsion/TorsionPow.lean` [Lean 4].

- `Vilin97__lean-pool:LeanPool/LeanQuantumAlg/Util/FinPow.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/NumberTheory/TwoPowAddFifteenPow.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RingTheory/Valuation/SpanPow.lean` [Lean 4].

- `CBirkbeck__AINTLIB:projects/HasseWeil/HasseWeil/NTorsion/TorsionPowStructure.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/NumberTheory/TwoAddSevenPowEqSqIff.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/NumberTheory/TwoComplexityTenPowFive.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0093/library/Unsorry/GpowSumTenPowTwo.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0093/library/Unsorry/GpowSumTenPowSix.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0093/library/Unsorry/GpowSumTenPowTen.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0031/library/Unsorry/GpowDiffTenPowTwo.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0093/library/Unsorry/GpowSumTenPowFour.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0093/library/Unsorry/GpowSumTenPowFive.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0031/library/Unsorry/GpowDiffTenPowSix.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0093/library/Unsorry/GpowSumTenPowNine.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0031/library/Unsorry/GpowDiffTenPowTen.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0036/library/Unsorry/GpowSumSevenPowTwo.lean` [Lean 4].

- `agenticsnz__unsorry:packages/unsorry-archive-0093/library/Unsorry/GpowSumTenPowThree.lean` [Lean 4].


### `additive magma` — 1714 matches, 66 files; 10 returned

Raw response: `.tmp-t004-search/corpus/11.json`.

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L05_RealExpHomo.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L02_OddNotMagma.lean` [Lean 4].

- `Mizar__MML-current:mod_2.miz`.

- `TauCetiProject__TauCeti:TauCeti/Algebra/Star/Basic.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/ULift.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/Center.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/GroupTheory/Finiteness.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Metadata.lean` [Lean 4].

- `Mizar__MML-current:mod_4.miz`.

- `leanprover-community__mathlib4:Mathlib/Algebra/Free.lean` [Lean 4].


### `additive semigroup` — 4523 matches, 233 files; 8 returned

Raw response: `.tmp-t004-search/corpus/12.json`.

- `facebookresearch__atlas-lean:MathlibExt/Combinatorics/Additive/BhSet.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/NumberTheory/NumericalSemigroup/Basic.lean` [Lean 4].

- `jwiegley__category-theory:Instance/Rg.v` [Rocq Prover].

- `TauCetiProject__TauCeti:TauCeti/NumberTheory/NumericalSemigroup/Apery.lean` [Lean 4].

- `TauCetiProject__TauCetiRoadmap:Completed/OneParameterSemigroups/Suggested.lean` [Lean 4].

- `mrdouglasny__markov-semigroups:MarkovSemigroups/Abstract/DirichletForm.lean` [Lean 4].

- `mrdouglasny__markov-semigroups:MarkovSemigroups/DobrushinZegarlinski/EntropyChainRule.lean` [Lean 4].

- `mrdouglasny__markov-semigroups:MarkovSemigroups/Instances/WorkInProgress/EuclideanTests.lean` [Lean 4].


### `additive monoid` — 13691 matches, 867 files; 9 returned

Raw response: `.tmp-t004-search/corpus/13.json`.

- `TauCetiProject__TauCeti:TauCeti/Data/ENat/Monoid.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Analysis/Fredholm/Monoid.lean` [Lean 4].

- `agda__agda-categories:src/Categories/Category/CMonoidEnriched.agda` [Agda].

- `Vilin97__lean-pool:LeanPool/OrderPQ/MonoidHom.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Topology/Algebra/Monoid.lean` [Lean 4].

- `Geoc2022__AlgebraGame:Game/Levels/Monoid.lean` [Lean 4].

- `SamuelSchlesinger__complexitylib:Complexitylib/Circuits/Frontier/AdditiveSweep.lean` [Lean 4].

- `dagurtomas__LeanCondensed:LeanCondensed/Projects/MonoidalLinear.lean` [Lean 4].

- `Geoc2022__AlgebraGame:Game/Levels/Monoid/L01_MulLeft.lean` [Lean 4].


### `semiring additive commutative monoid` — 6554 matches, 129 files; 1 returned

Raw response: `.tmp-t004-search/corpus/14.json`.

- `UniMath__agda-unimath:src/ring-theory/semirings.lagda.md` [Markdown].


### `Magma` — 2156 matches, 234 files; 17 returned

Raw response: `.tmp-t004-search/corpus/15.json`.

- `SAIRcompetition__equational-theories-lean-stage2:judge/JudgeMagma/Magma.lean` [Lean 4].

- `teorth__equational_theories:equational_theories/Magma.lean` [Lean 4].

- `the1lab__1lab:src/Algebra/Magma.lagda.md` [Markdown].

- `teorth__equational_theories:equational_theories/MagmaOp.lean` [Lean].

- `UniMath__UniMath:UniMath/CategoryTheory/Categories/Magma.v` [Rocq Prover].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L09_CRnonIso.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L01_RposMagma.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L04_MulTwoMap.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L05_RealExpHomo.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L02_OddNotMagma.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L07_IdentityUnique.lean` [Lean 4].

- `the1lab__1lab:src/Algebra/Magma/Unital.lagda.md` [Markdown].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L08_IdenityMagmaIso.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma/L06_SubNonAssocitavie.lean` [Lean 4].

- `isabelle-prover__mirror-afp-devel:thys/Abstract_Substitution/Natural_Magma.thy` [Isabelle].

- `hawkrobe__linglib:Linglib/Core/Algebra/FreeCommMagma.lean` [Lean 4].

- `math-xmum__AbstractAlgebra:Game/Levels/Magma.lean` [Lean 4].


### `AddSemigroup` — 269 matches, 78 files; 20 returned

Raw response: `.tmp-t004-search/corpus/16.json`.

- `leanprover-community__mathlib4:Mathlib/Data/Holor.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Tropical/Basic.lean` [Lean].

- `math-comp__math-comp:boot/nmodule.v` [Rocq Prover].

- `leanprover-community__mathlib4:Mathlib/Algebra/Free.lean` [Lean 4].

- `leanprover-community__physlib:Physlib/Units/WithDim/Basic.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Data/Rat/Defs.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/LinearAlgebra/Graded/Shift.lean` [Lean 4].

- `Shreyas4991__Algolean:Algolean/AddWriter/WP.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Basic/Real/Basic.lean` [Lean 4].

- `leanprover-community__mathematics_in_lean:MIL/C08_Hierarchies/S01_Basics.lean` [Lean].

- `m4lvin__lean4-pdl:Pdl/Kleene.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/LinearAlgebra/Graded/LinearMap.lean` [Lean 4].

- `Verified-zkEVM__PolyFun:PolyFun/PFunctor/Free/Cost.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Data/Matrix/DMatrix.lean` [Lean 4].

- `manuelpuebla__amo-lean:Tests/GenericsAudit.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Group/Basic.lean` [Lean 4].

- `fgdorais__algebra4:Algebra/Morphisms.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Group/Monoid.lean` [Lean 4].

- `pitmonticone__LeanInVienna2024:LeanInVienna/C07_Hierarchies/S01_Basics.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Combinatorics/Hindman.lean` [Lean 4].


### `AddMonoid` — 5623 matches, 1399 files; 2 returned

Raw response: `.tmp-t004-search/corpus/17.json`.

- `WuProver__MonomialOrderedPolynomial:MonomialOrderedPolynomial/SortedAddMonoidAlgebra.lean` [Lean 4].

- `vihdzp__combinatorial-games:CombinatorialGames/NatOrdinal/AddMonoidAlgebra.lean` [Lean 4].


### `Semigroup` — 5127 matches, 620 files; 15 returned

Raw response: `.tmp-t004-search/corpus/18.json`.

- `TauCetiProject__TauCeti:TauCeti/Analysis/GradientFlow/EVI/Semigroup.lean` [Lean 4].

- `facebookresearch__atlas-lean:v1/Atlas/BooleanFunctions/code/NoiseSemigroup.lean` [Lean 4].

- `facebookresearch__atlas-lean:v1/merely-true/Atlas/BooleanFunctions/code/NoiseSemigroup.lean` [Lean 4].

- `nikhgarg__EconCSLib:AppliedModelingLib/Queueing/ManyServerServiceSemigroup.lean` [Lean 4].

- `facebookresearch__atlas-lean:v1/Atlas/BooleanFunctions/code/OUSemigroup.lean` [Lean 4].

- `facebookresearch__atlas-lean:v1/merely-true/Atlas/BooleanFunctions/code/OUSemigroup.lean` [Lean 4].

- `mrdouglasny__markov-semigroups:MarkovSemigroups/Matrix/Trotter.lean` [Lean 4].

- `qinz1yang__differential-geometry:DifferentialGeometry/Analysis/Heat/Semigroup/Mass.lean` [Lean 4].

- `qinz1yang__differential-geometry:DifferentialGeometry/Analysis/Heat/Semigroup/Defs.lean` [Lean 4].

- `qinz1yang__differential-geometry:DifferentialGeometry/Analysis/Heat/Kernel/Semigroup.lean` [Lean 4].

- `mrdouglasny__markov-semigroups:MarkovSemigroups/Instances/Torus.lean` [Lean 4].

- `teorth__equational_theories:equational_theories/FreeSemigroup.lean` [Lean].

- `qinz1yang__differential-geometry:DifferentialGeometry/Analysis/Heat/Semigroup/Generator.lean` [Lean 4].

- `mrdouglasny__markov-semigroups:MarkovSemigroups/Matrix/HeatKernel.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Analysis/Semigroups/Basic.lean` [Lean 4].


### `Monoid` — 16231 matches, 2913 files; 20 returned

Raw response: `.tmp-t004-search/corpus/19.json`.

- `acl2__acl2:books/workshops/2013/joosten-van-gastel-schmaltz/books/closedMonoid.lisp` [Common Lisp].

- `TauCetiProject__TauCeti:TauCeti/Data/ENat/Monoid.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Analysis/Fredholm/Monoid.lean` [Lean 4].

- `jwiegley__category-theory:Monad/Monoid.v` [Rocq Prover].

- `Vilin97__lean-pool:LeanPool/OrderPQ/MonoidHom.lean` [Lean 4].

- `Geoc2022__AlgebraGame:Game/Levels/Monoid.lean` [Lean 4].

- `UniMath__UniMath:UniMath/Algebra/AbelianMonoids.v` [Rocq Prover].

- `agda__agda-categories:src/Categories/Object/Monoid.agda` [Agda].

- `agda__cubical:Cubical/Algebra/Monoid.agda` [Agda].

- `Geoc2022__AlgebraGame:Game/Levels/PowMonoid.lean` [Lean 4].

- `the1lab__1lab:src/Algebra/Monoid.lagda.md` [Markdown].

- `Geoc2022__AlgebraGame:Game/MyAlgebra/PowMonoid.lean` [Lean 4].

- `isabelle-prover__mirror-afp-devel:thys/VectorSpace/MonoidSums.thy` [Isabelle].

- `agda__cubical:Cubical/Algebra/CommMonoid.agda` [Agda].

- `UniMath__UniMath:UniMath/Algebra/Free_Monoids_and_Groups.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/SubstitutionSystems/SigmaMonoids.v` [Rocq Prover].

- `isabelle-prover__mirror-isabelle:src/HOL/ex/MonoidGroup.thy` [Isabelle].

- `the1lab__1lab:src/Cat/Monoidal/Base.lagda.md` [Markdown].

- `agda__cubical:Cubical/Algebra/Monoid/Base.agda` [Agda].

- `acl2__acl2:books/workshops/2013/joosten-van-gastel-schmaltz/books/.sys/closedMonoid@useless-runes.lsp` [Common Lisp].


### `NPow` — 178 matches, 41 files; 20 returned

Raw response: `.tmp-t004-search/corpus/20.json`.

- `facebookresearch__atlas-lean:MathlibExt/Analysis/Complex/ZerosOfSumZDivNPowN.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExtTest/Analysis/Complex/ZerosOfSumZDivNPowN.lean` [Lean 4].

- `rocq-prover__stdlib:theories/Numbers/Natural/Abstract/NPow.v` [Rocq Prover].

- `rocq-prover__stdlib:theories/All.v` [Rocq Prover].

- `PierreSenellart__descriptive-complexity:formalize/checks/CodingLint.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Data/BitVec.lean` [Lean 4].

- `kim-em__hex-dev:HexPoly/Instances.lean` [Lean 4].

- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/GroupScheme/MuN.lean` [Lean 4].

- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/ModularCurve/YRho.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Group/Prod.lean` [Lean 4].

- `rocq-prover__stdlib:subcomponents/naturals.v` [Rocq Prover].

- `leanprover-community__mathlib4:Mathlib/Algebra/Ring/FunLike.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Group/Monoid.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Group/FunLike.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Tactic/NormNum/Ordinal.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Order/Filter/Pointwise.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/Algebra/Ring/JacobsonCommutativity.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Data/ZMod/IntUnitsPower.lean` [Lean 4].

- `leanprover-community__mathlib4:Mathlib/Algebra/Group/PowIterate.lean` [Lean 4].

- `lecopivo__SciLean:SciLean.lean` [Lean 4].


### `BinaryOperation` — 111 matches, 70 files; 20 returned

Raw response: `.tmp-t004-search/corpus/21.json`.

- `UniMath__UniMath:UniMath/Algebra/BinaryOperations.v` [Rocq Prover].

- `Verified-zkEVM__VCVio:VCVioTest/MerkleTreeHashForest.lean` [Lean 4].

- `Verified-zkEVM__VCVio:VCVio/CryptoFoundations/MerkleTree/HashForest/Binary.lean` [Lean 4].

- `UniMath__UniMath:UniMath/Algebra/IteratedBinaryOperations.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Algebra/Tests.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Algebra/Matrix.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Algebra/Groups2.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/RealNumbers/Sets.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Algebra/Monoids2.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Algebra/Apartness.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Topology/Topology.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/RealNumbers/Reals.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/NumberSystems/Tests.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Algebra/Archimedean.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/HomologicalAlgebra/KA.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/CategoryTheory/FiveLemma.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/Algebra/Domains_and_Fields.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/CategoryTheory/PreAdditive.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/OrderTheory/Lattice/Bounded.v` [Rocq Prover].

- `UniMath__UniMath:UniMath/SyntheticHomotopyTheory/Test.v` [Rocq Prover].


### `to_additive` — 2299 matches, 363 files; 20 returned

Raw response: `.tmp-t004-search/corpus/22.json`.

- `TauCetiProject__TauCeti:TauCeti/GroupTheory/Rank.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/End.lean` [Lean 4].

- `UniMath__UniMath:UniMath/CategoryTheory/Additive.v` [Rocq Prover].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/Pow.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/GroupTheory/Coset/Pi.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/GroupTheory/Index/Pi.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/Even.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Order/Filter/Group.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/Prod.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Exact/Basic.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/ULift.lean` [Lean 4].

- `facebookresearch__atlas-lean:scripts/dump_mathlib_dependencies.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Data/List/Pair.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/GroupTheory/Perm/Fin.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Topology/Path/Map.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Group/Basic.lean` [Lean 4].

- `leanprover-community__mathlib4:MathlibTest/ToFun.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Order/Filter/PosPart.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/GroupTheory/Index/Map.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Algebra/Torsor/Basic.lean` [Lean].


### `forget₂` — 1498 matches, 286 files; 20 returned

Raw response: `.tmp-t004-search/corpus/23.json`.

- `facebookresearch__atlas-lean:v1/Atlas/NumberTheoryI/code/Ideles.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Topology/Sheaves/Fine.lean` [Lean 4].

- `kbuzzard__ClassFieldTheory:obsolete/_4_DimensionShift.lean` [Lean 4].

- `qinz1yang__differential-geometry:DifferentialGeometry/Topology/Homology/Bockstein.lean` [Lean 4].

- `Vilin97__lean-pool:LeanPool/BrauerGroupNew/FieldCat.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RingTheory/Etale/Weakly.lean` [Lean 4].

- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/Picard/Pic.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RingTheory/Etale/Galois.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Condensed/Light/Free.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RepresentationTheory/Maschke.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/Condensed/TopologicalRings.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RepresentationTheory/AsModule.lean` [Lean 4].

- `facebookresearch__atlas-lean:MathlibExt/AlgebraicGeometry/LogPairs.lean` [Lean 4].

- `sciencraft__LeanCat:CAT_statement/S_0024.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RepresentationTheory/Reduction.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/Topology/Sheaves/Cech/Cup.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RingTheory/Etale/IndEtale.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RepresentationTheory/FDRep/Prod.lean` [Lean 4].

- `TauCetiProject__TauCeti:TauCeti/RepresentationTheory/Invariants.lean` [Lean 4].

- `kbuzzard__ClassFieldTheory:obsolete/CyclicGroup.lean` [Lean 4].
