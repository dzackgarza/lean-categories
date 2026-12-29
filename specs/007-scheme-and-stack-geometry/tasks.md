<!-- GENERATED FROM plan.json — DO NOT EDIT -->

# Tasks for scheme and stack geometry (dzackgarza/lean-categories#39)

- **Feature:** `007-scheme-and-stack-geometry`
- **Workflow:** `owner-sdd`

## Milestone v3.95: Schemes over a base, varieties, curves and surfaces
- **Deliverable:** morphism properties with their stability, the category of varieties over a field, its dimension, and curves and surfaces as two values of one family
- **Inspect:** `open LeanCategories/Schemes/VarietyTests.lean and see that the projective line is a curve, the projective plane is a surface and Spec k[x]/(x²) is not a variety`
- **Acceptance:** `just test-push`
- **Budget:** 19h

### U00 (T575) — 1h [open-standard]
Paths: FOUNDATIONS.md, specs/007-scheme-and-stack-geometry/tasks.md
- [x] T575 Define varieties, demi-normal schemes and discrepancies in FOUNDATIONS.md. Agent: open-standard. (1) `{#def-variety}` Definition 33.6 in Part VII: a variety over k is an integral scheme whose structure morphism to Spec k is separated and of finite type; its dimension is the Krull dimension of its underlying space (Stacks Project, Definition 33.3.1). (2) `{#def-demi-normal}` Definition 62.3a in Part XII: a locally Noetherian scheme is demi-normal when it satisfies Serre's condition S₂, its local rings of dimension 0 are fields and those of dimension 1 are regular or nodes; a node is a local ring S/(f) with S regular local of dimension 2, f in 𝔪² and the class of f in 𝔪²/𝔪³ not of the form cℓ² with c in the residue field and ℓ in 𝔪/𝔪² (Kollár, Singularities of the Minimal Model Program, §5.1). (3) `{#def-discrepancy}` Definition 62.3b: for f : Y → X proper birational with Y normal, K_Y + f_*⁻¹Δ = f^*(K_X+Δ) + Σ a(E,X,Δ) E over the exceptional prime divisors, and a(D,X,Δ) = −coeff_D(Δ) for a prime divisor D on X; the classes terminal, canonical, klt, plt, lc and dlt (Kollár–Mori, Birational Geometry of Algebraic Varieties, §2.3, dlt by Def. 2.37); slc by the normalization (Kollár, loc. cit., §5.2). The text is given in full. Full text: [records/units/T575.md](records/units/T575.md). *(after: dzackgarza/lean-categories#30:T018)*
  - Acceptance: The first check command of the record prints `accepted: FOUNDATIONS.md` and the second one `anchors found` for def-variety, def-demi-normal and def-discrepancy; `just test-commit` passes.

### U01 (T001) — 1h [open-standard]
Paths: FOUNDATIONS.md, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T001 Define families of stable pairs and Coble pairs in FOUNDATIONS.md. Agent: open-standard. T575 wrote Definitions 33.6, 62.3a and 62.3b. (1) `{#def-stable-family}` Definition 62.3c: K-flat families of divisors (Kollár, Families of divisors, arXiv:1910.00937, Def. 1 and Def. 2) and families of stable pairs (the same paper, Def. 10, and Kollár, Families of Varieties of General Type, chapters 7 and 8). (2) `{#def-coble-pair}` Definition 62.3d: the table of research D8 with its two surfaces. (3) Link Definition 62.3 to these entries and state there that the coefficients of a moduli problem are a vector (b₁,…,b_r) of rational numbers in (0,1] attached to marked divisors. The text is given in full. Full text: [records/units/T001.md](records/units/T001.md). *(after: T575)*
  - Acceptance: The first check command of the record prints `accepted: FOUNDATIONS.md` and the second one `anchors found` for def-variety, def-demi-normal, def-discrepancy, def-stable-family and def-coble-pair; each entry names its source with a section or definition number; `just test-commit` passes.

### U02 (T002) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Scheme/MorphismProperty.lean, LeanCategories/AlgebraicGeometry/Scheme/MorphismPropertyTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T002 New file `AlgebraicGeometry/Scheme/MorphismProperty.lean`. For each P in the list `@IsProper`, `@Flat`, `@IsFinite`, `@IsSeparated`, `@Smooth`, `@Etale`, `@LocallyOfFinitePresentation` and the new `unramified := @FormallyUnramified ⊓ @LocallyOfFiniteType`, state the instances `MorphismProperty.IsStableUnderBaseChange P`, `MorphismProperty.IsStableUnderComposition P` and that P contains the isomorphisms; prove them from Mathlib's instances. Instance search does not find the instance of an intersection of two such properties; give it as `MorphismProperty.IsStableUnderBaseChange.inf` and `MorphismProperty.IsStableUnderComposition.inf`, and take the one of `@Etale` from `MorphismProperty.IsMultiplicative`. Define `HasStructuralProperty (P) (X : Over S) : Prop := P X.hom`. Unramified contains the finite type condition because the Stacks Project definition does and a formally unramified morphism need not be of finite type. Prove for `HasStructuralProperty P` that base change `Over.pullback f` preserves it. *(after: T001)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Scheme/MorphismPropertyTests.lean` passes. The tests state for all eight P stability under base change and composition, that the closed immersion Spec 𝔽₂ → Spec ℤ is finite, proper and unramified and is not flat, and that Spec ℤ[1/2] → Spec ℤ is étale and is not proper.

### U03 (T500) — 3h [standard]
Paths: LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/Catalogue/Semantics/Algebra/SchemesTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T500 The test file `SchemesTests.lean` is new. In `Catalogue/Semantics/Algebra/Schemes.lean` add to the rows `cat.schemes_over` the functors that change the base: for f : S' → S the pullback functor `Over.pullback f : Sch/S ⥤ Sch/S'` and the functor `Over.map f : Sch/S' ⥤ Sch/S` with the adjunction `Over.mapPullbackAdj f`, and the composition isomorphism `Over.pullbackComp`. A base change functor is a chosen pullback, so two composites agree by a natural isomorphism and are not equal; the row records that isomorphism. For each property P of T002 add the property subcategory of `Sch/S` of the objects with `HasStructuralProperty P` and its base-change functor. *(after: T002)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/Algebra/SchemesTests.lean` passes. The tests form 𝔸¹_ℤ over Spec ℤ, pull it back along Spec ℚ → Spec ℤ and prove that the result is isomorphic over Spec ℚ to 𝔸¹_ℚ, and check that the smooth objects are preserved.

### U04 (T003) — 4h [standard]
Paths: LeanCategories/Schemes/Variety.lean, LeanCategories/Schemes/Varieties.lean, LeanCategories/AlgebraicGeometry/ClassicalVariety.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T003 New file `Schemes/Variety.lean` as the one owner of varieties. For a field k define `IsVariety k (X : Over (Spec (.of k))) : Prop` as the conjunction of `IsIntegral X.left`, `IsSeparated X.hom`, `LocallyOfFiniteType X.hom` and `QuasiCompact X.hom`, and `VarietyCat k` as the corresponding full subcategory of schemes over k with all morphisms over k. Irreducibility over an algebraic closure is not required. In `Schemes/Varieties.lean` the predicates `IsProjectiveVariety` and `IsQuasiProjectiveVariety` ask only for an immersion into projective space over a commutative ring and do not ask for integrality: rename them `IsProjectiveScheme` and `IsQuasiProjectiveScheme`, change every use, and prove that an integral projective scheme over a field is a variety. In `AlgebraicGeometry/ClassicalVariety.lean` change only the module text: `AffineVariety` there is the classical notion of an irreducible closed subset of kⁿ, and it is not a second owner of varieties. *(after: T002)*
  - Acceptance: `just test-file LeanCategories/Schemes/Variety.lean` passes, `grep -rn "IsProjectiveVariety\|IsQuasiProjectiveVariety" LeanCategories` finds nothing, and `just test-commit` passes for the files that used the old names.

### U05 (T501) — 3h [standard]
Paths: LeanCategories/Schemes/Variety.lean, LeanCategories/Schemes/VarietyTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T501 In `Schemes/Variety.lean` define `varietyDim X : WithBot ℕ∞ := topologicalKrullDim X.left` and, for d : ℕ, the category `ProperVarietyCat k d`: the full subcategory of `VarietyCat k` of the X with `IsProper X.hom` and `varietyDim X = d`. Define the abbreviations `CurveCat k := ProperVarietyCat k 1` and `SurfaceCat k := ProperVarietyCat k 2`; no other declaration defines curves or surfaces. Prove that isomorphic varieties have equal dimension, and that for a nonempty affine open Spec A of X one has `varietyDim X = ringKrullDim A`; the second statement needs X of finite type over a field and is false for a general integral scheme, for instance for the spectrum of a discrete valuation ring and its generic point. *(after: T003)*
  - Acceptance: `just test-file LeanCategories/Schemes/VarietyTests.lean` passes with the test that Spec k is a variety of dimension 0 and with the counterexample: ℤ_(2) has Krull dimension 1 and its open point Spec ℚ has dimension 0.

### U06 (T502) — 4h [standard]
Paths: LeanCategories/Schemes/VarietyTests.lean, LeanCategories/Schemes/Variety.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T502 Prove `projectiveSpace_varietyDim : varietyDim (Over.mk (projectiveSpaceToSpecData k n)) = n`, where `projectiveSpaceToSpecData k n : ProjectiveSpace k n ⟶ Spec (.of k)` is the present structure morphism of `Schemes/QuasiBiellipticSurfaceData.lean`, from the affine chart Spec k[x₁,…,xₙ] and `MvPolynomial.ringKrullDim_of_isNoetherianRing`, and prove that `ProjectiveSpace k n` is integral, separated and proper over k, using Mathlib's properness of `Proj` and `relativeProjIsoProj`. Add the refusal: k[x]/(x²) has the nonzero nilpotent class of x, so its spectrum is not integral. *(after: T501)*
  - Acceptance: `just test-file LeanCategories/Schemes/VarietyTests.lean` passes. It contains ℙ¹_k as an object of `CurveCat k`, ℙ²_k as an object of `SurfaceCat k`, and `¬ IsVariety k (Spec k[x]/(x²))`.

## Milestone v3.96: Reflexive sheaves, divisor classes, canonical sheaves and demi-normal schemes
- **Deliverable:** reflexive powers, the class group of projective space, ℚ-divisors with their index, the canonical sheaf and demi-normal schemes with their conductor
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean and LeanCategories/AlgebraicGeometry/Pairs/DemiNormalTests.lean: the ideal of a ruling of the quadric cone is reflexive with trivial second reflexive power, the cross xy = 0 is demi-normal and the cusp is not`
- **Acceptance:** `just test-push`
- **Budget:** 33h

### U07 (T004) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Modules/Reflexive.lean, LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T004 New file `AlgebraicGeometry/Modules/Reflexive.lean`. On a locally Noetherian scheme X use the coherent sheaves `CoherentModuleCat` of `Schemes/Coherent.lean` and the dual F^∨ = Hom(F, 𝒪_X) of `AlgebraicGeometry/Modules/Dual.lean`. Define the natural evaluation map `toDoubleDual F : F ⟶ F^∨∨` and `IsReflexive F : Prop := IsIso (toDoubleDual F)`, so the reflexive sheaves are the isomorphism locus of a natural transformation. Prove that locally free sheaves of finite rank are reflexive, that F^∨ is reflexive for every coherent F when X is integral, and that on Spec A the condition agrees with bijectivity of M → Hom(Hom(M,A),A) for a finitely generated A-module M. Input: the generated declarations of `quasicoherent-sheaves.reflexive` and `quasicoherent-sheaves.sheaf-hom-and-ext`. *(after: T002)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean` passes: 𝒪_X is reflexive, and the ideal (x,y) of k[x,y] is not reflexive because its double dual is k[x,y].

