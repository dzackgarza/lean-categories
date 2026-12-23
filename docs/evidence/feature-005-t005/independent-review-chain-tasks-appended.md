# Independent non-author review — lean-categories feature 005 T005

**Candidate:** `71335563335fdf4ff37439dfc43b5d95dfcaa9c6` (parent `7133a8f08b79f77afce4f29c2d0f5c6f4992df91`).
**Verdict: `tasks_appended`** — one reproducible mathematical misstatement; all functional T005
obligations independently established.

## Method (independent of earlier reports)

* Source read with `git show 7133556:<path>` for `LeanCategories/Catalogue/Registry/Semantic.lean`,
  `LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`,
  `specs/005-catalogue-foundation-and-release/tasks.md` T005 and `docs/evidence/feature-005-t005/`.
  The project root (`86bd5171`) is not the candidate and was not used as reviewed source.
* Focused acceptance in the existing worktree `.scratch/wt005-t005` (clean tracked tree,
  `HEAD = 7133556`, `leanprover/lean4:v4.37.0-rc1`, Mathlib `7b706cc6`,
  `scripts/lean-toolchain-bin.sh` on `PATH`):
  `lake build --no-ansi LeanCategories.Catalogue.Registry.Semantic LeanCategories.Catalogue.Registry.ClassifierIdentityTests`
  → `Build completed successfully (7432 jobs)`, cache replay, exit 0; then
  `lake env lean -DrelaxedAutoImplicit=false -Dweak.linter.mathlibStandardSet=true LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean`
  → exit 0 in 1.4 s, only a header-style warning. Every `run_meta` assertion executes.
* Axiom evidence re-run: `lake env lean docs/evidence/feature-005-t005/logs/axioms-probe.lean`
  → 204-line output byte-identical to `axioms.txt`: 112 `#print axioms` reports, 14 declarations
  axiom-free, 98 using only subsets of `{propext, Classical.choice, Quot.sound}`; no `sorryAx`,
  `Lean.ofReduceBool`, `Lean.trustCompiler`, no project axiom.
* Finite-order checks written for this review under `py/` (`posets.py`, `lattices.py`,
  `sage_trim.py`, `day_check.py`): exhaustive enumeration of all 25 lattices with ≤ 6 elements, the
  Day doubling of `Fin 3` at every interval, and the N5 fixture.

## Blocker B1 — false mathematical label on the retained non-chain oracle

`LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean:466`:

```
/-- The remaining shape constraints describe this five-element nondistributive doubled chain.
This is a genuine non-chain oracle; its Hasse diagram is not Sage's `PentagonPoset`. -/
theorem chainThree_dayDoubling_fivePointLattice : ...
```

The doubled three-chain at `Set.Icc (0 : Fin 3) 1` is **distributive**, not nondistributive.

* Its carrier and order (the ones the theorem proves) are
  `0 = (0,false) < a = (0,true), b = (1,false) < c = (1,true) < d = (2,true)`.
* It is exactly the lattice of down-sets of the three-element poset `x < z, y < z`:
  `∅ ⊂ {x}, {y} ⊂ {x,y} ⊂ {x,y,z}` (with `{x}` and `{y}` incomparable). The map
  `0↦∅, a↦{x}, b↦{y}, c↦{x,y}, d↦{x,y,z}` is an order isomorphism, so the lattice is distributive.
* Direct check on all 125 triples: `x ⊓ (y ⊔ z) = (x ⊓ y) ⊔ (x ⊓ z)` holds for every
  `x y z` in the carrier (`py/day_check.py`, output: `distributive: True`; the same script reports
  `distributive: False` for the doubled-diamond N5, so the check separates the two).

This is the same oracle whose label the commit was correcting (before `7133a8f0` it read
"identify the five points as the pentagon, not a chain"; see `git show 4053242e:...:460`). The replacement label
is again false, so the "correct the pentagon label" repair is not complete: the file still makes a
false mathematical claim about its own oracle. Correct description: a **distributive** five-point
non-chain (not the pentagon). The `chainThree_dayDoubling_distinct` and carrier theorems themselves
are true and are retained correctly.

Everything else about this oracle is right: it is not `PentagonPoset` (N5 is non-distributive), it
has five distinct points, and its two middle points are incomparable.

