# Independent non-author contribution-alignment review — lean-categories feature 005 T005

**Verdict: `tasks_appended`** — one blocker, F1 (congruence-uniform classifier is not
Day interval doubling). The first review's blocker (F0) is repaired and verified.

## Exact reviewed revision

* Reviewed candidate: `1b8a87ce6bf37298d9e1685272f6a09b73597089` ("Document the repaired T005
  candidate evidence"), parents `b1f17bd4f77de45651b73181c1edc14ead8740f9` then
  `40f24eccad5c65df42482c68e2721a799216c4bc`, `6005e6780ec9379bdfc19e55ba5faa94e110fe05`
  (merge of `157b190a2252d4c540debb67f2fced9ffc80f55a`), and `3df732c9f4ea1381dbe929d09d79bb994f36683f`
  on base `d3b693f862cf8d5df64ef088d0eb6355f680fd07`.
* The repair commits change only `LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`
  (161 changed lines, in `b1f17bd4`) and `docs/evidence/feature-005-t005/` (in both commits).
  `Semantic.lean` is byte-identical from `6005e678` to `1b8a87ce`.
* Read with `git show`/`git diff` from that commit; the host checkout (stale at `86bd5171`) was
  not used as the reviewed source.

## BLOCKER F1 — `DayDoubling` is the lexicographic doubling, not Day's doubling, so
## `congruenceUniform` denotes the finite chains, not the congruence-uniform lattices

Sites (candidate `1b8a87ce`):

* `LeanCategories/Catalogue/Registry/Semantic.lean:3484-3486` — `DayDoubling S` is
  `{x : Lex (α × Bool) // x.2 = true → x.1 ∈ S}`: all of `L × {0}` plus `S × {1}`, ordered by the
  **lexicographic** order on `α × Bool`. The doc comment says so explicitly (`:3482-3483`), and
  `sup`/`inf` (`:3494`, `:3513`) are the lex joins/meets.
* `Semantic.lean:3651-3660` — `ConstructibleByIntervalDoubling` starts at a singleton and iterates
  `interval_double : ... → ConstructibleByIntervalDoubling (DayDoubling (Set.Icc lower upper))`,
  closed under order isomorphism.
* `Semantic.lean:3663-3667` — `congruenceUniform` is the full subcategory on that predicate.

Actual behaviour. For a chain `α`, `Lex (α × Bool)` is a total order, so `DayDoubling (Icc l u)` of a
chain is again a chain; by induction from the singleton every lattice satisfying
`ConstructibleByIntervalDoubling` is a chain. Hence the total of `congruenceUniform` is the class of
finite chains, not the congruence-uniform lattices.

Expected behaviour. Day's doubling, the construction for which
"A finite lattice is congruence uniform if and only if it can be obtained from the singleton lattice
by a sequence of doublings by intervals" (Mühle, *The core label order of a congruence-uniform
lattice*, arXiv:1708.02104, §2.2 and Thm. 2.4; Sage `FiniteLatticePoset.day_doubling`), is the
**direct-product** order on `P × 2` restricted to
`(P^{≤I} × {0}) ⊎ (((P ∖ P^{≤I}) ∪ I) × {1})`, where `P^{≤I} = {x | x ≤ y for some y ∈ I}`. For
`x < y` with `x,y ∈ I`, `(x,1)` and `(y,0)` are **incomparable**; the lexicographic order puts
`(x,1) < (y,0)`. Sage's implementation (`lattices.py`, `day_doubling`) keeps the `(e,0)→(e',0)`
cover and adds `(e,1)→(e',1)` when both are in `S`; only a cover leaving `S` is rerouted through
`(e,1)`. The evidence README's claim that "the Day order has the same relation as Sage after cover
closure" (`docs/evidence/feature-005-t005/README.md:70-71`, and `:30-31`) is false for comparable
elements of `S`.

Reproduction (`repro_day_doubling.py` in this directory, output in `repro_day_doubling.out`): for
the 3-chain `0<1<2` doubled at `[0,1]`, the Lean lex construction is the 5-chain
`(0,0)<(0,1)<(1,0)<(1,1)<(2,0)`; Day/Mühle/Sage is the pentagon
`(0,0)<{(0,1),(1,0)}<(1,1)<(2,1)`. The pentagon is congruence uniform (Sage:
`posets.PentagonPoset().is_congruence_uniform() == True`), so the implemented classifier's total is
wrong. The defect is introduced by `3df732c9` (the base has no `DayDoubling`), and the green build
does not catch it because the acceptance only registers the classifier; no example oracle asserts
its mathematical content.

Concrete closure. Implement the standard doubling (Mühle §2.2 / Sage `day_doubling`): product order
on `(P^{≤I} × {0}) ∪ ((P∖P^{≤I}) ∪ I × {1})` (or an order-isomorphic encoding), prove
`Lattice`, `BoundedOrder`, `Fintype` again, and use it in `ConstructibleByIntervalDoubling`; correct
the README claims (`:30-31`, `:52`, `:70-71`). Add an example oracle at the owner: the 3-chain
doubled at `[0,1]` is the pentagon (and, e.g., the diamond is not semidistributive), so the
classifier is tested against a mathematical fact rather than only registered.

## F0 (prior blocker) — repaired and verified

The first review (`docs/evidence/feature-005-t005/independent-review-tasks-appended.md`) found that
all fourteen authored duplicate entries reused the canonical `ClassifierRealization`, so
`validateClassifierDeclarationRealization` rejected them at `Semantic.lean:1614-1615` before the
structural check at `:3231-3232`. In `b1f17bd4`:

* Fourteen fresh realizations exist, one per fresh duplicate ID
  (`ClassifierIdentityTests.lean:219-321`), each with the canonical host and declaration, its own
  fresh identifier, and `totalRealization := {}` (definitionally the empty/registered total).
  Checked against the actual registered hosts:
  Magmas (`magmasRealization`), CommutativeRings (`commutativeRingsRealization = {familyFibre := none}`),
  Sets (`setsRealization`), modules (`modulesRealization R`), SchemesOverRing
  (`schemesOverRingRealization S`), the λ-bracket family (`lambdaBracketHostRealization R`), and the
  unital-magma total (`unitalRealization.totalRealization = {}`) for the inverse. All are defeq to
  the registered realizations used by `validateRegisteredCategoryEndpointRealization` /
  `validateClassifierTotalEndpointRealization`.
* `requireRejectedDuplicate` (`:323`) now asserts `state.hasClassifierAndHost entry` (`:327-328`),
  requires the fresh ID to be unregistered (`:325-326`), and accepts a refusal only when the message
  is exactly `duplicate normalized registry classifier/host identity: <fresh id>` (`:335-341`);
  any other exception fails the acceptance. The only production site with that exact message is
  `Semantic.lean:3232`; `validatePersistedSemanticState` uses the colon-free form (`:643-644`).
* The closure order is: `ensureClassifierDeclaration` → `ensureClassifierRealization` →
  `validateClassifierDeclarationRealization` → `hasEntryId` → `hasClassifierAndHost`; with the fresh
  realizations all earlier checks pass, so the rejection is the structural check, not realization-ID
  validation.
* The replay check remains: `ClassifierIdentityTests.lean:407-417` pushes a fresh-ID copy of the
  additive row into the state and requires `validatePersistedSemanticState` to return an error. Its
  first three checks (`duplicateEntryId`, `duplicateCategoryExpression`, `duplicateOpaquePortId`)
  cannot fail for that state, so the error is the classifier/host check.

## Other T005/FR-006 obligations — verified aligned

* Fourteen groups / eighteen aliases match issue #30 comment 5126947443 group for group
  (`ClassifierIdentityTests.lean:373-396`): additive, associative, commutative, domain, finite,
  lambda-bracket fine gen, magma fine gen, finite rank, graded, infinite, inverse, relative dimension
  one, unital, with basis. Each old spelling is registered as a `PropertyEntry` with the canonical
  classifier and host (`:353-363`); the test checks it is attached and that no classifier row is
  created (`:359-363`). Static scan of all 38 `normalized_registry .classifier` blocks in the tree:
  no repeated `(declaration, host)` pair, so canonical rows occur once. No second `ClassifierEntry`
  alias exists (the old spellings appear only in the fixture list; `clf.commutative` matches only as
  a substring of `clf.magmas.commutative` in `Properties.lean`).
* Five of six lattice classifiers are operation-defined and match Sage: `trim` = extremal + every
  element left modular; `extremal` = longest chain (cover count = `Order.krullDim`) = number of
  `SupIrred` = number of `InfIrred` (Mathlib excludes bottom/top, as Sage does); `stone` =
  distributive pseudocomplement with `a* ⊔ a** = ⊤`; `semidistributive` = the two standard
  identities; `chainGraded` = all maximal chains (Mathlib `Flag`s) have equal cardinality.
  (`congruenceUniform` is F1.)
* `ensureClassifierDeclaration` checks `Classifier` at arity 3 (`Semantic.lean:1598-1601`), which is
  correct for `structure Classifier {B} [AmbientModel B] (C : B)`; the merge keeps this over
  upstream's weaker `isAppOf` and preserves all other upstream changes (`git diff 157b190a 6005e678`
  deletes only the old guard line and the `| .classifier e =>` line).
