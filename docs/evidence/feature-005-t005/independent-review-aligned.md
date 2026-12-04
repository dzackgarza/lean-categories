# Fresh independent non-author review — lean-categories feature 005 T005

**Candidate:** `415939798ab58e12643b93cfe73edfdc93d0b982` ("Record the T005 candidate authorship"),
parent `ac6c82f1` ("Remove the incorrect down-set adjunction clause"), grandparent `193f7afa`.
The candidate is the tip of `omm/main` (`git merge-base --is-ancestor` holds and
`git rev-list --count 4159397..omm/main` is `0`), so it is on main at the stated commit.

**Verdict: `aligned`.**

The previously reported documentation error is fixed, no six-element / new-bottom assertion
survives anywhere as a claim about the fixture, the only Lean edit since `193f7afa` is the
corrected two-line comment, and every functional T005 obligation re-verified here from source
holds at this exact commit, including a focused acceptance I re-ran and an axiom probe I re-ran.

## Boundary and method

* All candidate source was read with `git show 4159397:<path>` (extracted copies under
  `src/`); nothing was read from the shared dirty checkout (`HEAD = 86bd5171`).
* Change isolation was taken from `git diff 193f7afa..4159397`, not from a log.
* Builds used the existing worktree `.scratch/wt005-t005`, which was already checked out at
  `41593979` with a clean tracked tree, through the repository's own `just test-file` recipe and
  `scripts/lean-toolchain-bin.sh`, i.e. the pinned `leanprover/lean4:v4.37.0-rc1`
  (Mathlib `7b706cc6`). `/opt/lean` (4.33.1) was never used.
* No Sage installation is available here, so the finite mathematics was recomputed from the Lean
  definitions by exhaustive enumeration in `checks/posets.py` (output `checks/posets.out`): the
  carrier and order are read literally off `Semantic.lean:3494-3497` and specialised to the two
  intervals the acceptance file uses.

## 1. The repaired comment (`ClassifierIdentityTests.lean:466-468`)

The docstring now reads, verbatim:

```
/-- The remaining shape constraints describe this five-element **distributive** doubled chain.
It is the down-set lattice of `x < z, y < z`, with `∅ = (0,false)` and `{x,y,z} = (2,true)`.
It is a genuine non-chain oracle, but its Hasse diagram is not Sage's `PentagonPoset`. -/
```

Every clause is true of the fixture, checked independently:

* **five-element.** `chainThree_dayDoubling_carrier` (`:441`) proves the carrier is exhausted by
  the five named points, and `chainThree_dayDoubling_distinct` (`:491`) proves all ten pairwise
  inequalities. My enumeration of the `DayDoubling` carrier for `Icc 0 1` in `Fin 3` gives exactly
  `(0,false), (0,true), (1,false), (1,true), (2,true)`.
* **distributive.** The fixture is the down-set lattice of a three-element poset, hence
  distributive; my enumeration confirms both distributive identities on all 125 triples with no
  violation. (This is the clause `193f7afa` corrected and it is right.)
* **down-set lattice of `x < z, y < z`.** That poset has exactly five down-sets,
  `∅, {x}, {y}, {x,y}, {x,y,z}`. The bijection
  `∅↦(0,false)`, `{x}↦(1,false)`, `{y}↦(0,true)`, `{x,y}↦(1,true)`, `{x,y,z}↦(2,true)`
  hits exactly the five carrier points and preserves the order in all 25 pairs. So the
  identification is an order isomorphism, not just a bijection.
* **`∅ = (0,false)` and `{x,y,z} = (2,true)`.** Both are exact under that isomorphism: the empty
  down-set is the lattice bottom and `(0,false)` is the fixture bottom; the full down-set is the
  lattice top and `(2,true)` is the fixture top.
* **non-chain.** `(0,true)` and `(1,false)` are incomparable in the inherited product order, which
  is exactly what `chainThree_dayDoubling_incomparable` (`:461`) proves; my enumeration agrees.
* **not Sage's `PentagonPoset`.** N5 is not distributive and the fixture is, which already settles
  it; concretely the fixture has a unique coatom `(1,true)`, while N5 has two coatoms.
* The superseded composition clause is gone: there is no "adjoined", "new bottom" or "new top"
  wording left in the Lean source.

## 2. No six-element / new-bottom assertion survives

