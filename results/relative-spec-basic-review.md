# Independent RelativeSpec Basic proof-repair review

**Verdict: aligned**

No remaining task was found for the bounded repair. This review was read-only: no Lean, build, test, gate, workflow, commit, publication, or reviewed-worktree mutation was performed.

## Contribution identity and scope

- Reviewed exact HEAD: `6490c25c1cc033da2adbcad14ddedaa21cbd6d29`.
- Contribution base: `575956399df18d5913ff69d5d27b1a066e34efcb`; `git merge-base` returned that exact revision and it is an ancestor of HEAD.
- The attributable chain is exactly `57595639 -> 3b878fe1d1aeda723c78dc7f75a044ba2487c534 -> 6490c25c1cc033da2adbcad14ddedaa21cbd6d29`. The red checkpoint changes only five evidence files and no Lean implementation or dependency pin.
- Final porcelain-v2 status contains only branch metadata (`ahead 2`): there are no staged, unstaged, or untracked changes. Both ordinary and cached diffs against HEAD are empty. The worktree `Basic.lean` blob and its HEAD blob are both `afa643e37826d912b77ffe5463e71567b512e656`.
- Base-to-HEAD has 16 changed paths: `Basic.lean` and 15 retained log/metadata/timing artifacts. The only Lean source edit is the authorized two-part proof correction at current lines 243-244 and 252. No import, declaration statement, definition, `All.lean`, downstream source, test, workflow, lakefile, manifest, or toolchain change appears. In particular, `lakefile.toml`, `lake-manifest.json`, `lean-toolchain`, `.github/workflows`, and `LeanCategories/All.lean` compare unchanged. No T005 or other unrelated implementation content appears.

## Mathematical and type audit

The theorem statement at `LeanCategories/AlgebraicGeometry/RelativeSpec/Basic.lean:240-242` is byte-for-byte unchanged:

`A.toSectionsPresheaf ≫ CommMon.sectionsPresheafMap f = B.toSectionsPresheaf`.

1. `apply NatTrans.ext; funext U` changes the goal from equality of natural transformations to equality of their actual components at `U`. Thus `NatTrans.comp_app` now has a component application to rewrite, rather than the function equality `(A.toSectionsPresheaf ≫ sectionsPresheafMap f).app = B.toSectionsPresheaf.app` seen in the original failure. This is the same explicit pattern used by the neighboring `sectionsPresheafMap_id` and `sectionsPresheafMap_comp` proofs at lines 214-233.
2. The component index is `U : X.Opensᵒᵖ`, as required by `sectionsPresheafMap_app` at lines 207-211 and `toSectionsPresheaf_app` in `Modules/Algebra/Sections.lean:152-154`. In contrast, `sectionsAlgHom` takes `(U : X.Opens)` at `Basic.lean:117-120`. `U.unop` is the ordinary open represented by precisely that opposite presheaf index; it does not choose or introduce another open.
3. After the unchanged component lemmas and `← CommRingCat.ofHom_comp`, followed by `congr 1` and `ext r`, the remaining pointwise equality is preservation of the scalar/structure map by `sectionsAlgHom f U.unop`. Its `AlgHom.commutes r` states exactly that `algebraMap Γ(X,U.unop) Γ(A.X,U.unop) r` maps to `algebraMap Γ(X,U.unop) Γ(B.X,U.unop) r`. The owning `toSectionsPresheaf` definition at `Sections.lean:138-154` supplies those algebra maps, and `sectionsPresheafMap` at `Basic.lean:192-211` already evaluates its own definition at `U.unop`. The final line is therefore not a semantic workaround.

The diff introduces no mathematical object, declaration, hypothesis, axiom, `sorry`, `native_decide`, option or linter suppression, diagnostic bypass, or weakened statement. Because this is a proof-only repair of an existing declaration, a new standalone `#print axioms` obligation is not warranted. The repository's ordinary axiom audit remains part of its declared complete milestone gate; inventing a separate theorem-specific gate here would add ceremony without addressing a changed declaration surface.

## Red/green evidence

- **Original red:** `results/relative-spec-basic-red-metadata.log` records revision `575956399df18d5913ff69d5d27b1a066e34efcb` and terminal status 1. `results/relative-spec-basic-red.log:805-819` records the unused `ext` pattern and the `Basic.lean:244` rewrite failure: no `(?α ≫ ?β).app ?X` occurs because the target is equality of `.app` functions. This is the reported owner-proof defect, not a setup error. The red timing file records exit 1 and 45.81 seconds. Commit `3b878fe1` retains this run before any implementation change.
- **Intermediate red:** `results/relative-spec-component-red-metadata.log` records the same exact command, `just loop LeanCategories/AlgebraicGeometry/RelativeSpec/Basic.lean`, and terminal status 1. Its log at lines 804-814 exposes the newly reachable line-252 error: `U` has type `(TopologicalSpace.Opens X)ᵒᵖ`, while `sectionsAlgHom` expects `X.Opens`. The run, timing, and build-timing records are retained rather than hidden.
- **Final green:** `results/relative-spec-basic-green-metadata.log` records that same command, terminal status 0, start `2026-12-03T16:23:21Z`, and finish `16:23:24Z`. Its log records `Build completed successfully (5995 jobs)`, then `loop: ... Basic.lean elaboration`, and `build-timing: exit status 0`. The timing file independently records exit status 0 and elapsed `0:02.52`. The matching build-timing log and TSV are retained.
- The green metadata's `revision: 3b878fe1...` is the checked-out base revision, not evidence of untouched source. The successful run occurred on the uncommitted repair before `6490c25c` was created at 16:24. The final commit contains exactly the two intended proof edits and the reviewed worktree/index have no subsequent changes, so this evidence applies to the reviewed repair. It is not misreported here as a green run whose checkout revision itself was `6490c25c`.
- `justfile:25-51` defines `just loop` as the selected module's dependency build followed by direct `lake env lean` on that file. Consequently, the 5995 dependency jobs are not a claim that the full repository quality gate ran. No green main, full-suite result, or whole issue-#22 delivery is asserted. The authorization expressly excludes a full-gate rerun for this bounded repair.

The existing theorem is the owned mathematical regression boundary. Its unfixed failure and unchanged-command post-fix elaboration provide substantive red/green evidence; no test body, fixture, helper, or assertion was introduced or removed, so test-cleanup obligations do not arise. The retained evidence adds no new validation machinery or unrelated Frontier simplification surface.

## Conclusion

The final proof is type-correct by direct inspection of its owners, preserves the exact mathematical statement, and is supported by genuine initial-red, intermediate-red, and final scoped-green records. All bounded acceptance conditions checked are satisfied, with no unresolved additional task.
