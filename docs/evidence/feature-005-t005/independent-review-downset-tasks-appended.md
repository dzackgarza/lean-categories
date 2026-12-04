# Fresh independent non-author review — lean-categories feature 005 T005

**Candidate:** `193f7afa979099f81e4412d3bd7837a9c6f61a55` (parent `71335563335fdf4ff37439dfc43b5d95dfcaa9c6`,
grandparent `7133a8f08b79f77afce4f29c2d0f5c6f4992df91`).
**Verdict: `tasks_appended`** — one reproducible mathematical misstatement remains in the exact
docstring this commit was written to correct. Every functional T005 obligation, the trim
classifier, the Day-doubling construction, the genuine N5 fixture, the fourteen-collision corpus,
the arity check, the focused acceptance and the 112-report axiom evidence are independently
verified and aligned. The remaining defect is documentation-only and its fix is one clause.

## Boundary and method (independent of the earlier reports)

* All source was read with `git show 193f7afa:<path>`, never from the shared checkout
  (`HEAD = 86bd5171`, which does not contain this commit).
* Change isolation. `git diff 7133a8f0..193f7afa` changes exactly one Lean file,
  `LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`, and there only three comment
  lines (`:466-468`). `Semantic.lean`, `All.lean`, `Catalogue.lean`, `lean-toolchain`,
  `lake-manifest.json` and `lakefile.toml` are untouched in the range; the only other `.lean`
  change is `docs/evidence/.../logs/axioms-probe.lean` (probe text, not library source). No
  statement, instance, definition or proof tactic was weakened by this commit.
* Focused acceptance, re-run by me in the existing `.scratch/wt005-t005` worktree (tracked tree
  clean at `HEAD = 193f7afa`, `leanprover/lean4:v4.37.0-rc1`, Mathlib `7b706cc6`, compiler taken
  from `scripts/lean-toolchain-bin.sh`, never `/opt/lean`):
  * `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`
    → `Build completed successfully (7432 jobs)`, exit 0.
  * fresh elaboration of the file
    (`lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true …`)
    → exit 0 in 1.3 s, only the pre-existing header-style warning. Every `run_meta` assertion
    therefore executes: the fourteen collision groups, the eighteen alias registrations, the
    fourteen structural refusals, and the replayed-state refusal.
  * `lake env lean docs/evidence/feature-005-t005/logs/axioms-probe.lean` → exit 0; the 204-line
    output is **byte-identical** to the committed `axioms.txt` (112 reports: 14 axiom-free, 98
    with axiom lists drawn only from `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx`,
    `Lean.ofReduceBool`, `Lean.trustCompiler`, no project axiom).
* Independent finite mathematics (`checks/day-and-downsets.py`, output retained in
  `checks/day-and-downsets.out`): the Day carrier of `Semantic.lean:3494-3497`, its order, the
  join/meet of the fixture, distributivity over all 125 triples, the down-set descriptions, the
  N5 fixture versus Sage's `PentagonPoset`, and an isomorphism comparison of the Lean
  direct-product carrier with Sage's `day_doubling` algorithm over every interval of chains of
  size 2–4, `M2`, `M3` and `PentagonPoset` (53 intervals; a wider run including `chain5` and
  `chain2 × chain3` gave the same answer on 103 intervals).
* External sources were checked against primary text, not from memory: Sage
  `src/sage/combinat/posets/lattices.py` (`is_trim`, `is_extremal`, `is_left_modular`,
  `is_left_modular_element`, `day_doubling`, `is_constructible_by_doublings`,
  `is_congruence_uniform`), `src/sage/combinat/posets/poset_examples.py` (`PentagonPoset`), and
  Mathlib `Mathlib/Order/Irreducible.lean` (`SupIrred`, `InfIrred`), `Mathlib/Order/Preorder/Chain.lean`
  (`Flag`), `Mathlib/Order/KrullDimension.lean` (`Order.krullDim : WithBot ℕ∞`).

## Blocker B1 — the replacement label still misdescribes the retained oracle

`LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean:466-468`:

```
/-- The remaining shape constraints describe this five-element **distributive** doubled chain.
It is the down-set lattice of `x < z, y < z` adjoined with a new bottom, so it is a genuine
non-chain oracle, but its Hasse diagram is not Sage's `PentagonPoset`. -/
```

The commit corrected `nondistributive` to `**distributive**`, and that correction is right; the
new composition clause is not. The down-set lattice of the three-element poset `x < z, y < z` is
already the five-point lattice:

$$\varnothing \subset \{x\},\ \{y\} \subset \{x,y\} \subset \{x,y,z\},$$

and it is order-isomorphic to the fixture under
`∅ ↦ (0,false)`, `{x} ↦ (1,false)`, `{y} ↦ (0,true)`, `{x,y} ↦ (1,true)`, `{x,y,z} ↦ (2,true)`
(verified exhaustively, `checks/day-and-downsets.out`). Adjoining a new bottom gives the poset
`b < x < z`, `b < y < z`, whose down-set lattice has **six** points
(`∅, {b}, {b,x}, {b,y}, {b,x,y}, {b,x,y,z}`) — not five. So the sentence contradicts both its own
word "five-element" and `chainThree_dayDoubling_carrier` (`:441`), which proves exhaustively that
the carrier is exactly `chainThreeZeroZero`, `chainThreeZeroOne`, `chainThreeOneZero`,
`chainThreeOneOne`, `chainThreeTwoOne`. In the fixture the element adjoined to the diamond
`⊥ < (1,false), (0,true) < (1,true)` is a new **top**, `(2,true)`; there is no new bottom.

Correct description (and the one the fourth review actually established): the fixture *is* the
down-set lattice of `x < z, y < z`, equivalently the diamond with a new top. Minimal fix: delete
the clause `adjoined with a new bottom` (or write `with a new top`).

Why this blocks rather than being a wording quibble: the sentence, as written, describes a
six-element lattice in the one place the file explains why this oracle is not the pentagon; the
same mislabelling class (a false mathematical description of this exact oracle) is what the
previous review blocked on, and the commit message claims the description was corrected.

## Verified and aligned (independent checks)

* **Structural duplicate refusal (obligation 1).** `sameClassifierAndHost` (`Semantic.lean:295-297`)
  is declaration identity plus `sameEndpoint` on the host expression, deliberately ignoring the
  registry ID; `persistSemanticEntry` refuses with exactly
  `duplicate normalized registry classifier/host identity: <fresh id>` (`:3232-3233`) after the
  declaration/arity and host-registration checks; `validatePersistedSemanticState` refuses the
  same collision on replay (`:642`). The acceptance asserts the collision positively first
  (`state.hasClassifierAndHost`), gives every fresh duplicate ID its own realization witness so
  realization-ID validation cannot mask the check, requires the exact rejection message, and
  separately pushes a fresh-ID copy through `validatePersistedSemanticState` (`:405-416`).
* **Fourteen collisions / eighteen aliases (obligations 2 and 4).** `historicalCollisions`
  (`:373-396`) has exactly fourteen groups and eighteen historical spellings; the run asserts
  `size = 14` (`:399-400`), that each canonical identifier has exactly one registered classifier,
  that each old spelling registers as a `PropertyEntry` alias attached to the canonical classifier
  and creates no second classifier, and that a fresh second spelling is refused. The five new
  owners (`infinite`, `finitelyGeneratedMagma`, `domainOnCommutativeRings`,
  `relativeDimensionOne(OverRing)`, `finitelyGeneratedLambdaBracket`) and the six lattice
  classifiers are each registered once with a typed realization, so the canonical rows exist
  before the aliases are attached. (The issue text of #30 comment `5126947443` is not in the
  workspace; the count, mechanism and canonical-row uniqueness are checked, the group names only
  against the code.)