## Verified and aligned (independent checks)

* **Structural duplicate refusal.** `sameClassifierAndHost` (`Semantic.lean:295-297`) is
  declaration + syntactic host identity; `persistSemanticEntry` rejects at `Semantic.lean:3232-3233`
  with exactly `duplicate normalized registry classifier/host identity: <fresh id>`, after
  `validateSemanticEntryDeclaration`/arity/realization checks. `validatePersistedSemanticState`
  rejects the same collision at `:641-642`. The acceptance's 14 fresh duplicate IDs have their own
  realization witnesses, so realization-ID validation cannot mask the structural check; the test
  requires the exact message and positively asserts `hasClassifierAndHost` first. Replay check
  pushes a fresh-ID copy and requires `validatePersistedSemanticState` to error.
* **Fourteen collisions / eighteen aliases.** `historicalCollisions` has exactly 14 groups and 18
  alias IDs (`ClassifierIdentityTests.lean:373-396`, asserted `:399-402`); every canonical ID has
  exactly one registered row at run time (`runHistoricalCollision`), every old spelling is
  registered as a `PropertyEntry` alias that creates no second classifier, and each fresh second
  spelling is refused. The per-fixture realizations pin the canonical identity (e.g.
  `clf.rings.domain ↦ domainOnCommutativeRings` on `CommutativeRings`,
  `clf.modules_free ↦ Modules.Mathlib.free` on `ModulesOf R`,
  `clf.magmas.inverse ↦ Algebra.inverse` on the unital-magma total).
* **Classifier arity 3.** `ensureClassifierDeclaration` (`Semantic.lean:1599-1602`) checks
  `isAppOfArity ``LeanCategories.Classifier 3`; `structure Classifier {B} [AmbientModel B] (C : B)`
  (`CategoryTheory/OneCat/Classifier.lean`) has exactly those three arguments.
* **IsTrim against Sage.** Sage `FiniteLatticePoset.is_trim` (`lattices.py:1560-1600`) computes
  `h, chain = self.height(certificate=True)`, requires `ji = mi = h - 1`, then
  `all(is_left_modular_element(e) for e in chain)`. Sage `height()` is the number of elements in a
  longest chain (`posets.py:3195-3234`, `PentagonPoset().height(certificate=True) = (4,[0,2,3,4])`),
  so `h - 1` is the number of covers, i.e. Mathlib's `Order.krullDim` (supremum of `LTSeries.length`).
  The implemented `IsTrim` (`Semantic.lean:3430-3433`) requires `IsExtremal` plus a `Flag`
  (Mathlib maximal chain) with `Nat.card = Order.krullDim + 1` whose elements are all left modular —
  a longest chain, not an arbitrary short maximal chain and not universal left modularity. An
  emulation of Sage's `height(certificate=True)` chain selection agrees with the Lean existential
  form on all 25 lattices with ≤ 6 elements (`py/sage_trim.py`), and `IsLeftModular` (all `y ≤ z`)
  agrees with Sage's cover-only check on every element of those lattices. N5 is extremal, is trim
  and is not universally left modular, so the repair separates the two definitions.
* **N5 fixture.** The doubled diamond `Fin 2 × Fin 2` at `Icc ((0,1)) ((0,1))` has carrier
  `(0,0)f, (0,1)f, (0,1)t, (1,0)t, (1,1)t` and Hasse covers `0<1`, `0<2<3`, `1<4`, `3<4` —
  exactly Sage's `PentagonPoset`. The file proves all five points, all ten distinctness relations,
  `n5lower ⊔ n5short = n5top` (`2 ⊔ 1 = 4`), `n5upper ⊓ n5short = n5bot` (`3 ⊓ 1 = 0`), and
  `¬ IsLeftModular n5short` with Sage's witness `y = 2 ≤ z = 3`
  (`4 ⊓ 3 = 3 ≠ 2 = 2 ⊔ 0`). The `n5` statements are about the product order: the `Lattice`
  instance's `le` is definitionally the subtype product order (the instance proofs `change` the goal
  to `x.val ≤ ...`), and the test's `decide` facts match an independent enumeration.
