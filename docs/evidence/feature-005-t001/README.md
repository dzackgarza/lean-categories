# Feature 005 T001 — classifier ambient model, property classifier, inverse counterexample

Evidence for `specs/005-catalogue-foundation-and-release/tasks.md` T001 (lean-categories#30,
FR-001, FR-002, research D1–D3). The issue itself cannot be commented on through this session's
GitHub connector, so this file is the durable record; its content is what #30 should carry.

## Request and starting revision

The exact request: implement feature 005 **T001 only** from published `main`; keep T002–T005 and
#30 open; and satisfy the functional obligation

> Give `Classifier` a model-independent ambient higher-category interface whose objects,
> 1-morphisms and 2-cells do not fix `CategoryTheory.Cat`; supply the strict 2-category of Mathlib
> categories as its first realization. A classifier remains a bare 1-morphism `p_A : C.A → C`.
> Property, structure and stuff are cumulative truncation classes of the classifying fibre, with
> full faithfulness and faithfulness as the strict shadows. Make `PropertyClassifier` a
> definitional abbreviation over `Classifier`, not a parallel primitive. Its strict-model
> characterization includes full, faithful and repleteness/closure of the essential image under
> isomorphisms. Prove `Classifier.ofProperty P` satisfies it by a theorem rather than storing the
> conclusion as an unjustified field. Acceptance is a new
> `CategoryTheory/OneCat/ClassifierTests.lean`: the commutativity classifier of magmas is a
> property classifier; the forgetful functor of unital magmas with inverse is faithful and not
> full, using the D3 counterexample `A = {1,x}`, `B = {1,y,z}`, `x ↦ y`.

| Item | Value |
| --- | --- |
| Starting revision | `6fc0a7de1d9d90849a682cf7097f34cb8d9eab54` (`docs: accept complete T005 contribution after corrected review`) |
| Verified remote tip | `git ls-remote omm main` → `6fc0a7de1d9d90849a682cf7097f34cb8d9eab54` |
| Worktree | `.scratch/wt005-t001`, branch `wt005-t001`, created from the starting revision |
| Toolchain / Mathlib | `leanprover/lean4:v4.37.0-rc1` / `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd` |
| Spec Kit run | `speckit-flow start feature-005-t001-issue-30` → owner-sdd run `bbf0b5ee`; stages `intake` (route `analyze`), `analyze` (`consistent`), `execute` |
| Pre-existing changes | none in the worktree at creation; the shared host checkout's dirty tree (`86bd5171` + other chats' edits) was not read for the change and not touched |

## LC-09 / Contract F step 2 — search before authoring

Queries, surfaces and hits. Mathlib was read at the pinned revision in the worktree's own
`.lake/packages/mathlib` checkout.

