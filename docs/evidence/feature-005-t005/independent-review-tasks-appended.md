# Independent non-author review — lean-categories feature 005 T005 (FR-006)

**Verdict: `tasks_appended`** (one blocking finding).

## Exact revision

* Reviewed candidate: `40f24eccad5c65df42482c68e2721a799216c4bc` ("Record T005 evidence at the merged candidate").
* Implementation: `3df732c9f4ea1381dbe929d09d79bb994f36683f` (`3df732c9`) on base
  `d3b693f862cf8d5df64ef088d0eb6355f680fd07` (`d3b693f8`).
* Merge: `6005e6780ec9379bdfc19e55ba5faa94e110fe05` (`6005e678`), parents
  `3df732c9` and `157b190a2252d4c540debb67f2fced9ffc80f55a` (live `omm/main`).
* Evidence commit `40f24ecc` changes only `docs/evidence/feature-005-t005/` (7 files).
* Toolchain / Mathlib at the candidate: `leanprover/lean4:v4.37.0-rc1`,
  `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` (matches both retained logs).

## Scope inspected

Read from the revision with `git show`/`git diff` (the host checkout is stale; not used):

* the full 18-file attributable diff `d3b693f8..3df732c9`; the merge `6005e678` against
  `157b190a` and against `3df732c9`; the evidence diff `6005e678..40f24ecc`;
* `LeanCategories/Catalogue/Registry/Semantic.lean` (new classifier-identity helpers, the
  authored and replay checks, `Classifier 3` guard, and the whole `ClassifierIdentity` block);
  `LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`; `LeanCategories/All.lean`;
  `ClassifierEntry`/`PropertyEntry`/`ClassifierRealization`/`Classifier` definitions;
  `Modules.Mathlib.free`; the 12 modules that register classifier rows;
* spec `specs/005-catalogue-foundation-and-release/tasks.md` T005 and the issue #30 acceptance
  comment `5126947443` (fetched from the GitHub API);
* `docs/evidence/feature-005-t005/README.md`, `axioms.txt`, `logs/axioms-probe.lean`, both
  focused green logs and timing files, the provisional red log and the lc09 search logs;
* external definitions: Sage `FiniteLatticePoset.is_trim/is_extremal/is_stone/
  is_semidistributive/is_congruence_uniform/is_left_modular_element/day_doubling`, Sage
  `is_graded`, Stacks Definition 29.30.1 (02NJ).

## BLOCKER F1 — the authored-boundary duplicate test is vacuous

`ClassifierIdentityTests.lean:222-232` (`requireRejectedDuplicate`) is the only assertion of the
authored/public-path rejection, and it is fed from `runHistoricalCollision` at
`ClassifierIdentityTests.lean:254-255`:

```
requireRejectedDuplicate
  { canonical with id := ⟨"clf.regression." ++ canonicalId ++ ".as_classifier"⟩ }
```

That record update keeps the canonical `realization`, whose `ClassifierRealization` type fixes its
identifier argument to the canonical ID (e.g. `domainFixtureRealization :
ClassifierRealization domainHost ⟨"clf.rings.domain"⟩ ...`, `ClassifierIdentityTests.lean:82-86`).
`addSemanticEntryChecked` reaches `persistSemanticEntry`, whose **first** statement is
`validateSemanticEntryDeclaration entry` (`Semantic.lean:3204`); the `.classifier` branch
(`Semantic.lean:3127-3130`) calls `validateClassifierDeclarationRealization`, which rejects the
fresh ID against the realization's identifier at `Semantic.lean:1614-1615`
("classifier realization ... has the wrong identifier").

So all fourteen duplicate registrations are refused by the ordinary realization/ID consistency
check **before** the new structural check `state.hasClassifierAndHost e`
(`Semantic.lean:3230-3232`) is ever reached. Delete the new authored check and
`requireRejectedDuplicate` still passes. The acceptance item "one actual semantic classifier/host
rejected at the authored boundary" / "fresh duplicate refused through the actual public
registration path" is therefore not established by this contribution's evidence. The evidence
README's claim at `docs/evidence/feature-005-t005/README.md:56-58` that rejection "cannot be
supplied by the ordinary ... check instead of the new structural check" is true only of the
stable-ID check (`hasEntryId`, `Semantic.lean:3208`), not of the realization-identifier check.

