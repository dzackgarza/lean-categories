# Tasks for [abelian projectivity for polarized complex tori](https://github.com/dzackgarza/lean-categories/issues/274)

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[quickstart.md](quickstart.md)

## Scope

This document belongs to scope `v5.458–v5.471` and uses its milestones `v5.458` and `v5.459`;
lean-categories 006 uses `v5.460` to `v5.462`. New task ids start at T500.

## Conventions

- Paths are relative to the repository root; Lean sources live under `LeanCategories/`.
- Each task's check is `just test-file FILE` on the files it names, then `just test-commit` before
  its commit; a "No result" from `just test-commit` is not evidence. A milestone is accepted by
  `just test-push`; `just test-ci` runs in CI. Errors, `sorry`, deprecated names and lint warnings
  block every tier.
- Every new definition is imported by `LeanCategories/All.lean` and has its row in
  `FOUNDATIONAL_DEFINITIONS.tsv` and in the corpus mapping `corpus/foundational-corpus-mapping-*.md`.
- Sign of the Riemann form. The library's `IsRiemannForm b J` asks b alternating, J-invariant and
  b(x, Jx) > 0. The Hermitian form attached to b is H(x, y) = b(x, iy) − i b(x, y), so
  Im H = −b. Every statement below that quotes Birkenhake–Lange in terms of E = Im H applies it to
  E := −b.
- "Catalogue items" name the item ids of the category catalogue whose formal content a task
  provides; the generated catalogue tasks use the declarations named there.

## Inputs from other features

- lean-categories 003 T037 `v4.19–v4.29`: complex tori V/Γ and their period lattices; lean-categories
  003 T529 `v4.19–v4.29`: polarized pure Hodge structures (weight one gives polarized tori).
- lean-categories 002 T125 and T552 `v5.100–v5.457`: the sheaf of holomorphic functions and the local
  models of complex analytic spaces (compared with the closed analytic subsets of Chow's theorem,
  T008).
- Peters–Sterk Chapter 16 (FC11-C16-U026 to U032) and Beauville Chapter V (FC12-C05-U009 to U011)
  at their lean-categories 002 owners; this feature declares none of these objects a second time.

<!-- itree-task-document:v1:start -->
## Milestone v5.458: Holomorphic line bundles, complex projective space and the Appell–Humbert theorem
Deliverable: holomorphic line bundles on complex manifolds with Pic(X), ℙ^N(ℂ) with O(1), the statements of the projectivity chain with their sources, the Pfaffian of an integral alternating form, Appell–Humbert Pic(T) ≅ P(Γ) with 0 → Pic⁰ → Pic → NS → 0, and the comparison of abelian varieties with positive definite Hermitian forms, in the check module `LeanCategories/Geometry/AbelianChecks.lean`.
Inspect: open `LeanCategories/Geometry/AbelianChecks.lean`: O(−1) on ℙ¹ has no nonzero section, Pf of the standard form diag(1,2) on ℤ⁴ is 2, and the elliptic curve ℂ/(ℤ + iℤ) with H(x,y) = x ȳ appear as elaborating examples.
Acceptance: just test-push
### Unit 1: T002
Paths: LeanCategories/Geometry/LineBundle.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T002 id = "T002"
    order = 0
    prerequisites = []
    requirements = ["FR-001"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Holomorphic line bundles (research D5). A holomorphic line bundle on a complex manifold X (Mathlib `IsManifold 𝓘(ℂ, E₀) ω X`) is a fibre bundle `E : X → Type*` with `[FiberBundle ℂ E] [VectorBundle ℂ ℂ E]` and Mathlib's mixin `ContMDiffVectorBundle ω ℂ E 𝓘(ℂ, E₀)` (`Mathlib/Geometry/Manifold/VectorBundle/Basic.lean`), i.e. fibres ℂ and analytic transition functions, where E₀ is the model space of X. Write `LeanCategories/Geometry/LineBundle.lean`: the category `HolLineBundle X` with fibrewise-linear holomorphic bundle maps; tensor product, dual and pullback along holomorphic maps as functors with their identity and composition isos; the ℂ-vector space H⁰(X, L) of holomorphic sections; `Pic X` := isomorphism classes of `HolLineBundle X` (π₀ of the core) with the group structure from ⊗, unit the trivial bundle and inverse the dual. Positive example: the trivial bundle has H⁰ = {holomorphic functions}, which is ℂ for compact connected X (maximum principle: Mathlib's manifold version `eqOn_of_isPreconnected_of_isMaxOn_norm` in `Mathlib/Geometry/Manifold/Complex.lean`, or `MDifferentiable.apply_eq_of_compactSpace` there). Separating example (stated after T003): O(−1) on ℙ¹ is nontrivial and H⁰(ℙ¹, O(−1)) = 0. Decision: D5. Catalogue items whose formal content this task gives: `abelian-varieties.complex-torus`."
    acceptance = "`just test-file LeanCategories/Geometry/LineBundle.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 2: T003