* **Day doubling.** Carrier (`Semantic.lean:3494-3497`) is Mühle arXiv:1708.02104v5 §2.2:
  `P_{≤I} × {0} ⊎ ((P \ P_{≤I}) ∪ I) × {1}` in the direct-product order, `lowerClosure S = P_{≤S}`.
  `sup` is the componentwise product join `(a ⊔ b, s || t)` and its closure in the carrier is proved
  in all four tag cases (the interval upper bound closes the false/false case). `inf` is the join of
  the finite set of Day-order lower bounds (correct greatest lower bound because the sup is a genuine
  least upper bound and `bot` is a lower bound); the ambient product meet is genuinely not used
  (doubling the diamond at `(0,1)` has product meet `((0,0),true)` outside the carrier). `bot` is
  `(⊥,false)` when `⊥ ∈ P_{≤I}` and `(⊥,true)` otherwise; `top` is `(⊤,true)` and always in the
  carrier. The empty interval `lower > upper` gives `P_{≤∅} = ∅`, carrier `α × {true} ≅ α`, and the
  `bot_le` false-tag case is vacuous. Fintype and BoundedOrder are proved. All checked by reading
  plus enumeration of every interval of `Fin 3`.
* **Congruence-uniform classifier.** `ConstructibleByIntervalDoubling` has exactly Mühle/Day's
  generators: singleton, interval doubling, order isomorphism; Mühle Theorem 2.4 = Day 1979
  Theorem 5.1: "A finite lattice is congruence uniform if and only if it can be obtained from the
  singleton lattice by a sequence of doublings by intervals" (`core_label_order.tex:342-343`).
  Sage's `is_congruence_uniform` is `is_constructible_by_doublings(type="interval")`, and Sage
  distinguishes this from doubling by arbitrary convex subsets ("congruence normal"), matching the
  Lean doc.
* **Other lattice classifiers and missing owners.** `IsExtremal` = `krullDim = #SupIrred =
  #InfIrred`; Mathlib `SupIrred`/`InfIrred` exclude `IsMin`/`IsMax`, as Sage's join/meet
  irreducibles exclude bottom/top. `IsSemidistributive` is Sage's two identities; `IsStone` is
  greatest-disjoint-element pseudocomplement plus `a* ⊔ a** = ⊤` on the distributive host;
  `IsChainGraded` compares Mathlib `Flag`s (maximal chains), matching Sage `is_graded`.
  `HasRelativeDimension` is Stacks 02NJ (locally of finite type, every nonempty fibre equidimensional
  of dimension `n`); `IsFinitelyGeneratedMagma` is Sage `FinitelyGeneratedAsMagma` (surjection from
  a free magma on a finite generating set); `IsFinitelyGenerated` for λ-brackets is closure under
  all operations of a finite set; the λ-bracket axioms are the two sesquilinearity identities in
  the power-series (non-divided-power) convention. `infinite` is `Infinite` on sets.
* **No `sorry`/`native_decide`/new axioms/suppression in T005.** The T005 diff adds no `sorry`,
  `admit`, `native_decide`, `axiom` or `set_option`/linter suppression. The 14 `native_decide`
  occurrences in `Semantic.lean` are pre-existing probe `example`s (all predate `d3b693f8`), and the
  test file uses only ordinary `decide`.
* **Integration/status.** `All.lean` imports the acceptance module; `Catalogue.lean` is unchanged;
  T005 remains `- [ ]`; the only T005 source changes are `Semantic.lean`, `ClassifierIdentityTests.lean`
  and the `All.lean` import.

## Limits

* Issue #30 comment `5126947443` is not present in the workspace, so the fourteen group names and
  eighteen historical spellings can be checked for count, mechanism and canonical-row uniqueness,
  but not against the issue text itself. (The old spellings occur nowhere else in the repository.)
* The acceptance file does not prove `IsTrim N5Lattice`; it proves only
  `¬ ∀ x, IsLeftModular x`. The repaired definition's distinguishing case is therefore established
  here by source reading plus exhaustive external computation, not by a Lean theorem. This is an
  evidence gap, not a false statement.
* No whole-library build and no whole-`All` elaboration; only the two focused modules, the axiom
  probe and the Python checks above.
