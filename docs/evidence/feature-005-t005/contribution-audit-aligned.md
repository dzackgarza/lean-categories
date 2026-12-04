# Independent contribution-alignment audit — lean-categories feature 005 T005 (issue #30)

**Auditor.** Fresh non-author reviewer (swarm member `m1`), not an implementation auditor of the
author's run. Read-only: no source, evidence, task or registry edit; no repair; no publication; no
advance or block of owner-sdd run `57bc8fd0`; no delegated audit.

**Reviewed contribution.**
* Starting revision `d3b693f862cf8d5df64ef088d0eb6355f680fd07` (T004 delivered, T005 open).
* Mathematical candidate `415939798ab58e12643b93cfe73edfdc93d0b982`.
* Delivery package `b649e96a9f2abd0476b31226357b73b6174c94e8`, which is the tip of `omm/main`
  (`git merge-base --is-ancestor b649e96a omm/main` holds; `git rev-list --count
  b649e96a..omm/main` is 0), so the reviewed object is the delivered one.
* Attribution `d3b693f8..b649e96a`: 13 first-parent commits plus merge `6005e678` (29 commits).
  T005-authored Lean: `All.lean` +1, `Registry/ClassifierIdentityTests.lean` +612,
  `Registry/Semantic.lean` +548/−52. Task state: `specs/005.../tasks.md` +4/−1 (T005 only).
  Evidence: `docs/evidence/feature-005-t005/**` (+9,420/−5). Merge integration (other workers,
  not T005-authored): `Semantics/Algebra/RealLimits.lean`, `Semantics/BinderTests.lean` and four
  `CategoryTheory/OneCat` naming repairs, all already on main and taken in by `6005e678`. No root
  edit (`COMPLAINTS.md`, `README.md`, `justfile`, `lean-toolchain`, `lake-manifest.json` untouched);
  the dirty checkout of the primary worktree belongs to another worker and is outside the range.

**Verdict: `aligned`.**

I did not adopt `docs/evidence/feature-005-t005/independent-review-aligned.md` (smx92kzqy). I
re-derived the change set, re-read the governing sources, re-ran the focused acceptance and the
axiom probe at the delivered head, obtained issue #30 comment `5126947443` myself and compared the
fixture corpus entry by entry, and reached the same verdict independently. Where that report is
cited below, its claim was re-checked in the tree or by a run.

## 1. Sources read in full

`~/ai/spec-kit/workflows/README.md` lines 225–402 (Contribution alignment, focused feedback and
evidence reuse, Review procedure) and followed read-only. `.specify/memory/constitution.md` (M1–M13,
E1–E10). `CONTRIBUTING.md` (LC-01–LC-21). `AGENTS.md` (evidence model, role, one-Lean-process,
build-state locality, bank-before-wait). `INTENT.md` §Core invariants, trust boundaries, what must
be impossible, and the API-ownership sections. `specs/005.../spec.md` (FR-006, US1, edge cases),
`plan.md` (Contract F steps 1–7, constitution check, tier definitions), `tasks.md` (T005, execution
order), `data-model.md` (classifier row fields; `total`/`leg` are T009, not T005). Issue #30 and its
comment `5126947443`, fetched from the GitHub API
(`https://api.github.com/repos/dzackgarza/lean-categories/issues/comments/5126947443`).
`test-guidelines/SKILL.md`, `policy-index/SKILL.md`, `policy-index/references/test-proof-rules.md`,
`POLICY.NO_EXACT_STRING_PROOF`, `test-guidelines/references/test-cleanup.md`.
`frontier-simplify/SKILL.md`, `frontier-simplify-audit/SKILL.md`,
`frontier-simplify-review/SKILL.md` (finder/refuter/reproducer method and the portable defect
classes). No governing document is changed by the contribution, so there is no changed-rule
authorization question; the only task-text change is the T005 checkbox and its completion record.

## 2. T005 acceptance, clause by clause