A grep at the candidate returns the following for `new bottom` (whole tree) and for
`adjoined` / `six-element` / `six points` in the T005 sources and evidence (`adjoined` matches many
unrelated `adjoint`/`AdjoinRoot` lines elsewhere). None of them asserts the fixture has six elements
or a new bottom:

| site | status |
| --- | --- |
| `docs/evidence/feature-005-t005/README.md:159-163` | the historical correction itself: "the down-set lattice already has five elements, and 'adjoined with a new bottom' would yield six … The wording now gives only the exact identification … without claiming any adjoined element." |
| `docs/evidence/feature-005-t005/independent-review-downset-tasks-appended.md:55` | the superseded docstring quoted inside a fenced block as the fifth review's blocker; the surrounding text (`:58-80`) refutes it and states "there is no new bottom". This file is the archived record of a review *of `193f7afa`*, and its own header names that candidate. |
| `docs/evidence/feature-005-t005/logs/down-set-check.txt:10` | a check line: "down-sets of {x<z, y<z} WITH A NEW BOTTOM: count = 6" — it demonstrates the six-point count of the hypothetical extension, which is the correction, not a claim about the fixture. |
| `docs/evidence/feature-005-t005/independent-review-downset-tasks-appended.md:80` | "the sentence … describes a six-element lattice" — again about the old wording. |

My independent recomputation reproduces that number: adjoining a new bottom to `x < z, y < z`
gives six down-sets (`∅, {b}, {b,x}, {b,y}, {b,x,y}, {b,x,y,z}`), so both the correction and the
old error are as described. No Lean file contains the phrasing.

## 3. The only Lean edit since `193f7afa`

`git diff --name-only 193f7afa..4159397 -- '*.lean'` returns exactly one path,
`LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`, with one hunk
`@@ -464,8 +464,8 @@`: two comment lines removed (`adjoined with a new bottom …`), two comment lines
added, and the shared first docstring line and the `theorem` line untouched. No definition,
statement, proof or tactic changed. The other six changed paths are all under
`docs/evidence/feature-005-t005/` (README, the archived fifth review, three log files and the
new `logs/down-set-check.txt`).

## 4. Functional T005 obligations, re-verified at this commit

* **Structural duplicate refusal.** `sameClassifierAndHost` (`Semantic.lean:295-296`) is
  declaration equality plus `sameEndpoint` on the host, deliberately not the registry ID;
  `SemanticState.hasClassifierAndHost` (`:311-313`) is the authored-path test;
  `persistSemanticEntry` refuses with exactly
  `duplicate normalized registry classifier/host identity: {id}` (`:3231-3233`) after the host
  registration check; and `validatePersistedSemanticState` refuses the same collision on replay
  (`:641-642`). The acceptance is not a mock: `requireRejectedDuplicate`
  (`ClassifierIdentityTests.lean:323-342`) first asserts positively that the state already
  contains that classifier/host, gives the duplicate its own fresh-ID realization so
  realization-ID validation cannot mask the check, calls the public `addSemanticEntryChecked`,
  and requires the rejection message to equal the structural one exactly. A second `run_meta`
  (`:407-416`) pushes a fresh-ID copy into a persisted state and requires
  `validatePersistedSemanticState` to error.
* **Fourteen collisions, eighteen aliases.** `historicalCollisions` (`:373-395`) has fourteen
  groups holding `1,2,2,1,1,1,1,1,1,1,1,1,2,2` old spellings = **18** aliases; `run_meta`
  (`:399-404`) throws unless `size = 14` and runs every group. `runHistoricalCollision`
  (`:346-368`) requires exactly one canonical classifier per group, registers each old spelling
  as a `PropertyEntry` aliased to the canonical classifier ID and host, checks no second
  `ClassifierEntry` appears, and then requires the fresh second spelling to be refused.
* **Classifier arity 3.** `ensureClassifierDeclaration` (`Semantic.lean:1599-1602`) requires
  `result.isAppOfArity ``LeanCategories.Classifier 3` on the telescoped result type, and is called
  for every classifier row from `validateSemanticEntry` (`:3129`). That is the right arity:
  `structure Classifier {B : Type uB} [AmbientModel.{vB, wB} B] (C : B)`
  (`CategoryTheory/OneCat/Classifier.lean:56`) has exactly the three binders `B`, the instance
  and `C`. The check is therefore neither vacuous nor over-strict, and it passes for all rows
  because the whole acceptance file elaborates.