### U08 (T503) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Modules/Reflexive.lean, LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T503 For F coherent of rank one on a normal integral locally Noetherian scheme define `reflexivePower F m` for m : ℤ by (F^{⊗m})^∨∨ for m ≥ 0 and (F^{⊗(−m)})^∨ for m < 0. Prove reflexivePower F 0 ≅ 𝒪, reflexivePower F 1 ≅ F for reflexive F, the canonical isomorphism (reflexivePower F a ⊗ reflexivePower F b)^∨∨ ≅ reflexivePower F (a+b), and F^{⊗m} ≅ reflexivePower F m for invertible F. The declaration is the one that `divisors-line-bundles.reflexive-power` names; add the comparison 𝒪(D)^{[m]} ≅ 𝒪(mD) for a Weil divisor D. *(after: T004)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean` passes with the four isomorphisms applied to 𝒪(1) on ℙ¹_k.

### U09 (T504) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T504 Add the quadric cone as the separating test. Let A = k[x,y,z]/(xz − y²) and I = (x,y). Prove that A is a normal domain, that I is reflexive and is not principal, that I² = x·(x,y,z), and that the second reflexive power of I is xA ≅ A. The ordinary square I² is not reflexive, so the test separates tensor powers from reflexive powers. *(after: T503)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean` passes with the four statements about (x,y) in k[x,y,z]/(xz − y²).

### U10 (T005) — 4h [standard]
Paths: LeanCategories/Schemes/WeilDivisorClassGroupData.lean, LeanCategories/Schemes/WeilDivisorClassGroupTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T005 Work with the Weil divisors, principal divisors and class group that the generated tasks `divisors-line-bundles.weil`, `.cartier` and `.cartier-to-weil` place in `Schemes/Divisors.lean` and `Schemes/WeilDivisorClassGroupData.lean`; add no second definition. Their domain is a Noetherian integral separated scheme regular in codimension one. Prove `classGroup_projectiveSpace : Cl(ℙⁿ_k) ≃+ ℤ` for n ≥ 1: the degree of a prime divisor is the degree of its homogeneous equation, a rational function has degree 0, and a divisor of degree 0 is principal. The hypothesis n ≥ 1 is necessary: ℙ⁰_k is a point and its class group is 0. *(after: T502)*
  - Acceptance: `just test-file LeanCategories/Schemes/WeilDivisorClassGroupTests.lean` passes: a hyperplane of ℙ²_k has class 1, a smooth conic has class 2, and Cl(ℙ⁰_k) is trivial.

### U11 (T505) — 3h [standard]
Paths: LeanCategories/Schemes/RationalDivisor.lean, LeanCategories/Schemes/RationalDivisorTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T505 Use the ℚ-divisors Div(X) ⊗ ℚ of `divisors-line-bundles.q-divisor`, represented by finitely supported functions from prime divisors to ℚ. In the new file `Schemes/RationalDivisor.lean` prove for X Noetherian normal integral and separated: `IsQCartier D` holds exactly when mD is an integral Cartier divisor for some m ≥ 1; the set of all such integers m is a subgroup of ℤ, so its positive generator `cartierIndex D` divides every such m; pullback of ℚ-Cartier divisors along a dominant morphism of normal integral schemes is defined by f^*D = (1/m) f^*(mD), is independent of m and is ℚ-linear. *(after: T005)*
  - Acceptance: `just test-file LeanCategories/Schemes/RationalDivisorTests.lean` passes: on the quadric cone xz = y² the ruling x = y = 0 has Cartier index 2.

### U12 (T506) — 4h [standard]
Paths: LeanCategories/Schemes/CanonicalSheaf.lean, LeanCategories/Schemes/CanonicalSheafTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T506 New file `Schemes/CanonicalSheaf.lean`. For a scheme X, separated, of finite type and equidimensional of dimension n over k, let ω_X be the sheaf H^{−n} of the normalized dualizing complex of `quasicoherent-sheaves.dualizing`. For X normal and k perfect prove `canonicalSheafIso : ω_X ≅ (Ωⁿ_{X/k})^∨∨`, by the comparison on the smooth locus, whose complement has codimension at least 2, and by reflexivity of both sides. For X normal define the canonical class K_X in Cl(X) as the class of the divisor of a nonzero rational section of ω_X, and prove that it does not depend on the section. *(after: T503, T505)*
  - Acceptance: `just test-file LeanCategories/Schemes/CanonicalSheafTests.lean` passes: K of ℙ²_k has degree −3 and K of ℙ¹_k has degree −2.

### U13 (T507) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/DemiNormal.lean, LeanCategories/AlgebraicGeometry/Pairs/DemiNormalTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T507 New file `AlgebraicGeometry/Pairs/DemiNormal.lean`. Define `depth` of a Noetherian local ring as the largest length of a regular sequence in its maximal ideal, `IsSTwo X` as depth 𝒪_{X,x} ≥ min(2, dim 𝒪_{X,x}) for every point x, and `IsNodeRing R`: R ≅ S/(f) with S a regular local ring of dimension 2, f ∈ 𝔪² and f mod 𝔪³ not of the form c·ℓ² with c in the residue field and ℓ ∈ 𝔪/𝔪² (FOUNDATIONS Definition 62.3a; without c the ring ℝ[x,y]/(x²) = ℝ[x,y]/(−x²), localized at the origin, would be a node). Define `IsDemiNormal X` for locally Noetherian X as `IsSTwo X` together with: each local ring of dimension 0 is a field, and each local ring of dimension 1 is regular or satisfies `IsNodeRing`. The condition in dimension 0 excludes Spec k[x]/(x²), which is S₂ and has no point of codimension 1. Prove that a normal locally Noetherian scheme is demi-normal and that a demi-normal scheme is reduced. The condition on f mod 𝔪³ is needed: it excludes the cusp, for which f mod 𝔪³ is a square. *(after: T001)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/DemiNormal.lean` passes with the two implications.

### U14 (T508) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Conductor.lean, LeanCategories/AlgebraicGeometry/Pairs/ConductorTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T508 New file `AlgebraicGeometry/Pairs/Conductor.lean`. For X demi-normal, separated and of finite type over k with normalization π : X^ν → X (Mathlib `AlgebraicGeometry/Normalization.lean`), define the conductor ideal Hom_{𝒪_X}(π_*𝒪_{X^ν}, 𝒪_X), the conductor subschemes D ⊂ X and D^ν ⊂ X^ν, and prove that D^ν is a reduced divisor. The proof is local at the nodes, where the conductor is the maximal ideal. Define the isomorphism ω_{X^ν}(D^ν) ≅ (π^*ω_X)^∨∨ and prove it over the locus where X is regular or a node; both sides are reflexive and the complement has codimension at least 2. *(after: T506, T507)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/ConductorTests.lean` passes: for the cross k[x,y]/(xy) the normalization is k[x] × k[y], the conductor ideal is (x,y), and D^ν consists of the two origins.

### U15 (T509) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/DemiNormalTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T509 Add the separating examples. (a) k[x,y]/(xy) is demi-normal. (b) k[x,y]/(y² − x³) is not demi-normal: it satisfies S₂, and y² − x³ is congruent to y² modulo 𝔪³. (c) Two planes that meet in one point, k[x,y,z,w]/((x,y) ∩ (z,w)), are regular in codimension 1 and are not demi-normal, because the local ring at the origin has dimension 2 and depth 1. Characteristic 2 is allowed in (a), since xy is not a square of a linear form there. *(after: T507)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/DemiNormalTests.lean` passes with (a), (b) and (c).

## Milestone v3.97: Blowups, cyclic covers, finite quotients and the resolution of the A₁ singularity
- **Deliverable:** the blowup with its universal property, cyclic covers with theirs, quotients by finite groups with theirs, and minimal resolutions with their minimality condition
- **Inspect:** `open LeanCategories/AlgebraicGeometry/BlowupTests.lean and LeanCategories/AlgebraicGeometry/CoversTests.lean`
- **Acceptance:** `just test-push`
- **Budget:** 39h

### U16 (T006) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Blowup.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T006 New file `AlgebraicGeometry/Blowup.lean`. For a scheme X and an ideal sheaf I : X.IdealSheafData with closed subscheme Z, define the Rees algebra ⊕_{m≥0} Iᵐ as a quasi-coherent graded 𝒪_X-algebra from Mathlib `reesAlgebra` on affine opens, and `blowup X I := relativeProj` of it with the projection `blowupMap : blowup X I ⟶ X` from `AlgebraicGeometry/RelativeProj/`. The construction assumes I of finite type, because then the Rees algebra is generated by finitely many elements of degree 1 over each affine open. Prove that blowupMap is an isomorphism over the complement of Z and that the blowup of an affine scheme Spec A is Proj of the Rees algebra of the ideal. *(after: T002)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Blowup.lean` passes with the three declarations `blowup`, `blowupMap` and `blowupMap_isIso_over_compl`.

### U17 (T510) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Blowup.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T510 Prove the universal property. Define the inverse image ideal I·𝒪_T for g : T → X and `IsEffectiveCartierIdeal J`: J is locally generated by one nonzerodivisor. Prove that I·𝒪 of the blowup is an effective Cartier ideal, and `blowup_universal`: a morphism g : T → X for which I·𝒪_T is an effective Cartier ideal factors through blowupMap by a unique morphism. State the consequences: the blowup of an effective Cartier divisor is an isomorphism, and the factorization is natural in T. The statement is about schemes T for which the ideal becomes Cartier and not about all T: the identity of 𝔸² does not factor through the blowup of the origin. *(after: T006)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Blowup.lean` passes with `blowup_universal`.

### U18 (T511) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/BlowupTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T511 Test the blowup of 𝔸²_k at the origin. Prove that it is covered by the two charts Spec k[x, y/x] and Spec k[y, x/y], that it is an integral regular scheme of dimension 2, that the exceptional divisor is isomorphic to ℙ¹_k, and apply `blowup_universal` to the map Spec k[s,t] → 𝔸², x = s, y = st, for which the ideal (x,y) pulls back to (s). *(after: T510)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/BlowupTests.lean` passes, including the statement that the identity of 𝔸²_k has no factorization.