**Structural duplicate refusal (declaration + syntactic host).**
`sameClassifierAndHost` (`Semantic.lean:295-297`) is declaration-name equality plus `sameEndpoint`
on the host, and `sameEndpoint` is `CategoryExpr.syntacticEq` (`:265-266`), the structural
comparison of normalized expressions (`Catalogue/Syntax.lean:334-357`); the row ID is deliberately
excluded. `SemanticState.hasClassifierAndHost` (`:311-313`) is the authored-path predicate,
`persistSemanticEntry` refuses with `duplicate normalized registry classifier/host identity:
{id}` (`:3232-3233`), and `validatePersistedSemanticState` refuses a replayed collision at
`:641-642`; `validateEntries` (`:848-856`) exposes the replay check to consumers and is called by
`Snapshot.lean:88`. This is the required "(semantic declaration, syntactic host)" identity, and it
is enforced on both the authored and the persisted boundary.

**Exact classifier arity 3.** `Classifier {B : Type uB} [AmbientModel B] (C : B)`
(`CategoryTheory/OneCat/Classifier.lean:56-62`) has exactly the three binders; the check is
`result.isAppOfArity ``LeanCategories.Classifier 3` (`Semantic.lean:1599-1602`) and it runs for
every classifier row from `validateSemanticEntry` (`:3128-3131`). The merge `6005e678` kept this
exact check instead of upstream `a4d53dbb`'s head-only `isAppOf`; the choice is stricter, matches
the structure, and every existing row still validates (see §4: the whole `LeanCategories.Catalogue`
umbrella builds). No second, stale one-argument test survives (`:1816` is a different head test used
for carrier presentation, pre-existing and appropriate).

**Fourteen fixtures / eighteen aliases (issue comment `5126947443`).** I compared the comment with
`historicalCollisions` (`ClassifierIdentityTests.lean:373-395`) programmatically: 14 groups, 18
aliases, 18 distinct, no alias/canonical overlap, one fresh realization per group. Thirteen groups
use the comment's own canonical ID; the fourteenth (`withbasis`) uses the existing
`clf.modules_free` as canonical and the comment's two spellings (`clf.modules.with_basis`,
`clf.withbasis`) as aliases. The comment explicitly says the old IDs are "not a mandate to
preserve", and requires one semantic identity at the generating host, so this is a permitted
disposition, not an ID rename; see R1 for the one residual judgment.
`runHistoricalCollision` (`:346-368`) then, per group: requires exactly one canonical classifier
row, registers every old spelling as a `PropertyEntry` aliased to the canonical classifier, checks
the alias is present with that classifier, checks no second `ClassifierEntry` with the old ID
appeared, and finally requires a fresh second spelling of the semantic identity to be refused.
`run_meta` (`:399-404`) fails unless the corpus size is 14 before running all groups.

**Fresh duplicate realizations, so the refusal cannot be masked.** Fourteen witnesses
(`:220-317`, one per group; e.g. `additiveDuplicateRealization` at `:220-226`) give each fresh ID
its own `ClassifierRealization`. This matters: `persistSemanticEntry` validates the declaration
*before* the duplicate check (`:3204-3205`), and `validateClassifierDeclarationRealization` compares
the realization's identifier with the row ID (`:1614-1616`). The first independent review's
masking defect — a duplicate reusing the canonical realization is refused at `:1616` for the wrong
reason — is therefore genuinely repaired, not relabelled. `requireRejectedDuplicate` (`:323-342`)
first asserts positively that the ID is fresh (`:326-327`) and that the classifier/host collision
exists (`:328-329`), then requires the public `addSemanticEntryChecked` refusal message to equal
exactly `duplicate normalized registry classifier/host identity: <fresh ID>` (`:330-341`), so an
unrelated refusal fails the acceptance. The persisted boundary has its own assertion (`:407-416`).