* **`IsTrim` is the right condition.** `IsExtremal` (`Semantic.lean:3421-3423`) is
  `∃ n, Order.krullDim α = n ∧ Nat.card {x // SupIrred x} = n ∧ Nat.card {x // InfIrred x} = n`,
  and `IsTrim` (`:3430-3432`) is `IsExtremal α ∧ ∃ chain : Flag α, Nat.card chain =
  Order.krullDim α + 1 ∧ ∀ x ∈ chain, IsLeftModular x`. `Flag` is Mathlib's *maximal* chain
  (project-pinned Mathlib `7b706cc6`, `Mathlib/Order/Preorder/Chain.lean:321-327`:
  `max_chain' : ∀ ⦃s⦄, IsChain (· ≤ ·) s → carrier ⊆ s → carrier = s`), so this is a longest,
  not a short, maximal chain; `Nat.card chain` counts its elements while `Order.krullDim` is
  `⨆ (p : LTSeries α), p.length` (`Mathlib/Order/KrullDimension.lean:79-80`), i.e. the number of
  cover relations, so
  `Nat.card = krullDim + 1` is exactly "full length". `IsLeftModular` (`:3415-3416`) is Sage's
  identity `∀ y z, y ≤ z → (y ⊔ x) ⊓ z = y ⊔ (x ⊓ z)` elementwise along the chain, not
  `∀ x, IsLeftModular x` — the acceptance file proves the difference at
  `ClassifierIdentityTests.lean:608-610`.
* **Genuine doubled-diamond N5.** `N5Lattice` (`:511-512`) is the `DayDoubling` of `Fin 2 × Fin 2`
  at `Icc (0,1) (0,1)`. `n5_carrier` (`:551`) proves every point is one of the five named points;
  `n5_distinct` (`:567`) proves all ten inequalities; `n5_join` (`:577`) proves `2 ⊔ 1 = 4`;
  `n5_meet` (`:588`) proves `3 ⊓ 1 = 0`; and `n5_short_not_leftModular` (`:599`) proves the
  off-chain point `1` is not left modular, exhibited at `y = 2 ≤ z = 3` with
  `(2 ⊔ 1) ⊓ 3 = 3` but `2 ⊔ (1 ⊓ 3) = 2` — the same witness Sage uses. My enumeration of the
  carrier, order and lattice operations reproduces exactly the cover set
  `0<1, 0<2, 2<3, 1<4, 3<4` of Sage's `PentagonPoset`, non-distributivity, and left-modular
  elements `{0,2,3,4}` with only `1` failing. So the fixture is the pentagon and not merely a
  five-point poset that happens to be non-distributive.
* **Mühle's direct-product Day carrier.** `DayDoubling` (`Semantic.lean:3494-3497`) is the
  subposet of `α × Bool` with `(x,false)` exactly when `x ∈ lowerClosure S` and `(x,true)` when
  `x ∉ lowerClosure S ∨ x ∈ S`, in the inherited product order — the `P^{≤I}` presentation of
  arXiv:1708.02104v5 §2.2, not the lexicographic order. `DayDoubling.sup` (`:3579-3604`) is the
  product join with carrier closure proved in all four tag cases (`below_sup_Icc` closes
  `false/false`, and the interval upper bound closes the mixed cases); `DayDoubling.inf`
  (`:3621-3625`) is the finite join of the Day poset's lower bounds, with `le_inf`, `inf_le_left`
  and `inf_le_right` all proved, so it is a genuine meet and avoids the ambient product meet,
  which leaves the carrier. `BoundedOrder` (`:3521`) proves `bot_le` and `le_top` for
  `bot = (⊥,false)` when `⊥ ∈ ↓S` and `(⊥,true)` otherwise and `top = (⊤,true)`; `Fintype` is
  inherited (`:3616`); `bundle` (`:3660`) packages the result as a `FinBddLat`. The product order
  is also what makes `chainThree_dayDoubling_incomparable` true, so the "direct-product" claim is
  internally witnessed.
* **Focused acceptance green at the candidate.** In `.scratch/wt005-t005` (HEAD `41593979`,
  clean tracked tree, pinned 4.37.0-rc1 toolchain):
  `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` →
  `Build completed successfully (7432 jobs)`, exit 0 (`checks/just-test-file.log`). Because the
  module olean was current, that run replays; so I additionally elaborated the file from source
  (`lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true …`) → exit 0
  with only the pre-existing module-header style warning (`checks/fresh-elaboration.log`). That
  second run actually executes every `run_meta` assertion (fourteen groups, eighteen aliases,
  fourteen structural refusals, the replay refusal) and every `normalized_registry` registration,
  hence the arity and realization checks.