**Closure.** Give each duplicate fixture a `ClassifierRealization` whose `identifier` is the fresh
ID (its `totalRealization := {}` is definitionally the registered `{}` total, so
`validateClassifierTotalEndpointRealization` passes; the entry is pushed into
`stateWithClassifier` there), so every declaration check succeeds and the only remaining rejection
is `hasClassifierAndHost`. A positive assertion of the compiled predicate
(`state.hasClassifierAndHost entry = true`) plus a distinct-host control would make the claim
unambiguous.

The **replay** boundary, by contrast, is genuinely tested: `validatePersistedSemanticState`
(`Semantic.lean:633`) checks `duplicateClassifierAndHost` at `Semantic.lean:640-641` before any
per-row check, and `ClassifierIdentityTests.lean:288-297` exercises it on a state whose only
invalidity is the duplicate. Removing that check makes this test fail.

## Verified aligned (no finding)

* **Merge preservation.** `git diff 157b190a 6005e678` contains exactly the feature's added lines
  (531 in `Semantic.lean`, 300 in `ClassifierIdentityTests.lean`, 1 in `All.lean`); the only
  differing deleted line is the upstream guard `result.isAppOf ``Classifier` (upstream's repair)
  versus the base `isAppOfArity ... 1`; the merge keeps T005's `isAppOfArity ``Classifier 3`
  (`Semantic.lean:1598-1601`). Upstream's 50 comment deletions are preserved. The evidence commit
  touches no source.
* **Real Classifier arity.** `structure Classifier {B} [AmbientModel B] (C : B)` has exactly
  B/instance/C, so arity 3 is correct and strictly stronger than upstream's `isAppOf`. The 23
  rebuilt modules in `classifier-identity-build-timing.log` include every classifier-registering
  module in the target's closure (`Algebra`, `Foundation`, `Exceptional`, `Modules`, `Schemes`),
  so the guard passes on all pre-existing rows. The 7 classifier-registering modules outside the
  closure were read; each declaration returns an arity-3 `Classifier`.
* **Fourteen collisions.** The fixture list `ClassifierIdentityTests.lean:260-276` matches issue
  comment `5126947443` group for group and alias for alias (14 groups, 18 aliases). Nine canonical
  rows pre-exist (`clf.magmas.*`, `clf.sets.finite/graded`, `clf.modules_free/finiterank`);
  `clf.magmas.inverse` is hosted on the unital-magma total selected by T004; `withbasis` uses
  `LeanCategories.Modules.Mathlib.free`, whose predicate is the actual `Module.Free R M`
  (`LeanCategories/Modules/Mathlib.lean:77,230`). The five new canonical rows are registered once.
  Aliases are `PropertyEntry` rows with the canonical classifier and host
  (`ClassifierIdentityTests.lean:243-253`), validated by `validateProperty`; no alias creates a
  classifier row.
* **Six lattice classifiers** (`Semantic.lean:3430-3565`) match Sage: extremal = longest-chain
  cover count = `Order.krullDim` and `Nat.card` of `SupIrred`/`InfIrred`; trim = extremal + every
  element left modular with `(y ⊔ x) ⊓ z = y ⊔ (x ⊓ z)` for `y ≤ z`; Stone = distributive
  pseudocomplement with `a* ⊔ a** = ⊤`; semidistributive = the two standard identities;
  congruence uniform = constructible by interval doublings (Sage: "equivalent to being
  constructible by doubling intervals"); chain graded = all Mathlib `Flag`s (maximal chains) have
  equal cardinality. Each is an operation-defined full subcategory with a validated realization.
* **Day doubling** is the genuine construction: `DayDoubling S = {x : Lex (α × Bool) // (x.2 = true
  → x.1 ∈ S)}` — one copy of L plus the S-restricted second branch under the lexicographic order
  (Sage: `(x,0),(x,1) ≤ (y,0),(y,1)` for `x ≤ y`, `(x,0) ≤ (x,1)`), with explicit sup/inf and
  proofs for that order, `BoundedOrder`, `Fintype`, `bundle : FinBddLat`, and
  `ConstructibleByIntervalDoubling` from singleton by interval doubling and order isomorphism.
  `FinBddLat` mirrors Mathlib's `FinBddDistLat` without distributivity, and its `Hom` is
  `BoundedLatticeHom`.
* **Missing owners.** Infinite sets (`InfiniteSetCat`, `infinite`, actual `Infinite`), finitely
  generated magmas (`FreeMagma.lift`-surjectivity from a `Finset`, full subcategory), domains
  (`DomainCat` = `IsDomain` full subcategory of `CommRingCat`), relative dimension one
  (`LocallyOfFiniteType f ∧ every irreducible component of every nonempty scheme-theoretic fibre
  has topological Krull dimension 1`; empty fibres allowed; no smoothness; exactly Stacks 02NJ),
  λ-bracket algebras (translation + finitely supported bilinear `n`-products + the four
  sesquilinearity equations `(Ta)_0 = 0`, `(Ta)_{n+1} = -a_n`, `(a_0 Tb) = T(a_0 b)`,
  `(a_{n+1}Tb) = T(a_{n+1}b) + a_n b`; no skew-symmetry or Jacobi) and their finite generation by
  all operations.
* **No placeholders / weakened regression / self-approval.** No `sorry`, `admit`, `axiom`,
  `native_decide` or stub in the new code; no existing test or source row was removed or weakened;
  T005 is still `- [ ]` in `specs/005-catalogue-foundation-and-release/tasks.md`; the evidence
  README explicitly disclaims an independent verdict; no T005 verdict was posted to #30 (last
  comment predates the candidate).
* **Logs and axioms.** Both green logs carry `revision: 6005e6780ec9379bdfc19e55ba5faa94e110fe05`
  and `input: +LeanCategories.Catalogue.Registry.Semantic` /
  `+...ClassifierIdentityTests`, exit 0, 5744 / 7432 jobs, 5.500 s / 0.865 s, matching the README
  and the timing TSVs; the logged long-line/`native_decide`/`privateInPublic` warning line numbers
  and the 23 rebuilt-module list match the source and TSV exactly. `axioms.txt` has exactly the 68
  reports of `logs/axioms-probe.lean` (same names, same order): 9 axiom-free, 59 using only
  `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`, `Lean.ofReduceBool`,
  `Lean.trustCompiler` or project axiom. The probe's declarations are byte-identical before and
  after the merge, so the pre-merge report remains valid.

## Non-blocking observations

1. `ClassifierIdentityTests.lean:288-297` accepts any `.error` from
   `validatePersistedSemanticState`; asserting `.ok ()` on the unmodified state first would make
   the replay test robust against an unrelated validator regression.
2. The new category/classifier rows are registered only in `ClassifierIdentityTests`, which
   `All.lean` imports but `LeanCategories/Catalogue.lean` (the downstream consumer surface) does
   not. This matches the spec's placement of the acceptance harness, but the owners are therefore
   absent from the `Catalogue`-root registry a consumer resolves.
3. The six lattice predicates and `DayDoubling` have no example oracle (e.g. pentagon trim,
   diamond not semidistributive, a doubling of a small chain); their fidelity rests on the source
   comparison above and on the `Lattice`/`BoundedOrder` proofs.

## Limits

* No build or test was re-run: this VM has Lean 4.33.1/Mathlib at `/opt`, while the candidate pins
  `v4.37.0-rc1`/`7b706cc...`, and the repo checkout has no `.lake/packages` or `.lake/build`.
  Log/source cross-checks are static (line-number, job-count, module-list and timing consistency).
* No full suite or whole-`All` elaboration was run (not required by the task); the evidence itself
  records that CI owns broader acceptance.
* The issue #30 comment was read through the public API; no other issue text or linked
  `lean-cas-dsl#23` content was consulted.
* Review is read-only: no source, task, issue or workflow state was changed.