**Missing owners and realizers.** `infinite` (`Semantic.lean:3318-3323`, full subcategory of
infinite types), `finitelyGeneratedMagma` (`:3330-3338`, surjectivity from Mathlib's free magma on
a finite generator set — Sage's `FinitelyGeneratedAsMagma`), `domainOnCommutativeRings`
(`:3340-3345`, `IsDomain` full subcategory, the commutative host `IsDomain` actually requires),
`relativeDimensionOneOverRing` (`:3363-3366` over `:3347-3356`), and
`finitelyGeneratedLambdaBracket` (`:3796-3803` over `:3690-3800`) each come with a typed
realization in the acceptance file (`:79-118`). `HasRelativeDimension` (`:3347-3356`) is Stacks
02NJ: locally of finite type, and every irreducible component of every **nonempty** fibre has
dimension n — verified against the fetched definition text ("all nonempty fibres are
equidimensional of dimension d", under "assume f is locally of finite type").

**Six operation-defined lattice classifiers.** Hosts `FinBddLat` and `FinBddDistLat`
(`Semantic.lean:3408-3413`); `IsLeftModular` (`:3415-3416`, Sage's elementwise identity),
`IsExtremal` (`:3421-3423`, krullDim = number of join-irreducibles = number of
meet-irreducibles), `IsTrim` (`:3430-3432`), `IsJoinSemidistributive`/`IsMeetSemidistributive`/
`IsSemidistributive` (`:3435-3444`), `IsPseudocomplement`/`IsStone` (`:3446-3455`), `IsChainGraded`
(`:3461-3463`); the classifiers `trim`, `stone`, `extremal`, `semidistributive`, `chainGraded`
(`:3463-3485`) and `congruenceUniform` (`:3680-3684` over `ConstructibleByIntervalDoubling`
`:3668-3678`: singleton, interval doubling, order isomorphism — Mühle Thm 2.4's generative
meaning). `IsTrim` is exactly the required shape: extremality plus **one longest maximal
left-modular chain**, `∃ chain : Flag α, Nat.card chain = Order.krullDim α + 1 ∧ ∀ x ∈ chain,
IsLeftModular x`, where `Flag` is Mathlib's maximal chain (`Order/Preorder/Chain.lean:328-334`),
`Nat.card` counts its elements, and `Order.krullDim` counts cover relations, so "longest" is
enforced. It is not the superseded "every element is left-modular" condition.

**Direct-product Day doubling, true finite interval lattice and bounds.** `DayDoubling`
(`Semantic.lean:3494-3497`) is the subtype of `α × Bool` with `(x,false)` iff `x ∈ lowerClosure S`
and `(x,true)` iff `x ∉ lowerClosure S ∨ x ∈ S` — Mühle §2.2's `P^{≤I}` carrier, in the inherited
product order (witnessed by `change x.val ≤ x.val ⊔ y.val` in the instance proofs). `sup`
(`:3579-3604`) is the product join, with carrier closure proved in all four tag cases
(`:3545-3578`); `SemilatticeSup` (`:3603-3614`); `BoundedOrder` (`:3521-3543`, bot in the correct
copy and `le_top`), `Fintype` (`:3616-3617`); `inf` (`:3622-3626`) is the finite join of the Day
poset's lower bounds, and `Lattice` (`:3628-3658`) proves `le_inf`, `inf_le_left`, `inf_le_right`,
so it is a genuine meet and never the ambient product meet (which leaves the carrier); `bundle`
(`:3660-3661`) packages a finite bounded lattice. The lexicographic implementation that the second
review refuted is gone.

**The actual five-point N5.** `N5Lattice` is `DayDoubling (Icc (0,1) (0,1))` in `Fin 2 × Fin 2`
(`ClassifierIdentityTests.lean:511-512`), the diamond doubled at one atom. `n5_carrier` (`:551-565`)
exhausts the carrier by the five named points, `n5_distinct` (`:567-575`) proves all ten
inequalities, `n5_join` (`:577-586`) proves `2 ⊔ 1 = 4`, `n5_meet` (`:588-597`) proves `3 ⊓ 1 = 0`,
and `n5_short_not_leftModular` (`:599-607`) proves the off-chain point fails left modularity at
`y = 2 ≤ z = 3` with the two sides `4 ⊓ 3 = 3` and `2 ⊔ 0 = 2`; `n5_not_universally_leftModular`
(`:609-610`) is the universal failure. I checked the carrier and order by hand: the five points,
covers `0<1`, `0<2<3`, `1<4`, `3<4`, are Sage's `PentagonPoset`; the join, meet and witness values
are correct.

**The three-chain oracle is not a pentagon.** `chainThree_dayDoubling_*`
(`ClassifierIdentityTests.lean:441-510`) proves the carrier of `Icc 0 1` in `Fin 3` is exactly the
five points, the two middle points are incomparable, the five order/operation facts, and the ten
distinctness facts. It is the down-set lattice of `x < z, y < z` — distributive and a genuine
non-chain — and the docstring says so, with `∅ = (0,false)` and `{x,y,z} = (2,true)`. It is **not**
`PentagonPoset` (unique coatom versus two; distributive versus not), and the file no longer calls it
one or claims an adjoined bottom. The pentagon fixture is the doubled diamond above.

**Lambda-bracket host.** `LambdaBracketAlgebra` (`Semantic.lean:3690-3703`) has a translation and
finitely supported bilinear n-products with exactly the four sesquilinearity coefficient equations.
I derived the coefficient identities: they are precisely `[Ta_λ b] = -λ[a_λ b]` and
`[a_λ Tb] = (T + λ)[a_λ b]`, and skew-symmetry/Jacobi are absent, which belongs to the stronger
Lie-conformal refinement; Sage's `LambdaBracketAlgebras` is the abstract base of that refinement.
`IsFinitelyGenerated` (`:3783-3784`) closes a finite generator set under all operations (Sage's
`FinitelyGeneratedAsLambdaBracketAlgebra`), not under an R[T]-module-only specialization.

No acceptance clause of FR-006/tasks.md T005/issue comment `5126947443` is missing, and no extra
gate was invented. The IsTrim-N5 proof is not required by the assignment and is not demanded here.

## 3. Test-quality review (test-guidelines + policy index + cleanup guidance)

Every introduced assertion is at the registry's public boundary or is a mathematical theorem:
* registration of each canonical classifier, the two hosts, the six lattice classifiers and the
  five owners (`ClassifierIdentityTests.lean:159-218`) — the registrations are the acceptance for
  the definitions being well-formed at the owner, and the whole file fails if any registration is
  refused;
* alias registration and non-duplication (`:346-368`) — positive: alias present with its canonical
  classifier; negative: no second classifier row;
* structural-refusal assertions (`:323-342`) — a positive collision premise plus an exact refusal
  reason plus the fresh-ID premise, so neither "accepts everything" nor "refuses everything"
  passes; the always-true predicate is also excluded by the six fresh classifier registrations
  earlier in the file, and the always-false predicate by the collision premise;
* replay refusal (`:407-416`) plus the positive control that the real snapshot passes
  `validatePersistedSemanticState` (`SnapshotTests.lean:52`, re-run green in §4);
* mathematical oracles: the Day/N5 theorems are true assertions at the definitions with published
  references (Mühle §2.2, Sage `PentagonPoset`), not restatements of implementation quirks.

No test can pass via the masking defect the first review found: the declaration validator runs
first (`Semantic.lean:3204-3205`), its realization-identifier error is at `:1614-1616`, and the
exact-message assertion at `ClassifierIdentityTests.lean:334-341` rejects that error. I found no
mock, stub, skip, tautology, helper-only or content-free assertion, and no dependency-owned check.
The retention/cleanup guidance applies: the contribution rewrites and strengthens one acceptance
file (the 193f7afa/ac6c82f1 repairs are comment-only) and deletes no test; the retained tests keep
their proof burden. Residual test-quality observations are listed as R2–R6 and are not unmet T005
obligations.

## 4. Evidence audit (raw logs, axiom reports, forbidden devices)

* **Focused acceptance, re-run by me at `b649e96a`** with the repository's own
  `just test-file LeanCategories/Catalogue/Registry/ClassifierIdentityTests.lean` and the pinned
  `leanprover/lean4:v4.37.0-rc1` (`scripts/lean-toolchain-bin.sh`; `/opt/lean` 4.33.1 never used):
  `Build completed successfully (7432 jobs)`, exit 0. The module olean was current, so I also
  elaborated it from source (`lake env lean -DrelaxedAutoImplicit=false
  -Dweak.linter.mathlibStandardSet=true …`): exit 0, 1.3 s, only the pre-existing module-header
  style warning. That run executes every `run_meta` assertion and every registration. My output is
  identical to the recorded `logs/aligned-fresh-elaboration.log`.
* **Affected existing check, re-run by me:** `just test-file
  LeanCategories/Catalogue/Registry/SnapshotTests.lean` at `b649e96a`. The default 60 s bound cut
  it at 8031/8042; with a stated 600 s bound (LEAN_TEST_TIMEOUT) it completed: `8042 jobs`, exit 0.
  This is the positive control for the new whole-state duplicate check: the real snapshot still
  passes `validatePersistedSemanticState`, and it also confirms the whole `LeanCategories.Catalogue`
  umbrella (including the merge-integration files) elaborated at the delivered head.
* **Axiom reports.** I parsed `docs/evidence/feature-005-t005/axioms.txt`: 112 entries, 112 unique
  names, **14 axiom-free** and **98** whose lists are drawn only from `propext`,
  `Classical.choice`, `Quot.sound` (subsets included); no `sorryAx`, `Lean.ofReduceBool`,
  `Lean.trustCompiler` or project axiom. The committed probe has exactly 112 `#print axioms`
  commands, and I re-ran it at `b649e96a` with the pinned toolchain: exit 0 and output
  **byte-identical** to `axioms.txt` (and to `logs/aligned-axioms-rerun.txt`).
* **Forbidden devices in the contributed work.** No `sorry`, no added `native_decide` (14 before
  and 14 after, all pre-existing `example`s), no `set_option`/linter suppression, no `axiom`
  declaration in the added Lean lines; `omit` is used only to scope unused section instances.
  `All.lean` imports the new test module; `Catalogue.lean` is untouched.
* **Raw log provenance.** The committed logs carry run metadata (revision, toolchain 4.37.0-rc1,
  Mathlib `7b706cc6`, input, exit status) and real build output. The repaired-cycle logs
  (`semantic-trim-repair.log` 5744 jobs exit 0 at 4053242e, `classifier-identity-final.log` 7432
  jobs exit 0 at 193f7afa, `pentagon-before-repair.log` exit 1 at 1b8a87ce) are consistent with
  their commit messages. The red pentagon log was taken against an uncommitted oracle, as the
  README states; the red input is therefore not reconstructible from the checksum alone (R5).
* **Evidence reuse.** `git diff --name-only 41593979 b649e96a -- LeanCategories` is empty; the
  delivery commit changed only `docs/evidence/feature-005-t005/**` and the T005 checkbox. The
  review at 41593979 therefore covers the delivered Lean contribution, and the focused logs remain
  valid under the evidence rule. I nonetheless reproduced the acceptance and the axiom probe myself.

## 5. Frontier review (frontier-simplify, -audit, -review)

**Actual product versus inherited process.** The product is 1,161 added Lean lines (definitions,
the structural check, and one acceptance module). The evidence directory adds 9,420 lines, mainly
logs and preserved review reports; the repository constitution requires durable logs and timing
records (E6, E7), and the workflow requires evidence at its existing owner, so this is
owner-selected infrastructure, not invented gates. No new validator, resolver, gate, approval
flow, traceability matrix or readiness state machine is introduced; the one new check
(`duplicateClassifierAndHost`) is product behaviour of the registry (FR-006), not machinery about
the work. No pinned inventory that unrelated work invalidates is added: the 14/18/112 counts are
revision-tied evidence of a closed corpus, and the tasks.md completion record is the M11 completion
state. The five review rounds and the one exhausted run were driven by genuine mathematical and
label defects (masked test, lexicographic doubling, over-strong trim, two wrong labels), not by the
run's own tooling; I found no self-refusal or loop commit. Nothing here should be cut. The only
reduction I would consider — retiring the superseded pre-repair logs — conflicts with the
workflow's preservation rule and is not a T005 finding.

**Source-first defect/refutation.** I applied the review method to this candidate: candidate
defects were the `withbasis` canonical choice (R1), the exact-message/`try`/`catch` refusal test
(R2), the replay test's unspecific `.error _` (R3), the un-read alias receiver (R4), the
unreconstructible red input (R5), and unexercised classifier formulas (R6). Each was checked at its
most direct authority (the issue text, the production validator order, the `SnapshotTests` positive
control, `validateProperty`, the log metadata, the definitions) and refuted or downgraded to a
non-blocking residual with its closure condition. No confirmed blocker remains.

## 6. Residuals (non-blocking, recorded so the next agent does not re-derive them)

* **R1 `withbasis` canonical.** `clf.modules_free` (`Module.Free`) is the canonical row and both
  comment spellings are aliases. The comment disclaims the old IDs and asks for the lowest
  mathematical host; "admits a basis" is exactly freeness for modules. If the historical spelling
  is judged to have been a *structure* classifier (chosen basis) rather than the free-module
  *property*, a separate structure classifier would be needed. The available sources do not
  establish that; record the judgment in the evidence owner if wanted.
* **R2 exact-message refusal assertion.** `ClassifierIdentityTests.lean:334-341` compares the
  rendered refusal text, and `:330-341` uses `try`/`catch` (the shapes `[LA-STRING]` and the
  try/catch ban name). At this boundary `addSemanticEntryChecked` exposes no structured duplicate
  error (only `LimitObjectNameError` is structured), so the reason is observable only as the
  message; replacing it by "any error" would restore the masking defect the first review found.
  The assertion carries the proof burden. A structured error variant is a sensible later API
  change, not a T005 obligation.
* **R3 replay assertion.** `:410-415` requires `.error _`, not the structural message. The positive
  control is `SnapshotTests.lean:52` (re-run green), so an always-error validator cannot pass the
  suite.
* **R4 alias receiver.** `runHistoricalCollision` checks the alias's classifier but not the stored
  `receiver`; `validateProperty` (`Semantic.lean:1991-1999`) does require it to be registered with
  a route to the host.
* **R5 red input.** The pentagon red log's exact uncommitted input is unrecoverable; the repaired
  test's red-before-fix is argued statically from the validator order
  (`Semantic.lean:3204-3205`, `:1614-1616`), not from a preserved red run.
* **R6 classifier exercise.** The six lattice classifiers are exercised by registration plus the
  N5/chain oracles; no per-classifier membership oracle (for example `IsTrim N5`) is present, and
  the assignment makes that optional.

## 7. What I did not verify

No whole-library `just test` and no whole-`LeanCategories.All` elaboration: not required at this
task boundary. No Sage installation is available; the finite poset facts were checked by hand and
against the committed independent enumeration, and by the Lean theorems. The merge-integration
files from other workers were read at diff level and compiled through the Catalogue umbrella, but
their own semantics were not re-reviewed here (they are already on main). I did not run the
author's earlier repair-cycle logs (their inputs are historical); I re-ran the delivered acceptance
and the delivered axiom probe instead.

## 8. Verdict

`aligned`. At `b649e96a` (Lean identical to `41593979`) the complete attributable T005 contribution
meets FR-006, tasks.md T005 and issue #30 comment `5126947443`: one structural classifier/host
identity per host with a real authored and replayed refusal, exact arity-three declaration
checking, the fourteen fixtures and eighteen aliases, fresh realizations so the refusal cannot be
masked, the five missing owners with realizers, the six operation-defined lattice classifiers with
`IsTrim` as extremality plus one longest left-modular maximal chain, the direct-product finite
interval `DayDoubling` with real lattice and bounds, and the genuine five-point N5 with its
join/meet/non-left-modular witness; the three-chain oracle is correctly the distributive non-chain.
The focused acceptance and the 112 standard-axiom reports reproduce, and no forbidden device is
introduced. The residuals above are observations, not open obligations.
