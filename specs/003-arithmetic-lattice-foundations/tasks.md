# Tasks for arithmetic lattice foundations at their natural generality [dzackgarza/lean-categories#7](https://github.com/dzackgarza/lean-categories/issues/7)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `003-arithmetic-lattice-foundations`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v4.11: Correlation maps, perfection, integrality and coordinate presentations of formed modules
Deliverable: the correlation maps, radicals, perfection and unimodularity predicates of W-valued forms with their comparison theorems; scale and norm ideals under sums, powers, tensor products and base change; the quadratic–bilinear maps D and P; the fibre and value-change comparisons; the Gram-matrix category SymMat_n(R) with its equivalence to coordinate lattices; the symmetric monoidal orthogonal sum of quadratic modules with degree-2 representability; and the check module `LeanCategories/Lattices/Valued/Checks/Formed.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Formed.lean`: each comparison theorem and each separating example of this milestone appears there as one `example` that elaborates.
Acceptance: just test-push

### Unit U163: T558
Paths: lakefile.toml, lake-manifest.json, docs/agents/reuse-gate.md, COMPLAINTS.md
Budget: 2h
Agent: standard
- [ ] T558 id = "T558"
    order = 0
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Build TauCeti against this repository's Mathlib pin and make it a dependency, or record that its declarations are ported. TauCeti (https://github.com/TauCetiProject/TauCeti, Apache-2.0) proves many statements that open tasks of features 003 to 009 and 015 to 018 ask for; those tasks name the declarations. At revision `454fb9bf9e66b47ee768e8cc4761c5f3cf6741db` it is on the same Lean toolchain as this repository and on another Mathlib commit, and nobody has built it against this repository's Mathlib pin. Add it to `lakefile.toml` at that revision, or at a later one that fits the pin better, and build the modules that the tasks name. If they build, keep the dependency and record the revision. If they do not and no revision of TauCeti fits the pin, remove the dependency and record in `docs/agents/reuse-gate.md` that the named declarations are ported file by file with a provenance comment. Either result answers the tasks that depend on this one."
    acceptance = "`lake build` of the TauCeti modules named in the `formalization_search` records of features 003 to 009 and 015 to 018 exits with status 0 and `just test-push` passes; or `docs/agents/reuse-gate.md` states the revisions tried, the first error of each, and that the declarations are ported. The entry on comodules in `COMPLAINTS.md` states the same result."

