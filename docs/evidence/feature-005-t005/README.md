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
  `is_semidistributive`, `is_congruence_uniform`, and `day_doubling`](https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/posets/lattices.html):
  the concrete computation uses the direct-product order, not the lexicographic product order.
* Mühle, [*The core label order of a congruence-uniform lattice*, arXiv:1708.02104v5](https://arxiv.org/abs/1708.02104v5),
  §2.2 and Theorem 2.4: Day's carrier is `P^{≤ I} × {0}` disjoint from
  `((P \ P^{≤ I}) ∪ I) × {1}` in the direct-product order, and congruence-uniform lattices are
  exactly those obtained from a singleton by interval doubling.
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
| Day congruence-uniform construction | `DayDoubling S` is Mühle's exact lower-closure subset of `α × Bool` under the **direct-product order**. For an interval, the product join stays in that carrier; meet is the finite join of the Day poset's lower bounds, not the unproved ambient product meet. Bounds and finiteness are proved. `ConstructibleByIntervalDoubling` generates singleton, interval-doubling and order-isomorphic finite lattices. |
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
trim requires extremality and left-modularity along one longest chain, Stone uses the
greatest-disjoint-element definition of pseudocomplement, and maximal chains are Mathlib `Flag`s.
The selected trim chain has `Order.krullDim + 1` elements; arbitrary shorter maximal chains do not
qualify. The λ-bracket host includes no skew-symmetry or Jacobi hypothesis. Day doubling was
compared again against Mühle's printed carrier and Theorem 2.4 after independent review falsified
the earlier lexicographic implementation; the replacement has independent non-chain and genuine
pentagon oracles below.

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

### Second independent finding and the Day-doubling repair

A second independent DeepSeek reviewer returned **tasks_appended** at `1b8a87ce`: the former
lexicographic construction generated chains from a singleton and was not Day doubling. The full
report is `independent-review-day-doubling-tasks-appended.md`; its distinction between the
lexicographic and direct-product orders was checked directly against Mühle §2.2 before repair.

Repair commit `d7a03fed` uses the direct-product subtype with `lowerClosure S` as `P^{≤ S}`.
The interval upper bound proves closure of the product join. A meet is the finite join of all
lower bounds in the Day poset; nothing assumes that either ambient product operation is generally
closed. The acceptance enumerates exactly the five points of the three-chain doubled at `Icc 0 1`,
shows `(0,1)` and `(1,0)` are incomparable, and proves their join is `(1,1)` and meet `(0,0)`.
Before repair `logs/pentagon-before-repair.log` records the actual failure: the unchanged
incomparability proposition is false. The same assertion is green after repair. This red was
recorded against the uncommitted oracle at `1b8a87ce`; the green source committed at `d7a03fed` is
reproducible, but the original uncommitted red fixture is not recoverable from a commit checksum
alone. The production repair was committed before the remaining evidence work, as a checkpoint
rather than a completion claim.

### Third independent finding: trim, distinctness, and correction of the pentagon label

The third independent DeepSeek reviewer returned **tasks_appended** at `4053242e`; the full report
is `independent-review-trim-tasks-appended.md`. It confirmed F0 and F1 but identified that `IsTrim`
required left-modularity at every element, although Sage's `is_trim` computes a longest chain and
checks only its elements. The reviewer supplied the standard five-element nonmodular lattice `N5`
as a counterexample, and also noted that the earlier oracle did not assert distinctness of its
five points.

While implementing that correction, direct permutation checking revealed a further problem with
the earlier handoff and both earlier review reports: the three-chain doubled at `Icc 0 1` has five
points and a genuine non-chain, but its Hasse diagram is **not** Sage's `PentagonPoset`. The check
is retained in `logs/three-chain-is-not-pentagon.txt` (zero Hasse or order isomorphisms). Every
element of that particular doubled chain is left-modular, so `N5`'s witness cannot be transplanted
to it. The chain oracle was therefore renamed rather than retaining a false pentagon label.

Repair commit `7133a8f0`:

* defines `IsTrim` as `IsExtremal` together with a `Flag` of cardinality
  `Order.krullDim + 1` whose elements are all left-modular;
* retains the three-chain oracle as a true five-point non-chain test, with all ten pairwise
  distinctness relations, its incomparable middle points, and their correct join and meet;
* constructs the genuine pentagon by doubling the diamond `Fin 2 × Fin 2` at the atom `(0,1)`;
  this has Sage's covers `0 < 1`, `0 < 2 < 3`, `1 < 4`, and `3 < 4`;
* proves the actual pentagon's five distinct points, `2 ⊔ 1 = 4`, `3 ⊓ 1 = 0`, and Sage's exact
  failure of left-modularity at `1`: `(2 ⊔ 1) ⊓ 3 = 3` but `2 ⊔ (1 ⊓ 3) = 2`.

Thus both the incorrect all-elements trim condition and the false chain/pentagon label have been
removed mathematically, not relabelled or waived. Another fresh independent aligned verdict is
still required. The former flexible-tactic oracle proof was replaced by explicit finite cases
without adding suppression; the four unused-instance helpers were scoped with `omit`.

### Fourth independent finding: the retained chain is distributive

The fourth independent DeepSeek review independently established the functional obligations but
returned **tasks_appended** for one mathematical misstatement in a comment. The retained
three-chain oracle had been described as “nondistributive”; it is instead the down-set lattice of
`x < z, y < z` and is distributive. The full report is
`independent-review-chain-tasks-appended.md`, and `logs/day-distributivity-check.txt` verifies the
distributive law on all 125 triples while returning false on the genuine `N5` fixture. The docstring
now says **distributive**, retains the true non-chain assertion, and distinguishes it from the
pentagon. No definition, proof statement or mathematical classifier was changed by these
comment-only repairs. The previous all-five-left-modularity observation was therefore also telling:
this particular five-point lattice is not the non-left-modular pentagon.

A follow-up independent review caught an introduced error in the replacement wording: the down-set
lattice already has five elements, and “adjoined with a new bottom” would yield six. The report is
`independent-review-downset-tasks-appended.md`; `logs/down-set-check.txt` reproduces the five points
and the order isomorphism. The wording now gives only the exact identification, with
`∅ = (0,false)` and `{x,y,z} = (2,true)`, without claiming any adjoined element.

## Focused elaboration

All commands use the existing `just test-file` recipe with its 60-second per-file default, under the
worktree's standard `relaxedAutoImplicit=false` and `weak.linter.mathlibStandardSet=true` options.

| Selector | Raw log | Result / timing |
| --- | --- | --- |
| `just test-file LeanCategories/Catalogue/Registry/Semantic.lean` | `logs/semantic-trim-repair.log` | exit 0, 5744 jobs, 4.900 s; timing records `semantic-build-timing.{log,tsv}` |
| `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` | `logs/classifier-identity-final.log` | exit 0, 7432 jobs after the distributivity-comment correction, including the non-chain and genuine pentagon oracles; timing records `classifier-identity-build-timing.{log,tsv}` |

The current green logs at `7133a8f0` were elaborations of the repaired sources, not synthetic
success transcripts. Their recorded HEAD is the parent `4053242e` because the source files were
uncommitted during the focused-feedback loop; the paths and contents were then committed unchanged
as `7133a8f0`. The `d7a03fed` logs contain the immediately preceding Day-repair evidence. The
earlier `semantic-green.log`, `classifier-identity-green.log`, and associated historical timings at
`6005e678`, `40f24ecc`, and `b1f17bd4` remain as pre-repair evidence only.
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
calls for focused modules and no full gate; CI owns broader acceptance. The former new
`linter.flexible` warnings are absent from the current acceptance log, and the four scoped
`unusedSectionVars` warnings in the Day helpers are absent from the current Semantic log. No T005
linter suppression was introduced.

## Axiom evidence

`archives/docs/evidence/feature-005-t005/logs/axioms-probe.lean` was elaborated with the same project toolchain setup as `just test-file`
(`PATH` first extended with `scripts/lean-toolchain-bin.sh`), followed by

```
lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true .scratch/t005-probes/Axioms.lean
```

and exit status 0 under Lean `4.37.0-rc1`. The step is necessary here: a bare shell `lean` is the
unrelated `/opt/lean` 4.33.1 toolchain. Actual output: `axioms.txt`. There are **112 genuine
reports**: **14 declarations using no axioms** and **98 with axiom lists drawn only from**
`propext`, `Classical.choice`, and `Quot.sound` (including subsets). No report uses `sorryAx`,
`Lean.ofReduceBool`, `Lean.trustCompiler`, or any new project axiom. The probe covers the structural
reject helpers, new collision owners, finite-lattice hosts and formulas, all six classifiers,
Day doubling and all its operations/bounds/lattice instances, the non-chain oracle and its
distinctness, the genuine pentagon and its join/meet/non-left-modularity facts, λ-bracket algebra
operations/category/finite generation, and every new realization witness.

## Review and delivery status

Five independent reviews returned **tasks_appended**, not approval; none was reused as an aligned
verdict. Their substantive findings were repaired at the owning definitions and oracles. A fresh
targeted run exhausted without a report and established no verdict.

**A fresh DeepSeek reviewer then returned `aligned` at `415939798ab58e12643b93cfe73edfdc93d0b982`.**
Its complete report is preserved as `independent-review-aligned.md`; independent finite checks,
acceptance elaboration and the byte-identical axiom rerun are retained as `logs/aligned-*`. The
coordinating author verified the full report and independently obtained issue comment
`5126947443`, resolving the review's only source-access qualification. The issue's fourteen groups
and eighteen old spellings match the implemented fixtures, with old spellings becoming properties
at the selected mathematical hosts. The `smx92kzqy` review was accepted as the T005 independent
aligned verdict, not as completion of #30 or any later task.

The tasks checklist marks **only T005**, pointing at that exact mathematical candidate and this
report. No subsequent Lean declaration, proof, toolchain or dependency change was needed for the
checklist or evidence.

The separate native contribution audit (`smx93aveq`) also returned **aligned**, at delivery commit
`b649e96a9f2abd0476b31226357b73b6174c94e8`. It read the complete contribution and governing
sources, applied test-guidelines and all three Frontier skills, obtained the issue-corpus comment
independently, reproduced the focused acceptance and axiom probe, and checked the real-snapshot
positive control. Its full report is `contribution-audit-aligned.md`. Residuals R1–R6 are optional
follow-up observations, not unmet T005 obligations. `logs/snapshot-tests-after-aligned.log`
reproduced that positive control at `b649e96a`: **8042 jobs, exit 0**.

Issue #30 and all later tasks remain open. No whole-suite or issue-close conclusion is inferred.
The aligned mathematical verdict and separate contribution audit both cover the delivered Lean
contribution; the owner-sdd delivery gate records their evidence without adopting self-approval.