* **Axiom evidence.** I re-ran the committed probe `logs/axioms-probe.lean` at the candidate with
  the same pinned toolchain; it exits 0 and its 204-line output is **byte-identical** to the
  committed `docs/evidence/feature-005-t005/axioms.txt` (`checks/axioms-rerun.txt`,
  `checks/axioms-rerun.err` empty). Parsing it: **112 reports**, **14 axiom-free**, **98 with
  axiom lists drawn only from** `propext`, `Classical.choice`, `Quot.sound` (including subsets).
  No `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler` or project axiom appears; the probe
  contains 112 `#print axioms` commands and no name is reported twice. The probe covers the
  structural predicate and its helpers, the five new owners, the six lattice classifiers and their
  hosts, the whole `DayDoubling` API, the three-chain and pentagon oracles and every new
  realization.
* **No forbidden devices in T005.** The acceptance file contains no `sorry`, `native_decide`,
  `axiom`, `set_option` or linter suppression, and the T005 region of `Semantic.lean`
  (`:3300-3804`) contains none either; only ordinary `decide` is used.

## 5. Limits and qualifications

* Issue #30 comment `5126947443` is not in the workspace. The fourteen groups, the eighteen
  spellings, the canonical-row uniqueness and the refusal mechanism are therefore checked against
  the code and against the counts, not against the issue text itself.
* The committed build logs are one commit older than the candidate: `classifier-identity-final.log`
  and `classifier-identity-build-timing.log` record `revision: 193f7afa`. The only intervening Lean
  change is the two-line comment, and the README does not claim otherwise; my own runs at
  `41593979` close the gap (`checks/just-test-file.log`, `checks/fresh-elaboration.log`).
* No whole-library `just test` and no whole-`All` elaboration were run; the assignment asks for the
  focused recipe only.
* There is no Lean proof of `IsTrim N5Lattice`, and none is required: the docstring at
  `ClassifierIdentityTests.lean:608` calls the fixture a "genuine trim pentagon", and that claim is
  true (my enumeration: `krullDim = 3`, three join-irreducibles, three meet-irreducibles, and the
  longest chain `0 < 2 < 3 < 4` has four elements and is entirely left-modular), but I did not
  demand a formal `IsTrim` instance.
* My build runs left two untracked `build-timings/` files in the shared worktree, which is the
  recipe's normal output; no tracked file, source, issue record or workflow state was modified.
* The remaining occurrences of the superseded "new bottom" wording are the README correction, the
  archived fifth-review report that quotes and refutes it, and the down-set check log that
  demonstrates the six-point count. I read the instruction as forbidding a surviving *assertion*
  about the fixture; none survives. If a literal reading requires every non-README copy of the
  phrase to disappear, the archived review report is the only one, and it is a historical artefact
  whose own body contradicts the quoted sentence.

## 6. Artefacts

* `checks/posets.py`, `checks/posets.out` — independent enumeration of the Day carrier, the
  down-set count/order isomorphism, distributivity over all 125 triples, the pentagon covers,
  left-modularity, extremality data and the six-point "new bottom" count.
* `checks/just-test-file.log`, `checks/fresh-elaboration.log` — acceptance at `41593979`.
* `checks/axioms-rerun.txt`, `checks/axioms-rerun.err` — re-run probe output, byte-identical to the
  committed `axioms.txt`.
* `src/` — the candidate blobs extracted with `git show` (acceptance file, `Semantic.lean`,
  `OneCat/Classifier.lean`, T005 README, `axioms.txt`, `axioms-probe.lean`).

## Verdict

`aligned`. At exact commit `415939798ab58e12643b93cfe73edfdc93d0b982` the repaired comment states
exactly the correct five-element distributive down-set description, no six-element or new-bottom
claim remains, the only Lean change since `193f7afa` is that comment, and every functional T005
obligation — structural duplicate refusal, fourteen collisions and eighteen aliases, arity-three
classifier checking, `IsTrim` as extremality plus a longest left-modular maximal chain, the genuine
five-point N5 with proved join/meet/non-left-modular witness, Mühle's direct-product Day carrier,
the green focused acceptance and the 112 standard-axiom reports (14 axiom-free, 98
permitted-standard-only) — holds.
