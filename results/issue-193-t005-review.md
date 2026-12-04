# Independent T005 contribution review — lean-categories #193

**Verdict: `tasks_appended`**

**Reviewer:** fresh non-author reviewer, Spec Kit native run `4b2bbb6d`, swarm `smx7b70am` member `m1`.
**Scope:** feature 001 T005 only; no T004 evidence was changed and T006 was not started.

## Revision and review boundary

- Stated starting revision: `e38c0f277b35e6adc798db289591c1e8064543f5`.
- `git rev-parse HEAD` in `.scratch/wt001-t005` returned `044a7428e64948f4cd052fd386974ba4ab42f0ff`.
- The longer endpoint written in the assignment, `044a74285b8819ed29834f8715bc767d7582c588`, is not a Git object. I therefore reviewed the actual confirmed current tip, whose short prefix is also `044a7428`, through `e38c0f2..044a7428e649`. The initial worktree was clean.
- The range contains seven commits, from the test-first checkpoint `a599b872` through evidence commit `044a7428`. I inspected the complete product diff, the test history, all added result/timing files, and directly affected unchanged declarations.
- I read public issue #193 through the GitHub API and the governing feature spec, plan, research D1, tasks, data model and registry contract, repository instructions and constitution, the shared contribution-alignment procedure, the test and Frontier skills, and the published T004 reuse record/decisions. I did not rerun its corpus search.

## Outstanding obligation

### T005-R1 — the required phase-end complete gate has no post-change result

- **Owner:** the feature 001 T005 implementing author.
- **Governing location:** `specs/001-catalogue-inputs-for-the-cas/plan.md:82` requires the full gate at the end of every phase. T005 is the final task of Phase 3 at `specs/001-catalogue-inputs-for-the-cas/tasks.md:96-114`. Constitution M3 and `justfile:76-92` define that gate as `just test`: build plus `lean-no-sorry`, vacuity, Mathlib-lint, unused-variable and axiom audits.
- **Actual evidence:** the successful retained command in `build-timings/2066aa991995-20261203T083924.747888466Z.log:1-6` is `just loop LeanCategories/Catalogue.lean LeanCategories/Catalogue/Registry/OperationBindingTests.lean`. Its focused builds succeed, ending at lines 4993-4997. `results/issue-193-t005-binding.log` is the focused binding elaboration, and `results/issue-193-t005-axioms.log` is a 75-declaration targeted `#print axioms` probe. No attributable result in the complete diff runs the complete `just test` sequence.
- **Why this blocks alignment:** the focused closure and targeted axiom proof establish their own cases but cannot establish the remaining full-gate obligations. The prohibition on this reviewer launching a whole-suite run does not waive the author's existing phase-end acceptance duty.
- **Smallest correction:** without changing product code, the T005 author must run the existing `just test` gate at the Phase 3 boundary under the repository process rules and retain its complete log and timing records at the existing evidence owner. Any failure must be corrected before delivery. Re-review the result and any affected correction. This reviewer did not run that unauthorized whole-suite check.

No product-semantic defect is included in this finding.

## Product and acceptance evidence checked

### Owners, complete refinements and names

- `MagmaOperations.lean:23-43` defines multiplication and addition directly from the bundled `MagmaCat` and `AddMagmaCat` structures and proves naturality with `map_mul`/`map_add`. Their rows at lines 49-55 are unrefined. The pinned source confirms `MagmaCat.str : Mul carrier` and `AddMagmaCat.str : Add carrier`.
- `MonoidOperations.lean:85-99`, `AdditiveOperations.lean:141-156`, and `ArithmeticRefinements.lean:117-218` give every affected row a direct unrefined owner. In particular, semiring and ring multiplication go directly to `op.magmas.mul` through monoid, semigroup and the associativity-classifier forget; neither targets `op.monoids.mul` nor `op.semirings.mul`. The validator also rejects a refined base at `Semantic.lean:2696-2700`.
- Semiring, ring and additive-group addition target `op.additive_magmas.add` through the full additive chain. `SemiringPorts.lean:40-49` uses actual `forget₂ SemiRingCat MonCat` and `forget₂ SemiRingCat AddCommMonCat`; `Ports.lean:82-89` uses actual additive forgetful functors. The ring comparison uses the genuine additive-group and additive-commutative-monoid routes.
- Natural power is owned at monoids, zero at additive monoids, inverse at groups and negation at additive groups. Their richer affected rows are restrictions with whole-family `Eq` proofs at `MonoidOperations.lean:65-79`, `AdditiveOperations.lean:61-95`, and `ArithmeticRefinements.lean:31-96`.
- `fun.additive_groups.to_groups` is non-structural at `Ports.lean:145-151`. The tests check the absence of structural routes from additive groups to all four multiplicative owners at `OperationBindingTests.lean:162-171`; inspection found no reverse additive/multiplicative conversion row.
- `cell.rings.additive_monoid.routes` is registered at `ArithmeticRefinements.lean:220-228`, with a natural isomorphism between the two actual ring-to-additive-monoid functors at lines 103-108. Required additive carrier comparisons are present as well.

