# Tasks for reflection, fan and toric geometry [dzackgarza/lean-categories#8](https://github.com/dzackgarza/lean-categories/issues/8)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `006-reflection-and-toric-geometry`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v5.460: Folding of Lorentzian chambers and the faces of Coxeter polyhedra
Deliverable: the folding theorem for an involution of an even lattice of signature (1, n) preserving a chamber, collected as one statement with its source locators; the folded E₈ ⊕ E₈ diagram as a literal matrix; elliptic and parabolic subdiagrams of a chamber and their correspondence with faces and ideal vertices, with the (2, 3, ∞) triangle as the worked example, in the check module `LeanCategories/Lattices/Valued/Checks/Folding.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Folding.lean`: the folding theorem applied to the hyperbolic plane, the swap of U and −id as involutions that preserve no chamber, the 8 × 8 edge matrix of the folded E₈ diagram, and the triangle with Gram matrix [[−2,0,2],[0,−2,1],[2,1,−2]] with its two finite vertices and its ideal vertex appear as elaborating examples.
Acceptance: just test-push

### Unit U00: T514
Paths: LeanCategories/Lattices/Valued/FoldingTheorem.lean
Budget: 0.5h
Agent: open-high
- [x] T514 id = "T514"
    order = 0
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "[US1] The folding theorem for every involution. Agent: open-high. #116. The fixed submodule of an isometry is projective, and under the hypotheses of AEGS Lemma 3.8 the folded root set cuts out a chamber of the fixed lattice whose Coxeter diagram is the folded diagram (`foldingChamberTheorem`). The file, its statements, hints and check are given in full. Full text: [records/units/T514.md](records/units/T514.md)."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FoldingTheorem.lean` reports no error and no warning; the second command of the record prints the single line `accepted`; `just test-commit` passes."

### Unit U01: T001
Paths: LeanCategories/Lattices/Valued/FoldingTheorem.lean, specs/006-reflection-and-toric-geometry/research.md, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2h
Agent: frontier
- [ ] T001 id = "T001"
    order = 1
    prerequisites = ["T514"]
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] #116. Source locators and the search record (research D1). Agent: frontier. The search of the library is done and its result is: the folding chain of #116 exists in `Lattices/Valued/` — `involutionFixedSubmodule`, `invariantFixedLattice` (`FoldingFixedLattice.lean`), `foldedVector`, `foldedRootSet`, `foldedDiagramOfRoots` (`FoldingRoots.lean`), `isChamberWithWalls_invariant`, `chamberOf_invariant_folded` (`FoldingInvariantChamber.lean`), `range_foldedWallFamily_eq_foldedRootSet`, `isChamberWithWalls_invariant_of_foldedRootSet` (`FoldingChamberOfDefinition37.lean`), `isChamberWithWalls_image` (`FoldingChamberImage.lean`); this feature adds only the collecting theorem (T002) and the literal diagram (T003). T514 creates `Lattices/Valued/FoldingTheorem.lean`; extend its module docstring by the locator table of the source, read from Alexeev–Engel–Garza–Schaffler, arXiv:2312.03638v2, §3: Definition 3.3 (the fixed sublattice and the folded vector), Lemma 3.4 (which folds are roots), Definition 3.7 (the folded root set and diagram; printed p. 12, as `FoldingRoots.lean` already cites), Lemma 3.8 (the folded set walls a chamber of the reflection group of M^σ), and the figure or table that shows the folded E₈ ⊕ E₈ diagram reproduced by T003; each row gives the statement number and printed page. Copy the table into research.md D1 under **Source**, replacing the sentence that names T001 as the reader. Catalogue items whose formal content this task gives: `lorentzian-lattices.folding`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FoldingTheorem.lean` report no error, no `sorry`, no deprecated name and no lint warning; research.md D1 lists the five locators. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U02: T515
Paths: LeanCategories/Lattices/Valued/FoldingNegativeIdentity.lean
Budget: 1h
Agent: open-high
- [x] T515 id = "T515"
    order = 2
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "[US1] Minus the identity preserves no chamber of the hyperbolic plane. Agent: open-high. #116. For t of positive square and the wall set R of a chamber of U in the sheet of t one has −R ≠ R (`negId_preserves_no_chamber`), because r and −r are never both walls and R is not empty. The file, its statements, hints and check are given in full. Full text: [records/units/T515.md](records/units/T515.md)."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FoldingNegativeIdentity.lean` reports no error and no warning; the second command of the record prints the single line `accepted`; `just test-commit` passes."

### Unit U03: T002
Paths: LeanCategories/Lattices/Valued/FoldingTheoremTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: frontier
- [ ] T002 id = "T002"
    order = 3
    prerequisites = ["T001", "T514", "T515", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/GroupTheory/Coxeter/DiagramAutomorphism/FixedSubgroup.lean`; the file `TauCeti/GroupTheory/Coxeter/DiagramAutomorphism/Length.lean`. Differences: the group statement: the fixed subgroup of a diagram automorphism is a Coxeter group on the longest elements of the orbits. Left to do here: the chamber and the diagram of the folded group. [US1] #116 FR-001. The folding theorem as one statement. Agent: frontier. Delivered by units: `foldingChamberTheorem` with the projectivity of the fixed submodule (T514) and `negId_preserves_no_chamber` (T515). T514 proves in `FoldingTheorem.lean`: for `L : FiniteProjectiveLatticeCat ℤ ℤ` (L even with `integralSignature L = (1, n, 0)` is the case of the source, but the proof uses neither, so the theorem has no such hypothesis), an involution `σ : OrthogonalGroup L.obj` (`σ * σ = 1`), a finite wall family `R : Fin k → L.obj.obj.carrier` and `w : involutionFixedSubmodule σ`, under exactly the hypotheses `hw, hwamb, hR, hneg, hcase, hsq, hamb` of `isChamberWithWalls_invariant_of_foldedRootSet` (AEGS Lemma 3.8: w has positive square, pairs positively with each wall, each wall is a reflective root of negative square, each wall is fixed by σ or orthogonal to its image, every root of M^σ has square −2 or square −4 with even pairing against L, and every root of L has a one-sign expansion in the walls), and with its instance argument `Module.Projective ℤ (involutionFixedSubmodule σ)`, which holds for every σ (a submodule of a finite free ℤ-module is free: `Module.free_of_finite_type_torsion_free'`) and is therefore an instance proved in the same file and not assumed, the conclusion is the conjunction of (a) `IsChamberWithWalls (invariantFixedLattice σ) (toRealForm _ w) (foldedRootSet σ (Set.range R))` and (b) the Coxeter diagram of this chamber is `foldedDiagramOfRoots σ (Set.range R)`. The proof applies the existing theorem and `foldedRootSet_negSquare`. In `FoldingTheoremTests.lean` restate `u_wall_data_chamber` as an instance of `foldingChamberTheorem` and import `FoldingNegativeIdentity.lean` with the second separating example `negId_preserves_no_chamber` (T515): on U (`hyperbolicPlaneFiniteLattice`) and for t with (t, t) > 0 no R with `IsChamberWithWalls _ t R` satisfies −R = R. The condition on t is necessary: for t = e − f the empty set satisfies `IsChamberWithWalls`. Such an R is not empty, because the interior cone would then be the whole open positive cone, which the mirror of e − f meets; and for r ∈ R a point z of the interior cone has (z, r) > 0, so −r ∉ R. Catalogue items whose formal content this task gives: `lorentzian-lattices.folding`, `lorentzian-lattices.chamber`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FoldingTheoremTests.lean` reports no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U04: T003