Paths: LeanCategories/Geometry/ComplexProjectiveSpace.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T003 id = "T003"
    order = 1
    prerequisites = ["T002"]
    requirements = ["FR-002"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Complex projective space (first part). ℙ^N(ℂ) := (ℂ^{N+1} ∖ 0)/ℂ× with the standard charts U_i = {z_i ≠ 0} ≅ ℂ^N; build it with `ForMathlib/QuotientManifold.lean` or directly by the atlas of the N + 1 charts, prove it is a compact complex manifold (`IsManifold 𝓘(ℂ, Fin N → ℂ) ω`), and define the tautological bundle O(−1) ⊆ ℙ^N × ℂ^{N+1} and O(1) := O(−1)^∨. Prove `sections_O_one : H⁰(ℙ^N, O(1)) ≃ₗ[ℂ] (ℂ^{N+1})^∨` (a linear form λ gives the section [z] ↦ (z ↦ λ(z)) on the line; injectivity and surjectivity by restriction to the charts and Liouville on ℂ^N) and `sections_O_neg_one : H⁰(ℙ¹, O(−1)) = 0`. Closed holomorphic embeddings X ↪ ℙ^N: injective holomorphic immersions with closed image (X compact gives closedness)."
    acceptance = "`just test-file LeanCategories/Geometry/ComplexProjectiveSpace.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 3: T500
Paths: LeanCategories/Geometry/ComplexProjectiveSpace.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [ ] T500 id = "T500"
    order = 2
    prerequisites = ["T003"]
    requirements = ["FR-002"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The map to projective space of a base-point-free bundle (second part of T003). For L with H⁰(X, L) finite dimensional and base-point free (for each x some s with s(x) ≠ 0), define φ_L : X → ℙ(H⁰(X, L)^∨), x ↦ the hyperplane {s : s(x) = 0}, prove it is holomorphic and φ_L^* O(1) ≅ L. Very ample := φ_L is a closed holomorphic embedding. Example: on ℙ^N, φ_{O(1)} is the identity after the identification of T003."
    acceptance = "`just test-file LeanCategories/Geometry/ComplexProjectiveSpace.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 4: T001
Paths: LeanCategories/Geometry/AbelianStatements.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2h
- [ ] T001 id = "T001"
    order = 3
    prerequisites = ["T500"]
    requirements = ["FR-009"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Statements of the projectivity chain with their sources (research D3, D4); this replaces the former instruction to read the sources. Write `LeanCategories/Geometry/AbelianStatements.lean` with one `def … : Prop` per statement, each with its source in the docstring, to be proved by the task named: `AppellHumbertStatement` (Birkenhake–Lange, *Complex Abelian Varieties*, 2nd ed., Thm. 2.2.3; T004), `ThetaDimensionStatement` (h⁰(L(H,α)) = Pf(E) for positive definite H; Birkenhake–Lange §3.2, Cor. 3.2.8; Mumford, *Abelian Varieties*, §3; T006), `LefschetzStatement` (L² base-point free, L³ very ample; Birkenhake–Lange Thm. 4.5.1; T007), `ChowStatement` (Griffiths–Harris, *Principles of Algebraic Geometry*, Ch. 1 §3; T008). The theta material of Peters–Sterk, *Symmetric and Quadratic Forms*, Ch. 16 (catalogue units FC11-C16-U026–U032) and the Beauville clause FC12-C05-U009–U011 are the corpus rows these statements answer (research D3). Record the same locators in research.md D4."
    acceptance = "`just test-file LeanCategories/Geometry/AbelianStatements.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 5: T501
Paths: LeanCategories/Geometry/Pfaffian.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [ ] T501 id = "T501"
    order = 4
    prerequisites = ["T001"]
    requirements = ["FR-005"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Elementary divisors of an integral alternating form (input of T006). For a nondegenerate alternating form E on Γ ≅ ℤ^{2g}, prove the Frobenius normal form: there is a basis λ₁,…,λ_g, μ₁,…,μ_g with E(λ_i, μ_j) = d_i δ_ij, E(λ_i,λ_j) = E(μ_i,μ_j) = 0, d_i > 0, d_i | d_{i+1} (by induction: choose λ, μ with E(λ,μ) the positive generator of E(Γ,Γ) and split off their span). Define `pfaffian E := Π d_i` and prove `pfaffian_sq : (pfaffian E)² = det E` and that the type (d₁,…,d_g) is an invariant. Mathlib has no Pfaffian. Example: E = [[0,D],[−D,0]] with D = diag(1,2) on ℤ⁴ has Pf = 2 and det = 4."
    acceptance = "`just test-file LeanCategories/Geometry/Pfaffian.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 6: T004
Paths: LeanCategories/Lattices/Valued/AppellHumbert.lean, LeanCategories/Lattices/Valued/ComplexTorus.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T004 id = "T004"
    order = 5
    prerequisites = ["T501"]
    requirements = ["FR-003"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Appell–Humbert (first part). On T = V/Γ (from lean-categories 003 T037 v4.29), P(Γ) is the group of pairs (H, α) with H a Hermitian form on V whose imaginary part E = Im H is ℤ-valued on Γ, and α : Γ → U(1) a semicharacter: α(γ + δ) = α(γ)α(δ)e^{πi E(γ,δ)}; group law (H,α)(H′,α′) = (H + H′, αα′). The canonical factor of automorphy a_{(H,α)}(γ, v) = α(γ) e^{π H(v,γ) + (π/2) H(γ,γ)} defines L(H,α) := (V × ℂ)/Γ. Prove: (1) a is a factor of automorphy (cocycle identity) and L(H,α) is a holomorphic line bundle (T002); (2) L(H,α) ⊗ L(H′,α′) ≅ L((H,α)(H′,α′)); (3) `appellHumbert : P(Γ) ≃* Pic T` (Birkenhake–Lange Thm. 2.2.3), injectivity by comparing factors of automorphy, surjectivity from H¹(Γ, H⁰(O_V^×)) ≅ Pic T and the normalization of a factor via its first Chern class E. Write `Lattices/Valued/AppellHumbert.lean`. Catalogue items whose formal content this task gives: `abelian-varieties.torus-comparison`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/AppellHumbert.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 7: T502
Paths: LeanCategories/Lattices/Valued/AppellHumbert.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [ ] T502 id = "T502"
    order = 6
    prerequisites = ["T004"]
    requirements = ["FR-003"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Néron–Severi sequence (second part of T004). Define NS(T) := the group of Hermitian forms H on V with Im H(Γ,Γ) ⊆ ℤ and Pic⁰(T) := ker(Pic T → NS(T)), (H,α) ↦ H. Prove exactness of 0 → Pic⁰(T) → Pic(T) → NS(T) → 0 (surjectivity: every such H admits a semicharacter, e.g. α(Σ n_i e_i) = Π e^{πi Σ_{i<j} n_i n_j E(e_i,e_j)} in a basis) and Pic⁰(T) ≅ Hom(Γ, U(1)) (the dual torus). Example: for an elliptic curve, NS ≅ ℤ. Catalogue items whose formal content this task gives: `abelian-varieties.dual`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/AppellHumbert.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 8: T005
Paths: LeanCategories/Lattices/Valued/ComplexStructure.lean, LeanCategories/Lattices/Valued/AppellHumbert.lean, LeanCategories/Geometry/AbelianChecks.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 3h
- [ ] T005 id = "T005"
    order = 7
    prerequisites = ["T502"]
    requirements = ["FR-004"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Abelian varieties and positive definite forms (sign corrected). The repository's `IsRiemannForm b J` asks b alternating, b(Jx,Jy) = b(x,y) and b(x, Jx) > 0. With this sign the associated Hermitian form is H(x,y) = b(x, iy) − i b(x,y), so Im H = −b; H is ℂ-linear in x, Hermitian and positive definite (H(x,x) = b(x,ix) > 0). (The Birkenhake–Lange formula H(x,y) = E(ix,y) + iE(x,y) applies to E := −b.) Prove `isAbelianVariety_iff_exists_posDef_NS`: `ComplexTorus.IsAbelianVariety T` iff NS(T) contains a positive definite H, and the comparison with a polarized weight-one Hodge structure on Γ (lean-categories 003 T529 v4.29). Write `Geometry/AbelianChecks.lean` with `example`s of T002, T003, T500, T501, T004, T502 and this task, including ℂ/(ℤ + iℤ) with b = `gaussianForm` (b(x,y) = Re x Im y − Im x Re y), for which b(x, ix) = |x|² > 0 and H(x,y) = x ȳ. Catalogue items whose formal content this task gives: `abelian-varieties.polarization`."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/AppellHumbert.lean`, `just test-file LeanCategories/Geometry/AbelianChecks.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."

## Milestone v5.459: Theta functions, the Lefschetz embedding and projectivity of polarized tori
Deliverable: canonical theta functions with h⁰(L) = Pf(E), the Lefschetz embedding T ↪ ℙ^N with N = 3^g Pf(E) − 1, Chow's theorem, the theorem that a complex torus with a Riemann form is a projective variety, and the check module `LeanCategories/Geometry/ProjectivityChecks.lean`.
Inspect: open `LeanCategories/Geometry/ProjectivityChecks.lean`: h⁰ = Pf(E) for the principal polarization of an elliptic curve (h⁰ = 1), N = 3 − 1 = 2 for its L³ (the plane cubic), and the final theorem applied to ℂ/(ℤ + iℤ) appear as elaborating examples.
Acceptance: just test-push
### Unit 9: T006
Paths: LeanCategories/Geometry/CanonicalTheta.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T006 id = "T006"
    order = 8
    prerequisites = ["T005"]
    requirements = ["FR-005"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Canonical theta functions (first part; Birkenhake–Lange §3.2). Data: L = L(H,α) with H positive definite, E = Im H; a decomposition Γ = Γ₁ ⊕ Γ₂ with Γ₁, Γ₂ isotropic for E (from the symplectic basis of T501); V_i = Γ_i ⊗ ℝ, so V = V₁ ⊕ V₂ over ℝ; B the ℂ-bilinear extension of H restricted to V₂ × V₂; Γ(L) = {v ∈ V : E(v, Γ) ⊆ ℤ}, K(L)₁ = (Γ(L) ∩ V₁)/Γ₁, a group of order d₁⋯d_g; a characteristic c ∈ V with α(γ) = e^{πi E(c,γ) + πi E(γ₁,γ₂)} for γ = γ₁ + γ₂. Define θ^c(v) = e^{−πH(v,c) − (π/2)H(c,c) + (π/2)B(v+c,v+c)} Σ_{λ ∈ Γ₁} e^{π(H−B)(v+c,λ) − (π/2)(H−B)(λ,λ)} and, for w ∈ K(L)₁, θ^c_w the translate of θ^c by w multiplied by the factor that makes it satisfy the same functional equation. Prove: the series converges locally uniformly (H − B is positive definite on V₁), each θ^c_w satisfies the functional equation of the factor of automorphy of L (BL's classical factor e_L(γ,v) = α(γ) e^{π(H−B)(v,γ) + (π/2)(H−B)(γ,γ)}, isomorphic to the canonical factor of T004), hence is a section of L, and the θ^c_w are linearly independent (their Fourier expansions along V₂ have disjoint supports indexed by K(L)₁). Compare with `riemannTheta` of `Algebra/RiemannTheta.lean` for the principal case. Catalogue items whose formal content this task gives: `abelian-varieties.polarization`."
    acceptance = "`just test-file LeanCategories/Geometry/CanonicalTheta.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 10: T503
Paths: LeanCategories/Geometry/CanonicalTheta.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T503 id = "T503"
    order = 9
    prerequisites = ["T006"]
    requirements = ["FR-005"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "h⁰ = Pf(E) (second part of T006). Prove `ThetaDimensionStatement` of T001: the canonical theta functions span H⁰(T, L(H,α)), so h⁰ = #K(L)₁ = d₁⋯d_g = Pf(E) (T501). Proof: a section is a holomorphic function on V with the functional equation; its Fourier expansion along Γ₂ ⊗ ℝ is determined by finitely many coefficients indexed by the d₁⋯d_g classes. Example: for an elliptic curve with E of type (1), h⁰ = 1."
    acceptance = "`just test-file LeanCategories/Geometry/CanonicalTheta.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 11: T007
Paths: LeanCategories/Geometry/Lefschetz.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T007 id = "T007"
    order = 10
    prerequisites = ["T503", "T500"]
    requirements = ["FR-006"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Lefschetz theorem (first part). For H positive definite: L² is base-point free (for x ∈ T choose a translate: θ(v − a)θ(v + a) are sections of L² for every a, and for given x some a makes it nonzero at x — the theorem of the square), and L³ is very ample: φ_{L³} : T → ℙ^N, N = h⁰(L³) − 1 = 3^g Pf(E) − 1 (Pf(3E) = 3^g Pf(E)), is injective and an immersion (Birkenhake–Lange Thm. 4.5.1). Write `LeanCategories/Geometry/Lefschetz.lean` with `lefschetz_basePointFree_sq` and `lefschetz_veryAmple_cube`."
    acceptance = "`just test-file LeanCategories/Geometry/Lefschetz.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 12: T504
Paths: LeanCategories/Geometry/Lefschetz.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 2h
- [ ] T504 id = "T504"
    order = 11
    prerequisites = ["T007"]
    requirements = ["FR-006"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Closed embedding of the torus (second part of T007). Conclude `torusEmbedding : T ↪ ℙ^N(ℂ)`, a closed holomorphic embedding (T compact, φ injective immersion), with N = 3^g Pf(E) − 1, and its image a closed complex submanifold. Example: for an elliptic curve with E of type (1), N = 3 − 1 = 2: the embedding as a plane cubic."
    acceptance = "`just test-file LeanCategories/Geometry/Lefschetz.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 13: T008
Paths: LeanCategories/Analytic/Chow.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T008 id = "T008"
    order = 12
    prerequisites = ["T003"]
    requirements = ["FR-007"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Chow's theorem (D6). Define `IsClosedAnalyticSubset Z` for Z ⊆ ℙ^N(ℂ): Z is closed and every point p has a chart neighbourhood U ≅ ℂ^N (T003) and finitely many holomorphic f_1,…,f_r on U with Z ∩ U = {f_1 = … = f_r = 0}; this is the underlying set of a reduced closed analytic subspace in the sense of the local models of lean-categories 002 T552 v5.457 (holomorphic sheaf of 002 T125), and the comparison lemma states that. Prove `chow`: a closed analytic subset Z ⊆ ℙ^N(ℂ) is the common zero set of finitely many homogeneous polynomials. Proof (Griffiths–Harris, Ch. 1 §3): the cone C(Z) ⊆ ℂ^{N+1} is analytic and invariant under ℂ×; expand an analytic function vanishing on C(Z) near 0 into homogeneous parts, each of which vanishes on C(Z); Noetherianity of ℂ[z₀,…,z_N] gives finitely many. Write `LeanCategories/Analytic/Chow.lean`."
    acceptance = "`just test-file LeanCategories/Analytic/Chow.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 14: T009
Paths: LeanCategories/Geometry/AbelianProjective.lean, LeanCategories/Geometry/ProjectivityChecks.lean, LeanCategories/All.lean, FOUNDATIONAL_DEFINITIONS.tsv, :(glob)corpus/foundational-corpus-mapping-*.md
Budget: 4h
- [ ] T009 id = "T009"
    order = 13
    prerequisites = ["T504", "T008"]
    requirements = ["FR-008"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "The projectivity theorem (D1, D6). Prove `projective_of_riemannForm`: a complex torus T = V/Γ with a Riemann form (`IsRiemannForm`) is isomorphic as a complex manifold to X(ℂ) for a projective variety X over ℂ (`IsProjectiveVariety` of `Schemes/Varieties.lean`), and X is integral and smooth. Proof: T005 gives positive definite H; T504 embeds T in ℙ^N; T008 shows the image is cut out by homogeneous polynomials; X := the closed subscheme of `ProjectiveSpace ℂ N` defined by the homogeneous ideal of the image, which is reduced, irreducible (T connected) and smooth (the image is a submanifold). Compare with the catalogue row FC12-C05-U009 at its lean-categories 002 owner. Write `Geometry/ProjectivityChecks.lean` with `example`s of T006, T503, T007, T504, T008 and this task. Catalogue items whose formal content this task gives: `abelian-varieties.complex-torus`."
    acceptance = "`just test-file LeanCategories/Geometry/AbelianProjective.lean`, `just test-file LeanCategories/Geometry/ProjectivityChecks.lean` report no error, no `sorry`, no deprecated name and no lint warning. Every new declaration is imported by `LeanCategories/All.lean` and has its row in `FOUNDATIONAL_DEFINITIONS.tsv`. `just test-commit` passes."
### Unit 15: T010
Paths: specs/004-abelian-projectivity/spec.md
Budget: 1h
- [ ] T010 id = "T010"
    order = 14
    prerequisites = ["T009"]
    requirements = ["FR-009"]
    evidence = {"pending":"Workflow-owned result of this task's focused check and complete stated acceptance at its commit."}
    goals = []
    description = "Feature gate: the success criteria of spec.md hold at this revision and their measured values are written into the spec's table. Performs no other work."
    acceptance = "`just test-push` passes; spec.md records the measured success criteria."
<!-- itree-task-document:v1:end -->
