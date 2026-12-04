# Fresh independent corrected T005 delivery review

**Verdict: `aligned`**

**Reviewer:** new non-author reviewer, native Spec Kit run `4b2bbb6d`, swarm `smx7xxedd/m1`.

## Review boundary and scope

- Comparison base (published main): `c634b04243b0a4a5f5bedd5e9548d049c1823017`.
- Exact reviewed head: `05c3ea7357c2f0149ce0374e748ec7cf7352a30f`.
- Production repair and full-gate input: `cf3256c82f0c4a9bca655fae606abb72810cca6b`.
- The named base and repair are both ancestors of the named head. The base..head Lean diff is **19 files, 842 insertions, 111 deletions**. I inspected all 19 production/test Lean diffs, the relevant current declarations and callers, the changed test file in full, the complete non-merge implementation history, focused evidence, and the full-gate boundaries. The `cf3256c8..05c3ea73` diff is empty for `LeanCategories`, `LeanCategories.lean`, manifests, toolchain, `justfile`, and `scripts`: the checkpoint adds acceptance/timing artifacts only.
- There are no tracked, unstaged source edits and no dependency, specification, policy, or task changes in the contribution. Remaining untracked files are retained logs/timings, not source edits. During this review another writer added descendant `12589bed`; I did not use it as acceptance evidence. Its diff from `05c3ea73` is only five new log/timing artifacts and no Lean change; the current worktree's Lean sources still match `05c3ea73`. This verdict binds the assigned reviewed head.
- I read the complete Contribution alignment and Review procedure, repository `AGENTS.md`/`CONTRIBUTING.md`, feature constitution, #193's expected behavior, feature 001 T005/tasks/FR-052/research D1, relevant mathematical guidance, full `test-guidelines` with its policy index and test-proof rules, and all three Frontier skills. Prior reviews were used only as leads. I ran only reads, searches, and Git queries; **no Lean, build, test, gate, repair, commit, push, issue mutation, or workflow advance was performed**.
- Frontier review: no manufactured process or extra gate is needed. The new semantic module/cell and the already-required retained test evidence serve the mathematical obligation, not a second authority.

Both original blockers are closed, and the remaining T005 implementation and acceptance obligations are supported by the actual corrected source and applicable evidence.

## Earlier blocker 1 — the semiring route is now the actual compared route

### Exact declaration and factors

`LeanCategories/Catalogue/Semantics/Algebra/ComputationDerivations.lean` now has:

- `ringsSemiring` at **lines 50–52**, with body `(forget₂ RingCat SemiRingCat).toCatHom`; there is one corresponding `FunctorId.ringsSemiring` (line 42) and one normalized functor registration (lines 147–154). There is no second semantic ring-to-semiring port.
- `ringAdditiveMonoidComparison` at **lines 103–109**, with type

  ```text
  Ports.ringsAdditive.toFunctor ⋙ AdditiveOperations.additiveGroupsMonoid
    ≅
  ringsSemiring.toFunctor ⋙
    (SemiringPorts.semiringsAdditiveCommutativeMonoid.toFunctor ⋙
      CommMonoids.additiveCommutativeMonoidsAdditiveMonoid.toFunctor)
  ```

  and proof `NatIso.ofComponents (fun _ => Iso.refl _) (fun _ => rfl)`.
- the single normalized `cell.rings.additive_monoid.routes` at **lines 176–184**, with source `Rings`, target `AdditiveMonoids`, unchanged direct left route `ringsAdditive`, `additiveGroupsMonoid`, required right route `ringsSemiring`, `semiringsAdditiveCommutativeMonoid`, `additiveCommutativeMonoidsAdditiveMonoid`, the new declaration owner, and `invertible := true`.

The declared factors are the genuine categorical maps, not carrier-label aliases:

- `Ports.lean:73–74`: `RingCat → AddCommGrpCat → AddGrpCat`.
- `SemiringPorts.lean:45–49`: `forget₂ SemiRingCat AddCommMonCat`.
- `CommutativeMonoids.lean:102–105`: `forget₂ AddCommMonCat AddMonCat`.
- the old `CommMonoids.ringsAdditiveCommutative` bypass (`RingCat → AddCommGrpCat → AddCommMonCat`) remains a separate factor at `CommutativeMonoids.lean:111–113`; it is not used on the new cell's right side.

