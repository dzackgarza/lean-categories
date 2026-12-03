# Independent final T005 delivery review

**Verdict: `tasks_appended`**

**Reviewer:** fresh non-author reviewer, native Spec Kit run `4b2bbb6d`, swarm `smx7x00ir/m1`.

## Review boundary

- Comparison base: `c634b04243b0a4a5f5bedd5e9548d049c1823017`.
- Reviewed head: `311e6b71e11dd57d64f00d31f0e5b14800455fdf`.
- Gate input: `27f98511f1a25160db853c7ba0dbb0ebc332ac17`.
- The source diff is 18 Lean files, 837 insertions and 111 deletions. I also inspected the original non-merge sequence `a599b872`, `013a76ca`, `8117bc31`, `76826fd6`, `6f0dd6a9`, `2066aa99`, `044a7428`, `04c0e66e`, the forward-merges through `27f98511`, early/current tests and evidence, and the current worktree status. All three of `a599b872`, `04c0e66e`, and the connected-main base are ancestors of the reviewed head.
- `git diff 27f98511..311e6b71 -- LeanCategories LeanCategories.lean lake-manifest.json lakefile.toml lean-toolchain` is empty. The later checkpoint changes only 14 build-timing files and four named preflight/gate evidence files. There are no manifest, toolchain, specification, task, policy, script, or configuration changes in `c634b042..311e6b71`.
- Current status is `wt001-t005...omm/main [ahead 15]`; `311e6b71` is not an ancestor of connected main `c634b042`. The remaining untracked paths are retained test/timing logs, not source edits. The public issue API reports #193 `state: open`.
- The checkpoint author and committer are `OpenmathOS moonshotai/kimi-k3.1-pro <noreply@openmathmodel.org>`, and its sole displayed trailer is exactly `Co-Authored-By: OpenmathOS <moonshotai/kimi-k3.1-pro>`.
- I read the governing workflow and review procedure, repository/global instructions, constitution and contribution policies, issue #193, feature spec/plan/research D1/tasks/data model, mathematical source guidance, test-guidelines and applicable references, and the three Frontier skills. Prior reviews and commit prose were used only as leads. I did not run Lean, tests, builds, gates, publication, issue mutation, or workflow mutation.

## Outstanding obligations

### T005-F01 — BLOCKER: the required direct-versus-through-semiring comparison is absent

**Owner:** the T005 implementing author, at the planned comparison owner in `Catalogue/Semantics/Algebra/ComputationDerivations.lean` (with supporting rows/tests as needed).

The assignment explicitly requires a genuine comparison between the direct ring additive carrier and the route through semiring. The task also requires `cell.rings.additive_monoid.routes` at `specs/001-catalogue-inputs-for-the-cas/tasks.md:105-106`, and constitution M6 requires parallel structural routes to be identified by a cell, not by registration order.

The current declaration does something else:

- `LeanCategories/Catalogue/Semantics/Algebra/ArithmeticRefinements.lean:103-108` compares the direct additive-group route with `CommMonoids.ringsAdditiveCommutative` followed by the additive-monoid forgetful functor.
- `LeanCategories/Catalogue/Semantics/Algebra/CommutativeMonoids.lean:111-113` defines that right-hand functor as `forget₂ RingCat AddCommGrpCat ⋙ forget₂ AddCommGrpCat AddCommMonCat`. It bypasses `SemiRingCat`.
- The actual through-semiring factors already exist separately: `ComputationDerivations.lean:50-52` is `RingCat → SemiRingCat`, `SemiringPorts.lean:45-48` is `SemiRingCat → AddCommMonCat`, and `CommutativeMonoids.lean:102-105` is `AddCommMonCat → AddMonCat`. No registered cell compares the direct additive route with this composite at additive monoids.
- `OperationBindingTests.lean:173-181` explicitly expects the bypassing `ringsAdditiveCommutative` route. Thus the green test validates the wrong pair for this obligation and cannot detect the missing semiring factor.

The existing natural isomorphism is valid for its stated endpoints, but those endpoints do not satisfy the required comparison.

**Concrete correction:** make `cell.rings.additive_monoid.routes` compare the direct route with exactly

```text
#[.functor FunctorId.ringsSemiring,
  .functor FunctorId.semiringsAdditiveCommutativeMonoid,
  .functor FunctorId.additiveCommutativeMonoidsAdditiveMonoid]
```

and prove the natural isomorphism between those actual functor composites. Preserve a single registration of the ring-to-semiring port; the comparison can live at the planned derivation owner or the port can be rehomed to avoid an import cycle. Update `OperationBindingTests.lean:173-181` to require this exact route and call `validateCell` on it. Preserve or add whatever comparison is needed for the older direct additive-commutative route rather than deleting that mathematical coherence. Recheck the affected implementation and test acceptance after the correction.

### T005-F02 — BLOCKER: `OperationBindingTests` is outside the `just test` import closure