| Query | Surface | Hit |
| --- | --- | --- |
| `rg 'def essImage' Mathlib/CategoryTheory` | Mathlib | `CategoryTheory/EssentialImage.lean`: `Functor.essImage` (`ObjectProperty`), `isoClosure_eq_essImage`, `instance : F.essImage.IsClosedUnderIsomorphisms`, `toEssImage` |
| `rg 'IsClosedUnderIsomorphisms'` | Mathlib | `CategoryTheory/ObjectProperty/ClosedUnderIsomorphisms.lean`: the class, `prop_of_iso`, `isoClosure`, `map`/`inverseImage` instances — the owner the reuse comment names |
| `rg 'class Full\|class Faithful\|preimageIso'` | Mathlib | `CategoryTheory/Functor/FullyFaithful.lean:45,52,113` — the owner for fully faithful functors; `F.preimageIso : F.obj X ≅ F.obj Y → X ≅ Y` is the (−1)-truncation proof |
| `rg 'class Bicategory\|Bicategory Cat'` | Mathlib | `CategoryTheory/Bicategory/Basic.lean:61` (`Bicategory` extends `CategoryStruct`, so objects, 1-morphisms and 2-cells are its data); `Category/Cat.lean:217` `instance bicategory : Bicategory Cat`, `:230` `bicategory.strict`, with `Cat.Hom` (functors) and `Cat.Hom₂` (natural transformations) |
| `rg 'IsClosedUnderIsomorphisms\|essImage\|IsReplete\|replete'` | this repository | `CategoryTheory/ObjectProperty.lean` extends the same Mathlib owner (`isClosedUnderIsomorphisms_of_containsZero`, `essSurj_lift_iff`, `congrFullSubcategory_*`); also `Algebra/Category/ModuleCat/Sheaf/LocallyFree.lean`, `Schemes/Properties.lean`, `Algebra/MetrizedK0DeterminantData.lean`, `CategoryTheory/Monoidal/Rigid/DualFunctor.lean`. None states a classifier-level property/structure shadow, so nothing was ported: the missing piece is the interface itself. |
| `rg 'PropertyClassifier\|StructureClassifier'` | this repository | `CategoryTheory/OneCat/Classifier.lean` (the definition), `Catalogue/Registry/Semantic.lean:1785-1788,1957-1960` (registry normalization), `Lattices/Valued/BilRefinements.lean:50,58` (users). No other primitive existed. |
| `rg 'property classifier'`, `rg 'classifier'` | `corpus/`, `FOUNDATIONS.md` | The term is defined only in `FOUNDATIONS.md` (115 occurrences): Def. 4.5, 5.1, 6.1–6.4, 12.1; Conv. 64.1, 64.4; Rem. 65.1 |
| web: "Lean Mathlib property classifier / structure classifier / replete essential image" (ceramic), "nLab stuff structure property classifier" (ceramic), "nLab stuff structure property classifier faithful replete" (linkup) | broader ecosystem | The Lean-phrased queries returned no result; the nLab hits do exist: *stuff, structure, property* (fully faithful = forgets only properties; faithful = forgets at most structure; pseudomonic = property-like structure), *full and faithful functor* (any ff functor presents its domain as a full subcategory), and the nForum note that a structure inclusion must be a replete subcategory. No ecosystem library defines this interface under the name `Classifier`. |

## Decisions taken

1. **The ambient model is Mathlib's `Bicategory`** (`Universes.lean:46`, `AmbientModel B :=
   Bicategory B`), so objects, 1-morphisms and 2-cells are the owner's data and no interface type
   mentions `Cat` (`Classifier.lean:56`: `Classifier {B} [AmbientModel B] (C : B)`). The first
   realization is `Cat` (`Universes.lean:54`, `strictModelOfCategories`), whose 2-cells are the
   natural transformations of `Cat.Hom₂`. `data-model.md`'s `model : AmbientModel` is realized as
   the instance parameter rather than a field: a field would duplicate the binder (M7), and
   `total`/`forget` live in it as the record requires.
2. **`PropertyClassifier` is an abbreviation** over `Classifier` (`Classifier.lean:132`:
   `{A : Classifier C // A.IsProperty}`), `StructureClassifier` likewise (`:136`), and
   `Classifier.ofProperty_isProperty` (`:121`) is the theorem that `Classifier.ofProperty P` is
   one; `PropertyClassifier.ofProperty` builds the pair. `Lattices/Valued/BilRefinements.lean`
   now constructs its property classifiers through that theorem instead of storing `full` and
   `faithful` fields.
3. **The truncation classes are the shadows plus their fibre theorems**, cumulatively
   (`Classifier.lean:83,88,93,95,98`): `IsProperty` = full ∧ faithful ∧ replete; `IsStructure` =
   faithful; `IsStuff` = no condition; `IsProperty → IsStructure → IsStuff`. At the fibre,
   `isoOfIsProperty` (`:105`) makes the fibre over one object a truth value and
   `eq_of_isStructure` (`:114`) makes it a preorder.
4. **Repleteness as recorded** (`IsReplete`, `Classifier.lean:77`): `(Functor.essImage forget)
   .IsClosedUnderIsomorphisms`, exactly as `data-model.md` and research D2 state. Recorded
   observation, not silently repaired: Mathlib supplies that instance for *every* functor
   (`EssentialImage.lean:78`), so this conjunct is automatic, and the substantive content of
   Def. 4.5's repleteness (the strict image closed under isomorphism) is not what it captures. The
   `(-1)`-truncation condition itself is exactly full faithfulness, so `IsProperty` is not weakened
   by the redundant conjunct; repairing the record's field would remove `ofProperty`'s
   unconditional theorem and is a record decision, not this task's.
5. **D3's counterexample, not the superseded fully-faithful assertion** (`ClassifierTests.lean:71`
   onwards): `A = {1, x}` with `inv = id` (`x * x = 1`), `B = {1, y, z}` with `inv y = z`,
   `inv z = y`, and the unital homomorphism `x ↦ y` (`homAB`) that has no inverse-preserving lift
   (`noInverseHomLift`). The classifier is therefore a structure classifier and not a property one
   (`inverse_isStructure_not_isProperty`).