* **Classifier arity 3.** `ensureClassifierDeclaration` (`Semantic.lean:1599-1602`) requires
  `isAppOfArity ``LeanCategories.Classifier 3`; `structure Classifier {B : Type uB}
  [AmbientModel.{vB, wB} B] (C : B)` (`CategoryTheory/OneCat/Classifier.lean:56`) is applied to
  exactly those three arguments (`B`, the instance, `C`) in every registered row, and the whole
  acceptance file elaborates, so the check is neither vacuous nor rejecting valid rows.
* **`IsTrim` is extremality plus one longest chain of left-modular elements — not universal
  left-modularity.** `IsExtremal` (`:3421-3424`) is `Order.krullDim α = n` with `n` sup- and
  `n` inf-irreducibles; `Order.krullDim` is the supremum of `LTSeries.length`, i.e. the number of
  cover relations (`Mathlib/Order/KrullDimension.lean`), and `SupIrred`/`InfIrred` exclude
  minimum/maximum (`Mathlib/Order/Irreducible.lean:49,139`), as Sage does. `IsTrim` (`:3430-3433`)
  is `IsExtremal α ∧ ∃ chain : Flag α, Nat.card chain = Order.krullDim α + 1 ∧ ∀ x ∈ chain,
  IsLeftModular x`, where `Flag` is Mathlib's maximal chain (`Order/Preorder/Chain.lean:328`) and
  `Nat.card chain` counts its elements. This is exactly Sage's `is_trim`
  (`lattices.py:1560-1624`): `h, chain = self.height(certificate=True)`, require
  `ji == mi == h - 1`, then `all(self.is_left_modular_element(e) for e in chain)`; Sage's
  `height()` counts elements, so `h - 1` is the cover count, and `is_left_modular_element`
  (`:2804`) is the same identity `(y ∨ x) ∧ z = y ∨ (x ∧ z)` for `y ≤ z`. It is strictly weaker
  than `∀ x, IsLeftModular x`, which is what the fixture is used to show.
* **The genuine N5 (`Semantic.lean` remains untouched here; `ClassifierIdentityTests.lean:503-611`).**
  `N5Lattice` is the diamond `Fin 2 × Fin 2` doubled at the atom `(0,1)` (`Set.Icc ((0,1)) ((0,1))`).
  My enumeration reproduces the direct-product carrier `{(0,0)f, (0,1)f, (0,1)t, (1,0)t, (1,1)t}`
  and, in Sage's labelling (`n5bot = 0`, `n5short = 1`, `n5lower = 2`, `n5upper = 3`,
  `n5top = 4`), the covers `0<2, 0<1, 2<3, 3<4, 1<4` — exactly `PentagonPoset.cover_relations()
  = [[0,1],[0,2],[1,4],[2,3],[3,4]]` from `poset_examples.py:411-444`, matching the docstring at
  `:505-507`. It is not distributive while the three-chain oracle is. `n5_join` (`:577`),
  `n5_meet` (`:588`) and `n5_short_not_leftModular` (`:599`) are the true pentagon facts:
  `2 ⊔ 1 = 4`, `3 ⊓ 1 = 0`, and at `y = 2 ≤ z = 3`, `(2 ⊔ 1) ⊓ 3 = 3` but `2 ⊔ (1 ⊓ 3) = 2`;
  my enumeration gives the left-modular elements as exactly `{0,2,3,4}`, which is Sage's
  `[i for i in P if P.is_left_modular_element(i)]` for `PentagonPoset`. N5 is extremal
  (`3 = 3 = 3`) and has the longest left-modular chain `0 < 2 < 3 < 4`, so "genuine trim pentagon"
  (`:608`) is true; a Lean proof of `IsTrim N5Lattice` is not a T005 obligation.
