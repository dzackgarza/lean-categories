# #187 / T030 — reuse search for names of limit-shape objects

**Task:** feature 001 T030 only. **Starting revision:**
`c98f0b8225b683cf93afb44876b81510fa3ad10f`. **Pinned Mathlib:**
`7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`. **Search date:** 2026-12-02.

**Publication status (local note):** this is the complete issue-comment candidate, preserved because no
writable GitHub-comment mechanism is available in this session. The connected-repository read of
[#187 comments](https://github.com/dzackgarza/lean-categories/issues/187) still returned an empty
list. Thus T030's `gh issue view 187 --comments` acceptance is **not met**, its task checkbox stays
unchecked, and T031 has not been started. No `LimitEntry.objectNames`, registry row, issue-tree, or
tracked Lean source edit is part of this record.

## Bounded conclusion

The required per-shape object labels already exist in Mathlib and are reusable:

| Shape or projection | Reusable labels / owner |
| --- | --- |
| `WalkingPair` | `WalkingPair.left`, `WalkingPair.right` |
| `WalkingCospan` | `WalkingCospan.left`, `WalkingCospan.right`, `WalkingCospan.one` |
| `WalkingSpan` | `WalkingSpan.left`, `WalkingSpan.right`, `WalkingSpan.zero` |
| `WalkingParallelPair` | `WalkingParallelPair.zero`, `WalkingParallelPair.one` |
| `Fan.proj` | `CategoryTheory.Limits.Fan.proj p j = p.π.app (Discrete.mk j)` |

No reusable registry-level `objectNames` field or package appeared in the searched local/corpus or
supplementary web slices. Loogle and the official declaration documentation establish the owners
above, not a registry-field absence. This is a **bounded observation, not a claim that no such thing
exists anywhere**. In particular, the literal corpus query `Limits.Fan.proj`
missed while the shorter `Fan.proj` query found the exact owner; local `#check` and Loogle also
found it. Neither zero-hit query is evidence that the declaration does not exist.

This conclusion supplies research D11's reuse input only. It does not implement T031.

## 1. Local pinned source and `#find`

Local commands were `rg` searches in `LeanCategories/` and the pinned
`.lake/packages/mathlib/Mathlib/` tree. A disposable probe, `.tmp-t030-search/Find.lean`, was run as

```text
lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true \
  .tmp-t030-search/Find.lean > .tmp-t030-search/find.log 2>&1
```

under Lean `4.37.0-rc1`; it exited 0. Its only diagnostics were the disposable file's module-header
and `#`-command linter warnings. `#find` searches result types, not field names, so the exact
projection was also checked with `#check`.

| Query / surface | Exact result |
| --- | --- |
| `WalkingPair`, local source | `BinaryProducts/WalkingPair.lean:36-39`: inductive with constructors `left`, `right`. |
| `#find WalkingPair` | Returned `WalkingPair.right`, `WalkingPair.ofNat`, `WalkingPair.left`, and `instInhabitedWalkingPair.default`; `#check` confirmed both constructors. |
| `WalkingCospan`, local source | `Pullback/Cospan.lean:48-64`: `WalkingCospan = WidePullbackShape WalkingPair`; `left = some WalkingPair.left`, `right = some WalkingPair.right`, `one = none`. |
| `#find WalkingCospan` | Returned exactly `WalkingCospan.right`, `WalkingCospan.one`, and `WalkingCospan.left`; `#check` confirmed all three. |
| `WalkingSpan`, local source | The `to_dual` declarations at `Pullback/Cospan.lean:44-64` generate `WalkingSpan = WidePushoutShape WalkingPair` and its labels `left`, `right`, `zero`. The official documentation displays these generated declarations explicitly. |
| `#find WalkingSpan` | Returned exactly `WalkingSpan.left`, `WalkingSpan.right`, and `WalkingSpan.zero`; `#check` confirmed all three. |
| `WalkingParallelPair`, local source | `Equalizers.lean:62-65`: inductive with constructors `zero`, `one`. |
| `#find WalkingParallelPair` | Returned `WalkingParallelPair.ofNat`, `.one`, `.zero`, and `instInhabitedWalkingParallelPair.default`; `#check` confirmed both constructors. |
| `Limits.Fan.proj`, local source | `Products.lean:73-74`: `def Fan.proj ... := p.π.app (Discrete.mk j)`, in namespace `CategoryTheory.Limits`. |
| `#check Fan.proj` | `{β : Type w} {C : Type u} [Category C] {f : β → C} (p : Fan f) (j : β) : p.pt ⟶ f j`. |
| `#find Fan.proj` | No type-search declaration list. This is not a declaration-name lookup and is not a negative existence result; the preceding `#check`, source hit, Loogle hit, and corpus `Fan.proj` hit establish the owner. |
| `objectNames`, `LimitEntry.objectNames`, local `LeanCategories/` source | No hit at the task revision. This records only that local source search; it assigns no broader interpretation to the miss. |

Full local paths are:

- `.lake/packages/mathlib/Mathlib/CategoryTheory/Limits/Shapes/BinaryProducts/WalkingPair.lean`;
- `.lake/packages/mathlib/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.lean`;
- `.lake/packages/mathlib/Mathlib/CategoryTheory/Limits/Shapes/Equalizers.lean`;
- `.lake/packages/mathlib/Mathlib/CategoryTheory/Limits/Shapes/Products.lean`.

### Official declaration documentation

These are the official Mathlib declaration pages fetched for the search. The live pages may track a
newer Mathlib revision; the local line citations above are the authority for the pinned revision.

- [`CategoryTheory.Limits.WalkingPair`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/BinaryProducts/WalkingPair.html#CategoryTheory.Limits.WalkingPair) — constructors `left` and `right` are shown on the declaration.
- [`CategoryTheory.Limits.WalkingCospan`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingCospan), with [`left`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingCospan.left), [`right`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingCospan.right), and [`one`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingCospan.one).
- [`CategoryTheory.Limits.WalkingSpan`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingSpan), with [`left`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingSpan.left), [`right`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingSpan.right), and [`zero`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Pullback/Cospan.html#CategoryTheory.Limits.WalkingSpan.zero).
- [`CategoryTheory.Limits.WalkingParallelPair`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Equalizers.html#CategoryTheory.Limits.WalkingParallelPair) — constructors `zero` and `one` are shown on the declaration.
- [`CategoryTheory.Limits.Fan.proj`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/CategoryTheory/Limits/Shapes/Products.html#CategoryTheory.Limits.Fan.proj).

## 2. Formalization Corpus

Command template (with each literal query substituted):

```text
python3 scripts/formalization_corpus.py --json search '<query>' \
  > '.tmp-t030-search/corpus-<query>.json'
```

`MatchCount` and `FileCount` describe the complete search response; at most 20 files were returned
for inspection. The appendix lists **every returned file**, including its best-line fields.

| Literal query | MatchCount | FileCount | Returned | Exact relevant hit or bounded miss | Raw JSON |
| --- | ---: | ---: | ---: | --- | --- |
| `WalkingPair` | 261 | 81 | 20 | Mathlib walking-pair uses including `WalkingPair.left/right`; the defining owner is the pinned local source above. First returned file: `leanprover-community__mathlib4:Mathlib.lean:3101`. | `.tmp-t030-search/corpus-WalkingPair.json` |
| `WalkingCospan` | 319 | 82 | 20 | Cospan shapes and uses including `WalkingCospan.left/right`; first returned file `TauCetiProject__TauCeti:TauCeti/Topology/Sheaves/Presheaf.lean:124`. | `.tmp-t030-search/corpus-WalkingCospan.json` |
| `WalkingSpan` | 217 | 63 | 20 | Span shapes and uses including `WalkingSpan.left/right/zero`; first returned file `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/Reedy/Corner.lean:143`. | `.tmp-t030-search/corpus-WalkingSpan.json` |
| `WalkingParallelPair` | 667 | 151 | 20 | Parallel-pair shapes and uses including `.zero/.one`; first returned file `TauCetiProject__TauCeti:TauCeti/RingTheory/Etale/Limits.lean:94`. | `.tmp-t030-search/corpus-WalkingParallelPair.json` |
| `Limits.Fan.proj` | 0 | 0 | 0 | Literal-query miss only; see the successful shorter query. | `.tmp-t030-search/corpus-Limits.Fan.proj.json` |
| `Fan.proj` | 104 | 20 | 20 | **Exact owner:** `leanprover-community__mathlib4:Mathlib/CategoryTheory/Limits/Shapes/Products.lean:73`, `def Fan.proj ...`. Other hits include `Biproducts.lean:185` and `Opposites/Products.lean`, plus unrelated toric-fan `.proj` text. | `.tmp-t030-search/corpus-Fan.proj.json` |
| `objectNames` | 0 | 0 | 0 | Bounded miss in the corpus response. | `.tmp-t030-search/corpus-objectNames.json` |
| `LimitEntry.objectNames` | 0 | 0 | 0 | Bounded miss in the corpus response. | `.tmp-t030-search/corpus-LimitEntry.objectNames.json` |

The original invocation log is `.tmp-t030-search/commands.tsv`, and the original aggregate is
`.tmp-t030-search/summary.tsv`. The additional `Fan.proj` response was saved as a standalone JSON
file after that aggregate was written, so it is present in this complete table and in the appendix
but not in those two original TSV files. `corpus-WalkingPair.txt` preserves a readable rendering of
one response as well.

## 3. Loogle

Loogle was queried by declaration name. Counts below are all declarations returned by Loogle, not
claims that every returned declaration supplies a new object label. The relevant owner-level hits
are stated explicitly.

| Literal query | Result |
| --- | --- |
| `WalkingPair` | `unknown identifier`; Loogle suggested `CategoryTheory.Limits.WalkingPair`. |
| [`CategoryTheory.Limits.WalkingPair`](https://loogle.lean-lang.org/?q=CategoryTheory.Limits.WalkingPair) | 1,938 declarations, including `WalkingPair.left` and `WalkingPair.right`. |
| [`CategoryTheory.Limits.WalkingCospan`](https://loogle.lean-lang.org/?q=CategoryTheory.Limits.WalkingCospan) | 756 declarations, including `WalkingCospan.one`. |
| [`CategoryTheory.Limits.WalkingSpan`](https://loogle.lean-lang.org/?q=CategoryTheory.Limits.WalkingSpan) | 427 declarations, including `WalkingSpan.zero`. |
| [`CategoryTheory.Limits.WalkingParallelPair`](https://loogle.lean-lang.org/?q=CategoryTheory.Limits.WalkingParallelPair) | 1,283 declarations, including `WalkingParallelPair.zero` and `.one`. |
| [`CategoryTheory.Limits.Fan.proj`](https://loogle.lean-lang.org/?q=CategoryTheory.Limits.Fan.proj) | 32 declarations, including the exact `Products.lean` projection owner. |

## 4. LeanSearch and Reservoir: bounded/unavailable surfaces

LeanSearch's published API documentation established `POST /search` with a string-array `query`
field and `num_results`. These are service outcomes, **not empty mathematical search results**.

| Surface and query | Observed result |
| --- | --- |
| `GET https://leansearch.net/search?q=WalkingPair` | HTTP 405 `Method Not Allowed`; the wrong method was not used as a search result. |
| LeanSearch `POST /search`, query `WalkingPair` | HTTP 500 `Internal Server Error`, 2026-12-02T22:39:09Z. |
| LeanSearch `POST /search`, query `WalkingCospan` | HTTP 500 `Internal Server Error`, 2026-12-02T22:39:09Z. |
| LeanSearch `POST /search`, query `WalkingSpan` | HTTP 500 `Internal Server Error`, 2026-12-02T22:39:09Z. |
| LeanSearch `POST /search`, query `WalkingParallelPair` | HTTP 500 `Internal Server Error`, 2026-12-02T22:39:09Z. |
| LeanSearch `POST /search`, query `Limits.Fan.proj` | HTTP 500 `Internal Server Error`, 2026-12-02T22:39:09Z. |
| LeanSearch `POST /search`, query `objectNames` | HTTP 500 `Internal Server Error`, 2026-12-02T22:39:09Z. |
| `GET https://reservoir.lean-lang.org/search?q=WalkingPair` | HTTP 404. This only bounds that URL; it is not evidence that a package does not exist. |

## 5. Supplementary broader-web searches

The handoff preserved the following surface/topic outcomes but not their literal provider query
strings. They are recorded for completeness and **are not used as reproducible negative evidence**.
The reproducible declaration and registry-field evidence is in sections 1–4.

| Surface / preserved formulation | Outcome |
| --- | --- |
| Linkup searches for the required declaration names | Returned the official Mathlib `Products` and `Pullback/Cospan` documentation used above. |
| Ceramic exact-name and `objectNames` searches | No useful results in the searched slices; Linkup supplied the useful documentation hits instead. |
| Web searches for `objectNames` / `LimitEntry.objectNames` PRs | No results. |
| Zulip web search for `objectNames` | No results. |
| Reservoir package web searches for the shape/object-name notions | No results; no package-absence conclusion drawn. |

## 6. Platform and issue-publication boundaries

These are delivery observations, not search misses:

- `gh auth status` reported: “You are not logged into any GitHub hosts.” No credential was invented
  or requested. The connected repository could read issue #187 and its empty comment list, but its
  connector exposes no issue-comment operation, so no comment was posted.
- Platform service discovery was inconsistent: `service: "list"` returned `unknown_service`; the
  no-argument form returned an instruction to call without arguments despite using that same form.
  No trustworthy service list or alternate issue-write route was established.
- The native owner-sdd run is `9f56becf`, work unit `feature-001-t030-issue-187`, route `research`.
  Its execution gate cannot be marked complete while the issue's own acceptance remains unmet.

## Appendix: every returned Formalization Corpus file

The three zero-returned-file queries (`Limits.Fan.proj`, `objectNames`, and
`LimitEntry.objectNames`) have no appendix entries. Repository and path strings below are verbatim
from the saved JSON; best-line values are the response's `BestLineMatch` fields.


### `WalkingPair` — all 20 returned files

- `leanprover-community__mathlib4:Mathlib.lean` — best line(s): 3101.
- `facebookresearch__atlas-lean:v1/Atlas/NumberTheoryI/code/Cor2322.lean` — best line(s): 60.
- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/ModularCurve/YRho.lean` — best line(s): 1317, 1345, 4442, 4471.
- `peabrainiac__lean-catdg:CatDG/Sites/CartSp.lean` — best line(s): 175.
- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/Moduli/Recollement.lean` — best line(s): 412, 464.
- `facebookresearch__atlas-lean:v1/Atlas/NumberTheoryI/code/GroupCohomology.lean` — best line(s): 186.
- `peabrainiac__lean-catdg:CatDG/ForMathlib/Mfld.lean` — best line(s): 358.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/HomotopyExtension.lean` — best line(s): 96, 104.
- `sinhp__HoTTLean:attic/PullbackProofs.lean` — best line(s): 346.
- `facebookresearch__atlas-lean:WantedExt/Topology/DerivedSolidCWHomologyWanted.lean` — best line(s): 357.
- `facebookresearch__atlas-lean:v1/merely-true/Atlas/NumberTheoryI/code/Cor2322.lean` — best line(s): 60.
- `TauCetiProject__TauCeti:TauCeti/Topology/Sheaves/DisjointGluing.lean` — best line(s): 36.
- `TauCetiProject__TauCeti:TauCeti/AlgebraicGeometry/FiniteEtale/Limits.lean` — best line(s): 97.
- `mattrobball__BridgelandStability:BridgelandStability/IntervalCategory/Basic.lean` — best line(s): 281.
- `spitters__CatCrypt-core:CatCryptCore/Category/Cocartesian.lean` — best line(s): 84, 89.
- `leanprover-community__mathlib4:Mathlib/CategoryTheory/Extensive.lean` — best line(s): 99, 373, 406, 419.
- `leanprover-community__mathlib4:Mathlib/AlgebraicGeometry/Limits.lean` — best line(s): 322, 408, 569, 689.
- `peabrainiac__lean-catdg:CatDG/Diffeology/DiffSp.lean` — best line(s): 378.
- `mattrobball__BridgelandStability:BridgelandStability/TStructure/HeartAbelian.lean` — best line(s): 175, 186.
- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Triangulated/Biproduct.lean` — best line(s): 109.

### `WalkingCospan` — all 20 returned files

- `TauCetiProject__TauCeti:TauCeti/Topology/Sheaves/Presheaf.lean` — best line(s): 124.
- `chrisflav__proetale:Proetale/Pro/Generating.lean` — best line(s): 48, 138, 163, 175, 280.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/Reedy/Corner.lean` — best line(s): 294, 307, 965.
- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Sites/EpiMono.lean` — best line(s): 68, 114, 128, 151, 169.
- `sinhp__Poly:Poly/UvPoly/Basic.lean` — best line(s): 86.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/Reedy/Boundary.lean` — best line(s): 345, 354.
- `sinhp__HoTTLean:attic/PullbackProofs.lean` — best line(s): 348.
- `chrisflav__proetale:Proetale/Topology/Coherent/Etale.lean` — best line(s): 47, 111.
- `Vilin97__lean-pool:LeanPool/FactorizationSystems/Orthogonality.lean` — best line(s): 469, 475, 559, 584, 608, 621, 695, 703.
- `chrisflav__proetale:Proetale/Topology/Coherent/Affine.lean` — best line(s): 61.
- `chrisflav__proetale:Proetale/Morphisms/ProAffineEtale.lean` — best line(s): 87.
- `sinhp__LeanFibredCategories:LeanFibredCategories/CartesianLift.lean` — best line(s): 490, 501, 509, 514.
- `TauCetiProject__TauCeti:TauCeti/AlgebraicGeometry/FiniteEtale/Limits.lean` — best line(s): 83.
- `sciencraft__LeanCat:CAT_statement/S_0051.lean` — best line(s): 8.
- `chrisflav__proetale:Proetale/Topology/Comparison/Affine.lean` — best line(s): 136, 255, 645.
- `leanprover-community__mathlib4:Mathlib/CategoryTheory/Extensive.lean` — best line(s): 142, 406, 418.
- `leanprover-community__mathlib4:Mathlib/AlgebraicGeometry/Gluing.lean` — best line(s): 375.
- `fpvandoorn__LeanCourse25:LeanCourse25/Lectures/Lecture23.lean` — best line(s): 376.
- `Vilin97__lean-pool:LeanPool/DirectedTopologyLean4/PushoutAlternative.lean` — best line(s): 46.
- `TauCetiProject__TauCeti:TauCeti/Topology/Sheaves/KSheaf/OfPresheaf.lean` — best line(s): 408.

### `WalkingSpan` — all 20 returned files

- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/Reedy/Corner.lean` — best line(s): 143, 157, 857.
- `facebookresearch__atlas-lean:MathlibExt/AlgebraicGeometry/IgusaScheme.lean` — best line(s): 332, 369.
- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/Moduli/Recollement.lean` — best line(s): 406, 420, 425, 438, 454, 460, 467.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/Reedy/Boundary.lean` — best line(s): 325, 335.
- `TauCetiProject__TauCeti:TauCeti/AlgebraicGeometry/Gluing/Pushout.lean` — best line(s): 98, 104, 110.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/HomotopyExtension.lean` — best line(s): 53, 83, 88.
- `facebookresearch__atlas-lean:MathlibExt/AlgebraicGeometry/Curve/GluedCharts.lean` — best line(s): 201, 250, 268, 461, 495.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/Limits/Shapes/Cofiber.lean` — best line(s): 44, 55, 63, 79, 85.
- `TauCetiProject__TauCeti:TauCeti/Topology/Category/TopCat/Pushout.lean` — best line(s): 329.
- `leanprover-community__mathlib4:Mathlib/AlgebraicGeometry/Limits.lean` — best line(s): 696.
- `qinz1yang__differential-geometry:DifferentialGeometry/Topology/Category/TopCat/PushoutClosedEmbedding.lean` — best line(s): 26.
- `CBirkbeck__AINTLIB:projects/ModularCurves/ModularCurves/ForMathlib/FiniteEtaleGalois.lean` — best line(s): 240.
- `Vilin97__lean-pool:LeanPool/DirectedTopologyLean4/PushoutAlternative.lean` — best line(s): 43.
- `TauCetiProject__TauCeti:TauCeti/Topology/Category/TopPair/Quotient.lean` — best line(s): 121, 153.
- `Vilin97__lean-pool:LeanPool/WhiteheadTheorem/Shapes/Pushout.lean` — best line(s): 45, 57, 252.
- `TauCetiProject__TauCeti:TauCeti/AlgebraicGeometry/Scheme/LocallyDirected.lean` — best line(s): 231.
- `leanprover-community__mathlib4:Mathlib/CategoryTheory/Limits/Comma.lean` — best line(s): 349.
- `facebookresearch__atlas-lean:MathlibExt/AlgebraicTopology/NativeMotiveGenerators.lean` — best line(s): 119, 130.
- `leanprover-community__mathlib4:Mathlib/AlgebraicGeometry/LimitsOver.lean` — best line(s): 62.
- `leanprover-community__mathlib4:Mathlib/RingTheory/RingHomProperties.lean` — best line(s): 169.

### `WalkingParallelPair` — all 20 returned files

- `TauCetiProject__TauCeti:TauCeti/RingTheory/Etale/Limits.lean` — best line(s): 94.
- `TauCetiProject__TauCeti:TauCeti/KnotTheory/Khovanov/Reduced.lean` — best line(s): 353.
- `chrisflav__proetale:Proetale/Algebra/Etale.lean` — best line(s): 56.
- `leanprover-community__mathlib4:Mathlib/Topology/Gluing.lean` — best line(s): 145.
- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Sites/Homology.lean` — best line(s): 141.
- `mattrobball__BridgelandStability:BridgelandStability/QuasiAbelian/Basic.lean` — best line(s): 131, 155, 161, 209, 222.
- `TauCetiProject__TauCeti:TauCeti/AlgebraicTopology/Singular/Triple.lean` — best line(s): 200.
- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Exact/Bicartesian.lean` — best line(s): 179.
- `TauCetiProject__TauCeti:TauCeti/Topology/Sheaves/Cech/Supports.lean` — best line(s): 201.
- `chrisflav__proetale:Proetale/Topology/Coherent/Etale.lean` — best line(s): 47.
- `mattrobball__BridgelandStability:BridgelandStability/Deformation/Pullback.lean` — best line(s): 93, 237, 287, 332, 378, 442, 623.
- `facebookresearch__atlas-lean:MathlibExt/AlgebraicGeometry/Modules/WedgeVec.lean` — best line(s): 150.
- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Injective/Envelope.lean` — best line(s): 172.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/ExactCategory/Basic.lean` — best line(s): 189.
- `facebookresearch__atlas-lean:MathlibExt/CategoryTheory/Action/Coinvariants.lean` — best line(s): 647.
- `TauCetiProject__TauCeti:TauCeti/Algebra/Category/ModuleCat/Colimits.lean` — best line(s): 187.
- `facebookresearch__atlas-lean:MathlibExt/Algebra/Homology/TensorHomologyDesc.lean` — best line(s): 131.
- `TauCetiProject__TauCeti:TauCeti/Algebra/Homology/ShortComplex/Splice.lean` — best line(s): 110.
- `TauCetiProject__TauCeti:TauCeti/CategoryTheory/Abelian/LeftDerived.lean` — best line(s): 184.
- `TauCetiProject__TauCeti:TauCeti/AlgebraicTopology/Singular/Relative.lean` — best line(s): 478.

### `Fan.proj` — all 20 returned files

- `TauCetiProject__TauCeti:TauCeti/Algebra/Category/ModuleCat/Tower/Pi.lean` — best line(s): 122.
- `TauCetiProject__TauCeti:TauCeti/Algebra/Category/GradedModuleCat/Abelian.lean` — best line(s): 247.
- `TauCetiProject__TauCeti:TauCeti/RepresentationTheory/Continuous/TopRep/Products.lean` — best line(s): 133.
- `leanprover-community__mathlib4:Mathlib/CategoryTheory/Limits/Shapes/Products.lean` — best line(s): 73.
- `leanprover-community__mathlib4:Mathlib/CategoryTheory/Limits/Shapes/Biproducts.lean` — best line(s): 185.
- `leanprover-community__mathlib4:Mathlib/CategoryTheory/Limits/Shapes/Opposites/Products.lean` — best line(s): 141, 225.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Algebraic/Fan/StarSubdivision.lean` — best line(s): 36.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Algebraic/Fan/ProjectiveSpace/Proj.lean` — best line(s): 50.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Algebraic/Fan/ProjectiveSpace/Basic.lean` — best line(s): 43.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Fan/ProjectiveSpace/Compact.lean` — best line(s): 14.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Fan/Comparison/SchemePoints.lean` — best line(s): 188.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Fan/ProjectiveSpace/Manifold.lean` — best line(s): 55, 69, 114, 130.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Examples/ProjectiveLine/Atlas.lean` — best line(s): 319, 326.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Fan/ProjectiveSpace/Transition.lean` — best line(s): 43, 60, 68, 111, 120, 130, 163, 179.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Fan/Comparison/ProjectiveSpace.lean` — best line(s): 17, 41.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Fan/ProjectiveSpace/Comparison.lean` — best line(s): 52, 58, 65, 82, 88, 112, 130, 151, 170, 196, 265, 284, 299, 316, 334, 350, 363, 385.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Algebraic/Fan/ProjectiveSpace/Coordinates.lean` — best line(s): 110.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Examples/ProjectiveLine/OnePoint.lean` — best line(s): 43, 147.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Analytic/Examples/ProjectiveLine/Holomorphic.lean` — best line(s): 236, 252.
- `TauCetiProject__TauCeti:TauCeti/Geometry/Toric/Algebraic/Examples/AffinePlane/ProjectiveDirection.lean` — best line(s): 31.