### U19 (T007) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Covers.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T007 New file `AlgebraicGeometry/Covers.lean`. A root datum on X is a triple (L, s, m) with m ≥ 1, L invertible and s a global section of L^{⊗m}. Its governing algebra is A = ⊕_{i=0}^{m−1} L^{⊗(−i)} with the product L^{−i} ⊗ L^{−j} → L^{−(i+j)} for i+j < m, followed by multiplication by s : L^{−m} → 𝒪_X for i+j ≥ m. Prove associativity and commutativity, and define `cyclicCover X L s m := relativeSpec A` with its projection to X from `AlgebraicGeometry/RelativeSpec/`. Prove that the projection is finite and flat of degree m. This is the object that `divisors-line-bundles.cyclic-cover` names. *(after: T006, T503)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Covers.lean` passes with `cyclicCover`, `cyclicCover_isFinite` and `cyclicCover_flat`.

### U20 (T512) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Covers.lean, LeanCategories/AlgebraicGeometry/CoversTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T512 Prove the universal property of the cyclic cover: for g : T → X the morphisms T → cyclicCover X L s m over X are in natural bijection with the sections t of g^*L with t^{⊗m} = g^*s. Deduce the action of the group scheme μ_m over X by t ↦ ζt. Prove étaleness of the cover over the open set where s is invertible, under the hypothesis that m is invertible on X; the hypothesis is needed because in characteristic p the cover t^p = s is purely inseparable. *(after: T007)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/CoversTests.lean` passes: for X = Spec k, L = 𝒪 and s = 1 the cover is μ_m, Spec k[t]/(t^m − 1).

### U21 (T513) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/FiniteQuotient.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T513 New file `AlgebraicGeometry/FiniteQuotient.lean`, affine case. Let a finite group G act on a commutative ring A (`MulSemiringAction G A`). Define `affineQuotient A G := Spec (A^G)` with the map q : Spec A → Spec A^G and the action. Prove: A is integral over A^G; the fibres of q are the G-orbits; the topology of the target is the quotient topology; 𝒪_{Spec A^G} = (q_*𝒪_{Spec A})^G; and q is universal among G-invariant morphisms from Spec A to schemes. *(after: T002)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/FiniteQuotient.lean` passes with `affineQuotient_universal`.

### U22 (T514) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/FiniteQuotient.lean, LeanCategories/AlgebraicGeometry/FiniteQuotientTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T514 Extend to schemes. For a finite group G acting on a scheme X such that each orbit lies in an affine open subset, prove that X is covered by G-stable affine opens, glue the affine quotients and define `finiteQuotient X G` with the action retained as data, and prove the universal property for all G-invariant morphisms to schemes. The hypothesis on orbits holds for quasi-projective X over an affine base and cannot be dropped: for Hironaka's involution the quotient is an algebraic space and not a scheme. *(after: T513)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/FiniteQuotientTests.lean` passes: for char k ≠ 2 the quotient of 𝔸²_k by (x,y) ↦ (−x,−y) is Spec k[a,b,c]/(ac − b²) with a = x², b = xy, c = y².

### U23 (T515) — 4h [standard]
Paths: LeanCategories/Schemes/MinimalResolution.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T515 New file `Schemes/MinimalResolution.lean`. For a normal surface X over an algebraically closed field define `Resolution X`: a proper birational morphism f : Y → X with Y regular. Define `IsMinimalResolution f`: for each integral proper curve E ⊂ Y contracted by f the intersection number K_Y·E is at least 0. By adjunction a contracted curve with K_Y·E < 0 and E² < 0 is a smooth rational curve with E² = −1, so the condition says that Y has no contractible (−1)-curve over X; prove this implication from the adjunction formula of `divisors-line-bundles.intersection-number`, with negativity of E² as a hypothesis. A rational double point is recorded as a normal surface point with a resolution f for which K_Y ~ f^*K_X near the fibre. *(after: T506)*
  - Acceptance: `just test-file LeanCategories/Schemes/MinimalResolution.lean` passes with `Resolution`, `IsMinimalResolution` and the (−1)-curve criterion.

### U24 (T516) — 4h [standard]
Paths: LeanCategories/Schemes/MinimalResolutionTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T516 Resolve the A₁ singularity X = Spec k[x,y,z]/(xz − y²), k algebraically closed. Prove that the blowup Y of the origin is covered by Spec k[x,t] with y = xt, z = xt² and Spec k[z,u] with y = zu, x = zu², that Y is regular, that the exceptional curve C is isomorphic to ℙ¹_k with normal bundle 𝒪(−2), hence C² = −2, that K_Y·C = 0, and that Y → X is a minimal resolution. The form dx∧dy/x generates ω_X and pulls back to dx∧dt on the first chart, so K_Y = f^*K_X. *(after: T515, T511, T514)*
  - Acceptance: `just test-file LeanCategories/Schemes/MinimalResolutionTests.lean` passes with C² = −2, K_Y·C = 0 and `IsMinimalResolution`.

### U25 (T517) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Covers.lean, LeanCategories/AlgebraicGeometry/CoversTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T517 Define the two loci of the arrow category of schemes: `coverProperty := @IsFinite ⊓ @Flat` and `familyProperty := @Flat ⊓ @IsProper`, with stability under composition and base change from T002, and the property subcategories of the arrow category. Prove coverProperty ≤ familyProperty. Test: on ℙ¹_k with coordinates x₀, x₁, L = 𝒪(1), m = 2 and s = x₀x₁, the cyclic cover is isomorphic to ℙ¹_k with projection [u:v] ↦ [u²:v²]. For char k ≠ 2 it is étale exactly outside the two points 0 and ∞. *(after: T512, T500)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/CoversTests.lean` passes with the isomorphism and, for char k ≠ 2, with the branch locus {0, ∞}.

## Milestone v3.98: Categories fibred in groupoids and fppf stacks
- **Deliverable:** fibred categories over schemes, descent data, fppf stacks, 2-fibre products with inertia, and the theorem that quasi-coherent sheaves form a stack
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Stacks/DescentTests.lean and read the instance that quasi-coherent sheaves satisfy fppf descent`
- **Acceptance:** `just test-push`
- **Budget:** 24h

### U26 (T008) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Basic.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T008 New file `AlgebraicGeometry/Stacks/Basic.lean`. Define `FibredInGroupoids S` as the pseudofunctors F : LocallyDiscrete (Over S)ᵒᵖ ⥤ᵖ Cat with `IsGroupoid (F.obj U)` for all U; its 1-morphisms are `Pseudofunctor.StrongTrans` and its 2-morphisms are the modifications. Prove for the projection p of Mathlib's `Pseudofunctor.CoGrothendieck F` that p is fibred (`Functor.IsFibered`) and that every arrow of the total category is cartesian. This is the condition of FOUNDATIONS Def. 31.2. *(after: T002)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Basic.lean` passes with `FibredInGroupoids` and `coGrothendieck_allCartesian`.

### U27 (T518) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Cleavage.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T518 New file `AlgebraicGeometry/Stacks/Cleavage.lean`. For a functor p : 𝒳 ⥤ Over S that is fibred with every arrow cartesian, construct from a chosen cleavage (`CategoryTheory/Cleavage.lean`) the pseudofunctor U ↦ 𝒳_U with values in groupoids, and prove that its `CoGrothendieck` category is equivalent to 𝒳 over `Over S`. Two cleavages give equivalent pseudofunctors; state the equivalence as a declaration. The pullback functors compose up to the chosen isomorphisms and are not strictly functorial. *(after: T008)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Cleavage.lean` passes with the equivalence over `Over S`.

### U28 (T519) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Fppf.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T519 New file `AlgebraicGeometry/Stacks/Fppf.lean`. Define `fppfOver S := S.overGrothendieckTopology (@Flat ⊓ @LocallyOfFinitePresentation)`. Define `FppfPrestack S` and `FppfStack S` as the objects of `FibredInGroupoids S` with `IsPrestack`, respectively `IsStack`, for this topology. For a presheaf of sets P on Over S define the pseudofunctor with discrete values and prove that it is a stack exactly when P is a sheaf. Deduce the fully faithful embedding of fppf sheaves of sets in stacks: morphisms between two such stacks form a discrete category equivalent to the set of sheaf morphisms. *(after: T518)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Fppf.lean` passes with `FppfStack`, `sheaf_isStack_iff` and the full faithfulness statement.

### U29 (T520) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/FibreProduct.lean, LeanCategories/AlgebraicGeometry/Stacks/FibreProductTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T520 New file `AlgebraicGeometry/Stacks/FibreProduct.lean`. For 1-morphisms F : 𝒳 → 𝒵 and G : 𝒴 → 𝒵 in `FibredInGroupoids S` define the 2-fibre product whose value at T is Mathlib's `Limits.CategoricalPullback` of F_T and G_T: triples (x, y, α : F x ≅ G y). Prove its universal property up to a unique 2-isomorphism, and that it is a stack when 𝒳, 𝒴 and 𝒵 are. Define the diagonal Δ : 𝒳 → 𝒳 × 𝒳 and the inertia I𝒳 = 𝒳 ×_{𝒳×𝒳} 𝒳, and prove that I𝒳(T) is equivalent to the groupoid of pairs (x, g) with g an automorphism of x. *(after: T519)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/FibreProductTests.lean` passes: for a stack of sets the inertia is equivalent to the stack itself.

### U30 (T521) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/ModuleDescent.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T521 New file `AlgebraicGeometry/Stacks/ModuleDescent.lean`, affine part. For a faithfully flat ring map A → B prove that A-modules are equivalent to B-modules N with an isomorphism N ⊗_A B ≅ B ⊗_A N that satisfies the cocycle condition, through Mathlib's `Pseudofunctor.DescentDataAsCoalgebra` and the comparison `025.faithfully-flat-descent` of the module interface; the inverse functor takes the equalizer {n : φ(n ⊗ 1) = 1 ⊗ n}. *(after: T519)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/ModuleDescent.lean` passes with the equivalence for every faithfully flat A → B.

### U31 (T522) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/ModuleDescent.lean, LeanCategories/AlgebraicGeometry/Stacks/DescentTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T522 Define the pseudofunctor QCoh of quasi-coherent modules on Over S with pullback of modules (Mathlib `AlgebraicGeometry/Modules/Sheaf.lean`) and prove `QCoh.IsStack (fppfOver S)`: Zariski descent of modules, reduction of an fppf covering of an affine scheme to a finite covering by affine schemes, and T521. Take the core in each fibre to obtain an object of `FppfStack S`. All finite presentation hypotheses of the covering are used only to make the image open; the module statement needs only faithful flatness. *(after: T521)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/DescentTests.lean` passes: QCoh is a stack for `fppfOver S`, and a line bundle on ℙ¹_k is obtained from its transition unit on the two standard charts.

## Milestone v3.99: Algebraic spaces, algebraic stacks and Deligne–Mumford stacks
- **Deliverable:** the four categories of geometric objects over a base and the fully faithful chain between them
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Stacks/AlgebraicTests.lean and read the chain from schemes to algebraic stacks`
- **Acceptance:** `just test-push`
- **Budget:** 19h

### U32 (T009) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/AlgebraicSpace.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T009 New file `AlgebraicGeometry/Stacks/AlgebraicSpace.lean`. Define for a presheaf morphism f : F ⟶ G on Over S representability by schemes with Mathlib's `Functor.relativelyRepresentable` for the Yoneda embedding, and for a property P of scheme morphisms stable under base change the property that f is representable and each base change to a scheme has P. Define `IsAlgebraicSpace F`: F is a sheaf for `fppfOver S`, its diagonal F → F × F is representable by schemes, and there are a scheme U over S and a morphism U → F that is representable, étale and surjective (FOUNDATIONS Def. 33.2). Define `AlgebraicSpaceCat S` as the full subcategory of fppf sheaves. *(after: T519)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/AlgebraicSpace.lean` passes with `IsAlgebraicSpace` and `AlgebraicSpaceCat`.

