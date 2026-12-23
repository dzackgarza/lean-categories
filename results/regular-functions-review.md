# Independent review: bounded RegularFunctions proof repair

**Verdict: aligned**

Native Spec Kit run: `acb07241`.

Reviewed base: `c8ea11f05b9ebcc773d2199fa2bfbc03989d1db9`.

Reviewed HEAD: `7dd0134970165837f596cd9fde3105a171b24b69`.

No task needs to be appended for this bounded contribution. This verdict covers only the two-argument proof repair and its retained evidence; it is not a publication, full-gate, CI, or T005-integration claim.

## 1. Exact contribution and repository state

Read-only Git inspection established:

- `HEAD` is `7dd0134970165837f596cd9fde3105a171b24b69`.
- The ancestry is exactly
  `c8ea11f05b9ebcc773d2199fa2bfbc03989d1db9`
  → `e6a76818d0ab95519a7a91002612ebc644edc363`
  → `7dd0134970165837f596cd9fde3105a171b24b69`.
  The two parent revisions and the merge base with clean main confirm this chain.
- `git status --porcelain=v2 --branch` reported only the branch OID/name. The working tree and index are clean.
- The complete base-to-HEAD diff contains one modified Lean source and ten added evidence files: six `results/regular-functions-{red,green}*` files and four build-timing files. No dependency, toolchain, import, test, task, specification, generated-code, or unrelated T005 path is attributable.
- `c8ea11f0..e6a76818` leaves `RegularFunctions.lean` byte-identical to base and retains the red evidence before the source correction. `e6a76818..7dd01349` changes exactly two source lines, with two insertions and two deletions over the full base-to-HEAD source diff.
- The actual replacements in `AlgebraicGeometry.Scheme.Hom.pushforwardStructureAlgebra_toSectionsPresheaf_comp` are exactly:
  - line 217: `...SectionsRingEquiv_apply U _` → `...SectionsRingEquiv_apply U.unop _`;
  - line 218: `..._algebraMap U r` → `..._algebraMap U.unop r`.

The unchecked T005 task remains at `specs/001-catalogue-inputs-for-the-cas/tasks.md:100-110` and is outside this diff. Earlier content already present in `c8ea11f0` was not counted as this repair.

## 2. Mathematical and type correctness

The owning declarations were read in the reviewed source, not inferred from names or external documentation.

- `RegularFunctions.lean:46-52` places the declaration in `AlgebraicGeometry.Scheme.Hom` with `f : X ⟶ Y`.
- The statement at `:211-213` remains
  `f.pushforwardStructureAlgebra.toSectionsPresheaf ≫ f.pushforwardStructureAlgebraPresheafIso.hom = f.c`.
- `pushforwardStructureAlgebraSectionsRingEquiv` at `:82-85` takes an ordinary `U : Y.Opens` and identifies the function-algebra sections over `U` with regular functions over `f ⁻¹ᵁ U`.
- Its apply lemma at `:88-93` takes that same ordinary open and says that the section-ring equivalence sends a section to the same underlying element. Thus it preserves the section-ring-to-regular-functions comparison rather than introducing a different section or map.
- `pushforwardStructureAlgebra_algebraMap` at `:164-169` takes `U : Y.Opens` and `r : Γ(Y,U)` and states
  `algebraMap Γ(Y,U) Γ(f.pushforwardStructureAlgebra.X,U) r = f.app U r`.
  This is precisely the compatibility with the scheme structure morphism.
- `CommMon.toSectionsPresheaf` in `Sections.lean:138-154` evaluates its component at `U.unop`; its object and map conventions also use the ordinary open represented by the opposite presheaf index.
- The neighboring comparison components `pushforwardStructureAlgebraPresheafIso_hom_app` and `_inv_app` at `RegularFunctions.lean:183-206` already instantiate the section-ring equivalence at `U.unop`.

After `ext U r`, the reproduced compiler output establishes `U : (TopologicalSpace.Opens ↥Y)ᵒᵖ`. Writing `V = U.unop`, the rewrites leave exactly the equality obtained by transitivity of:

1. the apply lemma at `V`, identifying the equivalence image of the algebra-mapped section with its underlying regular-function section; and
2. the algebra-map lemma at `V`, identifying that section with `f.app V r`.

Both arguments therefore denote the same open already used by the presheaf components and the same inverse-image open in the section-ring equivalence. No open, construction, map, statement, universe, hypothesis, or operation is changed. The diff adds no declaration, `sorry`, `native_decide`, axiom, linter suppression, or other diagnostic suppression. A new axiom check is not an obligation for this proof-only repair.

