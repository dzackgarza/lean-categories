# Tasks: Scheme and stack geometry

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[quickstart.md](quickstart.md)

**Tests**: each task's check is the tier-1 elaboration of its modules and the theorems it names;
the milestone runs `just test`. Each task applies Contract O of feature 003.

Paths are relative to `LeanCategories/`.

## Format: `[ID] [P?] [Story] Description`

`[P]` marks a task whose drafting can run beside its neighbours; Lean checks run one at a time
(constitution E10). Inputs from other features are cited as "002 Tnnn".

## Execution order

Use the [repository-wide Spec Kit execution order](../002-foundational-corpus-sweeps/tasks.md#repository-wide-execution-order)
under constitution M11. The task IDs here are the implementation units and their checkboxes
own completion. The phase headings group related requirements, not a competing scheduler.
Do the exact prerequisites of the selected task first, in their owning features. Definitions
precede independent proof work, including across features. Immediate intake retains the feature’s source and review obligations (M9).

## Phase 1: Sources

- [ ] T001 Read through the live library (the `zotero` skill, `health()` first) the definitions
  of research D3, D4, D7 and D8: the Stacks Project definitions of a variety, an algebraic space,
  an algebraic stack and a Deligne–Mumford stack; Kollár–Mori §2.3; Kollár, *Singularities of the
  MMP*, §5; Kollár, *Families of Varieties of General Type*, the chapters on stable families;
  arXiv:2312.03638 §§5, 7. Record each item key, tag and locator in #38 or #39, and run the search
  of constitution M8 for every notion of FR-001–FR-014. A source that the library does not hold
  is added to it first (002 research D16).

## Phase 2: Schemes (US1, #38)

- [ ] T002 [US1] FR-001: register $\mathbf{Sch}_{/S}$ with base change and the morphism properties
  of FR-001 as Mathlib `MorphismProperty`s with their stability theorems. Files:
  `AlgebraicGeometry/Scheme/`, `Catalogue/Semantics/Algebra/Schemes.lean`. Inputs: T001, 001 T023
  (slices and Spec), 001 T046 ($\mathbf{Sch} \to \mathbf{Top}$).
  Check: a new `AlgebraicGeometry/Scheme/MorphismPropertyTests.lean`.
- [ ] T003 [US1] FR-002: varieties by D3, their dimension, and curves and surfaces as values of
  one family of proper varieties; compare `Schemes/Varieties.lean` and
  `AlgebraicGeometry/ClassicalVariety.lean` with D3 and keep one owner. Inputs: T002. Decision: D3.
  Check: $\mathbb P^1_k$ is a curve and $\mathbb P^2_k$ a surface; $\operatorname{Spec} k[x]/(x^2)$
  is not a variety.
- [ ] T004 [US1] FR-003: coherent sheaves, reflexive sheaves as the isomorphism locus of
  $F \to F^{\vee\vee}$ and reflexive powers. Files: `AlgebraicGeometry/Modules/`. Inputs: T002.
  Check: a new `AlgebraicGeometry/Modules/ReflexiveTests.lean`.
- [ ] T005 [US1] FR-003: Weil and Cartier divisors, $\mathbb Q$-divisors, the class group, the
  Picard group, the canonical and dualizing sheaves and the demi-normal data of D4, at the corpus
  owners. Files: `Schemes/Divisors.lean`, `Schemes/WeilDivisorClassGroupData.lean`. Inputs: T004,
  002 T029, 002 T030. Decision: D4. Check: $\operatorname{Cl}(\mathbb P^n_k) \cong \mathbb Z$.
- [ ] T006 [US1] FR-004: the blowup of a scheme along a closed subscheme with its universal
  property. Files: a new `AlgebraicGeometry/Blowup.lean`. Inputs: T002. Check: the blowup of
  $\mathbb A^2_k$ at the origin and its universal property.
- [ ] T007 [US1] FR-004: cyclic covers with their governing algebra and root datum, finite
  quotients with their action, minimal resolutions of rational double points with their
  minimality, and covers and families as arrow-category loci. Files: a new
  `AlgebraicGeometry/Covers.lean`, `AlgebraicGeometry/Blowup.lean`. Inputs: T005, T006. Check:
  the double cover of $\mathbb P^1_k$ branched at two points.

## Phase 3: Stacks (US2, #39)

- [ ] T008 [US2] FR-005: categories fibred in groupoids over $\mathbf{Sch}_{/S}$, descent data,
  prestacks and stacks for the fppf topology. Files: a new `AlgebraicGeometry/Stacks/Basic.lean`.
  Inputs: T002. Decision: D5. Check: the stack of quasi-coherent sheaves satisfies descent.
- [ ] T009 [US2] FR-006: algebraic spaces, algebraic and Deligne–Mumford stacks, representable
  morphisms, diagonals, atlases and the fully faithful chain of FR-006. Files: a new
  `AlgebraicGeometry/Stacks/Algebraic.lean`. Inputs: T008. Decision: D6. Check: a scheme is an
  algebraic space through the embedding; a coarse moduli space is not taken to be a variety.
- [ ] T010 [US2] FR-007: group objects and actions, torsors, $BG$ and $[X/G]$ with their stack
  conditions and the coarse orbit sheaf. Files: a new `AlgebraicGeometry/Stacks/Quotient.lean`.
  Inputs: T009. Check: $[\operatorname{Spec} k / G]$ is $BG$ for a finite group $G$.
  Acceptance also includes the geometric torsor transport and inverse comparisons, as specified in the [ordinary mathematical interfaces](../001-catalogue-inputs-for-the-cas/spec.md#mathematical-interfaces-of-the-category-versions).
- [ ] T011 [US2] FR-008: moduli problems, fine moduli objects and coarse moduli spaces. Files: a
  new `AlgebraicGeometry/Stacks/Moduli.lean`. Inputs: T009. Check: the moduli problem of
  $G$-torsors is the stack $BG$, which has no fine moduli scheme for a nontrivial finite $G$.
- [ ] T012 [US2] FR-009: square-zero extensions, deformation groupoids, the cotangent complex and
  the two deformation problems of D9 through the transitivity triangle. Files: a new
  `AlgebraicGeometry/Deformation.lean`, `CategoryTheory/Deformation.lean`. Inputs: T002.
  Decision: D9. Check: the tangent space of $\operatorname{Spec} k[x]$ at the origin is $k$.

## Phase 4: Pairs and the KSBA stack (US3, #39, #9)

- [ ] T013 [US3] FR-010: log pairs, discrepancies on divisorial valuations, and the classes of
  D7. Files: a new `AlgebraicGeometry/Pairs/Singularities.lean`. Inputs: T005, T006. Decision: D7.
  Check: an $A_1$ surface singularity is canonical; a pair whose $K_X + \Delta$ is not
  $\mathbb Q$-Cartier is refused.
- [ ] T014 [US3] FR-011: stable pairs and stable families with Kollár's condition. Files: a new
  `AlgebraicGeometry/Pairs/Stable.lean`. Inputs: T013. Decision: D7. Check: a smooth curve of
  genus $2$ with $\Delta = 0$ is stable; $\mathbb P^1$ with $\Delta = 0$ is not.
- [ ] T015 [US3] FR-012: the KSBA moduli fibred category and its stack condition. Files: a new
  `AlgebraicGeometry/Pairs/KSBA.lean`. Inputs: T008, T014. Decisions: D2, D8. Check: tier 1 with
  the descent theorem.
- [ ] T016 [US3] FR-013: the Coble instance predicate. Files: `AlgebraicGeometry/Pairs/KSBA.lean`.
  Inputs: T015, T001. Decision: D8. Check: the invariants are those read from the source.

## Phase 5: Stable curves (US4, #39)

- [ ] T017 [P] [US4] FR-014: stable marked graphs, isomorphisms, contractions and the
  specialization poset. Files: a new `Combinatorics/StableGraph.lean`. Check: the four stable
  graphs of $\overline{\mathcal M}_{0,4}$ and their poset.
- [ ] T018 [US4] FR-014: the moduli fibred category $\overline{\mathcal M}_{g,n}$ of stable curves
  and its stack condition; the dual-graph map to the poset of T017. Files: a new
  `AlgebraicGeometry/Stacks/StableCurves.lean`. Inputs: T008, T017. Decision: D2. Check: tier 1.

## Phase 6: Registry and milestone

- [ ] T019 FR-015: registry rows for the categories of this feature with their structural
  functors; update the "Lean realization status" paragraphs of `FOUNDATIONS.md` Part VII that the
  feature changes. Files: `Catalogue/Semantics/Algebra/Schemes.lean`, a new
  `Catalogue/Semantics/Algebra/Stacks.lean`. Inputs: T002–T018. Check:
  `Catalogue/Registry/SnapshotTests.lean` lists the rows.
- [ ] T020 Milestone: every requirement holds, the success-criteria table is measured at the
  milestone revision, and `just test` passes. Performs no other work.

## Dependencies & Execution Order

- T001 first. T002 needs 001 T023 and 001 T046 and precedes Phases 2–5. T005 needs 002 T029 and
  002 T030. T008 before T009–T011, T015, T018.
- T013 needs T005, T006; T014 needs T013; T015 needs T008, T014; T016 needs T015.
- T019 after T002–T018; T020 last.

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
| T002 | Actual base-scheme structure arrows, ring maps, localization and affine presentation inputs. | Spec actions, base-change/pushout maps, fibre-product projections and universal factors. | Prove variance, commuting-triangle and universal equations, including nilpotent and selected-prime cases. |
| T003 | Actual scheme/property restrictions and dimension inputs. | The declared invariant and restriction maps. | Prove comparisons on the exact domain; reduction cannot silently replace the requested scheme. |
| T004 | Coherent module/sheaf presentations and actual base/stalk inputs. | Induced stalk/module maps and local-freeness/Fitting comparisons. | Prove the prescribed sheaf and module laws through public ring/module APIs. |

## Exact domain delivery children

The following unchecked tasks are separately assignable mathematical interface
deliveries. They refine the broader owners named in
[the complete domain map](../010-public-api-functorial-transport/downstream-owners.md).
Use the exact authenticated assignments in
[Owner task dispatch](../010-public-api-functorial-transport/plan.md#owner-task-dispatch).
No old checkbox is reinterpreted as proving a new requirement. Every version has
three exact child IDs: public constructors/results; morphism and derived-body
actions with the laws needed for their types; and remaining laws, comparisons
and checked publication. All three share the complete version requirements,
preserving each port's actual admitted domain. A later version extends an earlier
port only where its specification explicitly requires that extension; admitting
more carrier objects does not extend every old port to those objects. The version
scope is the complete collection of these per-port obligations, not their
Cartesian product with all version carriers. In particular, a finite-only port
does not become available on arbitrary infinite sets. A transport C→D may use a
port only when its preconditions hold on every admitted input of C; otherwise
restrict its source to the corresponding declared subcategory. A partial-method
fallback cannot establish whole-source transport. The children form one tightly
coupled commit unit.
A version is complete only when all three children and every cumulative API row
satisfy acceptance on that row's precise admitted domain.
Derived interfaces use the existing normalized computation derivation publication:
the checked Lean body and whole-family proof are the executable source. Exact
ordered slots and registered public computational heads retain their owners;
the common consumer validates public-call closure and grounded availability.
Each address retains its exact tagged reference. A bare head requires unique
authoritative identity or an applicable upstream identity/comparison; unresolved
aliases use the existing exact-reference typed slots, including whole lawful
families where needed. Equal Names/types and provider order cannot choose an
address; an unaddressed ambiguity is rejected before native invocation.
Authority comes from the existing typed publication, not the number of currently
loaded matching Names; adding an alias cannot reinterpret a published call.
Required comparison components are genuine morphism families in their actual
target categories. Publish their exact existing-interface morphism references,
checked bodies and laws while retaining the owning cell; a derived constructor
path is not permission for native execution. A whole higher cell is not relabeled
as a morphism of the base category. The map/release children deliver any missing
component families before a consumer uses them.
A declaration name alone, a new bespoke leaf port or a second body registry does
not complete this obligation.

A child reuses the actual declarations of its listed owners. It does not import
an umbrella task's unrelated domain or scheduler dependencies. For example,
finite topology is independent of schemes; finite actions are independent of
arbitrary presented-group delivery; the selected module/power domains are
independent of a full non-PID splitting or Clifford/differential-graded programme.
Missing mathematical prerequisites are completed at their actual declaration
owner as part of the child's specified closure. Cross-category co-development
named in the map is coordinated at those exact receiving tasks, with their
actual public declarations shared; a mutually required declaration is not turned
into an impossible pair of whole-task completion prerequisites.

All these later CAS-directed tasks follow cas-dsl feature 001 T172. The small
pre-gate closure is owned separately by feature 010; reusing it does not close a
full category version. Each child requires a separately assigned implementer in
lean-categories, independent mathematical source/reuse review and required Lean
checks. The native implementer receives the resulting formal pin and public
declarations; native code and expected native answers do not define their meaning.

Each literal Unit below is one attributable commit. The private unit recipe is
`just test-commit`, applied to its actual staged scope through the existing hook.
The complete version release is that unit's milestone; its private push recipe
is `just test-push` through the actual outgoing-ref hook. These existing recipes
do not replace the task's mathematical acceptance or independent source review.
Commit/push identities and command results are recorded privately in the owning
native run, never as a replacement for delivered declarations. No new checker or
status ledger is introduced.

Every unit below also binds its actual focused Lean acceptance module and three
named assertion groups, with the complete source API rows numbered A01 onward.
These are planned source files/check declarations at the existing Catalogue
semantic-test boundary, not additional mathematical models or a registry of
signatures. Reuse the definitions and proofs at the listed mathematical owners.
At the mathematical statement stage, materialize the exact propositions and
dependent type assertions fixed by those rows in the named module; obtain the
required independent statement acceptance before allocating proof or executable
implementation work. The allocation names that module, its exact fully qualified
proposition/check, the row's complete source hypotheses and the accepted plan pin.
An assertion-group name is not itself a proposition: its members must have the
actual general Lean types fixed by the rows, including universe/domain conditions,
not a constant True, a declaration-existence test or an easier selected example.
The constructor group checks every row's public input telescope and prescribed
object/constructor values; the map group checks its actual law-bearing actions
and full-family derivation equality; the release group checks all remaining
equations, universal properties, naturality, comparisons and separating cases,
then resolves and applies the released exact references. The focused command
executes those checks in Lean. Preserve the complete admitted domain of each port.
These assertions are independent public semantic expectations, not a copy of
implementation internals. The existing commit/push hooks are additional gates.
Run each displayed Lean selector through the existing admitted producer, using
`just test-file <module>` or the already admitted equivalent; it is not permission
to start an unadmitted Lean process. Mathematical proof delivery also retains
independent kernel replay through native Lake's `--paranoid` option at the bound
target, as required by the statement/proof workflow. Any new declaration updates
its existing foundational-definition or corpus-mapping row and All.lean import;
these are the current M9/M11 obligations, not another inventory.

### Unit 21: T021, T022, T023

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Complete version delivery: `cat.schemes@0`.** Domain: The declared affine Spec constructions of the selected polynomial/commutative ring parents, with actual contravariant morphism action where selected. Use Algebra/Schemes and obj.schemes.spec_base; retain the selected coordinate ring and map. The existing affine scheme typing judgments are formal. Expose native affine computations only for actual declared computational obligations, not an ad hoc scheme representation for formally settled questions.

Binding scope for every child: [all version-0 domain clauses and its 2 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`. Assertion members cover A01–A02 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T023, T046](../001-catalogue-inputs-for-the-cas/tasks.md); [007 T002, T003](../007-scheme-and-stack-geometry/tasks.md).

- [ ] T021 Complete every public object/result and constructor of `cat.schemes@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Schemes.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T022 Complete the morphisms and derived public-call bodies of `cat.schemes@0`.
  Use T021's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Schemes.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T023 Complete all remaining laws, comparisons and checked release of `cat.schemes@0`.
  Require T021 and T022. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Schemes.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T046; lean-cas-dsl-leaves 036-schemes T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 24: T024, T025, T026

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Complete version delivery: `cat.schemes@1`.** Domain: Finite affine presentations with specified exact coefficient rings, finitely generated ideals, and finitely many localization denominators. Closed/basic open immersions, fibre products, dimension and actual residue maps at supplied primes use the corresponding commutative-ring operations. A principal open on a presented quotient is Spec(R[1/a]) with the contravariant localization arrow, not the reduced open locus or a fraction field. The empty open for nilpotent a has zero coordinate ring. The induced stalk map of a scheme arrow is the localization factor on the actual contracted prime and selected source/target local rings (CommutativeRings@3).

Binding scope for every child: [all version-1 domain clauses and its 4 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#036-schemes-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`. Assertion members cover A01–A04 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [007 T023](../007-scheme-and-stack-geometry/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T023, T046](../001-catalogue-inputs-for-the-cas/tasks.md); [007 T002, T003, T004](../007-scheme-and-stack-geometry/tasks.md); [009 T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T024 Complete every public object/result and constructor of `cat.schemes@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.Schemes.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T025 Complete the morphisms and derived public-call bodies of `cat.schemes@1`.
  Use T024's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.Schemes.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T026 Complete all remaining laws, comparisons and checked release of `cat.schemes@1`.
  Require T024 and T025. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.Schemes.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T113; lean-cas-dsl-leaves 036-schemes T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 27: T027, T028, T029

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Complete version delivery: `cat.schemes_over_ring@0`.** Domain: The selected scheme over Spec(R) from an actual R-algebra of the preceding version. Use family.schemes_over_ring and obj.schemes_over.spec_polynomials/spec_mv_polynomials (Algebra/Schemes). Retain the selected map to Spec(R) induced by the actual coefficient map, not just the underlying scheme. These placements are formal unless a declared computation is demanded.

Binding scope for every child: [all version-0 domain clauses and its 3 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-0). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`. Assertion members cover A01–A03 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172. Reuse owners, not wholesale prerequisites: [001 T023](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T015](../005-catalogue-foundation-and-release/tasks.md); [007 T002](../007-scheme-and-stack-geometry/tasks.md).

- [ ] T027 Complete every public object/result and constructor of `cat.schemes_over_ring@0`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T028 Complete the morphisms and derived public-call bodies of `cat.schemes_over_ring@0`.
  Use T027's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T029 Complete all remaining laws, comparisons and checked release of `cat.schemes_over_ring@0`.
  Require T027 and T028. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T047; lean-cas-dsl-leaves 037-schemes-over-ring T001, T002, T003. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Unit 30: T030, T031, T032

Paths: LeanCategories/AlgebraicGeometry/**, LeanCategories/Schemes/**, LeanCategories/Schemes.lean, LeanCategories/Geometry/**, LeanCategories/CategoryTheory/**, LeanCategories/ForMathlib/**, LeanCategories/Catalogue/**, LeanCategories/All.lean, Integration/**, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md, specs/007-scheme-and-stack-geometry/**, :(glob)records/timing/**

**Complete version delivery: `cat.schemes_over_ring@1`.** Domain: In the affine subcategory over Spec R, transport the actual algebra structure arrows, not just the selected coordinate algebra or base label. An arrow over Spec R must satisfy its commuting triangle; the carrier identity between distinct structure maps is invalid. Base change along Spec(q):Spec S→Spec R is covariant on scheme arrows, using the contravariant Spec of the corresponding algebra pushout maps: for f:A→B over R, S⊗f:S⊗A→S⊗B induces Spec(S⊗B)→Spec(S⊗A), compatible with both selected projections. The generic slice adjunction is postcomposition left adjoint to pullback, not a new geometry-specific adjunction.

Binding scope for every child: [all version-1 domain clauses and its 5 cumulative API rows](../010-public-api-functorial-transport/downstream-owners.md#037-schemes-over-ring-version-1). The short domain sentence does not narrow that scope.

Fixed focused target: `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`; command from the repository root: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`. Assertion members cover A01–A05 at the full source types and hypotheses. These are planned checked-source targets, not existing implementation evidence.

Inputs: cas-dsl 001 T172; [007 T029](../007-scheme-and-stack-geometry/tasks.md) for the preceding domain. Reuse owners, not wholesale prerequisites: [001 T023](../001-catalogue-inputs-for-the-cas/tasks.md); [005 T010, T015](../005-catalogue-foundation-and-release/tasks.md); [007 T002](../007-scheme-and-stack-geometry/tasks.md); [009 T002, T003](../009-algebraic-category-catalogue/tasks.md).

- [ ] T030 Complete every public object/result and constructor of `cat.schemes_over_ring@1`.
  At the actual mathematical owner, define or reuse the entire parameterized
  constructor telescope and every required selected object/map input. Identify
  each input's public producer and source hypotheses over that port's
  declared admitted domain. Extend it only where this version explicitly
  requires; a larger carrier class alone does not widen an earlier port.
  Establish all object/constructor well-formedness laws and expose
  the typed public declarations; a signature with no checked definition fails.
  Acceptance: every cumulative object/result/constructor row is available at
  its intended generality and has a checked public-source telescope, including
  each expressly widened port domain and required selected parameters.
  Exact check: `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1.publicInputTelescopes` in the fixed module, with each A-row's
  domain/endpoint objects and prescribed constructor inputs universally typed.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T031 Complete the morphisms and derived public-call bodies of `cat.schemes_over_ring@1`.
  Use T030's typed constructors to define all required morphisms, object/map
  actions, defining maps and mediators. Prove identity/composition and all
  other laws required to construct the actual functor, homomorphism or cone;
  do not defer a law needed to type this child's delivered mathematical value.
  For every derived interface, publish its actual transparent Lean body and
  whole-family equality via normalized_computation_derivation. Preserve the
  exact typed slots and registered public call heads for the generic consumer's
  closure audit; no private source accessor or new bespoke native recipe.
  Acceptance: every cumulative action/map row is a checked mathematical value
  with correctly dependent endpoints and a checked body wherever derived,
  on its own admitted domain with only the specified per-port extensions.
  Exact check: `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1.lawfulPublicBodies` in the fixed module; check each actual
  dependent action, identity/composition law and derived whole-family equality.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

- [ ] T032 Complete all remaining laws, comparisons and checked release of `cat.schemes_over_ring@1`.
  Require T030 and T031. Prove the remaining defining/universal/naturality
  equations, comparisons and required separating cases at their intended
  generality. Establish every computational-domain restriction explicitly.
  Publish and freshly import the entire cumulative public interface at an exact
  release revision, including each derived interface's checkedComputationDerivations
  and whole-family equality. The release covers all domain clauses while
  retaining each port's restrictions; prior versions and selected examples
  do not substitute for an expressly required per-port domain extension.
  Acceptance: all three child checks hold, all cumulative API rows import,
  every stipulated law/comparison/control is proved, and the consuming owner
  receives the exact formal pin and declarations. No declaration-only release.
  Exact check: `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1.fullDomainPublication` in the fixed module, with every
  A-row equation/universal property/comparison/control and the actual registry
  application at the released types. Reuse Integration/RegistryConsumer for
  the separate fresh remote-pin import; align its existing compiler/dependency
  tuple rather than treating its baseline v4.36 pin as compatible automatically.
  Focused verification: `lake env lean LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing.lean`.
  Private unit check: `just test-commit` through the actual staged-scope hook.

Consumer: cas-dsl 001 T114; lean-cas-dsl-leaves 037-schemes-over-ring T004, T005, T006. Complete-version milestone: all three children; private push check `just test-push` through the actual outgoing-ref hook. Record exact revisions and command results privately in the owning run.

### Parent completion and domain children

The named parent retains all its original requirements and depends on the
relevant mathematical output of these children before its full checkbox closes.
A child may finish first; that does not claim the broader parent is complete.
Previously checked parent evidence is reused only as recorded and gains no new
acceptance requirement or implied completion.

| Original unchecked parent | Exact domain deliveries contributing to its scope |
| --- | --- |
| T002 | [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [009 T111, T112, T113](../009-algebraic-category-catalogue/tasks.md); [007 T021, T022, T023](../007-scheme-and-stack-geometry/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [007 T027, T028, T029](../007-scheme-and-stack-geometry/tasks.md); [007 T030, T031, T032](../007-scheme-and-stack-geometry/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
| T003 | [009 T042, T043, T044](../009-algebraic-category-catalogue/tasks.md); [007 T021, T022, T023](../007-scheme-and-stack-geometry/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md) |
| T004 | [009 T105, T106, T107](../009-algebraic-category-catalogue/tasks.md); [007 T024, T025, T026](../007-scheme-and-stack-geometry/tasks.md); [009 T129, T130, T131](../009-algebraic-category-catalogue/tasks.md) |