Paths: LeanCategories/Lattices/Valued/FoldingAEGSExample.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2h
Agent: standard
- [ ] T003 id = "T003"
    order = 4
    prerequisites = ["T002"]
    requirements = ["FR-002"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US1] #116 FR-002. The folded E₈ ⊕ E₈ diagram as a literal matrix. `tdpFoldedE8Diagram` (`FoldingDiagram.lean`) has `tdpFoldedE8Diagram_edges_formula : edges i j = (e8GramMatrix i j)² / 4`, and `FoldingAEGSExample.lean` proves only that each entry is 1, 1/4 or 0. Prove `tdpFoldedE8Diagram_edges_eq : tdpFoldedE8Diagram.edges = !![1, 0, 1/4, 0, 0, 0, 0, 0; 0, 1, 0, 1/4, 0, 0, 0, 0; 1/4, 0, 1, 1/4, 0, 0, 0, 0; 0, 1/4, 1/4, 1, 1/4, 0, 0, 0; 0, 0, 0, 1/4, 1, 1/4, 0, 0; 0, 0, 0, 0, 1/4, 1, 1/4, 0; 0, 0, 0, 0, 0, 1/4, 1, 1/4; 0, 0, 0, 0, 0, 0, 1/4, 1]` (from `e8GramMatrix_eq`: diagonal (−2)²/4 = 1, the seven edges 1²/4 = 1/4 of cos²(π/3)), and `tdpFoldedE8Diagram_isE8`: the off-diagonal support is the E₈ tree 1–3, 2–4, 3–4, 4–5, 5–6, 6–7, 7–8 with all labels 3, so the folded diagram is E₈ with roots of square −4 (the diagram of E₈(2)). Cite the locator of T001 for the published figure in the docstring. Catalogue items whose formal content this task gives: `lorentzian-lattices.coxeter-diagram`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FoldingAEGSExample.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U05: T005