### Unit U01: T547
Paths: LeanCategories/Modules/Bilinear/Valued/ShiftForm.lean
Budget: 1h
Agent: open-high
- [x] T547 id = "T547"
    order = 1
    prerequisites = []
    requirements = ["FR-001", "FR-002"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Give a form that is left but not right nondegenerate. Agent: open-high. Let `V` be the rational vector space of finitely supported sequences and `b(x, y) = ∑ i, x i * y (i + 1)`. The left radical of `b` is `0` and the right radical is the line of the first basis vector. So `b` is left nondegenerate and not right nondegenerate. The example shows that the two conditions of `Fixed.lean` are different. It needs infinite dimension: a form with values in a domain on a finite free module has left radical `0` exactly when its Gram determinant is not `0`, and then its right radical is `0`. The record gives the text of the file, the hints and the check. Full text: [records/units/T547.md](records/units/T547.md)."
    acceptance = "`just test-file LeanCategories/Modules/Bilinear/Valued/ShiftForm.lean` and the check file of the record, `just test-file .tmp/T547Check.lean`, exit with status 0; `just test-commit` passes."

### Unit U02: T549
Paths: LeanCategories/Modules/Bilinear/Valued/Fixed.lean
Budget: 0.5h
Agent: open-high
- [x] T549 id = "T549"
    order = 2
    prerequisites = []
    requirements = ["FR-001", "FR-002"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Compare the two radicals of a symmetric form. Agent: open-high. For a form `b` with values in `W`: `λ(x)(y) = b(x, y)` and `ρ(y)(x) = b(x, y)`. If `b` is symmetric, then `ρ = λ`, the left radical equals the right radical, and left separation is equivalent to right separation. Consumers with a symmetric form can use one radical and one separation condition. The record gives the text of the file, the hints and the check. Full text: [records/units/T549.md](records/units/T549.md)."
    acceptance = "`just test-file LeanCategories/Modules/Bilinear/Valued/Fixed.lean` and the check file of the record, `just test-file .tmp/T549Check.lean`, exit with status 0; `just test-commit` passes."

### Unit U03: T548
Paths: LeanCategories/Modules/Bilinear/Valued/Total.lean
Budget: 0.5h
Agent: open-standard
- [x] T548 id = "T548"
    order = 3
    prerequisites = []
    requirements = ["FR-001", "FR-002"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Define perfect forms in the total category. Agent: open-standard. An object of the total category `BilWFormCat R` is left perfect when `x ↦ b(x, -)` is bijective, right perfect when `y ↦ b(-, y)` is bijective, and perfect when both hold. A perfect form is nondegenerate. The inclusion of the forms with values in a fixed module `W` preserves and reflects left, right and two-sided nondegeneracy and perfection. `Fixed.lean` has the predicates for a fixed value module; after this unit a statement about them can be moved to the total category and back. The record gives the text of the file, the hints and the check. Full text: [records/units/T548.md](records/units/T548.md)."
    acceptance = "`just test-file LeanCategories/Modules/Bilinear/Valued/Total.lean` and the check file of the record, `just test-file .tmp/T548Check.lean`, exit with status 0; `just test-commit` passes."

### Unit U04: T001
Paths: LeanCategories/Modules/Bilinear/Valued/Fixed.lean, LeanCategories/Modules/Bilinear/Valued/Total.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T001 id = "T001"
    order = 4
    prerequisites = ["T547", "T549", "T548"]
    requirements = ["FR-001", "FR-002"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Publish the correlation maps, radicals and perfection of a W-valued form (N01, N02). Setting: R commutative, M and W R-modules, b : M →ₗ[R] M →ₗ[R] W. T549 gives the evaluation of the two correlation maps and their comparison for symmetric b, T548 gives perfection in the total category, and T547 gives the form that is left and not right nondegenerate. This task collects them: import `Modules/Bilinear/Valued/ShiftForm.lean` in `LeanCategories/All.lean`, add the rows of the new definitions `shiftBilinMap`, `shiftForm`, `BilWFormCat.IsLeftPerfect`, `BilWFormCat.IsRightPerfect` and `BilWFormCat.IsPerfect` to `FOUNDATIONAL_DEFINITIONS.tsv`, and name them in the corpus mapping. Replace the deprecated names that `Fixed.lean` and `Total.lean` use today, among them `TensorProduct.induction_on` by `TensorProduct.inductionOn`. The fraction-field statement for scalar-valued symmetric forms on finite projective modules over a domain is the existing `isFractionFieldNondegenerate_iff_isFractionFieldPerfect` of `Lattices/Valued/MetricDual.lean`; the mapping cites it. Source: [@MH73, §I.1]. Decision: D5. Catalogue items whose formal content T547 to T549 and the present files give: `031.left-adjoint-map`, `031.right-adjoint-map`, `031.transpose`, `031.left-radical`, `031.nondegenerate`, `031.perfect`, `032.radicals`."
    acceptance = "`just test-file` on `Fixed.lean`, `Total.lean` and `ShiftForm.lean` of `LeanCategories/Modules/Bilinear/Valued/` reports no error, no `sorry`, no deprecated name and no lint warning. `LeanCategories/All.lean` imports `ShiftForm.lean`, and `just test-file LeanCategories/All.lean` passes. Every new definition has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U05: T002
Paths: LeanCategories/Lattices/Valued/MetricDual.lean, LeanCategories/Lattices/Valued/Sublattice.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T002 id = "T002"
    order = 5
    prerequisites = ["T001"]
    requirements = ["FR-001", "FR-002", "FR-003", "FR-004", "FR-005", "FR-006"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Comparison of nondegeneracy, fraction-field perfection, the integral correlation map, primitive embedding, perfectness and unimodularity (N01–N05), each with its exact hypotheses. Setting: R a domain with fraction field K, L a finite projective R-module with a symmetric R-valued form b, `metricDual R L` the R-submodule of Hom_R(L,K) of `MetricDual.lean`, `toMetricDual` the correlation map L → metricDual. Present: `IsFractionFieldNondegenerate`, `IsFractionFieldPerfect`, `toMetricDual_injective`, `isPerfect_iff_isUnimodular` (under `IsFractionFieldPerfect`), `rieszMetricDualEquiv`, `isFractionFieldPerfect_iff_determinant_ne_zero`. Add in `MetricDual.lean`: (1) `isFractionFieldPerfect_of_isPerfect`: an R-perfect form is K-perfect (localization of a bijective adjoint). (2) `isUnimodular_iff_isPrimitive_range`: for a K-perfect form, `IsUnimodular` holds iff the range of `toMetricDual` is a primitive submodule (in the sense of `IsPrimitiveSubmodule` of `Sublattice.lean`) of the image of Hom_R(L,R). (3) Separating examples, each an `example`: ⟨2⟩ on ℤ is K-perfect, not perfect and not unimodular (its correlation map has cokernel ℤ/2); the zero form on ℤ is not K-nondegenerate; the hyperbolic plane U is perfect and unimodular. The integrality, scale ideal, saturation and orthogonal-sum parts of this row are T500 and T007. Decisions: D5, D9. Catalogue items whose formal content this task gives: `034.forget-form`, `034.lattice`, `034.injective`, `034.rational-space`, `034.rational-space-comparison`, `034.to-rational-lattices`, `034.unimodular`, `rational-lattices.lattice`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/MetricDual.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U06: T500
Paths: LeanCategories/Lattices/Valued/ScaleAndEvenness.lean, LeanCategories/Lattices/Valued/Constructions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T500 id = "T500"
    order = 6
    prerequisites = ["T002", "T558"]
    requirements = ["FR-034"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `scaleIdeal_iSup`, `normIdeal_iSup`, `scaleIdeal_scalarLattice` in `LocalDensityMass/Lattice/OrthogonalSums.lean`; `normIdeal_le_scaleIdeal`, `two_pairing_mem_normIdeal` in `LocalDensityMass/Lattice/LatticeIdeals.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `normIdeal_le_scaleIdeal` in `TauCeti/LinearAlgebra/BilinearForm/Ideals.lean`. Differences: submodules of Aⁿ over a domain A with values in A, not a finite projective lattice with values in K. Left to do here: the statements for lattices with fractional ideals, the twist L(a), and the tensor product. Scale ideal, norm ideal and integrality under the generic operations (the integrality part of T002). Setting: R a Dedekind domain with fraction field K, lattices L with K-valued symmetric form. Present in `ScaleAndEvenness.lean`: `scaleIdeal` s(L) (the fractional ideal generated by b(L,L)), `normIdeal` n(L) (generated by b(x,x)), `IsIIntegral`, `IsIEven`, `isIIntegral_iff_scaleIdeal_le`, `isIEven_iff_normIdeal_le`, sum, power and base-change lemmas. Add: (1) `scaleIdeal_orthogonalSum : s(L ⊥ M) = s(L) + s(M)` and `normIdeal_orthogonalSum` likewise; (2) `scaleIdeal_tensorProductLattice : s(L ⊗ M) = s(L) · s(M)` for the `tensorProductLattice` of `Constructions.lean` (b(x⊗y, x'⊗y') = b(x,x')b(y,y'); the generators multiply); (3) `scaleIdeal_scaleLattice : s(L(a)) = a · s(L)` and `normIdeal_scaleLattice` for `scaleLattice`; (4) `2 • s(L) ≤ n(L) ≤ s(L)` (`two_smul_scaleIdeal_le_normIdeal`, `normIdeal_le_scaleIdeal`), using 2b(x,y) = b(x+y,x+y) − b(x,x) − b(y,y). Examples: L = ⟨1⟩ ⊥ ⟨1⟩ over ℤ has s = n = ℤ; U has s = ℤ, n = 2ℤ; ⟨2⟩ has s = n = 2ℤ. Source: O'Meara §82. Catalogue items whose formal content this task gives: `rational-lattices.scale`, `034.norm`, `034.even`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ScaleAndEvenness.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U07: T554
Paths: LeanCategories/Modules/Quadratic/Valued/DiagonalPolarization.lean
Budget: 1h
Agent: open-high
- [x] T554 id = "T554"
    order = 7
    prerequisites = []
    requirements = ["FR-035"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The diagonal and the polarization, natural in the values. Agent: open-high. For D(b)(x) = b(x, x) and P(q)(x, y) = q(x + y) - q(x) - q(y): D(α∘b) = α∘D(b), P(α∘q) = α∘P(q), P(D(b))(x, y) = b(x, y) + b(y, x), hence 2b for symmetric b, and D(P(q)) = 2q. For b(x, y) = x₁y₂ on ℤ² the value of P(D(b)) at the basis vectors is 1 and not 2. These are the parts (1), (2), (3) of T051 and its first example. The file, its statements, hints and check are given in full. Full text: [records/units/T554.md](records/units/T554.md)."
    acceptance = "just test-file on DiagonalPolarization.lean passes, and the check command of the record prints `accepted`. It repeats the two natural equations, the two composites and the example."

### Unit U08: T555
Paths: LeanCategories/Modules/Bilinear/Valued/SkewSymmetric.lean
Budget: 1h
Agent: open-high
- [x] T555 id = "T555"
    order = 8
    prerequisites = []
    requirements = ["FR-035"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Alternating, skew-symmetric and reflexive forms with values in a module. Agent: open-high. Symmetric and skew-symmetric forms are reflexive: b(x, y) = 0 implies b(y, x) = 0. If W has no element of order two then a skew-symmetric form with values in W is alternating. The form xy mod 2 on ℤ with values in ℤ/2 is skew-symmetric and not alternating. The implication from alternating to skew-symmetric exists in the library, so an alternating form is reflexive too. These are the part (5) of T051 and its second example, with ℤ/2 in place of ½ℤ/ℤ. The file, its statements, hints and check are given in full. Full text: [records/units/T555.md](records/units/T555.md)."
    acceptance = "just test-file on SkewSymmetric.lean passes, and the check command of the record prints `accepted`. It repeats the implications and the example with values in ℤ/2."

### Unit U09: T051
Paths: LeanCategories/Modules/Quadratic/Valued/Total.lean, LeanCategories/Modules/Bilinear/Valued/Properties.lean, LeanCategories/Modules/Quadratic/Valued/Fixed.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: frontier
- [ ] T051 id = "T051"
    order = 9
    prerequisites = ["T554", "T555", "T001"]
    requirements = ["FR-035"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The maps D and P between bilinear and quadratic maps, natural in the value module (N29). Agent: frontier. Delivered by units: the parts (1), (2) and (3) for modules and the example x₁y₂ (T554), the reflexive forms of part (5) and a skew-symmetric form that is not alternating (T555). Definitions, for R commutative and W an R-module: D : Bil_R(M,M;W) → Quad_R(M;W), D(b)(x) = b(x,x) (Mathlib `LinearMap.BilinMap.toQuadraticMap`); P : Quad_R(M;W) → Bil_R(M,M;W), P(q)(x,y) = q(x+y) − q(x) − q(y) (Mathlib `QuadraticMap.polarBilin`). Write in `Modules/Quadratic/Valued/Total.lean`: (1) `toQuadraticMap_natural` and `polarBilin_natural`: for α : W → W', D(α∘b) = α∘D(b) and P(α∘q) = α∘P(q); (2) `polarBilin_toQuadraticMap_of_isSymm`: P(D(b)) = 2b for symmetric b (Mathlib's `polarBilin_toQuadraticMap` gives b + flip b); (3) D(P(q)) = 2q (Mathlib `QuadraticMap.toQuadraticMap_polarBilin`, restated in the formed category); (4) `range_polarBilin_eq` : for W without 2-torsion and M finite projective, the range of P is {b symmetric : b(x,x) ∈ 2W for all x}. Proof: write M as a summand of Rⁿ, extend b to Rⁿ by composing with the projection, choose in a basis e_i the quadratic map q(Σ x_i e_i) = Σ_i x_i² w_i + Σ_{i<j} x_i x_j b(e_i,e_j) with 2w_i = b(e_i,e_i), and restrict. (5) In `Modules/Bilinear/Valued/Properties.lean` the classifiers `isSymmetricBilWForm`, `isAlternatingBilWForm`, `isSkewSymmetricBilWForm` exist; the implication from alternating to skew-symmetric exists too (`isSkewSymmetric_of_isAlternating`), and the reflexive predicate with its implications is in T555; compare it here with Mathlib's `LinearMap.IsRefl` for scalar values. Separating examples: b(x,y) = x₁y₂ on ℤ² has P(D(b))(e₁,e₂) = 1 ≠ 2b(e₁,e₂) = 2; on M = ℤ with W = ℚ/ℤ, b(x,y) = xy/2 is skew-symmetric (b(x,y) = −b(y,x) since 2·(xy/2) = 0 in ℚ/ℤ) and not alternating (b(1,1) = 1/2). Source: FOUNDATIONS §§16–17. Catalogue items whose formal content this task gives: `quadratic-modules.quadratic-map`, `quadratic-modules.polar`, `quadratic-modules.diagonal`, `quadratic-modules.polar-image`, `quadratic-modules.quadratic-refinement`, `032.symmetric`, `032.alternating`, `032.reflexive`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Modules/Quadratic/Valued/Total.lean`, `just test-file LeanCategories/Modules/Bilinear/Valued/Properties.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U10: T003
Paths: LeanCategories/Lattices/Valued/ValueFibration.lean, LeanCategories/Lattices/Valued/ChangeValue.lean, LeanCategories/Lattices/Valued/BaseChange.lean, LeanCategories/Lattices/Valued/Arithmetic.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T003 id = "T003"
    order = 10
    prerequisites = ["T001"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Fibre comparison, value change, scalar extension and the arithmetic lattice locus (N03). Present: `BilinFormsOverRings.fibreEquivalence R W : BilinModuleCat R W ≌ Functor.Fiber BilinFormsOverRings.values ⟨R,W⟩` and `isCofibered_values` (`ValueFibration.lean`), `baseChangeBilWFormIdentityIso`, `baseChangeBilWFormCompositionIso`, `baseChangeIntegral` (`BaseChange.lean`). This task adds the composition laws and the lattice locus. (1) In `ChangeValue.lean`: for α : W → W' and β : W' → W'', the change-of-value functors satisfy `changeValueComp : changeValue (β ∘ α) ≅ changeValue α ⋙ changeValue β` and `changeValueId`, with the equations on objects (M, b) ↦ (M, α∘b); (2) the interchange iso `baseChangeChangeValueIso` between value change by α and scalar extension along R → S (S ⊗ α ∘ (S ⊗ b) = S ⊗ (α∘b)); (3) in `Arithmetic.lean` the full subcategory `ArithmeticLatticeCat R` of fixed-value objects (L, b : L → L → K) with R a Dedekind domain, K = Frac R, L finite projective and b nondegenerate after ⊗K, and `arithmeticLatticeForget` to `BilinModuleCat R K`, with `baseChangeIntegral` restricted to it. The coordinate presentations of the former text are T501 and T502. Source: [@MH73, §§I.1–I.2]. Catalogue items whose formal content this task gives: `031.change-value`, `031.base-change`, `032.fixed-value`, `032.change-value`, `032.base-change`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ChangeValue.lean`, `just test-file LeanCategories/Lattices/Valued/Arithmetic.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U11: T501
Paths: LeanCategories/Lattices/Valued/Based.lean, LeanCategories/Modules/Bilinear/Valued/Based.lean, LeanCategories/Lattices/Valued/SymMat.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T501 id = "T501"
    order = 11
    prerequisites = ["T003"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The Gram-matrix category and its equivalence with coordinate lattices (second part of T003; FOUNDATIONS Def. 21.3). Present: `CoordLatticeCat R n` indexed by `Fin n` only, `coordLatticeToIntegral`, `ofBasis` (`Lattices/Valued/Based.lean`); `gramMatrix`, `changeBasisFunctor`, `gramMatrixFunctor`, `standardForm` (`Modules/Bilinear/Valued/Based.lean`). Write in a new file `Lattices/Valued/SymMat.lean`: (1) `SymMat R ι` for a finite type ι: objects symmetric matrices G : Matrix ι ι R, morphisms G → H the matrices A : Matrix ι ι R with Aᵀ H A = G, composition by matrix product (these are morphisms of SymMat, not of a lattice category); (2) `gramFunctor : CoordLatticeCat R ι ⥤ SymMat R ι` sending a coordinate lattice to its Gram matrix in the selected basis and a morphism to its coordinate matrix, and `ofGramFunctor` back (form x ↦ y ↦ xᵀ G y on ι → R); (3) `coordLatticeEquivSymMat : CoordLatticeCat R ι ≌ SymMat R ι`; (4) generalize `CoordLatticeCat` from `Fin n` to an arbitrary finite index type ι, keeping `CoordLatticeCat R (Fin n)` as an abbreviation so existing uses compile. Check: for G = [[2,1],[1,2]] the composite ofGramFunctor ⋙ gramFunctor is the identity on objects up to the stated iso. Catalogue items whose formal content this task gives: `based-lattices.gram`, `based-lattices.to-gram-matrix`, `based-lattices.change-basis`, `based-lattices.congruent`, `based-lattices.forget-basis`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/SymMat.lean`, `just test-file LeanCategories/Lattices/Valued/Based.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U12: T502
Paths: LeanCategories/Lattices/Valued/Based.lean, LeanCategories/Modules/Bilinear/Valued/Based.lean, LeanCategories/Lattices/Valued/Presented.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T502 id = "T502"
    order = 12
    prerequisites = ["T501"]
    requirements = ["FR-003"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Framed pullbacks and the symmetric form of a finite basis (third part of T003; FOUNDATIONS Def. 21.1). Write in a new file `Lattices/Valued/Presented.lean`: (1) a generating frame of a lattice L is a surjection φ : Rⁿ ↠ L; `framePullback φ` is the form (x,y) ↦ b(φx, φy) on Rⁿ; a basis frame is a frame that is an isomorphism; prove `framePullback_basis_iso : basis frame ⇒ (Rⁿ, framePullback φ) ≅ (L, b)` and `framePullback_comp` for composition of frames; (2) `basisForm_isSymm`: for a finite basis e of M, the form (x,y) ↦ Σ_i e_i*(x) e_i*(y) built from `Module.Basis.coord` is symmetric (if Mathlib has the lemma for `Basis.toDual`, cite it instead of reproving; check with `grep -rn \"toDual\" Mathlib/LinearAlgebra/Dual`); (3) `toBasedModule` from coordinate lattices to based bilinear modules and the carrier comparison iso `carrierComparison` between the carrier of `ofBasis` and the original module. Example: the frame ℤ² ↠ ℤ, (a,c) ↦ a + c, pulls ⟨1⟩ back to the matrix [[1,1],[1,1]]. Catalogue items whose formal content this task gives: `based-lattices.to-based-module`, `based-lattices.carrier-comparison`, `based-lattices.dual-basis`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Presented.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U13: T008
Paths: LeanCategories/Modules/Quadratic/Valued/IsometryClasses.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T008 id = "T008"
    order = 13
    prerequisites = ["T051"]
    requirements = ["FR-033"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Orthogonal sum as a symmetric monoidal structure on quadratic modules (D25, forms; first part of the former T008). Present in `Modules/Quadratic/Valued/IsometryClasses.lean`: `QuadModuleCat R W`, `orthogonalSum`, `zero`, `orthogonalSumAssoc`, `orthogonalSumZero`, `IsometryClass R W` with its `AddCommMonoid` and `mk_add_mk`, and a `TODO(LC-12)` at line 173. Write: (1) the braiding `orthogonalSumComm Q P : orthogonalSum Q P ≅ orthogonalSum P Q` (swap of components); (2) `instance : MonoidalCategory (QuadModuleCat R W)` with tensor `orthogonalSum`, unit `zero`, the associator and unitors above, and the action on morphisms by the product isometry (x, y) ↦ (f x, g y) (`LinearMap.prodMap`; Mathlib has the product of isometries only for equivalences, `QuadraticMap.IsometryEquiv.prod`); (3) `instance : SymmetricCategory (QuadModuleCat R W)`; (4) `isometryClass_isSkeleton`: `IsometryClass R W` is the monoid of isomorphism classes, `mk (Q ⊗ P) = mk Q + mk P`. Remove the `TODO(LC-12)` comment and the COMPLAINTS.md entry \"Orthogonal sum monoidal structure\". Source: FOUNDATIONS Def. 15.6. Catalogue items whose formal content this task gives: `032.orthogonal-sum`, `034.orthogonal-sum`."
    acceptance = "`just test-file LeanCategories/Modules/Quadratic/Valued/IsometryClasses.lean` report no error, no `sorry`, no deprecated name and no lint warning; COMPLAINTS.md no longer lists the entry. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U14: T503
Paths: LeanCategories/ForMathlib/QuadraticRepresentation.lean, LeanCategories/ForMathlib/QuadraticBaseChange.lean, LeanCategories/ForMathlib/QuadraticMapRepresentation.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T503 id = "T503"
    order = 14
    prerequisites = ["T008"]
    requirements = ["FR-033"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Degree-2 representability of quadratic maps and Roby's base change (second part of the former T008). Mathlib has `DividedPowerAlgebra R M` (`Mathlib/RingTheory/DividedPowerAlgebra/Init.lean`) with `DividedPowerAlgebra.dp R n m`. First read `LeanCategories/ForMathlib/QuadraticMapRepresentation.lean` and reuse what it contains. Define in `ForMathlib/QuadraticRepresentation.lean`: Γ₂ M := the R-submodule of `DividedPowerAlgebra R M` spanned by dp 2 m and dp 1 m · dp 1 m' (m, m' ∈ M); γ₂ : M → Γ₂ M, m ↦ dp 2 m. Prove (1) γ₂ is a quadratic map with polar (m,m') ↦ dp 1 m · dp 1 m'; (2) `quadraticMapEquivLinearMap : QuadraticMap R M W ≃ₗ[R] (Γ₂ M →ₗ[R] W)`, q ↦ the unique linear map with ℓ(dp 2 m) = q(m) and ℓ(dp 1 m · dp 1 m') = polar q m m'; (3) Roby's base change in degree 2: for an R-algebra A, A ⊗_R Γ₂ M ≅ Γ₂^A (A ⊗_R M) (Roby 1963, Thm. III.3; port from the DividedPowers4 project with a provenance comment naming it), and (4) the comparison: under (2) and (3), the base change of q is `QuadraticMap.baseChange'` of `ForMathlib/QuadraticBaseChange.lean`. Catalogue items whose formal content this task gives: `quadratic-modules.representing-module`, `quadratic-modules.base-change`."
    acceptance = "`just test-file LeanCategories/ForMathlib/QuadraticRepresentation.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U15: T504
Paths: LeanCategories/ForMathlib/GrothendieckCocartesian.lean, LeanCategories/Lattices/Valued/Checks/Formed.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T504 id = "T504"
    order = 15
    prerequisites = ["T001", "T002", "T500", "T051", "T003", "T501", "T502", "T008", "T503"]
    requirements = ["FR-033"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Converse cocartesian criterion (third part of the former T008) and the milestone check module. (1) In `ForMathlib/GrothendieckCocartesian.lean`, `isStronglyCocartesian_of_isIso_fiber` exists for both Grothendieck constructions. Add `isIso_fiber_of_isStronglyCocartesian` and the iff `isStronglyCocartesian_forget_iff_isIso_fiber : IsStronglyCocartesian (forget F) φ.base φ ↔ IsIso φ.fiber` for each construction. Proof: compare φ with the canonical lift `cocartesianLift`; two strongly cocartesian lifts of the same base arrow differ by a vertical isomorphism, which is φ.fiber after the identification of fibres. (2) Write `Lattices/Valued/Checks/Formed.lean` with one `example` per comparison theorem and separating example of T001, T002, T500, T051, T003, T501, T502, T008, T503 (for instance `example : leftRadical shiftForm = ⊥ := shiftForm_leftRadical`), and import it in `LeanCategories/All.lean`. Catalogue items whose formal content this task gives: `034.base-change`."
    acceptance = "`just test-file LeanCategories/ForMathlib/GrothendieckCocartesian.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Formed.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.12: Determinant lines, Steinitz classes, ideal duals and discriminant forms
Deliverable: lattice rank and elementary divisors, determinant lines and Steinitz classes with Cl(R) ≅ Pic(R), Fitting and discriminant ideals, ideal duals with their K/I-valued discriminant forms, scale and norm functors with twists, the length invariant ℓ and the (r,a,δ) triple, discriminant functors with polarization, and the check module `LeanCategories/Lattices/Valued/Checks/Discriminant.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Discriminant.lean`: the Steinitz witness over ℤ[√−5], ℓ(ℤ/2 ⊕ ℤ/3) = 1, the ⟨2⟩ ↪ A₂ square and the discriminant group of A₂ appear as elaborating examples.
Acceptance: just test-push

### Unit U16: T004
Paths: LeanCategories/Lattices/Valued/SmithNormalForm.lean, LeanCategories/Lattices/Valued/Arithmetic.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T004 id = "T004"
    order = 16
    prerequisites = ["T504", "T558"]
    requirements = ["FR-008"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `gramSmithInvariantFactors`, `discriminantGroupInvariantFactorsEquiv` in `TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Smith.lean`. Differences: over ℤ only. Left to do here: the PID and Dedekind statements. Rank, elementary divisors and the defect over a PID or Dedekind domain (N08). Present in `SmithNormalForm.lean`: `adjointSmithNormalForm`, `defectEquivPiZMod`, `natCard_defect_eq_natAbs_determinant`. Add: (1) `rank L := Module.finrank R L` for a lattice over a domain and `rank_eq_finrank_fractionField` (rank after ⊗K); (2) for R a PID, `elementaryDivisors L : Fin (rank L) → R` from Mathlib's `Submodule.smithNormalForm` applied to the image of the correlation map in the dual, with `defect_equiv_pi_quotient : coker(λ_b) ≃ₗ Π_i R/(d_i)` and `prod_elementary Divisors_associated_det : Π_i d_i ~ det G` (Gram determinant in any basis); (3) over a Dedekind domain, `defect_primary_decomposition`: the torsion module coker(λ_b) of a K-perfect lattice is the direct sum of its 𝔭-primary parts over the finitely many height-one primes dividing the discriminant ideal (Mathlib `Submodule.isInternal_prime_power_torsion`). Examples: A₂ = [[2,−1],[−1,2]] has elementary divisors (1,3); U(2) has (2,2). Source: [@Rot15, Thm. 11.117]. Catalogue items whose formal content this task gives: `based-lattices.elementary-divisors`, `034.rank`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/SmithNormalForm.lean`, `just test-file LeanCategories/Lattices/Valued/Arithmetic.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U17: T005
Paths: LeanCategories/Lattices/Valued/DeterminantLine.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T005 id = "T005"
    order = 17
    prerequisites = ["T004", "T558"]
    requirements = ["FR-006", "FR-007"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `steinitzClass` in `TauCeti/RingTheory/DedekindDomain/Steinitz/Class.lean`; `rankSteinitzEquiv` in `TauCeti/RingTheory/DedekindDomain/LocallyFree/K0.lean`. Port from google-deepmind/formal-papers at `da9b15ab8c` (Apache-2.0): `steinitzClass` in `PaperLib/RingTheory/DedekindDomain/Steinitz.lean`. Differences: Dedekind domains; the determinant line is not compared with the Picard group of the project. Left to do here: the comparison with the project's `steinitzClass` and the determinant line. Class group, Picard group and the determinant line (N06, N07). Present: `steinitzClass`, `steinitzClass_eq_of_iso` (`DeterminantLine.lean`); Mathlib `ClassGroup.equivPic` gives Cl(R) ≅ Pic(R) for a Dedekind domain R (cite it; do not reprove). Add: (1) `determinantLine P := ⋀^n_R P` for P finite projective of constant rank n and `determinantLine_invertible : Module.Invertible R (⋀^n P)` (Mathlib `Module.Invertible`, `RingTheory/PicardGroup.lean`); (2) `steinitzClass_eq_determinantLine`: the Steinitz class of P is the class of ⋀^n P in `CommRing.Pic R` under `ClassGroup.equivPic`; (3) `steinitzClass_orthogonalSum`: st(P ⊕ Q) = st(P)·st(Q) (⋀^{m+n}(P ⊕ Q) ≅ ⋀^m P ⊗ ⋀^n Q). The structure theorem P ≅ R^{n−1} ⊕ I is T505. Source: [@Rot15, Thm. 11.117]; [@MH73, §I.2]. Decision: D10. Catalogue items whose formal content this task gives: `032.determinant-line`, `rational-lattices.determinant-class`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/DeterminantLine.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U18: T505
Paths: LeanCategories/Lattices/Valued/DeterminantLine.lean, LeanCategories/Lattices/Valued/SteinitzWitness.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T505 id = "T505"
    order = 18
    prerequisites = ["T005", "T558"]
    requirements = ["FR-006", "FR-007"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `rankSteinitzEquiv` in `TauCeti/RingTheory/DedekindDomain/LocallyFree/K0.lean`. Differences: the isomorphism theorem for finite projective modules; no form. Left to do here: the form on the determinant line and its witness. Steinitz form and its witness (second part of T005; D30). Prove in `DeterminantLine.lean`: `exists_iso_pi_prod_ideal`: over a Dedekind domain every finite projective P of rank n ≥ 1 is isomorphic to R^{n−1} ⊕ I for a nonzero ideal I, and `steinitz_classification`: P ≅ Q iff rank P = rank Q and st(P) = st(Q). Proof: by induction on n split off a rank-one summand using that every nonzero ideal is invertible and I ⊕ J ≅ R ⊕ IJ (choose J' ≅ J coprime to I and use the surjection I ⊕ J' → I + J' = R). New file `Lattices/Valued/SteinitzWitness.lean`: R = ℤ[√−5] (`Zsqrtd (−5)`), I = (2, 1+√−5). Prove I is not principal (the index [R : I] is 2, so a generator would have norm a² + 5b² = 2, which has no integer solution) and I² = (2) (I² = 2·(2, 1+√−5, −2+√−5) and the last ideal contains 3 and 2), so st(R ⊕ I) ≠ 1 = st(R²) and R ⊕ I ≇ R² although both have rank 2, while I ⊕ I ≅ R ⊕ I² ≅ R². Catalogue items whose formal content this task gives: `rational-lattices.index`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/DeterminantLine.lean`, `just test-file LeanCategories/Lattices/Valued/SteinitzWitness.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U19: T506
Paths: LeanCategories/Lattices/Valued/FittingIdeal.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T506 id = "T506"
    order = 19
    prerequisites = ["T505", "T558"]
    requirements = ["FR-006", "FR-007"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `fittingIdeal_localizedModule`, `fittingIdeal_baseChange` in `TauCeti/RingTheory/FittingIdeal/BaseChange.lean`; `fittingIdeal_prod_zero` in `TauCeti/RingTheory/FittingIdeal/Prod.lean`. Differences: Fitting ideals of any finite module over a commutative ring; no form. Left to do here: applying them to the cokernel of the adjoint, and the equality with (det G) on a free lattice. Discriminant ideal and Fitting ideal (third part of T005). Present in `FittingIdeal.lean`: `fittingDiscriminantIdeal_eq_intrinsic`, `fittingDiscriminantIdeal_eq_determinantIdeal`. Add: (1) `fittingDiscriminantIdeal_localization`: Fitt₀ commutes with localization at a prime (Mathlib has no Fitting ideal; use the library's definition in `FittingIdeal.lean` and a finite presentation); (2) `fittingDiscriminantIdeal_orthogonalSum`: the discriminant ideal of L ⊥ M is the product of the two; (3) `fittingDiscriminantIdeal_eq_span_det`: for a free lattice with basis e, the ideal equals (det G_e). Example: for A₂ the ideal is 3ℤ, for ⟨2⟩ ⊥ ⟨6⟩ it is 12ℤ. Catalogue items whose formal content this task gives: `034.determinant`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FittingIdeal.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U20: T050
Paths: LeanCategories/Lattices/Valued/Constructions.lean, LeanCategories/Lattices/Valued/ScaleAndEvenness.lean, LeanCategories/Lattices/Valued/Arithmetic.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T050 id = "T050"
    order = 20
    prerequisites = ["T500", "T506"]
    requirements = ["FR-034"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `scaleIdeal_scalarLattice` in `LocalDensityMass/Lattice/OrthogonalSums.lean`. Differences: s(rS) = r²s(S) for one scalar r and submodules of Aⁿ. Left to do here: multiplication by a fractional ideal, the twist functor, the norm and volume ideals. Scale, norm and volume functors, twist and ideal multiple (N28; D27). Definitions over a Dedekind domain R with fraction field K, for a lattice L with K-valued form b: the twist L(a) for a ∈ K× is (L, a·b) (`scaleLattice`); the ideal multiple 𝔞L for a fractional ideal 𝔞 is the R-submodule 𝔞·L ⊆ L⊗K with the restricted form; the volume v(L) is the discriminant fractional ideal. Prove: (1) `scaleLattice_functor`: twisting is a functor on the isometry category, identity on morphisms, with L(a)(c) = L(ac) and L(1) = L; (2) `idealMultiple_tensor : L ⊗_R 𝔞 ≅ 𝔞L` for L finite projective (flatness of 𝔞); (3) s(𝔞L) = 𝔞²s(L), n(𝔞L) = 𝔞²n(L), v(𝔞L) = 𝔞^{2·rank L} v(L), s(L(a)) = a s(L), v(L(a)) = a^{rank L} v(L) (ideal identities in `FractionalIdeal R⁰ K`); (4) the scaling endomorphism x ↦ r x is a morphism L → L(r²). Separating examples: A₁ = ⟨2⟩ is even with n = s = 2ℤ; U(1/2) is not integral (s = (1/2)ℤ). Source: O'Meara §82. Catalogue items whose formal content this task gives: `rational-lattices.scale`, `rational-lattices.scale-space`, `034.scaling`, `031.scaling-endomorphism`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Constructions.lean`, `just test-file LeanCategories/Lattices/Valued/ScaleAndEvenness.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U21: T006
Paths: LeanCategories/Lattices/Valued/IdealDual.lean, LeanCategories/Lattices/Valued/MetricDual.lean, LeanCategories/Lattices/Valued/Discriminant.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T006 id = "T006"
    order = 21
    prerequisites = ["T050"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Ideal duals and the comparison with the defect (N04, N05). Present: `fractionalIdealDual`, `idealDual`, `isIIntegral_iff_canonicalMapLiftsToIdealDual`, `IsIModular` (`IdealDual.lean`); `discriminantForm`, `discriminantCarrierEquivDefect` (`Discriminant.lean`). Add: (1) `metricDual_eq_fractionalIdealDual_one`: `metricDual` is `fractionalIdealDual` at I = R, and `idealDual_eq_fractionalIdealDual` for an integral ideal I; (2) `mem_fractionalIdealDual_iff`: for x in L⊗K, x ∈ L^{#,I} iff b(x,L) ⊆ I, at arbitrary points of the rational span; (3) `discriminantForm_comparison`: for L K-perfect and finite projective, A_L^R := L^#/L is isomorphic to the cokernel of the adjoint L → Hom(L,R) (the Riesz identification `rieszMetricDualEquiv`), and its Fitting ideal equals the discriminant ideal of T506. The K/I-valued forms on A_L^I are T507. Example: for A₂ with Gram [[2,−1],[−1,2]], A_L ≅ ℤ/3 generated by the class of (2e₁ + e₂)/3. Source: [@MH73, §I.1]; [@Nik80, §§2°–4°]. Decisions: D7, D8. Catalogue items whose formal content this task gives: `031.left-defect`, `031.defect-package`, `034.metric-dual`, `034.dual-comparison`, `034.discriminant-group`, `rational-lattices.dual`, `rational-lattices.i-modular`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/IdealDual.lean`, `just test-file LeanCategories/Lattices/Valued/Discriminant.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U22: T507
Paths: LeanCategories/Lattices/Valued/Discriminant.lean, LeanCategories/Lattices/Valued/DiscriminantQuadratic.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T507 id = "T507"
    order = 22
    prerequisites = ["T006"]
    requirements = ["FR-004", "FR-005"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The K/I-valued discriminant form and its quadratic refinement (second part of T006; D8). Present: `discriminantForm`, `discriminantQuadraticMap`, `evenDiscriminantQuadraticMap`. State and prove at general I: (1) `idealDiscriminantForm I : A_L^I × A_L^I → K/I`, b(x + L, y + L) = b(x,y) mod I for L I-integral (b(L,L) ⊆ I), well defined because b(L, L^{#,I}) ⊆ I; (2) under I-evenness (b(x,x) ∈ 2I for x ∈ L) the refinement `idealDiscriminantQuadraticMap I : A_L^I → K/2I`, x ↦ b(x,x) mod 2I, with polar equal to 2·(1) under K/I → K/2I multiplication; (3) at I = R these are the existing maps (`idealDiscriminantForm_one`). Examples: A₂ = [[2,−1],[−1,2]]: q(class of (2e₁+e₂)/3) = 2/3 mod 2ℤ (positive-definite convention; the negative-definite A₂(−1) of research D4 gives −2/3 = 4/3 mod 2ℤ); A₁: q = 1/2 mod 2ℤ. Catalogue items whose formal content this task gives: `034.discriminant-bilinear-form`, `034.discriminant-quadratic-form`, `rational-lattices.relative-discriminant`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Discriminant.lean`, `just test-file LeanCategories/Lattices/Valued/DiscriminantQuadratic.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U23: T052
Paths: LeanCategories/Lattices/Valued/Discriminant.lean, LeanCategories/Lattices/Valued/Elementary.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T052 id = "T052"
    order = 23
    prerequisites = ["T507", "T558"]
    requirements = ["FR-036"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `twoElementaryAdmissible_sigPos_sigNeg` in `TauCeti/LinearAlgebra/IntegralLattice/TwoElementary.lean`. Differences: only the necessary conditions of Nikulin 3.6.2 on (r, a, δ), over ℤ. Left to do here: the definitions over a Dedekind domain. Length and the (r,a,δ) triple (N30; D28). Definitions: for a finite R-module A over a Dedekind domain, ℓ(A) is the minimal number of generators, ℓ(A) = max_𝔭 ℓ(A_𝔭) with ℓ(A_𝔭) the number of cyclic summands of the 𝔭-primary part. For an even 2-elementary lattice L over ℤ: r = rank L, a with A_L ≅ (ℤ/2)^a, δ = 0 iff q_L(x) ∈ ℤ/2ℤ for all x ∈ A_L, else δ = 1. Prove: `length_eq_max_localLength`; `length_le_add` (ℓ(A ⊕ B) ≤ ℓ(A) + ℓ(B)); `length_mono_of_ injective` and `_of_surjective`; `twoElementaryTriple_iso` (isometric lattices have equal triples). Examples: ℓ(ℤ/2 ⊕ ℤ/3) = 1 (ℤ/2 ⊕ ℤ/3 ≅ ℤ/6); E₈ (in the negative-definite convention of research D4) and U^{⊥4} both have triple (8, 0, 0) and differ in signature ((0,8) against (4,4)); U(2) has (2,2,0); A₁ = ⟨2⟩ has (1,1,1) since q(e/2) = 1/2 ∉ ℤ. Catalogue items whose formal content this task gives: `finite-quadratic-modules.length`, `finite-quadratic-modules.parity-delta`, `034.elementary`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Discriminant.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U24: T053
Paths: LeanCategories/Lattices/Valued/DiscriminantFunctor.lean, LeanCategories/Lattices/Valued/Checks/Discriminant.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T053 id = "T053"
    order = 24
    prerequisites = ["T052", "T004", "T005", "T505", "T506", "T050", "T006", "T507"]
    requirements = ["FR-037"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Discriminant functors and polarization (N31). Present in `DiscriminantFunctor.lean`: `NonsingularDiscriminantFormCat`, `integralDiscriminantFormFunctor` (bilinear, on isometry cores). Add: (1) `DiscQuad`, the category of finite abelian groups with nondegenerate ℚ/2ℤ-valued quadratic forms and isometries, and `evenDiscriminantFunctor : (even lattices, isometries)ᶜᵒʳᵉ ⥤ DiscQuad`, L ↦ (A_L, q_L); (2) `polarization : DiscQuad ⥤ NonsingularDiscriminantFormCat`, q ↦ b_q(x,y) = (q(x+y) − q(x) − q(y))/2 mod ℤ; (3) `polarization_comp_evenDiscriminantFunctor : evenDiscriminantFunctor ⋙ polarization ≅ forget ⋙ integralDiscriminantFormFunctor` (natural iso); (4) the test: the primitive embedding ⟨2⟩ ↪ A₂ = [[2,1],[1,2]], e ↦ e₁, has orthogonal complement ⟨6⟩ (spanned by e₁ − 2e₂ with norm 2 − 4 + 8 = 6), and the square commutes on this embedding's isometry. Then write `Lattices/Valued/Checks/Discriminant.lean` with one `example` per comparison and separating example of T004, T005, T505, T506, T050, T006, T507, T052 and this task. Source: FOUNDATIONS §26. Catalogue items whose formal content this task gives: `034.discriminant-form-arrows`, `finite-quadratic-modules.bilinear`, `finite-quadratic-modules.quadratic`, `finite-quadratic-modules.bilinear-of-quadratic`, `finite-quadratic-modules.disc-comparison`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/DiscriminantFunctor.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Discriminant.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U25: T009
Paths: LeanCategories/Lattices/Valued/Checks/Discriminant.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T009 id = "T009"
    order = 25
    prerequisites = ["T053"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Milestone gate for rows N01–N09 and N28–N31. Confirm that every comparison theorem these rows name in data-model.md is either an `example` in `Lattices/Valued/Checks/Formed.lean` (T504) or in `Lattices/Valued/Checks/Discriminant.lean` (T053), or in `Lattices/Valued/Checks/Gluing.lean` once T508 has run for N09; add any missing `example`. The gate performs no other work."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Discriminant.lean` passes; each N01–N08 and N28–N31 comparison named in data-model.md is an `example` in one of the two check modules. `just test-commit` passes."

## Milestone v4.13: Primitive embeddings, gluing and equivariant lattices
Deliverable: primitive embeddings, orthogonal complements, overlattices and gluing with recovery in both directions; the extension criterion for isometries; G-lattices with discriminant actions and isotypic decomposition; the check module `LeanCategories/Lattices/Valued/Checks/Gluing.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Gluing.lean`: the U(2) overlattice, the rejected bilinear-isotropic glue in ⟨2⟩ ⊥ ⟨2⟩, A_M ≅ Γ^⊥/Γ and the C₂ comparison appear as elaborating examples.
Acceptance: just test-push

### Unit U26: T007
Paths: LeanCategories/Lattices/Valued/Gluing.lean, LeanCategories/Lattices/Valued/OverlatticeDiscriminant.lean, LeanCategories/Lattices/Valued/OverlatticeLattice.lean, LeanCategories/Lattices/Valued/OverlatticePrimitive.lean, LeanCategories/Lattices/Valued/EvenGluing.lean, LeanCategories/Lattices/Valued/Sublattice.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T007 id = "T007"
    order = 26
    prerequisites = ["T009", "T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `existsUnique_glueAlongDiscriminant_iff`, `exists_eq_glueAlongDiscriminant` in `TauCeti/LinearAlgebra/IntegralLattice/Overlattice/Graph.lean`; `IsPrimitiveEmbedding` in `TauCeti/LinearAlgebra/IntegralLattice/PrimitiveEmbedding.lean`. Differences: ℤ-lattices. Left to do here: the translation to the project's lattices and any part stated over a general base. Primitive embeddings, orthogonal complements, overlattices and gluing in one theory (N09; first part). Present: `IsPrimitiveEmbedding`, `IsPrimitiveSubmodule`, `saturation`, `orthogonalComplement` (`Sublattice.lean`); `glueOrthogonal`, `glueClassMap`, `ker_glueClassMap`, `range_glueClassMap` (`OverlatticeDiscriminant.lean`); `evenDiscriminantIsotropicSubgroupEquivEvenOverlattice` (`EvenGluing.lean`); `exists_evenDiscriminantSubgroupGraph_eq` (`EvenGluingGraph.lean`). State and prove, for L even with nondegenerate rational extension: (1) `overlatticeEquivIsotropic`: the order-preserving bijection between even overlattices L ⊆ M ⊆ L# and subgroups H ≤ A_L with q_L|_H = 0, M ↦ M/L, H ↦ π⁻¹(H); the condition is vanishing of the quadratic map, not of the bilinear self-pairing; (2) `primitiveEmbedding_recovery`: for a primitive embedding S ↪ M into an even unimodular M with complement T = S^⊥, the glue H = M/(S ⊕ T) ≤ A_S ⊕ A_T is the graph of an anti-isometry A_S ≅ A_T(−1), and conversely the graph of an anti-isometry γ glues S ⊕ T to an even unimodular M in which S is primitive; the two constructions are inverse up to isometry. Controls: U(2) = [[0,2],[2,0]] with H = ⟨e/2⟩ gives the overlattice with basis e/2, f, Gram [[0,1],[1,0]], inclusion matrix diag(2,1) from U(2); in ⟨2⟩ ⊥ ⟨2⟩ the class of (e+f)/2 has b-value 1 ∈ ℤ but q = 1 mod 2ℤ ≠ 0, so it is rejected as even glue (it gives the odd lattice ℤ²). Source: [@Nik80, §§1.4–1.6]. Decision: D9. Catalogue items whose formal content this task gives: `034.primitive`, `034.orthogonal-complement`, `034.primitive-glue`, `034.overlattice`, `034.even-overlattice`, `034.glue`, `050.saturation`, `finite-quadratic-modules.isotropic-submodules`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Gluing.lean`, `just test-file LeanCategories/Lattices/Valued/OverlatticeDiscriminant.lean`, `just test-file LeanCategories/Lattices/Valued/EvenGluing.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U27: T508
Paths: LeanCategories/Lattices/Valued/QuadraticSubquotient.lean, LeanCategories/Lattices/Valued/OverlatticeDiscriminant.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T508 id = "T508"
    order = 27
    prerequisites = ["T007", "T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `discriminantOrthogonalQuotientIsometry` in `TauCeti/LinearAlgebra/IntegralLattice/Overlattice/OrthogonalQuotient/Quadratic.lean`. Differences: ℤ-lattices; Nikulin Prop. 1.4.1. Left to do here: the translation to the project's `A_M`. A_M ≅ Γ^⊥/Γ for an overlattice (second part of T007). For L even, Γ ≤ A_L isotropic and M = π⁻¹(Γ) the even overlattice, prove `overlatticeDiscriminantEquiv : (A_M, q_M) ≅ isotropicSubquotientQuadModule Γ` (the existing Γ^⊥/Γ of `QuadraticSubquotient.lean`) as an isometry of finite quadratic modules. Proof: M# = π⁻¹(Γ^⊥) inside L#, because x ∈ L# pairs integrally with M iff b(x, π⁻¹Γ) ⊆ ℤ iff π(x) ⊥ Γ; then M#/M ≅ (π⁻¹Γ^⊥)/(π⁻¹Γ) ≅ Γ^⊥/Γ and q is restricted from q_L. Do not compare only cardinalities. Corollary `card_discriminant_overlattice`: |A_M| = |A_L|/|Γ|². Control: L = U(2), Γ = ⟨e/2⟩ (A_L = (ℤ/2)², q(e/2) = 0, q(f/2) = 0, q((e+f)/2) = 1 mod 2ℤ), Γ^⊥ = Γ, so A_M = 0 and M ≅ U. This is the statement the gluing of lean-categories 002 T112 consumes; 002 T112 reuses it and does not reprove it. Catalogue items whose formal content this task gives: `034.maximal-overlattice`, `finite-quadratic-modules.isometric`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/QuadraticSubquotient.lean`, `just test-file LeanCategories/Lattices/Valued/OverlatticeDiscriminant.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U28: T509
Paths: LeanCategories/Lattices/Valued/GluingAction.lean, LeanCategories/Lattices/Valued/Gluing.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T509 id = "T509"
    order = 28
    prerequisites = ["T508", "T558"]
    requirements = ["FR-009"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `IsPrimitiveEmbedding.existsUnique_extension_iff` in `TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Extension.lean`. Differences: the ambient lattice is unimodular and the isometry of the complement is prescribed. Left to do here: the extension criterion for an ambient lattice that is not unimodular, if the statement asks for it. Extension criterion for isometries (third part of T007). For S ↪ M primitive in an even unimodular M with complement T and glue graph of γ : A_S → A_T, prove `extend_isometry_iff`: an isometry (σ, τ) ∈ O(S) × O(T) extends to an isometry of M iff γ ∘ σ̄ = τ̄ ∘ γ, where σ̄, τ̄ are the induced maps on discriminant groups; then `extendIsometry` constructs the extension and is unique. Corollary `extend_of_trivial_discriminant`: σ with σ̄ = id extends by the identity on T. Use `gluingStabilizer` and `actOnGluedOverlattice` of `GluingAction.lean`. Example: in M = U, S = ℤ(e + f) ≅ ⟨2⟩, T = ℤ(e − f) ≅ ⟨−2⟩; σ = −1 on S has σ̄ = id on ℤ/2, so it extends by id on T to e ↦ −f, f ↦ −e. Source: [@Nik80, Cor. 1.5.2]. Catalogue items whose formal content this task gives: `034.extend-isometry`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/GluingAction.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U29: T010
Paths: LeanCategories/Lattices/Valued/Equivariant.lean, LeanCategories/Lattices/Valued/Involution.lean, LeanCategories/Lattices/Valued/FamilyStabilizer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T010 id = "T010"
    order = 29
    prerequisites = ["T509", "T558"]
    requirements = ["FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/LinearAlgebra/IntegralLattice/Isometry/Representation.lean`; the file `TauCeti/LinearAlgebra/IntegralLattice/Isometry/Restriction.lean`. Differences: representations by isometries, restriction to invariant sublattices. Left to do here: the category of G-lattices. G-lattices (N10; first part). Present in `Equivariant.lean`: `EquivariantLatticeCat`, `invariants`, `coinvariantLattice`, `orthogonalRepresentation`, `orthogonalCentralizer`, `orthogonalNormalizer`, `involutionOfElement`; `OrthogonalGroup` and `latticeAutEquivOrthogonalGroup` (`OrthogonalGroup.lean`). Prove: (1) `gObjectsEquivHom : {G-objects on the fixed lattice L} ≃ (G →* O(L))`, where a G-object on L is a functor from the one-object category of G to the isometry category sending the object to L; with O(L) := Aut(L) in that category; (2) stabilizers, centralizers and normalizers of a subgroup H ≤ O(L) as `MulAction.stabilizer`, `Subgroup.centralizer`, `Subgroup.normalizer` of the conjugation action, with `orthogonalCentralizer_eq` and `orthogonalNormalizer_eq` identifying the existing definitions with these; (3) the forgetful functors to lattices (forget the action) and to G-modules (forget the form). Source: [@Sch21, Def. 2.4.1]. Catalogue items whose formal content this task gives: `equivariant-lattices.action`, `equivariant-lattices.forget-action`, `equivariant-lattices.forget-form`, `equivariant-lattices.invariant`, `equivariant-lattices.centralizer`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Equivariant.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U30: T510
Paths: LeanCategories/Lattices/Valued/Equivariant.lean, LeanCategories/Lattices/Valued/DiscriminantAction.lean, LeanCategories/Lattices/Valued/Involution.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T510 id = "T510"
    order = 30
    prerequisites = ["T010", "T558"]
    requirements = ["FR-010"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `isBaseChange_invariants_val` in `TauCeti/FieldTheory/Galois/Algebra/Descent.lean`. Differences: Galois descent for a semilinear action, not (L ⊗ S)^G = L^G ⊗ S for S flat. Left to do here: the flat base change of invariants, scalar change and the comparison with involutions. Discriminant action, equivariant scalar change and the C₂ comparison (second part of T010). Present: `discriminantRepresentation`, `stableOrthogonalGroup`, `evenDiscriminantRepresentation`, `stableEvenOrthogonalGroup` (`DiscriminantAction.lean`). Prove: (1) `equivariantDiscriminantFunctor`: a G-lattice L gives a G-action on (A_L, q_L) by g ↦ ḡ, functorial in G-equivariant isometries; (2) equivariant scalar change along R → S, with `invariants_baseChange` for S flat over R ((L ⊗ S)^G = L^G ⊗ S); (3) `involutionEquivC2`: the involution category of `Involution.lean` is equivalent to `EquivariantLatticeCat` at G = ℤ/2, and its coinvariant lattice (`Involution.coinvariantLattice`) is the general `coinvariantLattice` there. Example: ι = −1 on U has invariants 0 and coinvariant lattice U. Catalogue items whose formal content this task gives: `equivariant-lattices.discriminant-action`, `equivariant-lattices.involutions`, `034.discriminant-representation`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Equivariant.lean`, `just test-file LeanCategories/Lattices/Valued/Involution.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U31: T011
Paths: LeanCategories/Lattices/Valued/Equivariant.lean, LeanCategories/Lattices/Valued/Checks/Gluing.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T011 id = "T011"
    order = 31
    prerequisites = ["T510", "T509"]
    requirements = ["FR-011"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Rational isotypic components and their integral glue (N11). For G finite and L a G-lattice over ℤ, V = L ⊗ ℚ is semisimple by Maschke (state the hypothesis as `[Invertible (Fintype.card G : ℚ)]`). Use Mathlib's `isotypicComponent` (`Mathlib/RingTheory/SimpleModule/Isotypic.lean`) on V as a ℚ[G]-module. Define for each isotypic component V_λ the constituent L_λ := L ∩ V_λ (a primitive sublattice) and prove: (1) `isotypic_sum_finiteIndex`: ⊕_λ L_λ → L is injective with finite cokernel; (2) the cokernel embeds in ⊕_λ A_{L_λ} as the glue of T007 when L is unimodular, with `isotypic_glue_eq` relating it to the primary parts of the defect; (3) example: G = C₂ acting on U by e ↔ f: V₊ = ℚ(e+f), V₋ = ℚ(e−f), L₊ = ℤ(e+f) ≅ ⟨2⟩, L₋ = ℤ(e−f) ≅ ⟨−2⟩, index [L : L₊ ⊕ L₋] = 2. Then write `Lattices/Valued/Checks/Gluing.lean` with one `example` per comparison and control of T007, T508, T509, T010, T510 and this task. Source: [@Mor19, §I.1.7]; FOUNDATIONS Rem. 28.6. Catalogue items whose formal content this task gives: `equivariant-lattices.isotypic`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Equivariant.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Gluing.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U32: T012
Paths: LeanCategories/Lattices/Valued/Checks/Gluing.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T012 id = "T012"
    order = 32
    prerequisites = ["T011"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Milestone gate for rows N09, N10, N11. Confirm every comparison these rows name in data-model.md is an `example` in `Lattices/Valued/Checks/Gluing.lean`; add any missing one. No other work."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Gluing.lean` passes and lists every N09–N11 comparison. `just test-commit` passes."

## Milestone v4.14: Change the value module of a bilinear form
Deliverable: A client can map both the carrier and the value module of a form, change values, and use the resulting metric duals, discriminants and cokernels. The interface uses the modules `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V<n>/` for the versions 0, 1 of `031-bil-wform`, each with `Statements.lean`, `Constructors.lean`, `Actions.lean` and `Release.lean`, the release imported by `Integration/RegistryConsumer/RegistryConsumer.lean`, preceded by the selected bilinear inputs in `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/`.
Inspect: Check the pairing equation α(b(x,y)) = b′(f x,f y) and the factorization through a variable-value cokernel. Open `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Release.lean`: the product `fullDomainPublication` of the last version elaborates and every control named below is an `example` there; in `Integration/RegistryConsumer` run `lake update` and `lake build`, which imports each release.
Acceptance: just test-push

### Unit U33: T550
Paths: LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/ConstructionLaws.lean
Budget: 1h
Agent: open-high
- [x] T550 id = "T550"
    order = 33
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Bilinear maps are the functions that are bilinear, and a formed object is its three parts. Agent: open-high. The inclusion of the bilinear maps M × N → W into all functions is injective, its image is the set of the functions that are bilinear, and admission is its inverse there. The object (M, W, b) has the bilinear map b, the object (M, b) with fixed values W becomes (M, W, b), and every formed object is the formed object of its carrier, its values and its bilinear map. These are the projection and admission equations of the statement of T102. The file, its statements, hints and check are given in full. Full text: [records/units/T550.md](records/units/T550.md)."
    acceptance = "just test-file on ConstructionLaws.lean passes, and the check command of the record prints `accepted`. It repeats the description of the bilinear functions, the admission and the equations of the formed objects."

### Unit U34: T102
Paths: LeanCategories/Modules/Bilinear/Valued/Total.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2h
Agent: frontier
- [ ] T102 id = "T102"
    order = 34
    prerequisites = ["T550"]
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Selected bilinear inputs, objects and constructors. Agent: frontier. Delivered by units: the equations of the statement: the bilinear maps are the functions that are bilinear, with the admission as inverse, and the projections of (M, W, b) and (M, b) (T550). Statement: Bil_R(M,N;W) := M →ₗ[R] N →ₗ[R] W with its inclusion into functions, application and admission. The variable-value formed object is (M, W, b) and the fixed-value object is (M, b) at a fixed W; their underlying and value projections return exactly M and W. A formed arrow is (f, α) with α(b(x,y)) = b′(f x, f y); in the fixed-value case α = id_W. Every lawful object and map type is the existing library definition (`BilWFormCat`, `BilinModuleCat`, `Constructions.formed`, `Constructions.morphism`). Domain: every commutative R and R-modules M, N, W with b : M →ₗ[R] M →ₗ[R] W, fixed or variable value as typed. Admission: the finite coordinate and form parameters needed by the Sets A52 selector and the first BilWForm/BilinModule selectors; no nondegeneracy, lattice dual, discriminant, full cokernel or integral form is imposed. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Constructors.lean`, namespace `CasCatalogue.CategoryVersionChecks.SelectedBilinearInputs`, defining the product `inputValues` of every dependent type and projection equation of this statement, including the laws needed to type the values. Producer record: `../010-public-api-functorial-transport/declaration-producers.md#selected-bilinear-inputs`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; the product `inputValues` elaborates with every field. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U35: T551
Paths: LeanCategories/Catalogue/Semantics/Modules/Bilinear/Valued/PairingLaws.lean
Budget: 1h
Agent: open-high
- [x] T551 id = "T551"
    order = 35
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The pairing and the diagonal under formed maps and restriction. Agent: open-high. For a formed map (f, α) one has α(b(x, y)) = b′(f(x), f(y)) and α(b(x, x)) = b′(f(x), f(x)). The diagonal satisfies q(rx) = r² q(x) and q(x + y) = q(x) + b(x, y) + b(y, x) + q(y), and the diagonal of the restriction to a submodule is the diagonal on it. The equations are stated for the registered operations `pairing`, `quadratic` and `formMap`, so T103 and T104 can cite them. The file, its statements, hints and check are given in full. Full text: [records/units/T551.md](records/units/T551.md)."
    acceptance = "just test-file on PairingLaws.lean passes, and the check command of the record prints `accepted`. It repeats the compatibility with formed maps, the two formulas of the diagonal and the restriction."

### Unit U36: T103
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2h
Agent: frontier
- [ ] T103 id = "T103"
    order = 36
    prerequisites = ["T551", "T102"]
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Selected bilinear actions and checked bodies. Agent: frontier. Delivered by units: the equations of the pairing and of the diagonal under formed maps, sums, scalars and restriction (T551). Statement: pairing_b(x,y) = b(x)(y); formMap_b : 1 → Bil_R(M,M;W) is the constant b; quadratic_b(x) = b(x)(x); for a submodule N ≤ M with inclusion i, restrictedPairing(x,y) = b(i x)(i y). Application and admission return the same bilinear map and require additivity and scalar linearity in each argument. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Actions.lean` with the product `lawfulActions`: every whole-family value and action equality of this statement, identity and composition laws, preservation and comparison laws, each family given by its checked body with full parameter types and proved equal to the existing library definition. Derived families are published through the existing normalized computation interface with exact references, not a new primitive recipe. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `lawfulActions` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U37: T552
Paths: LeanCategories/Modules/Bilinear/Valued/NoFormedMap.lean
Budget: 1h
Agent: open-high
- [x] T552 id = "T552"
    order = 37
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Functions that are not bilinear and modules of the same rank without a formed map. Agent: open-high. x ↦ x + 1 on ℚ is not additive and (x, y) ↦ x + y is not bilinear. A formed map from (ℤ, a·xy) to (ℤ, c·xy) over the identity of the values gives an integer n with a = c n². So there is no formed map from xy to 2xy and none from 2xy to xy, although the ranks agree. These are the rejection clauses of T104. The file, its statements, hints and check are given in full. Full text: [records/units/T552.md](records/units/T552.md)."
    acceptance = "just test-file on NoFormedMap.lean passes, and the check command of the record prints `accepted`. It repeats the refusals and the equation a = c n²."

### Unit U38: T104
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2.5h
Agent: frontier
- [ ] T104 id = "T104"
    order = 38
    prerequisites = ["T552", "T103"]
    requirements = ["FR-001"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Selected bilinear inputs: laws and publication. Agent: frontier. Delivered by units: the rejection clauses: x ↦ x + 1 on ℚ, the sum of two numbers, and the forms xy and 2xy on ℤ, between which there is no formed map with the identity on values (T552). Statement: for all x, x′, y, y′, r, pairing is additive and scalar-linear in each argument; formMap evaluates to b; quadratic is the diagonal composite; restriction commutes with the inclusion on both inputs. For every formed map (f,α), α(pairing_b(x,y)) = pairing_b′(f x, f y), and identity and composition preserve this equation. The fixed-value embedding (f, id_W) and the carrier comparison keep their natural components. A supplied function failing linearity or formed compatibility is rejected, even when its carrier dimensions agree (state one rejection as an `example`: x ↦ x + 1 on ℚ is not additive). No lattice or full formed-category version gates these selectors. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Release.lean` with the product `completePublication` of all input and action fields of T102 and T103 and every displayed law, admission and rejection clause, and add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `completePublication`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SelectedBilinearInputs/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U39: T060
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T060 id = "T060"
    order = 39
    prerequisites = ["T001", "T104", "dzackgarza/lean-categories#278:T20258", "dzackgarza/lean-categories#278:T20259", "dzackgarza/lean-categories#278:T20273", "dzackgarza/lean-categories#278:T20274", "dzackgarza/lean-categories#278:T20284", "dzackgarza/lean-categories#279:T30228", "dzackgarza/lean-categories#278:T29032", "dzackgarza/lean-categories#279:T39030"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `031-bil-wform@0` (category BilWForm(R)). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.BilWform.V0`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [031-bil-wform version 0](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-0). Fixed statements: A01 ([031-bil-wform-A01](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a01)): For commutative R, M,W∈Ob(Mod_R), b∈B_R(M,M;W)=M→ₗ[R]M→ₗ[R]W (the actual bilinear-map set), formed(R,M,W,b)∈Ob(BilWForm(R)) with pairing induced by the tensor-product lift. Carrier:BilWForm(R)⥤Mod_R on actual formed objects and arrows. A02 ([031-bil-wform-A02](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a02)): For L=(M,W,b), L'=(M',W',b'), f:M⟶_Mod_R M' and α:W⟶_Mod_R W' with α(b(x,y))=b'(f(x),f(y)), the pair is L⟶_BilWForm(R)L'. A03 ([031-bil-wform-A03](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a03)): For L=(M,W,b), preserve actual carrier/value functors and evaluate the tensor pairing on the supplied points. For the selected lattice dual/defect continuation retain both transposes λ_L(x)=b(x,−) and λ_R(y)=b(−,y) into Hom_R(M,W), their kernel inclusions and the two cokernel projections; symmetry gives their equality only with the symmetry hypothesis. The lattice dual and discriminant continuation uses λ_L, as in the integral-lattice comparison L#≅Hom_ℤ(L,ℤ), x↦b_K(x,−), and retains its actual relation and quotient maps; on symmetric forms λ_L=λ_R by the symmetry hypothesis. A04 ([031-bil-wform-A04](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a04)): For supplied (f,α) verify the actual pairing compatibility and retain both components; composition is componentwise. A supplied isomorphism retains inverse maps and the inverse square. This task owns the corrected public declarations `bilWFormCarrierDeclaration`, `bilWFormCarrierRealization`; later rows use these and do not define a second copy. Catalogue items whose published form this version gives: `031.carrier`, `031.defect-package`, `031.formed`, `031.hom`, `031.isomorphism`, `031.left-adjoint-map`, `031.left-defect`, `031.left-radical`, `031.pairing`, `031.right-adjoint-map`, `031.value`. External inputs, already delivered before this scope: the items `025.linear-map`, `025.apply` and `026.compose` (for A01,A02). The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`. The mathematical content comes from T001 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilWform.V0.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U40: T061
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T061 id = "T061"
    order = 40
    prerequisites = ["T060"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `031-bil-wform@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Actions.lean` defining, for every row first required at version 0 (the rows listed in T060), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilWform.V0.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U41: T062
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T062 id = "T062"
    order = 41
    prerequisites = ["T061"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `031-bil-wform@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T060: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.BilWform.V0.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilWform.V0.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U42: T063
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T063 id = "T063"
    order = 42
    prerequisites = ["T003", "T006", "T060", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `031-bil-wform@1` (category BilWForm(R)). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.BilWform.V1`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03, A04) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V0/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [031-bil-wform version 1](../010-public-api-functorial-transport/downstream-owners.md#031-bil-wform-version-1). Fixed statements: A05 ([031-bil-wform-A05](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a05)): For L=(M,W,b), α:W⟶_Mod_R W', changedValues(L,α)=(M,W',α∘b)∈Ob(BilWForm(R)) and defining arrow (id_M,α):L⟶changedValues(L,α). For q:R⟶_CommRing S, baseChange(q):BilWForm(R)⥤BilWForm(S) with actual tensor-extended modules and pairing, and its actual map action. A06 ([031-bil-wform-A06](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a06)): For the selected integral lattice L over domain R, integralForm(L)∈Ob(BilWForm(R)). The actual rootA(n),rootADual(n),rootADiscriminant(n)∈Ob(BilWForm(ℤ)); named arrows rootA(n)⟶rootADual(n)⟶rootADiscriminant(n), retaining their carrier and value maps. A07 ([031-bil-wform-A07](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a07)): For admitted domain R and integral lattice L, metricDual(R,L),discriminant(R,L)∈Ob(BilWForm(R)), with their actual defining maps integralForm(L)⟶metricDual(R,L) and metricDual(R,L)⟶discriminant(R,L), including change of values. A08 ([031-bil-wform-A08](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a08)): For a:L⟶_BilWForm(R)L', selected cokernel C∈Ob(BilWForm(R)), projection π:L'⟶C; for g:L'⟶T with g∘a=0, the mediator desc:C⟶T satisfying desc∘π=g. Actual defining carrier/value quotients and maps. A09 ([031-bil-wform-A09](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a09)): For selected changes of value and scalar extension retain actual maps, comparison on pairings and composition. On a selected integral lattice use its actual dual/discriminant hypotheses. A10 ([031-bil-wform-A10](../010-public-api-functorial-transport/api-obligations.md#031-bil-wform-a10)): For a formed morphism (f,α), the ordinary variable-value cokernel is (coker f,coker α, b̄) where b̄([x],[y])=[b′(x,y)] only if b′(im f,M′) and b′(M′,im f) map to zero in coker α. In general the correct value quotient kills the submodule generated by im α and both cross terms, so the pairing descends; require the actual universal formed cokernel and its comparison, not the componentwise formula without hypotheses. This task owns the corrected public declarations `bilWFormBaseChangeDeclaration`, `bilWFormBaseChangeRealization`, `bilWFormCokernel`; later rows use these and do not define a second copy. Catalogue items whose published form this version gives: `031.base-change`, `031.base-change-carrier`, `031.change-value`, `031.cokernel`, `034.discriminant-bilinear-form`, `034.discriminant-form-arrows`, `034.forget-form`, `034.metric-dual`, `034.root-a-dual`. External inputs, already delivered before this scope: the items `025.linear-map`, `025.apply` and `026.compose` (for A01,A02). The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`. The mathematical content comes from T003, T006 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilWform.V1.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U43: T064
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T064 id = "T064"
    order = 43
    prerequisites = ["T061", "T063"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `031-bil-wform@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Actions.lean` defining, for every row first required at version 1 (the rows listed in T063), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilWform.V1.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U44: T553
Paths: LeanCategories/Modules/Bilinear/Valued/CokernelExample.lean
Budget: 1h
Agent: open-high
- [x] T553 id = "T553"
    order = 44
    prerequisites = []
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The cokernel of formed modules is not the pair of the two cokernels. Agent: open-high. Let f : (ℤ, 0, 0) → U be the formed map with f(1) = (1, 0) into the hyperbolic plane U with values in ℤ, and α = 0. The image of α is 0, so W′/im α = ℤ, but the relations on the values of the cokernel are all of ℤ, the value module of the cokernel is 0, and there is no bilinear map on ℤ²/im f with values in ℤ that the pairing of U induces. This is the control for A10 in T065. The file, its statements, hints and check are given in full. Full text: [records/units/T553.md](records/units/T553.md)."
    acceptance = "just test-file on CokernelExample.lean passes, and the check command of the record prints `accepted`. It repeats the image of the value map, the relations, the trivial value module and the refusal of the componentwise pairing."

### Unit U45: T065
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2.5h
Agent: frontier
- [ ] T065 id = "T065"
    order = 45
    prerequisites = ["T553", "T062", "T064"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `031-bil-wform@1`. Agent: frontier. Delivered by units: the control for A10, which is an `example` that cites the theorems of `CokernelExample.lean` (T553). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T063: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.BilWform.V1.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. Control for A10 (state it as an `example` in Release.lean): X = (ℤ, 0, 0) → Y = U (carrier ℤe ⊕ ℤf, values ℤ, b(e,f) = 1, b(e,e) = b(f,f) = 0) with f(1) = e and α = 0 : 0 → ℤ. The carrier quotient is ℤ² / ℤe ≅ ℤ; the value submodule N_W is generated by im α and by b′(f x, y), b′(y, f x), so it contains b(e,f) = 1 and the value quotient is 0. The naive formula b̄([x],[y]) = [b′(x,y)] with value quotient coker α = ℤ is not well defined here (b(e,f) = 1 would have to vanish). The library's `LeanCategories/Modules/Bilinear/Valued/Cokernel.lean` (`leftMixedRelations`, `rightMixedRelations`, `cokernelObject`, `comp_cokernelProjection`, `cokernelDesc`) already uses the correct value submodule; reuse it. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilWform/V1/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilWform.V1.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.15: Restrict and compare forms with a fixed value module
Deliverable: A client can restrict a pairing to a submodule, compute adjoints and radicals, form orthogonal sums and compare them under change of values and scalars. The interface uses the modules `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V<n>/` for the versions 0, 1, 2 of `032-bilin-module`, each with `Statements.lean`, `Constructors.lean`, `Actions.lean` and `Release.lean`, the release imported by `Integration/RegistryConsumer/RegistryConsumer.lean`.
Inspect: Compare the rational diagonal and the degenerate plane, then check the restriction lift at its prescribed value module. Open `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Release.lean`: the product `fullDomainPublication` of the last version elaborates and every control named below is an `example` there; in `Integration/RegistryConsumer` run `lake update` and `lake build`, which imports each release.
Acceptance: just test-push

### Unit U46: T556
Paths: LeanCategories/Modules/Bilinear/Valued/QuotientForm.lean
Budget: 1h
Agent: open-high
- [x] T556 id = "T556"
    order = 46
    prerequisites = []
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The quotient of a formed module with the same values. Agent: open-high. Let b : M × M → W and let N be a submodule of M. There is a bilinear map on M/N with values in W that b induces exactly when N lies in the left and in the right radical. Then the projection M → M/N is a formed map, and every formed map that vanishes on N factors through it in exactly one way. This is the row A08 of T066 for quotients with fixed values. The file, its statements, hints and check are given in full. Full text: [records/units/T556.md](records/units/T556.md)."
    acceptance = "just test-file on QuotientForm.lean passes, and the check command of the record prints `accepted`. It repeats the criterion, the formula of the form on the quotient and the unique factorization."

### Unit U47: T557
Paths: LeanCategories/Modules/Bilinear/Valued/Complements.lean
Budget: 1h
Agent: open-high
- [x] T557 id = "T557"
    order = 47
    prerequisites = []
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The left and the right orthogonal complement of a submodule. Agent: open-high. For b : M × M → W and a submodule S the left complement {x : b(x, s) = 0 for s in S} is the kernel of M → Hom(S, W), x ↦ b(x, -), and the right complement is the kernel for the other argument. The complements of M are the two radicals, for a symmetric form the two complements are equal, and for b(x, y) = x₁y₂ on ℤ² and the line of the first basis vector they are different. This is the row A09 of T066 for complements. The file, its statements, hints and check are given in full. Full text: [records/units/T557.md](records/units/T557.md)."
    acceptance = "just test-file on Complements.lean passes, and the check command of the record prints `accepted`. It repeats the membership, the case of the whole module, the symmetric case and the example."

### Unit U48: T066
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: frontier
- [ ] T066 id = "T066"
    order = 48
    prerequisites = ["T556", "T557", "T001", "T008", "T051", "T104", "dzackgarza/lean-categories#278:T20258", "dzackgarza/lean-categories#278:T20259", "dzackgarza/lean-categories#278:T20273", "dzackgarza/lean-categories#278:T20274", "dzackgarza/lean-categories#278:T20284", "dzackgarza/lean-categories#279:T30228", "dzackgarza/lean-categories#278:T20261", "dzackgarza/lean-categories#278:T20262", "dzackgarza/lean-categories#278:T20271", "dzackgarza/lean-categories#278:T20361", "dzackgarza/lean-categories#278:T29032", "dzackgarza/lean-categories#278:T29042", "dzackgarza/lean-categories#279:T39030"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `032-bilin-module@0` (category BilinModule(R,W)). Agent: frontier. Delivered by units: the quotient of a form with the same values by a submodule of both radicals, with the unique factorization (T556, for A08), and the left and the right complement of a submodule (T557, for A09). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V0`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [032-bilin-module version 0](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-0). Fixed statements: A01 ([032-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a01)): For commutative R and W∈Ob(Mod_R), a fixed-value object B=(M,b)∈Ob(BilinModule(R,W)) with b∈B_R(M,M;W). An arrow f:B⟶C is an R-linear map of carriers preserving b exactly in the fixed W. A02 ([032-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a02)): Forget:BilinModule(R,W)⥤Mod_R and FixedValue:BilinModule(R,W)⥤BilWForm(R), the latter sends (M,b) to (M,W,b) and f to (f,id_W). Their selected carrier comparison is the actual natural isomorphism. A03 ([032-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a03)): For B=(M,b), N an actual Submodule R M, restrict(B,N)∈Ob(BilinModule(R,W)) with pairing b restricted along N↪M. Its defining arrow restrict(B,N)⟶_BilinModule(R,W)B uses the actual module inclusion. A04 ([032-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a04)): The selected restriction lift is a lift of the mono along the actual declared functor, with typed object, defining map and both base comparison maps, as specified at Arrows(BilinModule). A05 ([032-bilin-module-A05](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a05)): For fixed R,W the selected pairing is a point of the contravariant tensor-Hom form object. Restriction/pullback is precomposition along the actual f⊗f. A06 ([032-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a06)): For X fixed-value formed and f:U(X)→Y an ordinary module map, form the restriction to ker(f) and its inclusion into X. Preserve original pairing on the kernel. A07 ([032-bilin-module-A07](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a07)): Retain the actual named RationalDiagonal(2,3) and degenerate-plane source, target and map used by the fixed RX08/RX-LIFT inputs; their admitted construction is an instance of the variable/fixed-value form and map interface. A08 ([032-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a08)): For b on the admitted finite free field modules retain the two curried maps x↦b(x,-), y↦b(-,y) into Hom_R(M,W), their actual left/right kernel inclusions and the defect quotients coker(λ_L), coker(λ_R) of the two specified transposes, compared only under an actual symmetry or transport proof. For a quotient with fixed W, require the relation submodule in both radicals; return the descended formed object and formed projection, with value component id_W. On parallel formed arrows f,g:S→B use K=im(U(f)-U(g)), where U is the carrier functor; their fixed-value coequalizer exists iff K is in both radicals. Return the actual universal factor for any compatible formed map using its underlying quotient factor. Reject absence of either radical containment, rather than quotient W or identify isotropy with radical membership. Distinguish symmetry, evenness and diagonal quadratic refinement. A09 ([032-bilin-module-A09](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a09)): For forms b,c at fixed W in the admitted finite free field domain, orthogonal sum on M⊕N has pairing b⊕c((x,y),(x′,y′))=b(x,x′)+c(y,y′) and actual orthogonal injections. Scaling by a scalar or value endomorphism uses actual postcomposition. Orthogonal complement of S↪M is the kernel of the restricted adjoint M→Hom_R(S,W), x↦b(x,i_S(-)); for nonsymmetric forms distinguish left and right complement. On admitted finite projective/perfect restrictions, choose the actual orthogonal splitting when the direct-sum comparison holds. This task owns the corrected public declarations `fixedValue`, `fixedValueRealization`, `carrierRoutes`, `bilinModuleForgetDeclaration`, `bilinModuleForgetRealization`, `forgetMonoLift`; later rows use these and do not define a second copy. Catalogue items whose published form this version gives: `032.degenerate-plane`, `032.fixed-value`, `032.forget`, `032.forget-carrier`, `032.form`, `032.hom`, `032.kernel-restriction`, `032.orthogonal-complement`, `032.orthogonal-sum`, `032.quotient-descent`, `032.radicals`, `032.rational-diagonal`, `032.restriction`, `032.scaling`. External inputs, already delivered before this scope: the items `025.linear-map`, `025.apply` and `026.compose` (for A01); the items `025.kernel`, `025.image` and `028.span` and `028.rank` (for A06). The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`. The mathematical content comes from T001, T051, T008 of this document. Import the files of the units in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V0.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U49: T067
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T067 id = "T067"
    order = 49
    prerequisites = ["T066"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `032-bilin-module@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Actions.lean` defining, for every row first required at version 0 (the rows listed in T066), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V0.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U50: T068
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T068 id = "T068"
    order = 50
    prerequisites = ["T067"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `032-bilin-module@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T066: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.BilinModule.V0.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. Control for A08 (as `example`s in Release.lean): on B = (ℚ², diag(1,0)) the radical is ℚe₂; for f(1) = e₂, g = 0 from S = ℚ the relation K = ℚe₂ lies in both radicals and the fixed-value coequalizer is (ℚe₁, ⟨1⟩); on B = U ⊗ ℚ (radical 0) with f(1) = e, g = 0 the relation ℚe is isotropic but not in a radical, and the coequalizer is rejected. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V0.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U51: T069
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T069 id = "T069"
    order = 51
    prerequisites = ["T003", "T066", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `032-bilin-module@1` (category BilinModule(R,W)). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V1`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03, A04, A05, A06, A07, A08, A09) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V0/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [032-bilin-module version 1](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-1). Fixed statements: A10 ([032-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a10)): For α:W⟶_Mod_R W', ChangeValue_α:BilinModule(R,W)⥤BilinModule(R,W') sending b to α∘b and preserving the actual carrier maps; for q:R⟶_CommRing S, BaseChange_q:BilinModule(R,W)⥤BilinModule(S,S⊗_R W) with selected scalar-extension map action. A11 ([032-bilin-module-A11](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a11)): The selected change-value restriction uses the actual four lift outputs at the registered arrow interface and its actual induced factor map. A12 ([032-bilin-module-A12](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a12)): Extend the same object/map actions and restriction to the admitted integral modules and actual composed-lift outputs. A13 ([032-bilin-module-A13](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a13)): The actual paired cone and source comparison have the selected degenerate_plane_with_dot object and both component value maps. For α:W→W′, X with values W, K with values W′ and i:K→changeValue(α)(X), retain the actual comparison changeValue(α)(pulledBack(α,X,i))≅K in both directions, including nonmonic i for the source-comparison construction. This is not the mono-lift admission of an arbitrary i. This task owns the corrected public declarations `bilinModuleBaseChangeDeclaration`, `bilinModuleBaseChangeRealization`, `bilinModuleChangeValueDeclaration`, `bilinModuleChangeValueRealization`; later rows use these and do not define a second copy. Catalogue items whose published form this version gives: `032.base-change`, `032.change-value`, `032.degenerate-plane`, `032.form`, `032.pulled-back`. External inputs, already delivered before this scope: the items `025.linear-map`, `025.apply` and `026.compose` (for A01); the items `025.kernel`, `025.image` and `028.span` and `028.rank` (for A06). The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`. The mathematical content comes from T003 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V1.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U52: T070
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T070 id = "T070"
    order = 52
    prerequisites = ["T067", "T069"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `032-bilin-module@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Actions.lean` defining, for every row first required at version 1 (the rows listed in T069), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V1.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U53: T071
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T071 id = "T071"
    order = 53
    prerequisites = ["T068", "T070"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `032-bilin-module@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T069: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.BilinModule.V1.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V1.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U54: T072
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T072 id = "T072"
    order = 54
    prerequisites = ["T007", "T050", "T069", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `032-bilin-module@2` (category BilinModule(R,W)). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.BilinModule.V2`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03, A04, A05, A06, A07, A08, A09, A10, A11, A12, A13) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V1/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [032-bilin-module version 2](../010-public-api-functorial-transport/downstream-owners.md#032-bilin-module-version-2). Fixed statements: A14 ([032-bilin-module-A14](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a14)): For the selected scalar/value-change and orthogonal constructions use the actual comparison maps. Do not identify a kernel after nonflat base change with the scalar extension of the old kernel; retain the hypotheses of any comparison. A15 ([032-bilin-module-A15](../010-public-api-functorial-transport/api-obligations.md#032-bilin-module-a15)): Extend the ordinary adjoint, radical, orthogonal complement, orthogonal sum, scaling and quotient-descent operations of @0 to the admitted integral formed modules. For symmetric B and a selected totally isotropic mono i:S→B, take the actual orthogonal inclusion w:W↪B, j:S→W with wj=i, and the fixed-value quotient q:W→W/im(j), with its actual compatible-map factors. Primitivity is not required for this quotient; torsion is retained. Catalogue items whose published form this version gives: `032.change-value-base-change`, `032.isotropic-reduction`, `032.orthogonal-complement`, `032.orthogonal-sum`, `032.quotient-descent`, `032.radicals`. External inputs, already delivered before this scope: the items `025.linear-map`, `025.apply` and `026.compose` (for A01); the items `025.kernel`, `025.image` and `028.span` and `028.rank` (for A06). The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`. The mathematical content comes from T007, T050 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V2.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U55: T073
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T073 id = "T073"
    order = 55
    prerequisites = ["T070", "T072"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `032-bilin-module@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Actions.lean` defining, for every row first required at version 2 (the rows listed in T072), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V2.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U56: T074
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T074 id = "T074"
    order = 56
    prerequisites = ["T071", "T073"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `032-bilin-module@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T072: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.BilinModule.V2.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. The closed-module inputs of this stage are the items `025.hom-module`, `025.tensor-hom-adjunction` and `025.evaluation-pairing` and `025.multilinear-map`."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/BilinModule/V2/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.BilinModule.V2.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.16: Lift kernels and compare images of maps of formed modules
Deliverable: A client can compose squares of formed maps, lift a kernel of an underlying linear map and compare the resulting arrows after changing values or scalars. The interface uses the modules `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V<n>/` for the versions 0, 1, 2 of `033-arrows-bilin-module`, each with `Statements.lean`, `Constructors.lean`, `Actions.lean` and `Release.lean`, the release imported by `Integration/RegistryConsumer/RegistryConsumer.lean`.
Inspect: Check a composite lift against the two successive lifts and compare the transformed image factorization. Open `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Release.lean`: the product `fullDomainPublication` of the last version elaborates and every control named below is an `example` there; in `Integration/RegistryConsumer` run `lake update` and `lake build`, which imports each release.
Acceptance: just test-push

### Unit U57: T075
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T075 id = "T075"
    order = 57
    prerequisites = ["T001", "T066", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `033-arrows-bilin-module@0` (category Arr(BilinModule(R,W))). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [033-arrows-bilin-module version 0](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-0). Fixed statements: A01 ([033-arrows-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a01)): For f:B⟶_BilinModule(R,W)C, Arrow.mk f is an object of Arr(BilinModule(R,W)); a morphism is the actual square (a,b) with g∘a=b∘f. A02 ([033-arrows-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a02)): Arr(Forget):Arr(BilinModule(R,W))⥤Arr(Mod_R) and Arr(FixedValue):Arr(BilinModule(R,W))⥤Arr(BilWForm(R)) with actual arrow and square actions. A03 ([033-arrows-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a03)): For the selected forget functor U:C⥤D, B∈Ob(C) and mono i:K↪U(B) in D, the declared lift computation yields B'∈Ob(C), j:B'⟶_C B, s:U(B')⟶_D K and t:K⟶_D U(B'), with inverse equations and U(j)=i∘s. For Y∈Ob(C), g:U(Y)⟶K, f:Y⟶B, U(f)=i∘g, return h:Y⟶_C B' satisfying s∘U(h)=g and j∘h=f. Use the actual selected lift. A04 ([033-arrows-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a04)): For an ordinary map f:U(B)→N, with B fixed-value formed, lift its kernel inclusion to B by restricting the original pairing. In general the restricted form is not zero; for a form-preserving f to another formed object the restricted pairing on its kernel vanishes. Retain the actual ordinary map and inclusion. A05 ([033-arrows-bilin-module-A05](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a05)): For admitted fixed-value formed maps over fields, the actual image factorization in carriers carries the restricted target form; the relation kernel is contained in both source radicals because the map preserves the pairing. The coimage quotient therefore has the descended source form and its canonical comparison with the image is a formed isomorphism. For parallel fixed-value arrows f,g the quotient of the common target by im(U(f)-U(g)) exists only with both radical containments as in BilinModule@0; carry the actual formed projection and universal factors, not a variable-value cokernel. Catalogue items whose published form this version gives: `033.arrow`, `033.carrier-comparison`, `033.image-factorization`, `033.kernel-lift`, `033.lift-mono`, `033.source`, `033.target`, `033.to-module-arrows`, `033.to-variable-value-arrows`. External inputs, already delivered before this scope: the items `025.kernel`, `025.image` and `028.span` and `028.rank` (for A04). The mathematical content comes from T001 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U58: T076
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T076 id = "T076"
    order = 58
    prerequisites = ["T067", "T075"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `033-arrows-bilin-module@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Actions.lean` defining, for every row first required at version 0 (the rows listed in T075), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U59: T077
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T077 id = "T077"
    order = 59
    prerequisites = ["T076"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `033-arrows-bilin-module@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T075: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. Control for A05: the same two parallel pairs as the BilinModule@0 control of T068; the first gives the formed projection ℚ² → ℚe₁, the second is rejected, and isotropy of K is not accepted in place of radical containment."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V0.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U60: T078
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T078 id = "T078"
    order = 60
    prerequisites = ["T003", "T066", "T069", "T075", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `033-arrows-bilin-module@1` (category Arr(BilinModule(R,W))). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03, A04, A05) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V0/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [033-arrows-bilin-module version 1](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-1). Fixed statements: A06 ([033-arrows-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a06)): Arr(ChangeValue_α):Arr(BilinModule(R,W))⥤Arr(BilinModule(R,W')); Arr(BaseChange_q):Arr(BilinModule(R,W))⥤Arr(BilinModule(S,S⊗_R W)), on actual arrows and commutative squares. A07 ([033-arrows-bilin-module-A07](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a07)): Extend the same arrow objects, square and functor actions to full composed lifts and integral carrier/value domains. A08 ([033-arrows-bilin-module-A08](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a08)): For the selected F=ChangeValue_α:C⥤D, B∈Ob(C), mono i:K↪F(B), return B'∈Ob(C), j:B'⟶_C B, s:F(B')⟶_D K, t:K⟶_D F(B'), with inverse equations and F(j)=i∘s. On actual compatible f:Y⟶B and g:F(Y)⟶K, return h:Y⟶_C B' satisfying j∘h=f, s∘F(h)=g. A09 ([033-arrows-bilin-module-A09](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a09)): For U:C⥤D and V:D⥤E with the selected lift data, lift i:K↪V(U(X)) along V at U(X), obtaining Y∈Ob(D), j:Y⟶U(X), s:V(Y)⟶K and inverse t. Lift the admitted mono j along U at X, obtaining X′∈Ob(C), k:X′⟶X, a:U(X′)⟶Y and inverse b. The composite defining arrow is k, the comparison is s∘V(a):V(U(X′))⟶K with inverse V(b)∘t. Retain both stages. On a compatible f:Z⟶X and g:V(U(Z))⟶K, factor U(f) along the selected V-lift and then factor f along the selected U-lift using the first factor as the base arrow. A10 ([033-arrows-bilin-module-A10](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a10)): For change of value α and extension of scalars q, compute the transformed arrow and the actual comparison from its underlying module diagram; lifted kernels/images use the actual newly selected data, and composite lift mediators satisfy both comparison and defining-map equations. Admit only the stated mathematical lift domains (e.g. forget and change value over fixed carrier), not a lift along every functor. This task owns the corrected public declarations `changeValueMonoLift`, `changeValueMonoLiftComputation`; later rows use these and do not define a second copy. Catalogue items whose published form this version gives: `033.arrow`, `033.change-functors`, `033.lift-change-value`, `033.lift-composition`, `033.lift-transport`. External inputs, already delivered before this scope: the items `025.kernel`, `025.image` and `028.span` and `028.rank` (for A04). The mathematical content comes from T003 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U61: T079
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T079 id = "T079"
    order = 61
    prerequisites = ["T067", "T070", "T076", "T078"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `033-arrows-bilin-module@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Actions.lean` defining, for every row first required at version 1 (the rows listed in T078), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U62: T080
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T080 id = "T080"
    order = 62
    prerequisites = ["T077", "T079"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `033-arrows-bilin-module@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T078: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V1.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U63: T081
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T081 id = "T081"
    order = 63
    prerequisites = ["T007", "T066", "T069", "T078", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `033-arrows-bilin-module@2` (category Arr(BilinModule(R,W))). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03, A04, A05, A06, A07, A08, A09, A10) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V1/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [033-arrows-bilin-module version 2](../010-public-api-functorial-transport/downstream-owners.md#033-arrows-bilin-module-version-2). Fixed statements: A11 ([033-arrows-bilin-module-A11](../010-public-api-functorial-transport/api-obligations.md#033-arrows-bilin-module-a11)): Extend the same actual formed image, underlying kernel restriction and descended quotient maps to the integral formed domains of BilinModule@2, with the original isotropic-reduction and sublattice continuations. Catalogue items whose published form this version gives: `033.image-factorization`. External inputs, already delivered before this scope: the items `025.kernel`, `025.image` and `028.span` and `028.rank` (for A04). The mathematical content comes from T007 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U64: T082
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T082 id = "T082"
    order = 64
    prerequisites = ["T067", "T070", "T079", "T081"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `033-arrows-bilin-module@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Actions.lean` defining, for every row first required at version 2 (the rows listed in T081), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U65: T083
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T083 id = "T083"
    order = 65
    prerequisites = ["T080", "T082"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `033-arrows-bilin-module@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T081: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/ArrowsBilinModule/V2/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.ArrowsBilinModule.V2.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.17: Compute with integral lattices, their embeddings and overlattices
Deliverable: A client can form named lattices, compute their metric duals and discriminants, test primitivity and construct overlattices from isotropic subgroups. The interface uses the modules `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V<n>/` for the versions 0, 1, 2 of `034-integral-lattice`, each with `Statements.lean`, `Constructors.lean`, `Actions.lean` and `Release.lean`, the release imported by `Integration/RegistryConsumer/RegistryConsumer.lean`.
Inspect: Follow the carrier and form of E₈ and the selected Aₙ lattices, then check primitivity using the quotient and the isotropy condition for gluing. Open `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Release.lean`: the product `fullDomainPublication` of the last version elaborates and every control named below is an `example` there; in `Integration/RegistryConsumer` run `lake update` and `lake build`, which imports each release.
Acceptance: just test-push

### Unit U66: T084
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T084 id = "T084"
    order = 66
    prerequisites = ["T002", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `034-integral-lattice@0` (category IntegralLattice(R)). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [034-integral-lattice version 0](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-0). Fixed statements: A01 ([034-integral-lattice-A01](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a01)): E8∈Ob(IntegralLattice(ℤ)) with its actual specified form and carrier; a selected admitted integral lattice is an object of IntegralLattice(R) with the formal lattice structure/evidence. ForgetForm:IntegralLattice(R)⥤BilinModule(R,R), with actual map action. A02 ([034-integral-lattice-A02](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a02)): Rank and cardinality use the declared core functors after actual carrier selection, with outputs in Cardinals. Pairing is the Sets morphism U(M)×U(M)⟶U(W) for the selected lattice form, with its actual value module W. A03 ([034-integral-lattice-A03](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a03)): For the selected A_n and E8 lattice objects retain the actual carrier, form and selected Gram presentation, the rank invariant and its finite-cardinal comparison. A basis comparison transforms G by PᵀGP. This task owns the corrected public declarations `integralLatticeFormForgetDeclaration`, `integralLatticeFormForgetRealization`; later rows use these and do not define a second copy. Catalogue items whose published form this version gives: `034.forget-form`, `034.lattice`, `034.norm`, `034.rank`, `034.root-lattice`, `034.underlying-cardinality`, `based-lattices.change-basis`. The mathematical content comes from T002 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U67: T085
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T085 id = "T085"
    order = 67
    prerequisites = ["T084"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `034-integral-lattice@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Actions.lean` defining, for every row first required at version 0 (the rows listed in T084), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U68: T086
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T086 id = "T086"
    order = 68
    prerequisites = ["T085"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `034-integral-lattice@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T084: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V0.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U69: T087
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T087 id = "T087"
    order = 69
    prerequisites = ["T006", "T084", "T104", "T507"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `034-integral-lattice@1` (category IntegralLattice(R)). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V0/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [034-integral-lattice version 1](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-1). Fixed statements: A04 ([034-integral-lattice-A04](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a04)): Use actual BilWForm(R) metric dual/discriminant objects and their defining formed morphisms from the integral-form object, as specified by BilWForm@1. Extend the selected lattice/form maps and quotient continuations without losing the actual scalar/value/ambient data. A05 ([034-integral-lattice-A05](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a05)): For the selected arithmetic domain R=ℤ, K=ℚ, V=L⊗K with actual map L↪V. Metric dual L#={x∈V:b_K(x,L)⊆ℤ} with inclusion, and the comparison L#≅Hom_Z(L,ℤ), x↦b_K(x,-). Discriminant A_L=L#/L, with quotient map and actual comparison to coker(adj_b). Discriminant bilinear pairing ([x],[y])↦b_K(x,y) mod ℤ in ℚ/ℤ; for even L, quadratic value b_K(x,x) mod 2ℤ in ℚ/2ℤ (or explicitly compared half-value convention). Return actual value quotient maps and form. Its cardinality is abs det G for a chosen integral basis, as a cardinal object; invariant factors use the actual Smith quotient iso. Catalogue items whose published form this version gives: `034.discriminant-bilinear-form`, `034.discriminant-form-arrows`, `034.discriminant-group`, `034.discriminant-quadratic-form`, `034.dual-comparison`, `034.metric-dual`. The mathematical content comes from T006, T507 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U70: T088
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T088 id = "T088"
    order = 70
    prerequisites = ["T085", "T087"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `034-integral-lattice@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Actions.lean` defining, for every row first required at version 1 (the rows listed in T087), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U71: T089
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T089 id = "T089"
    order = 71
    prerequisites = ["T086", "T088"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `034-integral-lattice@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T087: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. Control for A05 (as an `example`): for the negative-definite A₂(−1) with Gram [[−2,1],[1,−2]] (the convention of research D4), the class of (2e₁+e₂)/3 generates A_L ≅ ℤ/3 and q_L of it is −2/3 mod 2ℤ (= 4/3), which differs from the value 2/3 of the positive-definite A₂; the sign of the form must be kept."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V1.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U72: T090
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T090 id = "T090"
    order = 72
    prerequisites = ["T007", "T050", "T053", "T087", "T104", "T508"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `034-integral-lattice@2` (category IntegralLattice(R)). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03, A04, A05) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V1/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [034-integral-lattice version 2](../010-public-api-functorial-transport/downstream-owners.md#034-integral-lattice-version-2). Fixed statements: A06 ([034-integral-lattice-A06](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a06)): Orthogonal sum and scaling by nonzero integer on the admitted domain; construct the actual form-preserving inclusions for sum and the changed pairing for scaling (identity of carriers is not in general an isometry). Include standard rank-one and hyperbolic plane objects and A,D,E root lattices with actual root presentations, sign convention and Gram comparison. A07 ([034-integral-lattice-A07](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a07)): For a supplied isometric embedding i:L↪M compute primitivity via torsion-free cokernel, orthogonal complement ker(M→Hom_Z(L,ℤ)), and actual inclusions; compare sum of L and L⊥ to M using the actual embedding and quotient. For a supplied lattice isometry, act on metric dual and discriminant form, including inverse maps; compute the actual induced finite automorphism and kernel of the discriminant representation on the admitted finite definite automorphism groups. A08 ([034-integral-lattice-A08](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a08)): For even L with nondegenerate rational extension, isotropic subgroups H↪A_L are subgroup points on which the discriminant quadratic map vanishes. Pull back L#↠A_L along H↪A_L to obtain the actual overlattice L_H↪L# with restricted pairing, L↪L_H and L_H/L≅H. Its discriminant form is H^⊥/H, with comparison induced by inclusions and quotient maps. For an anti-isometry of selected discriminant subgroups of even L and M, form its graph in A_L⊕A_M and apply the same isotropic pullback to L⊕M. Require vanishing of the quadratic map on H, not merely the bilinear self-pairing modulo ℤ. An integral (possibly odd) overlattice obtained from bilinear-isotropic data is not the even refinement. The quotient comparison uses L_H#=π⁻¹(H^⊥) in L#, where π:L#→A_L, then descends π along L_H to H^⊥/H; do not compare only cardinalities. A09 ([034-integral-lattice-A09](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a09)): For a selected primitive totally isotropic P↪L with L finite free symmetric and nondegenerate, refine the actual BilinModule@2 fixed-value quotient P^⊥/P to an integral lattice. Retain the orthogonal inclusion, factor P→P^⊥, quotient projection to the forgotten lattice form and its universal factors. A primitive vector may have divisibility greater than one. For supplied integral isometries and primitive embeddings, retain the actual matrix/linear map and inverse or defining inclusion, preserve the form, and compute the induced discriminant action. Determine isometry and construct isometries on the exact source-prescribed definite and supported indefinite domains; full O(L), the component-preserving subgroup O⁺(L) and discriminant kernel are separate selected groups. A10 ([034-integral-lattice-A10](../010-public-api-functorial-transport/api-obligations.md#034-integral-lattice-a10)): For selected lattice norm/root and invariant-submodule requests retain the actual subset or generated submodule and inclusion; use the specified norm-shell enumeration on definite domains and the admitted orbit methods on indefinite domains. For the supplied swap involution compute fixed/anti-fixed submodules and the index/quotient of their sum. Catalogue items whose published form this version gives: `034.discriminant-representation`, `034.eichler-criterion`, `034.even-overlattice`, `034.extend-isometry`, `034.homogeneous-space`, `034.hyperbolic-plane`, `034.isotropic-reduction`, `034.orthogonal-complement`, `034.orthogonal-sum`, `034.overlattice`, `034.primitive`, `034.primitive-glue`, `034.rank-one`, `034.root-lattice`, `034.roots`, `034.scaling`, `equivariant-lattices.invariant`. The mathematical content comes from T007, T508, T050, T053 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U73: T091
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T091 id = "T091"
    order = 73
    prerequisites = ["T088", "T090"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `034-integral-lattice@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Actions.lean` defining, for every row first required at version 2 (the rows listed in T090), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U74: T092
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T092 id = "T092"
    order = 74
    prerequisites = ["T089", "T091"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `034-integral-lattice@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T090: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. Controls (as `example`s): A08: for U(2) = [[0,2],[2,0]] and H = ⟨e/2⟩ (q = 0) the overlattice has basis e/2, f, Gram [[0,1],[1,0]] and inclusion matrix diag(2,1); for ⟨2⟩ ⊥ ⟨2⟩ the class of (e+f)/2 has bilinear self-pairing 1 ∈ ℤ but q = 1 mod 2ℤ, so it is rejected as even glue; the discriminant form of L_H is H^⊥/H (T508). A09: in L = U(2) ⊥ ⟨2⟩ with basis e, f, g the isotropic vector e is primitive with divisibility 2 (b(e,f) = 2), e^⊥ = ℤe ⊕ ℤg and e^⊥/ℤe ≅ ⟨2⟩; the non-primitive P = ℤ·2e is rejected."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/IntegralLattice/V2/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.IntegralLattice.V2.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.18: Transport subobjects of formed modules
Deliverable: A client can lift a submodule to a formed subobject, intersect lifted subobjects and take inverse images along formed maps. The interface uses the modules `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V<n>/` for the versions 0, 1, 2 of `050-subobjects-bilin-module`, each with `Statements.lean`, `Constructors.lean`, `Actions.lean` and `Release.lean`, the release imported by `Integration/RegistryConsumer/RegistryConsumer.lean`.
Inspect: Compare restrictions with change of values or scalars and follow the inclusion square of an inverse image. Open `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Release.lean`: the product `fullDomainPublication` of the last version elaborates and every control named below is an `example` there; in `Integration/RegistryConsumer` run `lake update` and `lake build`, which imports each release.
Acceptance: just test-push

### Unit U75: T093
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T093 id = "T093"
    order = 75
    prerequisites = ["T001", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `050-subobjects-bilin-module@0` (category Subobjects(BilinModule(R,W))). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [050-subobjects-bilin-module version 0](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-0). Fixed statements: A01 ([050-subobjects-bilin-module-A01](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a01)): For C=BilinModule(R,W), a selected mono j:K↪B in C defines (j,Mono j)∈Ob(Subobjects(C)), and a commuting square defines its morphism. Domain:Subobjects(C)⥤C and Inclusion:Subobjects(C)⥤Arr(C) on actual objects and square actions. A02 ([050-subobjects-bilin-module-A02](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a02)): For the selected ordinary-module mono i:K↪Forget(B), the registered lift at the arrow interface supplies the actual formed mono j:B'↪B. This mono is the selected subobject's input, with all its dependent comparison maps. This task owns the corrected public declarations `subobjectsBilinDomainDeclaration`, `subobjectsBilinDomainRealization`, `subobjectsBilinInclusionDeclaration`, `subobjectsBilinInclusionRealization`; later rows use these and do not define a second copy. Catalogue items whose published form this version gives: `050.domain`, `050.domain-comparison`, `050.inclusion`, `050.subobject`, `050.to-module-subobjects`. The mathematical content comes from T001 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U76: T094
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T094 id = "T094"
    order = 76
    prerequisites = ["T093"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `050-subobjects-bilin-module@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Actions.lean` defining, for every row first required at version 0 (the rows listed in T093), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U77: T095
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T095 id = "T095"
    order = 77
    prerequisites = ["T094"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `050-subobjects-bilin-module@0`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T093: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V0.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U78: T096
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T096 id = "T096"
    order = 78
    prerequisites = ["T003", "T093", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `050-subobjects-bilin-module@1` (category Subobjects(BilinModule(R,W))). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V0/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [050-subobjects-bilin-module version 1](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-1). Fixed statements: A03 ([050-subobjects-bilin-module-A03](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a03)): Extend the same mono-arrow objects, domain/inclusion functors and square actions to the actual successive change-value and restriction lift outputs. A04 ([050-subobjects-bilin-module-A04](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a04)): For change-value/base-change lifts, compare the actual changed and restricted forms along the selected four-map lift. Saturation or integral submodule membership refers to the actual ℤ-module relation and pairing restricted along its actual inclusion. Compute form restricted along its actual inclusion, orthogonal complement and inclusion on the admitted integral finite free domain; a degenerate restriction may be a formed subobject without being an intrinsic lattice. Catalogue items whose published form this version gives: `050.change-lifts`, `050.domain`, `050.inclusion`, `050.orthogonal-lift`, `050.saturation`. The mathematical content comes from T003 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U79: T097
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T097 id = "T097"
    order = 79
    prerequisites = ["T094", "T096"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `050-subobjects-bilin-module@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Actions.lean` defining, for every row first required at version 1 (the rows listed in T096), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U80: T098
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T098 id = "T098"
    order = 80
    prerequisites = ["T095", "T097"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `050-subobjects-bilin-module@1`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T096: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V1.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U81: T099
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Statements.lean, LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Constructors.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T099 id = "T099"
    order = 81
    prerequisites = ["T007", "T096", "T104"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Constructors of `050-subobjects-bilin-module@2` (category Subobjects(BilinModule(R,W))). Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Statements.lean`, namespace `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2`, with, for every row Axx first required at this version, the structures `Axx.Values`, `Axx.Actions (v : Axx.Values)` and `Axx.Laws v a` whose fields are exactly the row's fixed statement below. Rows first required at earlier versions (A01, A02, A03, A04) are imported from `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V1/Statements.lean` and not restated. Then write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Constructors.lean` defining each `Axx.values : Axx.Values` from the existing library definitions (no second copy of a definition) and the product `publicInputTelescopes` of all of them, including every displayed projection and value equality and every comparison with the selected model; each input is a mathematical value from its named producer, with its endpoints, roles and admission hypotheses as stated. An abstract signature or a constructor history does not meet this. Version domain: [050-subobjects-bilin-module version 2](../010-public-api-functorial-transport/downstream-owners.md#050-subobjects-bilin-module-version-2). Fixed statements: A05 ([050-subobjects-bilin-module-A05](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a05)): For fixed formed B=(M,b) and selected module subobjects S,T↪M, lift their inclusions by the actual restriction forms. In the fixed ambient compute meet as module intersection with restricted pairing and join as module sum with restricted pairing; every inclusion preserves the actual restricted form. Equality over B is equality of their images under Forget. A06 ([050-subobjects-bilin-module-A06](../010-public-api-functorial-transport/api-obligations.md#050-subobjects-bilin-module-a06)): For a formed morphism f:B→C, compute inverse image of a selected subobject T↪C by its module pullback and restriction of b, and image of S↪B by the actual formed image factorization. Give both defining squares, and inclusion maps for their fixed-ambient posets. Orthogonal complement of S is the lift of the corresponding adjoint kernel, retaining actual inclusion; distinguish left and right for nonsymmetric forms. Catalogue items whose published form this version gives: `050.inverse-image`, `050.isotropic`, `050.meet-join`, `050.orthogonal-lift`, `050.to-module-subobjects`. The mathematical content comes from T007 of this document."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Statements.lean`, `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Constructors.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.publicInputTelescopes` elaborates with one field per row. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U82: T100
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Actions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T100 id = "T100"
    order = 82
    prerequisites = ["T097", "T099"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Actions of `050-subobjects-bilin-module@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Actions.lean` defining, for every row first required at version 2 (the rows listed in T099), `Axx.actions : Axx.Actions Axx.values` by its explicit typed body, whole-family equality or universal construction, with all laws needed to form the homomorphism, functor, natural transformation or cone the row names, and the product `lawfulPublicBodies` of all of them with the exact row equations. Derived bodies are published through the existing normalized computation interface, keeping their tagged slots and public computational heads; the row's comparison fixes the full parameter domain and the chosen model, and no new primitive route stands in for a composite."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Actions.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.lawfulPublicBodies` elaborates. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U83: T101
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Release.lean, Integration/RegistryConsumer/RegistryConsumer.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T101 id = "T101"
    order = 83
    prerequisites = ["T098", "T100"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Laws and publication of `050-subobjects-bilin-module@2`. Write `LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Release.lean` proving every `Axx.laws : Axx.Laws Axx.values Axx.actions` for the rows of T099: all universal quantifiers, universal properties, comparison maps with their inverse equations, separating domains, rejection clauses and the extensions the rows demand, not a chosen sample. Define the product `fullDomainPublication` of these laws, `publicInputTelescopes`, `lawfulPublicBodies` and the `fullDomainPublication` of every earlier version of this category. Add to `Integration/RegistryConsumer/RegistryConsumer.lean` the import of this module and one `example` that applies `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.fullDomainPublication`. This version completes only its own scope; the obligations of earlier versions stay in force. Control for A05 (as an `example`): in B = U with S = ℤe and T = ℤf, the meet is 0 and the join is ℤe + ℤf with restricted form equal to b_U; S and T are both isotropic, so the restricted forms on S and T are zero."
    acceptance = "`just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SubobjectsBilinModule/V2/Release.lean` report no error, no `sorry`, no deprecated name and no lint warning; `CasCatalogue.CategoryVersionChecks.SubobjectsBilinModule.V2.fullDomainPublication` elaborates; after the push, `lake build` in Integration/RegistryConsumer elaborates the new `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.19: Places, completions and adelic lattices over an arithmetic base
Deliverable: height-one places and completions of lattices with their compatibilities, elementary and dyadic specializations, the integral and full ring adeles with adelic lattices, and the check module `LeanCategories/Lattices/Valued/Checks/Places.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Places.lean`: the comparisons R → R_𝔭 → R_v, L ⊗ R̂ ≅ Π_v L_v, 𝔸_ℤ ≅ ℝ × Π_p ℤ_p and the ℤ_p, ℚ_p specializations appear as elaborating examples.
Acceptance: just test-push

### Unit U84: T013
Paths: LeanCategories/Lattices/Valued/ArithmeticPlace.lean, LeanCategories/Lattices/Valued/ArithmeticBase.lean, LeanCategories/Lattices/Valued/Localization.lean, LeanCategories/Lattices/Valued/Residue.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T013 id = "T013"
    order = 84
    prerequisites = ["T012"]
    requirements = ["FR-012", "FR-013"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Place-indexed realization interface over an arithmetic base (N12). An arithmetic base is a Dedekind domain R with fraction field K (D3). Nonarchimedean places are `IsDedekindDomain.HeightOneSpectrum R`; the distinguished (archimedean) places are a separate index type supplied with the base (for a number field, the infinite places `NumberField.InfinitePlace K`); no new prime spectrum is defined. Prove in `ArithmeticPlace.lean` and `Localization.lean` the commuting diagram R → R_𝔭 → R_v and K → K_v for v = 𝔭, where R_𝔭 is `Localization.AtPrime 𝔭.asIdeal` and R_v is `HeightOneSpectrum.adicCompletionIntegers K v`, with `algebraMap_comp_localization` as the named equation, and the residue field comparison R/𝔭 ≅ R_v/𝔪_v in `Residue.lean`. Source: [@Wei82, Ch. I]. Decision: D3. Catalogue items whose formal content this task gives: `local-lattices.places`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ArithmeticPlace.lean`, `just test-file LeanCategories/Lattices/Valued/Localization.lean`, `just test-file LeanCategories/Lattices/Valued/Residue.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U85: T014
Paths: LeanCategories/Lattices/Valued/Completion.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T014 id = "T014"
    order = 85
    prerequisites = ["T013"]
    requirements = ["FR-012", "FR-013"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Completion of lattices and formed spaces at a height-one place (N12; first part). Present in `Completion.lean`: `completeIntegralAtHeightOne`, `completeFiniteIntegralAtHeightOne`, `extendIntegralToHeightOneField`, `extendFiniteIntegralToHeightOneField`, and the ℤ_p, ℚ_p versions `completeIntegralAtPrime`, `extendIntegralToPadicField`. Prove: (1) `completeIntegralAtPrime_eq`: the ℤ_p construction is the height-one construction at R = ℤ, v = (p), transported along the identification of `adicCompletionIntegers ℚ (p)` with ℤ_p (Mathlib `PadicInt.adicCompletionIntegersEquiv` and `Padic.adicCompletionEquiv` in `Mathlib/NumberTheory/Padics/HeightOneSpectrum.lean`); likewise `extendIntegralToPadicField_eq`; (2) `completeAtHeightOne_functor`: completion is a functor on isometries, with identity and composition laws, and preserves orthogonal sums (`completeAtHeightOne_orthogonalSum`). Source: [@Wei82, Ch. I]. Catalogue items whose formal content this task gives: `local-lattices.completion`, `034.base-change`, `rational-lattices.localize`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Completion.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U86: T511
Paths: LeanCategories/Lattices/Valued/Completion.lean, LeanCategories/Lattices/Valued/Discriminant.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T511 id = "T511"
    order = 86
    prerequisites = ["T014"]
    requirements = ["FR-012", "FR-013"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Completion commutes with duals, discriminant forms, actions and orthogonal groups (second part of T014). For a K-perfect lattice L over R and a height-one place v prove: (1) `metricDual_complete`: (L_v)^# = (L^#)_v inside V_v; (2) `discriminant_complete`: A_{L_v} ≅ (A_L)_v, the v-primary part of A_L, as finite quadratic modules when L is even; (3) equivariant completion: a G-action on L induces one on L_v and `invariants_complete` (L^G)_v = (L_v)^G for G finite; (4) `orthogonalGroup_complete_hom : O(L) →* O(L_v)` injective. Example: for A₂ at v = 3, A_{L_3} ≅ ℤ/3 and at v = 2 it is 0. Catalogue items whose formal content this task gives: `rational-lattices.dual-localization`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Completion.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U87: T015
Paths: LeanCategories/Lattices/Valued/Elementary.lean, LeanCategories/Lattices/Valued/Dyadic.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T015 id = "T015"
    order = 87
    prerequisites = ["T014"]
    requirements = ["FR-014"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Elementary and dyadic specializations (N13). Present: `IsIElementary`, `IsPElementary`, `isIElementary_iff_le_annihilator` (`Elementary.lean`); `IsDyadic`, `isDyadic_iff_two_eq_zero`, `isDyadic_iff_eq_two`, `IsTypeI`, `IsTypeII`, `completeIntegralAtTwo` (`Dyadic.lean`). Prove: `isPElementary_iff_isIElementary`: for R = ℤ and a prime p, the natural-prime predicate `IsPElementary p A` is `IsIElementary (Ideal.span {p}) A`; `completeIntegralAtTwo_eq`: the ℤ₂ completion is `completeIntegralAtHeightOne` at the dyadic place; and for each ℤ₂ consumer named by `grep -rln \"completeIntegralAtTwo\"`, replace a duplicated argument by the general statement where a one-line rewrite suffices. Example: U(2) is 2-elementary and Type II at v = 2. Source: [@Ger08, §§3.1, 8.1–8.2]. Catalogue items whose formal content this task gives: `034.elementary`, `finite-quadratic-modules.primary`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Elementary.lean`, `just test-file LeanCategories/Lattices/Valued/Dyadic.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U88: T020
Paths: LeanCategories/Lattices/Valued/Adele.lean, LeanCategories/Lattices/Valued/AdelicClass.lean, LeanCategories/Algebra/IntegralAdeleRing.lean, LeanCategories/Modules/TensorProduct/Pi.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T020 id = "T020"
    order = 88
    prerequisites = ["T511"]
    requirements = ["FR-015"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Integral finite adeles and adelic lattices (N14; first part). Definitions over an arithmetic base: R̂ = Π_{v<∞} R_v and L̂ = Π_v (L ⊗_R R_v). Present: `piRightOfFiniteProjective` (`Modules/TensorProduct/Pi.lean`) — the comparison L ⊗_R Π_v R_v ≅ Π_v (L ⊗_R R_v) for finite projective L; `finiteAdeleCarrierEquiv`, `finiteIntegralAdelePairing`, `finiteIntegralAdelePairing_eq_localPairing` (`Adele.lean`); `FiniteAdelicClassSpace` (`AdelicClass.lean`). Prove: (1) `integralAdeleLattice_equiv : L ⊗_R R̂ ≃ₗ L̂` as formed modules, using `piRightOfFiniteProjective` and the local pairings; (2) the integral finite adelic orthogonal group O(L̂) = Π_v O(L_v) and the stabilizer of L̂ inside O(V_{𝔸_f}); (3) `lattice_eq_inter`: L = V ∩ L̂ inside V ⊗ 𝔸_{K,f} and R = K ∩ R̂; (4) the comparison of R̂ ⊗ K with `FiniteAdeleRing R K` as rings (field adeles), and nothing else is routed through field adeles. Source: [@Wei82, Ch. I]. Decisions: D11, D24. Catalogue items whose formal content this task gives: `local-lattices.finite-adeles`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Adele.lean`, `just test-file LeanCategories/Lattices/Valued/AdelicClass.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U89: T021
Paths: LeanCategories/Lattices/Valued/Adele.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T021 id = "T021"
    order = 89
    prerequisites = ["T020"]
    requirements = ["FR-015"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Full ring adeles (N14). Define 𝔸_R := (Π distinguished places K_w) × R̂ for an arithmetic base whose distinguished places are given, and L_{𝔸_R} := L ⊗_R 𝔸_R with the componentwise description (Π_w V_w) × L̂, its form and the orthogonal action. Prove: (1) at R = ℤ, `adeleZ_equiv : 𝔸_ℤ ≃+* ℝ × Π_p ℤ_p`; (2) at R = 𝒪_K, the comparison with FOUNDATIONS Def. 29.1; (3) `ringAdele_tensor_eq_fieldAdele`: 𝔸_R ⊗_R K ≅ 𝔸_K (Mathlib `NumberField.AdeleRing`) for a number field. Source: [@Wei82, Ch. I]. Decision: D11. Catalogue items whose formal content this task gives: `local-lattices.ring-adeles`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Adele.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U90: T016
Paths: LeanCategories/Lattices/Valued/Checks/Places.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T016 id = "T016"
    order = 90
    prerequisites = ["T021", "T015"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Milestone gate for rows N12, N13 and N14 (and the closing check of the former T022). Write `Lattices/Valued/Checks/Places.lean` with one `example` per comparison of T013, T014, T511, T015, T020 and T021 and import it in `LeanCategories/All.lean`. No other work."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Places.lean` report no error, no `sorry`, no deprecated name and no lint warning; every N12–N14 comparison named in data-model.md is an `example`. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U91: T022
Paths: LeanCategories/Lattices/Valued/Checks/Places.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 0.5h
Agent: standard
- [ ] T022 id = "T022"
    order = 91
    prerequisites = ["T016"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Gate for row N14 after the full adeles: confirm that the `example`s of T020 and T021 in `Lattices/Valued/Checks/Places.lean` cover every N14 comparison of data-model.md; add any missing one."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Places.lean` passes. `just test-commit` passes."

## Milestone v4.20: Hilbert symbols, Hasse invariants and the Hasse–Minkowski theorem over ℚ
Deliverable: the intrinsic Hasse invariant, the explicit Hilbert symbol over ℚ_p with the product formula, the Hasse–Minkowski theorem for quadratic forms over ℚ in every rank, the existence of rational forms with prescribed local invariants, and the check module `LeanCategories/Lattices/Valued/Checks/HasseMinkowski.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/HasseMinkowski.lean`: the product formula at (2,3) and (−1,−1), the isotropy of x² + y² − 3z² … rejected at p = 3, and the existence example appear as elaborating examples.
Acceptance: just test-push

### Unit U92: T017
Paths: LeanCategories/Lattices/Valued/Hasse.lean, LeanCategories/Lattices/Valued/HasseInvariance.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T017 id = "T017"
    order = 92
    prerequisites = ["T022", "T558"]
    requirements = ["FR-016"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/LinearAlgebra/QuadraticForm/RegularFormClass/Hasse/Basic.lean`; the file `TauCeti/NumberTheory/LocalField/QuadraticForm/Hasse.lean`. Differences: invariant on isometry classes over a field and over a local field. Left to do here: the comparison with the project's `HasBilinearHilbertSymbol` interface. Hasse invariant on isometry classes (N16). Present: `hilbertSymbol`, `HasBilinearHilbertSymbol` with instances over ℝ, ℚ_p (p odd) and ℚ₂ (`Hasse.lean`); `hasseMinkowskiInvariant`, `hasseMinkowskiInvariant_iso`, `hasseMinkowskiInvariant_eq` (`HasseInvariance.lean`). Normalization D13: for a diagonalization ⟨a₁,…,a_n⟩, s(V) = Π_{i<j} (a_i, a_j) ∈ {±1}. Prove: (1) `hasseMinkowskiInvariant_orthogonalSum`: s(V ⊥ W) = s(V)s(W)(d V, d W); (2) `hasseMinkowskiInvariant_baseChange`: for a field extension F → E with both carrying bilinear Hilbert symbols compatible with the extension, s(V ⊗ E) is the image of the diagonal formula (state it for ℚ → ℚ_p and ℚ → ℝ); (3) the descent of the invariant to `IsometryClass` (T008). Example: s(⟨1,1⟩) at ℝ is (1,1) = 1; s(⟨−1,−1⟩) at ℝ is −1. Source: [@Jac85, §9.9]; [@Cas08a, Lemma 2.2]. Decision: D13. Catalogue items whose formal content this task gives: `quadratic-spaces.hilbert-symbol`, `quadratic-spaces.hasse-invariant`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/HasseInvariance.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U93: T512
Paths: LeanCategories/Lattices/Valued/PadicHilbert.lean, LeanCategories/Lattices/Valued/HilbertReciprocity.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T512 id = "T512"
    order = 93
    prerequisites = ["T017", "T558"]
    requirements = ["FR-016"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `hilbertSymbol_productFormula`, `finprod_hilbertSymbol_padic_mul_hilbertSymbol_real_eq_one` in `TauCeti/NumberTheory/QuadraticForm/Global/ProductFormula.lean`. Differences: any number field, and ℚ in the classical form; explicit symbols in `NumberTheory/LocalField`. Left to do here: the comparison with the project's `hilbertSymbol`. Explicit Hilbert symbols over ℚ_p and the product formula (input of the Hasse–Minkowski theorem). Write `Lattices/Valued/HilbertReciprocity.lean` (reuse `PadicHilbert.lean`). Formulas (Serre, A Course in Arithmetic, Ch. III Thm. 1): for a = p^α u, b = p^β w with u, w units, (a,b)_p = (−1)^{αβε(p)} (u/p)^β (w/p)^α for p odd, with ε(p) = (p−1)/2 and (·/p) the Legendre symbol; (a,b)_2 = (−1)^{ε(u)ε(w) + αω(w) + βω(u)} with ω(u) = (u²−1)/8; (a,b)_∞ = −1 iff a < 0 and b < 0. Prove `hilbertSymbol_padic_eq` for each case, then `hilbertSymbol_product_formula`: for a, b ∈ ℚ×, (a,b)_v = 1 for almost all v and Π_v (a,b)_v = 1, by reduction to a, b ∈ {−1, 2, primes} and quadratic reciprocity (Mathlib `legendreSym.quadratic_reciprocity`, `ZMod.χ₄`, `ZMod.χ₈`). Examples: (2,3)_2 = −1, (2,3)_3 = −1, (2,3)_v = 1 otherwise; (−1,−1)_2 = (−1,−1)_∞ = −1. These values were checked numerically for |a|, |b| ≤ 30. Catalogue items whose formal content this task gives: `quadratic-spaces.hilbert-symbol`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/HilbertReciprocity.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U94: T513
Paths: LeanCategories/Lattices/Valued/HasseMinkowski.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T513 id = "T513"
    order = 94
    prerequisites = ["T512", "T558"]
    requirements = ["FR-016"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `not_anisotropic_iff_isLocallyIsotropic` in `TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.lean`. Port from google-deepmind/formal-papers at `da9b15ab8c` (Apache-2.0): the file `PaperLib/NumberTheory/Diophantine/Shlapentokh/HasseMinkowski.lean`. Differences: every number field and every rank. Left to do here: the translation to the project's forms over ℚ. Hasse–Minkowski over ℚ, ranks 2 and 3. Statement: a nondegenerate quadratic form f over ℚ represents 0 nontrivially iff f ⊗ ℚ_v does for every place v. Write `Lattices/Valued/HasseMinkowski.lean`. Rank 2: f ≅ ⟨a, b⟩ is isotropic iff −ab is a square in ℚ, and a rational number that is a square in every ℚ_p and in ℝ is a square (compare p-adic valuations and the sign). Rank 3: reduce to z² − a x² − b y² with a, b square-free integers, |a| ≤ |b|, and prove by Legendre's descent on |a| + |b| (Serre, Ch. IV §3.2): local solvability at the primes dividing b makes a a square mod b, so a + b b′ = t² with |b′| < |b|, and the form for (a, b′) is equivalent. Name: `isotropic_iff_forall_place_isotropic_rank_two`, `_rank_three`. Example: x² + y² − 3z² is not isotropic over ℚ₃ (it is isotropic iff (−1,3)_3 = 1, and (−1,3)_3 = (−1/3) = −1), hence not over ℚ. Catalogue items whose formal content this task gives: `quadratic-spaces.hasse-minkowski`, `quadratic-spaces.isotropic`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/HasseMinkowski.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U95: T514
Paths: LeanCategories/Lattices/Valued/HasseMinkowski.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T514 id = "T514"
    order = 95
    prerequisites = ["T513", "T558"]
    requirements = ["FR-016"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `not_anisotropic_iff_isLocallyIsotropic` in `TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.lean`. Differences: every number field and every rank, so ranks 4 and ≥ 5 are included. Left to do here: the translation to the project's forms over ℚ. Hasse–Minkowski over ℚ, rank 4 and rank ≥ 5 (Serre, Ch. IV §3.2). Rank 4: write f = ⟨a₁,a₂⟩ ⊥ −⟨a₃,a₄⟩; choose by Dirichlet's theorem on primes in progressions (Mathlib `Nat.forall_exists_prime_gt_and_eq_mod`) and the approximation theorem a rational x represented by both binary parts at every place in the finite bad set and with only one further prime factor, then apply rank 3 to ⟨a₁,a₂,−x⟩ and ⟨a₃,a₄,−x⟩ using the product formula of T512 at the one remaining prime. Rank n ≥ 5: induction, splitting f = ⟨a₁,a₂⟩ ⊥ g with g of rank n − 2 and choosing x as above with g ⊥ ⟨−x⟩ locally isotropic everywhere; p-adic forms of rank ≥ 5 are always isotropic. Name: `isotropic_iff_forall_place_isotropic` for every rank, and the corollary `represents_iff_forall_place_represents` (f represents c iff f ⊥ ⟨−c⟩ is isotropic). Catalogue items whose formal content this task gives: `quadratic-spaces.hasse-minkowski`, `quadratic-spaces.represents`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/HasseMinkowski.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U96: T515
Paths: LeanCategories/Lattices/Valued/HasseMinkowski.lean, LeanCategories/Lattices/Valued/Checks/HasseMinkowski.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T515 id = "T515"
    order = 96
    prerequisites = ["T514", "T558"]
    requirements = ["FR-016"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `equivalent_iff_globalInvariants_eq`, `globalInvariantsEquiv` in `TauCeti/NumberTheory/QuadraticForm/Global/CompleteInvariant.lean`. Differences: every number field; existence and uniqueness. Left to do here: the translation to the project's invariants over ℚ. Classification of rational quadratic spaces and existence with prescribed invariants. Prove (Serre, Ch. IV §3.3): (1) `equivalent_iff_local_invariants`: two nondegenerate rational quadratic spaces are isometric iff they have the same rank, the same discriminant in ℚ×/ℚ×², the same Hasse invariant at every place and the same signature (Witt cancellation `ForMathlib/WittCancellation.lean` and T514); (2) `exists_of_local_invariants`: given n ≥ 1, d ∈ ℚ×/ℚ×², signs (r,s) with r + s = n, and ε_v ∈ {±1} with ε_v = 1 for almost all v and Π_v ε_v = 1, there is a space with these invariants iff the local conditions hold (n = 1: ε_v = 1; n = 2: ε_v = 1 whenever −d is a square in ℚ_v; ε_∞ and d compatible with (r,s)). Proof: Dirichlet's theorem gives the needed auxiliary prime, then induction on n. Write `Lattices/Valued/Checks/HasseMinkowski.lean` with `example`s of T017, T512, T513, T514 and this task, including ⟨1,1,1⟩ ≇ ⟨1,3,3⟩ over ℚ although both have rank 3, discriminant 1 mod squares and signature (3,0): s(⟨1,3,3⟩)_v = (3,3)_v = (3,−1)_v, which is −1 at v = 2 and v = 3 and 1 elsewhere, while s(⟨1,1,1⟩) = 1 everywhere. Catalogue items whose formal content this task gives: `quadratic-spaces.from-invariants`, `quadratic-spaces.local-classification`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/HasseMinkowski.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/HasseMinkowski.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.21: Spinor norms, the orthogonal subgroup tower and genera
Deliverable: the canonical spinor norm with its kernel and reflection formula, SO, Õ, O⁺ and their intersections with the Lorentzian cone theorem, the ring-adelic genus and its double-coset classification, spinor genera, and the check module `LeanCategories/Lattices/Valued/Checks/Genus.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Genus.lean`: the reflection in a vector of positive norm lies in the kernel of θ_q and swaps the cone components, and the genus of E₈ ⊥ E₈ contains D₁₆⁺, appear as elaborating examples.
Acceptance: just test-push

### Unit U97: T018
Paths: LeanCategories/Lattices/Valued/CanonicalSpinorNorm.lean, LeanCategories/Lattices/Valued/Spinor.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T018 id = "T018"
    order = 97
    prerequisites = ["T515", "T558"]
    requirements = ["FR-017"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `spinToSpinorNormKernel` in `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Basic.lean`; the file `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Isometry.lean`. Differences: defined through the Clifford algebra. Left to do here: the comparison with the project's `canonicalSpinorNorm`. Canonical spinor norm (N17; first part). Present: `canonicalSpinorNorm`, `eq_canonicalSpinorNorm`, `canonicalSpinorNorm_reflection` (`CanonicalSpinorNorm.lean`); `SpinorNorm`, `finiteFormReflection` (`Spinor.lean`); `reflectionsGenerate` (`ReflectionGeneration.lean`). Definition: θ : O(V) → K×/K×², the canonical map through the Clifford group, with θ(s_v) = q(v) mod squares. Prove: (1) `spinorNorm_eq_canonical`: `Spinor.SpinorNorm` is the unique homomorphism O(V) → K×/K×² with value q(v) on each reflection s_v (characterization theorem; uniqueness from `reflectionsGenerate`); (2) `canonicalSpinorNorm_prod_reflections`: θ(s_{v₁}⋯s_{v_k}) = Π q(v_i); (3) the exact sequence 1 → {±1} → Spin(V) → SO(V) →θ K×/K×² stated as `ker_canonicalSpinorNorm_restrict_SO`. Source: [@Cas08a, §10.3]. Decision: D14. Catalogue items whose formal content this task gives: `quadratic-spaces.spinor-norm`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/CanonicalSpinorNorm.lean`, `just test-file LeanCategories/Lattices/Valued/Spinor.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U98: T516
Paths: LeanCategories/Lattices/Valued/AdelicSpinorNorm.lean, LeanCategories/Lattices/Valued/CanonicalSpinorNorm.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T516 id = "T516"
    order = 98
    prerequisites = ["T018", "T558"]
    requirements = ["FR-017"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `spinorNorm_surjective_of_three_le_finrank` in `TauCeti/NumberTheory/LocalField/QuadraticForm/SpinorNorm/HigherRank.lean`; the directory `TauCeti/NumberTheory/QuadraticForm/OrthogonalGroup/AdelicSpinorNorm/`; the file `TauCeti/NumberTheory/QuadraticForm/OrthogonalGroup/Integral/SpinorNorm.lean`. Differences: local surjectivity in rank ≥ 3 and the adelic map. Left to do here: the local images θ(O(L_v)) that the task lists and that these files do not state. Local and adelic spinor norms (second part of T018). For a lattice L over an arithmetic base: θ(O(L_v)) ⊆ K_v×/K_v×² and θ(SO(L_v)); prove `spinorNormGroup_unimodular_odd`: for v nondyadic and L_v unimodular of rank ≥ 2, θ(SO(L_v)) ⊇ R_v× K_v×²/K_v×²; and the adelic spinor norm O(V_𝔸) → 𝔸×/𝔸×² as the product of local ones (`AdelicSpinorNorm.lean`). Example: for L = ⟨1⟩ ⊥ ⟨1⟩ at p = 3, s_{e₁} and s_{e₁+e₂} preserve L₃ (q(e₁+e₂) = 2 is a unit) and θ(s_{e₁}s_{e₁+e₂}) = 2, a nonsquare unit of ℤ₃. Catalogue items whose formal content this task gives: `local-lattices.spinor-norm-group`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/AdelicSpinorNorm.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U99: T054
Paths: LeanCategories/Lattices/Valued/OrthogonalGroup.lean, LeanCategories/Lattices/Valued/CanonicalSpinorNorm.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T054 id = "T054"
    order = 99
    prerequisites = ["T018", "T010", "T558"]
    requirements = ["FR-039"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `realSpinorNorm`, `realSpinorKernel` in `TauCeti/LinearAlgebra/IntegralLattice/Isometry/SpinorNorm.lean`; the file `TauCeti/LinearAlgebra/IntegralLattice/Isometry/Group.lean`. Differences: ℤ-lattices; proper isometries, real spinor kernel, discriminant kernel. Left to do here: the tower as subgroups of the project's `OrthogonalGroup`. The orthogonal subgroup tower (N32; FR-039; D31 corrected). Definitions for a nondegenerate ℤ-lattice L of signature (r,s): SO(L) = ker det; Õ(L) = ker(O(L) → O(A_L, q_L)) (`stableOrthogonalGroup`); O⁺(L) = ker of the real spinor norm θ_{−q,ℝ} : O(V_ℝ) → ℝ×/ℝ×² = {±1}, s_v ↦ sign(−q(v)); SO⁺ = SO ∩ O⁺, S̃O = SO ∩ Õ, S̃O⁺ = SO ∩ Õ ∩ O⁺. Correction to the former D31 wording: O⁺ is the kernel of the spinor norm of −q, not of q. With the reflection rule θ_q(s_v) = q(v), a reflection in a vector with q(v) > 0 lies in ker θ_q but, for Lorentzian signature (1,n), exchanges the two components of {x : q(x) > 0}. Prove each subgroup as `Subgroup` with its index facts: [O : SO] ≤ 2, [O : O⁺] ≤ 2, Õ normal of finite index. Example: on U ⊗ ℝ (signature (1,1)), s_{e+f} (q = 2 > 0) maps e ↦ −f and swaps the components, and θ_q(s_{e+f}) = 2 > 0. Catalogue items whose formal content this task gives: `034.orthogonal-group`, `034.o-plus`, `lorentzian-lattices.o-plus`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/OrthogonalGroup.lean`, `just test-file LeanCategories/Lattices/Valued/CanonicalSpinorNorm.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U100: T517
Paths: LeanCategories/Lattices/Valued/PositiveCone.lean, LeanCategories/Lattices/Valued/PositiveConeReflections.lean, LeanCategories/Lattices/Valued/Checks/Genus.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T517 id = "T517"
    order = 100
    prerequisites = ["T054", "T558"]
    requirements = ["FR-039"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `orthochronousSubgroup`, `orthochronousSubgroup_eq_stabilizer` in `TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Orthochronous.lean`; `realSpinorNorm_reflectionOrthogonal_eq_one_iff`, `realSpinorNorm_reflectionOrthogonal_eq_neg_one_iff` in `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Sign.lean`. Differences: signature with one negative direction, the opposite sign to the project; the stabilizer of the cone and the sign on reflections are proved, their equality is not. Left to do here: the two homomorphisms agree on reflections, hence on O(V_ℝ) by Cartan–Dieudonné. O⁺ of a Lorentzian lattice is the cone-preserving subgroup (second part of T054). Present: `positiveConeStabilizer`, `positiveConeStabilizer_index_le_two` (`PositiveCone.lean`), `reflectIn_mem_positiveConeStabilizer` for q(a) < 0 (`PositiveConeReflections.lean`). Prove `oPlus_eq_positiveConeStabilizer`: for L of signature (1,n), O⁺(L) = `positiveConeStabilizer L`. Proof: both are index ≤ 2 subgroups; by Cartan–Dieudonné every element of O(V_ℝ) is a product of reflections; s_v with q(v) < 0 preserves each component and has θ_{−q} = sign(−q(v)) = +1; s_v with q(v) > 0 swaps and has θ_{−q} = −1; both maps are homomorphisms to {±1} that agree on generators. Start `Lattices/Valued/Checks/Genus.lean` with the example of T054 and this theorem. Catalogue items whose formal content this task gives: `lorentzian-lattices.forget-cone`, `lorentzian-lattices.light-cone`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/PositiveCone.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Genus.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U101: T019
Paths: LeanCategories/Lattices/Valued/Checks/Genus.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 0.5h
Agent: standard
- [ ] T019 id = "T019"
    order = 101
    prerequisites = ["T517", "T516"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Gate for rows N16, N17 (except the spinor-genus laws of T025) and the subgroup tower of N32: confirm their comparisons are `example`s in `Lattices/Valued/Checks/HasseMinkowski.lean` or `Checks/Genus.lean`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Genus.lean` passes. `just test-commit` passes."

### Unit U102: T023
Paths: LeanCategories/Lattices/Valued/Adele.lean, LeanCategories/Lattices/Valued/LocalGlobal.lean, LeanCategories/Lattices/Valued/GenusInvariants.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T023 id = "T023"
    order = 102
    prerequisites = ["T019", "T558"]
    requirements = ["FR-018"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `SameGenus` in `TauCeti/NumberTheory/IntegralLattice/Genus.lean`; the file `TauCeti/NumberTheory/IntegralLattice/RationalForm.lean`. Differences: ℤ-lattices, genus by all completions. Left to do here: the comparison with `SameAdeleGenus`. Ring-adelic genus (N15). Present: `SameAdeleGenus`, `sameAdeleGenus_iff_isometric_at_every_place` (`Adele.lean`); `SameGenus`, `sameGenus_iff_sameAdeleGenus` (`LocalGlobal.lean`); `rank_eq_of_sameGenus`, `signature_eq_of_sameGenus`, `determinant_eq_of_sameGenus` (`GenusInvariants.lean`). Over an arithmetic base, prove the componentwise characterization: L, M are in the same genus iff L ⊗ 𝔸_R ≅ M ⊗ 𝔸_R iff L_v ≅ M_v for every place. For R = ℤ delete the definition `SameGenus`, keep `sameGenus_iff_sameAdeleGenus` renamed as the characterization theorem `sameAdeleGenus_iff_forall_isometric` of the ring-adelic owner, and move every consumer (`grep -rn \"SameGenus\" LeanCategories`) to `SameAdeleGenus`. Source: [@Nik80, §1.9, Cor. 1.9.4]. Decision: D12. Catalogue items whose formal content this task gives: `lattice-genera.same-genus`, `local-lattices.isometric`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Adele.lean`, `just test-file LeanCategories/Lattices/Valued/LocalGlobal.lean`, `just test-file LeanCategories/Lattices/Valued/GenusInvariants.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U103: T024
Paths: LeanCategories/Lattices/Valued/AdelicClass.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T024 id = "T024"
    order = 103
    prerequisites = ["T023", "T558"]
    requirements = ["FR-018"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `doubleCosetClass`, `doubleCosetClass_injective`, `mem_range_doubleCosetClass_iff` in `TauCeti/NumberTheory/IntegralLattice/Localization/DoubleCoset.lean`. Differences: ℤ-lattices; injectivity and image give the bijection with the classes of the genus. Left to do here: the translation to `FiniteAdelicClassSpace`. Classes in a genus as a double coset (N15). Prove `genusClassEquivDoubleCoset`: the isometry classes of lattices in the genus of L are in bijection with O(V)(K) \\ O(V)(𝔸_{K,f}) / K_L, where K_L = stabilizer of L̂ in O(V)(𝔸_{K,f}) (T020) and g ∈ O(V)(𝔸_{K,f}) acts by L ↦ V ∩ g L̂. Steps: (1) every M in the genus is V ∩ g L̂ for some g (local isometries L_v ≅ M_v extend to V_v and equal the identity for almost all v); (2) V ∩ gL̂ ≅ V ∩ g′L̂ iff g′ ∈ O(V)(K) g K_L. Use `FiniteAdelicClassSpace` and its stabilizer. Source: [@Wei82, Ch. II]; [@Cas08a, ch. 10]. Catalogue items whose formal content this task gives: `lattice-genera.adelic-description`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/AdelicClass.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U104: T518
Paths: LeanCategories/Lattices/Valued/AdelicClass.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T518 id = "T518"
    order = 104
    prerequisites = ["T024", "T558"]
    requirements = ["FR-018"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/NumberTheory/IntegralLattice/Localization/Stabilizer.lean`. Differences: the adelic stabilizer of a ℤ-lattice, so only free lattices. Left to do here: projective lattices that are not free. K_L for projective nonfree lattices (second part of T024; FOUNDATIONS Def. 29.5). For L finite projective, not free, over a Dedekind domain, prove `stabilizer_eq_pi_local`: K_L = Π_v O(L_v) inside O(V)(𝔸_{K,f}), where each L_v is free over the local ring R_v and so has a local integral basis; the definition of K_L does not need a global basis. Example: L = R ⊕ I ⊆ K² over R = ℤ[√−5] with I = (2, 1+√−5) (T505) and the restriction of the form ⟨1,1⟩ of K², which is R-valued; L is projective and not free, and the theorem gives K_L as the product of its local stabilizers. Catalogue items whose formal content this task gives: `lattice-genera.adelic-description`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/AdelicClass.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U105: T025
Paths: LeanCategories/Lattices/Valued/SpinorGenusAdelic.lean, LeanCategories/Lattices/Valued/BaseChangeIsometry.lean, LeanCategories/Lattices/Valued/Checks/Genus.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T025 id = "T025"
    order = 105
    prerequisites = ["T516", "T023", "T558"]
    requirements = ["FR-017", "FR-018"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `ProperSpinorGenusClassGroup`, `finite_properSpinorGenusClassGroup` in `TauCeti/NumberTheory/IntegralLattice/Localization/SpinorGenusClassGroup.lean`. Differences: the idèle quotient of O'Meara 102:7 for a ℤ-lattice of rank ≥ 2, its finiteness and exponent 2. Left to do here: the bijection of this quotient with the proper spinor genera in the genus, and the functor laws of `baseChangeIsometry`. Spinor genus (N17). Present: `sameSpinorGenus_refl`, `sameSpinorGenus_symm`, `sameSpinorGenus_trans` (`SpinorGenusAdelic.lean`) and `BaseChangeIsometry.lean`. Remaining: (1) `baseChangeIsometry_functor`: base change of isometries is a functor (identity and composition laws) used by the relation proofs; (2) the definition of the spinor genus of L as the O(V)(K) O'(V)(𝔸) -orbit of L̂, where O'(V) = ker θ (T018), FOUNDATIONS Def. 29b.3, and `spinorGenus_sub_genus`; (3) `numProperSpinorGenera_eq_index`: the proper spinor genera in the genus of L correspond bijectively to J_K / (P_D · J_K^L), where J_K is the idèle group, J_K^L the idèles (i_v) with i_v ∈ θ(SO(L_v)) at every finite v, and P_D the elements of K× positive at the real places where V is anisotropic (O'Meara §102:7). Add the `example`s to `Lattices/Valued/Checks/Genus.lean`. Decision: D14. Catalogue items whose formal content this task gives: `lattice-genera.spinor-genus`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/SpinorGenusAdelic.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Genus.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U106: T026
Paths: LeanCategories/Lattices/Valued/Checks/Genus.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T026 id = "T026"
    order = 106
    prerequisites = ["T025", "T518"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Gate for rows N15 and N17. Confirm every comparison is an `example` in `Lattices/Valued/Checks/Genus.lean`, and add the example that E₈ ⊥ E₈ and D₁₆⁺ (both even unimodular of rank 16, positive definite) are in the same genus but not isometric (their root systems E₈² and D₁₆ differ, 480 roots each)."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Genus.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.22: Jordan decompositions, dyadic invariants and Milgram's formula
Deliverable: Jordan decompositions over discrete valuation rings with their isometry invariants, dyadic Type I/II constituents and oddity, normal forms of finite quadratic modules with the primary discriminant form, Milgram's formula G(q_L) = √|A_L| e^{2πiσ/8}, and the check module `LeanCategories/Lattices/Valued/Checks/Local.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Local.lean`: Jordan decompositions of ⟨1⟩ ⊥ ⟨2⟩ and of A₂ at 3, and Milgram's formula for A₁, A₂, D₄ and U(2), appear as elaborating examples.
Acceptance: just test-push

### Unit U107: T027
Paths: LeanCategories/Lattices/Valued/Jordan.lean, LeanCategories/Lattices/Valued/JordanRecursion.lean, LeanCategories/Lattices/Valued/JordanSplitting.lean, LeanCategories/Lattices/Valued/JordanComponent.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T027 id = "T027"
    order = 107
    prerequisites = ["T026", "T558"]
    requirements = ["FR-019"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/LinearAlgebra/BilinearForm/JordanSplitting/Basic.lean`; the file `TauCeti/NumberTheory/IntegralLattice/JordanSplitting.lean`. Differences: discrete valuation rings, with the ℤ_p specialization. Left to do here: the project's formulation of scale and rank data. Jordan decompositions over a discrete valuation ring (N18; first part). Setting: R a DVR (in particular R_v), π a uniformizer, L a K-nondegenerate lattice. A lattice is π^k-modular if its scale is π^k R and its ideal dual is π^{−k} L. Present: `exists_jordanDecomposition`, `invariants_eq_of_jordanDecomposition` (`JordanRecursion.lean`, `JordanInvariants.lean`), `ScaleAndEvenness.lean`. Prove the parts not yet present: (1) existence and pairwise orthogonality of the decomposition L = ⊥_k L_k with L_k π^k-modular in every residual characteristic, stated for the general DVR (the existing proof may assume residue characteristic ≠ 2; then add the dyadic case, where a modular block may need a 2-dimensional constituent [[2^k a, 2^k],[2^k, 2^k c]]); (2) the scale and norm ideals of each constituent. Example: over ℤ₃, A₂ = ⟨2⟩ ⊥ ⟨6⟩ after the change of basis e₁, e₁ + 2e₂: L₀ = ⟨2⟩, L₁ = ⟨6⟩ = 3⟨2⟩. Source: [@Ger08, §§6.7, 8.1–8.2]. Decisions: D15, D24. Catalogue items whose formal content this task gives: `local-lattices.jordan`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/JordanRecursion.lean`, `just test-file LeanCategories/Lattices/Valued/JordanSplitting.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U108: T519
Paths: LeanCategories/Lattices/Valued/JordanInvariants.lean, LeanCategories/Lattices/Valued/Witt.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T519 id = "T519"
    order = 108
    prerequisites = ["T027", "T558"]
    requirements = ["FR-019"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/NumberTheory/IntegralLattice/Symbol/OddPrime.lean`; the file `TauCeti/NumberTheory/IntegralLattice/Symbol/Genus.lean`. Differences: odd p over ℤ_p. Left to do here: residue fields of a general discrete valuation ring. Invariants of Jordan decompositions and of the generic space (second part of T027). Prove: (1) for R_v with nondyadic residue field, the ranks rank L_k and the determinant square classes det L_k ∈ R_v×/R_v×² are isometry invariants and classify L up to isometry (`isometric_iff_jordanInvariants_nondyadic`); (2) the Witt decomposition of the generic space V = L ⊗ K into a hyperbolic part and an anisotropic kernel (`Witt.lean`: `WittDecomposition`), the determinant square class and the Hasse invariant (T017) of V computed from the Jordan constituents; (3) the primary discriminant form: for L even (or v nondyadic), (A_L)_v ≅ ⊥_{k ≥ 1} (L_k^#/L_k) with the induced forms. Separating example over ℤ₃: ⟨1⟩ ⊥ ⟨1⟩ and ⟨1⟩ ⊥ ⟨−1⟩ are both unimodular of rank 2 and not isometric, since their determinants 1 and −1 differ by the nonsquare unit −1 ≡ 2 mod 3. Catalogue items whose formal content this task gives: `local-lattices.unimodular-odd`, `quadratic-spaces.witt-decomposition`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/JordanInvariants.lean`, `just test-file LeanCategories/Lattices/Valued/Witt.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U109: T520
Paths: LeanCategories/Lattices/Valued/Dyadic.lean, LeanCategories/Lattices/Valued/DyadicSymbol.lean, LeanCategories/Lattices/Valued/PadicMixedSymbol.lean, LeanCategories/Lattices/Valued/DyadicSquares.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T520 id = "T520"
    order = 109
    prerequisites = ["T519", "T558"]
    requirements = ["FR-019"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/NumberTheory/IntegralLattice/Dyadic/Classification.lean`; the file `TauCeti/NumberTheory/IntegralLattice/Dyadic/Oddity.lean`; `sameGenus_iff_genusSymbol_oddPadic_eq_and_eqvGen_move` in `TauCeti/NumberTheory/IntegralLattice/Symbol/WellFormed.lean`. Differences: ℤ₂ only, which is the task's case. Left to do here: the translation to the project's invariants. Dyadic invariants (third part of T027). At a dyadic place with R_v = ℤ₂: the unit square classes ℤ₂×/ℤ₂×² = {1, 3, 5, 7}; a 2^k-modular constituent is Type II (even: all b(x,x) ∈ 2^{k+1}ℤ₂) or Type I (odd), `IsTypeI`, `IsTypeII`; Type II constituents are orthogonal sums of 2^k U and 2^k V with V = [[2,1],[1,2]]; Type I constituents diagonalize as ⟨2^k u₁, …, 2^k u_r⟩ with oddity t = Σ u_i mod 8. Prove the Conway–Sloane 2-adic symbol invariants (rank, det class, type, oddity of each constituent) are isometry invariants, with the oddity fusion and sign walking rules as stated in [@CS88, ch. 15 §7]; existing `DyadicSymbol.lean`, `PadicMixedSymbol.lean` hold partial versions — extend them, keeping the ℤ₂ declarations as specializations of the general dyadic place. Examples: ⟨1⟩ ⊥ ⟨1⟩ ⊥ ⟨1⟩ has 2-adic symbol 1_3^{+3} (oddity 3); U and V are not isometric over ℤ₂ (det −1 against 3). Catalogue items whose formal content this task gives: `local-lattices.dyadic-normal-form`, `lattice-genera.symbols`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/DyadicSymbol.lean`, `just test-file LeanCategories/Lattices/Valued/PadicMixedSymbol.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U110: T521
Paths: LeanCategories/Lattices/Valued/DiscriminantQuotient.lean, LeanCategories/Lattices/Valued/Discriminant.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T521 id = "T521"
    order = 110
    prerequisites = ["T520", "T558"]
    requirements = ["FR-019"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `NikulinGenerator`, `nonempty_nikulinDecomposition_iff` in `TauCeti/LinearAlgebra/FiniteBilinearModule/NikulinDecomposition.lean`. Differences: existence of the decomposition into Nikulin's generators. Left to do here: the relations between generators, if the statement asks for them. Normal forms of finite quadratic modules (fourth part of T027). A finite quadratic module is a finite abelian group A with a nondegenerate quadratic form q : A → ℚ/2ℤ. Prove: (1) A = ⊕_p A_p orthogonally; (2) for p odd, A_p is an orthogonal sum of cyclic modules q_θ^{(p)}(p^k) on ℤ/p^k with q(x) = θx²/p^k mod 2ℤ, θ an even integer prime to p (θ must be even for q to be well defined modulo 2ℤ); (3) for p = 2, A_2 is an orthogonal sum of q_θ^{(2)}(2^k) (q(1) = θ/2^k, θ odd), u_+^{(2)}(2^k) and v_+^{(2)}(2^k) (on (ℤ/2^k)² with Gram 2^{−k}[[0,1],[1,0]] and 2^{−k}[[2,1],[1,2]]); (4) `discriminantForm_eq_sum_jordan`: for an even lattice, (A_L)_p is determined by the Jordan constituents of L_p (T519). Example: A_{A₁} = q_1^{(2)}(2); A_{U(2)} = u_+^{(2)}(2); A_{A₂} ≅ q^{(3)}(3) with q(x) = 2x²/3 mod 2ℤ. Source: [@Nik80, §1.8]. Catalogue items whose formal content this task gives: `finite-quadratic-modules.normal-form`, `finite-quadratic-modules.primary`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/DiscriminantQuotient.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U111: T028
Paths: LeanCategories/Algebra/QuadraticGaussSum.lean, LeanCategories/Lattices/Valued/Discriminant.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T028 id = "T028"
    order = 111
    prerequisites = ["T521", "T558"]
    requirements = ["FR-019"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg` in `TauCeti/LinearAlgebra/IntegralLattice/Milgram.lean`. Differences: even nondegenerate ℤ-lattices, all primes at once. Left to do here: the translation to the project's `MilgramStatement`. Milgram's formula, odd primary parts (D25; first part). Statement (the existing `MilgramStatement` of `Algebra/QuadraticGaussSum.lean`): for an even ℤ-lattice L with K-perfect form and signature (r,s), G(q_L) := Σ_{x ∈ A_L} e^{πi q_L(x)} = √|A_L| · e^{2πi(r−s)/8}, using the character on the value group of `discriminantSymBilWQuadraticMap`. This task: (1) `gaussSum_orthogonalSum`: G(q ⊕ q′) = G(q) G(q′); (2) for p odd and the cyclic module q_θ^{(p)}(p^k) of T521, G = p^{k/2} for k even and G = (θ'/p) ε_p p^{k/2} for k odd, where θ' = θ/2 and ε_p = 1 for p ≡ 1 mod 4, ε_p = i for p ≡ 3 mod 4 (the classical quadratic Gauss sum; use Mathlib's `gaussSum_sq` and `ZMod` character lemmas); (3) the odd local signature formula: the product over the odd p-components of L equals e^{2πi σ_odd/8} for the integer σ_odd determined by the p-excesses of [@CS88, ch. 15 §7.7]. Checked numerically for A₁, A₂, A₃, D₄, E₇, ⟨2⟩ ⊥ ⟨−2⟩, U(2), A₂(−1), [[4,1],[1,−2]], ⟨6⟩, ⟨2,4,−10⟩. Catalogue items whose formal content this task gives: `finite-quadratic-modules.gauss-sum`."
    acceptance = "`just test-file LeanCategories/Algebra/QuadraticGaussSum.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U112: T522
Paths: LeanCategories/Algebra/QuadraticGaussSum.lean, LeanCategories/Lattices/Valued/Checks/Local.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T522 id = "T522"
    order = 112
    prerequisites = ["T028", "T558"]
    requirements = ["FR-019"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg` in `TauCeti/LinearAlgebra/IntegralLattice/Milgram.lean`; `vanDerBlij` in `TauCeti/LinearAlgebra/IntegralLattice/Characteristic/VanDerBlij.lean`. Differences: the assembled formula, with no split by primes. Left to do here: the translation to the project's `MilgramStatement`. Milgram's formula, 2-primary part and assembly (second part of T028). (1) Gauss sums of the 2-adic generators: G(q_θ^{(2)}(2^k)) = 2^{k/2} e^{2πi θ/8} · (2/θ)^k (Kronecker symbol), G(u_+^{(2)}(2^k)) = 2^k, G(v_+^{(2)}(2^k)) = (−1)^k 2^k; (2) the oddity formula: Π_p G((A_L)_p) = √|A_L| · e^{2πi(oddity − Σ_{p odd} p-excess)/8} and the oddity formula of [@CS88, ch. 15 (30)] σ ≡ oddity − Σ_p p-excess (mod 8) relating it to the signature, proved from the Jordan decompositions of T519 and T520 and the product formula of T512; (3) conclude `milgram : MilgramStatement` and close the COMPLAINTS.md entry \"Missing theorem: Milgram's formula (argument half)\" and the `TODO(LC-12)` of `QuadraticGaussSum.lean`. Then write `Lattices/Valued/Checks/Local.lean` with `example`s for T027, T519, T520, T521, T028 and this task, including G = 1 + i for A₁ (A = ℤ/2, q(1) = 1/2: 1 + e^{πi/2}) which equals √2 e^{2πi/8}. Catalogue items whose formal content this task gives: `finite-quadratic-modules.milgram`."
    acceptance = "`just test-file LeanCategories/Algebra/QuadraticGaussSum.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Local.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U113: T029
Paths: LeanCategories/Lattices/Valued/Checks/Local.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 0.5h
Agent: standard
- [ ] T029 id = "T029"
    order = 113
    prerequisites = ["T522"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Gate for row N18: confirm every comparison of N18 in data-model.md is an `example` in `Lattices/Valued/Checks/Local.lean`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Local.lean` passes. `just test-commit` passes."

## Milestone v4.23: Signatures, reflections, named lattices and real realizations
Deliverable: signatures at real places with definite, indefinite and Lorentzian subcategories, the sign twist on orthogonal groups, the coordinate-free Lorentzian cone, reflections and root systems, the hyperbolic plane, E₈, Λ_K3 and II_{s,t} with s ≡ t mod 8, the comparison with Mathlib's `ZLattice`, and the check module `LeanCategories/Lattices/Valued/Checks/Real.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Real.lean`: sig(Λ_K3) = (3,19), O(L) = O(L(−1)), the two components of the negative cone of a form of signature (1,n), and the covolume of A₂ (√3) appear as elaborating examples.
Acceptance: just test-push

### Unit U114: T030
Paths: LeanCategories/Lattices/Valued/Signature.lean, LeanCategories/Lattices/Valued/DefiniteIndefinite.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T030 id = "T030"
    order = 114
    prerequisites = ["T029"]
    requirements = ["FR-020"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Signatures at real places and the definite/indefinite subcategories (N19; D16). For an arithmetic base with real places w (number field: `NumberField.InfinitePlace.IsReal`), sig_w(L) = (r_w, s_w) is the Sylvester signature of L ⊗ K_w, r_w positive and s_w negative. Present for ℤ: `signature`, `signature_orthogonalSum`, `signature_orthogonalPower`, `signature_eq_matrixSignature` (`Signature.lean`); `isDefiniteLattice`, `DefiniteLatticeCat`, `isIndefiniteLattice`, `IndefiniteLatticeCat`, `isRootLattice` (`DefiniteIndefinite.lean`). Add: the general `signatureAt w`; `IsPositiveDefinite` (s_w = 0 and r_w = rank), `IsNegativeDefinite`, `IsTotallyDefinite` (definite at every real place), `IsLorentzian` (sign convention: signature (1, n), one positive direction), each with its full subcategory `ObjectProperty.FullSubcategory`; and `signature_eq_signatureAt`: `Signature.lean`'s `signature` is the specialization at R = ℤ. Example: U has signature (1,1), E₈ in the negative-definite convention of research D4 has (0,8). Source: [@MH73, §I.1]. Catalogue items whose formal content this task gives: `034.signature`, `quadratic-spaces.signature`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Signature.lean`, `just test-file LeanCategories/Lattices/Valued/DefiniteIndefinite.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U115: T031
Paths: LeanCategories/Lattices/Valued/Constructions.lean, LeanCategories/Lattices/Valued/Mass.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2h
Agent: standard
- [ ] T031 id = "T031"
    order = 115
    prerequisites = ["T030"]
    requirements = ["FR-033"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Sign twist and the orthogonal group (D25). Express `OrthogonalGroup (scaleLattice a L)` so that `orthogonalGroup_scaleLattice : O(L(a)) = O(L)` holds as an equality of subgroups of GL(L) for every unit a (both are {g : b(gx,gy) = b(x,y)} after cancelling a), and derive `orthogonalGroup_finite_of_isNegativeDefinite` in `Mass.lean` from `orthogonalGroup_finite` by this equality at a = −1, deleting its direct proof. Closes the COMPLAINTS.md entry \"The sign twist does not transport the orthogonal group definitionally\"."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Constructions.lean`, `just test-file LeanCategories/Lattices/Valued/Mass.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U116: T032
Paths: LeanCategories/Topology/LorentzCone.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T032 id = "T032"
    order = 116
    prerequisites = ["T030", "T558"]
    requirements = ["FR-033"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `setOf_isTimelike_eq_union`, `connectedComponentIn_setOf_isTimelike`, `disjoint_timeCone_neg`, `convex_timeCone` in `TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.lean`. Differences: a coordinate-free form on a finite-dimensional real space, one negative direction. Left to do here: the change of sign, the count of components from the three statements, and the two removals in the repository. Coordinate-free Lorentzian cone (D25). Present: `negativeCone_two_components` in coordinates (`Topology/LorentzCone.lean`). Prove `negativeCone_two_components_of_signature`: for a finite-dimensional real vector space V and a quadratic form q of signature (n,1) (negative index one), {x : q(x) < 0} has exactly two connected components, exchanged by x ↦ −x. Proof: Sylvester's normal form (Mathlib `QuadraticForm.equivalent_weightedSumSquares_units_of_nondegenerate'`) gives a linear isometry to the coordinate model; a linear homeomorphism carries components to components. Remove the `TODO(LC-12)` at line 248 and the COMPLAINTS.md entry \"Missing theorem: the Lorentzian negative cone, coordinate-free\"."
    acceptance = "`just test-file LeanCategories/Topology/LorentzCone.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U117: T033
Paths: LeanCategories/Lattices/Valued/Reflection.lean, LeanCategories/Lattices/Valued/RootSystem.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T033 id = "T033"
    order = 117
    prerequisites = ["T030", "T558"]
    requirements = ["FR-021"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/LinearAlgebra/IntegralLattice/Isometry/Reflection.lean`. Differences: reflections of ℤ-lattices. Left to do here: the root conditions over the project's base. Reflections and roots without definiteness (N20; first part). For a lattice L over ℤ, v ∈ L is reflective if q(v) ≠ 0 and 2b(x,v)/q(v) ∈ ℤ for all x ∈ L; s_v(x) = x − (2b(x,v)/q(v)) v ∈ O(L). Roots are reflective vectors with q(v) = ±2 in the sign convention fixed by D4 (in the negative-definite convention of the library, roots have q(v) = −2). Prove in `Reflection.lean`: `reflection_mem_orthogonalGroup`, `reflection_sq`, the reflection subgroup W(L) generated by roots and `weylGroup_normal` in O(L); and in `RootSystem.lean` the comparison with Mathlib's `RootPairing` for the definite locus: a definite lattice's roots with the reflections form a finite `RootPairing` (Mathlib `RootPairing`, and `RootPairing.IsRootSystem` when the roots span). Example: in U ⊥ ⟨−2⟩ the vector g (q = −2) is a root and e − f (q = −2) is a root. Source: [@Hum90, §§1.1–1.3]. Decisions: D4, D17. Catalogue items whose formal content this task gives: `034.reflection`, `034.roots`, `lorentzian-lattices.weyl-group`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Reflection.lean`, `just test-file LeanCategories/Lattices/Valued/RootSystem.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U118: T523
Paths: LeanCategories/Lattices/Valued/RootBase.lean, LeanCategories/Lattices/Valued/RootBaseExists.lean, LeanCategories/Lattices/Valued/WeylChambers.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T523 id = "T523"
    order = 118
    prerequisites = ["T033", "T558"]
    requirements = ["FR-021"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `weylGroupEquivOpenWeylChambers` in `TauCeti/LinearAlgebra/RootSystem/Weyl/Chamber.lean`; `HasCartanType.existsUnique_of_valid` in `TauCeti/LinearAlgebra/RootSystem/Classification.lean`. Differences: root systems in the sense of Mathlib; the Weyl group is in bijection with the open chambers and the Dynkin type is unique. Left to do here: the root system of a definite lattice as an instance, and finiteness of its roots. Definite root-lattice locus (second part of T033). Present: `IsRootBase`, `exists_isRootBase` (`RootBase.lean`, `RootBaseExists.lean`), `WeylChambers.lean`. Prove on the definite locus: (1) the root set is finite (`roots_finite_of_definite`); (2) the Weyl group acts simply transitively on Weyl chambers and on root bases (`weylGroup_simplyTransitive_chambers`); (3) the ADE type of the root system as the Dynkin diagram of a root base (`rootType`), using the classification theorem of finite simply-laced root systems (FOUNDATIONS Thm. 68.7). Example: the roots of the positive-definite A₂ (catalogue convention) form 6 vectors, its Weyl group has order 6, the root base {e₁, e₂} of [[2,−1],[−1,2]]. Source: [@Hum90, §§1.9, 1.12]. Catalogue items whose formal content this task gives: `definite-lattices.root-type`, `lorentzian-lattices.chamber`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/RootBase.lean`, `just test-file LeanCategories/Lattices/Valued/WeylChambers.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U119: T034
Paths: LeanCategories/Lattices/Valued/Standard.lean, LeanCategories/Lattices/Valued/U2Lattice.lean, LeanCategories/Lattices/Valued/Constructions.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T034 id = "T034"
    order = 119
    prerequisites = ["T033", "T558"]
    requirements = ["FR-022"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `k3Lattice`, `signature_k3Lattice` in `TauCeti/LinearAlgebra/IntegralLattice/K3Lattice/Basic.lean`. Differences: U, E₈ and the K3 lattice of signature (3,19). Left to do here: the other named lattices and the equality of the constructions. Named lattices by generic operations (N21; D4). The hyperbolic plane U from its form (`hyperbolicPlane`), U^{⊥n} by finite orthogonal powers, E₈^{⊥n} and Λ_K3 = U^{⊥3} ⊥ E₈^{⊥2} (E₈ negative definite, D4) by the orthogonal-sum operations; no matrix-first hierarchy: each is an orthogonal sum of named summands, and a Gram matrix is only a derived presentation (T501). Prove rank, signature, parity and discriminant from the generic theorems (`signature_orthogonalSum`, evenness of sums, `discriminant` of sums): Λ_K3 has rank 22, signature (3,19), is even and unimodular. Compare the catalogue's positive-definite root lattices by L ↦ L(−1) (T050): the catalogue's E₈ is the library's `e8Lattice` twisted by −1. Source: [@Nik80, §1°]; [@Tel22, §2.1]; [@LZ16, §1.3]. Catalogue items whose formal content this task gives: `034.hyperbolic-plane`, `034.root-lattice`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Standard.lean`, `just test-file LeanCategories/Lattices/Valued/Constructions.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U120: T524
Paths: LeanCategories/Lattices/Valued/Standard.lean, LeanCategories/Lattices/Valued/EvenUnimodular.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T524 id = "T524"
    order = 120
    prerequisites = ["T034", "T522", "T558"]
    requirements = ["FR-022"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `eight_dvd_sigPos_sub_sigNeg_of_isUnimodular` in `TauCeti/LinearAlgebra/IntegralLattice/Milgram.lean`; `nonempty_isometry_of_isUnimodular_of_not_isEven_of_isIndefinite` in `TauCeti/NumberTheory/IntegralLattice/Unimodular/Indefinite.lean`; `sameGenus_iff_of_isUnimodular` in `TauCeti/NumberTheory/IntegralLattice/Unimodular/Genus.lean`. Differences: the congruence s ≡ t mod 8, the odd indefinite classification, the genus of a unimodular lattice; even indefinite uniqueness only in signature (1,9). Left to do here: uniqueness of II_{s,t} in general signature. II_{s,t} and s ≡ t mod 8 (second part of T034; D26). Write `Lattices/Valued/EvenUnimodular.lean`: (1) `signature_mod_eight`: an even unimodular ℤ-lattice of signature (s,t) has s ≡ t mod 8 — from Milgram's formula (T522) with A_L = 0: G = 1 = e^{2πi(s−t)/8}; (2) the definition II_{s,t} := U^{⊥ s} ⊥ E₈^{⊥ (t−s)/8} for t ≥ s and U^{⊥ t} ⊥ E₈(−1)^{⊥ (s−t)/8} for s > t (E₈ negative definite, so E₈(−1) is positive definite), defined when s ≡ t mod 8; (3) `II_signature` and `II_even_unimodular`. Uniqueness of II_{s,t} for st > 0 is T537. Example: II_{1,9} = U ⊥ E₈ and II_{3,19} = Λ_K3. Odd unimodular I_{s,t} = ⟨1⟩^{⊥ s} ⊥ ⟨−1⟩^{⊥ t} as the counterpart. Source: Serre, *A Course in Arithmetic*, ch. V. Catalogue items whose formal content this task gives: `034.even-unimodular`, `034.odd-unimodular`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/EvenUnimodular.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U121: T035
Paths: LeanCategories/Lattices/Valued/Topological.lean, LeanCategories/Lattices/Valued/RealTorus.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T035 id = "T035"
    order = 121
    prerequisites = ["T030", "T558"]
    requirements = ["FR-023"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `covolume_range_sq_eq_determinant`, `covolume_range_eq_sqrt_discriminant` in `TauCeti/LinearAlgebra/IntegralLattice/PosDef/Covolume.lean`; `ZLattice.covolume_sq_eq_det_gram` in `TauCeti/Algebra/Module/ZLattice/Covolume.lean`. Differences: positive definite ℤ-lattices realized in a Euclidean space. Left to do here: the translation to the project's lattices and the two examples. Real realization and covolume (N22). Present: `realLatticeImage`, `realLatticeImageIsZLattice`, `realFundamentalDomain`, `realLatticeCovolume`, `realLatticeCovolume_eq_measureReal_fundamentalDomain` (`Topological.lean`), `realQuotient` (`RealTorus.lean`). Hypotheses: L a free ℤ-lattice of finite rank n with a positive definite form, embedded in L_ℝ with the Euclidean structure of the form. Prove `realLatticeCovolume_eq : covolume(L) = √(det G)` relating the determinant ideal to Mathlib's `ZLattice.covolume` (`Mathlib/Algebra/Module/ZLattice/Covolume.lean`, `covolume_eq_det`): the Gram matrix of an orthonormal-basis representation B of a basis satisfies G = BᵀB, so |det B| = √det G. Example: A₂ has covolume √3, E₈ has covolume 1. Source: [@MH73, §I.2]; [@LZ16, §1.3]. Catalogue items whose formal content this task gives: `rational-lattices.real-space-lattice`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Topological.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U122: T525
Paths: LeanCategories/Lattices/Valued/Checks/Real.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T525 id = "T525"
    order = 122
    prerequisites = ["T035", "T524", "T523", "T032", "T031"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Check module for rows N19–N22. Write `Lattices/Valued/Checks/Real.lean` with one `example` per comparison and example of T030, T031, T032, T033, T523, T034, T524 and T035, and import it in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Real.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.24: Hodge structures, complex tori and period domains
Deliverable: finite filtered objects in abelian categories, pure and mixed Hodge structures with tensor, dual, Hom and Tate twists, polarizations and Hodge isometries, complex tori from Hodge data, Type IV period domains, the public lattice surface outcomes of D23, and the check module `LeanCategories/Hodge/Checks.lean`.
Inspect: open `LeanCategories/Hodge/Checks.lean`: the Tate structure ℤ(1), the weight-one structure of an elliptic curve with its polarization, and the period domain of U ⊥ U ⊥ ⟨−2⟩ appear as elaborating examples.
Acceptance: just test-push

### Unit U123: T036
Paths: LeanCategories/Homological/FiniteFiltration.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T036 id = "T036"
    order = 123
    prerequisites = ["T525", "T558"]
    requirements = ["FR-024"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `HodgeStructureOn` in `TauCeti/Geometry/Hodge/Structure.lean`; the directory `TauCeti/Geometry/Hodge/Mixed/`. Differences: filtrations on vector spaces, not in an abelian category. Left to do here: finite filtrations in an abelian category. Finite filtrations in an abelian category (N23; first part). For an abelian category C define `FilFinUp C` (objects: X with an increasing filtration … ⊆ F_k X ⊆ F_{k+1} X ⊆ … by subobjects, F_k = 0 for k ≪ 0 and F_k = X for k ≫ 0; morphisms: f with f(F_k X) ⊆ F_k Y), `FilFinDown C` (decreasing), and `BiFilFin C` (one of each). Constructions: induced filtration on a subobject and on a quotient, strict morphisms (f(F_k X) = F_k Y ∩ im f), associated graded `gr_k X = F_k X / F_{k−1} X` as a functor. Prove: `FilFinUp C` is additive, has kernels and cokernels, and a morphism is strict iff its image and coimage filtrations agree. Reuse `ForMathlib/FiltrationGraded.lean` where it applies. Source: Deligne, *Théorie de Hodge II*, §1.1. Catalogue items whose formal content this task gives: `hodge-structures.filtered-object`."
    acceptance = "`just test-file LeanCategories/Homological/FiniteFiltration.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U124: T526
Paths: LeanCategories/Hodge/Pure.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T526 id = "T526"
    order = 124
    prerequisites = ["T036", "T558"]
    requirements = ["FR-024"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `HodgeStructure` in `TauCeti/Geometry/Hodge/Structure.lean`; the file `TauCeti/Geometry/Hodge/Decomposition.lean`; the file `TauCeti/Geometry/Hodge/Category.lean`. Differences: Hodge structures over ℚ and on ℤ-lattices; the polarizable ℚ-structures form an abelian semisimple category. Left to do here: the comparison with the project's Hodge data. Pure Hodge structures (second part of T036). For A ∈ {ℤ, ℚ, ℝ}, a pure A-Hodge structure of weight n is a finite A-module H (a free finite ℤ-module for A = ℤ) with a decomposition H_ℂ = ⊕_{p+q=n} H^{p,q} such that H^{q,p} is the complex conjugate of H^{p,q} (conjugation from the real form H_ℝ). Define `HS A n` with morphisms A-linear maps whose complexification preserves the decomposition. Prove the filtration–decomposition equivalence: the Hodge filtration F^p = ⊕_{p' ≥ p} H^{p',n−p'} satisfies F^p ⊕ conj(F^{n−p+1}) = H_ℂ, and conversely such a filtration determines H^{p,q} = F^p ∩ conj(F^q) (`hodgeFiltrationEquiv`). Scalar extension ℤ → ℚ → ℝ → ℂ as functors. Example: ℤ(1) := 2πiℤ ⊆ ℂ of type (−1,−1) and weight −2. Source: Deligne, §2.1; Huybrechts, *Lectures on K3 Surfaces*, Ch. 3 §1. Catalogue items whose formal content this task gives: `hodge-structures.pure`, `hodge-structures.to-modules`."
    acceptance = "`just test-file LeanCategories/Hodge/Pure.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U125: T527
Paths: LeanCategories/Hodge/Mixed.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T527 id = "T527"
    order = 125
    prerequisites = ["T526", "T558"]
    requirements = ["FR-024"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/Geometry/Hodge/Mixed/Category.lean`; the file `TauCeti/Geometry/Hodge/Mixed/Strictness.lean`; the file `TauCeti/Geometry/Hodge/Mixed/Abelian.lean`. Differences: mixed ℚ-Hodge structures, strictness, abelian category. Left to do here: the comparison with the project's objects. Mixed Hodge structures (third part of T036). A mixed ℚ-Hodge structure is a finite ℚ-vector space H with an increasing weight filtration W (`FilFinUp`) and a decreasing Hodge filtration F on H_ℂ such that F induces on each gr^W_n a pure structure of weight n (graded purity). Define `MHS ℚ` with morphisms preserving both filtrations, and prove that morphisms are strict for W and for F (Deligne, Théorie de Hodge II, Thm. 2.3.5), hence `MHS ℚ` is abelian. Example: the extension of ℚ(0) by ℚ(1) given by a complex number (Kummer structure) is mixed and not pure. Catalogue items whose formal content this task gives: `hodge-structures.mixed`."
    acceptance = "`just test-file LeanCategories/Hodge/Mixed.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U126: T528
Paths: LeanCategories/Hodge/Tensor.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T528 id = "T528"
    order = 126
    prerequisites = ["T527", "T558"]
    requirements = ["FR-024"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/Algebra/AlgebraicGroup/DeligneTorus/Hodge/TensorProduct.lean`; the file `TauCeti/Algebra/AlgebraicGroup/DeligneTorus/Hodge/Dual.lean`; the directory `TauCeti/Geometry/Hodge/InternalHom/`; the directory `TauCeti/Geometry/Hodge/Tate/`. Differences: same conventions as T526. Left to do here: the comparison with the project's objects. Tensor operations on Hodge structures (fourth part of T036). Define tensor product (H ⊗ H′)^{p,q} = ⊕ H^{a,b} ⊗ H′^{p−a,q−b}, dual (H^∨)^{p,q} = (H^{−p,−q})^∨, internal Hom = H^∨ ⊗ H′, Tate objects ℤ(k) of type (−k,−k) and twists H(k) = H ⊗ ℤ(k), for pure and mixed structures. Prove weights add under ⊗, the unit and associativity isos are morphisms of Hodge structures (`tensor_comparison`), and Hom(H,H′) has weight n′ − n. Catalogue items whose formal content this task gives: `hodge-structures.tensor`, `hodge-structures.tensor-comparison`."
    acceptance = "`just test-file LeanCategories/Hodge/Tensor.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U127: T529
Paths: LeanCategories/Hodge/Polarization.lean, LeanCategories/Lattices/Valued/WeightTwoHodgeData.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T529 id = "T529"
    order = 127
    prerequisites = ["T528", "T558"]
    requirements = ["FR-024"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `IsPolarization` in `TauCeti/Geometry/Hodge/Polarization.lean`. Differences: same conventions as T526. Left to do here: Hodge isometries in the project's category. Polarizations and Hodge isometries (fifth part of T036). A polarization of a pure weight-n structure H is a morphism of Hodge structures Q : H ⊗ H → ℤ(−n), (−1)^n-symmetric, with i^{p−q} Q(x, x̄) > 0 for nonzero x ∈ H^{p,q}. For a lattice L with a weight-two Hodge structure, a Hodge isometry is an isometry of L whose complexification preserves the decomposition; define the subgroup `hodgeIsometryGroup ≤ O(L)`. Prove that it is a subgroup and that the weight-two data of `WeightTwoHodgeData.lean` define pure structures of weight 2. Closes the COMPLAINTS.md entry \"Hodge structures need filtered-module categories and their comparison maps\". Catalogue items whose formal content this task gives: `hodge-structures.polarization`, `hodge-structures.hodge-isometry`."
    acceptance = "`just test-file LeanCategories/Hodge/Polarization.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U128: T037
Paths: LeanCategories/Lattices/Valued/ComplexStructure.lean, LeanCategories/Lattices/Valued/ComplexTorus.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T037 id = "T037"
    order = 128
    prerequisites = ["T529", "T558"]
    requirements = ["FR-024"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `isRiemannForm_iff` in `TauCeti/Geometry/Hodge/WeightOne/ComplexTorus.lean`; `IsRiemannForm` in `TauCeti/Geometry/Hodge/WeightOne/RiemannForm/Basic.lean`. Port from google-deepmind/formal-papers at `da9b15ab8c` (Apache-2.0): `ComplexTorus` in `PaperLib/AlgebraicGeometry/AbelianVariety/ComplexTorus/Basic.lean`. Differences: complex tori V/L with L a ℤ-lattice. Left to do here: the construction from the project's Hodge data. Complex tori from Hodge data (N23; D22). Construct V_ℂ/L only from complex or Hodge data: for a weight −1 Hodge structure on a lattice L of rank 2g, V := H_ℂ/F⁰ (≅ H^{−1,0}) and the torus V/L with L ↪ V via L ⊆ H_ℂ → V; keep L ⊗ ℚ/L, the torsion module, a distinct object from V/L (`ComplexTorus.lean`). Prove that L ↪ V is a lattice (discrete, cocompact; L_ℝ → V is an ℝ-isomorphism because H^{−1,0} ∩ conj = 0). Use `IsRiemannForm` (`ComplexStructure.lean`) for the polarization of the torus. Example: L = ℤ + ℤτ with Im τ > 0 gives the elliptic curve ℂ/(ℤ + ℤτ). Source: [@LZ16, §§1.3, 2.1]. Catalogue items whose formal content this task gives: `abelian-varieties.complex-torus`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ComplexTorus.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U129: T530
Paths: LeanCategories/Lattices/Valued/PeriodDomainData.lean, LeanCategories/Lattices/Valued/K3PeriodDomainData.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T530 id = "T530"
    order = 129
    prerequisites = ["T037", "T032", "T558"]
    requirements = ["FR-024"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `periodDomain`, `periodHyperplane` in `TauCeti/LinearAlgebra/BilinearForm/PeriodDomain.lean`; the file `TauCeti/LinearAlgebra/IntegralLattice/PeriodDomain.lean`. Differences: the period domain as a set of lines, its hyperplanes and the isometry action. Left to do here: openness, the complex structure and the two components. Type IV period domains (second part of T037). For a lattice L of signature (2,n): Ω_L := {[ω] ∈ ℙ(L_ℂ) : b(ω,ω) = 0, b(ω, ω̄) > 0} (positive-isotropic-line convention, D22), an open subset of the quadric with two connected components exchanged by conjugation; O(L) acts. Prove: Ω_L is open in the quadric, `periodDomain_two_components` (via the identification with oriented positive 2-planes in L_ℝ: ω = x + iy ↦ span(x,y) with b(x,x) = b(y,y) > 0, b(x,y) = 0), and the O(L)-action. Example: L = U ⊥ U ⊥ ⟨−2⟩ (signature (2,3)), x = e₁ + f₁, y = e₂ + f₂, ω = x + iy: b(ω,ω) = b(x,x) − b(y,y) + 2i b(x,y) = 2 − 2 + 0 = 0 and b(ω,ω̄) = b(x,x) + b(y,y) = 4 > 0, so [ω] ∈ Ω_L. Source: [@LZ16, §3.1.2]; [@PK16, Def. 1.3]. Catalogue items whose formal content this task gives: `period-domains.domain`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/PeriodDomainData.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U130: T038
Paths: LeanCategories/All.lean, LeanCategories/Lattices/Valued/Genus.lean, LeanCategories/Lattices/Valued/Completion.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T038 id = "T038"
    order = 130
    prerequisites = ["T530", "T025", "T510", "T517"]
    requirements = ["FR-030"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Public lattice surface (FR-030; D23). For each root-imported file named by D23 — genus, completion, dyadic, Hasse, spinor, spinor genus, involution — apply its outcome: (a) a comparison theorem with its canonical owner (proved by T001–T037 and the tasks of this document before this one), (b) a restricted name (`protected` or moved into a namespace that states its restriction), or (c) removal from `LeanCategories/All.lean`. The outcomes: genus → (a) with `sameAdeleGenus_iff_forall_isometric` (T023); completion → (a) with `completeIntegralAtPrime_eq` (T014); dyadic → (a) with `completeIntegralAtTwo_eq` (T015); Hasse → (a) with `hasseMinkowskiInvariant_eq` (T017); spinor → (a) with `spinorNorm_eq_canonical` (T018); spinor genus → (a) with T025; involution → (a) with `involutionEquivC2` (T510). Keep the general owners: formed-module categories, scalar and value change, localization and residue, metric discriminant forms, orthogonal groups, discriminant actions, stable kernels, square classes, height-one primary decomposition. Record each outcome as a line in the module docstring of `LeanCategories/Lattices/Valued.lean`. Decision: D23."
    acceptance = "`just test-file LeanCategories/Lattices/Valued.lean` report no error, no `sorry`, no deprecated name and no lint warning; `grep` finds each D23 file either removed from `LeanCategories/All.lean` or with its comparison theorem. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U131: T039
Paths: LeanCategories/Hodge/Checks.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T039 id = "T039"
    order = 131
    prerequisites = ["T038"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Gate for rows N19–N23. Write `LeanCategories/Hodge/Checks.lean` with `example`s for T036, T526–T530 and T037, import it in `LeanCategories/All.lean`, and confirm that N19–N22 are covered by `Lattices/Valued/Checks/Real.lean`."
    acceptance = "`just test-file LeanCategories/Hodge/Checks.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.25: Definite genera: class sets, masses, theta series and ADE lattices
Deliverable: finite class sets, class numbers and masses of definite genera with their adelic description, the comparison of the formal theta series with Mathlib's analytic theta functions, the ADE lattices from root realizations with realization independence and uniqueness, and the check module `LeanCategories/Lattices/Valued/Checks/Definite.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Definite.lean`: |O(A₂)| = 12, |O(ℤ²)| = 8, |O(D₄)| = 1152, θ_ℤ = `jacobiTheta`, and the uniqueness of the E₈ realization appear as elaborating examples.
Acceptance: just test-push

### Unit U132: T040
Paths: LeanCategories/Lattices/Valued/Mass.lean, LeanCategories/Lattices/Valued/ClassFiniteness.lean, LeanCategories/Lattices/Valued/ReducedBasis.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T040 id = "T040"
    order = 132
    prerequisites = ["T039", "T558"]
    requirements = ["FR-025"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `IsPosDef.finite_genusClasses` in `TauCeti/NumberTheory/IntegralLattice/ClassNumber.lean`; the file `TauCeti/NumberTheory/IntegralLattice/Mass.lean`. Differences: positive definite ℤ-lattices. Left to do here: the comparison with the project's `genusMass`. Finite class sets, class numbers and masses (N24; D20). Present in `Mass.lean`: `genusClassSet`, `GenusClass`, `classNumber`, `genusClassSet_finite`, `genusMass` (Σ_{[M]} 1/|O(M)|), `genusMass_pos`, `orthogonalGroupCard`; `ClassFiniteness.lean` (Hermite bound `exists_ne_zero_pairing_le`), `ReducedBasis.lean`. Remaining: (1) restate `genusClassSet` over the ring-adelic genus `SameAdeleGenus` of T023 (the old `SameGenus` is deleted there), keeping the finiteness proof; (2) computed examples as `example`s by finite enumeration of vectors of bounded norm: |O(A₂)| = 12, |O(ℤ²)| = 8, |O(ℤ³)| = 48, |O(D₄)| = 1152, |O([[2,1],[1,4]])| = 4. Source: [@Nik80, §1.9]; [@CS88, §1]. Catalogue items whose formal content this task gives: `lattice-genera.finite-classes`, `lattice-genera.mass`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Mass.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U133: T058
Paths: LeanCategories/Lattices/Valued/Mass.lean, LeanCategories/Lattices/Valued/AdelicClass.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T058 id = "T058"
    order = 133
    prerequisites = ["T040", "T518", "T558"]
    requirements = ["FR-025"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `doubleCosetClass` in `TauCeti/NumberTheory/IntegralLattice/Localization/DoubleCoset.lean`; the file `TauCeti/NumberTheory/IntegralLattice/Mass.lean`. Differences: the class set as a double coset and the mass. Left to do here: the mass as a sum over double cosets and the explicit families. Class set and adelic double coset; explicit-family mass (N24; D20). Prove `genusClassSet_equiv_doubleCoset`: the class set of T040 is in bijection with O(V)(ℚ) \\ O(V)(𝔸_f) / K_L of T024, and `genusMass_eq_sum_doubleCoset`: genusMass = Σ over the double cosets g of 1/|O(V)(ℚ) ∩ g K_L g⁻¹|. Express the explicit-family `mass` of `Mass.lean` (a sum over a supplied finite family of representatives) as `mass_eq_genusMass` under the hypothesis that the family is a set of representatives of the genus (`lattice-genera.representatives`). Source: [@Nik80, §1.9]; [@CS88, §1]. Catalogue items whose formal content this task gives: `lattice-genera.representatives`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Mass.lean`, `just test-file LeanCategories/Lattices/Valued/AdelicClass.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U134: T041
Paths: LeanCategories/Lattices/Valued/Theta.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T041 id = "T041"
    order = 134
    prerequisites = ["T035", "T558"]
    requirements = ["FR-026"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `thetaSeries` in `TauCeti/NumberTheory/ModularForms/ThetaSeries/Basic.lean`; `hasSum_thetaSeries_qParam` in `TauCeti/NumberTheory/ModularForms/ThetaSeries/QExpansion.lean`. Differences: positive definite ℤ-lattices. Left to do here: the comparison with the project's formal theta series. Formal theta series and Mathlib's analytic interfaces (N25; D19). Present in `Theta.lean`: `representationNumber` r_L(k) = #{x ∈ L : b(x,x) = k}, `thetaSeries` = Σ_k r_L(k) X^k as a formal power series in X = e^{πiτ} (for even L only even k occur, so it is a series in q = X² = e^{2πiτ}), `realGramMatrix`, `realCoord`. Prove: (1) `thetaSeries_eval_eq`: for L positive definite and Im τ > 0, the series Σ_k r_L(k) e^{πikτ} converges absolutely and equals Σ_{x ∈ L} e^{πi b(x,x) τ}; (2) `thetaSeries_Z_eq_jacobiTheta`: for L = ⟨1⟩ the value is Mathlib's `jacobiTheta τ` (= Σ_n e^{πin²τ}); (3) the comparison with `ZLattice` (T035) and with Mathlib's Gaussian Poisson summation interface (`Complex.tsum_exp_neg_mul_int_sq` or `jacobiTheta₂_functional_equation`) for rank one. Source: [@Ros21, §7.1.10]. Catalogue items whose formal content this task gives: `definite-lattices.theta-series`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Theta.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U135: T042
Paths: LeanCategories/Lattices/Valued/Checks/Definite.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 1h
Agent: standard
- [ ] T042 id = "T042"
    order = 135
    prerequisites = ["T041", "T058"]
    requirements = ["FR-031"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Gate for rows N24 and the formal part of N25. Write `Lattices/Valued/Checks/Definite.lean` with `example`s for T040, T058 and T041 and import it in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Checks/Definite.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U136: T043
Paths: LeanCategories/Lattices/Valued/ADERealization.lean, LeanCategories/Lattices/Valued/RootLattice.lean, LeanCategories/Lattices/Valued/DRootLattice.lean, LeanCategories/Lattices/Valued/SimplyLaced.lean, LeanCategories/Lattices/Valued/RootBaseExists.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T043 id = "T043"
    order = 136
    prerequisites = ["T042", "T523", "T034", "T558"]
    requirements = ["FR-029"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the directory `TauCeti/LinearAlgebra/IntegralLattice/RootLattice/TypeA/`; the directory `TauCeti/LinearAlgebra/IntegralLattice/RootLattice/TypeD/`; the directory `TauCeti/LinearAlgebra/IntegralLattice/RootLattice/TypeE/`. Differences: ℤ-lattices in ℚ-spaces. Left to do here: the realization in the project's lattice category. ADE lattices from root realizations (D18). For each finite ADE type — A_n (n ≥ 1), D_n (n ≥ 4), E₆, E₇, E₈ — the named lattice is the ℤ-span of a cited root realization, not a Cartan or Gram matrix: A_n = {x ∈ ℤ^{n+1} : Σ x_i = 0}, D_n = {x ∈ ℤⁿ : Σ x_i even}, E₈ = D₈ ∪ (D₈ + (½,…,½)), E₇ = (root of E₈)^⊥ and E₆ = (A₂ ⊂ E₈)^⊥ inside E₈ (Bourbaki's realizations; with the negative-definite convention of D4 the library twists by −1). Diagram enumeration gives an ordered simple-root basis and the derived Gram comparison (FOUNDATIONS Thm. 72.2): `isoARootFiniteLatticeOfPathBasis` exists for A_n (`ADERealization.lean`); add the D, E cases (`isoDRoot…`, `isoERoot…`). Check: det A_n = n + 1, det D_n = 4, det E₆ = 3, det E₇ = 2, det E₈ = 1. Source: [@Hum90, ch. 1]; [@Bou08, chs. IV–VI]. Catalogue items whose formal content this task gives: `definite-lattices.ade-classification`, `034.root-lattice`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ADERealization.lean`, `just test-file LeanCategories/Lattices/Valued/RootLattice.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U137: T059
Paths: LeanCategories/Lattices/Valued/ADERealization.lean, LeanCategories/Lattices/Valued/SimplyLaced.lean, LeanCategories/Lattices/Valued/Checks/Definite.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T059 id = "T059"
    order = 137
    prerequisites = ["T043", "T558"]
    requirements = ["FR-029"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `eq_rootLattice`, `rootLatticeIsometryOfEq` in `TauCeti/LinearAlgebra/IntegralLattice/RootLattice/Dynkin.lean`. Use from Mathlib: `equivOfCartanMatrixEq` in `Mathlib/LinearAlgebra/RootSystem/CartanMatrix.lean`. Differences: a lattice whose Gram matrix in a ℤ-basis is the Cartan matrix is the root lattice. Left to do here: the root base of a lattice generated by its roots, which supplies that ℤ-basis. Realization independence and uniqueness of ADE lattices (D18). Prove `adeLattice_unique`: a positive definite lattice generated by its roots (norm 2 vectors) whose root system has type X ∈ {A_n, D_n, E₆, E₇, E₈} is isometric to the lattice of T043 of type X; hence two realizations of the same type are isometric. Proof: the root system of such a lattice is a finite simply-laced root system; by the classification theorem (FOUNDATIONS Thm. 68.7, via T523) it has a root base with the Dynkin diagram X, and the Gram matrix of that base is the Cartan matrix of X, which fixes the lattice up to isometry. Add the `example`s to `Lattices/Valued/Checks/Definite.lean`. Source: [@Hum90, ch. 1]; [@Bou08, chs. IV–VI]. Catalogue items whose formal content this task gives: `definite-lattices.ade-classification`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ADERealization.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Definite.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.26: Indefinite lattices: isotropy, strong approximation, Eichler's criterion and infinite orthogonal groups
Deliverable: isotropic vectors, hyperbolic planes and Witt indices on indefinite lattices, strong approximation for spin groups with the class = spinor genus theorem, Eichler transvections and Eichler's criterion, infinitude of O(L) for indefinite lattices of rank ≥ 3 and for binary lattices with −det not a square, and the check module `LeanCategories/Lattices/Valued/Checks/Indefinite.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Indefinite.lean`: the Pell automorph of x² − 2y², the infinite-order Siegel transformation of U ⊥ ⟨2⟩, and the Eichler orbit statement for U ⊥ U ⊥ ⟨−2⟩ appear as elaborating examples.
Acceptance: just test-push

### Unit U138: T044
Paths: LeanCategories/Lattices/Valued/IsotropicReduction.lean, LeanCategories/Lattices/Valued/PositiveCone.lean, LeanCategories/Lattices/Valued/Witt.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T044 id = "T044"
    order = 138
    prerequisites = ["T059", "T558"]
    requirements = ["FR-028"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `not_anisotropic_iff_isLocallyIsotropic` in `TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.lean`; the directory `TauCeti/LinearAlgebra/IntegralLattice/Orthogonal/Isotropic/`. Differences: Meyer's theorem follows from the first in rank ≥ 5; isotropic vectors and their orthogonal quotient. Left to do here: the definitions on `IndefiniteLatticeCat`. Isotropy on indefinite lattices (N27). Definitions on `IndefiniteLatticeCat`: isotropic vectors and totally isotropic sublattices, hyperbolic planes (a sublattice isometric to U), and the Witt index of V = L ⊗ ℚ (dimension of a maximal totally isotropic subspace). Prove: (1) Meyer's theorem: an indefinite rational quadratic space of dimension ≥ 5 is isotropic (from T514: every ℚ_p-form of rank ≥ 5 is isotropic, and the real form is indefinite); (2) `isotropic_lattice_iff_isotropic_space`: L has a nonzero isotropic vector iff V does (clear denominators); (3) `exists_primitive_isotropic` and the isotropic reduction e^⊥/ℤe of `IsotropicReduction.lean` as the formed quotient of T007; (4) the symmetric domain of a signature (2,n) lattice is T530's period domain and of a (1,n) lattice is the positive cone of `PositiveCone.lean` modulo ℝ_{>0}. Example: ⟨1,1,1,1,−1⟩ (rank 5, indefinite) has the isotropic vector (1,0,0,0,1). Source: [@Nik80, §§4°–6°]; [@LZ16, §§1.3, 3.1]. Catalogue items whose formal content this task gives: `034.isotropic-reduction`, `quadratic-spaces.isotropic`, `lorentzian-lattices.isotropic-exists`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/IsotropicReduction.lean`, `just test-file LeanCategories/Lattices/Valued/Witt.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U139: T045
Paths: LeanCategories/Lattices/Valued/StrongApproximation.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T045 id = "T045"
    order = 139
    prerequisites = ["T044", "T025"]
    requirements = ["FR-028"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Port from openai/math at `25d68c071b` (Apache-2.0): the file `lean/OAI/NumberTheory/Quaternion/Arithmetic/SplitAdeles.lean`; the file `lean/OAI/NumberTheory/Quaternion/Arithmetic/SpecialLinearAdeles.lean`. Differences: strong approximation for SL₂ over number fields, which covers isotropic rank 3 and split rank 4. Left to do here: isotropic rank ≥ 5 and nonsplit rank 4, by Kneser's induction from these cases. Strong approximation, isotropic case (N27; D21; first part). Statement (Kneser): for a nondegenerate rational quadratic space V of dimension n ≥ 3 that is indefinite at ∞, Spin(V)(ℚ) · Spin(V)(ℝ) is dense in Spin(V)(𝔸); equivalently Spin(V)(ℚ) is dense in Spin(V)(𝔸_f). Group: the spin group as the even Clifford group of norm one (Mathlib `CliffordAlgebra`, `CliffordAlgebra.evenOdd`), topology: the restricted-product topology on 𝔸_f-points. This task proves the isotropic case: if V contains a hyperbolic plane, Spin(V)(𝔸_f) is generated by the images of the unipotent subgroups E_{e,a} (Siegel transformations x ↦ x + b(x,e)a − b(x,a)e − ½q(a)b(x,e)e for e isotropic, a ⊥ e) and of their opposites, and each unipotent subgroup is isomorphic to a vector group (e^⊥/ℚe), for which ℚ^m is dense in 𝔸_f^m (`DenseIntegralCompletion.lean`). Write `Lattices/Valued/StrongApproximation.lean` with `strongApproximation_of_isotropic`. Catalogue items whose formal content this task gives: `lattice-genera.strong-approximation`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/StrongApproximation.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U140: T531
Paths: LeanCategories/Lattices/Valued/StrongApproximation.lean, LeanCategories/ForMathlib/QuaternionAlgebraPresentation.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T531 id = "T531"
    order = 140
    prerequisites = ["T045"]
    requirements = ["FR-028"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Port from openai/math at `25d68c071b` (Apache-2.0): `strongApproximation_quaternion` in `lean/OAI/NumberTheory/Quaternion/Arithmetic/StrongApproximation.lean`. Differences: norm-one groups of quaternion algebras over number fields. Left to do here: the identifications Spin(3) = B¹ and Spin(4) = B¹ over the discriminant algebra. Strong approximation, anisotropic ranks 3 and 4 (second part of T045). For n ≥ 5 an indefinite V is isotropic (T044), so the anisotropic cases are n = 3, 4. Rank 3: Spin(V) ≅ SL₁(D) for the quaternion algebra D = C⁰(V) (even Clifford algebra; Mathlib `QuaternionAlgebra`), D split at ∞ because V is indefinite; prove strong approximation for SL₁(D) with D ⊗ ℝ ≅ M₂(ℝ) by Eichler's argument: the reduced norm map and the density of D× in (D ⊗ 𝔸_f)× together with the generation of SL₁(D_p) by commutators. Rank 4: Spin(V) ≅ R_{E/ℚ}(SL₁(D)) for the discriminant algebra E and a quaternion algebra D over E; reduce to the rank 3 case over E. Name `strongApproximation_of_indefinite` for every n ≥ 3. Source: Kneser, *Strong approximation*, Proc. Symp. Pure Math. 9 (1966); Eichler, *Quadratische Formen und orthogonale Gruppen*, §21. Catalogue items whose formal content this task gives: `lattice-genera.strong-approximation`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/StrongApproximation.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U141: T532
Paths: LeanCategories/Lattices/Valued/StrongApproximation.lean, LeanCategories/Lattices/Valued/SpinorGenusAdelic.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T532 id = "T532"
    order = 141
    prerequisites = ["T531", "T558"]
    requirements = ["FR-028"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `spinorGenus`, `class_subset_spinorGenus`, `spinorGenus_subset_genus` in `QuadFormsKB/Literature/AWS/DoubleCosets.lean`. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `finite_properSpinorGenusClassGroup` in `TauCeti/NumberTheory/IntegralLattice/Localization/SpinorGenusClassGroup.lean`. Differences: definitions and inclusions only; no strong approximation. Left to do here: Kneser's theorem that a class is a spinor genus, from strong approximation. Genus, spinor genus and class (third part of T045). Prove `spinorGenus_eq_class_of_indefinite`: for an indefinite ℤ-lattice of rank ≥ 3, the spinor genus of L equals its isometry class. Proof: by T024 the classes in the genus are O(V)(ℚ) \\ O(V)(𝔸_f) / K_L; the classes in the spinor genus of L are the image of O(V)(ℚ) O'(V)(𝔸_f) K_L, and O'(V)(𝔸_f) is the image of Spin(V)(𝔸_f), whose ℚ-points are dense (T531) and K_L is open. Corollary: the genus of L contains as many classes as proper spinor genera (T025); if θ(SO(L_p)) ⊇ ℤ_p× for every p, the genus has one class (Kneser). Catalogue items whose formal content this task gives: `lattice-genera.spinor-genus`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/StrongApproximation.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U142: T533
Paths: LeanCategories/Lattices/Valued/Eichler.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T533 id = "T533"
    order = 142
    prerequisites = ["T044", "T558"]
    requirements = ["FR-028"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `eichlerTransvection`, `exists_eichlerTransvection_eq_iff` in `TauCeti/LinearAlgebra/IntegralLattice/Isometry/Transvection.lean`. Differences: definition and composition laws of the transvections; the last lemma is not the orbit criterion. Left to do here: Eichler's criterion for orbits of primitive vectors. Eichler transvections and Eichler's criterion (N27). For an even lattice L = U ⊥ U ⊥ M with e, f the basis of the first U: for an isotropic e ∈ L and a ∈ e^⊥ the Eichler transvection t(e,a)(x) = x − b(a,x)e + b(e,x)a − ½b(a,a)b(e,x)e is in O(L) when e and a lie in L (L even), t(e,a)t(e,a′) = t(e,a+a′), and t acts trivially on A_L (Õ(L)). Criterion: if L contains U ⊥ U, the Õ(L)-orbit of a primitive v ∈ L is determined by q(v) and the class v/div(v) ∈ A_L, where div(v) is the positive generator of b(v,L). Proof by reduction of v to the form e + αf + μ with μ ∈ second U ⊥ M, as in Gritsenko–Hulek–Sankaran, *Abelianisation of orthogonal groups*, Prop. 3.3. Example: in U ⊥ U ⊥ ⟨−2⟩ the primitive vectors e₁ + f₁ and e₂ + f₂ (norm 2, divisibility 1) are in one Õ(L)-orbit. Catalogue items whose formal content this task gives: `034.eichler-transvection`, `034.eichler-criterion`, `034.divisibility`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Eichler.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U143: T046
Paths: LeanCategories/Lattices/Valued/SplitBinaryLattice.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T046 id = "T046"
    order = 143
    prerequisites = ["T044", "T558"]
    requirements = ["FR-028"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `infinite_isometry_of_isIndefinite` in `TauCeti/NumberTheory/IntegralLattice/IndefiniteIsometry.lean`. Differences: rank ≥ 3; in rank 2 only the finite group of U is there. Left to do here: the infinite binary case. Infinite O(L) for indefinite binary lattices (N27; D21). Present: the finite case in `SplitBinaryLattice.lean`. For a binary ℤ-lattice with Gram [[a, b/2],[b/2, c]] (form ax² + bxy + cy²) and D = b² − 4ac > 0 not a square, the matrices [[(t − bu)/2, −cu],[au, (t + bu)/2]] with t² − Du² = 4 are automorphs of determinant 1; from a nontrivial solution (x,y) of x² − Dy² = 1 (Mathlib `Pell.exists_of_not_isSquare`) take t = 2x, u = 2y. The automorph has infinite order since its eigenvalue x + y√D > 1. Prove `orthogonalGroup_infinite_of_binary` and the converse `orthogonalGroup_finite_of_binary_isSquare`: if −det G = D/4 is a square, the two isotropic lines are permuted and O(L) is finite. Example: x² − 2y² has automorph [[3,4],[2,3]] from 3² − 2·2² = 1. Source: O'Sullivan, arXiv:2408.14405v3, §8.1. Catalogue items whose formal content this task gives: `lattice-genera.infinite-orthogonal`, `binary-quadratic-forms.automorphs`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/SplitBinaryLattice.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U144: T534
Paths: LeanCategories/Lattices/Valued/SplitBinaryLattice.lean, LeanCategories/Lattices/Valued/Checks/Indefinite.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T534 id = "T534"
    order = 144
    prerequisites = ["T046", "T533", "T532", "T558"]
    requirements = ["FR-028", "FR-033"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `infinite_isometry_of_isIndefinite` in `TauCeti/NumberTheory/IntegralLattice/IndefiniteIsometry.lean`. Differences: indefinite ℤ-lattices of rank ≥ 3. Left to do here: the translation to the project's `OrthogonalGroup`. Infinite O(L) in rank ≥ 3 (second part of T046; FR-033). Prove `orthogonalGroup_infinite_of_indefinite`: an indefinite nondegenerate ℤ-lattice of rank n ≥ 3 has infinite O(L). Proof in two cases. (a) V isotropic: take a primitive isotropic e ∈ L and a ∈ e^⊥ ∩ L not in ℚe (exists since n ≥ 3); the Siegel transformation E_{e,ka} for k a common denominator preserves L and E_{e,ka}^m = E_{e,mka}, so it has infinite order. (b) V anisotropic (then n ∈ {3, 4} by T044): choose x, y ∈ L with q(x) > 0 > q(y); N = saturation of ℤx + ℤy is binary with det < 0, and anisotropic because V is, so −det N is not a square and O(N) is infinite (T046); the subgroup of O(N) acting trivially on A_N has finite index and extends by the identity on N^⊥ (for z = a + c ∈ L with a ∈ N#, c ∈ (N^⊥)#, σ(z) − z = σ(a) − a ∈ N; T509). Together with T046: O(L) is finite for an indefinite lattice exactly when n = 2 and −det is a square. This replaces the former instruction to look for a library source. Write `Lattices/Valued/Checks/Indefinite.lean` with `example`s of T044, T045, T531, T532, T533, T046 and this task. Catalogue items whose formal content this task gives: `lattice-genera.infinite-orthogonal`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/SplitBinaryLattice.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Indefinite.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.27: Nikulin's existence, uniqueness and surjectivity theorems
Deliverable: signature and discriminant form as genus invariants, existence of even lattices with given invariants, Nikulin's uniqueness criteria with the 2-adic alternatives, surjectivity of O(L) → O(q_L), uniqueness of II_{s,t}, and the check module `LeanCategories/Lattices/Valued/Checks/Nikulin.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Nikulin.lean`: U ⊥ U ⊥ E₈ unique in its genus, II_{3,19} unique, and the existence of the even lattice ⟨2⟩ ⊥ E₈ of signature (1,8) with discriminant form q_1^{(2)}(2) appear as elaborating examples.
Acceptance: just test-push

### Unit U145: T055
Paths: LeanCategories/Lattices/Valued/GenusInvariants.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T055 id = "T055"
    order = 145
    prerequisites = ["T534", "T052", "T558"]
    requirements = ["FR-038"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `nonempty_isometry_discriminantQuadraticModule` in `TauCeti/NumberTheory/IntegralLattice/Localization/Discriminant/Form.lean`; `sameGenus_iff_nonempty_isometry_and_localIntegralForm_two_equivalent` in `TauCeti/NumberTheory/IntegralLattice/Localization/Discriminant/Classification.lean`. Differences: same genus gives isometric discriminant forms; the converse there needs the form at 2 as well. Left to do here: the converse for even lattices from signature and discriminant form alone (Nikulin 1.9.4). Genus invariants (N32; FR-038; D29). Prove Nikulin's Cor. 1.9.4: two even ℤ-lattices are in the same genus iff they have the same signature and isomorphic discriminant forms (q_L ≅ q_M); with the signature and the discriminant form as monoid homomorphisms from (genera of even lattices, ⊥) to ℤ² and to the monoid of isomorphism classes of finite quadratic modules. Proof: local isometry at p ⇔ same rank, and isometric (A_L)_p, using the Jordan decompositions of T519–T521 and Nikulin's Thm. 1.9.3 (a p-adic lattice is determined by its rank and discriminant form). Source: [@Nik80, §1.9]. Catalogue items whose formal content this task gives: `lattice-genera.discriminant-form`, `lattice-genera.nikulin-genus`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/GenusInvariants.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U146: T535
Paths: LeanCategories/Lattices/Valued/GenusInvariants.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T535 id = "T535"
    order = 146
    prerequisites = ["T055"]
    requirements = ["FR-038"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Existence of even lattices (second part of T055). Prove Nikulin's Thm. 1.10.1: an even lattice with signature (t₊, t₋) and discriminant form q exists iff t₊ − t₋ ≡ sign q (mod 8) (Milgram, T522), t₊ ≥ 0, t₋ ≥ 0, t₊ + t₋ ≥ ℓ(q), and for every odd p with t₊ + t₋ = ℓ(q_p) the determinant condition (−1)^{t₋}|A_q| ≡ discr K(q_p) (mod ℤ_p×²), and, if t₊ + t₋ = ℓ(q₂) and q₂ is not of the form q_θ^{(2)}(2) ⊕ q′₂, |A_q| ≡ ±discr K(q₂) (mod ℤ₂×²); here K(q_p) is the unique p-adic lattice of rank ℓ(q_p) with discriminant form q_p. Cor. 1.10.2 as a consequence. Proof: construct p-adic lattices with the local data (T521) and glue them by T515 (existence of a rational space with the invariants) into a global lattice. Example: ⟨2⟩ ⊥ E₈ (E₈ negative definite) has signature (1,8) and q = q_1^{(2)}(2) with sign q ≡ 1 mod 8 (G = 1 + i = √2 e^{2πi/8}) and 1 − 8 ≡ 1 mod 8; signature (1,9) with the same q is excluded because 1 − 9 ≢ 1 mod 8. Catalogue items whose formal content this task gives: `lattice-genera.nikulin-exists`, `034.discriminant-surjective`, `finite-quadratic-modules.realize`, `034.primitive-embedding-exists`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/GenusInvariants.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U147: T056
Paths: LeanCategories/Lattices/Valued/GenusInvariants.lean, LeanCategories/Lattices/Valued/OrthogonalGroup.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T056 id = "T056"
    order = 147
    prerequisites = ["T535"]
    requirements = ["FR-038"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Nikulin's uniqueness theorem, odd primes (N32; FR-038; first part). Statement of Thm. 1.13.2: an even lattice L with invariants (t₊, t₋, q) is unique in its genus if t₊ ≥ 1, t₋ ≥ 1, t₊ + t₋ ≥ 3, and for every odd p either rank L ≥ 2 + ℓ(q_p) or q_p ≅ q_θ^{(p)}(p^k) ⊕ q_θ′^{(p)}(p^k) ⊕ q′_p, and at p = 2 one of the alternatives of T536. Proof route (Nikulin's reformulation of Kneser's Thm. 1.13.1): by T532 the genus has one class when θ(SO(L_p)) ⊇ ℤ_p× for every p; prove for odd p that each alternative gives this: a unimodular or p^k-modular Jordan constituent of rank ≥ 2 contains vectors of all unit norms (T516). Example: U ⊥ U ⊥ E₈ (even unimodular, signature (2,10)) is unique in its genus. Source: [@Nik80, §1.13]. Catalogue items whose formal content this task gives: `lattice-genera.nikulin-unique`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/GenusInvariants.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U148: T536
Paths: LeanCategories/Lattices/Valued/GenusInvariants.lean, LeanCategories/Lattices/Valued/DyadicSymbol.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T536 id = "T536"
    order = 148
    prerequisites = ["T056"]
    requirements = ["FR-038"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Nikulin's uniqueness theorem at p = 2 (second part of T056). At p = 2 the alternatives are: rank L ≥ 2 + ℓ(q₂), or q₂ ≅ u_+^{(2)}(2^k) ⊕ q′₂, or q₂ ≅ v_+^{(2)}(2^k) ⊕ q′₂, or q₂ ≅ q_θ₁^{(2)}(2^k) ⊕ q_θ₂^{(2)}(2^{k+1}) ⊕ q′₂. Prove θ(SO(L₂)) ⊇ ℤ₂× in each case. The first three follow from a 2^k U or 2^k V constituent (its spinor norms contain all units). The fourth needs a separate argument: the spinor norms of ⟨2^k θ₁⟩ ⊥ ⟨2^{k+1} θ₂⟩ over ℤ₂ cover only half of the unit square classes, so combine them with the spinor norms of the other constituents or with a global element, following Nikulin's proof of Thm. 1.13.2 in [@Nik80]. Cor. 1.13.3 (uniqueness when t₊, t₋ ≥ 1 and t₊ + t₋ ≥ 3 + ℓ(q)) and Cor. 1.13.4 follow. Catalogue items whose formal content this task gives: `lattice-genera.nikulin-unique`, `lattice-genera.split-hyperbolic`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/GenusInvariants.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U149: T537
Paths: LeanCategories/Lattices/Valued/GenusInvariants.lean, LeanCategories/Lattices/Valued/OrthogonalGroup.lean, LeanCategories/Lattices/Valued/Checks/Nikulin.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T537 id = "T537"
    order = 149
    prerequisites = ["T536", "T558"]
    requirements = ["FR-038"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/LinearAlgebra/IntegralLattice/Discriminant/Surjectivity.lean`. Differences: special cases of the surjectivity O(L) → O(q_L). Left to do here: Nikulin Thm. 1.14.2. Surjectivity of O(L) → O(q_L) (Nikulin Thm. 1.14.2). Statement: for an even indefinite lattice L with rank ≥ 3, rank L ≥ ℓ((A_L)_p) + 2 for every p ≠ 2, and, if rank L = ℓ((A_L)₂), q₂ ≅ u_+^{(2)}(2) ⊕ q′ or v_+^{(2)}(2) ⊕ q′, the genus of L has one class and O(L) → O(q_L) is surjective. Proof: an isometry of q_L lifts to O(L_p) for each p (local surjectivity under the rank hypothesis), hence to an isometry between L and a lattice in its genus, which is L by T536; Eichler's criterion (T533) when L contains U ⊥ U. Corollaries: II_{s,t} is unique for s, t ≥ 1 (with T524), and Λ_K3 = II_{3,19}. Write `Lattices/Valued/Checks/Nikulin.lean` with `example`s of T055, T535, T056, T536 and this task. Source: [@Nik80, §1.14]. Catalogue items whose formal content this task gives: `lattice-genera.embeds-in-genus`, `lattice-genera.nikulin-unique`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/GenusInvariants.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Nikulin.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.28: The Siegel mass formula
Deliverable: the counting local densities with their computed values, the real-place factor, the measurable fundamental domain of the rational orthogonal quotient, the Tamagawa number 2 of SO(V) in every rank, the Siegel mass formula mass(L) = 2·|det L|^{(n+1)/2}·Π_j π^{−j/2}Γ(j/2)·Π_p α_p(L)^{−1}, and the check module `LeanCategories/Lattices/Valued/Checks/Mass.lean`.
Inspect: open `LeanCategories/Lattices/Valued/Checks/Mass.lean`: the local densities α_2(ℤ²) = 4, α_3(A₂) = 6 and the masses 1/8 (ℤ²), 1/12 (A₂), 1/48 (ℤ³) and 1/696729600 (E₈) appear as elaborating examples.
Acceptance: just test-push

### Unit U150: T047
Paths: LeanCategories/Lattices/Valued/CountingDensity.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T047 id = "T047"
    order = 150
    prerequisites = ["T537", "T058", "T558"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `localDensity` in `TauCeti/NumberTheory/IntegralLattice/LocalDensity/Basic.lean`. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `tendsto_normalizedCount_localDensity`, `localDensity_eq_dyadic` in `MainResults.lean`. Differences: TauCeti's density has no factor ½, the second source has it and works over every number field. Left to do here: the comparison with the project's normalization and the real-place factor. Counting local densities and the real-place factor (N26; D20). The existing `localDensity` of `LocalDensity.lean` is a Haar volume of O(L_p) and is not Siegel's density; keep it and add, in `Lattices/Valued/CountingDensity.lean`, for a ℤ-lattice with Gram matrix G of rank n and a prime p: N_{p^k}(G) := #{X ∈ M_n(ℤ/p^k) : XᵀGX ≡ G mod p^k} and α_p(L) := ½ · lim_k p^{−k n(n−1)/2} N_{p^k}(G). Prove the sequence is eventually constant (for k > 2v_p(2 det G)), so the limit is a rational number, and `countingDensity_iso`: α_p depends only on the isometry class of L_p. The real-place factor for rank n ≥ 2: γ_∞(n) := 2 · Π_{j=1}^n π^{−j/2} Γ(j/2) (for n = 1 the leading factor is 1 instead of 2), defined in `DensityProduct.lean` with domain positive definite lattices of rank n. Catalogue items whose formal content this task gives: `local-lattices.congruence-count`, `local-lattices.density`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/CountingDensity.lean`, `just test-file LeanCategories/Lattices/Valued/DensityProduct.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U151: T538
Paths: LeanCategories/Lattices/Valued/CountingDensity.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T538 id = "T538"
    order = 151
    prerequisites = ["T047", "T558"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/NumberTheory/IntegralLattice/LocalDensity/EulerProduct.lean`. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `localDensity_eq_ganYu` in `MainResults.lean`. Differences: the unimodular formula at odd p, and the Gan–Yu formula at every place. Left to do here: the translation to the project's normalization. Computed local densities (second part of T047). Prove the unimodular formula: for p ∤ 2 det G, α_p(L) = (1 − p^{−2})(1 − p^{−4})⋯(1 − p^{−2⌊(n−1)/2⌋}) · (1 − χ(p)p^{−n/2}) for n even with χ(p) = ((−1)^{n/2} det G / p), and without the last factor for n odd — check it against the definition by counting at k = 1. Record as `example`s (computed by evaluating the definition): ℤ²: α₂ = 4, α₃ = 4/3, α₅ = 4/5, α₇ = 8/7; A₂: α₂ = 6, α₃ = 6, α₅ = 6/5, α₇ = 6/7; ⟨1⟩ ⊥ ⟨2⟩: α₂ = 8; [[2,1],[1,4]]: α₂ = 2, α₇ = 14; ℤ³: α₂ = 6, α₃ = 8/9. The relation with the Conway–Sloane p-mass m_p of [@CS88, ch. 16]: 2m_p = p^{v_p(det)(n+1)/2} α_p^{−1}. Catalogue items whose formal content this task gives: `local-lattices.mass-factor`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/CountingDensity.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U152: T057
Paths: LeanCategories/Lattices/Valued/DensityProduct.lean, LeanCategories/Lattices/Valued/FundamentalDomain.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T057 id = "T057"
    order = 152
    prerequisites = ["T538"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Partly formalized already. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `tamagawaNumberTwo_totallyReal` in `QuadFormsKB/Tamagawa/MassTotallyRealCore.lean`; `exists_tamagawa_normalized_volume` in `LocalDensityMass/MassFormula/NormalizedTamagawaVolume.lean`. Differences: finite covolume and the comparison of the Tamagawa measure with the lattice normalization are proved for rank ≥ 3. Left to do here: the statements for `adelicOrthogonalHaarMeasure`, and rank 2. Fundamental domain and the comparison of measures (N26; first part). (1) Prove that O(V)(ℚ) is discrete in O(V)(𝔸) and that O(V)(ℚ)\\O(V)(𝔸) has a measurable fundamental domain of finite volume for positive definite V (Mathlib `MeasureTheory.IsFundamentalDomain`), using that O(V)(ℝ) is compact and the class set is finite (T040): the quotient is a finite union of compact sets O(V)(ℝ) × g K_L. (2) Compare the Haar measure `adelicOrthogonalHaarMeasure` of `DensityProduct.lean` normalized by the counting densities: the local measure of O(L_p) is α_p(L) times the normalization of the invariant form ω = dX/d(XᵀGX) (Weil's gauge form), and at ∞ the volume of O(V)(ℝ) is γ_∞(n)^{−1}·det^{(n+1)/2}. Write `Lattices/Valued/FundamentalDomain.lean`. Catalogue items whose formal content this task gives: `lattice-genera.mass`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/FundamentalDomain.lean`, `just test-file LeanCategories/Lattices/Valued/DensityProduct.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U153: T539
Paths: LeanCategories/Lattices/Valued/Tamagawa.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T539 id = "T539"
    order = 153
    prerequisites = ["T057"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Tamagawa number, rank 2 (second part of T057). For a positive definite binary lattice with Gram G and d = det G, SO(V) is the norm-one torus of the imaginary quadratic field E = ℚ(√−d). Prove the rank-2 case of the formula of T543, mass(L) = 2 · d^{3/2} · π^{−1} · Π_p α_p(L)^{−1} (Π_{j=1}^2 π^{−j/2}Γ(j/2) = π^{−1}), from the analytic class number formula for E (Mathlib `tendsto_sub_one_mul_dedekindZeta_nhdsGT` for the residue of the Dedekind zeta function at 1 and the factorization ζ_E = ζ · L(χ_E)), with the infinite product over p taken in increasing order since it converges conditionally. Check: for ℤ², α₂ = 4 and Π_{p odd}(1 − χ₋₄(p)/p)^{−1} = L(1, χ₋₄) = π/4, so the mass is (2/π)(1/4)(π/4) = 1/8 = 1/|O(ℤ²)| and of the disc-7 form [[2,1],[1,4]] is 1/4. Write `Lattices/Valued/Tamagawa.lean`. Catalogue items whose formal content this task gives: `lattice-genera.siegel-weil`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Tamagawa.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U154: T540
Paths: LeanCategories/Lattices/Valued/Tamagawa.lean, LeanCategories/ForMathlib/QuaternionAlgebraPresentation.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T540 id = "T540"
    order = 154
    prerequisites = ["T539"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `tamagawaNumberTwo_totallyReal` in `QuadFormsKB/Tamagawa/MassTotallyRealCore.lean`. Differences: τ(SO(Q)) = 2 for every totally positive definite Q in at least 3 variables over every totally real field, so rank 3 over ℚ is a case. Left to do here: the translation to the measure of T057. Tamagawa number 2, rank 3 (third part of T057). For n = 3, SO(V) ≅ D×/ℚ× with D the even Clifford algebra, a quaternion algebra. Prove τ(SO(V)) = 2 via the zeta function of D: ζ_D(s) = ζ(2s)ζ(2s − 1) Π_{p | disc D}(1 − p^{1−2s}) and the residue computation of the volume of D_𝔸^{(1)}/D× (Weil, *Adeles and algebraic groups*, §3.7), giving τ(SL₁(D)) = 1 and τ(SO(V)) = 2 from the exact sequence 1 → μ₂ → SL₁(D) → SO(V) → ... and the spinor norm. Check: the mass of ℤ³ is 1/48. Catalogue items whose formal content this task gives: `lattice-genera.siegel-weil`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Tamagawa.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U155: T541
Paths: LeanCategories/Lattices/Valued/Tamagawa.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T541 id = "T541"
    order = 155
    prerequisites = ["T540"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `tamagawaNumberTwo_totallyReal` in `QuadFormsKB/Tamagawa/MassTotallyRealCore.lean`. Differences: τ(SO(Q)) = 2 for every totally positive definite Q in at least 3 variables over every totally real field, so rank 4 over ℚ is a case. Left to do here: the translation to the measure of T057. Tamagawa number 2, rank 4 (fourth part of T057). For n = 4 with discriminant algebra E (ℚ × ℚ or a quadratic field), SO(V) is isogenous to the group of norm-one elements of a quaternion algebra D over E modulo the corestriction; prove τ(SO(V)) = 2 by the rank-3 argument over E (zeta function of D over E, Weil §3.7) and the transfer of Tamagawa measures under restriction of scalars. Check: the mass of D₄ is 1/1152 (class number one). Catalogue items whose formal content this task gives: `lattice-genera.siegel-weil`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Tamagawa.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U156: T542
Paths: LeanCategories/Lattices/Valued/Tamagawa.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T542 id = "T542"
    order = 156
    prerequisites = ["T541"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `tamagawaNumberTwo_totallyReal` in `QuadFormsKB/Tamagawa/MassTotallyRealCore.lean`. Differences: τ(SO(Q)) = 2 for every totally positive definite Q in at least 3 variables over every totally real field, so rank ≥ 5 over ℚ is a case. Left to do here: the translation to the measure of T057. Tamagawa number 2, rank ≥ 5 (fifth part of T057). For n ≥ 5, V is isotropic at every finite place and splits off a hyperbolic plane over ℚ after T044 when indefinite; for definite V use Weil's induction (*Adeles and algebraic groups*, §3.10–3.11): the Siegel–Weil comparison of the theta integral with an Eisenstein series by Poisson summation on V_𝔸 relates τ(SO(V)) to τ(SO(V′)) for dim V′ = n − 2 (or n − 1), with the rank 3 and 4 results as the base. State `tamagawa_SO_eq_two` for n ≥ 3. Catalogue items whose formal content this task gives: `lattice-genera.siegel-weil`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Tamagawa.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U157: T543
Paths: LeanCategories/Lattices/Valued/Tamagawa.lean, LeanCategories/Lattices/Valued/Checks/Mass.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T543 id = "T543"
    order = 157
    prerequisites = ["T542"]
    requirements = ["FR-027"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Port from chlee-0/formalization-local-density-and-mass-formulas at `dee5330204` (Apache-2.0): `mass_eq_ganYu` in `MainResults.lean`. Port from chlee-0/formalization-of-smith-minkowski-siegel-mass-formula at `68f9dd1e1b` (Apache-2.0): `genusMass` in `SMSFormula/Statements.lean`. Differences: positive definite lattices of rank ≥ 3 over totally real fields, with Gan–Yu's local factors. Left to do here: rank 2 (T539) and the translation of the local factors. The Siegel mass formula (third part of the former T057). Prove `siegelMassFormula`: for a positive definite ℤ-lattice L of rank n ≥ 2, mass(L) = Σ_{[M] ∈ gen(L)} 1/|O(M)| = 2 · |det G|^{(n+1)/2} · Π_{j=1}^n π^{−j/2} Γ(j/2) · Π_p α_p(L)^{−1} (for n = 2 the product over p in increasing order), from T058 (mass as a sum over double cosets), T057 (measures) and τ = 2 (T539–T542). Checked values (by hand with the densities of T538): ℤ² 1/8, A₂ 1/12, ⟨1⟩ ⊥ ⟨2⟩ 1/4, [[2,1],[1,4]] 1/4, ℤ³ 1/48, and E₈ 1/696729600 = 1/|W(E₈)| with the 2-adic factor 2^{−8} in the Conway–Sloane normalization. Write `Lattices/Valued/Checks/Mass.lean` with these `example`s and the theorems of T047, T538, T057 and T539–T542. Catalogue items whose formal content this task gives: `lattice-genera.mass`, `lattice-genera.siegel-weil`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/Tamagawa.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Mass.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v4.29: Identify the modular form of a lattice theta series
Deliverable: Poisson summation gives the transformation laws, weight, level and character of Θ_L. The resulting Mathlib `ModularForm` has the formal lattice theta series as its q-expansion.
Inspect: Check `LeanCategories/Lattices/Valued/Checks/Theta.lean` for Θ_{E₈} in M₄(SL₂(ℤ)), Θ_{A₂} in M₁(Γ₀(3), χ_{−3}) and invariance of Θ_ℤ under the theta group. Compare the examples with the measured success criteria in `spec.md`.
Acceptance: just test-push

### Unit U158: T048
Paths: LeanCategories/Lattices/Valued/ThetaModular.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T048 id = "T048"
    order = 158
    prerequisites = ["T543", "T041", "T558"]
    requirements = ["FR-026"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `thetaSeries_S_smul` in `TauCeti/NumberTheory/ModularForms/ThetaSeries/Inversion.lean`. Differences: Poisson summation for the Gaussian of a lattice. Left to do here: the statement for a general Schwartz function, if the task asks for it. Poisson summation for lattices (N25; D19). For L a free ℤ-lattice of rank n with positive definite form b, realized in L_ℝ with Lebesgue measure normalized so that L has covolume √det G (T035), and the dual lattice L# with covolume 1/√det G: prove `lattice_poisson`: for a Schwartz function f on L_ℝ, Σ_{x ∈ L} f(x) = (1/covol L) Σ_{y ∈ L#} f̂(y) with f̂(y) = ∫ f(x) e^{−2πi b(x,y)} dx. Mathlib has the one-dimensional `SchwartzMap.tsum_eq_tsum_fourier`; derive the n-dimensional statement by a linear change of variables from ℤⁿ ⊆ ℝⁿ and Fubini over the coordinates. Apply to f(x) = e^{πiτ b(x,x)}: Θ_L(−1/τ) = (τ/i)^{n/2} (det G)^{−1/2} Θ_{L#}(τ). Write `Lattices/Valued/ThetaModular.lean`. Catalogue items whose formal content this task gives: `definite-lattices.theta-modular`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ThetaModular.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U159: T544
Paths: LeanCategories/Lattices/Valued/ThetaModular.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
Agent: standard
- [ ] T544 id = "T544"
    order = 159
    prerequisites = ["T048", "T558"]
    requirements = ["FR-026"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `thetaSeries_slash_S` in `TauCeti/NumberTheory/ModularForms/ThetaSeries/Inversion.lean`; `IsEven.thetaSeries_slash_of_mem_Gamma0` in `TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.lean`; the file `TauCeti/NumberTheory/ModularForms/ThetaSeries/Nebentypus.lean`. Differences: even positive definite ℤ-lattices, with the character. Left to do here: the translation to the project's lattices. Generator laws with weight, level and character (second part of T048). For L even positive definite of even rank n, level N the least positive integer with N·b(y,y)/2 ∈ ℤ for all y ∈ L# (equivalently N G^{−1} even), and χ(d) = ((−1)^{n/2} det G / d) (Kronecker symbol): prove that θ_L(τ) := Σ_{x ∈ L} q^{b(x,x)/2}, q = e^{2πiτ}, satisfies θ_L(τ + 1) = θ_L(τ) and θ_L|_{n/2} γ = χ(d) θ_L for γ = [[a,b],[c,d]] ∈ Γ₀(N). Proof: Γ₀(N) is generated by T and elements reduced through the S-transformation of T048 applied to L and L#, with the Gauss sums of T522 giving the character (Ogg, *Modular forms and Dirichlet series*, ch. VI, or Miyake, *Modular forms*, Cor. 4.9.5). For odd L, state only the theta group Γ_θ = ⟨S, T²⟩ law for ℤⁿ, using `jacobiTheta_S_smul` and `jacobiTheta_T_sq_smul`. Catalogue items whose formal content this task gives: `definite-lattices.theta-modular`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ThetaModular.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U160: T545
Paths: LeanCategories/Lattices/Valued/ThetaModular.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T545 id = "T545"
    order = 160
    prerequisites = ["T544", "T558"]
    requirements = ["FR-026"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `thetaFormOfLevel`, `thetaFormGamma0` in `TauCeti/NumberTheory/ModularForms/ThetaSeries/GeneralLevel.lean`; the file `TauCeti/NumberTheory/ModularForms/ThetaSeries/BoundedAtCusp.lean`. Differences: modular forms on Γ₁(N), and on Γ₀(N) with character. Left to do here: the translation to the project's lattices. Θ_L as a modular form (third part of T048). Construct `thetaModularForm L : ModularForm (Gamma0 N) (n/2)` with the character χ (Mathlib `ModularForm`, `Gamma0`; if Mathlib's `ModularForm` has no character, define the χ-twisted space as {f ∈ ModularForm (Gamma1 N) (n/2) : f|γ = χ(d) f for γ ∈ Γ₀(N)} and use that): holomorphy on ℍ from locally uniform convergence and boundedness at every cusp from the S-law of T048. Examples: Θ_{E₈} (positive definite E₈, the catalogue convention) ∈ M₄(SL₂(ℤ)) with N = 1, χ trivial; Θ_{A₂} ∈ M₁(Γ₀(3), χ_{−3}); for odd L only the theta-group statement of T544. Catalogue items whose formal content this task gives: `definite-lattices.theta-modular`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ThetaModular.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U161: T546
Paths: LeanCategories/Lattices/Valued/ThetaModular.lean, LeanCategories/Lattices/Valued/Checks/Theta.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
Agent: standard
- [ ] T546 id = "T546"
    order = 161
    prerequisites = ["T545", "T558"]
    requirements = ["FR-026"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `hasSum_thetaSeries_qParam` in `TauCeti/NumberTheory/ModularForms/ThetaSeries/QExpansion.lean`. Differences: the q-expansion by representation numbers. Left to do here: the comparison with the project's formal theta series. Analytic and formal theta series (fourth part of T048). Prove `thetaModularForm_qExpansion`: the q-expansion of `thetaModularForm L` (Mathlib `qExpansion` of `Mathlib/NumberTheory/ModularForms/QExpansion.lean`) has coefficients r_L(2k) of `representationNumber`, i.e. it is the formal series `thetaSeries` of T041 rewritten in q = X². Write `Lattices/Valued/Checks/Theta.lean` with `example`s of T048, T544, T545 and this task, and import it in `LeanCategories/All.lean`. Catalogue items whose formal content this task gives: `definite-lattices.theta-series`, `definite-lattices.theta-modular`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/ThetaModular.lean`, `just test-file LeanCategories/Lattices/Valued/Checks/Theta.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

### Unit U162: T049
Paths: specs/003-arithmetic-lattice-foundations/spec.md
Budget: 1h
Agent: standard
- [ ] T049 id = "T049"
    order = 162
    prerequisites = ["T546", "T101"]
    requirements = ["FR-031", "FR-032"]
    evidence = {"pending": "Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Feature gate. Every row of data-model.md is closed: each has its comparison theorems as `example`s in one of the check modules `LeanCategories/Lattices/Valued/Checks/{Formed,Discriminant,Gluing,Places,HasseMinkowski,Genus,Local, Real,Definite,Indefinite,Nikulin,Mass,Theta}.lean` or `LeanCategories/Hodge/Checks.lean`; the success-criteria table of spec.md is measured at this revision and its measured values are written into spec.md. Performs no other work."
    acceptance = "`just test-push` passes at this revision; spec.md records the measured success criteria SC-001–SC-004."

<!-- itree-task-document:v1:end -->
