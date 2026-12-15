# Tasks: Catalogue inputs for the computer-algebra roadmap

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[data-model.md](data-model.md), [contracts/registry-additions.md](contracts/registry-additions.md)

**Tests**: required. Each task's acceptance is assertions in the named test module, through the
registered declarations (constitution E2).

Paths are relative to `LeanCategories/`, except `justfile`, `scripts/` and `.gitignore` at the
repository root. `Sem/` is `Catalogue/Semantics/`. `Reg/` is `Catalogue/Registry/`.

## Format: `[ID] [P?] [Story] Description`

Each task names its issue, its files, its acceptance and the kernel task that consumes it (the
lean-cas-dsl task list, "Upstream tasks").

The check of a search task is `gh issue view <issue> --comments`: the record names each query,
each surface and each hit (constitution M8). The check of every other task is `just loop` (T001)
on its changed modules and on the test module of its acceptance; the task is done when that check
passes and its acceptance holds. Its inputs are T001, the search task of its issue and the tasks
that it names.

## Execution order

Use the [repository-wide Spec Kit execution order](../002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
under constitution M11. The task IDs here are the implementation units and their checkboxes
own completion. The phase headings group related requirements, not a competing scheduler.
Do the exact prerequisites of the selected task first, in their owning features. Definitions
precede independent proof work, including across features. The phase headings retain the kernel consumer IDs for traceability; their numbering is not a
second schedule. Run each issue's source/reuse search before its declaration task;
for the complaint obligations of FR-047–FR-052, use the existing task as the
implementation owner and record the M8 source/reuse search in its named issue.
Where a complaint has no separate issue, use the existing catalogue roadmap #4
as its issue record, identifying the exact complaint and task ID in the comment.
This is not a separate implementation unit. #212–#225
include that search in their own task. Every declaration task adds its modules to
`LeanCategories/All.lean`, passes tier 1 and receives independent review (M10).

The [initial finite mathematical interface](spec.md#mathematical-interfaces-of-the-category-versions)
is owned by T089 and its exact prerequisites T012 and the membership, extent,
transpose and membership-comparison declarations and corresponding registry
fields of T013. The two Groundwork rows of the
[repository-wide order](../002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
govern execution under M11; they are not new mathematical hypotheses.
T089 starts after T013 has passed its full acceptance, including direct/inverse
image and their adjunction; a subset of the T013 implementation is not sufficient. The later cyclic property refinement and
rank-one cover belong to T075, not to the initial finite contract release.
The ordinary construction interfaces in the same spec section supply acceptance
at the named existing owner tasks, including those in features 005, 007 and 009.
- [ ] T089 (FR-054): implement the initial finite mathematical interface at its
  existing mathematical owners, before the first contract release. Search every
  definition and proof under M8, with the record in #191 for predicate/extent
  interfaces and #4 for the remaining catalogue interfaces, and source comparison
  under M2. Consumer: leaf-contracts T021 (initial forms) and T019, cas-dsl T002–T004. Reuse T012–T013 for the exact needed predicate/extent
  routes; do not duplicate their registry rows. In
  `Sem/Foundation/Objects.lean` and `Morphisms.lean`, expose Symbols
  (strings), its literal point family and injectivity and infinitude, and the
  exact total single-valued graph map and its defining relation, extensional
  equality, composition, identity and supplied inverse equations. In
  `Sem/Foundation/FiniteSubsetLiterals.lean` and `FiniteObjects.lean`,
  expose the existing Finset literal's actual extent, finite witness, inclusion
  and comparison with its finite presentation. Repair the exact LC-13 binder
  defect of `FiniteSubsetLiterals.literal` here in its actual registered
  category; T079 reuses that repair and checks the remaining inventory. Use
  `Sem/Foundation/Cardinality.lean` and the existing cardinality functor
  for the comparison to ordinary natural cardinality. Register the actual
  typed interfaces without a parallel operation. Check the declarations in
  `Sem/Foundation/FiniteSubsetsTests.lean` and `Sem/Foundation/GraphMapsTests.lean`:
  empty, repeated and arbitrary-length literal input denotes the same
  Finset extent, its inclusion is mono, its actual finite presentation
  compares with the extent and its cardinal is the Finset cardinal. Test membership
  and subset equality through the registered predicate/truth-value routes, proving
  agreement with the Finset presentation for both equal and distinct extents
  and with the characteristic-map graph on finite ambient sets. Prove
  Symbols literal injectivity and infinitude. Check graph evaluation, the
  actual identity map, equality of maps with equal graphs, distinct maps
  with unequal endpoint sizes where appropriate, and composition. Check a
  genuine inverse pair with both inverse equations, and prove that the
  selected map has precisely the supplied total single-valued graph;
  reject missing arguments, conflicting values and false inverse equations
  through their actual hypotheses. Source review and tier 1; full
  registration acceptance and independent review before delivery.

## Phase 1: Setup (fast feedback, logs and timing)

- [X] T001 (feedback extension #248, T342–T348) Add the private tier-1 recipe `loop` to `justfile`: `just loop <module> [modules]`
  builds the imports of each module (`lake build +<Module>:deps`), then elaborates the module
  source afresh with `lake env lean`, through the machine-wide Lean admission mechanism
  (`scripts/lean-admission.sh`, E10/LC-248-D01), in order, and stops at the first error; no
  module is elaborated against an import that is older than its source (kernel
  `CONTRIBUTING.md`, LOOP005). `just test-file` is the public one-file selector: it validates the
  path, takes the same admission slot, applies `LEAN_TEST_TIMEOUT` (default 60s) to the whole
  entry-to-exit interval including lock wait, and reports exit/elapsed/acquisition classification
  (LC-248-E02). Constitution E1, E4. Check: `just loop
  LeanCategories/Catalogue/Registry/OperationBindingTests.lean` finishes under 300 s on the
  research image with the shared cache; after a one-line edit of a module that the test module
  imports, the same command rebuilds that module before it elaborates the test module.
  Consumer: every later task.
- [X] T002 Make `just loop` and `just test` write a durable log of each run to `build-logs/<commit>-<start time>.log`
  in the repository tree, through `scripts/build-timing.sh`. Constitution E6, LC-21. Acceptance:
  after a run, the log holds every elaborated module and its messages. Consumer: every later task.
- [X] T003 Extend the timing record of `scripts/build-timing.sh` with the environment (toolchain,
  Mathlib revision from `lake-manifest.json`, host) and the input (module list), record `just loop`
  runs as well, and track `build-timings/` in Git by removing `/build-timings/` from `.gitignore`;
  update `docs/build-timings.md`. Constitution E7. Acceptance: one committed record per run with
  run, revision, environment and input. The Python regressions, cache preparation and no-sorry scan
  run through the same timing writer; nested generic steps retain their own output and elapsed
  time. Consumer: timing triage (E8).
- [X] T084 [US9] FR-052: import `Sem/Foundation/PowerSetsTests.lean` and
  `Sem/Foundation/FiniteOrdersTests.lean` from `Catalogue.lean` and repair what they then report.
  Files: `Catalogue.lean`, the rows the two modules cover. Decision: research D29. Check: `just
  loop Catalogue/Semantics/Foundation/PowerSetsTests.lean
  Catalogue/Semantics/Foundation/FiniteOrdersTests.lean Catalogue.lean`. Acceptance: both modules
  are in the import closure of `Catalogue.lean`, which `just test` builds; the COMPLAINTS.md entry
  "#95 — two catalogue test modules in `Foundation/` are outside the build" closes with its
  evidence. Consumer: every later task whose
  evidence these modules give.

- [ ] T095 [US8] #4 M9/M11: register the countable integer object and its refinement of the bare
  integer set, so a consumer that needs a checked countable restriction of `obj.sets.integers` has
  an actual mathematical owner rather than a downstream inference. Construct
  `abbrev countableIntegers : CountableSetCat.{0} := CountableSetCat.of ℤ` — the property-only
  object, retaining the bare integer type and its existing `Countable` instance with no chosen
  enumeration — and the type-correct forgetful identification
  `countableIntegersIdentification : (countableSets.forget.toFunctor).obj countableIntegers ≅
  Objects.integers`, by reflexivity as `finiteFinIdentification` does for `Fin n`
  (`Foundation/FiniteObjects.lean:31-55`). Register
  `normalized_registry .object { id := ⟨"obj.countable_sets.integers"⟩,
  category := CategoryId.countableSets, name := "ℤ", declaration := `…countableIntegers,
  refines := some { base := ⟨"obj.sets.integers"⟩,
  route := #[.classifierForget ClassifierId.setsCountable],
  identification := `…countableIntegersIdentification } }`. Ground the pattern in
  `Foundation/Sets.lean` (`CountableSetCat.of`, the `countableSets` classifier,
  `finiteToCountable`) and `Foundation/FiniteObjects.lean`. Record the reproducible M8/LC-09 search
  in [lean-categories#4](https://github.com/dzackgarza/lean-categories/issues/4) with its query,
  search surface and hits, linked to this task.
  **Acceptance**:
  1. **Public registry resolution.** Import the new registration module into
     `Catalogue/Semantics.lean` — the module that `Catalogue.lean:28` imports — so the row is in the
     public surface, and require `obj.countable_sets.integers` to resolve **through
     `LeanCategories.Catalogue`** with its actual declaration, base `obj.sets.integers`, route
     `#[.classifierForget ClassifierId.setsCountable]` and the `Iso.refl` identification. Build
     inclusion alone is not resolution, and no second registry or import mechanism is added.
  2. **Owner-level cardinal computations.** Through the existing `setsCardinality`:
     `(countableSets.forget.toFunctor).obj countableIntegers` has
     `CardinalLiteral.denote .aleph0`, supported by the existing denumerability **and** infinitude
     evidence (`Equiv.intEquivNat`, `Denumerable`, `Infinite`, `Cardinal.mk_int`) — not
     `Countable` alone and not an anonymous enumeration; and
     `(countableSets.forget.toFunctor).obj (Foundation.finiteToCountable.obj
     (Foundation.FiniteObjects.finiteFin 2))` has `CardinalLiteral.denote (.finite 2)` and **never**
     `.aleph0`, with an explicit separating inequality between the two denotations. Evaluating
     cardinals on bare objects or on helper functions instead of those actual forgetful images does
     not satisfy this.
  3. The stronger finite restriction of `Fin n`, including the `fin@2` registration in the larger
     countable domain, is preserved rather than weakened by `finiteToCountable`.
  **Files**: a new `Catalogue/Semantics/Foundation/CountableObjects.lean` (or the owning Foundation
  module), `Catalogue/Semantics.lean`, its native test module.
  **Consumer**: the contract's `specs/001-released-contract-v2:T005` published port for
  `obj.sets.integers`. **After**: T001–T003, T084, T088. This task does not alter T088/#248, T009 or
  T013 and does not complete them.

## Phase 2: #187, names of shape objects (US3, for kernel T123 and T308)

- [X] T030 [US3] #187: record the search (plan.md row #187) in the issue
  ([published record](https://github.com/dzackgarza/lean-categories/issues/187#issuecomment-7364481235);
  delivery evidence `results/issue-187-delivery.md`).
- [X] T031 [US3] #187: add `LimitEntry.objectNames` (`data-model.md` `LimitEntry.objectNames`) and fill it on every limit and colimit row with
  a finite shape. Files: `Reg/Entry.lean`, `Reg/Semantic.lean`, the limit rows. Decision: research
  D11. Acceptance in a new `Reg/LimitShapeNameTests.lean`: the leg at `one` of a pullback is the leg
  at `WalkingCospan.one`; a name outside the shape is refused. Consumer: kernel T308, T048.

## Phase 1.5: Rich feedback for mathematical development (issue #248)

- [ ] T088 [US10] (FR-053) Extend T001's existing loop for #248, without treating its historical checkbox as
  satisfying the new multi-worktree or total-admission obligations. Use the pinned bundled Beam or
  supported CLI as the single development default with real versioned diagnostics and checkpoints;
  combine compatible Lake artifacts without duplicate trees; give all interactive, focused and
  ordinary batch producers one shared admission point whose full entry-to-completion budget and
  diagnostics include lock waits; expose the one-file focused check (native elaboration assertions within that file) with a 60-second default
  and real staged-index/outgoing-ref verification; preserve T001's separate 300-second complete
  dependency check, CI quality gates, shared cache/store lifetimes and agent privacy.
  Reproduce D01/E02 before correction and preserve named declarations for source/reuse checks.
  Record the applicable M8 search in #248.
  Acceptance: all #248 acceptance bullets hold on real shared-worktree producers, including
  actual positive/separating controls, dependent-interface refresh, native profile/check/lint checks,
  one substantive source-derived definition/interface change and proof repair, ordinary batch
  verification and actual fresh dependent results without unnecessary setup or rebuilding.
  Diagnose concrete bottlenecks when they obstruct the workflow; do not add a benchmarking gate.
  Keep feature 002 T128–T131
  obligations and #118/#144/#150/#148/#149/#160/#245 intact. Update this task list, plan,
  quickstart, existing README and agent guidance in place. Complete through native owner-sdd with
  independent non-author M10 review, not from setup, transport success, no-edit timing or
  compilation counts. Files: recipe/coordination/timing code, relevant current Lean definitions,
  native acceptance/probe modules imported in `LeanCategories/All.lean`, existing guidance and
  `docs/evidence/issue-248-fast-rich-feedback/`.

  The detailed execution tasks are **`T342`–`T364` in Phases 51 and 53**; they refine this umbrella
  and are not alternatives to it. Umbrella acceptance is **SC-012**: every FR-053a–FR-053u requirement
  evidenced at the delivered pin by T342–T361, the accepted resident-owner lifecycle delivered by
  T364, integration and delivery at one revision by T362, and reconciliation by T363. This umbrella
  MUST NOT be checked while any of T342–T364 is unchecked.

## Phase 3: #193, one multiplication and one addition (US1, for kernel T131 and T055)

- [X] T004 [US1] #193: run and record in the issue the search of plan.md "Search before
  authoring" (row #193). Acceptance: the record names each query, each surface and each hit.
- [X] T005 [US1] #193: declare `op.magmas.mul` and `op.additive_magmas.add`; make every row of
  monoids, semigroups, groups, semirings, rings and modules a `refines` restriction with its
  agreement theorem; register the structural chain additive monoids → additive semigroups →
  additive magmas → sets and semirings → additive commutative monoids; set
  `fun.additive_groups.to_groups` non-structural; add the negation row at `cat.additive_groups`,
  refined by `op.rings.neg`; add `cell.rings.additive_monoid.routes` (`data-model.md` cells); give
  `cat.magmaswithtwooperations` its two magmas as structural functors. Files:
  `Sem/Algebra/Catalogue/Magmas.lean`, `Sem/Algebra/CatalogueRegistration.lean`,
  `Sem/Algebra/MonoidOperations.lean`, `Sem/Algebra/AdditiveOperations.lean`,
  `Sem/Algebra/Semirings.lean`, `Sem/Algebra/NamedRings.lean`,
  `Sem/Algebra/MonoidOperationAgreement.lean`, `Sem/Algebra/Ports.lean`,
  `Sem/Algebra/ComputationDerivations.lean`. Decision: research D1. Acceptance in
  `Reg/OperationBindingTests.lean`: on $\mathbb{Z}$, `·` resolves to `op.magmas.mul` at
  $U_\times(\mathbb{Z})$ through the restriction chain; no route gives `·` to an additive group;
  `cat.additive_magmas` and `cat.additive_semigroups` reach `cat.sets`. Consumer: kernel T055.

## Phase 4: #200, the cycle through subsets (US1, for kernel T138 and T056)

- [ ] T006 [US1] #200: record the search (plan.md row #200) in the issue.
- [ ] T007 [US1] #200: add the invertible cell `cell.sets.whole_subset.domain` with identity
  components, the theorem that $\mathrm{whole} \circ \mathrm{dom}$ is not isomorphic to the identity
  (witness $\emptyset \subseteq \{0\}$), and the validator rule that each structural cycle carries a
  cell to the identity. Files: `Sem/Foundation/Subsets.lean`, `Reg/Semantic.lean`. Decision:
  research D2. Acceptance in `Reg/RouteSearchCompleteness.lean`: every route from a set to `Sets`
  through `Subobjects(Sets)` is identified with the identity by the one cell; a test cycle with no
  cell is refused. Consumer: kernel T056.

## Phase 5: #185, computation reference of an application (US2, for kernel T121 and T032)

- [ ] T008 [US2] #185: record the search (plan.md row #185) in the issue.
- [ ] T009 [US2] #185: add `ComputationRef.application (object : ObjectId)` resolving to
  `ObjectEntry.application`, and its validation in derivations. Files: `Reg/Computation.lean`,
  `Reg/Semantic.lean`. Decision: research D3; `data-model.md` `ComputationRef.application`. Acceptance in
  `Reg/ComputationProbes.lean`: a derivation with target `obj.sets.polynomials#application` and one
  with it as prerequisite validate; a reference to an object with no application is refused.
  Consumer: kernel T032.

## Phase 6: #183, proof procedures of literal obligations (US2, for kernel T119 and T113)

- [ ] T010 [US2] #183: record the search (plan.md row #183) in the issue.
- [ ] T011 [US2] #183: replace the numeral row `num.sets.fin` by the inclusion
  $\operatorname{Fin} n \hookrightarrow \mathbb N$, the admission `finPoint` and its evidence
  procedure for $k < n$ on `obj.sets.fin` (`data-model.md` `obj.sets.fin` rows, `NumeralEntry`
  docstring); add `GraphLiteralEntry.evidence`, `LiteralEntry.closing` and their procedures; ring
  numerals name none (`data-model.md` `GraphLiteralEntry.evidence`, `LiteralEntry.closing`).
  Files: `Reg/Entry.lean`, `Reg/Semantic.lean`, `Sem/Foundation/Morphisms.lean`,
  `Sem/Foundation/Cardinality.lean`, `Sem/Foundation/FiniteObjects.lean` (the graph-literal and
  literal rows). Decisions: research D4, D24.
  Acceptance in `Sem/EvidenceTests.lean`: the numeral $7$ of $\mathbb{Z}/7$ is accepted and equals
  $0$; the admission of $7$ into `Fin 7` is refuted; `7 < 12` is proved; a graph literal on `Fin 3`
  is settled both ways; a statement with a free variable stays unsettled; no numeral row of the
  snapshot has a proposition parameter. Consumer: kernel T113, T034, T035.

## Phase 7: #191, power-object maps (US2, for kernel T129 and T113)

- [x] T012 [US2] #191: record the search (plan.md row #191) in the issue.
  [Recorded search](https://github.com/dzackgarza/lean-categories/issues/191#issuecomment-7452166072).
- [x] T013 [US2] #191: add morphism rows `mor.sets.member`, `mor.sets.extent`, `mor.sets.image`,
  `mor.sets.inverse_image`, `mor.sets.transpose_at`; the transpose at every stage with its two
  inverse laws, the global transpose as its case $S = 1$; the adjunction of direct and inverse
  image; the theorem `member_extent_contains` relating membership to `fun.subsets.contains`; the fields of
  `PowerObjectEntry` name the rows (`data-model.md` `PowerObjectEntry.member`, `.extent`, `.image`,
  `.inverseImage`, `.transposeAt`). Preserve the image inclusion and factorization with composition
  equation ([#191 image correction](https://github.com/dzackgarza/lean-categories/issues/191#issuecomment-7218925164));
  prove the typed inverse-image membership compatibility and both transpose naturality laws
  ([#191 variance correction](https://github.com/dzackgarza/lean-categories/issues/191#issuecomment-7426405276)).
  Files: `Sem/Foundation/PowerSets.lean`, `Sem/Foundation/Subsets.lean`, `Reg/Entry.lean`,
  `Reg/Semantic.lean`. Decision: research D5. Acceptance in `Sem/FiniteSubsetLiteralTests.lean`:
  retain the five name-resolution assertions and extend the test to elaborate/apply the
  actual resolved constants and retrieve/apply the registered `imagePreimageAdjunction`.
  For $X=\operatorname{Fin}2$, $Y=\operatorname{Fin}1$, constant $f=0$, $A=\{0\}$,
  $B=Y$, check membership of 1 in $A$ is false, its actual selected extent agrees with
  `contains`, $f[A]=Y$, $f^{-1}[B]=X$, and the typed membership law is true on both
  sides whereas direct-image membership reflection is false. Check both transpose inverse
  laws, terminal case, stage and parameter naturality, image-factor composition,
  extent inclusion and comparison, and image-of-whole law by the general checked
  declarations in plan FR-005. Verify image equality of $n\mapsto 2n$ and $n\mapsto-2n$
  by negation and inequality with $n\mapsto2n+1$ by membership/nonmembership of zero,
  as formal mathematics through the generic image, not enumeration or backend acceptance.
  In `Sem/Foundation/PowerSetsTests.lean` retain the direct-image refusals and reject a
  wrong adjunction type and swapped/wrong-signature row. Use the exact schema and types
  in data-model/plan FR-005, including `SemanticEntry.declarations`,
  `totalityDeclarations`, same-category snapshot integrity, ownership of declaration and
  totality checks by the five morphism rows, and all specified signature/refusal conditions.
  Migrate existing callers, retain the independent literal-domain selector tests unchanged,
  and independently review the executable repair before completing T013. Consumer: kernel T113, T035.

## Phase 8: #184, written forms of morphisms and methods (US3, for kernel T120 and T315)

- [ ] T018 [US3] #184: record the search (plan.md row #184) in the issue.
- [ ] T019 [US3] #184: add `NotationForm` and the `notation` field, the projected index and its
  refusals (the single notation field and `NotationForm` in `data-model.md`, including the
  contextual construction patterns required by the later owner tasks);
  declare the forms of absolute value (`mor.sets.complex_abs`), square root,
  cardinality (`meth.cardinality`), image (`mor.sets.direct_image`), coefficient
  (`mor.sets.power_series_coefficient`), derivative and division (`mor.sets.divide`, infix). Files:
  `Reg/Entry.lean`, `Reg/Semantic.lean`, `Sem/Algebra/NumberSystems.lean`,
  `Sem/Algebra/Differentials.lean`, `Sem/Foundation/Cardinality.lean`, `Sem/Foundation/PowerSets.lean`,
  `Sem/Algebra/Calculus.lean`, `Sem/Algebra/Units.lean`. Decision: research D7. Acceptance in `Reg/PresentationProbes.lean`:
  `|x|` at the reals gives the absolute value; `|X|` at finite sets gives the cardinality; a second
  row with one form at one owner is refused; a notation equal to the call form of `name` is
  refused. Consumer: kernel T315, T035, T036, T075.

## Phase 9: #190, binder operations (US2, for kernel T128 and T037)

- [ ] T026 [US2] #190: record the search (plan.md row #190) in the issue.
- [ ] T027 [US2] #190: add `ComputationRef.binder (id : BinderId)` (`data-model.md`
  `ComputationRef.binder`); register the derivations
  `sumOver_eq_sum`, `prodOver_eq_prod`, `realSeriesSum_eq`, `complexSeriesSum_eq`,
  `powerSeriesSum_eq`, `limit_eq`, and the uniqueness of the limit in a Hausdorff space. Files:
  `Reg/Computation.lean`, `Sem/Algebra/FiniteSums.lean`, `Sem/Algebra/Calculus.lean`,
  `Sem/Algebra/Series.lean`, `Sem/Algebra/RealLimits.lean`. Decision: research D3. Acceptance in
  `Reg/BinderProbes.lean`: each of the eight binders is a named family; the six identities
  validate as derivations. Consumer: kernel T037.

## Phase 10: #188, reading rules (US3, for kernel T124 and T036)

- [ ] T024 [US3] #188: record the search (plan.md row #188) in the issue.
- [ ] T025 [US3] #188: add `ReadingEntry` (`data-model.md` `ReadingEntry.source`, `.target`,
  `.map`, `.identification`) and the rows `read.global_point`, `read.carrier`,
  `read.whole_subset`, `read.own_evaluation`. Files: `Reg/Entry.lean`, `Reg/Semantic.lean`,
  `Sem/Foundation/PowerSets.lean`, `Sem/Algebra/Polynomials.lean`. Decision: research D9.
  Acceptance in `Reg/AcceptanceProbes.lean`: $i_0$ and $i_1$ give $\{0\}$ and $\{1\}$; with no
  declared inclusion no reading applies; `p(a)` for $a \in R$ reads at $(R, \mathrm{id}_R)$ with
  `evaluation_own`. Consumer: kernel T036, T059.

## Phase 11: #186, the numeral of additive monoids (US1, for kernel T122 and T034)

- [ ] T014 [US1] #186: record the search (plan.md row #186) in the issue.
- [ ] T015 [US1] #186: add `num.additive_monoids`, the image of the unique map from the zero
  monoid; an additive monoid has no other numeral. File: `Sem/Algebra/AdditiveOperations.lean`.
  Decision: research D6. Acceptance in `Sem/EvidenceTests.lean`: `0` in $\mathbb{Q}^n$ reads as the
  zero vector; `1` in an additive monoid has no numeral row. Consumer: kernel T034.

## Phase 12: #194, numerals of semirings and rings (US1, for kernel T132 and T034)

- [ ] T016 [US1] #194: record the search (plan.md row #194) in the issue.
- [ ] T017 [US1] #194: add `obj.additive_monoids.naturals`, the category
  `cat.additive_monoids_with_one` = `coslice(cat.additive_monoids, obj.additive_monoids.naturals)` with the structural coslice
  forget of `ctor.coslice`, the numeral row there, the functor $S \mapsto (U_+(S), 1)$, and the
  restriction theorems of `num.semirings` and `num.rings` (`Int.cast_natCast`, `Nat.cast_zero`,
  `Nat.cast_one`). Files: `Sem/Algebra/AdditiveOperations.lean`, `Sem/ConstructorRegistration.lean`,
  `Sem/Algebra/Semirings.lean`, `Sem/Algebra/NamedRings.lean`. Decision: research D6. Acceptance in
  `Sem/EvidenceTests.lean`: for every ring $R$ and $k \in \mathbb{N}$ the two numerals agree, as one
  theorem about the family; `cat.coslice_sets` reaches `cat.sets` by the coslice forget. Consumer:
  kernel T034.

## Phase 13: #189, multivariate polynomial rings (US3, for kernel T125 and T036)

- [ ] T020 [US3] #189: record the search (plan.md row #189) in the issue.
- [ ] T021 [US3] #189: add `obj.commutative_rings.mv_polynomials` for a commutative ring and an
  index type, with `refines` to `obj.rings.mv_polynomials` and the comparison to
  `obj.algebras.mv_polynomials`. File: `Sem/Algebra/Polynomials.lean`. Acceptance in
  `Sem/PolynomialContractTests.lean`: Krull dimension applies to $\mathbb{Q}[x, y]$ by its
  registered domain. Consumer: kernel T036.

## Phase 14: #198, Spec, complements of zero, slices (US3, for kernel T136 and T036)

- [ ] T022 [US3] #198: record the search (plan.md row #198) in the issue.
- [ ] T023 [US3] #198: register `ctor.opposite`; the functors Spec on
  `opposite(cat.commutative_rings)` and relative Spec; the presentations of the registered spectra;
  the construction $X \setminus \{0\}$ with inclusion and admission; the slice object from $X$ and
  $X \to Y$; the structural slice forget; the structural fibre inclusion of
  `family.schemes_over_ring`; the written forms `Spec A`, `X ∖ 0`, `X in C/Y`. Files:
  `Catalogue/Constructors.lean`, `Sem/ConstructorRegistration.lean`, `Sem/Algebra/Schemes.lean`,
  `Sem/Algebra/Polynomials.lean`. Decision: research D8. Acceptance in
  `Sem/PolynomialPresentationEvidenceTests.lean`: `obj.schemes_over.spec_polynomials` is the value
  of relative Spec at $K[x]$; `Poly∖0` is the value of the construction; `cat.schemes_over` and
  `cat.schemes_over_ring` reach `cat.schemes`. Consumer: kernel T317, T036, T057.

## Phase 15: #197, refinement along a classifier (US4, for kernel T135 and T057)

- [ ] T032 [US4] #197: record the search (plan.md row #197) in the issue.
- [ ] T033 [US4] #197: add `refineAlong` with its comparison and uniqueness for property
  classifiers, the validator refusal for structure classifiers, `PropertyEntry.evidence`
  (`data-model.md` `PropertyEntry.evidence`), and the
  procedures of the five property rows. Files: `Catalogue/Holds.lean`, `Reg/Entry.lean`,
  `Reg/Semantic.lean`, the property rows. Decision: research D12. Acceptance in
  `Reg/PropertySubcategoryAtomTests.lean`: a ring with a proof of commutativity refines to a
  commutative ring with $p(\tilde{X}) = X$; two refinements of one object coexist with their
  comparison; a refinement row for a structure classifier is refused; `is_finite` is proved for a
  finite literal set and refuted for $\mathbb{N}$. Consumer: kernel T057.

## Phase 16: #199, progressions and subtraction (US1, for kernel T137 and T316)

- [ ] T038 [US1] #199: record the search (plan.md row #199) in the issue.
- [ ] T039 [US1] #199: add the progression, its sections and enumeration, the ellipsis
  proposition with its procedure, `op.additive_groups.sub` (refined by the ring row), and the
  subtraction of $\mathbb{N}$ on $b \le a$ with its admission. File:
  `Sem/Algebra/AdditiveOperations.lean`. Decision: research D15. Acceptance in
  `Sem/FiniteSubsetLiteralTests.lean`: `{1, 3, …}` denotes $\{1 + 2k\}$ with enumeration
  $k \mapsto 1 + 2k$; `{1, 2, 4, …}` is refuted; `2 - 5` in $\mathbb{N}$ is outside the domain.
  Consumer: kernel T316, T068.

## Phase 17: #192, change of values at module morphisms (US4, for kernel T130 and T046)

- [ ] T028 [US4] #192: record the search (plan.md row #192) in the issue.
- [ ] T029 [US4] #192: change the parameter of `fun.bilin_module.change_value`,
  `lift.bilin_module.change_value_restriction`, `fun.quad_module.change_value` and
  `fun.lattice.change_value` to a morphism of `ModuleCat R`; declare the functors
  $\mathbf{Mod}_R \to \mathbf{Cat}$ with `changeValue_id`, `changeValue_comp`. Files:
  `Sem/Modules/Bilinear/Valued/CatalogueRegistration.lean`, `Sem/Modules/Bilinear/Valued/ChangeValueLifts.lean`,
  `Sem/Modules/Quadratic/Valued/CatalogueRegistration.lean`, `Sem/Lattices/Valued/CatalogueRegistration.lean`.
  Decision: research D10. Acceptance in a new `Sem/Modules/Bilinear/Valued/ChangeValueTests.lean`:
  a linear map admitted by `admitLinear` is accepted by all four rows. Consumer: kernel T046.

## Phase 18: #182, choice-producing operations (US2, for kernel T118 and T115)

- [ ] T036 [US2] #182: record the search (plan.md row #182) in the issue.
- [ ] T037 [US2] #182: add `ResultKind` and `ChoiceFibre` (`data-model.md` `OperationEntry.result`,
  `ChoiceFibre.family`, `.admissible`, `.continuation`); declare the fibres of generators,
  bases and free covers; mark `fun.modules.rank` `fixed`; make the fibre inclusions of
  `fam.based_module`, `fam.free_cover` and `fam.coord_indexed` structural. Files: `Reg/Entry.lean`,
  `Reg/Semantic.lean`, `Catalogue/Lift.lean`, `Modules/TruncatedResolutions.lean`,
  `Modules/Bilinear/Valued/Based.lean`, `Sem/Modules/Rank.lean`. Decision: research D14.
  Acceptance in a new `Reg/ChoiceFibreTests.lean`: two distinct bases of $\mathbb{Q}^2$ are both
  admissible points; inspect every registered continuation consuming these fibres, checking
  its actual dependent input and result types against FR-017; exercise the free cover/surjection,
  basis coordinate isomorphism and inverse, coordinate/matrix actions, and cover kernel with
  inclusion, retaining each selected input. Refuse a continuation for a different selected
  basis or cover unless an explicit comparison supplies it. `#print axioms`
  of the rank shows `Classical.choice` and the row is `fixed`. Consumer: kernel T115.

## Phase 19: #196, universal data of the constructors (US4, for kernel T134 and T061)

- [ ] T034 [US4] #196: record the search (plan.md row #196) in the issue.
- [ ] T035 [US4] #196: add `ConstructorRole` and `ConstructorEntry.role` (`data-model.md`
  `ConstructorEntry.role`); declare the data of
  each constructor, with the structural core inclusion and its naturality cell; replace the name
  test of `Reg/Semantic.lean` (core row) by the role. Files: `Reg/Entry.lean`, `Reg/Semantic.lean`,
  `Sem/ConstructorRegistration.lean`. Inputs: T017 and T023. Decision: research D13. Acceptance in
  `Reg/ComparisonProbes.lean`: the validator finds the core row by its role; the seven `cat.core_*`
  categories reach their base; the two routes $\operatorname{Core}(\mathbf{Grp}) \to \mathbf{Mon}$
  agree by the cell. Consumer: kernel T061.

## Phase 20: #195, one category for each kind of order (US5, for kernel T133 and T207)

- [ ] T040 [US5] #195: record the search (plan.md row #195) in the issue, including the search
  for unbounded semilattice categories.
- [ ] T041 [US5] #195: add the categories, functors, cells and operations of plan.md FR-019;
  delete `cat.partially_ordered_sets`, `cat.totally_ordered_sets`, their functors and the second
  definition of $\mathbf{LinOrd} \to \mathbf{PartOrd}$; host the well-order classifier on
  `cat.linear_orders`; make the functors of `cat.enumerated_monotone_sets` structural with their
  cell. Files: `Sem/Foundation/PowerSets.lean`, `Sem/Foundation/CatalogueRegistration.lean`,
  `Foundation/Sets.lean`, `Foundation/WellOrderedSets.lean`,
  `Sem/Foundation/WellOrderedSetsRegistration.lean`, `ForMathlib/Order/Category/`. Decision:
  research D16. Acceptance in a new `Sem/Foundation/OrderTowerTests.lean`: `0 ≤ 1 in FinOrder(5)`
  reads the relation of preorders; $(\mathbb{Z}, \max)$ is a join-semilattice; every pair of
  parallel routes has its cell; `cat.well_ordered_sets` and `cat.enumerated_monotone_sets` reach
  `cat.sets`. Include the order-type action on well-order isomorphisms and the initial-segment ordinal comparison of the ordinary construction interfaces; verify the comparison and reject an arbitrary monotone map as its witness. Consumer: kernel T207.

## Phase 21: #216, the power of cardinals (US8, for kernel T332 and T201)

- [ ] T065 [US8] #216 (FR-033): run and record in the issue the search of plan.md "Search before
  authoring" (row #216); then add the operation `op.cardinals.power` at `cat.cardinals`, declared
  by `Cardinal.power`, with its value $n^m$ on finite cardinals and the theorem
  $|\mathcal{P}(A)| = 2^{|A|}$. File: `Sem/Foundation/Cardinality.lean`. Acceptance in a new
  `Sem/Foundation/CardinalArithmeticTests.lean`: $|\mathcal{P}(A)| = 8$ for a set $A$ with three
  elements through the row; $2^3 = 8$ in `cat.cardinals`; the issue holds the search record. Include the ordered cardinal arithmetic and embedding comparison of the ordinary construction interfaces, with the discrete cardinal invariant retained.
  Consumer: kernel T201.

## Phase 22: #212, a rational approximation of a real number (US8, for kernel T328 and T202)

- [ ] T066 [US8] #212 (FR-034): run and record the search (plan.md row #212); then add the
  `choice` operation `mor.sets.real_approximation` on $\mathbb{R} \times \mathbb{Q}_{>0}$ with its
  `ChoiceFibre` (fibre $(a,\delta)$ with $0<\delta\leq\varepsilon$ and $|x-a|<\delta$,
  admissibility, inhabitation by rational density) and a result retaining
  $x$, $\varepsilon$, $a$, $\delta$. Realize the complex fibre of FR-034 in the
  same module with two rational coordinates and positive selected bound;
  use coordinate density and the complex triangle inequality for inhabitation.
  File:
  `Sem/Algebra/NumberSystems.lean`. Decision: FR-017 (#182). Acceptance in a new
  `Sem/Algebra/NumberSystemsTests.lean`: two distinct rationals within $1/1000$ of $\sqrt{2}$ are
  both admissible points with their positive bounds; $1$ is not admissible for
  $\sqrt{2}$ at $\varepsilon = 1/10$, and a bound above the requested bound is rejected.
  For the complex fibre check both coordinate/value projections and the strict error
  and selected bound inequalities, including a rejected candidate; the issue
  holds the search record. Consumer: kernel T202.

## Phase 23: #215, the square root on ℂ (US8, for kernel T331 and T202)

- [ ] T067 [US8] #215 (FR-035): establish the full A58 definition and proof family
  linked by FR-035; use NumberSystems.lean and the polynomial multiset owner,
  actual nonnegative admission, separate totalized map, principal branch and
  complex-multiset declaration. Preserve the original explicitly selected
  principal value -4↦2i and prove both-root and zero multiplicities, the
  real inverse equations and rejection of negative real inputs. No implicit
  branch selection. Decision: research D21 is the authoritative search record;
  run and record the search at the owning issue and commit under constitution
  M8 and LC-09. The independently fixed statement/proof and native workflow
  acceptance, not author-run tests, establish the result. Consumer: kernel T202.

## Phase 24: #213, the factorization in a unique factorization domain (US8, for kernel T329 and T221)

- [ ] T068 [US8] #213 (FR-036): run and record the search (plan.md row #213); then add the
  morphism `mor.sets.ufd_factorization`: for a unique factorization domain with a normalization
  and $a \neq 0$, the unit $u$ and the multiset `normalizedFactors a` with $a = u \cdot \prod$.
  File: `Sem/Algebra/NamedCommutativeRings.lean`. Inputs: 009 T001 (the category of unique
  factorization domains with a normalization), done at once when it is not on `main`
  (constitution M9). Decision: research D22. Acceptance in a new
  `Sem/Algebra/FactorizationTests.lean`: at $\mathbb{Z}$, $-12$ gives the unit $-1$ and the
  factors $\{2, 2, 3\}$; the product theorem holds for the family; the issue holds the search
  record. Consumer: kernel T221.

## Phase 25: #214, primality in a commutative ring (US8, for kernel T330 and T221)

- [ ] T069 [US8] #214 (FR-037): run and record the search (plan.md row #214); then add the
  predicate `mor.sets.is_prime` $R \to \Omega$ declared by `Prime`, and its procedure at
  $\mathbb{Z}$ through `Int.prime_iff_natAbs_prime` and `mor.sets.nat_is_prime`. File:
  `Sem/Algebra/NamedCommutativeRings.lean`. Acceptance in `Sem/EvidenceTests.lean`: the procedure
  proves that $-7$ is prime and refutes it for $0$ and $1$. Realize FR-037's
  polynomial irreducibility and normalized divisibility gcd at their actual UFD
  owners, including zero as the top associate class and multiplicity-wise minimum
  for nonzero inputs. Test the principal comparison where admitted and a
  nonprincipal generated ideal in $\mathbb Z[x]$ (e.g. $(2,x)$), without
  interpreting divisibility gcd as an ideal generator there. Test the actual
  predicates and comparison declarations. The issue holds the search record.
  Consumer: kernel T221.

## Phase 26: #218, the roots of a polynomial with multiplicity (US8, for kernel T334 and T221)

- [ ] T070 [US8] #218 (FR-038): deliver the complete A44 family referenced
  by FR-038, at Polynomials.lean and the public occurrence-family owner.
  Reuse Polynomial.rootMultiplicity on nonzero polynomials over commutative
  rings; establish finite support before constructing the multiset. Prove its
  count and support equations and integral-domain comparison to Polynomial.roots,
  and the actual occurrence/label/cardinal/fold comparisons. Preserve the
  original (x−1)²(x+2) example with counts 2 and 1; independently establish
  the finite zero-divisor example X²−1 over ℤ/8, with four simple roots,
  and the infinite-support exclusion on (ℚ×ℚ)[X]. Decision: research D21 is
  the authoritative search record; run and record the search at the owning
  issue and commit under constitution M8 and LC-09; the exact proof and
  acceptance are workflow-owned. Consumer: kernel T221.

## Phase 27: #219, the truncation of a power series (US8, for kernel T335 and T221)

- [ ] T071 [US8] #219 (FR-039): run and record the search (plan.md row #219); then add the morphism
  `mor.sets.power_series_truncation` $R[[t]] \to R[[t]]/(t^n)$ declared by the $R$-algebra map
  `Ideal.Quotient.mkₐ R (Ideal.span {X ^ n})`, the identification of its target with
  `PowerSeries.trunc n`, and the written form $\sum_{k<n} a_k t^k + O(t^n)$. File:
  `Sem/Algebra/Series.lean`. Acceptance in a new `Sem/Algebra/SeriesTests.lean`: the truncation at
  $n = 3$ of $\sum_k (k + 1) t^k$ is $1 + 2t + 3t^2 + O(t^3)$; two series with equal coefficients
  below $n$ have equal truncations; the issue holds the search record. Consumer: kernel T221.

## Phase 28: #220, the inclusion of power series rings (US8, for kernel T336 and T221)

- [ ] T072 [US8] #220 (FR-040): run and record the search (plan.md row #220); then add the
  inclusion row `incl.sets.power_series_map` declared by `PowerSeries.map f` for an injective ring
  map $f$, with its injectivity, at `algebraMap ℚ ℝ`. File: `Sem/Algebra/Series.lean`. Acceptance
  in `Sem/Algebra/SeriesTests.lean`: $\mathbb{Q}[[t]] \subseteq \mathbb{R}[[t]]$ is a registered
  inclusion and keeps each coefficient; the issue holds the search record. Consumer: kernel T221.

## Phase 29: #221, invertibility of a matrix (US8, for kernel T337 and T221)

- [ ] T073 [US8] #221 (FR-041): run and record the search (plan.md row #221); then add the
  predicate `mor.sets.matrix_is_unit` $\mathrm{Mat}_n(R) \to \Omega$ declared by `IsUnit`, with
  `Matrix.isUnit_iff_isUnit_det` and the procedure that computes $\det M$ of a closed matrix over
  $\mathbb{Q}$. File: `Sem/Algebra/LinearAlgebra.lean`. Acceptance in `Sem/EvidenceTests.lean`:
  the procedure proves that $\begin{pmatrix} 1 & 2 \\ 3 & 4 \end{pmatrix}$ is a unit of
  $\mathrm{Mat}_2(\mathbb{Q})$ and refutes it for $\begin{pmatrix} 1 & 2 \\ 2 & 4 \end{pmatrix}$;
  the issue holds the search record. Consumer: kernel T221.

## Phase 30: #217, a linear map given by a formula (US8, for kernel T333 and T224)

- [ ] T074 [US8] #217 (FR-042): run and record the search (plan.md row #217); then add the morphism
  row `mor.modules.formula_linear_map` from a function $R^n \to R^m$ and a proof of
  `IsLinearMap`, the procedure that proves linearity for a formula linear in its binders, and the
  relation to the matrix rows by `LinearMap.toMatrix'`. Files: `Sem/Modules/LinearMaps.lean`,
  `Sem/Algebra/LinearAlgebra.lean`. Decision: research D23. Acceptance in
  `Sem/Modules/LinearMapsTests.lean`: $(x, y) \mapsto (x + y, x - y)$ on $\mathbb{Q}^2$ is
  admitted with its kernel $0$ through the kernel row; $(x, y) \mapsto (xy, 0)$ is not admitted;
  also check the selected image and submodule-to-rank composition and the
  finite-cardinal comparisons with the natural matrix-rank and span-dimension
  observations (FR-042), retaining the map and image themselves. The issue
  holds the search record. Consumer: kernel T224.

## Phase 31: #222, the module ℤ/n (US8, for kernel T338 and T224)

- [ ] T075 [US8] #222 (FR-043): run and record the search (plan.md row #222); then add the object
  row `obj.modules.integers_mod` of `cat.modules_r` at $\mathbb{Z}$, `ModuleCat.of ℤ (ZMod n)`,
  with its written form `ℤ/n in Modules(ℤ)` and its underlying set.
  Realize FR-043's full cyclic-property subcategory, forgetful inclusion,
  optional chosen cover, and scalar restriction of the regular quotient
  module with its cyclicity witness. File:
  `Sem/Modules/CatalogueRegistration.lean`. Acceptance in `Sem/Modules/LinearMapsTests.lean`:
  `ℤ/4 in Modules(ℤ)` reads to the row, and $5 \cdot 1 = 1$ in it; check that the quotient
  map gives the actual cyclicity witness, the annihilator and selected
  actions agree with scalar restriction, and the property object does not
  require a chosen generator. The issue holds the search
  record. Consumer: kernel T224.

## Phase 32: #223, the derivative as a linear map (US8, for kernel T339 and T224)

- [ ] T076 [US8] #223 (FR-044): run and record the search (plan.md row #223); then add the morphism
  row `mor.modules.polynomial_derivative` $R[x] \to R[x]$ of $R$-modules, declared by
  `Polynomial.derivative`, with the theorem that its underlying map is
  `mor.sets.polynomial_derivative`. File: `Sem/Algebra/Differentials.lean`. Acceptance in
  `Sem/Modules/LinearMapsTests.lean`: over $\mathbb{Q}$ its kernel through the kernel row is the
  constants; the issue holds the search record. Consumer: kernel T224.

## Phase 33: #224, the enumeration of a denumerable set (US8, for kernel T340 and T250)

- [ ] T077 [US8] #224 (FR-045): run and record the search (plan.md row #224); then add the object
  rows `obj.enumerated_sets.naturals`, `obj.enumerated_sets.integers` and
  `obj.enumerated_sets.rationals` with `Denumerable.ofNat`, the morphism `mor.sets.enumeration_at`
  $k \mapsto X[k]$, and the progressions of FR-018 as objects with their enumeration. File:
  `Sem/Foundation/Catalogue.lean`. Acceptance in a new `Sem/Foundation/EnumeratedSetsTests.lean`:
  the first five terms of $\mathbb{Z}$ are $0, -1, 1, -2, 2$; the progression $\{1, 3, \ldots\}$
  has the term $5$ at $k = 2$; the issue holds the search record. The complete T077
  acceptance also includes the #10 finite-frame and ranking comparisons in the following
  paragraph. Consumer: kernel T250 for the named enumeration; cas-dsl T153 for the #10 interface.

For the later #10 consumer of FR-045, complete the selected standard finite frame, the actual carrier comparison and its inverse, product/residue/singleton rankings and transport using `Modules/TruncatedResolutions.lean`, the existing finite-support equivalence used in `Lattices/Valued/Based.lean`, `Sem/Foundation/Rankings.lean` and the catalogue declarations. The existing BasedModule and Coord routes of FR-017 determine the source carrier; the target is the selected set vector construction. In `Foundation/RankingDataTests.lean` and the selected finite-frame mathematical test owner prove the two inverse compositions and the transported ranking equations; instantiate the finite ZMod(5)^3, integer-square, positive real rank and empty real rank cases of the linked independent source. The real positive-rank non-enumerability follows from the injection of ℝ in its first coordinate; the empty rank uses the unique empty tuple. The new consumer is cas-dsl T153, not a dependency of the existing T250 named enumeration acceptance.

## Phase 34: #225, principal ideals as objects (US8, for kernel T341 and T252)

- [ ] T078 [US8] #225 (FR-046): run and record the search (plan.md row #225); then add the object
  principal-ideal object row using `Ideal.span {a}`, together with the finite-family image and selected free-cover/generator-fibre interfaces of FR-046, with its written form
  `(a)`, and the theorem $\operatorname{Ann}_{\mathbb{Z}}(\mathbb{Z}/4) = (4)$ for
  `fun.modules.annihilator`. File: `Sem/Modules/Operations.lean`. Acceptance in a new
  `Sem/Modules/IdealTests.lean`: `(4)` reads to the principal ideal of $\mathbb{Z}$; the
  annihilator theorem holds; arbitrary finite-family generation, cover evaluation and normalized gcd satisfy the defining image/selection comparisons, including the empty family; the issue holds the search record. Consumer: cas-dsl Ideals@0.

## Phase 35: #203, an ideal as a submodule of the regular module (US7, for kernel T227 and T252)

- [ ] T047 [US7] #203: run and record in the issue the search of plan.md "Search before
  authoring" (row #203). Acceptance: the record names each query, each surface and each hit.
- [ ] T048 [US7] #203 (FR-024): add the structural functor from `cat.ideal_inclusions_r` to `cat.subobjects_modules_r`, $I \mapsto (I \hookrightarrow R)$, from `Ideal R = Submodule R R`. Files: `Sem/Modules/Operations.lean`. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: `cat.ideal_inclusions_r` reaches `cat.sets` through the actual regular-module subobject functor; the core of that preorder compares with `cat.ideals_r`; the functor sends each ideal and inclusion to the actual regular-module mono and square. Consumer: cas-dsl Ideals@0.

## Phase 36: #211, ring operations and the scalar action at every universe (US1, for kernel T146 and T143)

- [ ] T063 [US1] #211: run and record in the issue the search of plan.md "Search before
  authoring" (row #211). Acceptance: the record names each query, each surface and each hit.
- [ ] T064 [US1] #211 (FR-032): declare `NamedRings.add`, `mul`, `neg`, `pow` for `R : Rings.{u}`
  and `Operations.scalarAction` for `R : RingCat.{u}`, `M : ModuleCat.{v} R`, with the rows at that
  generality. Files: `Sem/Algebra/NamedRings.lean`, `Sem/Modules/Operations.lean`. Acceptance in
  `Reg/OperationBindingTests.lean`: `·` on a ring of universe 1 resolves to the ring row, and the
  scalar action of a module of another universe than its ring is the registered one. Consumer:
  kernel T143.

## Phase 37: #201, crystals as a registered category with its underlying set (US7, for kernel T225 and the V3 task of `cat.crystals`)

- [ ] T043 [US7] #201: run and record in the issue the search of plan.md "Search before
  authoring" (row #201). Acceptance: the record names each query, each surface and each hit.
- [ ] T044 [US7] #201 (FR-022): replace the opaque expression of `cat.crystals` by a registered category; add the structural functor row to `cat.sets` declared by `crystalsToSets` (`Exceptional/Mathlib.lean:153`); delete `oport.crystals.sets` and its realization. Files: `Sem/Exceptional/Catalogue.lean`, `Sem/Exceptional/CatalogueRegistration.lean`. Decision: research D20. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: `cat.crystals` reaches `cat.sets`; no opaque port of crystals remains. Consumer: the V3 task of `cat.crystals` (kernel T225).

## Phase 38: #202, the underlying set of a scheme (US7, for kernel T226 and the V3 task of `cat.schemes`)

- [ ] T045 [US7] #202: run and record in the issue the search of plan.md "Search before
  authoring" (row #202). Acceptance: the record names each query, each surface and each hit.
- [ ] T046 [US7] #202 (FR-023): register the category of topological spaces (`TopCat`) with its structural forget to `cat.sets`, and `Scheme.forgetToTop` as the structural row from `cat.schemes`. Files: a new `Sem/Foundation/TopologicalSpaces.lean`, `Sem/Algebra/Schemes.lean`. Inputs: T023. Decision: research D18. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: `cat.schemes` reaches `cat.sets` through the category of topological spaces; `cat.schemes_over` reaches it through the slice forget of #198. Consumer: the V3 task of `cat.schemes` (kernel T226). For the ordinary Top and metric interfaces in spec.md (roadmap #4), establish the actual continuous and nonexpansive maps, with their forgetful actions and identity and composition. Check a noncontinuous map in Top and a distance-expanding map in the metric category are refused by their own hypotheses; do not impose metric data on Top.

## Phase 39: #204, the inclusion of a refinement into its base (US7, for kernel T228 and the V3 task of the first refined category of forms over rings)

- [ ] T049 [US7] #204: run and record in the issue the search of plan.md "Search before
  authoring" (row #204). Acceptance: the record names each query, each surface and each hit.
- [ ] T050 [US7] #204 (FR-025): derive the edge $\mathrm{refine}(B, c) \to B$ in `SemanticState.structuralEdges` (`Reg/Semantic.lean:1680-1693`) and refuse a functor row equal to it in the immediate-functor validation. Files: `Reg/Semantic.lean`. Decision: research D17. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: each of the seven refinement categories has the derived edge to its base; a row that restates one is refused. Consumer: the V3 task of the first refined category of forms over rings (kernel T228).

## Phase 40: #205, the underlying module of a bilinear form (US7, for kernel T229 and the V3 task of `cat.bilin_forms_over_rings`)

- [ ] T051 [US7] #205: run and record in the issue the search of plan.md "Search before
  authoring" (row #205). Acceptance: the record names each query, each surface and each hit.
- [ ] T052 [US7] #205 (FR-026): add the structural functor $(R, M, W, b) \mapsto (R, M)$ from `cat.bilin_forms_over_rings` to `cat.modules_over_rings_ext`. Files: `Sem/FibrationRegistration.lean`. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: the new row is structural and differs from `fun.bilin_forms.values`. Consumer: the V3 task of `cat.bilin_forms_over_rings` (kernel T229).

## Phase 41: #206, the underlying module of a quadratic form (US7, for kernel T230 and the V3 task of `cat.quad_forms_over_rings`)

- [ ] T053 [US7] #206: run and record in the issue the search of plan.md "Search before
  authoring" (row #206). Acceptance: the record names each query, each surface and each hit.
- [ ] T054 [US7] #206 (FR-027): add the structural functor from `cat.quad_forms_over_rings` to `cat.modules_over_rings_ext`. Files: `Sem/QuadFibrationRegistration.lean`. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: the new row is structural and differs from `fun.quad_forms.ring`. Consumer: the V3 task of `cat.quad_forms_over_rings` (kernel T230).

## Phase 42: #207, modules over commutative rings as modules over rings (US7, for kernel T231 and the V3 task of `cat.modules_over_rings_ext`)

- [ ] T055 [US7] #207: run and record in the issue the search of plan.md "Search before
  authoring" (row #207). Acceptance: the record names each query, each surface and each hit.
- [ ] T056 [US7] #207 (FR-028): add the structural functor from `cat.modules_over_rings_ext` to `cat.modules_total` over $\mathbf{CRing} \to \mathbf{Ring}$, acting on maps through `ModuleCat.extendRestrictScalarsAdj`, with the theorem that it commutes with `fun.modules_ext.ring` and `fun.modules.projection`. Files: `Sem/FibrationRegistration.lean`. Decision: research D19. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: `cat.modules_over_rings_ext`, `cat.bilin_forms_over_rings` and `cat.quad_forms_over_rings` reach `cat.sets`; the commuting theorem holds. Consumer: the V3 task of `cat.modules_over_rings_ext` (kernel T231).

## Phase 43: #208, the lattice of a cusp (US7, for kernel T232 and the V3 task of `cat.cusps`)

- [ ] T057 [US7] #208: run and record in the issue the search of plan.md "Search before
  authoring" (row #208). Acceptance: the record names each query, each surface and each hit.
- [ ] T058 [US7] #208 (FR-029): add the structural functor from `cat.cusps` to `cat.integral_lattice`, declared by `CuspObject.lattice` and the embedding of a cusp morphism. Files: `Lattices/Valued/Cusps.lean`. Decision: research D20. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: `cat.cusps` reaches `cat.sets`; the image of $(L, \Gamma)$ is $L$. Consumer: the V3 task of `cat.cusps` (kernel T232).

## Phase 44: #209, definite and indefinite lattices as finite projective lattices (US7, for kernel T233 and the V3 tasks of `cat.definite_lattice` and `cat.indefinite_lattice`)

- [ ] T059 [US7] #209: run and record in the issue the search of plan.md "Search before
  authoring" (row #209). Acceptance: the record names each query, each surface and each hit.
- [ ] T060 [US7] #209 (FR-030): register `definiteForget` and `indefiniteForget` (`Lattices/Valued/DefiniteIndefinite.lean:46`, `:57`) as structural rows into `cat.finite_projective_lattice` at $(\mathbb{Z}, \mathbb{Z})$. Files: `Sem/Lattices/Valued/CatalogueRegistration.lean`. Decision: research D20. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: both categories reach `cat.sets`. Consumer: the V3 tasks of `cat.definite_lattice` and `cat.indefinite_lattice` (kernel T233).

## Phase 45: #210, the inclusions of the finite free, even and unimodular lattice families (US7, for kernel T234 and the V3 tasks of the finite free, even and unimodular lattice families)

- [ ] T061 [US7] #210: run and record in the issue the search of plan.md "Search before
  authoring" (row #210). Acceptance: the record names each query, each surface and each hit.
- [ ] T062 [US7] #210 (FR-031): register the three full-subcategory inclusions (`Lattices/Valued/Arithmetic.lean:40-46`, `ScaleAndEvenness.lean:265`, `MetricDual.lean:166`) as structural rows at the parameters of each family. Files: `Sem/Lattices/Valued/CatalogueRegistration.lean`. Decision: research D20. Acceptance in a new `Reg/ScaffoldingReachTests.lean`: `cat.finite_free_lattice`, `cat.even_lattice` and `cat.unimodular_lattice` reach `cat.sets`. Consumer: the V3 tasks of the finite free, even and unimodular lattice families (kernel T234).

## Phase 46: Catalogue rows in their categorical form (US9, FR-047, FR-048)

- [ ] T079 [US9] Search and record each missing definition and proof in #4 (catalogue rows), #31 (registry validation); acceptance includes the cited M8 search and source comparison. FR-047, FR-048: find every catalogue declaration that takes a bare carrier with an
  instance argument (a binder `(X : Type …) [inst]`) and move it onto an object of the category
  that carries the structure, with its units and operations along the structural routes; confirm
  at the task revision that each row of the COMPLAINTS.md entry "Catalogue rows in violation of
  LC-13, LC-14 and LC-15" is total out of its domain object and repair any that is not. Files:
  plan.md "Catalogue defects recorded in COMPLAINTS.md", rows FR-047 and FR-048. Acceptance in
  `Sem/BinderTests.lean` and `Sem/TotalityProbes.lean`: no catalogue declaration has a bare-carrier
  binder; both entries close with their evidence. T079 uses the LC-13 literal repair T089.

## Phase 47: Membership evidence (US9, FR-049)

- [ ] T080 [US9] Search and record each missing definition and proof in #183 (evidence procedures), #4 (remaining membership evidence); acceptance includes the cited M8 search and source comparison. FR-049 (a), (b): the Pratt-certificate procedure for primes and the unit
  characterizations of research D28. Files: `Sem/Algebra/{Semirings,Units,LinearAlgebra}.lean`.
  Decision: D28. Acceptance in `Sem/EvidenceTests.lean`: $2^{31} - 1$ is proved prime at the default
  recursion depth; $1 + 2x \in (\mathbb Z/4)[x]$, $(u, v) \in M \times N$ for units $u, v$, $i \in \mathbb Z[i]$
  and the transpose of a unit matrix are units; $2x$ is refused over $\mathbb Z$.
- [ ] T081 [US9] Search and record each missing definition and proof in #4 (remaining membership evidence); acceptance includes the cited M8 search and source comparison. FR-049 (c), (d), (e): certified interval bounds for real nonzero values after the
  search of constitution M8, the polynomial expressions and non-injective images of research D28,
  and the piecewise and removable continuity and smoothness cases. Files:
  `Sem/Algebra/{PolynomialEvidence,LinearAlgebra,Calculus}.lean`. Decision: D28. Acceptance in
  `Sem/EvidenceTests.lean` and `Sem/PolynomialContractTests.lean`: $\pi - 3 \neq 0$;
  $(x^2 + 5) \mapsto \mathbb Z/5$ is nonzero; $(6x^2 + x) \mapsto \mathbb Z/5$ is monic of degree
  $2$; $x \mapsto |x|$ written by cases is continuous; the COMPLAINTS.md entry "Membership evidence
  (LC-18)" closes with its evidence.

## Phase 48: The product of groups (US9, FR-050)

- [ ] T082 [US9] Search and record each missing definition and proof in #91 (product of groups); acceptance includes the cited M8 search and source comparison. FR-050: register `lim.groups.product` with `standardization := diagramIsoPair` and
  `dataConstructor := BinaryFan.mk` from `groupProductFan` and `groupProductIsLimit`. Files:
  `Sem/Limits/Registration.lean`. Acceptance in `Algebra/GroupProductTests.lean`: the product of
  $\mathbb Z/2$ and $\mathbb Z/3$ through the row is $\mathbb Z/2 \times \mathbb Z/3$ with its universal
  property; the COMPLAINTS.md entry closes with its evidence.

## Phase 49: Registry gates (US9, FR-051)

- [ ] T083 [US9] Search and record each missing definition and proof in #31 (registry validation); acceptance includes the cited M8 search and source comparison. FR-051 (d): the totality table of research D27 in `Reg/Totality.lean` and the
  refusal it drives; the gate's docstring states its scope. Files: `Reg/Totality.lean`. Decision:
  D27. Acceptance in `Sem/TotalityProbes.lean`: a row declaring `Polynomial.roots` on all of $R[x]$
  is refused and the registered row on $R[x] \setminus \{0\}$ is accepted.
  Apply the same positive and separating domain check to each of the other five
  FR-051 seed functions, without banning their actual mathematical domains.
- [ ] T085 [US9] Search and record each missing definition and proof in #28 (operation/functor registry; retain #78 provenance); acceptance includes the cited M8 search and source comparison. FR-051 (b): `obj.sets.units` and `mor.sets.units_inverse` cite their
  identifications with the units functor (`data-model.md` `ObjectFunctorPresentation`). Files:
  `Reg/Entry.lean`, `Sem/Algebra/Units.lean`. Decision: D26. Acceptance in
  `Sem/UnitInverseTests.lean`: a reader finds the identification of `Units` with the underlying set
  of $(-)^\times(M)$ through the row; the COMPLAINTS.md entry closes with its evidence.
- [ ] T086 [US9] Search and record each missing definition and proof in #28 and #53 (construction and method semantics); acceptance includes the cited M8 search and source comparison. FR-051 (a): $\operatorname{Aut}$ and $\operatorname{Stab}$ as constructions generic in
  the category (`data-model.md` `ConstructionEntry` category parameter); the per-category rows
  become its applications. Files: `Reg/Entry.lean`, `Reg/Semantic.lean`,
  `Sem/Algebra/Automorphisms.lean`. Decision: D25. Acceptance in a new
  `Reg/GenericConstructionTests.lean`: $\operatorname{Aut}_{\mathbf{Grp}}(\mathbb Z/3) \cong \mathbb Z/2$ while
  $\operatorname{Aut}_{\mathbf{Set}}$ of its underlying set is $\mathbf{Sym}(3)$; no structural route
  transports the construction; the COMPLAINTS.md entry closes with its evidence.
- [ ] T087 [US9] Search and record each missing definition and proof in #31 (registry validation); acceptance includes the cited M8 search and source comparison. FR-051 (e): the registration gate of LC-16: the registry refuses an operation,
  method or endofunctor row whose declaration does not take its object in the declared category,
  so that some object of that category lacks the structure that the row uses (constitution M7).
  Files: `Reg/Semantic.lean`. Acceptance in `Sem/TotalityProbes.lean`: a row of `⁻¹` at
  `cat.monoids` is refused and the row at `cat.groups` is accepted; `CONTRIBUTING.md` LC-16 names
  this gate.

## Phase 50: Milestone

- [ ] T042 Run the delivery boundary `just test-ci` on `main` with **all feature-001 tasks landed,
  including Phases 51 and 53 (T342–T364)**; record its log and timing (T002, T003). Acceptance: the
  boundary is green for every file of this feature, and the axiom audit shows no new site over
  FR-053r's **rejection union** — the `LeanCategories`/`CasCatalogue` name-prefix population
  (including `LeanCategories.Tools.*`) plus every module-owned `LeanCategories` declaration, `.recInfo`
  entries included — while the emitted count is taken over the count population. `just test` alone is
  not this boundary. Consumer: the kernel pin of a lean-categories revision that holds the 44 inputs.

## Phase 51: Fast Lean Beam/Lake feedback (T088 umbrella, FR-053a–FR-053h)

This phase refines the `T088` umbrella of Phase 1.5; its tasks keep that umbrella's acceptance in
force and add the concrete implementation and evidence.

Umbrella acceptance for T342–T348: extend T001's loop without treating its historical checkbox as
satisfying the new multi-worktree or total-admission obligations. Use the pinned bundled Beam or
supported CLI as the single development default with real versioned diagnostics and checkpoints;
combine compatible Lake artifacts without duplicate trees; give all interactive, focused and
ordinary batch producers one shared admission point whose full entry-to-completion budget and
diagnostics include lock waits; expose one-file/one-case focused checks with a 60-second default
and real staged-index/outgoing-ref verification; preserve T001's separate 300-second complete
dependency check, CI quality gates, shared cache/store lifetimes and agent privacy. Reproduce
D01/E02 before correction and preserve named declarations for source/reuse checks. All #248
acceptance bullets must hold on real shared-worktree producers, including actual
positive/separating controls, dependent-interface refresh, native profile/check/lint checks, one
substantive source-derived definition/interface change and proof repair, ordinary batch
verification, and single bounded edit-to-result observations of the demonstrated edits (no paired
timing experiment, statistical report or latency target). Keep feature 002 T128–T131
obligations and #118/#144/#150/#148/#149/#160/#245 intact. Complete through native owner-sdd with
independent non-author M10 review, not from setup, transport success, no-edit timing or
compilation counts.

- [X] T342 [US10] #248 FR-053a/FR-053f: add `scripts/beam-loop.sh` (pinned toolchain, `lean-beam`
  doctor, foreground session, inspect/sync/run-at/run-at-handle/run-with/goals/save/refresh/close
  subcommands, stop on exit) and `scripts/setup-beam.sh` (install the upstream `lean-beam` skill
  using bundled paths, report client state, and refuse raw MCP registration because the upstream
  MCP server creates its own runtime outside the shared admission slot; no vendored skill copy).
  Files: `scripts/beam-loop.sh`, `scripts/setup-beam.sh`, `justfile` (`doctor`, `beam`, `check-file`).
  Acceptance: `just doctor` reports pinned toolchain, cache/store, resources and Beam readiness;
  `just beam doctor --json` and `just beam status` run against the actual workspace; setup makes
  the skill visible to the agent harness and reports the supported CLI path, with MCP refused for
  the admission reason above.
  **Delivered as a foreground stop-on-exit session. That lifecycle was rejected by the independent
  plan review and is superseded by T364**, which is unchecked and owns the replacement: T342's checked
  state records only what it actually delivered, the `exec … serve` path at
  `scripts/beam-loop.sh:146` with no release record is not the accepted behaviour, and no part of this
  task is evidence that the resident-owner lifecycle exists.
- [X] T343 [US10] #248 FR-053a/FR-053b/FR-053c/FR-053d: add a small probe/record helper that prints
  versioned JSON results with distinct classes (transport/request, Lean semantic failure, partial
  progress, diagnostic completion, checkpoint eligibility, verification). Demonstrate on a real
  catalogue/registry module and an unchanged importing consumer: declaration/signature/reference
  inspection and successful/failed speculation on an ordinary no-handle path; only where exact
  continuation is useful and supported, `run-at-handle`/`run-with` or `run-with-linear` continuation
  with `lean-beam release` of unneeded handles. Record version invalidation after source edit,
  discard/reacquisition after edit/update/sync/close/restart, save/checkpoint reuse, affected
  importer refresh and a required negative control. Files: `scripts/beam_probe.py` (or equivalent),
  `build-timings/` or
  `docs/` evidence record. Acceptance: recorded command outputs show the real module names,
  versions, goals/diagnostics, one failing and one successful probe, and the unchanged consumer
  result; any exercised handle is released when unneeded and never reused after release or
  invalidation, while no ordinary acceptance path requires continuation; no source contamination
  remains. Recovery records distinguish explicit `workerExited`/`workerCrashed` replies and their
  `error.data.recovery.kind` (`sync`, `newHelper`,
  `newBackend`, `restartWorkspace`) from the stale-sync-only `error.data.recovery_plan`, preserving
  `documentClosing` admission, save-state inspection, failed-request uncertainty and supplied
  `saved`/`operation_response` evidence. A no-reply crash has no inferred kind. Checkpoint records
  also name the full loaded-import trace, `saveImportsChanged` with
  `error.data.changed_imports`/`error.data.unresolved_imports`, preserved artifacts/traces/sync and
  refresh-then-retry, independently of Shake. One successful and one failed probe is not the
  bounded independent-alternative witness: T350 owns that row with at least two position-bound
  alternatives at one accepted version in one elaborated context, sequential in one admitted owner,
  plus their invocations, outcomes, stale-version refusal and resource observations.
  This task's checked state does not include the source/reuse record D-52.11 now names: T357 owns
  that row, and the inspection/speculation rows above are not evidence for it.
- [X] T344 [US10] #248 FR-053e/FR-053f: add `profile`, `imports`, `lint`, `test-commit`, `test-push`
  recipes and reconcile naming with existing `loop`/`test-file`/`test`/`test-ci`. `imports` uses
  `lake shake --explain` without `--fix` by default; `profile` captures Lean profiler/`--profile`
  output; `lint` runs structured linter checks; `test-commit` is focused incremental batch
  verification; `test-push` adds affected importers/independent checks. Files: `justfile`,
  `scripts/build-timing.sh` only if needed. Acceptance: each recipe runs on a real module and
  writes a durable log; `test-ci` remains the full independent gate.
- [X] T345 [US10] #248 FR-053g: record the observed edit-to-result evidence for the demonstrated
  definition/interface edit and proof repair: commands and the actual source, dependency,
  toolchain, platform and effective-option tuple, with the real dependency tuple recorded; cache
  state and independent mutable traces; affected modules rebuilt on tuple change and unchanged
  compatible entries reused; first useful diagnostic, complete interval and final exit status, with
  the unchanged consumer's exact external identity and negative controls. This is not a paired
  timing experiment, statistical report or acceptance threshold (issue #248 excludes those).
  Files: `build-timings/`, `docs/beam-feedback.md`. Acceptance: the evidence names the unchanged
  consumer and negative controls and distinguishes setup from ordinary edit-loop time;
  missing/stale/partial execution is marked as such. Evidence:
  `docs/evidence/issue-248-fast-rich-feedback/acceptance-22b20c24.md` and
  `docs/evidence/issue-248-fast-rich-feedback/runs/`, retained as bounded observations.
- [X] T346 [US10] #248 FR-053h: document co-development with a compatible consumer workspace using
  the same pinned toolchain and shared store conventions, without importing downstream packages or
  making formal gates depend on Beam/runtime artifacts. Files: `docs/beam-feedback.md`,
  `specs/001-catalogue-inputs-for-the-cas/quickstart.md`. Acceptance: a documented command shows
  a changed declaration inspected/checked against a consumer workspace path while `just test-ci`
  remains downstream-independent. Evidence: the actual `lean-cas-dsl-leaf-contracts` consumer at
  revision `1c598685` builds `CasContract` against this worktree through a path dependency on the
  same pin and store, `Build completed successfully (5879 jobs)`, exit 0. Final acceptance also
  requires the exact source/dependency/toolchain/platform/effective-option tuple and independent
  mutable traces, which must not be inferred from that historical successful output alone; its
  `CasContract/InterfaceTests.lean` imports the changed module and checks the registered
  `setsCardinality` functor. The separate `consumer-workspace/` package adds the explicit positive
  and two separating uses (exit 0, 4.1 s first run / 1.09 s warm); the earlier same-workspace module
  at `consumer/Consumer.lean.txt` ran in 1 720 ms.
- [X] T347 [US10] #248: update existing feature 001/002 planning records in place (this spec,
  plan, quickstart, tasks and relevant 002 tasks note) so the working feedback loop is the
  default. Files: this feature's files, `specs/002-foundational-corpus-sweeps/tasks.md` note only
  if needed. Acceptance: records name the real commands and evidence; no duplicate workflow/spec.
- [X] T348 [US10] #248: verify the changed workflow at the current `main` pin, commit by coherent
  units, push the recovery branch, and open a PR whose body contains `Closes #248`. Acceptance:
  pushed branch, open PR with closing text, and recorded command outputs for the demonstrated
  workflow at the merged pin. The delivery gate must be rerun when the Lean/toolchain/dependency
  inputs differ from the recorded run. The earlier Actions-token 403s are retained in
  `docs/evidence/issue-248-fast-rich-feedback/delivery-blocker.md`; the platform connector, not a
  repository setting change, is the PR route. Evidence: `itree/248` at `bd84f484` was pushed and
  PR https://github.com/dzackgarza/lean-categories/pull/249 was opened against `main` with
  `Closes #248`; the final independent review is `aligned` (`final-alignment-review.md`).

Evidence requirements for T347/T348 (analysis U2): `docs/beam-feedback.md` must include command,
revision, host/toolchain, cache state, and exit status for doctor/beam inspection, successful and
failing speculation, version invalidation/refresh, checkpoint/save result, focused batch check, and
the unchanged consumer/negative control. T348 verification is complete only when those outputs and
the PR URL are recorded; push/PR are delivery steps, not substitutes for verification.

## Phase 53: Close the audited #248 acceptance gaps (FR-053i–FR-053u)

This phase executes the Phase 52 design decisions and the FR-053i–FR-053u requirements. It follows
Phase 51 and depends on it: Phase 51 delivered the loop, this phase makes each of the five original
acceptance bullets actually hold at the delivered pin. Each task repairs a concrete finding at its
existing owner. The findings come from two places and a task must cite the right one: the five-criterion
audit of the merged implementation is `.specify/workflows/runs/ea89d0b9/work.md` §15–§20, and the
planning reviews that shaped these tasks are
`.specify/workflows/runs/895a3bba/reviews/7c9dd19b…` (ordering, missing integration task),
`…/993f6e81…` (routing, todo witness, task identity), `…/93517b48…` (owner lifecycle, D01/E02,
matrix, privacy ordering, sandbox), `…/dc0a7c2c…` (subset predicate) and `…/6fd68d5c…` (recursor
predicate). **No task adds a new gate, checker, scheduler, registry or process document**; every task
uses the scripts, recipes and evidence surfaces that already exist. No task rewrites a mathematical
statement, weakens an audit or relaxes an acceptance bullet.

**Execution order is a dependency order, not an ascending-ID order, and it is the same order feature
002 selects** after the already-checked T342–T348:
**T364 → T349–T353 → T354 → T355–T360 → T361 → T362 → T363**, with T354 appearing exactly once:

- **T364 first**, before T349: it replaces the foreground stop-on-exit lifecycle with the resident
  admitted owner, and every later task that observes the owner — T350's inspection matrix, T351's
  status matrix and especially T360's resident-owner witnesses — presupposes that lifecycle. Running
  the witnesses before the task that owns their lifecycle would certify the wrong producer.
- **T349–T353** next, then **T354**, which owns the justfile listing, aliases, private CI
  shared-profile delegation and production-first ordering, README ownership **and the final
  privacy-guard recording**, then **T355–T360** — with **T356** keeping its earlier pre-integration
  evidence pass. T354 sits in that position exactly once, and precedes **T361**.
- **T361** installs the shared hook and records the real `git commit`/`git push`, which must see the
  final justfile.
- **T362** (final integration and delivery at `<rev>`) and **T363** (final record reconciliation) stay
  **after every production edit**.

This same dependency order is written into the repository-wide Groundwork band in
`specs/002-foundational-corpus-sweeps/tasks.md`, which lists **T364 before T349**, so feature 002's
first-unchecked rule selects T364 first rather than T349. No task may be checked on the strength of a
later task's evidence.

Umbrella acceptance for T364 and T349–T362, reconciled by T363: every FR-053i–FR-053u requirement is evidenced at the delivered
toolchain pin with real repository declarations; the five original acceptance bullets of issue #248
hold verbatim; the no-sorry, axiom, vacuity, Mathlib-lint and unused-variable audits stay green;
T001's 300-second dependent check and the 60-second public selector budget are unchanged; the
downstream consumer stays evidence at its own owner and never an input to a definition; feature 002
T128–T131 and #118/#144/#148/#149/#150/#160/#245 are neither duplicated nor undone. Complete through
the native execution workflow with a distinct non-author result review and delivery acceptance —
never from setup, transport success or a green isolated probe.

- [ ] T349 [US10] #248 FR-053i (design D-52.1): install the complete upstream `lean-beam` skill at
  its actual harness path with `scripts/setup-beam.sh`, retain its own check output naming the
  harness, the resolved skill path and the bundle/source identity, and record one real harness-side
  invocation of the pinned workflow on a repository file with the returned document version and
  diagnostics. First inventory existing Lean/LSP skills and older `lean-lsp-mcp` registrations at
  the actual harness. The current inventory names the legacy registration at
  `~/ai/opencode/configs/config_skeleton.json:158-164` and generated `opencode.json:98-104`, four
  dependent agents under `skills/lean4/agents/` using `mcp__lean-lsp__*`, existing project-local
  `.skill/lean-beam`, and absent `~/.config/opencode` and `~/.agents/skills/lean-beam` paths; refresh
  those facts rather than assuming them at delivery. Migrate or disable conflicting registrations
  and dependent instructions at their actual owners, changing the configuration source and
  regenerating through the existing builder rather than only editing generated output. Files:
  `scripts/setup-beam.sh` (only if its discovery is wrong for this harness), the actual harness
  configuration source and dependent agent instructions at their owners, the generated configuration
  only through its builder, and
  `docs/evidence/issue-248-fast-rich-feedback/logs/setup-beam-skill.log`. Acceptance: the skill is
  present where the harness loads it, the invocation is recorded, and the inventory plus rebuild
  proves one supported upstream-CLI default with no active conflicting legacy server or dependent
  `mcp__lean-lsp__*` instructions. A fresh MCP registration is never used to satisfy this task. If
  installation or migration is genuinely blocked, leave FR-053i **open** with the recorded cause.
- [ ] T350 [US10] #248 FR-053j (design D-52.3): record the delivered-pin inspection matrix on a real
  catalogue/registry module: signature with universe parameters and instance context, definitions,
  references, goals, document symbols, workspace symbols, and `todo` classifying holes, sorries,
  errors, code actions and incomplete proofs. Request the supported all-severity diagnostic
  selection wherever warnings or information are in scope, and keep per-severity counts and items
  distinct from readiness. Files: `scripts/beam-loop.sh`, `scripts/beam_probe.py` (or the raw
  envelope), `docs/evidence/issue-248-fast-rich-feedback/runs/`.
  Acceptance is **semantic content, not the presence of an envelope**, recorded from the raw envelope
  (`scripts/beam-loop.sh <op> … > runs/<name>.json`) or from a probe that retains `value`/`contents`/
  `range`: the signature row shows a real declaration's type **with its universe binders and instance
  arguments literally present**; the definitions/references rows name a real module and position, and
  the references row contains **at least one hit whose range lies outside the declaration's own
  range**; the goals row shows hypotheses and a target; the symbols rows return entries; and the
  `todo` row carries a **non-empty classified witness from real repository source**, naming the kind,
  range and file — taken from the source as it is, with no `sorry` and no manufactured hole created to
  populate it — with an empty clean-file result admissible only as an *additional* control. Every row
  records its `revision` and `toolchain`. `save_ready` with zero blocking errors is not acceptance.
  Continuation is not required. Record an ordinary no-handle path; if exact continuation is useful
  and supported, additionally exercise the existing `run-at-handle`/`run-with` or `run-with-linear`
  declarations and `lean-beam release`, release every unneeded handle, and discard/reacquire after
  edit/update/sync/close/restart without reusing a released, consumed or invalidated handle.
  `error.data.recovery_plan` is reserved for the stale-sync/direct-dependency sequence with exact
  workspace root, `target_path` and `save_deps`, executed in order through the owning integration
  with stop-on-first-failure. Worker/backend records for explicit `workerExited`/`workerCrashed` replies instead use
  `error.data.recovery.kind`: `sync` reopens the affected `uri` with current diagnostics; `newHelper` inspects save state before
  a repeated save; `newBackend` records that failed-request completion is not established; and
  `restartWorkspace` stops/releases the owner and confirms cleanup before a new owner is admitted.
  A no-reply crash has no inferred kind: stop the session and confirm cleanup without calling it a
  reported `restartWorkspace`. Retain supplied `saved`/`operation_response` and original error data
  with phase, and preserve `documentClosing` admission if observed; never manufacture it or use a
  recovery hint for automatic replay, rollback or owner/cleanup bypass. Worker loss is tooling,
  never mathematical, failure with no timeout inflation or cache destruction. Record
  `saveUnsupportedSetup` for effective `moreLeanArgs` and for `compiler.postponeCompile`/deferred
  compilation before artifact or Lake-trace changes, with `readiness.reason: "deferredCompilation"`
  where applicable; stop and confirm cleanup, then use ordinary independently built verification
  whenever setup or server-sensitive elaboration could change the result. Checkpoint-import controls
  use the Lake trace of every workspace module in the **loaded import closure**, not only direct
  imports. A changed loaded trace rejects with `saveImportsChanged` and
  `error.data.changed_imports`; an unresolved/unrecorded trace rejects with
  `error.data.unresolved_imports` where known. Either array may be empty and neither is required to
  be non-empty. Preserve `error.data.sync`, prior artifacts and the Lake trace, leave a rejected
  `close-save` document open, then refresh the refused target and retry save without cold
  re-elaboration or racing external builds. Shake and direct-dependency recovery hints do not
  substitute for these checkpoint controls. The retained `runs/t091-save-Cardinality.json` and
  `logs/beam-save-syntax-after-refresh.json` demonstrate the two array polarities and
  `runs/t091-save-Cardinality2.json` the successful retry, but they are reused only under the
  unchanged-input rule of this task; otherwise regenerate by saving a loaded dependency in the same
  owner and then saving its importer to obtain the changed-import refusal. No stale or substituted
  eligible checkpoint is accepted. **Bounded independent-alternative row (FR-053c/FR-053j).** With
  the resident owner already admitted and the real module synced at one accepted version, issue at
  least two independent `run-at` alternatives sequentially, each with its own payload at the same or
  a distinct position, with no `update`/`sync`/`refresh`/`save` between them and no required
  continuation. Bind each by its recorded invocation (file, accepted version, zero-based LSP line,
  UTF-16 character and payload) beside the preceding sync result; do not require the result itself to
  echo version or range. Keep each returned `result.success`, goals/messages and classification, with
  at least one genuine Lean semantic failure and one success. Advance the version by a real edit or
  `update` and re-issue one at the old version: require `contentModified` with
  `error.data.reason: "documentVersionMismatch"` and expected/accepted/current versions. Record the
  process/memory regime from existing surfaces: the owner's admission entry/acquisition/wait and
  held slot, doctor `memory_available_mb`, `disk_available` and `lean|lake|beam-daemon` census before
  and after, one caller interval from first request to last result inside 600,000 ms, and no second
  server, backend or external Lake build. These are observations, not thresholds or a performance
  campaign. A worker error or `documentClosing` refusal during the row voids it and is resolved
  through the supported recovery before re-taking. No recovery plugin, scheduler or cold build per
  valid probe is added. The matrix also records returned semantic traces and per-request timings
  with their actual outcomes and locations — native payload fields where present, otherwise the
  existing probe's `wall_ms`, never substituted by a later build interval.
  **Cooperative-cancellation row.** Under the same resident owner, first retain a successful prior
  checkpoint receipt and its document/version/artifact state. Start a genuine request with a fresh
  caller-selected `BEAM_REQUEST_ID`; the pinned CLI copies that value into the broker request's
  `clientRequestId`, so pass that exact value—not a filename, position, PID, request ordinal, or an
  anonymous/internally generated ID—to the existing `cancel` operation while the request is still
  active. Retain the in-flight invocation and ID, the actual cancellation envelope, and the original
  request's actual terminal envelope/exit status (or, if its caller stops waiting first, that fact
  and the observed transport result); require `cancelled: true` as evidence that the matching active
  request was marked for soft cancellation, not as evidence of interruption, completion, backend
  settlement, or rollback. Separately inspect current worker/session state and document state, and
  compare later checkpoint/source/artifact observations with the pre-cancellation receipt; the
  acknowledgement establishes none of those states and never undoes an already committed checkpoint.
  Do not prescribe a particular terminal outcome: a request that crossed its commit boundary may
  still succeed. Only after these observations, apply the applicable supported recovery above when
  its actual precondition holds; never automatically replay, fabricate process death, claim rollback,
  or present a stale read as recovery. Keep the whole row within the ordinary 600,000 ms maximum,
  with no second owner.
- [ ] T351 [US10] #248 FR-053k (design D-52.2): route every wrapper subcommand through one status
  contract so `check`, `run-at*`, `sync` and `refresh` all return non-zero when the envelope reports
  `success: false` or non-empty blocking diagnostics. Files: `scripts/beam-loop.sh` (its default
  branch currently `exec`s without mapping), `scripts/beam_probe.py`.
  Acceptance is a **4 × 2 matrix**: `check`, `sync`, `refresh` and `run-at` are each recorded in a
  **successful** form (exit 0 on a clean document) and a **failing** form (non-zero on a document with
  blocking errors, from an unselected scratch file named in the record) — no family may be covered by
  another, and a red-only or green-only set is not the matrix. Each row is accepted on the pinned
  serializer's fields: `result.success`, `result.proof_state.goals`,
  `result.diagnostics.counts`/`items` (with each item's `save_blocking`), `readiness.save_ready`,
  `readiness.blocking_error_count`, `readiness.blocking_messages`, and `error.code`/`error.data` for a
  failed envelope — never on exit status or transport success alone. An open goal is distinct from
  semantic success, and neither is batch acceptance. `scripts/beam_probe.py` must either classify
  `sync`/`refresh` on the blocking predicate or be declared **display-only**, with its exit status
  never used as evidence.
- [ ] T352 [US10] #248 FR-053l (design D-52.4): show a failed preparation, certification or
  replacement through `scripts/cache-get.sh` (`adopt`, `seed`) preserving the same certified shared
  entry — marker intact, first diagnostic and non-zero status retained, no store deletion or
  rehydration, no unrelated re-elaboration. Record the actual **source, dependency, toolchain,
  platform and effective-option tuple** used for keyed invalidation, with the real dependency tuple,
  exact external consumer identity and independent mutable traces, and demonstrate an affected
  rebuild when that identity changes and reuse when it is unchanged and compatible. Then evaluate at
  this pin `enableArtifactCache`/`LAKE_ARTIFACT_CACHE`, input-to-output mappings, on-demand/package
  restoration and `restoreAllArtifacts` against the existing store and that external consumer.
  Files: `docs/evidence/issue-248-fast-rich-feedback/logs/`, `docs/beam-feedback.md` (the decision
  record). Acceptance: a recorded failure→reuse pair on the same entry, an affected-rebuild witness
  carrying the full identity and external consumer, plus a measured or concretely-reasoned current-pin
  verdict for each native cache operation. No second cache protocol or second toolchain is introduced.
- [ ] T353 [US10] #248 FR-053m (design D-52.13): record, at this pin, `lake query --json` for a real
  target with its building behaviour documented. Profile that same real expensive declaration,
  retaining elaboration, instance-synthesis and unification observations and reading the actual
  cumulative table as data. Select substantive lints that detect a real defect in the edited
  code and use `lake lint`'s builtin linter selection and `--code-quality` reports in the appropriate
  tier. Consume the per-module counts or per-declaration findings as data, with policy deciding whether
  actual findings fail a gate and exit zero explicitly not implying zero findings. Reject a missing,
  malformed, truncated or incomplete report as invalid evidence, never as zero violations. Do not run
  the entire package custom lint driver merely because a module was selected: the module selector
  narrows builtin lints, not the package's custom driver. The **independent formal check** is the complete
  oracle, not a bare verdict: `judgement: accepted`, **`sandboxed: true`**, successful `check_axioms`
  and `kernel_reports` entries for the relevant target reporting only the permitted axioms as a
  **subset** (a proper subset, or no such axiom at all, is sound and MUST NOT be rejected), and the
  **exact target, source and toolchain identity** of the checked tree retained with the exact local or
  hosted-CI artifact. The retained rc2 replay is `sandboxed: false`, so an unsandboxed replay is
  **supporting evidence only**; a sandbox operational failure is reported as an operational failure,
  never as a Lean rejection. `lake comparator` runs only if a real trusted challenge statement exists
  at its owner, never manufactured to fill the row. Files: `justfile` private recipes (existing),
  `build-timings/`, `docs/evidence/issue-248-fast-rich-feedback/logs/`. Acceptance: one
  machine-readable artifact per operation, cited in `docs/beam-feedback.md`; the lint row records the
  defect-targeted builtin selection and appropriate tier and retains a complete well-formed report, with
  any missing, malformed, truncated or incomplete report failing the row rather than counting as zero
  violations; the formal row satisfies every element of the oracle above; existing repository-specific
  formal audits are preserved without duplication or suppression; no threshold, campaign or statistical
  report.
- [ ] T354 [US10] #248 FR-053u/FR-053e: give the private default listing its `[doc("…")]`
  describing ownership and caller, make every alias of a private recipe private, and state in
  `README.md` the ownership of the build, test and shared-QC logic (which caller owns each tier,
  which recipe delegates to the shared profile). In the private CI recipes, delegate `test-ci` to
  the shared Lean QC profile's actual
  `just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . test-ci`, while retaining the image lock and
  every repository-specific mathematical audit, and order production compilation early before
  expensive engine setup. Do not copy a shared-recipe subset or use a name-only full-gate label.
  **This task also runs the privacy guard last**: because it edits the listing and aliases, it
  asserts the `just` version the guard's `--json` listing requires and re-records `just-privacy.log`
  against the **final** justfile, retaining the exact version identity and exact output; T362
  re-confirms it at the final candidate. Files: `justfile` (listing/alias declarations and private CI
  delegation/ordering only), `README.md`,
  `docs/evidence/issue-248-fast-rich-feedback/just-privacy.log`. Acceptance: the recipe actually
  invokes the shared profile's `test-ci` and preserves all repository audits, with production compiled
  early before expensive engine setup rather than merely documenting those behaviors; `just --list`
  still exposes exactly `test-file` and `check-file`; no non-focused recipe becomes reachable,
  including through an alias; and the guard's recorded output describes this final justfile. If the
  guard genuinely cannot run in the image, the boundary stays **open** and is not recorded as a
  discharge.

- [ ] T355 [US10] #248 FR-053o (design D-52.10): route the agent-facing documents through the public
  selectors — `README.md` (which currently instructs `just cache`/`just build`) and `AGENTS.md` —
  matching the already-reconciled `plan.md`/`quickstart.md`: upstream Beam plus `check-file`/
  `test-file` as the ordinary route, `test-prepare` as the private changed-input owner, no
  unconditional cache prerequisite, other checks at their owners' boundaries. Files: `README.md`,
  `AGENTS.md`. Acceptance: no agent-facing instruction runs, promotes or duplicates a private
  recipe as the ordinary route; no competing process document is introduced.
- [ ] T356 [US10] #248 FR-053p (design D-52.12): make every retained record support its claim or
  relabel it — fill or drop the 0-byte `logs/failed-gate-race.err`, label the replayed downstream
  consumer a replay until T357 re-executes it, replace the stale selector log, correct checkpoint
  provenance to the same save event, and record the export digest and CI conclusions as externally
  verified rather than locally verified. Files: `docs/evidence/issue-248-fast-rich-feedback/`.
  Acceptance: no retained prose outruns its artifact; history is relabelled, never deleted.
- [ ] T357 [US10] #248 FR-053q/FR-053d (design D-52.11): complete the criterion-4 evidence at its owners —
  record the dependent `cardinality_literal` failing control with the rewrite removed,
  make `expectRefused` distinguish a failed evaluation from a goal left open
  (`FiniteSubsetLiteralTests.lean`), correct the `Cardinality.lean` docstring that still names
  `Cardinal.mk_fin` where the proof uses `mk_fintype`, re-execute the downstream
  `lean-cas-dsl-leaf-contracts` consumer so `CasContract.InterfaceTests` is built, not replayed, and
  complete the D-52.11 source/reuse record at the delivered pin: re-confirm the pinned-Mathlib
  declarations in `.lake/packages/mathlib`, re-issue the applicable live formalization-corpus searches
  with their surface and actual results, record the applicable Loogle/LeanSearch/other discovery with
  the surface actually used, open each plausible candidate at its exact repository/commit/path for the
  hypotheses/instances/imports/generality comparison, check candidate signatures through
  `scripts/beam_probe.py run-at`, and record the reuse decision (direct pinned-Mathlib use, no import,
  no port, and no newly authored substitute for the existing registered cardinality notion) and the full intended generality at its owner/category.
  Files: `LeanCategories/Catalogue/Semantics/Foundation/Cardinality.lean` (docstring only),
  `LeanCategories/Catalogue/Semantics/FiniteSubsetLiteralTests.lean`,
  `docs/evidence/issue-248-fast-rich-feedback/`. Acceptance: both statements stay byte-identical to
  `439a47cc`; no `sorry`/`admit`/`native_decide`/axiom is added; the consumer build is recorded at
  its own owner; the source/reuse record names the date, object, surface, exact query, candidates and
  the reason each fails, and the realised generality, re-issues applicable live searches instead of
  quoting earlier counts, and records an unreachable surface as a boundary rather than a negative.
  No statement is rewritten to manufacture an interface change.
- [ ] T358 [US10] #248 FR-053r (design D-52.5, D-52.5a): emit the machine-readable axiom summary over
  the **count** population and prove the two populations and **five controls** with named owners,
  entrypoints and effect order.
  **Populations.** *Rejection* MUST NOT be narrowed: the **union** of (a) the name-prefix population of
  `Tools/AxiomAudit.lean:30-35` (`LeanCategories` or `CasCatalogue`, covering
  `LeanCategories.Tools.*`) and (b) every constant whose **defining module** is a `LeanCategories`
  module, which adds outside-prefix declarations such as `AddSubgroup.Completion`; `.recInfo` entries
  are **included** in rejection because `.recInfo` is a `ConstantInfo` kind, not an exemption, so M3
  stays unqualified. *Count* is a `LeanCategories` module excluding `LeanCategories.Tools.*` and
  `.recInfo` entries — a subset of branch (b) — and that exclusion is a counting rule only. The
  **observed axiom set is taken over the count population**, decoupled from rejection: the rejection
  loop sees the core and tooling, which transiently depend on all three permitted axioms, so observing
  it can never yield an empty or proper set. Neither loop may be narrowed.
  **Core and production owner.** Predicate in `LeanCategories/Tools/AxiomAudit/Core.lean` (imports only
  `Lean.Util.CollectAxioms` and `Lean.Elab.Command`; declares `permitted`, `inRejection`, `inCount`,
  `observedAxioms`, `reject`, `emitSummary`). `LeanCategories/Tools/AxiomAudit.lean` keeps
  `public import LeanCategories.All` and re-exports it; the **production control is the existing
  `_lean-axiom-audit` invocation** (`justfile:329-330`), unchanged and never pruned. No redundant
  `RunnerFull` is added; if one is kept it must carry its own `run_cmd`.
  **Fixtures — every fixture has distinct names, because `RunnerReject` imports all of them into one
  environment and duplicate `NonPermitted`/`Carrier` would collide.** `ContentClean.lean`:
  `theorem cleanDef : True := True.intro`, `theorem cleanTheorem : True := True.intro` → **no axioms**.
  `ContentPropext.lean`: `theorem propextOnly : (True ∧ True) = True := propext ⟨And.left, And.intro
  True.intro⟩` → **`[propext]`**, printed not inferred. `ContentViolating.lean`:
  `axiom NonPermitted : Prop`, `def Carrier : Prop := NonPermitted` → closure of `Carrier`.
  `ContentRecursor.lean` (imports `ContentViolating`): `inductive Wire : Type where | mk : Carrier →
  Wire` → `NonPermitted` in the closures of `Wire`, `Wire.mk` and the genuine generated **`Wire.rec`**.
  `OutsidePrefix.lean`: `axiom OutsideNonPermitted : Prop` and `def outsideCarrier : Prop :=
  OutsideNonPermitted` in the namespace `PublicContract`, so the full names are
  `PublicContract.OutsideNonPermitted` and `PublicContract.outsideCarrier` — outside both prefixes,
  while the module is a content module, so they are rejected **and counted** through the module branch.
  `ToolsViolating.lean` (namespace `LeanCategories.Tools.AxiomControls`):
  `axiom ToolsNonPermitted : Prop` and `def toolsCarrier : Prop := ToolsNonPermitted` — rejected but
  count-excluded. None imported by `LeanCategories/All.lean`; none production source.
  **The negative runner's complete expected membership table**:
  | constant | owning module | kind | axiom closure | in rejection | in count |
  | `NonPermitted` | `ContentViolating` | axiom | `[NonPermitted]` | yes | yes |
  | `Carrier` | `ContentViolating` | def | `[NonPermitted]` | yes | yes |
  | `Wire` | `ContentRecursor` | inductive | `[NonPermitted]` | yes | yes |
  | `Wire.mk` | `ContentRecursor` | constructor | `[NonPermitted]` | yes | yes |
  | **`Wire.rec`** | `ContentRecursor` | **`.recInfo`** | `[NonPermitted]` | **yes (rejected)** | **no (count-excluded)** |
  | `Wire.recOn` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.mk.noConfusion` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire._sizeOf_1` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.mk.sizeOf_spec` | `ContentRecursor` | **theorem** | `[NonPermitted]` | yes | yes |
  | `Wire.noConfusion` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.casesOn` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire._sizeOf_inst` | `ContentRecursor` | instance | `[NonPermitted]` | yes | yes |
  | `Wire.ctorIdx` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `Wire.noConfusionType` | `ContentRecursor` | def | `[NonPermitted]` | yes | yes |
  | `PublicContract.OutsideNonPermitted` | `OutsidePrefix` | axiom | `[OutsideNonPermitted]` | yes | yes |
  | `PublicContract.outsideCarrier` | `OutsidePrefix` | def | `[OutsideNonPermitted]` | yes | yes |
  | `LeanCategories.Tools.AxiomControls.ToolsNonPermitted` | `ToolsViolating` | axiom | `[ToolsNonPermitted]` | yes | **no (count-excluded)** |
  | `LeanCategories.Tools.AxiomControls.toolsCarrier` | `ToolsViolating` | def | `[ToolsNonPermitted]` | yes | **no (count-excluded)** |
  Only `Wire.rec` (`.recInfo`) and the two `Tools.*` entries are excluded from the count; every other
  membership flag is rejected and counted, because those declarations are genuine `.axiomInfo`, `.defnInfo`,
  `.inductInfo`, `.ctorInfo`, `.thmInfo` or instance declarations in the count population. The complete
  twelve-entry `Wire` family is what forces the independent count artifact to be generated in its own
  environment rather than asserted against a prose table.
  **Runners — exact imports, entrypoints, effect order** (imports and re-exports execute nothing, so
  each ends in an explicit `run_cmd`). `RunnerReject.lean` imports only the core plus the four violating
  fixtures and does **count-artifact generation first, which must succeed and write**
  `docs/evidence/issue-248-fast-rich-feedback/axiom-controls/count-artifact-<rev>.json` — every fixture
  constant mapped to owning module, `.recInfo` kind where applicable, and *in rejection* / *in count*
  flags, including `Wire.rec` as rejected and count-excluded — **then `reject` as the final throwing
  action**; the write precedes the throw so the artifact cannot be lost. `RunnerEmpty.lean` (core +
  `ContentClean`) and `RunnerProper.lean` (core + `ContentPropext`) each do `reject` first (passing)
  **then `emitSummary`**. Record `lake build <Module>` and `lake env lean <path>` outcomes **separately
  with expected polarity**: the clean and production runners succeed; `RunnerReject` **fails at
  elaboration** with the thrown report, so a successful build of it is a control failure.
  **Lifetime and full-gate compatibility.** `lakefile.toml` declares
  `defaultTargets = ["LeanCategories"]` with **no `roots`**, so every module under `LeanCategories/` is
  compiled by the default target — and `just test`/`test-ci` builds that target and
  `LeanCategories.All` before the no-sorry, vacuity, Mathlib-lint, unused-variable and axiom audits. A
  module that intentionally fails elaboration can therefore **never** be a permanent inhabitant of this
  tree: it would keep the production gate red. The negative runner cannot be "permanently excluded from
  `All.lean`" either, because the All-module gate is itself a requirement and exclusion by exclusion is
  not a resolution. The fixtures and runners therefore have an explicit **lifetime**:
  (1) they are created as **uncommitted scratch modules** at their named locations, never committed and
  never imported by `LeanCategories/All.lean`;
  (2) each is compiled **individually** with `lake build <FixtureModule>` or `lake build <RunnerModule>`
  — not by the default glob — so the deliberately failing runner never enters a production build;
  (3) each is executed with `lake env lean <RunnerPath>`, and all artifacts are written to
  `docs/evidence/issue-248-fast-rich-feedback/axiom-controls/` (membership table, count artifact,
  failure report, successful summaries, printed `#print axioms` closures, exact commands and exit
  statuses);
  (4) they are then **retired before `just test`/`test-ci`**, leaving the production tree clean of
  intentionally failing modules, so the full gate builds exactly what it built before and stays green
  on the real library.
  Replay is exact, not permanent: re-materialise the same modules from the recorded fixture
  specification (names, declarations, expected closures, import lists, entrypoints) and repeat. No
  second test framework and no lifecycle daemon is introduced, and no module is permanently excluded
  from the library's complete `All.lean` import.

  **Five controls**: (1) full-production complete rejection; (2) rejection/count exclusion via
  `RunnerReject`'s artifact plus its failure report; (3) clean empty success with `#print axioms` of
  `cleanDef`/`cleanTheorem` showing no axioms; (4) clean proper success with `#print axioms` of
  `propextOnly` showing `[propext]`; (5) synthetic parser rejection in `tests/test_axiom_summary.py`,
  which treats a missing path, empty file, malformed JSON, truncated summary, a syntactically valid
  summary missing its declaration count, observed set or `sorryAx`, and an entirely absent report as
  **failures, never zero violations**, and which is **selected and executable**: invoke it as
  `scripts/build-timing.sh --log python3 -m unittest discover -s tests -p test_axiom_summary.py` and add
  `test_axiom_summary.py` to the existing full `test` selection (`justfile:111-113`); no new public
  recipe and no second framework.
  **Count scoping**: regenerated-reference-graph equality applies **only** to the production summary,
  because `scripts/reference_graph.lean` imports `LeanCategories.All` and therefore cannot see the
  fixtures, which are deliberately unimported; the production-wide graph is **not** an oracle for any
  minimal runner. Each minimal runner instead carries a same-environment count artifact, or the exact
  expected count from the named fixtures: two (`cleanDef`, `cleanTheorem`) for `RunnerEmpty`, one
  (`propextOnly`) for `RunnerProper`, and the enumerated membership table above for `RunnerReject`. The
  summary reports an **observed set of axiom names over the count population** — a set, never a
  per-declaration multiplicity — and never an unqualified "audited population".
  The summary carries the declaration count, the actual observed set and `sorryAx: false`; a proper
  subset or empty set is sound and must pass, requiring every permitted axiom is forbidden and widening
  the allowlist is forbidden. Replace the unsupported "233 declarations" figure with the emitted count
  and attribute the "20,742" figure to the Mathlib lint audit, including in `native-convergence.md` and
  `admission-budget-units.md`. Files: `LeanCategories/Tools/AxiomAudit/Core.lean`,
  `LeanCategories/Tools/AxiomAudit.lean`, the fixture and runner modules above,
  `tests/test_axiom_summary.py`, `justfile` (test selection only), and
  `docs/evidence/issue-248-fast-rich-feedback/`. Acceptance: the production summary's count equals the
  independently regenerated reference-graph count over the count population; all five controls are
  recorded with real exit statuses, printed closures and the count artifact; and no report-case is
  treated as zero violations.
- [ ] T359 [US10] #248 FR-053s (design D-52.6): run freshly built-artifact `lake shake` analysis on
  the named target `LeanCategories.Catalogue.Semantics.Foundation.Cardinality` **and its full
  transitive import closure**, so the analysis uses generated oleans rather than a stale or direct-only
  view. Exercise the native facility that reduces invalidation rather than deleting imports wholesale,
  and record an explicit decision for **every** suggestion returned across that closure, with **actual
  results deciding the action**:
  (i) if a **genuine missing direct import** is identified, add it as an **import-only** edit and verify
  that module's **focused consumer**, with evidence that the affected dependent rebuilds and still
  passes;
  (ii) if a **deliberate public import** or other **deliberate side-effect import** is identified,
  preserve it and record its reason (a public interface, instance, attribute, notation, registration or
  **metaprogram effect**) — the semantic-analysis obligation demands that deliberate imports are never
  removed merely to shrink the invalidation set;
  (iii) **a fully adjudicated no-addition result is acceptable**: if the real dependency analysis returns
  no suggestions, or returns only imports already known to be deliberate, the task records the exact
  target, the command that produced the result and the output (including an empty set) and passes —
  **no artificial defect is introduced and no import is added to obtain a positive edit**. Requiring a
  positive edit when the analysis finds nothing would be manufacturing a fault, not discharging FR-053s.
  Any incomplete direct-import set left unrepaired is recorded as an open obligation with its evidence,
  never silently abandoned. Record an explicit compilation-boundary decision for `Cardinality` and its
  consumers: stable interfaces below frequently edited consumers, production separated from
  test/profiling imports, and module visibility/boundaries chosen by mathematical ownership and actual
  dependency structure. A documented no-refactor result is accepted when the analysis supports it;
  performance-only splitting is forbidden. No outcome blanket-retains genuinely unused imports.
  Broad hot-loop shake runs and mechanical import rewriting stay forbidden in the hot loop, and no
  import is added merely to turn the diagnostic green.
  Files: the changed module's import header,
  `docs/evidence/issue-248-fast-rich-feedback/logs/`. Acceptance: each actual suggestion has a recorded
  decision with its evidence, a fully adjudicated no-addition result is accepted when the analysis
  suggests nothing, either kind of addition has focused-consumer and affected-rebuild evidence, and
  the boundary decision covers stable interfaces, production/test/profiling separation and actual
  ownership/dependency structure, including when an adjudicated no-refactor result is accepted. The
  record identifies the freshly built target and every transitive suggestion, preserves deliberate
  public and metaprogram imports explicitly, and does not blanket-retain genuinely unused imports.
- [ ] T360 [US10] #248 FR-053t: demonstrate the owner's 600,000 ms ordinary caller maximum through
  `scripts/lean-admission.sh` at this revision — an over-budget ordinary request refused **before**
  the producer starts with the distinct non-zero policy status, an in-budget request admitted, and
  the delivery/CI boundary's larger allowance as the only exception — and re-record the matrix so it
  states the merged script's real statuses. Files:
  `docs/evidence/issue-248-fast-rich-feedback/logs/admission-budget-units.log`,
  `docs/evidence/issue-248-fast-rich-feedback/admission-budget-units.md`,
  `acceptance-22b20c24.md` (historical rows labelled). Acceptance: refusal is shown, not expiry
  inside a longer allowance; the note matches the code it describes.
  The ordinary maximum is a **policy constant, not a configuration**. `scripts/lean-admission.sh:71`
  currently reads `MAX_BUDGET_MS="${LEAN_ADMISSION_MAX_BUDGET_MS:-600000}"`, so an ordinary caller can
  raise it to 3,600,000 ms and run a one-hour ordinary producer without refusal. Make the ordinary
  maximum **non-overridable above 600,000 ms** — reject or clamp a raised configured maximum **before
  the producer starts** — deciding it from the script's real ignition/control flow rather than from
  the variable's spelling, and add the focused regression to `tests/test_lean_admission.py`: with
  `LEAN_ADMISSION_MAX_BUDGET_MS=3600000` and `LEAN_ADMISSION_BUDGET=1h` **and the boundary cleared or
  set to `LEAN_ADMISSION_BOUNDARY=ordinary`** — the full-gate justfile exports
  `LEAN_ADMISSION_BOUNDARY=delivery` (`justfile:104`), so a test inheriting it would be exempt — an
  ordinary caller gets the policy refusal status **3** and **no producer executes**. A separate
  **delivery positive control** with `LEAN_ADMISSION_BOUNDARY=delivery` keeps the explicit larger
  allowance working, and T362's `just test-ci` exception is preserved.
  This task **also owns the complete D-52.14 admission witnesses** — executable evidence, not a
  restatement — recorded in `docs/evidence/issue-248-fast-rich-feedback/admission-d01-e02.md`:
  - **Producer-script fields.** `scripts/lean-admission.sh` and the `serve` path of
    `scripts/beam-loop.sh` must record, for every producer: the canonical lock **`dev:inode`**
    (`stat -c %d:%i`), the producer's **`cwd`**, **`pid`** and **`revision`**, and for the holder a
    **release timestamp and `status=0`**. A record that cannot supply these fields is not a witness.
  - **D01 (one host-wide identity).** Two producers in **different worktrees at this revision** —
    one ordinary batch caller and one resident Beam owner — each record the **same `dev:inode`**.
    Identity, not serialization, is the predicate: two independent locks also never overlap when
    their intervals happen to be disjoint.
  - **E02 (deadline placement, holder success preserved).** Two predicates, kept separate:
    an **acquiring waiter** records `waiter.entry_ms < holder.released_ms ≤ waiter.acquired_ms` with
    its own `status=0` result; an **expiring waiter** records `holder.acquired_ms < waiter.entry_ms`
    and expiry **before** the holder's release, evidenced by `status=124`, `admission_timed_out`,
    `producer_was_not_started=true` and the declared total budget — and carries **no `acquired_ms`**,
    which must not be required of it — with the holder subsequently releasing `status=0` **and
    retaining its successful result**.
  - **Non-substitute control.** A focused uncontended run is recorded as a positive control, and
    substitutes for neither observation above. Acceptance: both witnesses carry the fields, the
    identical `dev:inode`, the separate predicates and the preserved holder success.
- [ ] T361 [US10] #248 FR-053n (design D-52.8/D-52.9): install the shared `ai-review-ci` hook by its
  own installer, then record one real `git commit` invoking `test-commit` on the staged index and one
  real `git push` invoking `test-push` on the actual outgoing committed refs/diff at the delivered
  revision with exit statuses. Exercise the shared pre-push input/base contract: missing or malformed
  ref lines, invalid or unresolved local/remote object identities, and otherwise unusable inputs or
  base ranges MUST each fail with actionable diagnostics and non-zero status before any successful
  result is reported. Preserve a separate positive control showing that an empty valid outgoing
  change set is reported explicitly as valid and empty, not confused with invalid input or used to
  excuse it. Re-record the selector rejections (missing, zero, multiple, directory, non-`.lean`, union,
  empty/comment-only) and the untracked-Lean refusals of both hook recipes at this revision. The
  **privacy guard is owned by T354**, which edits the justfile's listing and aliases and therefore
  records the guard against the final file; this task runs after T354 and observes that final
  justfile, so it must not record the guard itself. Files:
  `docs/evidence/issue-248-fast-rich-feedback/`, `docs/beam-feedback.md`. Acceptance: the hooks run
  from the actual callers on exact staged/outgoing scopes; every invalid-input red control fails
  before any success; the valid-empty control remains distinct; and `just --list` still shows
  exactly the two documented selectors.
- [ ] T362 [US10] #248 (design D-52.15, SC-012): **final integration and delivery at the final
  candidate**. Record `<rev>` = `git rev-parse HEAD` in
  `docs/evidence/issue-248-fast-rich-feedback/final-integration-<rev>.md` and, at `<rev>` only, run and
  record each with its real exit status: (a) **production compilation early before expensive engine
  setup**, including the ordinary batch build of the changed `LeanCategories` targets through
  `scripts/build-timing.sh <targets>` under `LEAN_BATCH_BUDGET=600s`, with a cap refusal recorded per
  T360's rule rather than read as success; (b) the full boundary `just test-ci`, exercising its actual
  delegation to the shared Lean QC profile's
  `just -f "$HOME/ai-review-ci/justfiles/lean.just" -d . test-ci` while retaining the image lock and
  `just test`'s complete required build and affected integration, whole-project static/quality checks,
  applicable independent proofs and repository-specific no-sorry, vacuity, Mathlib-lint,
  unused-variable and axiom audits. A copied shared-recipe subset or a log showing only the local
  recipe name is not evidence of shared-profile exercise. Record (c) the T358 machine-readable axiom
  summary **as emitted at `<rev>`**: the count over FR-053r's count population, with rejection
  evidenced over the full union population (including `LeanCategories.Tools.*` and outside-prefix
  module-owned declarations); (d) the T353 formal oracle at
  `<rev>` (`judgement: accepted`, `sandboxed: true`, successful `check_axioms`/`kernel_reports`,
  permitted axioms, exact identities) or the exact hosted-CI artifact carrying it; (e) the privacy
  guard re-confirmation at `<rev>` with its `just` version identity; and (f) the downstream
  `dzackgarza/lean-cas-dsl-leaf-contracts` at `1c598685` building `CasContract` through
  `scripts/lean-admission.sh`, recorded **at that owner** as evidence, never as mathematical
  authority here. Files: the new evidence file and the records it cites. Acceptance: every named
  command's real exit status and all relevant stdout/stderr, elapsed times and results are recorded at
  `<rev>`; the production-first ordering and actual shared-profile invocation are both explicit in
  that evidence; the independent approach, result and delivery assessments cite that file and no
  earlier revision; a red gate leaves T362 and T088 **open** with the recorded cause and is never
  checked.
- [ ] T363 [US10] #248 (design D-52.12/D-52.15): **final record reconciliation, after T362**. Against
  T362's `<rev>` records only: fill or drop the 0-byte `logs/failed-gate-race.err`, relabel any
  replayed downstream consumer as a replay unless T362 executed it, replace the stale selector log,
  correct checkpoint provenance to one save event, and mark the export digest and CI conclusions as
  externally verified. Files: `docs/evidence/issue-248-fast-rich-feedback/`. Acceptance: no retained
  prose outruns its artifact at `<rev>`; history is relabelled, never deleted. T356 keeps the earlier
  pre-integration pass; this task reconciles the final ones.

- [ ] T364 [US10] #248 FR-053a (design D-52.1, accepted): **replace the foreground stop-on-exit Beam
  lifecycle with the accepted resident admitted owner.** This is the executable obligation the
  specification's FR-053a and D-52.1 require; T342's checked foreground implementation is its
  starting point, not its completion. Work, at its production owner:
  - the owner starts **once** behind the shared admission slot and **stays warm** across ordinary
    iterations; clients **attach** to the running owner for inspection and speculation instead of
    starting a server per operation;
  - the `serve` path stops `exec`-ing past acquisition without a record: it must record
    `acquired_ms`, and a **release timestamp with `status=0`** when the owner settles, and it removes
    its `$lock.owner` marker on exit (today `scripts/beam-loop.sh:141-146` `exec`s the server and
    nothing records the release, so `after_stop=absent` is not produced by `just beam serve`);
  - the caller (client) applies the real source edit to disk; the owner only synchronises,
    checkpoints and refreshes, and never writes source on the caller's behalf;
  - the owner is released on settlement or workspace stop, not per operation, and a second owner for
    the same workspace or a raw `lean-beam serve` is refused. For explicit `workerExited`/`workerCrashed`, recovery follows the actual
    `error.data.recovery.kind`: `sync` reopens the affected `uri`; `newHelper` inspects save state
    before repeating a save; `newBackend` creates a fresh backend after confirmed exit but does not
    establish completion of the failed request; and `restartWorkspace` is the unconfirmed-exit path,
    where this owner stops with recorded release and cleanup before a new owner is admitted. A
    no-reply crash has no inferred kind: stop and confirm cleanup without labelling it as a reported
    kind. `documentClosing` admission is never bypassed, and `saved`/`operation_response` receipts
    plus original error data are retained with phase. No recovery plugin or overlapping owner is
    created. Worker loss remains tooling failure, not mathematical failure, timeout inflation or
    cache destruction;
  - checkpoint setup is limited to supported states: effective `moreLeanArgs` and deferred
    compilation (`compiler.postponeCompile`) reject with `saveUnsupportedSetup` before artifacts or
    traces change, then the existing admitted ordinary batch path runs only after stop and confirmed
    cleanup whenever setup or server-sensitive elaboration requires independent verification. Saves
    also compare the Lake trace of every workspace module in the **loaded import closure**:
    `saveImportsChanged` lists changed modules under `error.data.changed_imports` and unresolved or
    unrecorded ones under `error.data.unresolved_imports` where known (either array may be empty),
    preserving `error.data.sync`, prior artifacts and Lake trace and leaving a rejected `close-save`
    document open. Refresh the refused target and retry save; Shake is a different obligation, and
    no stale/eligible substitute or external build against live documents is accepted;
  - preparing or re-verifying toolchain, store or readiness runs **only when its inputs changed**,
    never unconditionally before an ordinary step.
  Files: `scripts/beam-loop.sh`, `scripts/beam-release-workspace.sh` if the release needs it,
  `docs/beam-feedback.md`. Acceptance: a recorded session in which the owner starts once, at least
  two client operations attach to it without a second server, a caller-performed edit is followed by
  the owner's sync/checkpoint/refresh, and the owner settles with a recorded release and `status=0`;
  the unconditional per-operation preparation path and the stop-at-exit fallback are gone. The
  acceptance also distinguishes all four recovery kinds, preserves `documentClosing` admission and
  shows `saveImportsChanged` with full loaded-import identity, preservation and refresh-then-retry.
  Attached client operations include the FR-053j bounded independent-alternative row: at least two
  sequential position-bound alternatives at one accepted version with no second owner, backend or
  external build, bound by invocation with their outcomes and stale-version refusal, and with the
  owner's admission record plus memory/disk/process observations and the 600,000 ms caller interval.
  This is not a cap on the owner's warm lifetime and no second owner, daemon or scheduler is
  introduced.

## Dependencies & Execution Order

- Phase 1 comes first: it gives the tier-1 loop that every later task uses.
- Each issue phase depends on Phase 1 only, except: T035 follows T017 and T023, which establish
  the constructor rows whose roles it records. T046 follows T023 for the structural slice
  forget. These actual dependencies override the phase sequence under M11. T039 uses the additive owners of T005.
- T056 (#207) gives `cat.modules_over_rings_ext` its chain; the rows of T052 and T054 (#205,
  #206) reach `cat.sets` through it, and the refinements of T050 (#204) reach it through them.
- The phase order records the kernel consumers; it is neither a dependency order nor the
  work order between issues (constitution M11).
- T068 needs 009 T001 (the divisibility tower). Every task of this feature writes its new
  rows in the LC-13 form; T079 moves the rows that are already on `main`.
- T079 follows T343 for the finite literal repair. Feature 002 T129 supplies the axiom-clean
  acceptance prerequisites of T019 and T035. SC-013 requires the named owner tasks in the
  opening mathematical-interface section of spec.md: feature 005 T009, T010, T011, T013,
  T015, T017; feature 009
  T006, T008, T010–T012, and feature 007 T010, with the precise obligations stated there.
- T084 is in Phase 1; T080–T087 follow the scaffolding phases (research D29).

## Implementation Strategy

Deliver in the repository-wide definition-first Spec Kit order (constitution M11).
Each issue closes when its acceptance holds on `main`; the kernel then pins the revision. The milestone T042 runs once after the last phase.

## Public API substeps for CAS-directed owner tasks

[Feature 010](../010-public-api-functorial-transport/spec.md) establishes the core
mechanism first. The [complete domain map](../010-public-api-functorial-transport/downstream-owners.md)
names which category versions consume the tasks below. For each named unchecked
task, the numbered substeps below are part of its full acceptance. Its original
checkbox owns its whole scope; the exact domain children below own their named releases. These substeps do not replace its earlier
requirements. Previously checked tasks referenced by the map remain unchanged:
they contribute only their actual published results, and do not discharge new
domain expansion owned by an unchecked task.

For each version, use its complete linked domain and public-signature request,
including later expansions. Independently establish the mathematics from this
repository, Mathlib and cited sources. A consumer request is not evidence of a
theorem. A separate formal implementer is assigned here and returns the exact
commit, declarations, checks and release pin. For cas-dsl-directed work these
later substeps follow cas-dsl T172; the exact finite prerequisite is instead
owned by feature 010 T001–T012.

Each decomposition ends with a checked export at the public mathematical owner.
Constructor inputs have public producers; object and arrow expressions use only
their declared source API; laws and comparisons hold on the full domain; positive
and separating cases use the actual public declarations. Constructor history,
packets, inherited layout and backend results provide no mathematical structure.

| Task | Substep 1: constructors and inputs | Substep 2: actual map action | Substep 3: laws and publication |
| --- | --- | --- | --- |
| T007 | Actual whole-subset/domain constructors and selected inclusions. | Their maps and admitted cycle comparison. | Prove the licensed identity comparison; keep the empty proper-subset separation. |
| T015 | Zero from the public additive-monoid unit operation. | The selected additive-map action. | Prove unit preservation; no other numeral follows from this source. |
| T017 | The coslice constructor from the chosen additive unit map. | Its structural and numeral actions. | Prove numeral and coslice comparisons without inferring one from a carrier. |
| T019 | Each notation's existing typed public operation and inputs. | Its declared operation expression. | Validate the unique mathematical meaning; notation adds no source structure. |
| T021 | Polynomial coefficient/index parameters and actual algebra structure maps. | Induced coefficient and polynomial maps. | Prove the algebra/presentation comparisons. |
| T023 | Opposite, Spec, relative Spec and actual slice structure arrows. | Contravariant ring-to-scheme action and induced slice maps. | Prove the variance and selected slice/base comparison equations. |
| T025 | Global points and declared carrier, inclusion and application operations. | The actual selected reading maps. | Prove selection comparisons and refuse readings without declared maps. |
| T027 | Actual index families, callable coefficient maps and summability/limit hypotheses. | Binder operations from the public families and maps. | Prove the stated finite/infinite sum, product, series and limit comparisons at their exact domains. |
| T033 | Property-classifier refinement from declared evidence. | The actual refinement/forgetful maps. | Prove comparison/uniqueness; chosen structure needs its own constructor. |
| T035 | Generic core constructor at the exact category. | The induced functor action on actual inverse maps. | Prove naturality and core comparisons. |
| T037 | Actual choice fibre with public projections and comparison maps. | The selected objects' permitted morphism actions. | Prove selection laws; choice is a mathematical object, not stored ancestry. |
| T039 | Progressions, sections and specified enumerations. | Actual image and selected index/inverse-index maps. | Prove image and index equations on the stated domain. |
| T041 | Selected order relations, monotone maps, core order isomorphisms and initial-segment data. | Forgetful and order-type actions. | Prove their comparisons and distinguish ordinary from natural ordinal arithmetic. |
| T046 | Topological/metric objects and actual continuity/nonexpansiveness hypotheses. | Subspace, product, quotient and finite universal-construction maps and factors. | Prove universal equations; separate discontinuous, expanding and invalid-metric cases. |
| T048 | Ideals as actual subobjects of the regular module. | Inclusions and corresponding commuting squares. | Prove the ideal/core/regular-module comparisons. |
| T052 | Scalar, carrier and value modules and the actual bilinear map. | The actual carrier and value map actions. | Prove their form compatibility and structural-functor comparisons. |
| T056 | Supplied ring homomorphism and module action. | Scalar extension/restriction and cartesian comparisons. | Prove base projection and variance laws, preserving selected parameters. |
| T060 | Actual definite/indefinite formed-lattice property inputs. | The property inclusions and arrow actions. | Prove restricted comparisons without changing the lattice/form. |
| T062 | Actual free/even/unimodular property hypotheses. | The declared inclusion functors. | Prove comparisons without selecting a basis or isomorphism from a property. |
| T064 | Ring and scalar operations at declared universe/base generality. | Actual public ring/module operation actions. | Prove operation agreement at the stated generality. |
| T065 | Cardinal sum, product, power and embedding-comparison inputs. | The declared discrete and ordered cardinal actions. | Prove finite/countable/continuum comparisons without identifying countability with infinity. |
| T066 | Real/complex approximation choice fibres with actual error bounds. | Public coordinate/value/error projections. | Prove admissibility and existence with all required strict inequalities. |
| T067 | The specified complex square-root operation and branch convention. | Its declared map on the actual source. | Prove its equations without asserting that arbitrary root choices are canonical. |
| T068 | Normalization, nonzero inputs, units and factor multisets. | The requested factorization/presentation operations. | Prove reconstruction and UFD-domain restriction comparisons. |
| T069 | Prime/irreducible predicates and normalized divisibility gcd. | Their declared actions and restricted formal decisions. | Prove comparisons; a gcd need not generate the ideal. |
| T070 | Nonzero polynomial source and actual root multiplicities. | The root multiset/support and admitted coefficient comparisons. | Prove support/count laws at exact coefficient hypotheses. |
| T071 | The power-series quotient by its actual power ideal. | Projection and coefficientwise induced maps. | Prove truncation and universal comparisons while preserving the coefficient ring. |
| T072 | The supplied coefficient-ring homomorphism and injectivity hypothesis. | The induced formal-series map. | Prove coefficient equations and the declared inclusion. |
| T073 | Actual square matrices, determinant and unit predicate. | The declared matrix operation and formal decision procedure. | Prove determinant/unit comparison and positive/separating decisions. |
| T074 | Admitted function/linearity inputs and exact source/target frames. | Linear map, image mono and selected matrix comparisons. | Prove image-rank and finite-cardinal observations on the actual maps. |
| T075 | Cyclic-property domain, quotient and scalar-restriction inputs. | Actual carrier/quotient maps and separately selected generator/cover mediators. | Prove cyclicity, action and mediator laws without choosing a generator from the property. |
| T076 | Requested polynomial Kähler differential module, universal derivation and linear derivative specialization. | The actual differential comparison, constants kernel and induced maps. | Prove universal/derivative comparisons at the correct hypotheses. |
| T077 | Selected rankings, inverses, standard indices and frames. | Rank/unrank, transported order and carrier comparison maps. | Prove inverse/order equations, including rank-zero and nonenumerable positive-real-rank cases. |
| T078 | Actual finite-family/free-module map defining the ideal. | Image inclusion, cover, quotient, generator choice and annihilator maps. | Prove generated-image and selection comparisons, including empty input. |
| T080 | The actual evidence procedure and admitted mathematical domain. | Its formal operation on declared inputs. | Prove the conclusion at that domain; native computation is not proof and a missing decision is not false. |
| T081 | Exact supported symbolic predicates/callable maps and their hypotheses. | Polynomial, image, continuity and smoothness comparisons. | Prove the requested restricted decisions without general infinite extensional-equality claims. |
| T082 | Actual product/limit diagrams in groups. | Projections, equalizer/pullback factors and supplied comparison maps. | Prove universal and nullary equations without epi-only restriction. |
| T085 | Units through their actual public functor. | Inverse and selected presentation maps. | Prove identification; one invertible element does not make its ring a field. |
| T086 | Generic automorphism/stabilizer construction at its actual category. | Its licensed actions and selected maps. | Prove the specified comparisons; arbitrary structural functors do not transport category-dependent automorphism objects. |
| T089 | The full required finite extents, graph maps and literal/structural inputs. | Public application, identity, composition, inclusion and actual finite comparisons. | Prove extensionality, membership and cardinal comparisons; all original Symbols obligations remain. |
| T095 | The property-only countable integer object. | Its actual forgetful identification. | Prove finite/infinite named cardinal observations without adding a chosen encoder. |

## Exact domain delivery children

Each of the following children has its own complete dependent mathematical
statement, receiving module and exact prerequisite edges. The [fixed API
obligations](../010-public-api-functorial-transport/api-obligations.md) enumerate
all619 original public rows and expand the actual types, equations, universal
properties, selected-model comparisons and admission conditions. The complete
version domains are preserved in [downstream-owners.md](../010-public-api-functorial-transport/downstream-owners.md).
The previous three check names are fixed finite products of every enumerated
Axx.values, Axx.actions and Axx.laws member; they no longer leave proposition
selection to an implementer. Bind the accepted mathematical statement pin and
these exact members before proof or executable implementation allocation.

Follow [the declaration dependency DOT](../010-public-api-functorial-transport/declaration-dependencies.dot).
Pinned existing declarations are usable mathematical inputs, not unfinished
whole-category releases. A new row's checked-body/admission publication is owned
by its exact action/release children, except the specifically shared complete
narrow producers in [declaration-producers.md](../010-public-api-functorial-transport/declaration-producers.md).
Historical cross-category mentions in the domain are source requirements, not
extra whole-version blocking edges. The listed exact declarations and task
edges replace the former implicit “co-develop” scheduling instruction. No
coordinator is required to discover missing intermediate ownership while executing.

Each literal Unit is one attributable commit. A constructor child includes all
laws needed to type its actual objects, homomorphisms and input values. Actions
include all laws needed to type their lawful functors/cones/mediators. The final
child retains every remaining comparison, universal property, negative admission
and complete publication requirement. Distinct prerequisite sets are allocated
as these separate units, so a narrow input can precede an unrelated later
algorithm without closing the whole version. All three children and every
cumulative per-port obligation remain necessary for full version completion.
Only an expressly required per-port extension widens a domain; a later carrier
class does not extend every earlier operation. Whole-source transport still
requires every called operation to be guaranteed on every admitted source input.

Every unit uses its exact authenticated task assignment under feature010
[Owner task dispatch](../010-public-api-functorial-transport/plan.md#owner-task-dispatch),
with the actual mathematical statement/proof workflow. The private unit check
is `just test-commit`; the complete-version outgoing-ref check is `just test-push`.
Focused Lean commands run through the admitted `just test-file` producer and
required independent kernel replay; no new runner, signature/body registry or
status ledger is introduced. New definitions update existing M9/M11 definition,
corpus and All.lean references. Exact typed public identities and checked Lean
bodies remain authoritative; no Name/type/provider heuristic or private native
constructor recipe supplies an operation.

### Unit 365: T365

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04,A09,A10,A12,A14; [005 T194](../005-catalogue-foundation-and-release/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T365 Deliver every fixed public input/object/constructor result of `001-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Sets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  The same-address literal and total-graph telescope repairs and full old-restriction equations are fixed at [Sets A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03) and [Sets A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06); this is the actual receiving decomposition of those preserved T089/T079 obligations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 366: T366

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T365](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T366 Deliver every fixed action/map/mediator/component of `001-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  The same-address literal and total-graph telescope repairs and full old-restriction equations are fixed at [Sets A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03) and [Sets A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06); this is the actual receiving decomposition of those preserved T089/T079 obligations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 367: T367

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-0) and [fixed A01–A14 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T366](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T367 Prove every fixed remaining law/comparison/admission and publish the whole `001-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  The same-address literal and total-graph telescope repairs and full old-restriction equations are fixed at [Sets A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03) and [Sets A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06); this is the actual receiving decomposition of those preserved T089/T079 obligations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T004; native `001-sets` T001, T002, T003. Milestone requires T365, T366, T367 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 368: T368

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1) and [fixed A01–A27, A29 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T365](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04,A09,A10,A12,A14; [005 T194](../005-catalogue-foundation-and-release/tasks.md); [001 T436](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T368 Deliver every fixed public input/object/constructor result of `001-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Sets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 369: T369

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1) and [fixed A01–A27, A29 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T368](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T366](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T038](../005-catalogue-foundation-and-release/tasks.md) for A23. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T369 Deliver every fixed action/map/mediator/component of `001-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 370: T370

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-1) and [fixed A01–A27, A29 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T369](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T367](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T370 Prove every fixed remaining law/comparison/admission and publish the whole `001-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T007; native `001-sets` T004, T005, T006. Milestone requires T368, T369, T370 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 371: T371

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-2) and [fixed A01–A36 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T368](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04,A09,A10,A12,A14. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T371 Deliver every fixed public input/object/constructor result of `001-sets@2`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Sets.V2.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 372: T372

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-2) and [fixed A01–A36 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T371](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T369](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T372 Deliver every fixed action/map/mediator/component of `001-sets@2`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V2.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 373: T373

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version2, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-2) and [fixed A01–A36 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V2`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T372](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T370](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T373 Prove every fixed remaining law/comparison/admission and publish the whole `001-sets@2` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V2.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V2/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T010; native `001-sets` T007, T008, T009. Milestone requires T371, T372, T373 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 374: T374

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3) and [fixed A01–A56 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T371](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04,A09,A10,A12,A14; [009 T176](../009-algebraic-category-catalogue/tasks.md) for A45,A46,A51,A54; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A47,A48; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A52; [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A49,A50; [005 T203](../005-catalogue-foundation-and-release/tasks.md) for A37,A56. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T374 Deliver every fixed public input/object/constructor result of `001-sets@3`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Sets.V3.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 375: T375

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3) and [fixed A01–A56 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T374](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T372](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T375 Deliver every fixed action/map/mediator/component of `001-sets@3`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V3.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 376: T376

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version3, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-3) and [fixed A01–A56 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V3`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T375](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T373](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T376 Prove every fixed remaining law/comparison/admission and publish the whole `001-sets@3` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V3.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V3/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T032; native `001-sets` T010, T011, T012. Milestone requires T374, T375, T376 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 377: T377

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version4, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4) and [fixed A01–A67 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V4`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T374](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04,A09,A10,A12,A14; [009 T176](../009-algebraic-category-catalogue/tasks.md) for A45,A46,A51,A54; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A47,A48; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A52; [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A49,A50; [005 T203](../005-catalogue-foundation-and-release/tasks.md) for A37,A56. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T377 Deliver every fixed public input/object/constructor result of `001-sets@4`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Sets.V4.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T210](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 378: T378

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version4, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4) and [fixed A01–A67 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V4`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T377](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T375](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T378 Deliver every fixed action/map/mediator/component of `001-sets@4`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V4.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T211](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 379: T379

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version4, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-4) and [fixed A01–A67 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V4`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T378](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T376](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T379 Prove every fixed remaining law/comparison/admission and publish the whole `001-sets@4` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V4.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V4/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T048; native `001-sets` T013, T014, T015. Milestone requires T377, T378, T379 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [005 T212](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 380: T380

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version5, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-5) and [fixed A01–A74 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V5`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T377](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04,A09,A10,A12,A14; [009 T176](../009-algebraic-category-catalogue/tasks.md) for A45,A46,A51,A54; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A47,A48; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A52; [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A49,A50; [005 T203](../005-catalogue-foundation-and-release/tasks.md) for A37,A56. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T380 Deliver every fixed public input/object/constructor result of `001-sets@5`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Sets.V5.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T210](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 381: T381

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version5, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-5) and [fixed A01–A74 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V5`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T380](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T378](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T381 Deliver every fixed action/map/mediator/component of `001-sets@5`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V5.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T211](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 382: T382

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version5, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-5) and [fixed A01–A74 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V5`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T381](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T379](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T382 Prove every fixed remaining law/comparison/admission and publish the whole `001-sets@5` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V5.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V5/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T091; native `001-sets` T016, T017, T018. Milestone requires T380, T381, T382 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [005 T212](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 383: T383

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version6, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-6) and [fixed A01–A78 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V6`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T380](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A04,A09,A10,A12,A14; [009 T176](../009-algebraic-category-catalogue/tasks.md) for A45,A46,A51,A54; [009 T179](../009-algebraic-category-catalogue/tasks.md) for A47,A48; [003 T104](../003-arithmetic-lattice-foundations/tasks.md) for A52; [005 T200](../005-catalogue-foundation-and-release/tasks.md) for A49,A50; [005 T203](../005-catalogue-foundation-and-release/tasks.md) for A37,A56. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T383 Deliver every fixed public input/object/constructor result of `001-sets@6`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Sets.V6.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T210](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 384: T384

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version6, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-6) and [fixed A01–A78 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V6`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T383](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T381](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T384 Deliver every fixed action/map/mediator/component of `001-sets@6`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V6.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T211](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 385: T385

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [001-sets version6, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#001-sets-version-6) and [fixed A01–A78 statements](../010-public-api-functorial-transport/api-obligations.md#001-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Sets.V6`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T384](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T382](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T385 Prove every fixed remaining law/comparison/admission and publish the whole `001-sets@6` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Sets.V6.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Required category-owned source corrections: [001-sets-A03](../010-public-api-functorial-transport/api-obligations.md#001-sets-a03), [001-sets-A06](../010-public-api-functorial-transport/api-obligations.md#001-sets-a06). Deliver or reuse the exact owned declaration and full restriction comparison fixed there; a pinned defective public type cannot discharge this task.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Sets/V6/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T051; native `001-sets` T019, T020, T021. Milestone requires T383, T384, T385 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.
  Exact additional public-input prerequisite: [005 T212](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 386: T386

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [003-cardinals version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinals.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T386 Deliver every fixed public input/object/constructor result of `003-cardinals@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Cardinals.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 387: T387

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [003-cardinals version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinals.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T386](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T387 Deliver every fixed action/map/mediator/component of `003-cardinals@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Cardinals.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 388: T388

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [003-cardinals version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinals.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T387](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T388 Prove every fixed remaining law/comparison/admission and publish the whole `003-cardinals@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Cardinals.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T006; native `003-cardinals` T001, T002, T003. Milestone requires T386, T387, T388 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 389: T389

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [003-cardinals version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinals.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T386](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T389 Deliver every fixed public input/object/constructor result of `003-cardinals@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Cardinals.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 390: T390

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [003-cardinals version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinals.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T389](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T387](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T390 Deliver every fixed action/map/mediator/component of `003-cardinals@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Cardinals.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 391: T391

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [003-cardinals version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#003-cardinals-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#003-cardinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinals.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T390](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T388](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T391 Prove every fixed remaining law/comparison/admission and publish the whole `003-cardinals@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Cardinals.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinals/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T008; native `003-cardinals` T004, T005, T006. Milestone requires T389, T390, T391 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 392: T392

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [004-cardinalities version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#004-cardinalities-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinalities.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T392 Deliver every fixed public input/object/constructor result of `004-cardinalities@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Cardinalities.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 393: T393

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [004-cardinalities version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#004-cardinalities-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinalities.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T392](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T393 Deliver every fixed action/map/mediator/component of `004-cardinalities@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Cardinalities.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 394: T394

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [004-cardinalities version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#004-cardinalities-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#004-cardinalities-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Cardinalities.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T393](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T394 Prove every fixed remaining law/comparison/admission and publish the whole `004-cardinalities@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Cardinalities.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Cardinalities/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T009; native `004-cardinalities` T001, T002, T003. Milestone requires T392, T393, T394 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 395: T395

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [005-finite-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T365](../001-catalogue-inputs-for-the-cas/tasks.md) (formal public telescope; no new native provider). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

The same graph.finite_sets address uses the category-owned finite endpoints and total/Nodup graph premises, with no public DecidableEq binder. Its value and exact forgetful comparison are fixed by A02; reuse the repaired Sets graph input declaration.

- [ ] T395 Deliver every fixed public input/object/constructor result of `005-finite-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FiniteSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 396: T396

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [005-finite-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T395](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T366](../001-catalogue-inputs-for-the-cas/tasks.md) (formal public telescope; no new native provider). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

Prove the complete A02 graph relation, independence of the old decision procedure, equality to the old finiteOfGraph on every old admitted input, and the actual repaired Sets forgetful comparison; retain every original identity/composition and finite-to-countable law.

- [ ] T396 Deliver every fixed action/map/mediator/component of `005-finite-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FiniteSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 397: T397

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [005-finite-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-0) and [fixed A01–A08 statements](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T396](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

The finite graph A02 uses its repaired category-owned telescope and the full old-input/forgetful comparisons at the unchanged address. Retain its original native graph admission and every previous per-port obligation; an instance-taking public graph header does not satisfy this release.

- [ ] T397 Prove every fixed remaining law/comparison/admission and publish the whole `005-finite-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FiniteSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T011; native `005-finite-sets` T001, T002, T003. Milestone requires T395, T396, T397 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 398: T398

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [005-finite-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-1) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T395](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

The finite graph A02 uses its repaired category-owned telescope and the full old-input/forgetful comparisons at the unchanged address. Retain its original native graph admission and every previous per-port obligation; an instance-taking public graph header does not satisfy this release.

- [ ] T398 Deliver every fixed public input/object/constructor result of `005-finite-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.FiniteSets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 399: T399

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [005-finite-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-1) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T398](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T396](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

The finite graph A02 uses its repaired category-owned telescope and the full old-input/forgetful comparisons at the unchanged address. Retain its original native graph admission and every previous per-port obligation; an instance-taking public graph header does not satisfy this release.

- [ ] T399 Deliver every fixed action/map/mediator/component of `005-finite-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.FiniteSets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 400: T400

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [005-finite-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#005-finite-sets-version-1) and [fixed A01–A11 statements](../010-public-api-functorial-transport/api-obligations.md#005-finite-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.FiniteSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T399](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T397](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

The finite graph A02 uses its repaired category-owned telescope and the full old-input/forgetful comparisons at the unchanged address. Retain its original native graph admission and every previous per-port obligation; an instance-taking public graph header does not satisfy this release.

- [ ] T400 Prove every fixed remaining law/comparison/admission and publish the whole `005-finite-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.FiniteSets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/FiniteSets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T070; native `005-finite-sets` T004, T005, T006. Milestone requires T398, T399, T400 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 401: T401

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [038-hausdorff-topological-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#038-hausdorff-topological-commutative-monoids-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.HausdorffTopologicalCommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T401 Deliver every fixed public input/object/constructor result of `038-hausdorff-topological-commutative-monoids@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.HausdorffTopologicalCommutativeMonoids.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 402: T402

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [038-hausdorff-topological-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#038-hausdorff-topological-commutative-monoids-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.HausdorffTopologicalCommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T401](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T402 Deliver every fixed action/map/mediator/component of `038-hausdorff-topological-commutative-monoids@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.HausdorffTopologicalCommutativeMonoids.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 403: T403

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [038-hausdorff-topological-commutative-monoids version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#038-hausdorff-topological-commutative-monoids-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#038-hausdorff-topological-commutative-monoids-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.HausdorffTopologicalCommutativeMonoids.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T402](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T403 Prove every fixed remaining law/comparison/admission and publish the whole `038-hausdorff-topological-commutative-monoids@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.HausdorffTopologicalCommutativeMonoids.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/HausdorffTopologicalCommutativeMonoids/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T049; native `038-hausdorff-topological-commutative-monoids` T001, T002, T003. Milestone requires T401, T402, T403 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 404: T404

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [045-countable-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CountableSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T404 Deliver every fixed public input/object/constructor result of `045-countable-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CountableSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 405: T405

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [045-countable-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CountableSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T404](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T405 Deliver every fixed action/map/mediator/component of `045-countable-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CountableSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 406: T406

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [045-countable-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-0) and [fixed A01–A05 statements](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CountableSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T405](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T406 Prove every fixed remaining law/comparison/admission and publish the whole `045-countable-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CountableSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T061; native `045-countable-sets` T001, T002, T003. Milestone requires T404, T405, T406 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 407: T407

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [045-countable-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CountableSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T404](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T197](../005-catalogue-foundation-and-release/tasks.md) for A03. The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T407 Deliver every fixed public input/object/constructor result of `045-countable-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CountableSets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 408: T408

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [045-countable-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CountableSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T407](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T405](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T408 Deliver every fixed action/map/mediator/component of `045-countable-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CountableSets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 409: T409

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [045-countable-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#045-countable-sets-version-1) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#045-countable-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CountableSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T408](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T406](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T409 Prove every fixed remaining law/comparison/admission and publish the whole `045-countable-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CountableSets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CountableSets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T158; native `045-countable-sets` T004, T005, T006. Milestone requires T407, T408, T409 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 410: T410

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [046-enumerated-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T410 Deliver every fixed public input/object/constructor result of `046-enumerated-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 411: T411

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [046-enumerated-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T410](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T411 Deliver every fixed action/map/mediator/component of `046-enumerated-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 412: T412

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [046-enumerated-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T411](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T412 Prove every fixed remaining law/comparison/admission and publish the whole `046-enumerated-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T062; native `046-enumerated-sets` T001, T002, T003. Milestone requires T410, T411, T412 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 413: T413

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [046-enumerated-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md); [001 T410](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T413 Deliver every fixed public input/object/constructor result of `046-enumerated-sets@1`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V1.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 414: T414

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [046-enumerated-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T413](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T411](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T414 Deliver every fixed action/map/mediator/component of `046-enumerated-sets@1`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V1.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 415: T415

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [046-enumerated-sets version1, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#046-enumerated-sets-version-1) and [fixed A01–A09 statements](../010-public-api-functorial-transport/api-obligations.md#046-enumerated-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V1`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T414](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T412](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T415 Prove every fixed remaining law/comparison/admission and publish the whole `046-enumerated-sets@1` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.EnumeratedSets.V1.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedSets/V1/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T082; native `046-enumerated-sets` T004, T005, T006. Milestone requires T413, T414, T415 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 416: T416

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [065-well-ordered-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#065-well-ordered-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#065-well-ordered-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.WellOrderedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T416 Deliver every fixed public input/object/constructor result of `065-well-ordered-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.WellOrderedSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 417: T417

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [065-well-ordered-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#065-well-ordered-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#065-well-ordered-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.WellOrderedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T416](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T417 Deliver every fixed action/map/mediator/component of `065-well-ordered-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.WellOrderedSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 418: T418

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [065-well-ordered-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#065-well-ordered-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#065-well-ordered-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.WellOrderedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T417](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T418 Prove every fixed remaining law/comparison/admission and publish the whole `065-well-ordered-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.WellOrderedSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/WellOrderedSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T131; native `065-well-ordered-sets` T001, T002, T003. Milestone requires T416, T417, T418 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 419: T419

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [066-core-well-ordered-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#066-core-well-ordered-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#066-core-well-ordered-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreWellOrderedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T419 Deliver every fixed public input/object/constructor result of `066-core-well-ordered-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.CoreWellOrderedSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 420: T420

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [066-core-well-ordered-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#066-core-well-ordered-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#066-core-well-ordered-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreWellOrderedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T419](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T420 Deliver every fixed action/map/mediator/component of `066-core-well-ordered-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreWellOrderedSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 421: T421

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [066-core-well-ordered-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#066-core-well-ordered-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#066-core-well-ordered-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.CoreWellOrderedSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T420](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T421 Prove every fixed remaining law/comparison/admission and publish the whole `066-core-well-ordered-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.CoreWellOrderedSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/CoreWellOrderedSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T132; native `066-core-well-ordered-sets` T001, T002, T003. Milestone requires T419, T420, T421 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 422: T422

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [067-enumerated-monotone-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#067-enumerated-monotone-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#067-enumerated-monotone-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedMonotoneSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T422 Deliver every fixed public input/object/constructor result of `067-enumerated-monotone-sets@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.EnumeratedMonotoneSets.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 423: T423

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [067-enumerated-monotone-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#067-enumerated-monotone-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#067-enumerated-monotone-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedMonotoneSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T422](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T423 Deliver every fixed action/map/mediator/component of `067-enumerated-monotone-sets@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.EnumeratedMonotoneSets.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 424: T424

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [067-enumerated-monotone-sets version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#067-enumerated-monotone-sets-version-0) and [fixed A01–A02 statements](../010-public-api-functorial-transport/api-obligations.md#067-enumerated-monotone-sets-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.EnumeratedMonotoneSets.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T423](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T424 Prove every fixed remaining law/comparison/admission and publish the whole `067-enumerated-monotone-sets@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.EnumeratedMonotoneSets.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/EnumeratedMonotoneSets/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T133; native `067-enumerated-monotone-sets` T001, T002, T003. Milestone requires T422, T423, T424 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 425: T425

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [068-ordinals version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#068-ordinals-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Ordinals.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T425 Deliver every fixed public input/object/constructor result of `068-ordinals@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.Ordinals.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 426: T426

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [068-ordinals version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#068-ordinals-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Ordinals.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T425](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T426 Deliver every fixed action/map/mediator/component of `068-ordinals@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.Ordinals.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 427: T427

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [068-ordinals version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#068-ordinals-version-0) and [fixed A01–A04 statements](../010-public-api-functorial-transport/api-obligations.md#068-ordinals-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.Ordinals.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T426](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T427 Prove every fixed remaining law/comparison/admission and publish the whole `068-ordinals@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.Ordinals.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Ordinals/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T134; native `068-ordinals` T001, T002, T003. Milestone requires T425, T426, T427 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 428: T428

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [082-topological-spaces version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#082-topological-spaces-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.TopologicalSpaces.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T428 Deliver every fixed public input/object/constructor result of `082-topological-spaces@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.TopologicalSpaces.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.

### Unit 429: T429

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [082-topological-spaces version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#082-topological-spaces-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.TopologicalSpaces.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T428](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T429 Deliver every fixed action/map/mediator/component of `082-topological-spaces@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.TopologicalSpaces.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.

### Unit 430: T430

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [082-topological-spaces version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#082-topological-spaces-version-0) and [fixed A01–A03 statements](../010-public-api-functorial-transport/api-obligations.md#082-topological-spaces-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.TopologicalSpaces.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T429](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T430 Prove every fixed remaining law/comparison/admission and publish the whole `082-topological-spaces@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.TopologicalSpaces.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/TopologicalSpaces/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T136; native `082-topological-spaces` T001, T002, T003. Milestone requires T428, T429, T430 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Unit 431: T431

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [083-metric-spaces version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#083-metric-spaces-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Constructors.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MetricSpaces.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [cas-dsl001 T172](https://github.com/dzackgarza/cas-dsl/blob/main/specs/001-categorical-research-language/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T431 Deliver every fixed public input/object/constructor result of `083-metric-spaces@0`. For every A-row, implement or reuse its exact dependent telescope and prescribed values, including all lawful structure required by those types. Reuse the pinned actual definitions; each input is a public mathematical value from its named producer. Preserve selected endpoints, operation roles and the row’s own admission hypotheses. Acceptance is the fixed product `CasCatalogue.CategoryVersionChecks.MetricSpaces.V0.publicInputTelescopes` of every `.Axx.values : .Axx.Values` specified in api-obligations, including all displayed projection/value equalities and selected-model comparisons. An abstract signature or constructor history does not meet it.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Constructors.lean` imports statement-only `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Statements.lean` and completed inputs; checks every `Axx.values : Axx.Values` and the fixed `publicInputTelescopes` product, including all inseparable lawful structure. It imports no later action/release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T210](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs constructor stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 432: T432

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [083-metric-spaces version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#083-metric-spaces-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Actions.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MetricSpaces.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T431](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T432 Deliver every fixed action/map/mediator/component of `083-metric-spaces@0`. For each A-row use its explicit typed body, full-family equality or universal construction, and all laws needed to form the actual homomorphism, functor, natural transformation or selected cone. Publish derived bodies via normalized_computation_derivation, retaining exact tagged slots and public computational heads. The source comparison fixes the full parameter domain and actual chosen model; no new atomic native route descriptor supplies a composite. Acceptance is `CasCatalogue.CategoryVersionChecks.MetricSpaces.V0.lawfulPublicBodies`, the fixed product of every `.Axx.actions : .Axx.Actions .Axx.values` with the exact row equations.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Actions.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Constructors.lean`; checks every `Axx.actions : Axx.Actions Axx.values` and the complete fixed `lawfulPublicBodies` product/checked publications. It imports no later release check. Private unit check: `just test-commit`.
  Exact additional public-input prerequisite: [005 T211](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs action stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 433: T433

Paths: LeanCategories/Foundation/**, LeanCategories/Topology/**, LeanCategories/Analysis/**, LeanCategories/Analytic/**, LeanCategories/Orders/**, LeanCategories/CategoryTheory/**, LeanCategories/Algebra/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**

**Binding scope:** [083-metric-spaces version0, every original domain clause](../010-public-api-functorial-transport/downstream-owners.md#083-metric-spaces-version-0) and [fixed A01–A06 statements](../010-public-api-functorial-transport/api-obligations.md#083-metric-spaces-a01). Target `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Release.lean`; exact namespace `CasCatalogue.CategoryVersionChecks.MetricSpaces.V0`. These are required future statement/proof targets, not claimed current implementations.

Actual prerequisite tasks: [001 T432](../001-catalogue-inputs-for-the-cas/tasks.md). The pinned source inputs and complete shared producers are listed with this version in downstream-owners.md.

- [ ] T433 Prove every fixed remaining law/comparison/admission and publish the whole `083-metric-spaces@0` interface. Require the first two children and every previous version’s complete per-port obligations. The fixed record contains all universal quantifiers, universal properties, exact comparison maps/inverse equations, separating domains and explicitly demanded extensions, not an implementer-selected sample. Acceptance is `CasCatalogue.CategoryVersionChecks.MetricSpaces.V0.fullDomainPublication`, with all `.Axx.laws : .Axx.Laws .Axx.values .Axx.actions`, both preceding products, and actual fresh resolution/application of every required public reference and checked body through Integration/RegistryConsumer at the matching compiler/Mathlib/source tuple. Preserve all original broad parent obligations; this version completes only its own entire scope.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Release.lean` imports `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/MetricSpaces/V0/Actions.lean`; checks every `Axx.laws : Axx.Laws Axx.values Axx.actions` plus the full `fullDomainPublication` conjunction and fresh public application. Private unit check: `just test-commit`.

Full-version consumers: cas-dsl001 T151; native `083-metric-spaces` T001, T002, T003. Milestone requires T431, T432, T433 in full; private outgoing-ref check `just test-push`. Record accepted statements, exact published pin and results in the native run.

### Parent completion and domain children

The named parent retains all its original requirements and depends on the
relevant mathematical output of these children before its full checkbox closes.
A child may finish first; that does not claim the broader parent is complete.
Previously checked parent evidence is reused only as recorded and gains no new
acceptance requirement or implied completion.

| Original unchecked parent | Exact domain deliveries contributing to its scope |
| --- | --- |
| T007 | [001 T368, T369, T370](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T371, T372, T373](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T036, T037, T038](../005-catalogue-foundation-and-release/tasks.md); [005 T039, T040, T041](../005-catalogue-foundation-and-release/tasks.md); [005 T042, T043, T044](../005-catalogue-foundation-and-release/tasks.md); [005 T096, T097, T098](../005-catalogue-foundation-and-release/tasks.md); [005 T099, T100, T101](../005-catalogue-foundation-and-release/tasks.md) |
| T015 | [005 T078, T079, T080](../005-catalogue-foundation-and-release/tasks.md); [005 T084, T085, T086](../005-catalogue-foundation-and-release/tasks.md) |
| T017 | [005 T078, T079, T080](../005-catalogue-foundation-and-release/tasks.md); [005 T087, T088, T089](../005-catalogue-foundation-and-release/tasks.md) |
| T019 | [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T021 | [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T108, T109, T110](../009-algebraic-category-catalogue/tasks.md); [009 T111, T112, T113](../009-algebraic-category-catalogue/tasks.md) |
| T023 | [007 T021, T022, T023](../007-scheme-and-stack-geometry/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [007 T027, T028, T029](../007-scheme-and-stack-geometry/tasks.md); [007 T030, T031, T032](../007-scheme-and-stack-geometry/tasks.md) |
| T025 | [005 T102, T103, T104](../005-catalogue-foundation-and-release/tasks.md); [005 T105, T106, T107](../005-catalogue-foundation-and-release/tasks.md); [005 T108, T109, T110](../005-catalogue-foundation-and-release/tasks.md); [005 T111, T112, T113](../005-catalogue-foundation-and-release/tasks.md); [005 T114, T115, T116](../005-catalogue-foundation-and-release/tasks.md); [005 T117, T118, T119](../005-catalogue-foundation-and-release/tasks.md) |
| T027 | [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [001 T401, T402, T403](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T033 | [005 T144, T145, T146](../005-catalogue-foundation-and-release/tasks.md); [005 T147, T148, T149](../005-catalogue-foundation-and-release/tasks.md); [005 T150, T151, T152](../005-catalogue-foundation-and-release/tasks.md); [005 T180, T181, T182](../005-catalogue-foundation-and-release/tasks.md) |
| T035 | [005 T027, T028, T029](../005-catalogue-foundation-and-release/tasks.md); [005 T030, T031, T032](../005-catalogue-foundation-and-release/tasks.md); [005 T033, T034, T035](../005-catalogue-foundation-and-release/tasks.md); [009 T054, T055, T056](../009-algebraic-category-catalogue/tasks.md); [009 T057, T058, T059](../009-algebraic-category-catalogue/tasks.md); [009 T075, T076, T077](../009-algebraic-category-catalogue/tasks.md); [009 T078, T079, T080](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md); [009 T093, T094, T095](../009-algebraic-category-catalogue/tasks.md); [009 T096, T097, T098](../009-algebraic-category-catalogue/tasks.md); [009 T099, T100, T101](../009-algebraic-category-catalogue/tasks.md); [009 T102, T103, T104](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [003 T075, T076, T077](../003-arithmetic-lattice-foundations/tasks.md); [003 T078, T079, T080](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [009 T114, T115, T116](../009-algebraic-category-catalogue/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [005 T093, T094, T095](../005-catalogue-foundation-and-release/tasks.md); [005 T096, T097, T098](../005-catalogue-foundation-and-release/tasks.md); [005 T099, T100, T101](../005-catalogue-foundation-and-release/tasks.md); [005 T162, T163, T164](../005-catalogue-foundation-and-release/tasks.md); [001 T419, T420, T421](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T037 | [005 T120, T121, T122](../005-catalogue-foundation-and-release/tasks.md); [005 T123, T124, T125](../005-catalogue-foundation-and-release/tasks.md); [005 T126, T127, T128](../005-catalogue-foundation-and-release/tasks.md); [005 T129, T130, T131](../005-catalogue-foundation-and-release/tasks.md); [005 T132, T133, T134](../005-catalogue-foundation-and-release/tasks.md); [005 T135, T136, T137](../005-catalogue-foundation-and-release/tasks.md); [005 T147, T148, T149](../005-catalogue-foundation-and-release/tasks.md) |
| T039 | [005 T042, T043, T044](../005-catalogue-foundation-and-release/tasks.md); [001 T413, T414, T415](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T041 | [001 T371, T372, T373](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T392, T393, T394](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T051, T052, T053](../005-catalogue-foundation-and-release/tasks.md); [005 T054, T055, T056](../005-catalogue-foundation-and-release/tasks.md); [005 T057, T058, T059](../005-catalogue-foundation-and-release/tasks.md); [005 T060, T061, T062](../005-catalogue-foundation-and-release/tasks.md); [001 T416, T417, T418](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T419, T420, T421](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T422, T423, T424](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T425, T426, T427](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T046 | [007 T021, T022, T023](../007-scheme-and-stack-geometry/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [001 T428, T429, T430](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T431, T432, T433](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T048 | [009 T126, T127, T128](../009-algebraic-category-catalogue/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
| T052 | [003 T060, T061, T062](../003-arithmetic-lattice-foundations/tasks.md); [003 T063, T064, T065](../003-arithmetic-lattice-foundations/tasks.md); [003 T066, T067, T068](../003-arithmetic-lattice-foundations/tasks.md); [003 T069, T070, T071](../003-arithmetic-lattice-foundations/tasks.md); [003 T072, T073, T074](../003-arithmetic-lattice-foundations/tasks.md); [003 T075, T076, T077](../003-arithmetic-lattice-foundations/tasks.md); [003 T078, T079, T080](../003-arithmetic-lattice-foundations/tasks.md); [003 T081, T082, T083](../003-arithmetic-lattice-foundations/tasks.md); [003 T093, T094, T095](../003-arithmetic-lattice-foundations/tasks.md); [003 T096, T097, T098](../003-arithmetic-lattice-foundations/tasks.md); [003 T099, T100, T101](../003-arithmetic-lattice-foundations/tasks.md) |
| T056 | [009 T069, T070, T071](../009-algebraic-category-catalogue/tasks.md); [009 T072, T073, T074](../009-algebraic-category-catalogue/tasks.md); [005 T177, T178, T179](../005-catalogue-foundation-and-release/tasks.md) |
| T060 | [003 T084, T085, T086](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T062 | [003 T084, T085, T086](../003-arithmetic-lattice-foundations/tasks.md); [003 T087, T088, T089](../003-arithmetic-lattice-foundations/tasks.md); [003 T090, T091, T092](../003-arithmetic-lattice-foundations/tasks.md) |
| T064 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T087, T088, T089](../005-catalogue-foundation-and-release/tasks.md); [009 T021, T022, T023](../009-algebraic-category-catalogue/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T033, T034, T035](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T069, T070, T071](../009-algebraic-category-catalogue/tasks.md); [009 T072, T073, T074](../009-algebraic-category-catalogue/tasks.md) |
| T065 | [001 T368, T369, T370](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T371, T372, T373](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T386, T387, T388](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T389, T390, T391](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T392, T393, T394](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T425, T426, T427](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T066 | [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T045, T046, T047](../009-algebraic-category-catalogue/tasks.md); [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md) |
| T067 | [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T045, T046, T047](../009-algebraic-category-catalogue/tasks.md); [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md) |
| T068 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T021, T022, T023](../009-algebraic-category-catalogue/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T033, T034, T035](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T045, T046, T047](../009-algebraic-category-catalogue/tasks.md); [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md); [009 T126, T127, T128](../009-algebraic-category-catalogue/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
| T069 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T021, T022, T023](../009-algebraic-category-catalogue/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T033, T034, T035](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T045, T046, T047](../009-algebraic-category-catalogue/tasks.md); [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md); [009 T126, T127, T128](../009-algebraic-category-catalogue/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
| T070 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md) |
| T071 | [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [001 T401, T402, T403](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T072 | [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md) |
| T073 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T024, T025, T026](../009-algebraic-category-catalogue/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md) |
| T074 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T075, T076, T077](../009-algebraic-category-catalogue/tasks.md); [009 T078, T079, T080](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md); [009 T084, T085, T086](../009-algebraic-category-catalogue/tasks.md); [009 T087, T088, T089](../009-algebraic-category-catalogue/tasks.md); [009 T090, T091, T092](../009-algebraic-category-catalogue/tasks.md); [009 T093, T094, T095](../009-algebraic-category-catalogue/tasks.md); [009 T096, T097, T098](../009-algebraic-category-catalogue/tasks.md); [005 T138, T139, T140](../005-catalogue-foundation-and-release/tasks.md); [005 T141, T142, T143](../005-catalogue-foundation-and-release/tasks.md) |
| T075 | [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T099, T100, T101](../009-algebraic-category-catalogue/tasks.md); [009 T102, T103, T104](../009-algebraic-category-catalogue/tasks.md); [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [009 T132, T133, T134](../009-algebraic-category-catalogue/tasks.md); [009 T135, T136, T137](../009-algebraic-category-catalogue/tasks.md); [009 T138, T139, T140](../009-algebraic-category-catalogue/tasks.md); [009 T165, T166, T167](../009-algebraic-category-catalogue/tasks.md) |
| T076 | [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T075, T076, T077](../009-algebraic-category-catalogue/tasks.md); [009 T078, T079, T080](../009-algebraic-category-catalogue/tasks.md); [009 T081, T082, T083](../009-algebraic-category-catalogue/tasks.md) |
| T077 | [001 T371, T372, T373](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T096, T097, T098](../009-algebraic-category-catalogue/tasks.md); [001 T407, T408, T409](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T410, T411, T412](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T413, T414, T415](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T132, T133, T134](../005-catalogue-foundation-and-release/tasks.md); [005 T135, T136, T137](../005-catalogue-foundation-and-release/tasks.md); [005 T138, T139, T140](../005-catalogue-foundation-and-release/tasks.md); [005 T141, T142, T143](../005-catalogue-foundation-and-release/tasks.md); [005 T150, T151, T152](../005-catalogue-foundation-and-release/tasks.md); [001 T422, T423, T424](../001-catalogue-inputs-for-the-cas/tasks.md) |
| T078 | [009 T033, T034, T035](../009-algebraic-category-catalogue/tasks.md); [009 T036, T037, T038](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T060, T061, T062](../009-algebraic-category-catalogue/tasks.md); [009 T063, T064, T065](../009-algebraic-category-catalogue/tasks.md); [009 T066, T067, T068](../009-algebraic-category-catalogue/tasks.md); [009 T084, T085, T086](../009-algebraic-category-catalogue/tasks.md); [009 T087, T088, T089](../009-algebraic-category-catalogue/tasks.md); [009 T090, T091, T092](../009-algebraic-category-catalogue/tasks.md); [009 T126, T127, T128](../009-algebraic-category-catalogue/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md); [009 T132, T133, T134](../009-algebraic-category-catalogue/tasks.md); [009 T135, T136, T137](../009-algebraic-category-catalogue/tasks.md); [009 T138, T139, T140](../009-algebraic-category-catalogue/tasks.md); [005 T120, T121, T122](../005-catalogue-foundation-and-release/tasks.md); [005 T123, T124, T125](../005-catalogue-foundation-and-release/tasks.md); [005 T126, T127, T128](../005-catalogue-foundation-and-release/tasks.md); [005 T129, T130, T131](../005-catalogue-foundation-and-release/tasks.md); [005 T147, T148, T149](../005-catalogue-foundation-and-release/tasks.md); [009 T165, T166, T167](../009-algebraic-category-catalogue/tasks.md) |
| T080 | [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [009 T045, T046, T047](../009-algebraic-category-catalogue/tasks.md); [009 T048, T049, T050](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md) |
| T081 | [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T042, T043, T044](../005-catalogue-foundation-and-release/tasks.md); [005 T048, T049, T050](../005-catalogue-foundation-and-release/tasks.md); [009 T027, T028, T029](../009-algebraic-category-catalogue/tasks.md); [009 T030, T031, T032](../009-algebraic-category-catalogue/tasks.md); [009 T039, T040, T041](../009-algebraic-category-catalogue/tasks.md); [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T051, T052, T053](../009-algebraic-category-catalogue/tasks.md) |
| T082 | [009 T015, T016, T017](../009-algebraic-category-catalogue/tasks.md); [009 T018, T019, T020](../009-algebraic-category-catalogue/tasks.md); [009 T114, T115, T116](../009-algebraic-category-catalogue/tasks.md); [009 T117, T118, T119](../009-algebraic-category-catalogue/tasks.md); [009 T171, T172, T173](../009-algebraic-category-catalogue/tasks.md) |
| T085 | [005 T069, T070, T071](../005-catalogue-foundation-and-release/tasks.md); [005 T090, T091, T092](../005-catalogue-foundation-and-release/tasks.md) |
| T086 | [009 T015, T016, T017](../009-algebraic-category-catalogue/tasks.md); [009 T018, T019, T020](../009-algebraic-category-catalogue/tasks.md); [009 T054, T055, T056](../009-algebraic-category-catalogue/tasks.md); [009 T057, T058, T059](../009-algebraic-category-catalogue/tasks.md); [009 T120, T121, T122](../009-algebraic-category-catalogue/tasks.md); [009 T123, T124, T125](../009-algebraic-category-catalogue/tasks.md) |
| T089 | [001 T365, T366, T367](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T368, T369, T370](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T371, T372, T373](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T395, T396, T397](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T398, T399, T400](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T093, T094, T095](../005-catalogue-foundation-and-release/tasks.md) |
| T095 | [001 T371, T372, T373](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T374, T375, T376](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T377, T378, T379](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T380, T381, T382](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T383, T384, T385](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T033, T034, T035](../005-catalogue-foundation-and-release/tasks.md); [001 T404, T405, T406](../001-catalogue-inputs-for-the-cas/tasks.md); [001 T407, T408, T409](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T168, T169, T170](../005-catalogue-foundation-and-release/tasks.md) |

## Complete selected finite constructions before full version release
  Exact additional public-input prerequisite: [005 T212](../005-catalogue-foundation-and-release/tasks.md), the selected-real-order-inputs complete publication stage at its fixed full type. Only this actual interface is required; no unrelated full category version or internal-library call is inferred.

### Unit 434: T434, T435, T436

Paths: LeanCategories/Foundation/**, LeanCategories/Catalogue/Semantics/Foundation/**, LeanCategories/Catalogue/Semantics/ConstructorRegistration.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/**, LeanCategories/Catalogue/Registry/ComputationProbes.lean, Integration/RegistryConsumer/**, specs/001-catalogue-inputs-for-the-cas/**, :(glob)records/timing/**, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md

This is the complete selected finite cone/cocone, image and mono-factor interface
required by cas-dsl T175, not the full Sets@1, Subobjects or Quotients version.
Inputs: cas-dsl T172 and [formal005 T192–T194](../005-catalogue-foundation-and-release/tasks.md).
Reuse the existing set limit/colimit/diagram, PowerSets image, CoreIsomorphisms
and generic Arrow/Over declarations, including the valid prior evidence of
001 T013 and T089. It does not require the later fixed-fibre adjunction or a
full quotient/span category release. Full general mathematical definitions and
laws retain the original typed universe/existence hypotheses; only the admitted
native computation is restricted to the specified finite carriers/diagram shapes.

The fixed check module is
`LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Statements.lean`,
namespace `CasCatalogue.CategoryVersionChecks.SelectedFiniteConstructions`.
The independent statement phase fixes these actual general propositions before
proof/implementation allocation. The listed names are planned delivery targets.

Stage checks use only the fixed obligations assigned to their actual child; the statement module defines types without future proof inhabitants. The mandatory module rule is [api-obligations.md](../010-public-api-functorial-transport/api-obligations.md#independently-runnable-statement-constructor-action-and-release-checks).

- [ ] T434 Complete the actual selected constructors and their necessary typing
  laws. For every admitted finite diagram D:J→Sets, produce its chosen limit
  cone and colimit cocone with every actual leg, indexed at the same diagram
  and with its commutativity equations. Include the empty diagrams, finite
  products/coproducts, equalizers/coequalizers, pullbacks and pushouts. For each
  actual f:X→Y produce I=im(f), e:X→I and i:I→Y with i∘e=f, Epi(e) and Mono(i);
  the selected mono is exposed through the T192 constructor. The diagram,
  carrier and legs are genuine mathematical objects/maps, not replay metadata.
  Fixed check `selectedConstructors` universally checks these telescopes and
  laws, including empty carriers and the declared finite computational
  restriction of the general construction. Reuse source rows 17, 18, 20, 22,
  24 and 28 of the pinned Sets@1 API for these constructors and actions,
  retaining their full hypotheses and equations. The separate full power-set
  direct-image action remains with its complete version task.
  Focused verification:
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Constructors.lean`.
  Private unit check: `just test-commit`.

- [ ] T435 Complete all compatible mediators, diagram actions, selected factors
  and their general laws using T434. For every compatible cone/cocone, return
  the unique map to/from the selected universal object with all leg equations.
  For every admitted natural transformation, produce the induced limit/colimit
  map, its defining equations and identity/composition laws. For each mono
  j:J→Y and h:W→Y, prove that a factor k:W→J with j∘k=h exists exactly when
  im(h)⊆im(j), and is unique. Its public computational domain includes that
  actual containment hypothesis; an undecided native predicate is not False.
  Fixed checks `universalMediators`, `diagramActions` and `monoFactorIff`
  quantify over all compatible inputs at their stated types.
  Supply the required effective-quotient continuation of Sets@1 row 25 from the
  same selected pullback and coequalizer: for f, its kernel-pair quotient
  q:X→C has a comparison c:C→I with c∘q=e and an actual inverse satisfying
  both inverse laws. Check `coimageImageComparison` on the general admitted
  family; a cardinality match is insufficient. Publish all derived bodies
  through normalized_computation_derivation with whole-family equality and
  exact references, without a second image/quotient evaluator.
  Focused verification:
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Actions.lean`.
  Private unit check: `just test-commit`.

- [ ] T436 Publish and freshly import the whole T434/T435 interface. Fixed check
  `publicPublication` resolves and applies its exact registered references and
  verifies every required defining/universal/action/comparison equation over
  the complete mathematical hypotheses. Controls include both nullary
  constructions and their unique factors, noninjective/nonsurjective maps,
  relabeled choices with actual inverse comparison maps, a noncommuting
  proposed cone, a non-coequalizing proposed cocone factor, and noncontainment:
  j:Fin(1)→Fin(2) selects 0 while h:Fin(1)→Fin(2) selects 1, so no k satisfies
  j∘k=h. Reject those false admissions. No invalid factor becomes valid by
  sharing endpoints or cardinalities. Reuse RegistryConsumer at the exact
  released compiler/dependency tuple; the unchanged old consumer pin is not
  evidence for this release. The full fixed-ambient adjunction and quotient
  span category remain with their complete version tasks.
  Focused verification:
  `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedFiniteConstructions/Release.lean`
  and the actual fresh `lake env lean RegistryConsumer.lean` in
  `Integration/RegistryConsumer` after its normal dependency refresh.
  Private unit check: `just test-commit`.

Consumers: cas-dsl T175; native leaf001 T022–T024; the complete formal Subobjects
005 T036–T038, Slice005 T153–T155 and Quotients005 T183–T185 versions. Those
interfaces use these selected primitives rather than waiting for the whole
Sets@1 release. Full Sets@1 001 T368–T370 also consumes the complete
Subobjects adjunction for its original row 23 continuation; none of that
acceptance is removed. Complete-interface milestone: all three children and
their full acceptance; private push check `just test-push`. Record exact
commands, source/input identity and the tested release pin in the native run.