## Obligation by obligation

| Obligation | Where |
| --- | --- |
| Model-independent ambient interface; no field fixes `Cat` | `Universes.lean:46`; `Classifier.lean:56` |
| Strict 2-category of Mathlib categories as first realization | `Universes.lean:54`; second model exercised at `ClassifierTests.lean:37` |
| A classifier is a bare 1-morphism | `Classifier.lean:56-60` (`total`, `forget` only) |
| Property / structure / stuff cumulative from the fibre | `Classifier.lean:83,88,93`; cumulativity `:95,98`; fibres `:105,114` |
| `PropertyClassifier` an abbreviation, not a primitive | `Classifier.lean:132,136` |
| Full, faithful, replete in the strict description | `Classifier.lean:77,83` |
| `Classifier.ofProperty P` is one, by theorem | `Classifier.lean:121` |
| Commutativity classifier of magmas is a property classifier | `ClassifierTests.lean:48,52,55,60` |
| Inverse classifier faithful and not full (D3 counterexample) | `ClassifierTests.lean:71-136` |
| New modules in `LeanCategories/All.lean` | `All.lean:344-346` |
| Registry normalization follows the abbreviation | `Catalogue/Registry/Semantic.lean:1778-1800, 1951-1956` (`classifierOfValue`) |

## Focused evidence

Recipe: `just test-file <module>` — `lake build +<module>` through the lakefile's
`relaxedAutoImplicit = false` and `weak.linter.mathlibStandardSet = true`, under a `timeout 60s`
bound — run in the evidence worktree `.scratch/wt005-t001-evidence` pinned to the published
revision `4250e45fe95b5afa0e1c99e642d80548aaf1b732` (toolchain `leanprover/lean4:v4.37.0-rc1`,
Mathlib `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`). Each log is complete and carries the recipe
header (module, revision, toolchain, Mathlib revision), the recipe's own
`build-timing: exit status`, and an `elapsed=… | exit=…` trailer. Nothing was installed.

### Green: the unchanged published modules

| Module | Selector | Log | Result | Exit | Elapsed |
| --- | --- | --- | --- | --- | --- |
| `CategoryTheory/OneCat/Universes.lean` | `just test-file LeanCategories/CategoryTheory/OneCat/Universes.lean` | `logs/green-Universes.log` | `Build completed successfully (1348 jobs)` | 0 | 0.48 s |
| `CategoryTheory/OneCat/Classifier.lean` | `just test-file LeanCategories/CategoryTheory/OneCat/Classifier.lean` | `logs/green-Classifier.log` | `Build completed successfully (1350 jobs)` | 0 | 0.78 s |
| `CategoryTheory/OneCat/ClassifierTests.lean` | `just test-file LeanCategories/CategoryTheory/OneCat/ClassifierTests.lean` | `logs/green-ClassifierTests.log` | `Build completed successfully (6664 jobs)` | 0 | 1.99 s |
| `Lattices/Valued/BilRefinements.lean` | `just test-file LeanCategories/Lattices/Valued/BilRefinements.lean` | `logs/green-BilRefinements.log` | `Build completed successfully (5166 jobs)` | 0 | 14.49 s |
| `Catalogue/Registry/Semantic.lean` | same recipe, after `lake build --no-ansi +LeanCategories.Catalogue.Registry.Semantic:deps` | `logs/green-Semantic.log` | `Build completed successfully (3122 jobs)` | 0 | 4.68 s |

No warning originates in the five changed modules; the warnings in these logs belong to replayed
dependency modules (`Foundation/Mathlib.lean:14` deprecated import, `Algebra/Concrete/Magmas.lean:119`
whitespace) and to registry `privateInPublic`/long-line sites of `Semantic.lean` far from the edit.

### Red

Two logs are the original session's console transcripts, kept as captured. The other two are
**reconstructions**: the original session's first-run output for `Universes` and `Classifier` never
reached a file, and this package previously carried a mislabeled file in its place (see
*Provenance*). Each reconstruction reverts exactly the edits made after that first run — nothing
else — and runs the same selector, reproducing the recorded failure at the recorded source state.