* **`DayDoubling`. ** Carrier (`Semantic.lean:3494-3497`) is the direct-product subposet
  `↓S × {false} ⊎ ((α \ ↓S) ∪ S) × {true}`, i.e. Mühle's `P^{≤I}` presentation, in the inherited
  product order (not lexicographic). For 53 intervals of chains, `M2`, `M3` and `PentagonPoset`,
  my enumeration shows this carrier is order-isomorphic to Sage's `day_doubling` algorithm
  (`lattices.py:3614-3680`) — the two differ as subposets of `α × Bool` but not as lattices, and
  for `Fin 3` at `Icc 0 1` the Cover set is identical to the author's `day-distributivity-check.txt`.
  `sup` is the product join with carrier closure proved in all four tag cases (the interval upper
  bound closes false/false); `inf` is the join of the Day-order lower bounds, with
  `le_inf`/`inf_le_left`/`inf_le_right` proved, so it is the true meet without using the ambient
  product meet (which leaves the carrier: in the N5 doubling `((0,1),true) ⊓ ((1,0),true) =
  ((0,0),true)`, and `(0,0) ∈ ↓S` while `(0,0) ∉ S`, so that point is not in the carrier); `bot`
  is `(⊥,false)`
  when `⊥ ∈ ↓S` and `(⊥,true)` otherwise, `top` is `(⊤,true)` and always present; `Fintype` is
  inherited. Bounds and the `Lattice` instance are genuine.
* **Congruence-uniform classifier.** `ConstructibleByIntervalDoubling` has exactly the generators
  singleton / interval doubling / order isomorphism, matching Sage's `is_congruence_uniform`, which
  *is* `is_constructible_by_doublings(type="interval")` (`lattices.py:4464-4500`, `[Day1979]`), a
  class Sage explicitly separates from convex-subset doubling ("congruence normal") and from
  semidistributivity. The `ConstructibleByIntervalDoubling` docstring is therefore accurate.
* **Other T005 descriptions checked and true:** `FinBddLat` (full subcategory of `BddLat` on a
  `Fintype` carrier; Mathlib does supply `FinBddDistLat`, `Order/Category/FinBddDistLat.lean`);
  `IsLeftModular` (`:3415-3416`, Sage's identity over all `y ≤ z`); `IsSemidistributive`
  (Sage's two identities); `IsStone` (greatest disjoint element plus `a* ⊔ a** = ⊤`, on the
  distributive host); `IsChainGraded` (constant cardinality of Mathlib `Flag`s = Sage `is_graded`);
  the λ-bracket axioms are exactly the four coefficient equations of `[Ta_λ b] = -λ[a_λ b]` and
  `[a_λ Tb] = (T+λ)[a_λ b]`, with no skew-symmetry or Jacobi condition.
* **No forbidden devices in T005.** The acceptance file contains no `sorry`, `native_decide`,
  `axiom`, `set_option` or linter suppression; the T005 region of `Semantic.lean` (`:3300-3804`)
  uses ordinary `decide` only (the fourteen `native_decide` occurrences in that file are pre-existing
  probe `example`s at lines 281-742, all predating the T005 series).
* **Evidence consistency.** The 112-report probe covers the new declarations actually used by the
  oracle (`fivePointLattice`, `fivePointLattice_distinct`, `N5Lattice`, `n5*`, `n5_join`,
  `n5_meet`, `n5_short_not_leftModular`, `n5_not_universally_leftModular`, all six classifiers,
  Day doubling and its instances); the committed `axioms.txt` is reproduced byte for byte at the
  candidate. `day-distributivity-check.txt` and `three-chain-is-not-pentagon.txt` are reproducible:
  I rebuilt the point sets, cover sets, the 125-triple distributivity verdict (true here, false for
  N5) and Sage's pentagon covers independently.

## Limits

* Issue #30 comment `5126947443` is not available in the workspace, so the fourteen groups and
  eighteen spellings are checked for count, mechanism, canonical-row uniqueness and refusal, not
  against the issue text itself.
* No whole-library `just test` and no whole-`All` elaboration were run (not required by the
  assignment); only the two focused modules, the acceptance file, the axiom probe and the finite
  checks above. I made no edits, no issue/task/workflow changes, and wrote only inside this
  member directory; the candidate worktree's tracked tree is unchanged.