### U33 (T523) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/AlgebraicSpace.lean, LeanCategories/AlgebraicGeometry/Stacks/AlgebraicTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T523 Prove that the functor of points of a scheme over S is an fppf sheaf (Mathlib states that the fppf topology is subcanonical through its fpqc topology), that it is an algebraic space with the identity as étale atlas, and that `Over S ⥤ AlgebraicSpaceCat S` is fully faithful by the Yoneda lemma. No converse is stated: an algebraic space need not be a scheme. *(after: T009)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/AlgebraicTests.lean` passes: 𝔸¹_S is an algebraic space, and morphisms 𝔸¹_S → 𝔾_{m,S} of algebraic spaces agree with morphisms of schemes.

### U34 (T524) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Representable.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T524 New file `AlgebraicGeometry/Stacks/Representable.lean`. For a 1-morphism f : 𝒳 → 𝒴 of fppf stacks define `RepresentableBySpaces f`: for each scheme T and T → 𝒴 the 2-fibre product 𝒳 ×_𝒴 T is equivalent to an algebraic space, and `RepresentableBySchemes f` in the same way with schemes. For P stable under base change and local for the étale topology on the source or fppf local on the target, as Smooth, Etale, Surjective, Flat, IsProper and IsSeparated are for the forms used here, define `HasProperty P f` by the base changes (FOUNDATIONS Def. 32.2). Prove stability under composition and base change, and that Δ_𝒳 is representable exactly when Isom_T(x,y) is an algebraic space for all T and all x, y in 𝒳(T). *(after: T523, T520)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Representable.lean` passes with the Isom criterion for the diagonal.

### U35 (T525) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Algebraic.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T525 New file `AlgebraicGeometry/Stacks/Algebraic.lean`. Define an atlas of a stack 𝒳 as a scheme U with a 1-morphism U → 𝒳 that is representable by algebraic spaces, smooth and surjective. Define `IsAlgebraicStack 𝒳`: the diagonal is representable by algebraic spaces and an atlas exists (FOUNDATIONS Def. 33.3). Define `IsDeligneMumford 𝒳`: an algebraic stack with an étale surjective atlas (Def. 33.4). Define the full sub-2-categories of `FppfStack S`. The constructor of an algebraic stack takes the diagonal and the atlas and concludes nothing about étale atlases, properness or separatedness. *(after: T524)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Algebraic.lean` passes with both predicates and the two full sub-2-categories.

### U36 (T526) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Algebraic.lean, LeanCategories/AlgebraicGeometry/Stacks/AlgebraicTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T526 Prove the fully faithful chain Sch/S → AlgSp/S → DM/S → AlgSt/S. An algebraic space is a stack with discrete fibres by T519; its diagonal is representable by schemes and its étale atlas is an atlas; hence it is a Deligne–Mumford stack. The last inclusion is full by definition. Prove that the composite sends U to its representable stack and the 2-Yoneda equivalence Hom(U, 𝒳) ≃ 𝒳(U) (FOUNDATIONS Thm. 31.7). *(after: T525)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/AlgebraicTests.lean` passes with the three functors, their full faithfulness and the 2-Yoneda equivalence at 𝔸¹_S.

## Milestone v3.100: Torsors, classifying stacks, quotient stacks and moduli spaces
- **Deliverable:** torsors under affine group schemes, the stacks BG and [X/G] with proved descent, and fine and coarse moduli of a moduli problem
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Stacks/QuotientTests.lean and LeanCategories/AlgebraicGeometry/Stacks/ModuliTests.lean`
- **Acceptance:** `just test-push`
- **Budget:** 38h

### U37 (T010) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Torsor.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T010 New file `AlgebraicGeometry/Stacks/Torsor.lean`. Let G be a group scheme over S (`GrpObj` in Over S) that is affine, flat and locally of finite presentation over S. For a scheme T over S define `GTorsor G T`: a scheme P over T with a right action of G_T (`ModObj`) such that there is an fppf covering {T_i → T} over which P is equivariantly isomorphic to G. Equivalent form to prove: P → T is an fppf covering and the map P ×_S G → P ×_T P, (p,g) ↦ (p, pg), is an isomorphism. Affineness of G is used so that an fppf locally trivial sheaf with G-action is a scheme. *(after: T522)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Torsor.lean` passes with `GTorsor` and the equivalence of the two forms.

### U38 (T527) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Torsor.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T527 Prove that each equivariant morphism of G-torsors over T is an isomorphism, so the torsors over T form a groupoid; define the pullback of torsors and the pseudofunctor BG in `FibredInGroupoids S`. Prove that a torsor is trivial exactly when P → T has a section, and that the automorphism group of the trivial torsor over T is G(T). *(after: T010)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Torsor.lean` passes with `BG` and `autTrivialTorsor : Aut (trivial T) ≃* G(T)`.

### U39 (T528) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Torsor.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T528 Prove `BG.IsStack (fppfOver S)`. Morphisms glue because they are morphisms of affine schemes over T. For objects: a descent datum of torsors gives a descent datum of quasi-coherent algebras, since P → T is affine; it is effective by T522 applied to the algebra and its multiplication; the action descends by gluing of morphisms, and local triviality is local. *(after: T527)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Torsor.lean` passes with the instance that BG is an fppf stack.

### U40 (T529) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Quotient.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T529 New file `AlgebraicGeometry/Stacks/Quotient.lean`. For a scheme X over S with a right action of G define the stack [X/G] with value at T the groupoid of pairs of a G-torsor P → T and an equivariant morphism φ : P → X over S, with the isomorphisms of torsors compatible with φ. Define the pullback, the morphism X → [X/G] given by the trivial torsor X × G and the action, and the forgetful morphism [X/G] → BG. By definition BG = [S/G] for the trivial action on S. *(after: T528)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Quotient.lean` passes with `quotientStack X G`, the atlas map and the equivalence [S/G] ≃ BG.

### U41 (T530) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Quotient.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T530 Prove that [X/G] is an fppf stack: descend the torsor by T528 and the equivariant morphism φ by the sheaf property of Hom(−, X). Prove that the 2-fibre product T ×_{[X/G]} X for an object (P, φ) over T is P, so X → [X/G] is a G-torsor. *(after: T529)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Quotient.lean` passes with the stack instance for `quotientStack X G` and the fibre product statement.

### U42 (T531) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Quotient.lean, LeanCategories/AlgebraicGeometry/Stacks/QuotientTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T531 Define the coarse orbit sheaf |X/G| as the fppf sheafification of T ↦ X(T)/G(T) and the morphism [X/G] → |X/G|. Prove that it is an equivalence onto the stack of that sheaf when G acts freely, that is when X × G → X × X is a monomorphism. For a nonfree action it is not an equivalence: it forgets the stabilizers. Test: for a finite group G the constant group scheme over Spec k is affine and étale, [Spec k/G] is BG, and its coarse orbit sheaf is Spec k. *(after: T530)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/QuotientTests.lean` passes with [Spec k/G] ≃ BG, the coarse orbit sheaf Spec k and, for G nontrivial, the statement that [Spec k/G] → Spec k is not an equivalence.

### U43 (T532) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/TorsorTransport.lean, LeanCategories/AlgebraicGeometry/Stacks/TorsorTransportTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T532 New file `AlgebraicGeometry/Stacks/TorsorTransport.lean`: transport and inverse comparisons of torsors. For a homomorphism u : G → H of affine flat group schemes of finite presentation define the contracted product P ×^G H = [(P × H)/G] as an H-torsor (the action is free, and the quotient is a scheme by descent from the trivialization of P), its functoriality in P and the composition isomorphism for G → H → K. Define the inverse comparison from right torsors to left torsors by the inverse of G, P ↦ P^op, with P^op^op ≅ P, and for two G-torsors P, Q the isomorphism of Isom_G(P,Q) with Isom_G(Q,P) by inversion. All statements are natural in T. *(after: T531)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/TorsorTransportTests.lean` passes: the transport along G → 1 is the trivial torsor, and along the identity it is isomorphic to P.

### U44 (T011) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Moduli.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T011 New file `AlgebraicGeometry/Stacks/Moduli.lean`. A moduli problem over S is an object ℳ of `FibredInGroupoids S`. Define a fine moduli scheme: a scheme X over S with an equivalence X ≃ ℳ, that is an object u in ℳ(X) such that each object x in ℳ(T) is isomorphic to f^*u for a unique pair of f : T → X and isomorphism. Prove that a moduli problem with a fine moduli scheme has only trivial automorphisms, and that the fine moduli scheme is unique up to a unique isomorphism compatible with u. *(after: T526, T531)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Moduli.lean` passes with `FineModuli` and `FineModuli.aut_trivial`.

### U45 (T533) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/Moduli.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T533 Define a coarse moduli space of a stack ℳ: an algebraic space M over S with a morphism ℳ → M that is initial among morphisms from ℳ to algebraic spaces and is bijective from isomorphism classes of ℳ(Spec K) to M(Spec K) for each algebraically closed field K over S. Prove uniqueness up to a unique isomorphism. The type of M is `AlgebraicSpaceCat S`; no instance or coercion makes M a scheme or a variety, and the existence of M is not claimed. *(after: T011)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/Moduli.lean` passes with `CoarseModuli` and its uniqueness.

### U46 (T534) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/ModuliTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T534 Test with the moduli problem of G-torsors over Spec k for a finite group G. Prove that it is the stack BG; that for G ≠ 1 it has no fine moduli scheme, because the trivial torsor over Spec k has the automorphism group G; and that Spec k is a coarse moduli space of BG: a morphism BG → M to an algebraic space composed with Spec k → BG is a point that determines the morphism by descent, and over an algebraically closed field each G-torsor is trivial. *(after: T533)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/ModuliTests.lean` passes with the three statements.

## Milestone v3.101: Square-zero extensions and the cotangent complex of a ring map
- **Deliverable:** square-zero extensions with their classification, the cotangent complex of a ring map, its comparison with Mathlib and its transitivity triangle
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Deformation/CotangentComplexTests.lean`
- **Acceptance:** `just test-push`
- **Budget:** 28h

### U47 (T012) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/SquareZero.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T012 New file `AlgebraicGeometry/Deformation/SquareZero.lean`. For a ring map R → A of commutative rings and an A-module M define a square-zero extension of A by M over R: an R-algebra A', a surjective R-algebra map A' → A and an isomorphism of its kernel I with M as A-modules, where I² = 0. Define the category with fixed A and M, prove that it is a groupoid (five lemma), and define the set Exal_R(A,M) of isomorphism classes with its A-module structure by Baer sum, functorial in M by pushout and in A by pullback. The file `CategoryTheory/Deformation.lean` concerns deformations of functors in homotopical categories and is not used here. *(after: T001)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/SquareZero.lean` passes with `SquareZeroExtension`, the groupoid instance and `Exal`.