| Module | Log | Capture | Source state of the reverted revision | Failure | Exit | Elapsed |
| --- | --- | --- | --- | --- | --- | --- |
| `CategoryTheory/OneCat/Universes.lean` | `logs/reconstructed-red-universes.log` | reconstructed | published file with `CategoryTheory.Bicategory` → `Bicategory` and `@[instance_reducible]` removed | `Universes.lean:46:36 Unknown identifier 'Bicategory'`, cascade at `:53:30` | 1 | 0.66 s |
| `CategoryTheory/OneCat/Classifier.lean` | `logs/reconstructed-red-classifier.log` | reconstructed | published file with `h.left`/`h.right.left` → `h.1`/`h.2.1`, the `show … from inferInstance` repleteness proof → `inferInstance`, and `P.val`/`S.val` → `P.1`/`S.1` | `Classifier.lean:122:59 type class instance expected`, with the numeric-projection linter on the two projections | 1 | 0.96 s |
| `CategoryTheory/OneCat/ClassifierTests.lean` | `logs/red-classifiertests-first.log` | original | the new test module's first run | 8 errors, e.g. `ClassifierTests.lean:56:2 Type mismatch` | 1 | not recorded in that capture |
| `Catalogue/Registry/Semantic.lean` | `logs/red-semantic-first.log` | original | `classifierOfValue` written against the meta-only `Expr.getArg?` | `Semantic.lean:1782:4 may not access declaration 'Expr.getArg?' imported as 'meta'` | 1 | not recorded in that capture |

After each reconstruction the published file was restored byte-identically; `git status
--porcelain LeanCategories` is empty in the evidence worktree, so the green captures above are of
the published sources.

### Axiom reports

Raw elaborator output, `logs/axioms.txt`, produced by `archives/docs/evidence/feature-005-t001/logs/axioms-probe.lean` under the same
toolchain and declaration environment (`lake env lean -DrelaxedAutoImplicit=false
-Dweak.linter.mathlibStandardSet=true`, exit 0):

```text
'LeanCategories.Classifier.ofProperty_isProperty' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeanCategories.Classifier.IsProperty.isStructure' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeanCategories.Classifier.eq_of_isStructure' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeanCategories.ClassifierTests.commutativityClassifier_isProperty' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'LeanCategories.ClassifierTests.inverse_isStructure' depends on axioms: [propext, Classical.choice, Quot.sound]
'LeanCategories.ClassifierTests.inverse_isStructure_not_isProperty' depends on axioms: [propext,
 Classical.choice,
 Quot.sound]
'LeanCategories.ClassifierTests.noInverseHomLift' depends on axioms: [propext, Classical.choice, Quot.sound]
elapsed=1.22 s wall | exit=0 (status of the command above)
```

### Not run

`just test` (the full gate) and a whole-`LeanCategories.All` elaboration were not run: the task's
acceptance is the test module and its import closure, and the independent review of
`4250e45f` records that `All.lean` only imports the checked modules, so its non-elaboration is not
an acceptance defect at this boundary.

Frontier Simplify before-implement audit: `measure.sh` over
`^(docs|scripts|specs|build-timings|build-logs|\.github|site|Tools)/` versus `^LeanCategories/` was
run; this unit's contribution is product (one interface module, one realization, one test module,
one construction repair) plus this evidence package, so the change adds no support machinery.

## Provenance of this package

This is the evidence-only correction of T001 after the fresh non-author review of `4250e45f`
(issue comment `7391780987`, "NOT MET — evidence item 7 only"): that review found **no
mathematical or declaration-level defect**, and two evidence gaps — a mislabeled red log and axiom
results asserted without raw output. The production interface, the acceptance tests, the dependency
pins and the task scope are unchanged by this correction.

* Removed the file `red-universes-first.log` (no longer part of this package): it was a
  *successful* `Classifier` build
  (`Build completed successfully (1350 jobs)`, `build-timing: exit status 0`), not a failed
  `Universes` elaboration, and it is what the earlier package wrongly presented as that failure.
* Removed the five `final-*.log` captures of the earlier session; the `green-*.log` captures above
  are the same published modules re-run at the published revision with their own exit statuses and
  timings.
