# Tasks for [algebraic categories: modules with a chosen free and torsion part](https://github.com/dzackgarza/lean-categories/issues/101)

This file is an [itree v1 task document](https://github.com/dzackgarza/itree/blob/e32c566/src/itree/tasks.py). Specification: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md).

The rings, groups, modules, complexes and algebras of this feature are categories of the interface catalogue ([feature 012](../012-category-interfaces/spec.md)); their formalization is in the generated tasks of that catalogue. The former tasks T001 to T003, T006 to T012 and T015 to T182 are in [replaced-tasks.md](replaced-tasks.md) with the catalogue items that hold their content. What remains here is the category of modules with a chosen splitting into a free and a torsion part (FR-002, FR-003), which the catalogue does not contain, and the two closing tasks.

**Definition.** Let R be an integral domain. A certified module is (M, F, T, φ): an R-module M, a free R-module F of finite rank, an R-module T in which each element is killed by a nonzero element of R, and an isomorphism φ : F ⊕ T ≅ M. A morphism of certified modules is an R-linear map of the modules M and need not respect F and T. T is isomorphic to the torsion submodule of M and F to M modulo torsion, but F as a submodule of M is a choice. T is not assumed finitely generated.

**Classification of the operations (FR-003).** The seven operations are settled as follows; each row is a theorem of the named task.

| Operation | Result is certified | Outside the hypothesis |
| --- | --- | --- |
| kernel | over a principal ideal domain (T005) | the kernel of (2, 1+√−5) : R² → R over R = ℤ[√−5] (T507) |
| image | over a principal ideal domain (T005) | the image of the same map (T507) |
| cokernel | over a principal ideal domain (T502) | the cokernel of an explicit R² → R² over ℤ[√−5] (T507) |
| tensor product | always (T503) | |
| Hom(M, M') | when the torsion part of M is finitely generated (T504) | End of ⊕ₚ ℤ/p over ℤ (T504) |
| localization S⁻¹ | for each multiplicative set S without 0 (T505) | with 0 ∈ S the ring is zero and is not a domain |
| base change R → R' | for an injective map to an integral domain (T506) | ℤ[√−5][x] → ℤ[√−5], x ↦ 0 (T506) |

**Rules.** Read the [formalization rules](../../AGENTS.md) first. One task is one commit. The declarations are in the namespace `LeanCategories.Modules`. Each theorem states the splitting of its output as an existence statement or by an explicit constructor and never as a field of a structure. `just test-file FILE` ends with exit code 0 and prints no warning.

<!-- itree-task-document:v1:start -->
## Milestone v2.106: Modules with a chosen free and torsion part
Deliverable: the category of certified modules over an integral domain and the classification of seven operations on it, with counterexamples
Inspect: open LeanCategories/Modules/FreeTorsionSplittingTests.lean: ℤ² ⊕ ℤ/6 is certified, the ideal (2, 1+√−5) of ℤ[√−5] is not, and each of the seven operations has its theorem
Acceptance: just test-push

### Unit 509: T509
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 0.5h
- [x] T509 id = "T509"
    order = 0
    prerequisites = []
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define modules with a chosen free and torsion part. Agent: open-standard. Let `R` be an integral domain. A certified module is an `R`-module `M` with a free module `F` of finite rank, a torsion module `T` and an isomorphism `φ : F × T ≃ M`. A morphism is a linear map of the underlying modules. The functor that forgets the splitting is fully faithful, and `HasFreeTorsionSplitting` is its essential image. The category is the domain of the algorithms that return a splitting, for example the Smith normal form. The record gives the text of the file, the hints and the check. Full text: [records/units/T509.md](records/units/T509.md)."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplitting.lean` and the check file of the record, `just test-file .tmp/T509Check.lean`, exit with status 0; `just test-commit` passes."

### Unit 510: T510
Paths: LeanCategories/Modules/TorsionComplement.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 1h
- [x] T510 id = "T510"
    order = 1
    prerequisites = []
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Identify the torsion submodule of a product. Agent: open-high. Let `M` be an `R`-module with torsion submodule `t(M)`. (1) If `M / t(M)` is projective, then `M ≃ M / t(M) × t(M)`; `R` is any commutative ring. (2) Let `R` be an integral domain, `F` torsion-free, `T` torsion and `e : F × T ≃ M`. Then `t(M)` is the image of `T`, and `M / t(M) ≃ F`. The statements hold for modules that are not finitely generated and are independent of the category of T509. The record gives the text of the file, the hints and the check. Full text: [records/units/T510.md](records/units/T510.md)."
    acceptance = "`just test-file LeanCategories/Modules/TorsionComplement.lean` and the check file of the record, `just test-file .tmp/T510Check.lean`, exit with status 0; `just test-commit` passes."

### Unit 511: T511
Paths: LeanCategories/Modules/FreeTorsionSplittingCriterion.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 0.5h
- [x] T511 id = "T511"
    order = 2
    prerequisites = ["T509", "T510"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Prove the criterion for a free torsion splitting. Agent: open-high. Let `R` be an integral domain. An `R`-module `M` has a splitting `M ≃ F × T` with `F` free of finite rank and `T` torsion exactly when `M` modulo its torsion submodule is free of finite rank. The criterion does not mention a choice, so it decides whether a module has a splitting. T004 uses it for `ℤ`, `ℤ/6` and `ℚ`. The record gives the text of the file, the hints and the check. Full text: [records/units/T511.md](records/units/T511.md)."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingCriterion.lean` and the check file of the record, `just test-file .tmp/T511Check.lean`, exit with status 0; `just test-commit` passes."

### Unit 004: T004
Paths: LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 2h
- [ ] T004 id = "T004"
    order = 3
    prerequisites = ["T509", "T510", "T511"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Test the free torsion splitting on ℤ, ℤ/6 and ℚ. T509 defines the category `CertifiedModule R` with its forgetful functor and the property `HasFreeTorsionSplitting`, T510 identifies the torsion submodule of a product, and T511 proves `hasFreeTorsionSplitting_iff`: M has a splitting exactly when M / torsion M is free of finite rank. New file `Modules/FreeTorsionSplittingTests.lean`: ℤ is the module of a certified module with T = 0, ℤ/6 is one with F = 0, and ℚ over ℤ has no splitting. For ℚ use T511: ℚ is torsion-free, so ℚ / torsion ℚ ≅ ℚ, and ℚ is not finite over ℤ, because each element of a finite ℤ-algebra is integral (`Algebra.IsIntegral`) and the integers are integrally closed in ℚ (`IsIntegrallyClosed.isIntegral_iff`), while 1/2 is not an integer. Import the four modules in `LeanCategories/All.lean`."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: ℤ is certified with T = 0, ℤ/6 with F = 0, and ℚ over ℤ has no splitting because ℚ is torsion-free and is not free of finite rank."

### Unit 500: T500
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 2h
- [ ] T500 id = "T500"
    order = 4
    prerequisites = ["T004"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Construct the direct sum of certified modules with F = F₁ × F₂, T = T₁ × T₂ and φ the direct sum of φ₁ and φ₂ after the exchange of the middle factors, and prove that it is the biproduct in the category, so that `forget` preserves it. Prove that finitely generated modules over a principal ideal domain have a splitting, by Mathlib `Module.equiv_free_prod_directSum`."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: ℤ² ⊕ ℤ/6 is certified with F of rank 2 and T = ℤ/6."

### Unit 501: T501
Paths: LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 4h
- [ ] T501 id = "T501"
    order = 5
    prerequisites = ["T004"]
    requirements = ["FR-002", "FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Let R = ℤ[√−5] (`Zsqrtd (-5)`), w = 1 + √−5 and I = (2, w). Prove: R is an integral domain; R/I has 2 elements; a generator x + y√−5 of I would satisfy x² + 5y² = 2, which has no integer solution; hence I is not principal. Prove that I is torsion-free, so that a certificate has T = 0 and I would be free of rank 1, hence principal. Conclude `¬ HasFreeTorsionSplitting I`, for every choice of F and T and not only for T = 0."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes with `¬ HasFreeTorsionSplitting` for the ideal (2, 1+√−5)."

### Unit 005: T005
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 4h
- [ ] T005 id = "T005"
    order = 6
    prerequisites = ["T500"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Kernels and images. Let R be a principal ideal domain and M certified. Prove `submodule_hasSplitting`: each submodule N of M has a splitting. Proof: N ∩ torsion M is the torsion of N, and N modulo it embeds into M / torsion M, which is free of finite rank, and submodules of a free module of finite rank over a principal ideal domain are free of finite rank. T needs no finiteness. Deduce that the kernel and the image of each linear map between certified modules have splittings."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: for f : ℤ² ⊕ ℤ/6 → ℤ, f(a, b, c) = 2a, the kernel is certified with a free part of rank 1 and torsion ℤ/6."

### Unit 502: T502
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 3h
- [ ] T502 id = "T502"
    order = 7
    prerequisites = ["T005"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Cokernels. Let R be a principal ideal domain and f : M → M' a linear map between certified modules. Prove `cokernel_hasSplitting`: Q = M'/im f modulo torsion is a quotient of M'/torsion M', hence finitely generated and torsion-free, hence free of finite rank; apply `hasFreeTorsionSplitting_iff`."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: the cokernel of ℤ → ℤ², 1 ↦ (2, 4), is ℤ ⊕ ℤ/2."

### Unit 503: T503
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 2h
- [ ] T503 id = "T503"
    order = 8
    prerequisites = ["T500"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Tensor products. For certified M and M' over an integral domain construct the certificate of M ⊗ M' with free part F ⊗ F' and torsion part (F ⊗ T') × (T ⊗ F') × (T ⊗ T'). A tensor product with a torsion module is torsion, since a finite sum of pure tensors is killed by a product of nonzero elements. No hypothesis on R beyond the domain is needed."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: (ℤ ⊕ ℤ/4) ⊗ (ℤ ⊕ ℤ/6) has free part ℤ and torsion ℤ/6 ⊕ ℤ/4 ⊕ ℤ/2."

### Unit 504: T504
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 4h
- [ ] T504 id = "T504"
    order = 9
    prerequisites = ["T500"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Hom. For certified M, M' with T finitely generated construct the certificate of Hom(M, M'): the free part is Hom(F, F') and the torsion part is Hom(F, T') × Hom(T, T'); Hom(T, F') = 0 because F' is torsion-free; Hom(T, T') is torsion because a finitely generated torsion module over a domain is killed by one nonzero element. Prove that the finiteness of T is needed: for R = ℤ and M = M' = ⊕ₚ ℤ/p over all primes, End(M) = ∏ₚ ℤ/p, its torsion is ⊕ₚ ℤ/p, and the quotient is nonzero and divisible, hence not free of finite rank."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: Hom(ℤ ⊕ ℤ/4, ℤ ⊕ ℤ/6) has free part ℤ and torsion ℤ/6 ⊕ ℤ/2, and End(⊕ₚ ℤ/p) has no splitting."

### Unit 505: T505
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 2h
- [ ] T505 id = "T505"
    order = 10
    prerequisites = ["T500"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Localization. For a multiplicative set S of the domain R with 0 ∉ S prove that S⁻¹R is an integral domain and construct the certificate (S⁻¹M, S⁻¹F, S⁻¹T, S⁻¹φ) over S⁻¹R with Mathlib `LocalizedModule` or `IsLocalizedModule`. The construction is functorial in the linear maps."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: ℤ ⊕ ℤ/6 localized at the prime (2) has torsion ℤ/2, and localized at S = ℤ∖{0} it is ℚ with zero torsion."

### Unit 506: T506
Paths: LeanCategories/Modules/FreeTorsionSplitting.lean, LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 3h
- [ ] T506 id = "T506"
    order = 11
    prerequisites = ["T501", "T503"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Base change. For an injective ring map R → R' of integral domains construct the certificate of R' ⊗ M with free part R' ⊗ F and torsion part R' ⊗ T: an element 1 ⊗ t is killed by the image of a nonzero r, which is nonzero by injectivity. Prove that injectivity is needed: for R = ℤ[√−5][x] → R' = ℤ[√−5], x ↦ 0, the ideal I = (2, 1+√−5) of R' is an R-module killed by x, so it is certified over R with F = 0 and T = I, and its base change R' ⊗_R I = I has no splitting over R' by T501."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes: the base change of ℤ ⊕ ℤ/6 to ℤ[i] is certified, and the counterexample is a theorem."

### Unit 507: T507
Paths: LeanCategories/Modules/FreeTorsionSplittingTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 4h
- [ ] T507 id = "T507"
    order = 12
    prerequisites = ["T501", "T005", "T502"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Show that the principal ideal hypothesis is needed. Let R = ℤ[√−5], w = 1 + √−5, I = (2, w) and g : R² → R, g(a, b) = 2a + w·b. Prove: the image of g is I; the kernel of g is isomorphic to I by (a, b) ↦ b, and is generated by (−w, 2) and (2 − √−5, w), where 2(2 − √−5) + w² = 0; hence the cokernel of the map R² → R² with these two columns is I. By T501 none of the three modules has a splitting, although R and R² are certified."
    acceptance = "`just test-file LeanCategories/Modules/FreeTorsionSplittingTests.lean` passes with the three refusals for the kernel, the image and the cokernel."

### Unit 508: T508
Paths: LeanCategories/Catalogue/Semantics/Modules/FreeTorsionSplitting.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 3h
- [ ] T508 id = "T508"
    order = 13
    prerequisites = ["T502", "T504", "T505", "T506", "T507"]
    requirements = ["FR-002", "FR-010"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Catalogue/Semantics/Modules/FreeTorsionSplitting.lean` with the registry rows: the category family `cat.modules_certified_free_torsion` over integral domains R with the functor `forget` to R-modules, the property category `cat.modules_free_torsion_split` as a full subcategory of R-modules, the factorization of `forget` through it, and the operations direct sum and tensor product at every domain, kernel, image and cokernel at principal ideal domains, Hom with finitely generated torsion part of the source, localization and base change with the hypotheses of T505 and T506. The certificate is chosen data: an operation returns a certificate and no uniqueness is stated."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` passes and lists both categories and the functor."

## Milestone v3.107: Complete registry of the algebraic categories
Deliverable: the check that each category of requirements FR-001 to FR-008 has its registry row and reaches the category of sets, with the measured success criteria
Inspect: open LeanCategories/Catalogue/Registry/SnapshotTests.lean for the list of rows and specs/009-algebraic-category-catalogue/spec.md for the measured table
Acceptance: just test-push

### Unit 013: T013
Paths: LeanCategories/Catalogue/Registry/SnapshotTests.lean, FOUNDATIONS.md, LeanCategories/All.lean, specs/009-algebraic-category-catalogue/tasks.md
Budget: 4h
- [ ] T013 id = "T013"
    order = 14
    prerequisites = ["T508"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Extend `Catalogue/Registry/SnapshotTests.lean` with `snap.findEntry?` and `snap.declarationNames?`: each of the categories integral domains, unique factorization domains, principal ideal domains, Euclidean domains, commutative rings with an ideal, modules and all modules over varying rings, groups, abelian groups, G-sets, presented groups, finitely generated abelian groups with and without a chosen decomposition, representations of a group, subgroups, chain complexes, Clifford and exterior algebras and the two categories of T508 has a row and a path of registered functors to `cat.sets`. A category without a row is a defect of the generated task that owns it and gets its row there. Update the paragraphs \"Lean realization status\" of FOUNDATIONS.md for these categories with the names of their declarations. Graded, differential graded and Lie algebras (FR-009) are checked in the closing tasks of `v5.16–v5.26` and `v5.27–v5.54`."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` passes with one assertion for each listed category, and each declaration name written in FOUNDATIONS.md occurs in `LeanCategories/`."

### Unit 014: T014
Paths: specs/009-algebraic-category-catalogue/spec.md, specs/009-algebraic-category-catalogue/quickstart.md, specs/009-algebraic-category-catalogue/tasks.md
Budget: 2h
- [ ] T014 id = "T014"
    order = 15
    prerequisites = ["T013"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Close the feature. Measure the rows SC-001 to SC-005 of spec.md and write the measured value beside each: rows registered, universal properties proved (quotient, localization, Clifford algebra, exterior algebra), the seven operations of FR-003 with the theorem of each, categories without a row, and `#print axioms` of the theorems of T005 and T502 to T507. Replace the commands of quickstart.md by `just test-file` with the test file of each row. This task changes no Lean file."
    acceptance = "`just test-push` and `just test-ci` pass at the revision of this commit, and each measured value equals the required one."
<!-- itree-task-document:v1:end -->