### U48 (T535) — 2h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/SquareZeroTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T535 Test square-zero extensions. The trivial extension is Mathlib's `TrivSqZeroExt A M` and its class is 0. For R = ℤ, A = ℤ/2 and M = ℤ/2 the extension ℤ/4 → ℤ/2 is not isomorphic to the trivial extension, because 2 ≠ 0 in ℤ/4 while 2 = 0 in the trivial extension. *(after: T012)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/SquareZeroTests.lean` passes with both statements.

### U49 (T536) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/SquareZero.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T536 Prove the lifting statement for rings. Let A' → A be a square-zero extension with kernel M over R and x : B → A an R-algebra map. The set of R-algebra lifts B → A' is empty or a torsor under Der_R(B, M), by Mathlib's `derivationToSquareZeroEquivLift`; and a lift exists exactly when the pullback extension x^*A' of B is split. The action of a derivation is addition. *(after: T012)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/SquareZero.lean` passes with `lifts_torsor` and `lift_iff_pullback_split`.

### U50 (T537) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/StandardResolution.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T537 New file `AlgebraicGeometry/Deformation/StandardResolution.lean`. For R → A define the standard simplicial resolution P_•: P_0 = R[A], P_{n+1} = R[P_n], the simplicial R-algebra of the comonad of the adjunction between commutative R-algebras and sets, with its augmentation P_• → A. Prove that the augmentation is a homotopy equivalence of simplicial sets by the extra degeneracy (Mathlib `AlgebraicTopology/ExtraDegeneracy.lean`) and that each P_n is a polynomial algebra. *(after: T012)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/StandardResolution.lean` passes with the extra degeneracy.

### U51 (T538) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/CotangentComplex.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T538 New file `AlgebraicGeometry/Deformation/CotangentComplex.lean`. Define L_{A/R} as the chain complex of A-modules associated to the simplicial module Ω_{P_n/R} ⊗_{P_n} A of the standard resolution, as an object of the derived category of A-modules with functoriality in the square of ring maps. Prove H₀(L_{A/R}) ≅ Ω_{A/R}, that L_{A/R} → Ω_{A/R}[0] is a quasi-isomorphism when A is a polynomial algebra over R, and the natural isomorphism Hom_{D(A)}(L_{A/R}, M) ≅ Der_R(A, M). *(after: T537)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/CotangentComplex.lean` passes with the three statements.

### U52 (T539) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/CotangentComplex.lean, LeanCategories/AlgebraicGeometry/Deformation/CotangentComplexTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T539 Compare with Mathlib's ring-level model. For an extension A = P/I with P polynomial over R prove that the truncation of L_{A/R} in homological degrees 0 and 1 is quasi-isomorphic to [I/I² → Ω_{P/R} ⊗_P A], hence H₁(L_{A/R}) ≅ `Algebra.H1Cotangent R A`. H1Cotangent is a homology module and not an Ext group; the module text says so. Deduce Ext¹_A(L_{A/R}, M) ≅ Exal_R(A, M). *(after: T538)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/CotangentComplexTests.lean` passes: for A = k[x]/(x²) over k with char k ≠ 2 the complex is [A·x² → A·dx] with differential x² ↦ 2x dx, H₀ = A dx/(2x dx) has dimension 1 and H₁ = x·A·x² has dimension 1 over k.

### U53 (T540) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/Transitivity.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T540 New file `AlgebraicGeometry/Deformation/Transitivity.lean`. For R → A → B construct the distinguished triangle L_{A/R} ⊗^L_A B → L_{B/R} → L_{B/A} → in the derived category of B-modules: use a simplicial polynomial resolution P_• of A over R and a resolution of B over P_•, for which the sequence of Kähler differentials is split exact in each degree. Prove independence of the resolutions up to isomorphism. *(after: T539)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/Transitivity.lean` passes with `transitivityTriangle` and the theorem that it is distinguished.

### U54 (T541) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/Transitivity.lean, LeanCategories/AlgebraicGeometry/Deformation/TransitivityTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T541 Derive the long exact sequences of Ext_B(−, N) of the transitivity triangle in the degrees 0, 1 and 2, name the connecting maps, and prove that the beginning is the classical exact sequence 0 → Der_A(B,N) → Der_R(B,N) → Der_R(A,N) → Exal_A(B,N) → Exal_R(B,N) → Exal_R(A,N). *(after: T540)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/TransitivityTests.lean` passes: for R = A the sequence gives L_{A/A} = 0.

## Milestone v3.102: The two deformation problems
- **Deliverable:** the groups that control lifting a point and the groups that control deforming a flat algebra, with their shift by one degree
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Deformation/DeformationTests.lean`
- **Acceptance:** `just test-push`
- **Budget:** 18h

### U55 (T542) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/Lifting.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T542 New file `AlgebraicGeometry/Deformation/Lifting.lean`: lifting a point. For a ring map x : B → A over R and a square-zero extension A' of A by M prove: the obstruction is the image in Ext¹_A(L_{B/R} ⊗^L_B A, M) of the class of A' in Ext¹_A(L_{A/R}, M); a lift exists exactly when it vanishes; the lifts form a torsor under Ext⁰_A(L_{B/R} ⊗^L_B A, M); the automorphisms of a lift are trivial, in agreement with Ext^{−1} = 0 for a scheme. *(after: T541, T536)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/Lifting.lean` passes with the obstruction theorem.

### U56 (T543) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/Lifting.lean, LeanCategories/AlgebraicGeometry/Deformation/LiftingTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T543 Show the degree −1 at a stack. Let G be a smooth affine group scheme over a ring R with Lie algebra 𝔤, T = Spec A and T' = Spec A' a square-zero extension with kernel M. For the point of BG given by the trivial torsor over T prove that every lift to T' is isomorphic to the trivial torsor and that the group of automorphisms of the trivial torsor over T' that restrict to the identity over T is 𝔤 ⊗_R M. This is Ext^{−1}(x^*L_{BG}, M), since x^*L_{BG} is the dual of 𝔤 placed in cohomological degree 1. Smoothness is needed to lift sections. *(after: T542, T528)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/LiftingTests.lean` passes: for G = GL₁ the group is M with addition.

### U57 (T544) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/DeformAlgebra.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T544 New file `AlgebraicGeometry/Deformation/DeformAlgebra.lean`: deforming an object. Let A' → A be a square-zero extension with kernel M and B a flat A-algebra. Define the groupoid Def(B, A') of flat A'-algebras B' with an isomorphism B' ⊗_{A'} A ≅ B, and for a flat scheme X over A the groupoid of flat schemes X' over A' with X' ⊗_{A'} A ≅ X. Prove for algebras that the kernel of B' → B is M ⊗_A B, that the automorphism group of an object is Ext⁰_B(L_{B/A}, M ⊗_A B) and that the set of isomorphism classes is empty or a torsor under Ext¹_B(L_{B/A}, M ⊗_A B). Flatness of B over A is needed for the identification of the kernel. *(after: T541)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/DeformAlgebra.lean` passes with both statements.

### U58 (T545) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/DeformAlgebra.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T545 Prove the obstruction statement: the class of A' in Exal(A, M) maps to Ext¹_B(L_A ⊗^L_A B, M ⊗_A B) and by the connecting map of the transitivity triangle of ℤ → A → B to a class in Ext²_B(L_{B/A}, M ⊗_A B); a flat deformation B' exists exactly when this class is 0. Source: Illusie, Complexe cotangent et déformations I, Théorème III.2.1.7. State in the module text that this problem uses Ext⁰, Ext¹, Ext² while the lifting problem of T542 uses Ext^{−1}, Ext⁰, Ext¹, and that a deformation of X is a lift of a point of the moduli problem, which explains the shift. *(after: T544)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/DeformAlgebra.lean` passes with `deformation_exists_iff`.

### U59 (T546) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Deformation/DeformationTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T546 Tests. (a) The tangent space of Spec k[x] at the origin, the lifts of k[x] → k, x ↦ 0, to k[ε], is one-dimensional over k; the lift x ↦ cε corresponds to c. (b) For the node B = k[x,y]/(xy) over k and M = k the module Ext¹_B(L_{B/k}, B) is B/(x,y) = k and the deformation k[ε][x,y]/(xy − ε) is not trivial. (c) For smooth B over k every deformation of B is trivial. *(after: T545, T543)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Deformation/DeformationTests.lean` passes with (a), (b) and (c).

## Milestone v3.103: Log pairs, discrepancies and classes of singularities
- **Deliverable:** log pairs over a field of characteristic 0, their discrepancies and the classes terminal, canonical, klt, plt, lc, dlt and slc
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Pairs/SingularitiesTests.lean: the A₁ point is canonical, the ¼(1,1) point has discrepancy −1/2 and index 2`
- **Acceptance:** `just test-push`
- **Budget:** 33h

### U60 (T013) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/LogPair.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T013 New file `AlgebraicGeometry/Pairs/LogPair.lean`. Over a field k of characteristic 0 define `LogPair k`: a normal variety X, an effective ℚ-divisor Δ = Σ aᵢDᵢ and a proof that K_X + Δ is ℚ-Cartier (T505). The proof is a field of the structure, because discrepancies need the pullback of K_X + Δ; a pair without it is not an object. Isomorphisms of pairs are isomorphisms of varieties that carry Δ to Δ'. Define the index as the Cartier index of K_X + Δ, and prove that for Δ = 0 it is the least m ≥ 1 with ω_X^{[m]} invertible. *(after: T505, T506)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/LogPair.lean` passes with `LogPair` and `LogPair.index`.

### U61 (T547) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/LogPairTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T547 Refusal test. Let X = Spec k[x,y,z,w]/(xy − zw) and Δ the plane x = z = 0. Prove that K_X is Cartier, that Cl(X) ≅ ℤ is generated by the class of Δ, that no positive multiple of Δ is Cartier, and hence that there is no log pair with underlying data (X, Δ). *(after: T013)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/LogPairTests.lean` passes with the refusal.

### U62 (T548) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Discrepancy.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T548 New file `AlgebraicGeometry/Pairs/Discrepancy.lean`. A divisorial valuation of X is the valuation of k(X) given by a prime divisor E on a normal variety Y with a proper birational morphism f : Y → X. For a log pair define a(E, X, Δ) as the coefficient of E in K_Y − f^*(K_X + Δ), where K_Y and K_X are given by the same rational differential form and pullback is that of ℚ-Cartier divisors. For a prime divisor D on X this gives −coeff_D(Δ). *(after: T013)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/Discrepancy.lean` passes with the definition and `discrepancy_of_divisor`.

### U63 (T549) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Discrepancy.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T549 Prove that a(E, X, Δ) depends only on the valuation of E and not on the model Y: two models are dominated by the normalization of the closure of the graph, and the coefficient at the strict transform does not change. Prove the log pullback relation K_Y + Δ_Y = f^*(K_X + Δ) with Δ_Y = −Σ a(E) E, and a(E, X, Δ) = a(E, Y, Δ_Y) for every divisorial valuation E, where Δ_Y may have negative coefficients; use a variant of the pair without effectivity for this statement. *(after: T548)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/Discrepancy.lean` passes with `discrepancy_eq_of_valuation_eq` and `discrepancy_crepant`.