The one-way dependency supports this placement: `ComputationDerivations.lean:7–12` imports `ArithmeticRefinements` and `SemiringPorts`, while the old comparison and cell were removed from `ArithmeticRefinements`; no reverse import was introduced. `validateCell` at `Registry/Semantic.lean:2917–2937` checks that the actual natural-isomorphism endpoints are definitionally the two registered functor composites, so this is not a text-only route assertion. The elaborated identity-components proof is mathematically valid because both routes retain the same underlying carrier and underlying ring-homomorphism map throughout the additive forgetful factors.

### No loss of the older carrier coherence

`CommutativeMonoids.lean:144–152` still defines `ringsAdditiveMonoidCarrierCell`, and its registration remains at **lines 215–222** as `cell.rings.additive_monoid_carrier`. Thus the repair preserves the old set-carrier comparison instead of discarding it with the weaker additive-monoid cell. Searches found one `ringAdditiveMonoidComparison`, one normalized `cell.rings.additive_monoid.routes`, and one registered `FunctorId.ringsSemiring`; the former bypassing cell is absent from `ArithmeticRefinements`.

**Closure:** blocker 1 is cured semantically, with no weakened cell, duplicate port, or lost carrier comparison.

## Earlier blocker 2 — the acceptance test is imported and actually gated

- `LeanCategories/Catalogue.lean:120` adds exactly `public import LeanCategories.Catalogue.Registry.OperationBindingTests` after the production imports. The production cell is independently defined and registered in `ComputationDerivations`; the test import is not a substitute for that semantic row.
- `OperationBindingTests.lean:173–182` finds the actual current cell, calls `validateCell state additiveMonoidCell`, requires the exact direct left route at 176–178 and the exact new three-factor semiring right route at 179–182. The old expected `ringsAdditiveCommutative` right route and its old error text are absent.
- The full test diff strengthens coverage without deleting the original binding checks. It also checks exact owners/routes, re-runs `validateOperation` on the real rows, checks cells and structural reachability, rejects structural additive-to-multiplicative leakage, validates both pullback projections, and retains the independent integer computation at 200–204.
- `results/issue-193-t005-final-just-test.log:3697` explicitly **BUILDS** `LeanCategories.Catalogue.Registry.OperationBindingTests` (825 ms), followed by its warnings, then `Catalogue` and `LeanCategories`. It is replayed at lines 7233, 55893, and 104607 and its object is built at 149800. This establishes inclusion in the actual gate closure, not inference from an import line.
- No old green run lacking this module is being reused for this verdict. The complete new gate, below, ran after both corrections.

**Closure:** blocker 2 is cured in import topology, test semantics, and demonstrated gate execution.

## Focused red/green evidence and test quality

- The genuine focused route red is `results/issue-193-t005-f01-route-red.log:1532–1537`: dependency build succeeds (6149 jobs), direct elaboration then fails at `OperationBindingTests.lean:50:0` with **“the cell does not compare the route through the semiring”**, and exits 1. `.meta` records the exact focused `just loop LeanCategories/Catalogue/Registry/OperationBindingTests.lean`, terminal status 1; `.time` records 2.17 s and exit 1. `git diff b1b604bc..cf3256c8` shows the acceptance assertion changing from the old bypass to the required route before the production correction. This is a semantic red, not an import/typo failure.
- The post-fix focused green, `results/issue-193-t005-acceptance-green.log:1527–1536`, builds `ArithmeticRefinements` and the new `ComputationDerivations`, reports `Build completed successfully (6149 jobs)`, performs direct test elaboration, and exits 0; `.time` is 3.47 s, status 0. Its outer metadata still names parent `b1b604bc` because the fix was then uncommitted; that corrected source is exactly what `cf3256c8` banks, and the subsequent full gate is explicitly at `cf3256c8`, eliminating any reliance on that metadata label alone.
- The two retained ownership-red logs fail on intermediate identifier/signature diagnostics (`ArithmeticRefinements.lean:106` and missing `FunctorId.ringsSemiring`), terminal status 1. They document why the owner was rehomed; I do not count them as semantic regression evidence. The final focused green and full gate use the repaired owner.
- Additional relevant checks are substantive: `.tmp/t005-binding-red.log:8` fails for the missing `op.magmas.mul` binding, and `.tmp/t005-wrong-family-rejected.log:8` rejects a wrong nullary/binary family with the validator's morphism-family type error. The current validator and exact route tests remain in production rather than these probes being used as replacement acceptance.
- The integer assertion proves `2 * 3 = 6` through `MonoidOperations.mul (ringsMultiplicative.obj ringIntegers)` by a direct independent arithmetic computation. Together with the checked whole-family refinements, this meets the named $\mathbb Z$ acceptance rather than merely asserting that a row exists.