## 3. Red/green evidence

### Original and focused red

The original reporting artifact `issue-193-t005-just-test-new.log:49573-49593` contains the two actual errors at `RegularFunctions.lean:217:62` and `:218:46`: each supplied opposite-category `U` where the corresponding owning lemma requires `Y.Opens`.

The retained clean-main reproduction is consistent and complete:

- `results/regular-functions-red-metadata.log` records base `c8ea11f0`, the exact command
  `just loop LeanCategories/AlgebraicGeometry/Modules/Algebra/RegularFunctions.lean`,
  and terminal status 1.
- `results/regular-functions-red.log:310-330` records 5781 successful dependency jobs, entry into direct source elaboration, the same two errors at the same columns, build-timing status 1, and recipe status 1.
- `results/regular-functions-red.time` records elapsed 54.79 seconds and exit status 1.
- The red run finished at 16:55:26; evidence-only commit `e6a76818` is dated 16:55:43. That commit still has the base source, so this is a genuine pre-fix failure rather than a post-fix revert or unrelated setup failure.

### Focused green

- `results/regular-functions-green-metadata.log` records the same focused command and terminal status 0.
- Its `revision: e6a76818...` field is the checked-out base revision, **not** an assertion that the repaired source was committed or that an untouched `e6a76818` checkout passed. The tested input was the uncommitted two-line repair subsequently committed as `7dd01349`. The commit chronology supports this: green finished at 16:56:10 and `7dd01349` is dated 16:56:45.
- `results/regular-functions-green.log:309-312` records 5781 successful jobs, direct elaboration of the named source, zero timed Lake module jobs, and build-timing status 0. There are no error/failure lines in the green log or timing file.
- The zero timed module jobs do not skip the proof: `justfile:46-50` always follows the dependency build with `lake env lean "$source_path"` for the selected source.
- `results/regular-functions-green.time` records elapsed 2.44 seconds and exit status 0.

The same owned boundary—the existing mathematical proposition in the actual source file—fails before the correction for the two reported argument-type defects and elaborates afterward. One red and one post-fix run are retained with command, selector, full logs, environment, status, and duration. No additional post-fix red/new failure appears in the retained evidence. No full phase gate or CI result is claimed or required by this bounded review.

## 4. Environment and setup disclosure

The reviewed `lean-toolchain` is `leanprover/lean4:v4.37.0-rc1`. Both retained red and green logs record that toolchain and Mathlib `7b706cc67efa2d3f32e6a0a8beee5eb81b9ee7bd`. The actual Mathlib checkout is detached at that exact revision and has no reported working-tree change. A read-only comparison of every package checkout against `lake-manifest.json` found no revision mismatch.

Current clean tracked state and the exact pins are consistent with the disclosed restoration after the initial provisioning mistake. The rc2/latest-Mathlib setup failure is not part of the attributable diff and is not used as red/green evidence. No update or newer-dependency verification is needed.

## 5. Contribution, test-quality, and Frontier review

- The correction preserves the mathematical obligation and uses the existing owning lemmas, consistent with constitution M2/M10 and the repository's instruction to hold the mathematical object fixed. It introduces no missing theorem, workaround, new definition, or special-case mechanism, so LC-11/LC-12 obligations are not triggered.
- No test, fixture, helper, assertion, or coverage surface was introduced, changed, moved, weakened, or removed. The focused Lean elaboration is the appropriate proof surface for this existing proposition. The red/green pair discriminates the actual repaired defect rather than checking only command activity or a historical string absence.
- The evidence meets the focused-feedback requirements: one source file, one unchanged command, one red and one green run, measured durations below 60 seconds, and durable complete output. No repeated focused run or unrelated test campaign is necessary.
- Frontier source-first review found no refutation in the owning types, the transitivity direction, or the opposite-index convention. The affected sibling components (`hom_app`, `inv_app`, and `toSectionsPresheaf_app`) all corroborate `U.unop`.
- The two-argument correction is the smallest implementation of the existing proof. The ten added files are the required evidence records, not new validation machinery, gates, process documents, or support abstractions. No simplification or machinery task remains.

## Review boundary

Per authorization, this review ran no Lean process, build, test, gate, workflow, edit, repair, commit, push, or publication step. It used read-only source, Git, recipe, environment, and retained-log inspection. Full milestone/CI acceptance and later T005 integration remain outside this verdict and are not represented as completed here.