### U64 (T550) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Singularities.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T550 New file `AlgebraicGeometry/Pairs/Singularities.lean`. Define the predicates by the discrepancies of all divisorial valuations E: terminal: a > 0 for E exceptional over X; canonical: a ≥ 0 for E exceptional; klt: a > −1 for all E, including the divisors on X, so all coefficients of Δ are below 1; plt: a > −1 for E exceptional; lc: a ≥ −1 for all E. Prove klt ⇒ plt, and plt ⇒ lc for pairs whose coefficients are at most 1. The coefficient hypothesis is needed: on a curve there are no exceptional divisors, so every pair on a curve is plt, and (ℙ¹, 2P) is not lc. *(after: T549)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/Singularities.lean` passes with the five predicates and the two implications.

### U65 (T551) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Singularities.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T551 Define dlt by Kollár–Mori Def. 2.37: Δ = Σ aᵢDᵢ with 0 ≤ aᵢ ≤ 1, and there is a closed subset Z of X such that X∖Z is smooth, the support of Δ restricted to X∖Z has simple normal crossings, and a(E, X, Δ) > −1 for each divisorial valuation E whose centre lies in Z. Prove that a plt pair with coefficients at most 1 is dlt: take for Z the complement of the open set where X is smooth and the support has simple normal crossings; it has codimension at least 2. *(after: T550)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/Singularities.lean` passes with `IsDlt` and `IsPlt.isDlt`.

### U66 (T552) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/SemiLogCanonical.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T552 New file `AlgebraicGeometry/Pairs/SemiLogCanonical.lean`. Define demi-normal pairs: X demi-normal, separated, of finite type and pure dimension n over k, Δ an effective ℚ-divisor none of whose components lies in the conductor D, and ω_X^{[m]}(mΔ) invertible for some m ≥ 1; the least such m is the index. Define slc: the pair (X^ν, Δ^ν + D^ν) on the normalization is lc on each component. Prove that for normal X this is the lc condition and that K_{X^ν} + Δ^ν + D^ν is the pullback of K_X + Δ, by T508. *(after: T551, T508)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/SemiLogCanonical.lean` passes with `DemiNormalPair`, `IsSlc` and `isSlc_iff_isLc_of_normal`.

### U67 (T553) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Singularities.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T553 Prove the criterion on one resolution without boundary: a regular variety Y is terminal, because an exceptional prime divisor over a regular point of codimension c ≥ 2 has discrepancy at least 1; compute it by the Jacobian of f^*(dx₁∧…∧dx_c). Deduce: if f : Y → X is a resolution with K_Y = f^*K_X + Σ aᵢEᵢ and all aᵢ ≥ 0, then X is canonical, by T549 for effective −Δ_Y. *(after: T550)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/Singularities.lean` passes with `isTerminal_of_regular` and `isCanonical_of_resolution`.

### U68 (T554) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/SingularitiesTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T554 Tests on surfaces, k algebraically closed of characteristic 0. (a) The A₁ singularity xz = y² is canonical and not terminal: a(C) = 0 by T516. (b) The ¼(1,1) singularity X = 𝔸²/μ₄, action (x,y) ↦ (ix, iy): the resolution Y is the total space of 𝒪(−4) on ℙ¹, C² = −4, a(C) = −1/2, X is klt at the point, and the index is 2. The number follows from K_Y·C = 2 and K_Y = f^*K_X + aC: 2 = −4a. (c) (𝔸², xy = 0) is dlt and is not plt: the blowup of the origin has discrepancy 1 − 2 = −1. *(after: T553, T516, T514)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/SingularitiesTests.lean` passes with (a), (b) and (c).

## Milestone v3.104: Stable pairs, the KSBA moduli stack and the Coble pair
- **Deliverable:** stable pairs and their families over an arbitrary base of characteristic 0, the moduli stack with fixed dimension, coefficient vector and volume, and the Coble predicate
- **Inspect:** `open LeanCategories/AlgebraicGeometry/Pairs/StableTests.lean and LeanCategories/AlgebraicGeometry/Pairs/CobleTests.lean`
- **Acceptance:** `just test-push`
- **Budget:** 41h

### U69 (T014) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Stable.lean, LeanCategories/AlgebraicGeometry/Pairs/StableTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T014 New file `AlgebraicGeometry/Pairs/Stable.lean`. Over k of characteristic 0 define `IsStablePair (X, Δ)`: X projective and geometrically connected over k, (X, Δ) slc over an algebraic closure of k, and K_X + Δ ample, meaning that an invertible sheaf ω_X^{[m]}(mΔ), m ≥ 1, is ample (`IsAmpleInvertibleSheaf` of `AlgebraicGeometry/AmpleSheaf.lean`). Define the volume (K_X + Δ)ⁿ = (1/mⁿ)·(ω^{[m]}(mΔ))ⁿ in ℚ and prove that it does not depend on m. *(after: T552)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/StableTests.lean` passes: a smooth projective geometrically connected curve of genus 2 with Δ = 0 is stable of volume 2; ℙ¹ with Δ = 0 is not stable, since K has degree −2; a pair that is not slc is not stable.

### U70 (T555) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/RelativeDivisor.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T555 New file `AlgebraicGeometry/Pairs/RelativeDivisor.lean`. Let f : X → T be flat with S₂ fibres of pure dimension n. Define a relative Mumford divisor (arXiv:1910.00937, Def. 1): a closed subscheme D of X for which there is an open U ⊂ X such that X_t∖U_t has codimension at least 2 in X_t for each t, D restricted to U is a relative effective Cartier divisor, D is the closure of D∩U, and each fibre X_t is smooth at the generic points of D_t. Define the pullback D_{T'} along T' → T as the closure of the pullback of D∩U and prove that it does not depend on U. For non-reduced T the scheme-theoretic fibre product need not equal this pullback. *(after: T507)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/RelativeDivisor.lean` passes with `RelativeMumfordDivisor` and its base change.

### U71 (T556) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/KFlat.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T556 New file `AlgebraicGeometry/Pairs/KFlat.lean`. For f : X → T flat and projective with S₂ fibres of pure dimension n define K-flatness of a relative Mumford divisor D (arXiv:1910.00937, Def. 2): for T local with infinite residue field, for each finite morphism π : X → ℙⁿ_T the image divisor π_*D is a relative Cartier divisor on ℙⁿ_T; for T local, D becomes K-flat after a flat local extension with infinite residue field; for general T, D is K-flat over each localization. Define π_*D by the norm of the local equation of D over the open set where X → ℙⁿ_T is flat, and by closure. Prove that a relative Cartier divisor is K-flat and that K-flatness is preserved by base change. That each relative Mumford divisor over a reduced T is K-flat is a theorem of the source and is not used. *(after: T555)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/KFlat.lean` passes with `IsKFlat`, `IsKFlat.of_isCartier` and `IsKFlat.baseChange`.

### U72 (T557) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/RelativeCanonical.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T557 New file `AlgebraicGeometry/Pairs/RelativeCanonical.lean`. For f : X → T flat, projective, with demi-normal fibres of pure dimension n, define ω_{X/T} on the open set U where f has regular or nodal fibres (there f is Gorenstein and ω_{U/T} is invertible and commutes with base change). For divisors D₁,…,D_r with rational coefficients b and m ≥ 1 with all mbᵢ integral define ω_{X/T}^{[m]}(mΔ) as j_* of ω_{U/T}^{⊗m}(Σ mbᵢDᵢ), j : U → X. Define Kollár's condition at m: this sheaf is flat over T and for each T' → T the natural map from its pullback to ω_{X'/T'}^{[m]}(mΔ') is an isomorphism. *(after: T555, T508)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/RelativeCanonical.lean` passes with `relativeReflexivePower` and `KollarCondition`, and with the theorem that the condition holds for smooth f and Δ = 0.

### U73 (T558) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/StableFamily.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T558 New file `AlgebraicGeometry/Pairs/StableFamily.lean`. For a scheme T over k define a family of stable pairs with coefficient vector b = (b₁,…,b_r), 0 < bᵢ ≤ 1 rational: f : X → T flat and projective, relative Mumford divisors D₁,…,D_r that are K-flat, Kollár's condition for every m with all mbᵢ integral, some such m for which ω_{X/T}^{[m]}(mΔ) is invertible and relatively ample, and geometric fibres that are stable pairs (X_t, Σ bᵢD_{i,t}). Prove that base change along T' → T gives a family over T', with the canonical isomorphisms for composites. Flatness of X alone is not enough: the cone over the rational normal quartic, ℙ(1,1,4) with K² = 9, has flat deformations to ℙ² with K² = 9 and to a quartic scroll with K² = 8, and only the first satisfies Kollár's condition. *(after: T014, T556, T557)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/StableFamily.lean` passes with `StableFamily` and `StableFamily.baseChange`.

### U74 (T559) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/PolarizedDescent.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T559 New file `AlgebraicGeometry/Stacks/PolarizedDescent.lean`. Prove effective fppf descent for polarized schemes: the fibred category of pairs (f : X → T, L), f proper, flat and of finite presentation and L a relatively ample invertible sheaf, with isomorphisms of X together with an isomorphism of L, is an fppf stack. Morphisms glue. For objects, for large d the graded algebra ⊕_m f_*L^{dm} commutes with flat base change and descends by T522, and X is the relative Proj of it. Without L descent of schemes is not effective in general, so the statement keeps L in the data. *(after: T522)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/PolarizedDescent.lean` passes with the stack instance for polarized schemes.

### U75 (T015) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/KSBA.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T015 New file `AlgebraicGeometry/Pairs/KSBA.lean`. For k of characteristic 0, n ≥ 1, a coefficient vector b = (b₁,…,b_r) and v ∈ ℚ, v > 0, define the object `ksba n b v` of `FibredInGroupoids (Spec k)`: T goes to the groupoid of families of stable pairs over T with coefficient vector b whose geometric fibres have dimension n and volume v, with isomorphisms of X over T that carry each Dᵢ to Dᵢ'. The parameters are fixed because they are constant in connected families; the divisors are marked, so permutations of equal coefficients are not isomorphisms. *(after: T558)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/KSBA.lean` passes with `ksba` and its pullback functors.

### U76 (T560) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/KSBA.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T560 Descent of the conditions. Prove that the following are fppf local on T: being a relative Mumford divisor, K-flatness, Kollár's condition at m, invertibility and relative ampleness of ω^{[m]}_{X/T}(mΔ), and the conditions on geometric fibres. Prove that closed subschemes Dᵢ descend along an fppf covering of X. Choose m from the data on the covering: a common multiple works on a finite affine covering. *(after: T015, T559)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/KSBA.lean` passes with one locality theorem for each condition.

