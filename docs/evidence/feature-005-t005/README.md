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
trim requires left-modularity of every element, Stone uses the greatest-disjoint-element definition
of pseudocomplement, and maximal chains are Mathlib `Flag`s. The λ-bracket host includes no
skew-symmetry or Jacobi hypothesis. Day doubling was compared again against Mühle's printed carrier
and Theorem 2.4 after independent review falsified the earlier lexicographic implementation; the
replacement is checked by the concrete pentagon oracle below.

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
report is `independent-review-day-doubling-tasks-appended.md`; its two-chain/full-interval diamond
check and the pentagon counterexample were checked directly against Mühle §2.2 before repair.

Repair commit `d7a03fed` uses the direct-product subtype with `lowerClosure S` as `P^{≤ S}`.
The interval upper bound proves closure of the product join. A meet is the finite join of all
lower bounds in the Day poset; nothing assumes that either ambient product operation is generally
closed. The acceptance enumerates exactly the five points of the three-chain doubled at `Icc 0 1`,
shows `(0,1)` and `(1,0)` are incomparable, and proves their join is `(1,1)` and meet `(0,0)`.
Before repair `logs/pentagon-before-repair.log` records the actual failure: the unchanged
incomparability proposition is false. The same assertion and complete pentagon oracle are green
after repair. The production repair was committed before the remaining evidence work, as a
checkpoint rather than a completion claim.

## Focused elaboration

All commands use the existing `just test-file` recipe with its 60-second per-file default, under the
worktree's standard `relaxedAutoImplicit=false` and `weak.linter.mathlibStandardSet=true` options.

| Selector | Raw log | Result / timing |
| --- | --- | --- |
| `just test-file LeanCategories/Catalogue/Registry/Semantic.lean` | `logs/semantic-day-repair.log` | exit 0, 5744 jobs, 5.200 s; timing records `semantic-build-timing.{log,tsv}` |
| `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` | `logs/classifier-identity-day-repair.log` | exit 0, 7432 jobs, 1.100 s, including the complete pentagon oracle; timing records `classifier-identity-build-timing.{log,tsv}` |

The current green logs at `d7a03fed` were full elaborations of the repaired sources, not cached
replays. Their recorded HEAD is the parent `1b8a87ce` because both source files were intentionally
uncommitted during the focused-feedback loop; the paths and contents were then committed unchanged
as `d7a03fed`. The earlier `semantic-green.log`, `classifier-identity-green.log`, and associated
historical timings at `6005e678`, `40f24ecc`, and `b1f17bd4` remain as pre-repair evidence only.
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

## Axiom evidence

`logs/axioms-probe.lean` was elaborated with the same project toolchain setup as `just test-file`
(`PATH` first extended with `scripts/lean-toolchain-bin.sh`), followed by

```
lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true .scratch/t005-probes/Axioms.lean
```

and exit status 0 under Lean `4.37.0-rc1`. The step is necessary here: a bare shell `lean` is the
unrelated `/opt/lean` 4.33.1 toolchain. Actual output: `axioms.txt`. There are **97 genuine
reports**: **14 declarations using no axioms** and **83 with axiom lists drawn only from**
`propext`, `Classical.choice`, and `Quot.sound` (including subsets). No report uses `sorryAx`,
`Lean.ofReduceBool`, `Lean.trustCompiler`, or any new project axiom. The probe covers the structural
duplicate helpers, new collision owners, finite-lattice hosts and formulas, all six classifiers,
Day doubling and all its operations/bounds/lattice instances, every pentagon oracle declaration,
λ-bracket algebra operations/category/finite generation, and every new realization witness.

## Review and delivery status

Both independent reviews returned **tasks_appended**, not approval. The first finding has been
repaired at the acceptance boundary and was independently verified by the second reviewer. The
second finding, the mathematically incorrect Day construction, is repaired at `d7a03fed` with the
red-to-green pentagon oracle recorded above. The resulting candidate must still receive a fresh
non-author aligned verdict; neither earlier verdict establishes alignment. No whole-suite or
issue-close conclusion is recorded here, and no completion checkbox is inferred.