**Owner:** the T005 implementing author, at `LeanCategories/Catalogue.lean` (or the repository's equivalent test aggregate) and the required acceptance evidence.

- `git grep OperationBindingTests HEAD -- LeanCategories` returns no import. The only references are the feature plan/tasks and the test file itself. In particular, `Catalogue.lean:90` imports `ComputationDerivations` but never imports the test, and `All.lean:350-352` adds only the three production modules.
- The complete 156066-line final gate and its seven timing logs contain no occurrence of `OperationBindingTests`. By contrast, the same log visibly replays/builds `LimitShapeNameTests` (for example lines 1402 and 152343), demonstrating that imported catalogue tests are named in this evidence.
- `specs/001-catalogue-inputs-for-the-cas/spec.md:747-750` (FR-052) requires every catalogue test module to be elaborated by `just test`. T005 names this file as its acceptance at `tasks.md:111-114`.
- `results/issue-193-t005-binding.log` and `.time` are useful separate focused evidence (2.43 s), and the test file is unchanged from `2066aa99` through the gate input. They do not establish that `just test` elaborated it.

The missing import already existed at the comparison base, but T005 rewrites this acceptance module and relies on it for the operation semantics newly claimed here. It is therefore inside T005's acceptance contract, not an unrelated historical test cleanup.

**Concrete correction:** publicly import `LeanCategories.Catalogue.Registry.OperationBindingTests` from the catalogue test aggregate, after its production dependencies, and retain successful affected elaboration plus the required phase-gate evidence showing this module actually ran. Do not replace or weaken the current semantic assertions to obtain that result.

## Other substantive checks

These checks support the rest of the implementation; they do not cure the two blockers.

### Owners and operation families

- `MagmaOperations.lean:27-43` uses the actual bundled `MagmaCat`/`AddMagmaCat` operations, with `map_mul`/`map_add` naturality. Its only unrefined binary rows are `op.magmas.mul` and `op.additive_magmas.add` at lines 49-55.
- Unit, zero, inverse, negation and natural power remain at monoids, additive monoids, groups, additive groups and monoids respectively (`MonoidOperations.lean:51-72,93-99`; `AdditiveOperations.lean:66-80,150-156`; `Units.lean:551`).
- Monoid multiplication (`MonoidOperations.lean:74-91`), additive-monoid addition (`AdditiveOperations.lean:82-87,140-148`), and semiring/ring/additive-group/module restrictions (`ArithmeticRefinements.lean:33-101,116-218`) target direct unrefined owners with whole-family `Eq` theorems. Natural-power proofs retain both the object and exponent. The total scalar action uses `X.fiber.smul` at lines 91-101, and its fixed-fibre row refines that owner.
- `Ports.lean:82-89` uses genuine additive forgetful functors; `SemiringPorts.lean:41-49` uses `forget₂ SemiRingCat MonCat` and `forget₂ SemiRingCat AddCommMonCat`. `Ports.lean:140-143` makes `fun.additive_groups.to_groups` non-structural. The tests at `OperationBindingTests.lean:139-171` check the additive chain to sets and the absence of structural routes from additive groups to multiplicative owners.
- The other carrier cells compare set-valued carriers, not addition with multiplication. `AdditiveOperations.lean:116-127`, `SemiringPorts.lean:72-79`, and `Exceptional/Mathlib.lean:58-67` use identity carrier maps or the pullback's actual `x.iso`/`f.w` as appropriate.

### Pullback and validator integrity

- `Exceptional/Mathlib.lean:40-56` constructs `CategoricalPullback magmaForget additiveMagmaForget` and its two projections. `Exceptional/CatalogueRegistration.lean:93-118` registers both as structural functors and registers their carrier comparison. The former opaque two-operation ports are removed. This is the real categorical pullback, not a type-tag substitute.
- `Registry/Semantic.lean:2725-2733` constructs the restricted and transported general operation, checks their morphism-family types, then requires the comparison to have exactly their `Eq` type. It does not replace the proof with a Boolean. The `comparisonArgs.extract objectIndex args.size` construction drops leading child-only parameters while replacing the object and retaining trailing exponents.
- `OperationBindingTests.lean:60-71` re-runs `validateOperation` against the real current state for each refined row and checks the exact structural routes; lines 148-181 call `validateCell` on real carrier/route cells. The early red log fails for the intended missing `op.magmas.mul`; `.tmp/t005-wrong-family-rejected.log` rejects a wrong nullary/binary family with `restricted operations have different morphism families`. The independent integer assertion at lines 199-203 proves `2 * 3 = 6` through the registered monoid multiplication.
- F01 and F02 are coverage/ownership failures in the acceptance, not claims that all test code is decorative.

### Trust, scope and retained gate evidence

- The T005 source diff contains no added `sorry`, `axiom`, `admit`, `native_decide`, `set_option`, `nolint`, unsafe implementation escape, or proof suppression. Existing `native_decide` warnings in `Semantic.lean` are already present verbatim in the comparison base. `results/issue-193-t005-axioms.log` has 75 declaration outcomes; its dependencies are limited to `propext`, `Classical.choice`, and `Quot.sound`.
- The final gate log has exactly 156066 lines. Direct boundaries are: main build 8427 jobs at line 3697/status 0 at 3699; no-sorry at 3700-3701; VacuityAudit 13068 jobs at 52292/status 0 at 52294; MathlibLintAudit 13070 jobs at 100941/status 0 at 100943; and AxiomAuditMain through `[19593/19593]` at 156060 with status 0 at 156062. The last three overall statuses at 156062, 156064 and 156066 are all 0. Every one of the seven retained phase logs also ends `build-timing: exit status 0`; this includes the unused-variable and axiom phases. The outer metadata records `terminal_status: 0`, and `.time` records exit 0 and 3:46.26. I found no hidden error/early-termination line in the full log.
- The preflight records the exact gate-input revision, unchanged dependency checkouts, no active Lean process, and an available lock. The head's parent is `27f98511`, and no production source changed after green. No unrelated implementation repair is charged to T005.
- No new process or validation framework is needed for these findings: F01 is an existing required mathematical cell, and F02 is an existing test-import/acceptance obligation.

## Evidence limitation and publication

The preflight records 35 GiB available before the gate at line 25. The named final log, metadata and `.time` contain no post-gate `df` output; the commit message's “34 GiB” is therefore not an independently retained measurement in those files. I do not use it as a gate premise, and it is not an added acceptance task.

T005 is not published and #193 is not closed. This review does not publish, close, or mark the task complete. The two findings must be corrected at their existing owner before a later independent alignment review.