### U77 (T561) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/KSBA.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T561 Prove `ksba_isStack : (ksba n b v).IsStack (fppfOver (Spec k))`. The sheaf L = ω^{[m]}_{X/T}(mΔ) is determined by the family and commutes with base change, so a descent datum of families is a descent datum of polarized schemes; apply T559 and T560. State in the module text that algebraicity, separatedness and properness of the stack are not claimed. *(after: T560)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/KSBA.lean` passes with `ksba_isStack`.

### U78 (T016) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/Coble.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T016 New file `AlgebraicGeometry/Pairs/Coble.lean`. Over an algebraically closed field of characteristic 0 define the predicate `IsCoblePair (S̄, Δ)` on stable pairs of dimension 2: S̄ is a normal projective surface with one singular point p of type ¼(1,1) and otherwise regular or ADE points; 2K_S̄ ~ 0 and K_S̄ is not Cartier at p; Δ = εR with R an ample effective divisor and ε a positive rational number; and on the minimal resolution π : S → S̄ of p the exceptional curve C is a smooth rational curve with C² = −4 and 2K_S + C ~ 0. C is a curve on S; on S̄ it is the point p, and no equation on S̄ mentions C. The pair (S̄, 0) is not stable, because K_S̄ is numerically trivial. *(after: T014, T554)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/Coble.lean` passes with `IsCoblePair`.

### U79 (T562) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Pairs/CobleTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T562 Prove the numbers of research D8 from the predicate: K_S = π^*K_S̄ − ½C, K_S·C = 2, K_S² = −1, H⁰(S, −K_S) = 0 because 2K_S + C ~ 0 with C irreducible, and the discrepancy a(C) = −1/2. For the pairs of arXiv:2312.03638, where R lies in |L^{⊗2}| with L² = 2, prove R² = 8 and the volume (K_S̄ + εR)² = 8ε². The definitions of that paper are in its §2.4, the divisor of Coble surfaces in its §2.3 and the compactification in its §5.2. *(after: T016)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Pairs/CobleTests.lean` passes with K_S·C = 2, K_S² = −1 and (K + εR)² = 8ε².

## Milestone v3.105: Stable graphs and the moduli stack of stable curves
- **Deliverable:** stable marked graphs with their specialization poset and the stack of stable pointed curves with its dual graphs
- **Inspect:** `open LeanCategories/Combinatorics/StableGraphTests.lean, which lists the four stable graphs of type (0,4), and LeanCategories/AlgebraicGeometry/Stacks/StableCurvesTests.lean`
- **Acceptance:** `just test-push`
- **Budget:** 30h

### U80 (T572) — 1h [open-high]
Paths: LeanCategories/Combinatorics/StableGraph.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [x] T572 Define stable graphs with half-edges. Agent: open-high. A stable graph of genus `g` with `n` legs consists of finite sets `V` of vertices and `H` of half-edges, a map `H → V`, an involution of `H`, a bijection from `Fin n` to its fixed points (the legs) and a genus `g(v)` for each vertex. It is connected, `2 g(v) - 2 + val(v) > 0` at each vertex, and `|E| - |V| + 1 + ∑ g(v) = g`, where the edges `E` are the two-element orbits of the involution. The unit also gives the graph with one vertex of genus `0`, one loop and one leg, of genus `1`. The strata of the moduli space of stable curves are indexed by these graphs; T573 and T574 use the definition. The record gives the text of the file, the hints and the check. Full text: [records/units/T572.md](records/units/T572.md).
  - Acceptance: `just test-file LeanCategories/Combinatorics/StableGraph.lean` and the check file of the record, `just test-file .tmp/T572Check.lean`, exit with status 0; `just test-commit` passes.

### U81 (T573) — 1h [open-high]
Paths: LeanCategories/Combinatorics/StableGraphCount.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [x] T573 Count the half-edges of a graph. Agent: open-high. For a graph with half-edges, `n` legs and the edge set `E`: `|H| = 2 |E| + n` and `∑ v, val(v) = |H|`. Hence `∑ v, val(v) = 2 |E| + n`. The formula gives the bound on the number of edges of a stable graph, and so the finiteness of the set of types for given `g` and `n`. The record gives the text of the file, the hints and the check. Full text: [records/units/T573.md](records/units/T573.md). *(after: T572)*
  - Acceptance: `just test-file LeanCategories/Combinatorics/StableGraphCount.lean` and the check file of the record, `just test-file .tmp/T573Check.lean`, exit with status 0; `just test-commit` passes.

### U82 (T574) — 1h [open-high]
Paths: LeanCategories/Combinatorics/StableGraphIso.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [x] T574 Form the groupoid of stable graphs. Agent: open-high. An isomorphism of stable graphs is a bijection of the vertices and a bijection of the half-edges that respect the map `H → V`, the involution, the genera and the numbers of the legs. These isomorphisms form a groupoid, and they preserve the valence of a vertex. The graph with one loop has an automorphism that exchanges the two half-edges of the loop and is not the identity. The last statement shows why the half-edges belong to the definition: on vertices and edges this automorphism is the identity. The record gives the text of the file, the hints and the check. Full text: [records/units/T574.md](records/units/T574.md). *(after: T572)*
  - Acceptance: `just test-file LeanCategories/Combinatorics/StableGraphIso.lean` and the check file of the record, `just test-file .tmp/T574Check.lean`, exit with status 0; `just test-commit` passes.

### U83 (T017) — 1h [standard]
Paths: LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T017 Publish the stable graphs. T572 defines graphs with half-edges and `StableGraph g n` in `Combinatorics/StableGraph.lean`, T573 counts the half-edges in `Combinatorics/StableGraphCount.lean`, and T574 defines the isomorphisms, which fix the numbers of the legs, and their groupoid in `Combinatorics/StableGraphIso.lean`. Import the three modules in `LeanCategories/All.lean`. Mathlib's `Graph` has edges with unordered ends and does not record the two half-edges of a loop; for connectedness T572 uses `SimpleGraph`. *(after: T572, T573, T574)*
  - Acceptance: `just test-file LeanCategories/All.lean` passes, and `git grep -c 'Combinatorics.StableGraph' -- LeanCategories/All.lean` prints a count of at least 3.

### U84 (T563) — 4h [standard]
Paths: LeanCategories/Combinatorics/StableGraph.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T563 Define the contraction of a set of edges: a loop at v is removed and g_v grows by 1; an edge between v ≠ w merges them to a vertex of genus g_v + g_w. Prove that the result is a stable graph of the same type (g,n) and that contractions compose. On isomorphism classes define Γ ≤ Γ' when Γ' is isomorphic to a contraction of Γ and prove that it is a partial order; antisymmetry follows from the number of edges. The top element is the graph with one vertex of genus g. Prove finiteness of the set of classes: |E| ≤ 3g − 3 + n. *(after: T017)*
  - Acceptance: `just test-file LeanCategories/Combinatorics/StableGraph.lean` passes with the partial order and `Fintype` of the classes.

### U85 (T564) — 3h [standard]
Paths: LeanCategories/Combinatorics/StableGraphTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T564 Compute the small cases. Type (0,4): four classes, the graph with one vertex and the three graphs with one edge that split the legs as 12|34, 13|24 and 14|23; the three are pairwise incomparable and lie below the first. Type (1,1): two classes, one vertex of genus 1, and one vertex of genus 0 with a loop. Type (0,3): one class. Type (0,2): none, since 2g − 2 + n > 0 fails. *(after: T563)*
  - Acceptance: `just test-file LeanCategories/Combinatorics/StableGraphTests.lean` passes with the cardinalities 4, 2, 1 and 0 and with the order relation of type (0,4).

### U86 (T018) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/StableCurves.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T018 New file `AlgebraicGeometry/Stacks/StableCurves.lean`. For 2g − 2 + n > 0 define a stable n-pointed curve of genus g over T: f : C → T proper, flat and of finite presentation, whose geometric fibres are connected of dimension 1 with only nodes as singularities and arithmetic genus g, with n pairwise disjoint sections σᵢ in the smooth locus of f, such that on each geometric fibre each component of geometric genus 0 has at least three special points and each component of geometric genus 1 has at least one, where special points are the marked points and the preimages of the nodes on the normalization. Define the fibred category with base change. *(after: T507, T500)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/StableCurves.lean` passes with `StableCurve g n T` and its pullback.

### U87 (T565) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/StableCurves.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T565 Prove that ω_{C/T}(Σσᵢ) is an invertible sheaf on C that commutes with base change (the fibres are nodal, so f is Gorenstein), that its degree on a component of a geometric fibre is 2h − 2 + s, where h is the geometric genus and s the number of special points, and that it is relatively ample exactly when the condition on special points in T018 holds. *(after: T018, T557)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/StableCurves.lean` passes with the degree formula and the ampleness criterion.

### U88 (T566) — 3h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/StableCurves.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T566 Prove that the fibred category M̄_{g,n} over Spec ℤ is an fppf stack: a descent datum of stable curves is a descent datum of polarized schemes with L = ω_{C/T}(Σσᵢ), which is effective by T559; the sections descend as morphisms and the conditions on geometric fibres are fppf local. That the stack is a smooth proper Deligne–Mumford stack is not claimed. *(after: T565, T559)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/StableCurves.lean` passes with the stack instance.

### U89 (T567) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/DualGraph.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T567 New file `AlgebraicGeometry/Stacks/DualGraph.lean`. For a stable curve over an algebraically closed field define its dual graph: vertices are the components with the geometric genus of their normalizations, half-edges are the preimages of the nodes on the normalization and the marked points, and the involution exchanges the two preimages of a node. Prove that it is a `StableGraph g n`: the genus formula p_a(C) = b₁ + Σ g_v follows from the exact sequence 0 → 𝒪_C → ν_*𝒪_{C^ν} → ⊕_{nodes} k → 0. *(after: T018, T563)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/DualGraph.lean` passes with `dualGraph : StableCurve g n (Spec K) → StableGraph g n`.

### U90 (T568) — 4h [standard]
Paths: LeanCategories/AlgebraicGeometry/Stacks/StableCurvesTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T568 Define the map from the isomorphism classes of geometric points of M̄_{g,n} to the poset of T563 by the dual graph; it is constant on isomorphism classes and forgets the curve. Tests: ℙ¹ with four distinct points 0, 1, ∞, λ has the graph with one vertex; two copies of ℙ¹ glued at one point with two marked points on each have a graph with one edge; the nodal cubic with one marked smooth point has the graph with a loop. *(after: T566, T567, T564)*
  - Acceptance: `just test-file LeanCategories/AlgebraicGeometry/Stacks/StableCurvesTests.lean` passes with the three graphs.

## Milestone v3.106: Catalogue rows and complete checks of the scheme categories
- **Deliverable:** registry rows for every category of this feature, the scheme categories checked statement by statement, and the measured success criteria
- **Inspect:** `open LeanCategories/Catalogue/Semantics/Algebra/Stacks.lean for the rows and specs/007-scheme-and-stack-geometry/spec.md for the measured table`
- **Acceptance:** `just test-push`
- **Budget:** 25h