* Missing owners: infinite sets (`InfiniteSetCat`, `Infinite`), finitely generated magmas
  (`FreeMagma.lift`-surjectivity from a `Finset`), domains (`DomainCat` = `IsDomain` full
  subcategory of `CommRingCat`, on CommutativeRings as the lowest current host), `Module.Free` (the
  existing `clf.modules_free` uses `LeanCategories.Modules.Mathlib.free`, whose total is
  `Module.Free R M`), relative dimension one (`LocallyOfFiniteType f` + every irreducible component
  of every nonempty scheme-theoretic fibre has `topologicalKrullDim = 1`; empty fibres allowed;
  Stacks 02NJ), λ-bracket algebras (translation + finitely supported bilinear `n`-products with the
  four sesquilinearity equations; no skew-symmetry/Jacobi) and their finite generation under all
  operations.
* Evidence: `semantic-green.log` at `6005e678` (5744 jobs, 5.500 s, exit 0);
  `classifier-identity-build-timing.log` at `40f24ecc` (7432 jobs, 897 ms, exit 0 — the full build of
  the repaired acceptance source with HEAD still `40f24ecc`); `classifier-identity-green.log` at
  `b1f17bd4` (7432 jobs, 0 timed jobs, exit 0 — the cached replay of that identical content), with
  matching warnings and job totals. `axioms.txt` has exactly the 82 reports of
  `logs/axioms-probe.lean` (names match in order; the one namespace-shortened probe name resolves to
  the same constant): 9 axiom-free, 73 with only `propext`, `Classical.choice`, `Quot.sound`; no
  `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler` or project axiom. The 14 new duplicate
  realizations are in the probe and in the 82 reports (all standard axioms).