## Remaining T005 semantic obligations

### Generating owners and whole-family restrictions

- `MagmaOperations.lean:27–43` defines multiplication/addition on actual bundled `MagmaCat`/`AddMagmaCat`, with `map_mul`/`map_add` naturality. Lines **49–55** register the two unrefined owners `op.magmas.mul` and `op.additive_magmas.add`.
- `MonoidOperations.lean:46–78` gives genuine monoid multiplication, unit and natural power, plus the whole-family magma restriction; lines **84–99** register `op.monoids.mul` as refined, and unrefined `op.monoids.pow`/`op.monoids.one`. `AdditiveOperations.lean:59–87` defines the genuine additive-magma restriction, additive-monoid addition/zero, and additive-group negation; rows at **140–156** put zero and negation at their proper owners. `Units.lean:550–552` retains `op.groups.inverse` at groups.
- `ArithmeticRefinements.lean:29–101` proves whole-family equalities for semiring/ring multiplication and addition, semiring/ring powers (object **and exponent**), ring negation, additive-group addition/zero, module zero, and scalar action. Registry rows at **109–214** attach these as `refines` restrictions of direct, otherwise unrefined owners along explicit structural routes. `totalScalarAction` at **91–96** uses the total object's own `X.base`, `X.fiber`, and `X.fiber.smul`, not a fixed ambient ring; fixed-fibre agreement at 99–101 uses the actual fibre inclusion.

### Structural graph and operation boundaries

- `Ports.lean:82–88` uses actual `forget₂ AddMonCat AddSemigrp` and `forget₂ AddSemigrp AddMagmaCat`; rows at 157–169 are structural. `CatalogueRegistration.lean:63–77,198–206` supplies and registers the actual additive-magma forgetful functor to sets. `SemiringPorts.lean:41–49` supplies the genuine multiplicative monoid and additive commutative monoid projections, with structural rows at 86–102.
- `AdditiveOperations.lean:121–147,158–166` compares the direct additive-monoid carrier with the new three-step chain to sets. `SemiringPorts.lean:72–79,104–113` compares the additive chain with the direct semiring carrier. These are carrier coherences, not identifications of addition with multiplication.
- `Ports.lean:139–143` marks `fun.additive_groups.to_groups` `structural := false`. `OperationBindingTests.lean:139–171` positively requires both additive categories to reach sets and checks that no structural route from additive groups reaches magmas, semigroups, monoids, or groups. `LinearAlgebra.lean:401–411` now routes vector carriers through the genuine additive chain rather than the old multiplicative renaming route.
- Additive-group negation is the real `Neg.neg` map (`AdditiveOperations.lean:73–80`), and `op.rings.neg` refines it through `ringsAdditive` with a whole-family `rfl` theorem (`ArithmeticRefinements.lean:69–71,164–169`). The test checks the exact owner/route at 100–104.
- Both `cat.magmaswithtwooperations` projections are structural and arise from the **real categorical pullback**: `Exceptional/Mathlib.lean:47–62` constructs `CategoricalPullback magmaForget additiveMagmaForget`, `π₁`, `π₂`, and uses the pullback's actual `x.iso`/`f.w` for their carrier comparison. `Exceptional/CatalogueRegistration.lean:93–118` registers both projections structurally and registers that comparison; the old opaque multiplicative/additive ports are removed. The tests check both actual endpoints and structural route edges at 184–193.

### Validator integrity

`Registry/Semantic.lean:2675–2733` still validates the actual operation declaration and structural route. In particular:

- `routeFunctor` is applied to the comparison's actual object at 2717–2724;
- `restricted` is the full child operation family at 2725;
- `general` is constructed from the base declaration with **exactly the object-through-tail parameter slice**, replacing the object by its route image and preserving trailing exponent arguments at 2726–2727;
- morphism-family types must agree at 2728–2729;
- the supplied comparison must still have exactly `Eq restricted general` as its proposition at 2730–2733.

Child-only leading parameters, such as the scalar ring on a fixed module fibre, are removed from the base application while the routed module/total object is retained. This fixes parameter orientation without a fixed-ring shortcut, Boolean equality check, or syntax-only comparison.

## New complete phase-gate evidence

`results/issue-193-t005-final-just-test-meta.log` records revision **`cf3256c82f0c4a9bca655fae606abb72810cca6b`**, the locked `scripts/build-timing.sh --log just test` command, and terminal status 0. `.time` records **42.87 s and exit 0**. The full log has 149813 lines and no `error:`, fatal, or panic line. Direct checked boundaries are:

- main build success, **8429 jobs**, at line 3764/status 0 at 3766;
- no-sorry scan, “No sorry declarations in tracked Lean sources,” at 3767–3768;
- `VacuityAudit` success, **13070 jobs**, at 52426/status 0 at 52428;
- `MathlibLintAudit`, zero found errors through 101139, success **13072 jobs** at 101140/status 0 at 101142;
- the independent no-sorry, default-target unused-variable, and axiom phases all have status 0; `AxiomAuditMain` and its executable build at 149806–149807, followed by status 0 at 149809. The last three aggregate statuses at 149809, 149811, and 149813 are all 0.

All seven new `cf3256c8` timing `.log`/`.tsv` pairs are tracked. Their inputs identify `just test`, the no-sorry script, main Lake target, `VacuityAudit`, `MathlibLintAudit`, the default-target unused-variable check, and `lake exe lean-categories-axiom-audit`; each phase log ends `build-timing: exit status 0`. These establish gate coverage, while the mathematical conclusions above rest on the source and semantics, not on green counts. Current `df -h` reports **34 GiB available** on the project filesystem. No source changed between that gate input and the named evidence checkpoint.

The contribution adds no `sorry`, `axiom`, `admit`, `native_decide`, `set_option`, `nolint`, unsafe implementation escape, proof suppression, or requirement/policy change in the Lean diff. Existing `set_option linter.checkUnivs false` in `Exceptional/Mathlib.lean` is unchanged context, not a new suppression. Test warnings are visible in the gate rather than hidden.

## Attribution, checkpoint, and publication state

The review includes earlier implementation and evidence commits `a599b872`, `013a76ca`, `8117bc31`, `76826fd6`, `6f0dd6a9`, `2066aa99`, `044a7428`, `04c0e66e`, failed post-repair gate `1c7eecfe`, earlier gate `311e6b71`, rejected review `47f9f0bb`, route-red `b1b604bc`, semantic/import repair `cf3256c8`, and corrected evidence checkpoint `05c3ea73`. Forward merges `f8dad995`, `1de4eb0a`, `e4b2745d`, `386d1811`, and `27f98511` carried other work; starting at the published base avoids charging already-published root repairs to T005 again.

The named checkpoint `05c3ea73` has parent `cf3256c8`, author and committer **`OpenmathOS moonshotai/kimi-k3.1-pro <noreply@openmathmodel.org>`**, and sole trailer **`Co-Authored-By: OpenmathOS <moonshotai/kimi-k3.1-pro>`**. No amend or additional trailer is needed.

The head is not contained in connected `omm/main`, the T005 checkbox remains unchecked in the reviewed task file, and the public issue API reports **#193 open**. This review changes none of that.

## Conclusion

The old semiring-bypass cell and the old missing-test-import blocker are both fully repaired. The complete corrected contribution preserves the generating owners, whole-family equalities, genuine structural functors/pullback coherence, validator proof burden, independent test assertions, and required full-gate coverage. I found no remaining T005 defect or unreviewed production change on the named head, so the technically justified review verdict is **`aligned`**.

**This verdict does not publish T005, merge or push any commit, close #193, mark T005 complete, or advance the workflow.**