### U91 (T019) — 3h [standard]
Paths: LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T019 Add the registry rows of the scheme-side categories to `Catalogue/Semantics/Algebra/Schemes.lean`: varieties over k, proper varieties of dimension d with curves and surfaces as its values at 1 and 2, demi-normal schemes, covers and families as subcategories of arrows, each with its structural functor to schemes over k, to schemes or to arrows of schemes. Property categories are full subcategories and their functors are fully faithful; the rows of covers with a root datum and of quotients with an action are separate categories whose functors forget chosen data. *(after: T502, T517, T507)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` passes and lists the new rows.

### U92 (T569) — 4h [standard]
Paths: LeanCategories/Catalogue/Semantics/Algebra/Stacks.lean, LeanCategories/Catalogue/Semantics/Algebra/Pairs.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T569 New files `Catalogue/Semantics/Algebra/Stacks.lean` and `Catalogue/Semantics/Algebra/Pairs.lean` with the rows: categories fibred in groupoids over S, fppf stacks, algebraic spaces, Deligne–Mumford stacks and algebraic stacks with the chain of T526; torsors under G; log pairs with the functor to varieties; stable pairs; families of stable pairs; Coble pairs as a full subgroupoid of stable pairs; stable graphs of type (g,n). Rows of 2-categories record the category of 1-morphisms up to 2-isomorphism and name the 2-categorical declaration. *(after: T019, T526, T531, T561, T566, T016)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` passes and lists the new rows; no category declared by this feature lacks a row.

### U93 (T570) — 2h [standard]
Paths: FOUNDATIONS.md, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T570 Update the paragraphs "Lean realization status" of FOUNDATIONS.md Part VII and of Definitions 62.3 and 62.4: name for each definition 31.1 to 38.3, 62.3 to 62.3d and 62.4 the Lean declaration and file of this feature, or state that no declaration exists. Existence of dlt models, stackification and derived stacks have no declaration here. *(after: T569)*
  - Acceptance: Each declaration name written in the changed paragraphs occurs in `LeanCategories/` (checked with grep), and `just test-commit` passes.

### U94 (T021) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Constructors.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T021 Write `CategoryVersionChecks/Schemes/V0/Constructors.lean`, namespace `CasCatalogue.CategoryVersionChecks.Schemes.V0`: the objects and inputs of the statements 036-A01 and 036-A02. Inputs: Spec R for a commutative ring R as an object of schemes, and the points and global sections of Spec R that are given by supplied maps. Collect them in the product `publicInputTelescopes`. *(after: T502)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Constructors.lean` passes and `publicInputTelescopes` has one component for each of 036-A01 and 036-A02.

### U95 (T022) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Actions.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T022 Write `CategoryVersionChecks/Schemes/V0/Actions.lean`: the maps, functors and mediators of the statements 036-A01 and 036-A02. Maps: Spec.map φ : Spec B → Spec A for φ : A → B, the isomorphism R ≅ Γ(Spec R) and the point of Spec R given by a ring map R → K to a field. Collect them in the product `lawfulPublicBodies`. *(after: T021)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Actions.lean` passes and `lawfulPublicBodies` has one component for each of 036-A01 and 036-A02.

### U96 (T023) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Release.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T023 Write `CategoryVersionChecks/Schemes/V0/Release.lean`: the laws, universal properties, comparisons and refusals of the statements 036-A01 and 036-A02. Laws: Spec.map reverses composition and preserves identities, R ≅ Γ(Spec R) is natural in R, and Spec is fully faithful from the opposite category of commutative rings. Include a nilpotent ring, k[x]/(x²), whose nilpotent element is retained, and a selected prime, (5) in ℤ. Collect them in the product `fullDomainPublication` with the two earlier products. *(after: T022)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V0/Release.lean` passes and `fullDomainPublication` has one component for each of 036-A01 and 036-A02.

### U97 (T024) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Constructors.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T024 Write `CategoryVersionChecks/Schemes/V1/Constructors.lean`, namespace `CasCatalogue.CategoryVersionChecks.Schemes.V1`: the objects and inputs of the statements 036-A01 to 036-A04. Inputs: an affine scheme embedded in 𝔸ⁿ by finitely many equations with its defining ideal, principal opens, a pair of ring maps R → A, R → B, and the hypotheses under which the Jacobian describes the singular locus: a field of characteristic 0 and a complete intersection of known dimension. Collect them in the product `publicInputTelescopes`. *(after: T517, T021)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Constructors.lean` passes and `publicInputTelescopes` has one component for each of 036-A01 to 036-A04.

### U98 (T025) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Actions.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T025 Write `CategoryVersionChecks/Schemes/V1/Actions.lean`: the maps, functors and mediators of the statements 036-A01 to 036-A04. Maps: the closed immersion and coordinate ring map, membership of a point given by coordinates, the fibre product Spec(A ⊗_R B) with its two projections and the mediator of a compatible pair. Collect them in the product `lawfulPublicBodies`. *(after: T024, T022)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Actions.lean` passes and `lawfulPublicBodies` has one component for each of 036-A01 to 036-A04.

### U99 (T026) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Release.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T026 Write `CategoryVersionChecks/Schemes/V1/Release.lean`: the laws, universal properties, comparisons and refusals of the statements 036-A01 to 036-A04. Laws: the closed subscheme of I is empty exactly when I = (1); the mediator is unique; the scheme structure is kept, so V(x²) ≠ V(x); the singular locus of y² = x³ in characteristic 0 is the origin. A rank condition on the Jacobian matrix alone is not a criterion of smoothness: for the non-complete intersection (x², xy) in k[x,y] the test shows the failure. Collect them in the product `fullDomainPublication` with the two earlier products. *(after: T025, T023)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/Schemes/V1/Release.lean` passes and `fullDomainPublication` has one component for each of 036-A01 to 036-A04.

### U100 (T027) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Constructors.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T027 Write `CategoryVersionChecks/SchemesOverRing/V0/Constructors.lean`, namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V0`: the objects and inputs of the statements 037-A01 to 037-A03. Inputs: Spec R[x] and Spec R[x₀,…,xₙ₋₁] over Spec R (`specPolynomials`, `specMvPolynomials`), and Spec A over Spec R for an R-algebra A. Collect them in the product `publicInputTelescopes`. *(after: T500)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Constructors.lean` passes and `publicInputTelescopes` has one component for each of 037-A01 to 037-A03.

### U101 (T028) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Actions.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T028 Write `CategoryVersionChecks/SchemesOverRing/V0/Actions.lean`: the maps, functors and mediators of the statements 037-A01 to 037-A03. Maps: Spec φ over Spec R for an R-algebra map φ, with the reversed direction and the commuting triangle; the coordinate map 𝔸ⁿ_R(T) ≅ Γ(T)ⁿ. Collect them in the product `lawfulPublicBodies`. *(after: T027)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Actions.lean` passes and `lawfulPublicBodies` has one component for each of 037-A01 to 037-A03.

### U102 (T029) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Release.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T029 Write `CategoryVersionChecks/SchemesOverRing/V0/Release.lean`: the laws, universal properties, comparisons and refusals of the statements 037-A01 to 037-A03. Laws: affine schemes over Spec R are anti-equivalent to commutative R-algebras; a morphism of schemes that does not commute with the structure morphisms is refused, for instance Spec ℂ → Spec ℂ of complex conjugation over Spec ℂ. Collect them in the product `fullDomainPublication` with the two earlier products. *(after: T028)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V0/Release.lean` passes and `fullDomainPublication` has one component for each of 037-A01 to 037-A03.

### U103 (T030) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Constructors.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T030 Write `CategoryVersionChecks/SchemesOverRing/V1/Constructors.lean`, namespace `CasCatalogue.CategoryVersionChecks.SchemesOverRing.V1`: the objects and inputs of the statements 037-A01 to 037-A05. Inputs: a ring map R → S, a prime p of R with residue field κ(p), and sections of Spec A → Spec R given by retractions of the coefficient map. Collect them in the product `publicInputTelescopes`. *(after: T500, T027)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Constructors.lean` passes and `publicInputTelescopes` has one component for each of 037-A01 to 037-A05.

### U104 (T031) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Actions.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T031 Write `CategoryVersionChecks/SchemesOverRing/V1/Actions.lean`: the maps, functors and mediators of the statements 037-A01 to 037-A05. Maps: the base change functor Spec A ↦ Spec(S ⊗_R A), the cartesian square, the fibre Spec(κ(p) ⊗_R A) and the section as an arrow over Spec R. Collect them in the product `lawfulPublicBodies`. *(after: T030, T028)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Actions.lean` passes and `lawfulPublicBodies` has one component for each of 037-A01 to 037-A05.

### U105 (T032) — 1h [standard]
Paths: LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Release.lean, LeanCategories/Catalogue/Semantics/Algebra/Schemes.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T032 Write `CategoryVersionChecks/SchemesOverRing/V1/Release.lean`: the laws, universal properties, comparisons and refusals of the statements 037-A01 to 037-A05. Laws: the square is cartesian with a unique mediator, base change composes up to the canonical isomorphism, a section composed with the structure morphism is the identity. Example: the fibre of Spec ℤ[x]/(x² + 1) over (5) is two reduced points, over (3) one point with residue field 𝔽₉, and over (2) one point with a nonreduced structure. Collect them in the product `fullDomainPublication` with the two earlier products. *(after: T031, T029)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/CategoryVersionChecks/SchemesOverRing/V1/Release.lean` passes and `fullDomainPublication` has one component for each of 037-A01 to 037-A05.

### U106 (T571) — 2h [standard]
Paths: LeanCategories/Catalogue/Semantics/Algebra/SchemesTests.lean, LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean, LeanCategories/All.lean, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T571 Close the three groups of statements that the interfaces of schemes, varieties and sheaves share. (a) For Spec, base change and fibre products: variance, commuting triangles and universal equations hold for the ring k[x]/(x²) and at the selected prime (5) of ℤ. (b) For varieties: the reduction of a scheme is a different object with a closed immersion to it, and no declaration replaces a scheme by its reduction. (c) For coherent sheaves: base change and stalks of a sheaf given by a finite presentation are given by the same matrix over the new ring, and M is locally free of rank r exactly when its Fitting ideals satisfy Fitt_{r−1}(M) = 0 and Fitt_r(M) = (1). *(after: T023, T026, T029, T032, T504)*
  - Acceptance: `just test-file LeanCategories/Catalogue/Semantics/Algebra/SchemesTests.lean` and `just test-file LeanCategories/AlgebraicGeometry/Modules/ReflexiveTests.lean` pass with (a), (b) and (c).

### U107 (T020) — 2h [standard]
Paths: specs/007-scheme-and-stack-geometry/spec.md, specs/007-scheme-and-stack-geometry/quickstart.md, specs/007-scheme-and-stack-geometry/tasks.md
- [ ] T020 Close the feature. Run each command of quickstart.md, write the measured value beside each row SC-001 to SC-005 of spec.md, and check that `#print axioms` for `blowup_universal`, `ksba_isStack`, the stack instances of BG, [X/G] and M̄_{g,n}, and `deformation_exists_iff` lists only `propext`, `Classical.choice` and `Quot.sound`. This task changes no Lean file. *(after: T570, T571, T568, T562, T546, T534, T532)*
  - Acceptance: `just test-push` and `just test-ci` pass at the revision of this commit, and every row of the table in spec.md has a measured value equal to its required value.