* No `sorry`/`admit`/`axiom`/stub in the new code; the repair strengthens the old any-exception
  catch; T005 remains `- [ ]`; the evidence README explicitly withholds an independent verdict; no
  source outside the 18 attributable files changed by the merge; `All.lean` imports the acceptance
  module and `Catalogue.lean` is unchanged.

## Non-blocking observations

1. The replay test accepts any `.error` rather than asserting `.ok ()` on the unmodified state
   first; the check's position makes the classifier/host error the only reachable one, but the
   positive control would make that explicit.
2. `requireRejectedDuplicate` has no distinct-host control; the host half of
   `sameClassifierAndHost` is verified by reading `Semantic.lean:294-295`, not by the test.
3. The six lattice predicates have no example oracle (a pentagon/trim/diamond fact); F1 is exactly
   the kind of error such an oracle would catch. The eight line of the test guidelines' "no string
   matching" rule is in tension with the exact-message assertion, but the meta-level registry has no
   exception type, and the task explicitly requires the exact message; the assertion is justified.

## Limits

* No build or test was re-run: this VM has Lean 4.33.1 / `/opt/mathlib`, while the candidate pins
  `leanprover/lean4:v4.37.0-rc1` / Mathlib `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`, and the
  checkout has no `.lake` build of the candidate. Log/source cross-checks are static plus the
  independent Python reproduction of the two doubling orders.
* No full suite or whole-`All` elaboration was run (not required by the task).
* Read-only: no source, task, issue or workflow state was changed. The candidate tree was inspected
  only through `git show`/`git diff`; the temporary extraction was deleted.

