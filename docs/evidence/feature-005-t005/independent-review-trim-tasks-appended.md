# Independent non-author contribution-alignment review — lean-categories feature 005 T005

**Verdict: `tasks_appended`.**

* **B1 (blocker, mathematics)** — the new `trim` classifier is not the class of trim lattices. It
  requires *every* element to be left modular, which is strictly stronger than trim; the pentagon
  (Sage `PentagonPoset`, the standard trim lattice) is excluded. Minimal counterexample below.
* **E1 (evidence)** — the pentagon oracle proves only that the carrier is *contained in* five named
  points; it never proves the five are distinct, so it does not establish "the five-point carrier".
* **E2 (documentation)** — two source claims in the evidence README are false (the `trim` source
  comparison and the "no new warnings" claim).

**Both prior defects are genuinely repaired**, independently of the earlier verdicts: the masked
duplicate assertions (F0) and the lexicographic `DayDoubling` (F1). The Day construction now matches
Mühle arXiv:1708.02104v5 §2.2 and Theorem 2.4 exactly, and the repair is a real repair, not a
green-build artefact.

## Reviewed revision and method

* Reviewed candidate: `4053242e4a7f6224d500cd5f53f375f6d96f0794` ("Record the corrected T005 Day
  evidence"). `git cat-file -p` shows one parent, `d7a03fed06adb64d9f665c6fa2363baad893739a`
  ("Correct Day interval doubling in T005"), whose parent is
  `1b8a87ce6bf37298d9e1685272f6a09b73597089`. `git diff --stat d7a03fed 4053242e` touches only
  `docs/evidence/feature-005-t005/`, so the reviewed source is exactly `d7a03fed`.
* Read with `git show` / `git archive` at that commit. The checkout in the project root
  (`86bd5171`) is **not** an ancestor of the candidate and was not used as reviewed source. The
  candidate is the tip of `omm/main`.
* Focused build, using the existing process and the project v4.37 toolchain, in the existing
  worktree `.scratch/wt005-t005` (`HEAD = 4053242e`, `leanprover/lean4:v4.37.0-rc1`, Mathlib
  `7b706cc6`): `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`
  → exit 0, 7432 jobs, cache replay of the identical source (0 timed module jobs). The replay runs
  every `run_meta` assertion in the module.
* Independent checks written for this review (in this directory, not the worktree):
  `probe/P1.lean`, `probe/P2.lean` (Lean, importing the built candidate module; both elaborate with
  exit 0 under the same toolchain) and `py/trim_counterexample.py` / `.out`. The source of Mühle's
  paper was fetched from
  `https://arxiv.org/src/1708.02104v5` (file `core_label_order.tex`); Sage's `lattices.py` from
  `raw.githubusercontent.com/sagemath/sage/develop/src/sage/combinat/posets/lattices.py`.

## B1 (blocker) — `IsTrim` is "extremal and left-modular", which is not "trim"

Sites (candidate):

* `LeanCategories/Catalogue/Registry/Semantic.lean:3425-3427` —
  `IsTrim α := IsExtremal α ∧ ∀ x : α, IsLeftModular x`, with `IsLeftModular` at `:3415-3416`
  (Sage's element formula `y ≤ z → (y ⊔ x) ⊓ z = y ⊔ (x ⊓ z)`).
* `Semantic.lean:3457-3460` — the `trim` classifier's total is the full subcategory on `IsTrim`.
* The evidence grounds this on Sage (`docs/evidence/feature-005-t005/README.md:28`, and `:72`:
  "trim requires left-modularity of every element").

The source does not say that. Sage's `FiniteLatticePoset.is_trim` (`lattices.py:1560`) tests
left-modularity **only along one longest chain**:

```python
h, chain = self.height(certificate=True)
if not (ji == mi == h - 1):
    return False
if all(self.is_left_modular_element(e) for e in chain):
    return True
```

`is_left_modular` (all elements, `lattices.py:1626`) is a different and strictly stronger property,
and Sage documents the separation itself: `is_trim`'s example says
`posets.PentagonPoset().is_trim()` is `True`, while `is_left_modular`'s non-example is exactly that
pentagon (`LatticePoset(([1,2,3,4,5], [[1,2],[1,3],[3,4],[4,5],[2,5]]))`, `is_left_modular()` →
`False`).

**Minimal counterexample.** The pentagon `N5 = {0,1,2,3,4}` with covers
`0<1, 0<2, 2<3, 1<4, 3<4` (so `0<1<4` and `0<2<3<4`):

* extremal: join-irreducibles `{1,2,3}`, meet-irreducibles `{1,2,3}`, longest chain `0<2<3<4` has
  height 4 and `4-1 = 3`; `3 = 3 = 3`;
* the longest chain `0<2<3<4` consists of left-modular elements, so `N5` is trim;
* element `1` is **not** left-modular: with `y = 2`, `z = 3`,
  `(2 ⊔ 1) ⊓ 3 = 4 ⊓ 3 = 3`, but `2 ⊔ (1 ⊓ 3) = 2 ⊔ 0 = 2`.

Hence `IsTrim N5` is false and the `trim` classifier's total omits a trim lattice. The computation
is `py/trim_counterexample.py` (output in `py/trim_counterexample.out`); an exhaustive search over
labelled posets on ≤ 6 elements (`py/latt_search.py`) shows no separating lattice on ≤ 4 elements
and 24 labelled separating cases on 5 elements (the pentagon and its relabellings), so the
pentagon is minimal.

Suggested repair: define trim from its actual operations, e.g.
`IsTrim α := IsExtremal α ∧ ∃ c : Flag α, ∀ x ∈ c, IsLeftModular x` (a maximal chain of
left-modular elements; `Flag` is already the maximal-chain type used by `IsChainGraded`), then
re-check the `trim` realization and add a pentagon/diamond oracle for the six predicates.

## F0 (prior defect: masked duplicate assertions) — genuinely repaired

At `40f24ecc` the replay helper `runHistoricalCollision` built each duplicate as
`{ canonical with id := ⟨fresh⟩ }`, i.e. it reused the canonical realization *name*, and
`requireRejectedDuplicate` accepted **any** exception (`catch _ => pure true`). The row was
therefore refused by the realization-identifier check at `Semantic.lean:1615-1616` before the
structural check at `:3232-3233`; the assertion did not test FR-006. Confirmed from
`git show 40f24ecc:LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`.

At the candidate:

* Fourteen fresh realization witnesses, one per fresh duplicate ID
  (`ClassifierIdentityTests.lean:219-321`), each with its own identifier and the canonical
  declaration/host.
* `requireRejectedDuplicate` (`:323-341`) now (a) refuses a fresh ID that is already registered,
  (b) **requires** `state.hasClassifierAndHost entry` before trying, (c) accepts a refusal only when
  the message is exactly `"duplicate normalized registry classifier/host identity: <fresh id>"`,
  and (d) fails on any other exception. The colon form is thrown only at `Semantic.lean:3233`; the
  persisted-state form at `:642` has no colon, so the message pins the structural site.
* The ordering is: `validateSemanticEntryDeclaration` (`:3098`, which calls
  `ensureClassifierDeclaration`, `ensureClassifierRealization` and
  `validateClassifierDeclarationRealization` at `:3128-3131`) runs *before* `hasEntryId` (`:3209`)
  and `hasClassifierAndHost` (`:3232`). With the fresh realizations all earlier checks pass, so the
  refusal is the structural check. The 14 aliases are `PropertyEntry` rows that create no second
  classifier (`:343-363`).
* The replay check (`ClassifierIdentityTests.lean:404-417`) pushes a fresh-ID copy of the canonical
  additive row and requires `validatePersistedSemanticState` to error. For that state the checks at
  `Semantic.lean:635-640` cannot fail (no duplicate ID, category expression or opaque port), so the
  error is the classifier/host check at `:641-642`. It is a weaker assertion (any error), but not a
  mask.

The focused build executes all fourteen registrations and the replay check, so the repair is
verified at run time, not only by reading.

Residual note (not a mask, pre-existing design): `validateClassifierDeclarationRealization` pushes
the entry into the state before calling `validateClassifierTotalEndpointRealization`
(`Semantic.lean:1636-1641`), and that function looks the classifier up in the pushed state
(`:940-961`), so for a new entry it compares the entry's realization with itself. The fixtures'
`totalRealization := {}` is therefore not validated against the registered total; the structural
duplicate refusal is still reached and asserted.

## F1 (prior defect: lexicographic `DayDoubling`) — genuinely repaired

Mühle, arXiv:1708.02104v5, §2.2 (`core_label_order.tex:254-266`): for a finite poset `P` and
`I ⊆ P`, put `P_{≤I} = {x | x ≤ y for some y ∈ I}` and let `2` be `{0 < 1}`; the doubling `P[I]` is
the subposet of the direct product `P × 2` on
`(P_{≤I} × {0}) ⊎ (((P \ P_{≤I}) ∪ I) × {1})`. Theorem 2.4 (`thm:congruence_uniform_doubling`):
a finite lattice is congruence uniform iff it is obtained from the singleton by a sequence of
doublings by intervals.

The candidate matches this exactly:

* `Semantic.lean:3489-3492`: `DayDoubling S = {x : α × Bool // cond x.2 (x.1 ∉ lowerClosure S ∨
  x.1 ∈ S) (x.1 ∈ lowerClosure S)}`, i.e. the first copy is `P_{≤I} × {0}`, the second is
  `((P \ P_{≤I}) ∪ I) × {1}`, with `false < true` and `lowerClosure S = P_{≤S}`; the order is the
  inherited product order on `α × Bool`, not `Lex` (the import of `Mathlib.Order.Prod.Lex.Basic`
  is no longer used for it).
* Joins: `DayDoubling.sup` (`:3570-3591`) sends `((a,s),(b,t))` to `(a ⊔ b, s || t)` and proves the
  result is in the carrier in all four tag cases (`below_sup_Icc :3539-3546` when both tags are
  false, using `lower ≤ upper`; `sup_mem_Icc_of_left/right :3554-3566` otherwise). That is the true
  product join restricted to the carrier: any carrier upper bound dominates `(a ⊔ b, s || t)` in the
  product.
* Meets: `DayDoubling.inf` (`:3610-3615`) is the join of the finite set of lower bounds in the Day
  order, and the `Lattice` instance (`:3618-3647`) proves `le_inf`, `inf_le_left`, `inf_le_right`
  from that definition. This is the correct greatest lower bound whenever the sup is a genuine sup
  and the set of lower bounds is non-empty (it contains `bot`). It is needed: e.g. doubling the
  diamond `Fin 2 × Fin 2` at the atom `(0,1)` has `(0,1)` and `(1,0)` in the carrier, their product
  meet `((0,0), true)` is not in it (`(0,0) ∈ P_{≤I}` but `(0,0) ∉ I`), and the true meet is
  `((0,0), false)`. `probe/P2.lean` checks exactly this case against the candidate module: it
  proves the five-point carrier of the doubled diamond, that `((0,0), true)` is outside the carrier
  (`D5_product_meet_not_mem`), that the true meet of `((0,1),true)` and `((1,0),true)` is
  `((0,0),false)` (`D5_meet`), and that their join is `((1,1),true)` (`D5_join`).
* Bounds (`:3499-3536`): `bot` is `(⊥, false)` when `⊥ ∈ P_{≤I}` and `(⊥, true)` otherwise; `top` is
  `(⊤, true)`, which is always in the carrier (proved through `top_unique`). The empty interval is
  handled: if `lower > upper` then `lowerClosure ∅ = ∅`, the carrier is `α × {true} ≅ α`, and the
  `bot_le` proof's false-tag case is vacuous (it derives a contradiction from `⊥ ∉ ∅`). This
  generality is harmless: doubling by an empty interval is an isomorphism, so it adds no lattice
  outside Mühle's class.
* `ConstructibleByIntervalDoubling` (`:3659-3668`) has exactly Mühle's generators: singleton,
  interval doubling, order isomorphism; `congruenceUniform` (`:3671-3675`) is the full subcategory on
  it. Its total is now the congruence-uniform lattices, not the finite chains.

The pentagon oracle (`ClassifierIdentityTests.lean:441-482`) asserts the carrier is contained in the
five points, that `(0,1)` and `(1,0)` are incomparable, the two lower covers, their join `(1,1)`,
their meet `(0,0)`, and `(1,1) ≤ (2,1)`. In the old lexicographic order `(0,1) < (1,0)`, so the
incomparability assertion is a genuine refutation of the old defect. I also checked the missing half
of the picture myself (`probe/P2.lean`): the five points are pairwise distinct, in particular
`chainThreeOneOne ≠ chainThreeTwoOne`. So the source really has the pentagon.

## E1 (evidence defect) — the oracle does not establish "exactly five points"

`chainThree_dayDoubling_carrier` (`ClassifierIdentityTests.lean:441-449`, docstring "has exactly
these five coordinates") proves only `x = z ∨ x = a ∨ x = b ∨ x = c ∨ x = t`. Distinctness is never
asserted, and the other assertions are consistent with a **four**-element carrier obtained by
identifying `chainThreeOneOne` with `chainThreeTwoOne`: in the poset `z < a, b < c = t` the join of
`a` and `b` is `c`, their meet is `z`, `a` and `b` are incomparable, and every element is still one
of the five. So the stated facts do not prove the five-point carrier. The missing statement is e.g.
`chainThreeOneOne ≠ chainThreeTwoOne` (provable by `decide`; `probe/P2.lean`), or a `Nat.card = 5`
statement. README:103 ("enumerates exactly the five points") overstates the theorem.

## E2 (documentation defects)

* `README.md:72` records "trim requires left-modularity of every element" as the Sage source
  comparison; Sage's `is_trim` does not (B1). `README.md:28` lists `is_trim` as the source.
* `README.md:139` says the remaining warnings are inherited and not new T005 warnings. The focused
  build of the candidate emits new warnings from the new oracle: `ClassifierIdentityTests.lean:446`
  and `:451`, `simp_all` is reported as a flexible tactic (`linter.flexible`). No suppression was
  added, but the claim is inaccurate.
* `logs/pentagon-before-repair.log` records a genuine red run (the incomparability `decide` fails),
  but it was produced with an uncommitted intermediate test file: at `1b8a87ce` the test module has
  no pentagon declarations at all (they appear in `d7a03fed`), so the red log cannot be reproduced
  from the commits. The green run is reproducible; the red one is not.

## Checked and aligned

* **Fourteen historical collisions.** Exactly 14 groups and 18 aliases
  (`ClassifierIdentityTests.lean:371-396`, asserted at `:398-401`); each canonical ID has exactly
  one registered row (runtime assertion in `runHistoricalCollision`); each old spelling registers as
  a `PropertyEntry` alias and creates no second classifier; each fresh duplicate is refused with the
  exact structural message. Executed by the focused build.
* **Classifier arity 3.** `ensureClassifierDeclaration` (`Semantic.lean:1599-1602`) checks
  `isAppOfArity ``LeanCategories.Classifier 3`; `structure Classifier {B} [AmbientModel B] (C : B)`
  (`LeanCategories/CategoryTheory/OneCat/Classifier.lean:56`) has exactly those three arguments.
* **Other five lattice predicates.** `IsExtremal` (`:3421-3423`) is
  `krullDim = #SupIrred = #InfIrred`, matching Sage's `ji == mi == height - 1` since Mathlib's
  `Order.krullDim` is the supremum of `LTSeries.length` (cover count). `IsSemidistributive`
  (`:3430-3439`) is the two standard identities. `IsStone` (`:3448-3450`) is the
  greatest-disjoint-element pseudocomplement plus `a* ⊔ a** = ⊤` on the distributive host; Sage's
  `is_stone` requires distributivity (the host is `FinBddDistLat`). `IsChainGraded` (`:3454-3455`)
  compares Mathlib `Flag`s, i.e. maximal chains, matching Sage's gradedness. `congruenceUniform` is
  correct after the F1 repair.
* **Evidence and axioms.** `axioms.txt` has exactly the 97 reports of `logs/axioms-probe.lean`
  (names match in order), 14 declarations axiom-free and 83 with only `propext`,
  `Classical.choice`, `Quot.sound`; no `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler` or
  project axiom. The T005 diffs (`3df732c9`, `d7a03fed`, `4053242e`) add no `sorry`/`admit`/
  `native_decide`/`axiom` and no linter suppression; the `native_decide` probe examples in
  `Semantic.lean` predate T005 (`60ba0047`).
* T005 remains `- [ ]`; `All.lean` imports the acceptance module; `Catalogue.lean` is unchanged; the
  only source changes are `Semantic.lean` and `ClassifierIdentityTests.lean`.

## Limits

* No whole-library build and no whole-`All` elaboration; only the focused module and the probes.
* B1's counterexample is established from Sage's source plus exhaustive finite computation, not
  from a Lean proof of `¬ IsTrim N5` (constructing the pentagon lattice in Lean was out of scope for
  this review).
* I could not check the fixture group names against issue #30 comment 5126947443 (not present in
  the workspace). I checked the count, the mechanism and that each canonical ID is registered once.

## Files of this review

* `review.md` (this report)
* `probe/P1.lean`, `probe/P2.lean` — Lean checks against the candidate module (pentagon
  distinctness, doubled-diamond carrier/meet/join)
* `py/trim_counterexample.py`, `py/trim_counterexample.out` — B1 counterexample
* `py/latt_search.py` — exhaustive minimality search for B1