Paths: LeanCategories/Lattices/Valued/CoxeterSubdiagrams.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T005 id = "T005"
    order = 5
    prerequisites = ["T003", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-004"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/GroupTheory/Coxeter/FiniteType/Classification.lean`; the file `TauCeti/GroupTheory/Coxeter/Geometric/Finite.lean`. Differences: the finite (elliptic) Coxeter diagrams and their positive definite forms. Left to do here: the affine (parabolic) diagrams and the project's subdiagram data. [US2] #8 FR-004 (first part). Elliptic and parabolic subdiagrams. In `Lattices/Valued/CoxeterSubdiagrams.lean`, for a finite wall family r : ι → L.obj.obj.carrier of negative squares, let G_S be the Gram matrix of the subfamily S ⊆ ι. Define `IsElliptic S` := −G_S is positive definite (Mathlib `Matrix.PosDef`); `IsParabolic S` := every connected component of S (in the graph with an edge where (r_i, r_j) ≠ 0) has −G positive semidefinite (`Matrix.PosSemidef`) with one-dimensional kernel; the rank of a parabolic S is |S| − (number of components). Both are computable over ℚ: positive definiteness by the leading principal minors, and a connected component is semidefinite with one-dimensional null space iff its determinant is 0 and the matrix with one vertex removed is positive definite (`Matrix.PosSemidef.posDef_iff_det_ne_zero`). Prove the easy direction of the face correspondence: if x in the open positive cone satisfies (x, r_i) = 0 for i ∈ S, then S is elliptic (span(S) ⊆ x^⊥, which is negative definite in signature (1, n)). Worked example `gramExample`: the lattice with Gram matrix [[−2,0,2],[0,−2,1],[2,1,−2]] (determinant 2, signature (1, 2), the lattice U ⊥ A₁ of spec.md Edge Cases) and its basis vectors r₁, r₂, r₃ as walls: {r₁, r₂} is elliptic of type A₁ × A₁, {r₂, r₃} is elliptic of type A₂ ((r₂, r₃)²/(r₂² r₃²) = 1/4), {r₁, r₃} is parabolic of type Ã₁ (−G = [[2,−2],[−2,2]], kernel spanned by r₁ + r₃, which is isotropic). Catalogue items whose formal content this task gives: `lorentzian-lattices.subdiagrams`, `lorentzian-lattices.gram-example`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/CoxeterSubdiagrams.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U06: T500
Paths: LeanCategories/Lattices/Valued/CoxeterSubdiagrams.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T500 id = "T500"
    order = 6
    prerequisites = ["T005"]
    requirements = ["FR-004"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Elliptic subdiagrams are faces (second part of T005). Let the rank of L be n + 1, R a finite set with `IsChamberWithWalls L t R` and (r, r′) ≥ 0 for distinct r, r′ ∈ R (the library's sign: walls of a chamber pair non-negatively). Prove `exists_mem_face_of_isElliptic`: for S ⊆ R elliptic there is p in the open positive cone (component of t) with (p, s) = 0 for s ∈ S and (p, r) > 0 for r ∈ R ∖ S. Proof: take x₀ in `rootInteriorCone L t R` and let p be its orthogonal projection to S^⊥, p = x₀ − Σ d_s s with G_S d = ((x₀, s))_s. The matrix −G_S is positive definite with non-positive off-diagonal entries, so its inverse has non-negative entries (prove this: if −G_S d′ ≥ 0, split d′ into positive and negative parts and pair with the negative part); hence d ≤ 0, (p, r) = (x₀, r) + Σ |d_s| (s, r) > 0 for r ∉ S, and p² = x₀² − (Σ d_s s)² ≥ x₀² > 0 because span S is negative definite. Consequences: the elements of S are linearly independent; the face F_S = {x in the closed chamber : (x, s) = 0, s ∈ S} spans S^⊥ and has dimension n + 1 − |S| (points of S^⊥ near p satisfy the same strict inequalities); with the direction of T005, `isElliptic_iff_face`: S is elliptic iff F_S meets the open positive cone. The case |S| = 1 shows that every r ∈ R is a wall with a facet. Example: for `gramExample` the faces of {r₁, r₂} and {r₂, r₃} are the two finite vertices of the triangle. Catalogue items whose formal content this task gives: `lorentzian-lattices.subdiagrams`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/CoxeterSubdiagrams.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U07: T501
Paths: LeanCategories/Lattices/Valued/CoxeterSubdiagrams.lean, LeanCategories/Lattices/Valued/Checks/Folding.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T501 id = "T501"
    order = 7
    prerequisites = ["T500"]
    requirements = ["FR-004"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Parabolic subdiagrams are ideal vertices (third part of T005). Hypotheses of T500. (1) `idealVertex_of_isParabolic`: if S ⊆ R is parabolic of rank n − 1, then the closed cone {x : (x, r) ≥ 0, r ∈ R} meets S^⊥ in one isotropic ray. Proof: on each component S_i the null vector of G_{S_i} can be chosen with all coefficients positive (T005's sign pattern, connectedness), giving e_i = Σ c_s s; e_i ≠ 0 since (x₀, e_i) > 0 for x₀ in the chamber; the e_i are isotropic and pairwise orthogonal, hence proportional in signature (1, n), to one e; so span S has dimension rank + 1 = n, S^⊥ = ℝe, and (e, r) ≥ 0 for every r ∈ R. (2) Converse `isParabolic_of_idealVertex`: if e is an isotropic vector of the closed cone, S = {r ∈ R : (r, e) = 0}, span S = e^⊥ and e = Σ_{s ∈ S} c_s s with all c_s > 0, then S is parabolic of rank n − 1 (split e along the components of S; each part is isotropic and non-zero, so each component is semidefinite with a positive null vector). The positivity hypothesis on e is needed: without it a component of S can be elliptic, and the chamber then has infinite volume at e. Example: for `gramExample`, {r₁, r₃} gives e = r₁ + r₃ with e² = −2 + 4 − 2 = 0. Write the check module `Lattices/Valued/Checks/Folding.lean` with `example`s of T002, T003, T005, T500 and this task. Catalogue items whose formal content this task gives: `lorentzian-lattices.subdiagrams`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/CoxeterSubdiagrams.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Folding.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v5.461: Vinberg's algorithm with a certificate
Deliverable: Vinberg's algorithm as a total function of a Lorentzian reflection datum and a bound into `Option` of a walled fundamental chamber, whose returned chamber carries its proof through the finite-volume criterion; the E₁₀(2) chamber is returned and a small bound returns `none`, in `LeanCategories/Lattices/Valued/VinbergAlgorithmTests.lean`.
Inspect: open `LeanCategories/Lattices/Valued/VinbergAlgorithmTests.lean`: `vinberg e10Datum 2` returns the ten walls `Set.range e10SimpleRoot`, and `vinberg e10Datum 0` is `none`.
Acceptance: just test-push

### Unit U08: T004
Paths: LeanCategories/Lattices/Valued/VinbergAlgorithm.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T004 id = "T004"
    order = 8
    prerequisites = ["T501"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US2] #8 FR-003 (first part). The datum and the candidate roots (research D2, FOUNDATIONS Def. 60.5). In new `Lattices/Valued/VinbergAlgorithm.lean` define `LorentzianReflectionDatum ι` for a finite index type ι with n + 1 elements: a symmetric Gram matrix G : Matrix ι ι ℤ with integral signature (1, n, 0); a control vector t : ι → ℤ with t² > 0 (it fixes the component of the positive cone); a tie-breaking vector g : ι → ℤ with g² > 0, (g, t) > 0 and (g, r) ≠ 0 for every root r with (r, t) = 0; and the list `norms` of the k > 0 with k | 2e, e the exponent of the discriminant group. The lattice of the datum is built as `e10FiniteLattice` is built from `e10BlockGram`. A root is a primitive r with r² < 0 and r² | 2(r, x) for all x; prove that −r² is in `norms` (r² divides 2·div(r) and div(r) divides e for r primitive). Define the computable `rootsAt a k`: the roots with (r, t) = a and r² = −k. It is finite: r − (a/t²)t lies in the negative definite t^⊥ and has square −(k + a²/t²); enumerate coordinate by coordinate by completing squares over ℚ, and prove `mem_rootsAt`. Define `candidates bound : List (ι → ℤ)`: first the indecomposable elements of {r : (r, t) = 0, (r, g) > 0} (as `simpleRootSet` of `RootBaseExists.lean`); then run through the roots with 1 ≤ a ≤ bound in ascending order of a²/k, and accept r when (r, r′) ≥ 0 for every r′ accepted at a strictly smaller value of a²/k. Prove: accepted elements are roots, and t satisfies (t, r) ≥ 0 for each. Catalogue items whose formal content this task gives: `lorentzian-lattices.vinberg`, `lorentzian-lattices.reflective`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/VinbergAlgorithm.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U09: T502
Paths: LeanCategories/Lattices/Valued/VinbergAlgorithm.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T502 id = "T502"
    order = 9
    prerequisites = ["T004"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The finite-volume certificate (second part of T004). For a finite set A of roots of a datum let K_A = {x : (x, r) ≥ 0, r ∈ A} in the real form. Define `rays A` (computable): for every linearly independent n-element subset S of A the primitive integer vectors ± v spanning S^⊥, kept when (v, r) ≥ 0 for all r ∈ A. Define `HasFiniteVolume A`: A spans, and every v ∈ rays A has v² ≥ 0 and (v, t) ≥ 0; it has a `Decidable` instance. Prove `cone_eq_hull_rays`: if A spans, K_A is generated by `rays A` (`PointedCone.fg_iff_dualFG` of `ForMathlib/PointedConeMinkowskiWeyl.lean` gives finite generation; K_A contains no line, and a generator that is not a sum of two non-proportional elements of K_A lies on n independent walls), and `cone_le_closedPositiveCone`: `HasFiniteVolume A` implies that every x ∈ K_A has x² ≥ 0 and (x, t) ≥ 0, as the closed positive cone is convex. In hyperbolic terms: the polyhedron of A is the hull of finitely many ordinary and ideal points. Example: `gramExample` has the three rays with squares 3/2, 0 and 2 up to positive scaling (the diagonal of G⁻¹). Catalogue items whose formal content this task gives: `lorentzian-lattices.finite-volume`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/VinbergAlgorithm.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U10: T503
Paths: LeanCategories/Lattices/Valued/VinbergAlgorithm.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T503 id = "T503"
    order = 10
    prerequisites = ["T502"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Accepted roots are the walls (third part of T004). Let C be the chamber of the reflection group of all roots that contains t + εg for small ε > 0, and call a root r a wall when it is positive on C and r^⊥ contains a facet of C. Prove (1) `exists_wall_pairing_neg`: if a root r is positive on C and not a wall, some wall w has (r, w) < 0. Proof: if (r, w) ≥ 0 for all walls, take x₀ ∈ C; p = x₀ − ((x₀, r)/r²) r satisfies (p, w) ≥ (x₀, w) > 0 for all walls and p² > 0, so p ∈ C, but (p, r) = 0. (2) `distance_lt`: for such r with (r, t) > 0 there is a wall w with (r, w) < 0 and (w, t)²/|w²| < (r, t)²/|r²|. Proof: with w from (1), m = 2(r, w)/w² and m′ = 2(r, w)/r² are positive integers; s_w(r) = r − m w is a root positive on C, so (r, t) ≥ m (w, t), which gives (r, t)²/|r²| ≥ m m′ (w, t)²/|w²|; equality with (w, t) > 0 forces m m′ = 1 and (s_w(r), t) = 0, and then r′ = s_w(r) is a root with (r′, t) = 0 and (r, r′) = r′²/2 < 0, so a wall w′ with (w′, t) = 0 has (r, w′) < 0. (3) `mem_candidates_iff`: r ∈ `candidates bound` iff r is a wall of C with (r, t) ≤ bound, by induction on the distance: two walls pair non-negatively, and the wall found in (2) has (w, t) ≤ (r, t). The argument is that of Vinberg, *On groups of unit elements of certain quadratic forms*, Math. USSR Sbornik 16 (1972). Catalogue items whose formal content this task gives: `lorentzian-lattices.walls`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/VinbergAlgorithm.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U11: T504
Paths: LeanCategories/Lattices/Valued/VinbergAlgorithm.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T504 id = "T504"
    order = 11
    prerequisites = ["T503"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The algorithm (fourth part of T004). Prove `no_further_wall`: if A = `candidates bound` satisfies `HasFiniteVolume`, every wall of C is in A. Proof: a wall s ∉ A pairs non-negatively with all r ∈ A (T503), so s ∈ K_A, so s² ≥ 0 by T502, against s² < 0. Hence C = {x in the open positive cone : (x, r) > 0, r ∈ A} and `IsChamberWithWalls` holds for A. Define `WalledChamber D`: a finite set `walls` with the proof of `IsChamberWithWalls` at t for the lattice of D; and `vinberg D bound : Option (WalledChamber D)`, equal to `some` of the candidates when `HasFiniteVolume` holds and to `none` otherwise. The function is total; no statement is made that some bound succeeds (research D2). Catalogue items whose formal content this task gives: `lorentzian-lattices.vinberg`, `lorentzian-lattices.chamber`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/VinbergAlgorithm.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U12: T505
Paths: LeanCategories/Lattices/Valued/VinbergAlgorithmTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T505 id = "T505"
    order = 12
    prerequisites = ["T504"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Tests of the algorithm (fifth part of T004). In new `Lattices/Valued/VinbergAlgorithmTests.lean` define `e10Datum` on ι = Fin 2 ⊕ Fin 8 with G = `e10BlockGram` (the lattice E₁₀(2) = U(2) ⊥ E₈(2), determinant −1024, exponent 2, all roots of square −4), t = e + f in the block U(2) (t² = 4) and g = `e10InteriorPoint` (g² = 2480, and (g, r) = 2 for each of the ten simple roots). Nine simple roots have (r, t) = 0 (f − e and the eight of E₈) and the tenth, e − θ with θ the highest root of E₈, has (r, t) = 2. Pairings in E₁₀(2) are even, so no root has (r, t) = 1. Prove `vinberg_e10 : ∃ c, vinberg e10Datum 2 = some c ∧ (c.walls : Set (Fin 2 ⊕ Fin 8 → ℤ)) = Set.range e10SimpleRoot`: by `e10_isChamberWithWalls` the ten simple roots are the walls of the chamber of g, so `mem_candidates_iff` (T503) identifies the candidates without an enumeration of the box; `HasFiniteVolume` follows from the ten rays dual to the simple roots (`e10DualVector`), whose squares are positive except one isotropic ray. Prove `vinberg_e10_zero : vinberg e10Datum 0 = none`: the nine roots with (r, t) = 0 do not span."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/VinbergAlgorithmTests.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v5.462: The Wythoff coarsening as a functor from folded chamber data to rational fans
Deliverable: folded chamber data as a category, the Coxeter system of a folded chamber of finite volume, the Wythoff coarsening of its Coxeter fan along an elliptic set of inactive walls as a rational fan that is invariant under the reflection group and locally finite in the open positive cone, its functoriality, and the comparison with the coarsened family of lean-categories 002 T121.
Inspect: open `LeanCategories/Lattices/Valued/WythoffFunctorTests.lean`: for E₁₀(2) with the identity involution, J = ∅ gives the Coxeter fan and J = {one wall} merges each chamber with its mirror image; invariance under a simple reflection and local finiteness at the interior point appear as elaborating examples.
Acceptance: just test-push

### Unit U13: T006
Paths: LeanCategories/Lattices/Valued/FoldedChamberDatum.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T006 id = "T006"
    order = 13
    prerequisites = ["T505", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/GroupTheory/Coxeter/DiagramAutomorphism/FixedSubgroup.lean`. Differences: the group of the folded datum. Left to do here: the folded chamber data. [US3] #24 FR-005 (first part). Folded chamber data (research D3). In new `Lattices/Valued/FoldedChamberDatum.lean` define `FoldedChamberDatum`: an even `L : FiniteProjectiveLatticeCat ℤ ℤ` with `integralSignature L = (1, n, 0)`; an involution σ; a finite wall family R and w with the hypotheses of `foldingChamberTheorem` (T002), σ permuting R; the folded walls R_f = `foldedRootSet σ (Set.range R)`, with (r, r′) ≥ 0 for distinct r, r′ ∈ R_f; finite volume of the folded chamber: every x of the real form V of M^σ with (x, r) ≥ 0 for all r ∈ R_f lies in the closed positive cone (T502 proves this from the rays); and a set J ⊆ R_f of inactive walls that is elliptic (T005). R_f may be linearly dependent. Write K for the cone {x ∈ V : (x, r) ≥ 0, r ∈ R_f}. Morphisms (L, σ, R, J) → (L′, σ′, R′, J′): isometries φ : L ≅ L′ with φσ = σ′φ, φ(R) = R′, φ(J) = J′ and φ(w) in the component of w′; prove the category laws (`FoldedChamberDatumCat`, a groupoid) and give the forgetful functor (L, σ, R, J) ↦ M^σ to lattices. Positive example: E₁₀(2) with σ = 1, R = `e10SimpleRoot`, J = ∅. Separating example: the swap of U is not an object (`uSwapIsometry` preserves no chamber). Catalogue items whose formal content this task gives: `lorentzian-lattices.wythoff`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FoldedChamberDatum.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U14: T506
Paths: LeanCategories/ForMathlib/Coxeter/ExchangeCriterion.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T506 id = "T506"
    order = 14
    prerequisites = ["T006", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `ofExchange` in `TauCeti/GroupTheory/Coxeter/ExchangeCondition.lean`; the file `TauCeti/GroupTheory/Coxeter/Geometric/Chamber.lean`. Differences: the exchange condition gives a Coxeter system. Left to do here: the passage from half-spaces to the exchange condition. A criterion for Coxeter systems (second part of T006; the library and Mathlib have the exchange condition of a Coxeter system but not its converse). In new `ForMathlib/Coxeter/ExchangeCriterion.lean` let W be a group, s : B → W with s_i² = 1, s_i ≠ 1, generating W, and P_i ⊆ W sets with: (a) 1 ∈ P_i; (b) w ∈ P_i implies s_i w ∉ P_i; (c) w ∈ P_i and w s_j ∉ P_i imply s_i w = w s_j. Prove (1) for word length ℓ: ℓ(s_i w) > ℓ(w) iff w ∈ P_i, and the exchange condition; (2) `CoxeterSystem.ofHalfSpaces : CoxeterSystem M W` with `simple i = s i`, where M_ij is the order of s_i s_j (0 when infinite). Proof of (2): the map from the group presented by M is surjective; for injectivity prove Matsumoto's lemma (two reduced words of one element are related by the relations s_i s_j ⋯ = s_j s_i ⋯ of length M_ij) by induction on the length from (1). Source: Bourbaki, *Lie Groups and Lie Algebras*, Ch. IV §1, nos. 5–7 (Prop. 4, Thm. 1, Prop. 6). Example: the symmetric group on three letters with P_i = {w : w⁻¹(i) < w⁻¹(i+1)}."
    acceptance = "`just test-file LeanCategories/ForMathlib/Coxeter/ExchangeCriterion.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U15: T507
Paths: LeanCategories/Lattices/Valued/FoldedChamberDatum.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T507 id = "T507"
    order = 15
    prerequisites = ["T506"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The Coxeter system and the fundamental domain of the folded chamber (third part of T006). For D let C be the open chamber of R_f and W the group generated by the reflections s_r, r ∈ R_f. Mirrors of roots of M^σ are permuted by W and none meets C. (1) `D.coxeterSystem`: apply T506 with P_r = {w : (r, ·) > 0 on wC}. For (c): if wC and w s_{r′}C lie on different sides of r^⊥, a point p of the facet of r′ (T500 with S = {r′}) has wp in both closures, so r^⊥ ⊇ w(facet), r^⊥ = w r′^⊥ and s_r = w s_{r′} w⁻¹. (2) `coxeterMatrix_eq`: c = (r, r′)²/(r² r′²) is a quarter of a product of two integers; c = 0, 1/4, 1/2, 3/4 gives order 2, 3, 4, 6 and c ≥ 1 gives infinite order. (3) `mem_parabolic_of_smul_mem`: for y, y′ ∈ K with w y = y′, y = y′ and w lies in the parabolic subgroup W_Z, Z = {r ∈ R_f : (r, y) = 0}. Proof by induction on ℓ(w): for w ≠ 1 take a left descent r; then (r, y′) ≥ 0, and w⁻¹r is negative on C, so (w⁻¹r, y) ≤ 0; both are (r, y′) = 0, so s_r y′ = y′; replace w by s_r w. K is the closure of C by finite volume, so this includes the isotropic points of K. Catalogue items whose formal content this task gives: `lorentzian-lattices.weyl-group`, `lorentzian-lattices.coxeter-diagram`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FoldedChamberDatum.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U16: T508
Paths: LeanCategories/Lattices/Valued/WythoffGeometric.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T508 id = "T508"
    order = 16
    prerequisites = ["T507"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The generalized chamber (fourth part of T006). In new `Lattices/Valued/WythoffGeometric.lean` let W_J be the subgroup generated by the reflections in J; it is finite, because it acts trivially on J^⊥ and faithfully by isometries on the negative definite lattice ℤJ. Define `D.maximalCone` = {x ∈ V : (x, u r) ≥ 0 for u ∈ W_J, r ∈ R_f ∖ J}, a cone given by finitely many rational inequalities. Prove (1) `maximalCone_eq_iUnion`: it is the union of the uK, u ∈ W_J. ⊇: for r ∈ R_f ∖ J and u ∈ W_J, ℓ(u s_r) > ℓ(u), so u r is positive on C (T507). ⊆: given x, among the u⁻¹x choose the one with the smallest pairing with a point ρ of C (a reflection in r ∈ J with (u⁻¹x, r) < 0 lowers the pairing); then (u⁻¹x, r) ≥ 0 for r ∈ J, and for r ∉ J by the inequalities, so u⁻¹x ∈ K. (2) it is salient and lies in the closed positive cone. (3) for r ∈ R_f ∖ J, `maximalCone ⊓ s_r • maximalCone` = {x ∈ maximalCone : (x, r) = 0}, a face of both. (4) for J = ∅ it is K. Define `D.coarsenedCones`: all faces of all translates g • maximalCone, g ∈ W, and prove g • F ∈ coarsenedCones for F ∈ coarsenedCones. Catalogue items whose formal content this task gives: `lorentzian-lattices.wythoff`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/WythoffGeometric.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U17: T513
Paths: LeanCategories/Lattices/Valued/WythoffGeometric.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T513 id = "T513"
    order = 17
    prerequisites = ["T508", "dzackgarza/lean-categories#1:T136", "dzackgarza/lean-categories#1:T530", "dzackgarza/lean-categories#1:T531", "dzackgarza/lean-categories#1:T121"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The fan laws (fifth part of T006). Prove for D : FoldedChamberDatum that two members F, G of `D.coarsenedCones` satisfy: F ⊓ G is a face of F and of G, and belongs to `D.coarsenedCones`. The proof is that of lean-categories 002 T531 and T121, which uses four inputs, all present here for walls that may be linearly dependent: the statements on Coxeter systems of 002 T136 (minimal double-coset representatives) and 002 T530 (`CoxeterSystem.commute_of_simple_mul_eq`, `CoxeterSystem.parabolic_inf_conj`) applied to `D.coxeterSystem`; the stabilizer theorem T507 (3); the union T508 (1); and the adjacent case T508 (3). Steps: for d a minimal representative of W_J d W_J and p a prefix of a reduced word of d, maximalCone ⊓ d • maximalCone ≤ p • maximalCone; then the intersections along the prefixes are faces by induction, because a face of a cone contained in another face is a face of that face. Catalogue items whose formal content this task gives: `lorentzian-lattices.coxeter-fan`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/WythoffGeometric.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U18: T509
Paths: LeanCategories/Lattices/Valued/RationalPolyhedralCone.lean, LeanCategories/Lattices/Valued/WythoffFunctor.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T509 id = "T509"
    order = 18
    prerequisites = ["T513"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Rational fans and local finiteness (sixth part of T006). In `RationalPolyhedralCone.lean` define `RationalFan i`: the fields of `Fan i` without `finite_cones` (FOUNDATIONS Def. 58.4 does not require finiteness), `Fan.toRationalFan`, morphisms (an additive map of lattices whose ℚ-extension carries every cone into a cone) and the category `RationalFanCat`; `RationalFan.IsInvariant G`; and `RationalFan.IsLocallyFiniteOn U`: every point of U has a neighbourhood that meets finitely many cones. In new `WythoffFunctor.lean` define `D.wythoffFan` on the lattice M^σ: its cones are the σ_ℚ = {x ∈ M^σ ⊗ ℚ : x ∈ σ}, σ ∈ `D.coarsenedCones`; σ is cut out by finitely many rational inequalities, so σ_ℚ is finitely generated (`PointedCone.fg_iff_dualFG`), dense in σ, and faces correspond. The laws come from T513. Prove `wythoffFan_isInvariant` for W and for the isometries of M^σ that preserve R_f and J, and `wythoffFan_isLocallyFiniteOn` on the open positive cone: a compact set there meets finitely many mirrors (`weylchamberMirrors_locallyFiniteOn_sheet` of `AETHypotheses.lean`), hence finitely many wK and finitely many cones. It is not locally finite at an isotropic ray of K whose stabilizer in W is infinite, which is why U is the open cone. Catalogue items whose formal content this task gives: `polyhedral-fans.fan`, `polyhedral-fans.from-cones`, `lorentzian-lattices.coxeter-fan`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/RationalPolyhedralCone.lean`, `just test-file LeanCategories/Lattices/Valued/WythoffFunctor.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U19: T510
Paths: LeanCategories/Lattices/Valued/WythoffFunctor.lean, LeanCategories/Lattices/Valued/WythoffFunctorTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T510 id = "T510"
    order = 19
    prerequisites = ["T509"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The functor (seventh part of T006). Define `wythoffFunctor : FoldedChamberDatumCat ⥤ RationalFanCat`, D ↦ `D.wythoffFan`: an isomorphism φ restricts to M^σ ≅ M′^{σ′} and carries R_f to R′_f and J to J′, hence maximalCone to maximalCone and W to W′; prove `map_id` and `map_comp`. Prove `coxeterFan_refines`: every cone of the fan for J = ∅ (the Coxeter fan) lies in a cone of the fan for J, so the identity of M^σ is a morphism of rational fans. In new `WythoffFunctorTests.lean`, for E₁₀(2) with σ = 1: J = ∅ gives maximalCone = K; J = {r} gives maximalCone = K ∪ s_r K; the invariance under a simple reflection and local finiteness at `e10InteriorPoint`. Catalogue items whose formal content this task gives: `polyhedral-fans.fan-morphism`, `polyhedral-fans.refines`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/WythoffFunctor.lean`, `just test-file LeanCategories/Lattices/Valued/WythoffFunctorTests.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U20: T007
Paths: LeanCategories/Lattices/Valued/WythoffGeometric.lean, LeanCategories/Lattices/Valued/WythoffFunctorTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T007 id = "T007"
    order = 20
    prerequisites = ["T510", "dzackgarza/lean-categories#1:T121"]
    requirements = ["FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "[US3] #24. Comparison with the coarsened family of lean-categories 002 T121. That family, `WythoffCoarseningDatum.coarsenedCones`, is built from a Mathlib `RootPairing.Base`, whose simple roots are linearly independent; the family of T508 allows dependent walls, which occur when the chamber is not a simplex. Prove `coarsenedCones_eq`: if E is a `WythoffCoarseningDatum` on the real form of M^σ whose simple roots are R_f with coroots 2(r, ·)/(r, r) and whose inactive set is J, then `E.maximalCone = D.maximalCone` and `E.coarsenedCones = D.coarsenedCones`. State in the docstrings of both that T508 extends the family of 002 and that they agree on the common domain. Apply the theorem to the Lorentzian example of `WythoffInfiniteParabolicExample.lean` when its inactive set is elliptic, and otherwise record in its docstring that its W_J is infinite and it is outside the domain of `FoldedChamberDatum`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/WythoffGeometric.lean`, `just test-file LeanCategories/Lattices/Valued/WythoffFunctorTests.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v5.463: Affine toric schemes of lattice cones and the toric scheme of a fan
Deliverable: the semigroup S_σ = σ^∨ ∩ M of lattice points of the dual cone, U_σ = Spec k[S_σ], the open immersion U_τ ↪ U_σ of a face, the toric scheme X_Σ as the colimit of its affine charts with the fan of ℙ² giving `ProjectiveSpace k 2`, and the covariant toric functor from fans to schemes over k, in `LeanCategories/AlgebraicGeometry/Toric/ToricSchemeTests.lean`.
Inspect: open `LeanCategories/AlgebraicGeometry/Toric/ToricSchemeTests.lean`: for the cone of ℙ² spanned by e₁, e₂ the face ℝ_{≥0}e₁ gives the localization k[x, y] → k[x, y, y⁻¹], the fan of ℙ² gives `ProjectiveSpace k 2`, and the identity and composition laws of the toric functor appear as elaborating examples.
Acceptance: just test-push

### Unit U21: T008
Paths: LeanCategories/AlgebraicGeometry/Toric/AffineToric.lean, LeanCategories/AlgebraicGeometry/Toric/AffineToricTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T008 id = "T008"
    order = 21
    prerequisites = ["T007", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-006"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `IsLatticeRational.fg_dualSemigroup` in `TauCeti/Geometry/Toric/Algebraic/DualSemigroup/Finiteness.lean`; `affineToricScheme` in `TauCeti/Geometry/Toric/Algebraic/AffineScheme.lean`; `isNormalScheme_affineToricScheme` in `TauCeti/Geometry/Toric/Algebraic/Normal.lean`. Differences: Gordan's lemma for lattice-rational cones, the affine toric scheme and its normality. Left to do here: the translation to the project's cones. [P] [US4] #24 FR-006 (first part). Lattice points of the dual cone (research D4, FOUNDATIONS Def. 59.1). The existing `coneDual σ` is a cone in `Module.Dual ℚ V` and `affineToricRing σ` is the semigroup algebra of all its rational points, which is not k[σ^∨ ∩ M]. For a lattice `N` with `i : N →+ V` (rank N = dim V) and M := `Module.Dual ℤ N`, define `latticeDual i σ : AddSubmonoid M` := {m | ∀ v ∈ σ, 0 ≤ m(v)} (m extended to V over ℚ), `toricRing k i σ := AddMonoidAlgebra k (latticeDual i σ)` and `affineToricChart k i σ := Spec (CommRingCat.of (toricRing k i σ))`. Prove: (1) `latticeDual_fg` (Gordan's lemma) for a toric cone σ (`IsToricCone i σ`): S_σ is a finitely generated monoid (the lattice points of the compact zonotope Σ [0,1] m_j for generators m_j of σ^∨ generate); (2) for a face τ = σ ∩ m₀^⊥ with m₀ ∈ S_σ, `latticeDual_face`: S_τ = S_σ + ℤ_{≥0}(−m₀). Write `AffineToricTests.lean` with the cone of ℙ² spanned by e₁, e₂: S_σ = ℕ² and the face ℝ_{≥0}e₁ gives S_τ = ℕ × ℤ. Catalogue items whose formal content this task gives: `rational-cones.dual`, `rational-cones.to-monoids`, `toric-varieties.affine`."
    acceptance = "`just test-file LeanCategories/AlgebraicGeometry/Toric/AffineToric.lean`, `just test-file LeanCategories/AlgebraicGeometry/Toric/AffineToricTests.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U22: T511
Paths: LeanCategories/AlgebraicGeometry/Toric/AffineToric.lean, LeanCategories/AlgebraicGeometry/Toric/AffineToricTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T511 id = "T511"
    order = 22
    prerequisites = ["T008", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-006"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `isLocalization_away_affineCoordinateRingMap_inf_ker`, `isOpenImmersion_affineToricSchemeMap_inf_ker` in `TauCeti/Geometry/Toric/Algebraic/FaceLocalization.lean`. Differences: the face cut out by a lattice functional. Left to do here: the translation to the project's faces. The open immersion of a face (second part of T008). For a face τ ≼ σ with τ = σ ∩ m₀^⊥, m₀ ∈ S_σ, prove that the inclusion k[S_σ] → k[S_τ] is the localization at χ^{m₀} (`IsLocalization.Away (χ^{m₀}) (toricRing k i τ)`, from `latticeDual_face`), hence `affineToricChartMap : affineToricChart k i τ ⟶ affineToricChart k i σ` is an open immersion by Mathlib `AlgebraicGeometry.IsOpenImmersion.of_isLocalization`; prove its identity and composition laws. Every face of a toric cone has such an m₀ (a face is σ ∩ m^⊥ for m in the relative interior of τ^⊥ ∩ σ^∨, and a rational m can be scaled into M). Example: k[x, y] → k[x, y, y⁻¹] for the face ℝ_{≥0}e₁. Catalogue items whose formal content this task gives: `toric-varieties.affine`."
    acceptance = "`just test-file LeanCategories/AlgebraicGeometry/Toric/AffineToric.lean`, `just test-file LeanCategories/AlgebraicGeometry/Toric/AffineToricTests.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U23: T009
Paths: LeanCategories/AlgebraicGeometry/Toric/ToricScheme.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T009 id = "T009"
    order = 23
    prerequisites = ["T511", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-007"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `algebraicRealization`, `affineToricDiagram` in `TauCeti/Geometry/Toric/Algebraic/Fan/Scheme.lean`; `isNormalScheme_algebraicRealization` in `TauCeti/Geometry/Toric/Algebraic/Fan/Normal.lean`. Differences: the scheme of a finite fan, with its affine charts and separatedness. Left to do here: infinite fans, if the project's definition allows them. [US4] #24 FR-007 (first part). The toric scheme of a fan (FOUNDATIONS Def. 59.2). In new `AlgebraicGeometry/Toric/ToricScheme.lean` build `Fan.toricScheme k Φ` by Mathlib `AlgebraicGeometry.Scheme.GlueData`: index set the cones of Φ, U_σ := `affineToricChart k i σ`, V_{στ} := the chart of σ ∩ τ (a face of both, field `inf_isFaceOf_left`) with its open immersions of T511, transition maps the identity of U_{σ∩τ}; the cocycle condition holds because all maps are induced by inclusions of monoids. Separatedness: prove S_{σ∩τ} = S_σ + S_τ (separation lemma: σ and τ are separated by an m ∈ σ^∨ ∩ (−τ)^∨ ∩ M with σ ∩ m^⊥ = σ ∩ τ = τ ∩ m^⊥), so U_{σ∩τ} → U_σ ×_k U_τ is a closed immersion, and conclude `Fan.toricScheme_isSeparated`. Prove that the glued scheme is the colimit of `Fan.affineToricDiagram` rebuilt on the charts `affineToricChart` (`toricScheme_isColimit`). Catalogue items whose formal content this task gives: `toric-varieties.from-fan`, `toric-varieties.to-schemes`."
    acceptance = "`just test-file LeanCategories/AlgebraicGeometry/Toric/ToricScheme.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U24: T512
Paths: LeanCategories/AlgebraicGeometry/Toric/ToricScheme.lean, LeanCategories/AlgebraicGeometry/Toric/ToricSchemeTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T512 id = "T512"
    order = 24
    prerequisites = ["T009", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-007"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the directory `TauCeti/Geometry/Toric/Algebraic/Fan/ProjectiveSpace/`. Differences: ℙⁿ for every n, with the comparison to Proj. Left to do here: the case n = 2 in the project's names. ℙ² from its fan (second part of T009). The fan of ℙ² in ℤ²: rays e₁, e₂, −e₁ − e₂, three maximal cones. Prove `toricScheme_P2 : Fan.toricScheme k fanP2 ≅ ProjectiveSpace k 2` (`Schemes/Varieties.lean`) by matching the three charts with the standard affine opens D₊(x_i) of Proj k[x₀, x₁, x₂]: the cone spanned by e₁, e₂ has S_σ = ℕ² with k[S_σ] = k[x₁/x₀, x₂/x₀], and the transition maps agree. Write `ToricSchemeTests.lean` with this example."
    acceptance = "`just test-file LeanCategories/AlgebraicGeometry/Toric/ToricScheme.lean`, `just test-file LeanCategories/AlgebraicGeometry/Toric/ToricSchemeTests.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U25: T010
Paths: LeanCategories/AlgebraicGeometry/Toric/ToricScheme.lean, LeanCategories/AlgebraicGeometry/Toric/ToricSchemeTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T010 id = "T010"
    order = 25
    prerequisites = ["T512", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-007"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the directory `TauCeti/Geometry/Toric/Algebraic/Fan/Category/`; the directory `TauCeti/Geometry/Toric/Algebraic/Fan/TorusAction/`. Differences: the toric morphism of a map of fans, with its functor laws. Left to do here: the translation to the project's category of fans. [US4] #24 FR-007 (second part). The covariant toric functor (research D4). A morphism of fans φ : (N, Φ) → (N′, Φ′) (lattice map whose ℚ-extension carries each cone σ into a cone σ′) induces φ^* : S_{σ′} → S_σ (m′ ↦ m′ ∘ φ), hence U_σ → U_{σ′}; these maps agree on overlaps (choose the smallest cone σ′ containing φ(σ), which exists because cones of Φ′ meet in faces) and glue to `toricMorphism φ : Fan.toricScheme k Φ ⟶ Fan.toricScheme k Φ′`. Define the category of fans (`FanCat`, finite fans of `RationalPolyhedralCone.lean` with these morphisms) and `toricFunctor k : FanCat ⥤ Over (Spec k)`; prove `map_id`, `map_comp`. Example in `ToricSchemeTests.lean`: the identity of the ℙ² fan and the projection of the fan of ℙ¹ × ℙ¹ onto the fan of ℙ¹. Catalogue items whose formal content this task gives: `toric-varieties.morphisms`, `polyhedral-fans.fan-morphism`."
    acceptance = "`just test-file LeanCategories/AlgebraicGeometry/Toric/ToricScheme.lean`, `just test-file LeanCategories/AlgebraicGeometry/Toric/ToricSchemeTests.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v5.464: Calculate the charge of a Looijenga pair under blowups
Deliverable: The boundary cycle of a toric surface has charge Q = 12 − D² − n. A corner blowup preserves the charge and an interior blowup increases it by one. The registry exposes the constructions from folded chamber data and fans to toric schemes.
Inspect: In `LeanCategories/AlgebraicGeometry/Toric/LooijengaPair.lean` check charge zero for the triangle of ℙ² and the square of F_a. Blow up the triangle at a corner and then compare with an interior blowup. Match the four rows in `SnapshotTests.lean` to `FOUNDATIONS.md` sections 58–60 and the measured results in `spec.md`.
Acceptance: just test-push

### Unit U26: T011
Paths: LeanCategories/AlgebraicGeometry/Toric/LooijengaPair.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T011 id = "T011"
    order = 26
    prerequisites = ["T010", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-008"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `IsLogCalabiYauPair` in `TauCeti/AlgebraicGeometry/LogCalabiYau/Basic.lean`; `CornerBlowupChain` in `TauCeti/Geometry/LogCalabiYau/Cycle/Monodromy.lean`; the directory `TauCeti/Geometry/Toric/Algebraic/Surface/Period/`. Differences: log Calabi–Yau pairs, the cycle with corner blowups and monodromy, periods of toric surfaces. Left to do here: the charge 12 − D² − n and the project's category of pairs. [P] [US4] #8 FR-008. Looijenga pairs (research D6; Gross–Hacking–Keel, *Mirror symmetry for log Calabi–Yau surfaces I*, Publ. Math. IHÉS 122 (2015), §1). In new `AlgebraicGeometry/Toric/LooijengaPair.lean` define `LooijengaCycle`: n ≥ 1 and the self-intersections d : Fin n → ℤ of the components D_i of the anticanonical cycle, with `selfIntersection` D² := Σ d_i + 2n for n ≥ 2 (adjacent components meet once; for n = 2 the two components meet twice) and D² := d₀ for n = 1 (an irreducible nodal curve); `charge` Q := 12 − D² − n. Operations: `cornerBlowup i` (blow up the node D_i ∩ D_{i+1}: insert −1 between them and lower d_i and d_{i+1} by 1; for n = 1 the new cycle is (d₀ − 4, −1)) and `interiorBlowup i` (blow up a smooth point of D: lower d_i by 1). Prove `charge_cornerBlowup`: Q is unchanged (D² drops by 1, n rises by 1), and `charge_interiorBlowup`: Q rises by 1 (D² drops by 1). Examples: ℙ² with the triangle (1, 1, 1): D² = 9, Q = 0; F_a with (a, 0, −a, 0): D² = 8, Q = 0. Define `toricCycle` of a smooth complete 2-dimensional fan with rays v_1, …, v_n in cyclic order by v_{i−1} + v_{i+1} = −d_i v_i, and prove `charge_toricCycle_P2`, `charge_toricCycle_hirzebruch`. The geometric pair (Y, D) with Y a smooth projective rational surface is not built here; its catalogue tasks use these declarations for the numerical invariants. Catalogue items whose formal content this task gives: `algebraic-surfaces.looijenga-pair`, `algebraic-surfaces.corner-blow-up`."
    acceptance = "`just test-file LeanCategories/AlgebraicGeometry/Toric/LooijengaPair.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U27: T012
Paths: LeanCategories/Catalogue/Semantics/Lattices/Valued/FoldedChamberData.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T012 id = "T012"
    order = 27
    prerequisites = ["T011"]
    requirements = ["FR-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "FR-009. Registry rows for the four categories of this feature with their structural functors: folded chamber data (`FoldedChamberDatumCat`, forgetful functor to lattices; new `Catalogue/Semantics/Lattices/Valued/FoldedChamberData.lean`), rational fans and fans (`RationalFanCat`, `FanCat`, the inclusion of finite fans), toric schemes (`toricFunctor k`, in `Catalogue/Semantics/Algebra/Schemes.lean`) and Looijenga cycles (the free category `CategoryTheory.Paths` on the quiver with vertices `LooijengaCycle` and one arrow per corner or interior blowup, in the same file). Follow the form of the existing rows in those directories. Check: `Catalogue/Registry/SnapshotTests.lean` lists the four rows."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` report no error, no `sorry`, no deprecated name and no lint warning; the snapshot test lists the four rows. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U28: T013
Paths: FOUNDATIONS.md
Budget: 1h
Agent: standard
- [ ] T013 id = "T013"
    order = 28
    prerequisites = ["T012"]
    requirements = ["FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Update the \"Lean realization status\" paragraphs of `FOUNDATIONS.md` §§58–60 that this feature changes (research D6 of lean-categories 003): §58 names `RationalFan`, `FanCat` and `wythoffFan`; §59 names `latticeDual`, `affineToricChart`, `Fan.toricScheme` and `toricFunctor`; §60 names `foldingChamberTheorem`, `IsElliptic`, `IsParabolic` and `vinberg`. Each named declaration exists at this revision."
    acceptance = "`grep` finds each declaration named in §§58–60 in `LeanCategories/`; `just test-commit` passes."

### Unit U29: T014
Paths: specs/006-reflection-and-toric-geometry/spec.md
Budget: 1h
Agent: standard
- [ ] T014 id = "T014"
    order = 29
    prerequisites = ["T013"]
    requirements = ["FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Feature gate: every requirement of spec.md holds, the success-criteria table is measured at the milestone revision (SC-001 to SC-006) and written into the spec. Performs no other work."
    acceptance = "`just test-push` passes; spec.md records the measured success criteria."

<!-- itree-task-document:v1:end -->
