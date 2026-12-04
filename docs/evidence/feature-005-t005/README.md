# Feature 005 T005 — classifier identity (`FR-006`)

Implementation and focused evidence for lean-categories#30 T005. This file records the author's
checks only. **It is not an independent-alignment verdict and is not a delivery/self-approval.**

## Starting state and scope

* Worktree / branch: `.scratch/wt005-t005` / `wt005-t005`.
* Starting revision: `d3b693f862cf8d5df64ef088d0eb6355f680fd07` (T004 delivered, T005 open).
* Native owner-sdd run: `57bc8fd0`, work unit `feature-005-t005-issue-30`; intake routed `analyze`
  and the requirements analysis returned `consistent` before implementation.
* Toolchain / Mathlib: `leanprover/lean4:v4.37.0-rc1` /
  `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, with the existing certified dependency links.
* Scope: exactly the four T005 obligations. T004 source is unchanged. #30 and all later tasks stay
  open. No dependency, toolchain, linter-suppression, whole-gate or broad-suite change was made.

## Source and search record

The primary requirements are `tasks.md` T005 and #30 comment **5126947443**. The formalization-corpus
queries and nearest hits are retained under `logs/t005-lc09-*.log`; the batch's timeouts and empty
results are recorded rather than replaced with invented hits. Reused owners include
`FreeMagma.lift`, `SupIrred`/`InfIrred`, `Flag`, `Scheme.Hom.fiber`, `topologicalKrullDim`, and
`LocallyOfFiniteType`. TauCeti `Topology/PureDimension.lean`'s `IsPureDimensional` formula is the
fibre-equidimension formula, extended only by Stacks' local-finite-type and nonempty-fibre clauses.

Primary mathematical sources checked:

* Sage, [`FiniteLatticePoset.is_trim`, `is_extremal`, `is_left_modular`, `is_stone`,
  `is_semidistributive`, `is_congruence_uniform`, and `day_doubling`](https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html).
  The implementation order is the same after transitive closure: Sage's replaced cover `(e,0) →
  (e',0)` remains the path `(e,0) → (e,1) → (e',0)`.
* Sage, [`Magmas.FinitelyGeneratedAsMagma`](https://doc.sagemath.org/html/en/reference/categories/sage/categories/magmas.html):
  every element is a recursive product of finitely many generators, and morphisms need not preserve
  the selected generating family.
* Sage, [`LambdaBracketAlgebras`](https://doc.sagemath.org/html/en/reference/categories/sage/categories/lambda_bracket_algebras.html)
  and [`LieConformalAlgebras`](https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_conformal_algebras.html):
  a module with translation and finitely supported bilinear products satisfying the two
  sesquilinearity identities. The stronger subclass's skew-symmetry and Jacobi conditions are not
  added to the λ-bracket host.
* The Stacks project, [Definition 29.30.1 (02NJ)](https://stacks.math.columbia.edu/tag/02NJ): local
  finite type and equidimensional **nonempty** fibres of the stated dimension.

## Implementation by obligation

| T005 item | Production / acceptance |
| --- | --- |
| Reject one `(semantic classifier, host)` twice | `sameClassifierAndHost`, `duplicateClassifierAndHostEntries`, and `SemanticState.hasClassifierAndHost`; checked in authored persistence and in replayed-state validation. The duplicate helper reports the later spelling. |
| Correct real classifier declaration checking | `ensureClassifierDeclaration` checks the actual three arguments of `Classifier B [AmbientModel B] C`, replacing the incorrect one-argument test. All imported existing classifier rows validate after this correction. |
| Fourteen #30 collisions | `historicalCollisions` has exactly fourteen groups and eighteen alias IDs. Existing canonical rows are used once. Every old spelling is registered as a `PropertyEntry`, and every fresh second classifier spelling is rejected through `addSemanticEntryChecked`. The inverse fixture uses the actual unital-magma host; `withbasis` uses the existing `Module.Free` classifier. |
| New missing owners | `infinite`, `finitelyGeneratedMagma`, `domainOnCommutativeRings`, `relativeDimensionOne(OverRing)`, and `finitelyGeneratedLambdaBracket`, each with a concrete implementation and its own typed realization. |
| Six lattice-poset classifiers | `trim`, `stone`, `extremal`, `semidistributive`, `congruenceUniform`, and `chainGraded`, each with an operation-defined total category and realization. The host is `FinBddLat`; Stone's host is the finite bounded distributive category. |
| Day congruence-uniform construction | `DayDoubling` is one ordinary copy plus the second branch restricted to the interval, under the lexicographic order. Joins, meets, bounds, finiteness and the bounded-lattice structure are implemented. `ConstructibleByIntervalDoubling` generates singleton, interval-doubling and order-isomorphic finite lattices. |
| Integration | `All.lean` imports `ClassifierIdentityTests.lean`. `Catalogue.lean` was not changed. |

The aliases remain `PropertyEntry` rows with the canonical classifier ID and canonical host; no
second `ClassifierEntry` is created for an old spelling. The fresh duplicate IDs in the test are not
already present, so rejection cannot be supplied by the ordinary stable-ID check instead of the new
structural check. A separate replay assertion verifies the persisted-state boundary.

### Statement audit and correction

The initial relative-dimension predicate was too weak semantically even though it elaborated: it
required total dimension of every fibre. Review against Stacks 02NJ corrected it to the conjunction
of `LocallyOfFiniteType f` and, only for every nonempty fibre, equality of every irreducible
component's dimension to the requested value. No screenshot, synthetic fixture or fabricated red
build is used for that source-fidelity correction. The final fixture suite passes after the repair.

The other source comparisons found: extremality uses `Order.krullDim` for longest-chain cover count,
trim requires left-modularity of every element, Stone uses the greatest-disjoint-element definition
of pseudocomplement, maximal chains are Mathlib `Flag`s, and the Day order has the same relation as
Sage after cover closure. The λ-bracket host includes no skew-symmetry or Jacobi hypothesis.

### First independent finding and its repair

An independent DeepSeek reviewer returned **tasks_appended** at `40f24ecc` (full report:
`independent-review-tasks-appended.md`). It confirmed the other requirements but found that the
fourteen authored-boundary duplicate assertions reused the canonical realization, so realization-ID
validation at `Semantic.lean:1614-1615` rejected each row before the new structural check at
`:3230-3232`.

The acceptance now supplies fourteen explicit realization witnesses, one per fresh duplicate ID. These use the same actual category/classifier and the existing host realization,
but each has its own identifier and empty total realization. The duplicate hypothesis is asserted
positively first, and every public-path refusal must equal exactly
`duplicate normalized registry classifier/host identity: <fresh ID>`; an unrelated exception fails
the acceptance. The production duplicate guard was not changed to pass a test. The replay test
continues independently.

## Focused elaboration

All commands use the existing `just test-file` recipe with its 60-second per-file default, under the
worktree's standard `relaxedAutoImplicit=false` and `weak.linter.mathlibStandardSet=true` options.

| Selector | Raw log | Result / timing |
| --- | --- | --- |
| `just test-file LeanCategories/Catalogue/Registry/Semantic.lean` | `logs/semantic-green.log` | exit 0, 5744 jobs, 5.500 s; timing records `semantic-build-timing.{log,tsv}` |
| `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` | `logs/classifier-identity-green.log` | exit 0, 7432 jobs, 0.897 s; timing records `classifier-identity-build-timing.{log,tsv}` |

The retained `Semantic` green log has `revision: 6005e6780ec9379bdfc19e55ba5faa94e110fe05`.
The final acceptance replay at `b1f17bd4f77de45651b73181c1edc14ead8740f9` is also green, as a
cached no-op replay with zero timed jobs; the immediately preceding full build of the identical
acceptance source took 0.897 s and is recorded in the acceptance timing files.
The implementation commit `3df732c9` was followed by a merge of live `main`
`157b190a2252d4c540debb67f2fced9ffc80f55a`. Its only conflict was the classifier-result guard:
the merge retained T005's exact `Classifier 3` saturated-application check rather than the upstream
independent `isAppOf` repair. All other upstream changes were preserved, and both selectors above
were rerun at the merged revision.

`logs/provisional-acceptance-red.log` retains the earlier real elaboration failure in the provisional
harness (partial-definition kernel reduction and command syntax); it was not used in the final
acceptance. The final harness executes the compiled structural predicate through `run_meta` instead
of incorrectly trying to prove `CategoryExpr.syntacticEq` by kernel reduction. This explains why
compiled evaluation and `rfl`/`decide` differ; it is not a mathematical exception.

No whole-library `just test` or separate whole-`LeanCategories.All` elaboration was run. The task
calls for focused modules and no full gate; CI owns broader acceptance. The standalone build's
remaining warnings are inherited registry/semantics warnings, not new T005 linter suppressions.

## Issue-branch integration and replay

The issue branch `itree/30` was based on `f784ed84`, which contained the T004 production but not
its completion record. The branch carries the reviewed T005 source in two commits: `5a47f286`
imports the T005 implementation from the main candidate, and `afe6ae58` applies the first
independent finding's realization-boundary repair. The T004 completion record, including the
independent **aligned** verdict `7408220931`, is restored by `26f94933`. No unrelated main change
was merged into this branch.

The source files at the replayed branch revision are byte-identical to the reviewed source:
`LeanCategories/Catalogue/Registry/Semantic.lean` matches `3df732c9`, and
`LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` matches `b1f17bd4`. The focused
replay at branch commits `5ecd33eb` and `ed4324ea` repeated both selectors and the axiom probe:

| Command | Raw log | Result |
| --- | --- | --- |
| `just test-file LeanCategories/Catalogue/Registry/Semantic.lean` | `logs/branch-candidate-semantic-green.log` | exit 0, 5744 jobs |
| `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` | `logs/branch-candidate-classifier-identity-green.log` | exit 0, 7432 jobs |
| `lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true docs/evidence/feature-005-t005/logs/axioms-probe.lean` | `logs/branch-candidate-axioms.txt` | exit 0, 82 reports |

The replay was fully cached, so each `build-timing` TSV recorded zero timed module jobs. Those
generated `build-timings/` files are transient; the complete command transcripts above are the
retained evidence.

The branch replay's 82 axiom reports again use only `propext`, `Classical.choice` and
`Quot.sound`, with no `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`, or new project axiom.

## Issue #30 inherited scope

Issue #30 is routed to feature 005 T001–T005. T001–T004 are already delivered on `main` with their
own task records and evidence under `docs/evidence/feature-005-t00{1..4}/`; T004's completion record
cites independent aligned verdict `7408220931` at `f784ed84`. T005 is the only remaining #30
obligation. This branch starts at `f784ed84`, restores T004's completion record, and carries only
the T005 implementation and its evidence. It does not replace T001–T004.

The starting revision's T005 checkbox had been checked by the earlier, weaker candidate. Reverting
that candidate restores the honest unchecked state; T005 is checked again only when this reviewed
candidate has its own alignment verdict, following the same convention as T004.

## Follow-up independent review of the branch candidate

A fresh non-author review of the branch at `b50d86d5` returned **tasks_appended**. It found the
T005 source and focused evidence plausible but required the delivery surface and records to match
the owner's request:

* push `itree/30` and open a pull request whose body contains `Closes #30`;
* state how #30's earlier T001–T004 obligations relate to this T005 candidate;
* obtain a fresh non-author alignment verdict for the repaired candidate before checking T005.

The branch is pushed and the PR opened as a draft so the follow-up review sees the required delivery
surface. T005 stays unchecked until the follow-up verdict, and the completion record will cite it.

## Axiom evidence

`logs/axioms-probe.lean` was elaborated with exactly

```
lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true .scratch/t005-probes/Axioms.lean
```

and exit status 0. Actual output: `axioms.txt`. There are **82 genuine reports**: **9 declarations
using no axioms** and **73 with axiom lists drawn only from** `propext`, `Classical.choice`, and
`Quot.sound` (including subsets). No report uses `sorryAx`, `Lean.ofReduceBool`,
`Lean.trustCompiler`, or any new project axiom. The probe covers the structural duplicate helpers,
new collision owners, finite-lattice hosts and formulas, all six classifiers, Day doubling and its
laws, λ-bracket algebra operations/category/finite generation, and every new realization witness.

## Review and delivery status

The first independent review at `40f24ecc` returned **tasks_appended**, not approval. Its finding
has been repaired at the acceptance boundary. The new candidate must receive a fresh non-author
verdict; the first verdict does not establish alignment. No whole-suite or issue-close conclusion is
recorded here.