### Validator and module fibre

- The repaired instantiation at `Registry/Semantic.lean:2725-2729` passes the base only `comparisonArgs.extract objectIndex args.size`, with the object replaced by its transported image. Thus leading source parameters, including the fixed scalar ring, are not passed to the base; trailing numeral arguments are retained. It also checks morphism-family types before forming the expected whole-family equality.
- `OperationBindingTests.lean:50-71` calls `validateOperation` on the real current `semanticState`, removing only the candidate itself to avoid the duplicate-name guard. Lines 82-197 exercise every specified refined candidate: 13 direct calls through `refines`, including ring/monoid/semiring arithmetic, additive groups, module zero and module scalar action. The original short-path regression block and independent `2 * 3 = 6` assertion remain at lines 24-47 and 199-204.
- Positive and negative evidence agree: `.tmp/t005-binding-red.log` fails because `op.magmas.mul` is absent, the final focused binding log exits successfully, and `.tmp/T005WrongFamily.lean` with `.tmp/t005-wrong-family-rejected.log` shows rejection of a wrong morphism family rather than acceptance by raw row strings.
- `ArithmeticRefinements.lean:91-101` defines scalar action once on the actual total module category using `X.fiber.smul`. The fixed-fibre operation is proved equal to that owner along `modulesFibreInclusionDeclaration`; lines 207-218 contain exactly the unrefined total owner and its one-step fibre restriction. The same file proves the fibre zero restriction at lines 81-87.

### Two-operation pullback, scope and proof integrity

- `Exceptional/Mathlib.lean:40-64` constructs the categorical pullback of the actual `MagmaCat` and `AddMagmaCat` forgetful functors. Its two projections have those respective targets. `projectionCarrierComparison` uses each object's pullback `x.iso` and each morphism's `f.w`, not a carrier assertion or identity fabricated outside the pullback.
- `Exceptional/CatalogueRegistration.lean:93-118` registers both projections as structural functors and the structural carrier cell. The former opaque two-operation ports were removed rather than retained as a compatibility route. The transported addition and distributivity definitions use the additive factor and pullback isomorphism.
- `ComputationDerivations.lean` preserves computational plans, not additional operation owners or structural refinements. The semiring functor row moved to the single `SemiringPorts` registration. I found no second hierarchy, duplicated unrestricted arithmetic owner, hidden partiality, weakened acceptance, or new process machinery. The validator addition and supporting declarations are tied directly to the required behavior.
- The changed Lean source diff has no `sorry`, `native_decide`, `admit`, new `axiom`, unsafe escape or changed test masking. No new/changed declaration uses a fallback or partial operation. The original regression assertions were retained.
- `results/issue-193-t005-axioms.log` has 75 declaration outcomes; every dependency is a subset of `propext`, `Classical.choice`, and `Quot.sound`, with no nonstandard line. Its source probe has the same 75 declarations, and the committed log is byte-identical to the retained focused output.
- `OperationBindingTests.lean` has the supplied SHA-256 `15f5671de25a85172e7df6a948dc8ba18cabec368d52476a40d0bad51b47af64`. The final focused binding timing is 2.43 s; the supplied closure log exits 0 through 6149 jobs. These checks remain valid for the evidence-only final commit but do not replace T005-R1.

## Review activity not performed

No product file was edited, no commit/push/issue/run/status change was made, and no new workflow or reviewer was launched. No Lean process, full-library build, cache update, corpus sweep or whole-suite test was run. The only file written by this review is this report.