* The original first-run transcripts for `Universes` and `Classifier` were not retained, so those
  two logs are reconstructions, labeled `reconstructed-…` and described by source state above. They
  are not presented as the original captures.
* `logs/axioms.txt` is the raw `#print axioms` output; the earlier prose assertion alone is no
  longer the evidence for it.

## Environment defects observed while preparing the build

These belong to the shared VM/tooling, not to the contribution, and are recorded here because the
session cannot post them to #30.

1. `$HOME/.elan/bin` does not exist on this host, so the `justfile`'s `ELAN_HOME/bin` path prepend
   resolves to nothing and `lake` falls back to `/opt/lean/bin/lake` (Lean 4.33.1). Every build then
   fails on `incompatible header` or on `Cache/Requests.lean:1008` (`Lake.PackageEntrySrc.path` used
   as a function). Workaround used: prepend
   `$HOME/.elan/toolchains/leanprover--lean4---v4.37.0-rc1/bin` to `PATH`, which makes `just`'s
   recipes use the pinned toolchain.
2. Mathlib's cache tool does not elaborate at this pin with this Lake (`Cache/Requests.lean:1008`
   and `:1015`), so `lake exe cache get` and `scripts/cache-get.sh`'s fill path are unusable at
   `6fc0a7de`.
3. The shared `.git/lake-build-store` entries present at the start carried no `.complete` marker, so
   `scripts/cache-get.sh` treated them as cold, dropped every entry in its refill path, and the
   refill aborted on defect 2. Lake's trace `depHash` embeds the absolute paths of imported
   artifacts, so a tree relinked from another worktree does not certify either. Consequence: the
   store is now empty (no bytes were lost — the other worktrees still hold their hardlinked trees)
   and must be reseeded from a freshly decompressed tree.
4. To obtain a certified workspace, this worktree's packages were materialized from the pinned
   manifest, Mathlib's olean tree was reused by hardlink from `.scratch/wt-graded-sections-opposites`
   (same Mathlib revision `7b706cc6` and same toolchain; `lake build --no-build
   +Mathlib.CategoryTheory.EssentialImage` reports `All targets up-to-date (1152 jobs)`), and the
   ten non-Mathlib packages were rebuilt from their own pinned sources with the correct toolchain.
   `lake-manifest.json` and `lean-toolchain` are unchanged by this task.

## Workflow state

`bbf0b5ee` (`owner-sdd`, work unit `feature-005-t001-issue-30`): `intake` → route `analyze`;
`analyze` → `consistent`; `execute` → this contribution. The `audit-contribution` stage requires a
fresh, independent, non-author subagent, which this session has no mechanism to spawn; the review
is obtained by the orchestrator, and the run is blocked there rather than self-approved. T001 in
`tasks.md` stays unchecked, T002–T005 untouched, and #30 open.

The review was then obtained and returned **NOT MET on evidence item 7 only** (issue comment
`7391780987`): no mathematical or declaration-level defect in `4250e45f`, and two evidence gaps,
both repaired here without touching production. Because this correction only applies the
reviewer's findings, the run can record `findings_applied` after the coordinator verifies the new
logs; no self-alignment is claimed, and a new semantic review is not required for an
evidence-only change.

## Delivery record

| Event | Record |
| --- | --- |
| Fresh non-author review of `4250e45f` | #30 comment `7391780987`: NOT MET on evidence item 7 only, no mathematical or declaration-level defect |
| Evidence-only correction | `ad7f8820`, changing `docs/evidence/feature-005-t001/` only |
| Coordinator verification | #30 comment `7392175809`: both findings closed, `4250e45f..ad7f8820` changes no production, recordable as `findings_applied` without a further semantic review |
| T001 marked complete | this commit, `specs/005-catalogue-foundation-and-release/tasks.md` |
| Remaining open | #30 and T002–T005 |

The native run's own state is not recoverable: `.specify/.gitignore:15` ignores
`workflows/runs/`, so run `bbf0b5ee`'s directory existed only in the working tree of
`.scratch/wt005-t001`, which was removed once its work and evidence were published. `speckit-flow
list` now reports no runs and `speckit-flow next bbf0b5ee` fails with `Run not found`, so the
author cannot record `findings_applied` on that run; the #30 records above are the authoritative
trail, and the run record must be re-established by the coordinator if it is still wanted.
