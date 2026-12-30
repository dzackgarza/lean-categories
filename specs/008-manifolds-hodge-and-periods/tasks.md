# Tasks for manifolds, Hodge theory and period constructions [dzackgarza/lean-categories#40](https://github.com/dzackgarza/lean-categories/issues/40)
<!-- GENERATED FROM plan.json — DO NOT EDIT -->

- **Feature:** `008-manifolds-hodge-and-periods`
- **Workflow:** `owner-sdd`

<!-- itree-task-document:v1:start -->
## Milestone v5.465: Period domains of type IV as complex manifolds
Deliverable: Ω_T as an open submanifold of a quadric with its two components, the action of the orthogonal group and the tube model
Inspect: open LeanCategories/Geometry/TypeIVDomainTests.lean: a component of the domain of U ⊥ U is the product of two upper half planes
Acceptance: just test-push

### Unit U00: T001
Paths: FOUNDATIONS.md, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 0.5h
Agent: open-standard
- [x] T001 id = "T001"
    order = 0
    prerequisites = ["dzackgarza/lean-categories#39:T001"]
    requirements = ["FR-002", "FR-005", "FR-011", "FR-013", "FR-016"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Complete the definitions of Hodge structures, periods and their targets in FOUNDATIONS.md. Agent: open-standard. Sections 61 and 62 get the definitions and locators that the tasks below use. (1) Def. 61.4: Γ is an arithmetic subgroup of O(T); when Γ exchanges the components, [Ω_T/Γ] is equivalent to [Ω⁺/(Γ ∩ O⁺(T))]. (2) Def. 61.2 with the polarization convention: ψ polarizes a Hodge structure of weight n when i^{p−q}ψ(x, x̄) > 0 for nonzero x of type (p,q); for a point of Ω_T this holds for ψ = −(−,−) (Carlson, Müller-Stach, Peters, Period Mappings and Period Domains, chapters 1 and 4). (3) A new entry `{#def-coble-target}`, Definition 61.7, with research D6: T_Co = ⟨2⟩ ⊥ U(2) ⊥ E₈(2), Γ_Co = O(T_Co) (Dolgachev and Kondō, arXiv:1201.6093, §3, equations (3.6) and (3.7)). (4) Def. 62.5 with the logarithm of the monodromy in the form N(x) = (x, λ)e − (x, e)λ. (5) A new entry `{#def-mordell-weil}`, Definition 61.8, for Shioda's height pairing (Shioda, On the Mordell–Weil lattices, Comment. Math. Univ. St. Pauli 39 (1990), 211–240). The text is given in full. Full text: [records/units/T001.md](records/units/T001.md)."
    acceptance = "The first check command of the record prints `accepted: FOUNDATIONS.md` and the second one `anchors found` for def-coble-target and def-mordell-weil; `just test-commit` passes."

### Unit U01: T002
Paths: LeanCategories/Geometry/TypeIVDomain.lean, LeanCategories/Lattices/Valued/PeriodDomainData.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T002 id = "T002"
    order = 1
    prerequisites = ["T001", "dzackgarza/lean-categories#7:T530", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `periodDomain`, `mem_periodDomain_iff_realPart_imaginaryPart` in `TauCeti/LinearAlgebra/BilinearForm/PeriodDomain.lean`; the file `TauCeti/LinearAlgebra/BilinearForm/PeriodDomain/Plane.lean`. Differences: the set, membership by real and imaginary parts, the oriented positive plane. Left to do here: openness in the quadric and the two connected components. New file `Geometry/TypeIVDomain.lean` over the set `latticePeriodDomainData` of `Lattices/Valued/PeriodDomainData.lean`. Prove for T nondegenerate of signature (2, n), n ≥ 1: Ω_T is open in the quadric {(ω,ω) = 0}; it is nonempty; complex conjugation maps it to itself; and it has exactly two connected components, which conjugation exchanges. Proof of the last part: write ω = x + iy with x, y real; the condition says that x, y are orthogonal of equal positive norm, and the sign of the determinant of the projection of (x, y) to a fixed positive definite plane separates the two components, each of which is connected. For a form of signature (1, n) the set is empty, so the signature is a hypothesis of the count."
    acceptance = "`just test-file LeanCategories/Geometry/TypeIVDomain.lean` passes with `typeIVDomain_isOpen` and `typeIVDomain_components`."

### Unit U02: T500
Paths: LeanCategories/Geometry/ProjectiveManifold.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T500 id = "T500"
    order = 2
    prerequisites = ["T001", "dzackgarza/lean-categories#1:T124", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `contMDiffOn_affineChart` in `TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean`; `contMDiff_homeomorphProjectivization` in `TauCeti/Geometry/Manifold/Instances/ComplexProjectiveSpace/Projectivization.lean`; the file `TauCeti/Geometry/Manifold/Projectivization/Map.lean`. Differences: the compact complex manifold ℙⁿ(ℂ) with standard charts, compared with Mathlib's `Projectivization`. Left to do here: the statements for a space V without a basis that these files leave out. New file `Geometry/ProjectiveManifold.lean`. Give the projective space ℙ(V) of a complex vector space V of finite dimension (Mathlib `Projectivization ℂ V`) the quotient topology and the charts on the sets {ℓ ≠ 0} for linear forms ℓ, and prove that it is a compact Hausdorff complex manifold in the category of 002 T124, that the quotient map from V∖{0} is holomorphic and that linear automorphisms act by biholomorphic maps."
    acceptance = "`just test-file LeanCategories/Geometry/ProjectiveManifold.lean` passes with the manifold instance and the action."

### Unit U03: T501
Paths: LeanCategories/Geometry/TypeIVDomain.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T501 id = "T501"
    order = 3
    prerequisites = ["T002", "T500", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `exists_isSmoothEmbedding_of_local_regular_equations` in `TauCeti/Geometry/Manifold/RegularValue/LocalEquations.lean`. Differences: a subset cut out locally by regular equations is an embedded submanifold with the subspace topology, over ℝ or ℂ and in the analytic class. Left to do here: the regularity of the quadric at each point, which is the computation 2(ω, −) ≠ 0. Prove that the quadric Q_T = {[ω] : (ω,ω) = 0} of a nondegenerate form in ℙ(T_ℂ) is a complex submanifold of dimension n: at a point ω the differential of the form in a chart is 2(ω, −), which is nonzero because the form is nondegenerate. Define the complex manifold structure on Ω_T as the open submanifold and prove that its dimension is n and that its topology is the subspace topology of ℙ(T_ℂ)."
    acceptance = "`just test-file LeanCategories/Geometry/TypeIVDomain.lean` passes with the manifold instance on Ω_T of dimension rank T − 2."

### Unit U04: T502
Paths: LeanCategories/Geometry/TypeIVDomain.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T502 id = "T502"
    order = 4
    prerequisites = ["T501", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/LinearAlgebra/IntegralLattice/PeriodDomain.lean`. Differences: the action of the isometry group on the set. Left to do here: continuity, transitivity and the character on the components. Define the action of O(T_ℝ), hence of O(T), on Ω_T by biholomorphic maps and prove that it is continuous in both variables and transitive. Define the homomorphism O(T_ℝ) → {±1} that records whether g exchanges the components, the subgroup O⁺(T_ℝ) as its kernel and O⁺(T) = O(T) ∩ O⁺(T_ℝ). Prove that the reflection in a vector of positive norm exchanges the components and the reflection in a vector of negative norm does not. Hence O⁺(T) has index at most 2 in O(T)."
    acceptance = "`just test-file LeanCategories/Geometry/TypeIVDomain.lean` passes with the two reflection statements."

### Unit U05: T503
Paths: LeanCategories/Geometry/TypeIVDomain.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T503 id = "T503"
    order = 5
    prerequisites = ["T502", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/LinearAlgebra/BilinearForm/PeriodDomain/Plane.lean`. Differences: points of the period domain and oriented positive planes. Left to do here: the statement as a homeomorphism. Prove the comparison with planes: [x + iy] ↦ the real plane spanned by x and y with the orientation (x, y) is an O(T_ℝ)-equivariant homeomorphism from Ω_T to the space of oriented positive definite planes in T_ℝ; conjugation corresponds to the change of orientation."
    acceptance = "`just test-file LeanCategories/Geometry/TypeIVDomain.lean` passes with the equivariant homeomorphism."

### Unit U06: T504
Paths: LeanCategories/Geometry/TypeIVDomain.lean, LeanCategories/Geometry/TypeIVDomainTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T504 id = "T504"
    order = 6
    prerequisites = ["T501"]
    requirements = ["FR-001"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Tube model. Let T = U ⊥ K with U = ⟨e, f⟩ and K of signature (1, n−1). Prove that z ↦ [f + z − ½(z,z)e] is a biholomorphic map from {z ∈ K_ℂ : (Im z, Im z) > 0} to Ω_T; the vector satisfies (ω,ω) = 0 and (ω, ω̄) = 2(Im z, Im z). Test: for K = U with basis e', f' it is (z, w) ↦ [f + ze' + wf' − zw·e], with (ω, ω̄) = 4·Im z·Im w, and the component with Im z, Im w > 0 is ℍ × ℍ."
    acceptance = "`just test-file LeanCategories/Geometry/TypeIVDomainTests.lean` passes with the biholomorphic map from ℍ × ℍ to a component of the domain of U ⊥ U."

## Milestone v5.466: Arithmetic quotients and Heegner divisors
Deliverable: the quotient stack of a period domain by an arithmetic group, its coarse space and the Heegner divisors
Inspect: open LeanCategories/Analytic/ArithmeticQuotientTests.lean: the element −1 fixes every period point, is kept in the stack and is lost in the coarse quotient
Acceptance: just test-push

### Unit U07: T003
Paths: LeanCategories/Analytic/ArithmeticQuotient.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T003 id = "T003"
    order = 7
    prerequisites = ["T502"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Analytic/ArithmeticQuotient.lean`. Define an arithmetic subgroup Γ of O(T): a subgroup of finite index, through `FiniteIndexSubgroup` of `Lattices/Valued/Cusps.lean`. Prove that Γ acts properly discontinuously on Ω_T: for compact sets K₁, K₂ only finitely many g ∈ Γ satisfy gK₁ ∩ K₂ ≠ ∅ (Mathlib `ProperlyDiscontinuousSMul`). Proof: O(T_ℝ) acts properly on the space of positive definite planes, because a plane P defines the positive definite majorant of the form, and the lattice T has finitely many vectors of bounded norm for each majorant. Deduce that stabilizers in Γ are finite."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotient.lean` passes with the instance of proper discontinuity and the finite stabilizers."

### Unit U08: T505
Paths: LeanCategories/Analytic/ArithmeticQuotient.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T505 id = "T505"
    order = 8
    prerequisites = ["T003", "dzackgarza/lean-categories#1:T125"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the quotient stack [Ω_T/Γ] over the site of complex analytic spaces of 002 T125 with open coverings. Its value at an analytic space B is the groupoid of pairs (P, φ): P → B a principal covering space with group Γ, φ : P → Ω_T a Γ-equivariant holomorphic map; morphisms are isomorphisms of coverings compatible with φ. Define the pullback functors, the pseudofunctor and the projection Ω_T → [Ω_T/Γ] given by the trivial covering."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotient.lean` passes with `periodStack T Γ` and its pullback isomorphisms."

### Unit U09: T506
Paths: LeanCategories/Analytic/ArithmeticQuotient.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T506 id = "T506"
    order = 9
    prerequisites = ["T505", "dzackgarza/lean-categories#39:T519"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Prove that [Ω_T/Γ] is a stack for open coverings: covering spaces with action glue, and equivariant holomorphic maps glue because holomorphy is local. Use the notion `Pseudofunctor.IsStack` as in feature 007 T519. Prove that the 2-fibre product of B → [Ω_T/Γ] with Ω_T is the covering P."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotient.lean` passes with the stack instance."

### Unit U10: T507
Paths: LeanCategories/Analytic/ArithmeticQuotient.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T507 id = "T507"
    order = 10
    prerequisites = ["T003"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the coarse quotient: the orbit space Γ∖Ω_T with the quotient topology and the sheaf of functions whose pullback to Ω_T is holomorphic and Γ-invariant. Prove that it is Hausdorff, that it is a locally ringed space over ℂ, that for a free action it is a complex manifold with Ω_T as covering, and define the morphism from [Ω_T/Γ] to it. That it is a normal complex space for every Γ is Cartan's theorem and is not stated."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotient.lean` passes with `coarsePeriodQuotient` and the manifold structure for free actions."

### Unit U11: T508
Paths: LeanCategories/Analytic/ArithmeticQuotient.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T508 id = "T508"
    order = 11
    prerequisites = ["T506"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Let Γ ⊆ O(T) contain an element that exchanges the components and let Ω⁺ be a component. Prove that the inclusion induces an equivalence [Ω⁺/(Γ ∩ O⁺(T))] ≃ [Ω_T/Γ]: a covering P with φ corresponds to its open and closed subset φ^{-1}(Ω⁺). For Γ ⊆ O⁺(T) the quotient [Ω_T/Γ] is the disjoint union of the two quotients."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotient.lean` passes with both statements."

### Unit U12: T509
Paths: LeanCategories/Analytic/ArithmeticQuotientTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T509 id = "T509"
    order = 12
    prerequisites = ["T507", "T508"]
    requirements = ["FR-002"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Tests. (a) −1 ∈ O⁺(T) acts trivially on Ω_T, so for Γ ∋ −1 the automorphism group of each object of [Ω_T/Γ] over the one-point space contains −1, while the coarse quotient has no automorphisms. (b) For Γ = {±1} the coarse quotient is Ω_T and the morphism from the stack to it is not an equivalence. (c) The automorphism group of the point given by ω is the stabilizer of [ω] in Γ."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotientTests.lean` passes with (a), (b) and (c)."

### Unit U13: T004
Paths: LeanCategories/Analytic/ArithmeticQuotient.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T004 id = "T004"
    order = 13
    prerequisites = ["T507", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `periodHyperplane` in `TauCeti/LinearAlgebra/BilinearForm/PeriodDomain.lean`; the file `TauCeti/LinearAlgebra/IntegralLattice/Enriques/PeriodLocus.lean`. Differences: the hyperplane section of one vector and the complement of the (−2)-hyperplanes for the Enriques lattice. Left to do here: local finiteness and the descent to the quotient. Heegner divisors. For δ ∈ T primitive with (δ,δ) < 0 let H_δ = {[ω] ∈ Ω_T : (ω, δ) = 0}. Prove that H_δ is a closed complex submanifold of codimension 1 and is the period domain of δ^⊥, of signature (2, n−1), for n ≥ 2. The label of δ is the triple of its norm, its divisibility div(δ) (the positive generator of (δ, T)) and its Γ-orbit. Define the divisor of a label as the image of the union of the H_δ over the orbit, prove that this union is locally finite because the set of δ of fixed norm with H_δ meeting a compact set is finite, and prove H_δ = H_{−δ}. For (δ,δ) ≥ 0 the set H_δ is empty when δ ≠ 0."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotient.lean` passes with `heegnerDivisor` and its local finiteness."

### Unit U14: T510
Paths: LeanCategories/Analytic/ArithmeticQuotientTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 2h
Agent: standard
- [ ] T510 id = "T510"
    order = 14
    prerequisites = ["T004"]
    requirements = ["FR-003"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Test with T = U ⊥ U and δ = e − f, δ² = −2, div(δ) = 1: in the tube coordinates (z, w) of T504 the pairing (ω, δ) equals 1 + zw up to sign, so H_δ is {zw = −1}, and with δ = e' − f' it is the diagonal z = w. The two vectors lie in one orbit of O(T)."
    acceptance = "`just test-file LeanCategories/Analytic/ArithmeticQuotientTests.lean` passes with the two equations."

## Milestone v5.467: Local systems, variations of Hodge structure and period maps
Deliverable: local systems with monodromy, polarized variations, the period map as a morphism of stacks and the period target of the Coble family
Inspect: open LeanCategories/Geometry/PeriodMapTests.lean: the period map of a pulled-back variation is the composite, and the Coble target has dimension 9
Acceptance: just test-push

### Unit U15: T005
Paths: LeanCategories/Topology/LocalSystem.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T005 id = "T005"
    order = 15
    prerequisites = ["T001", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `CoveringSpace` in `TauCeti/Topology/Covering/Category.lean`; the file `TauCeti/Topology/Covering/Monodromy/Basic.lean`. Differences: covering spaces and the monodromy functor to sets. Left to do here: local systems with values in a category. New file `Topology/LocalSystem.lean`. For a topological space B and a category C define local systems as functors from Mathlib `FundamentalGroupoid B` to C and, for C the category of abelian groups and B locally path-connected and semilocally simply connected, prove the equivalence with locally constant sheaves through covering spaces (Mathlib `monodromyFunctor`). Define pullback along continuous maps, tensor products, duals and constant local systems. The hypotheses on B are needed: over the Hawaiian earring a representation of the fundamental group need not come from a covering space."
    acceptance = "`just test-file LeanCategories/Topology/LocalSystem.lean` passes with `LocalSystem` and the equivalence."

### Unit U16: T511
Paths: LeanCategories/Topology/LocalSystem.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T511 id = "T511"
    order = 16
    prerequisites = ["T005", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `monodromyEquivalence` in `TauCeti/AlgebraicTopology/UniversalCover/Classification/Monodromy/Equivalence.lean`. Differences: covering spaces of a path-connected, locally path-connected, semilocally simply connected space are equivalent to sets with an action of π₁. Left to do here: values in a category C and the marking statement. For B path-connected with a base point b prove that evaluation at b is an equivalence between local systems in C and objects of C with an action of π₁(B, b), and define the monodromy representation. Define a marking of a local system V of lattices by a lattice T: an isomorphism of V with the constant local system T; it exists exactly when the monodromy is trivial and V_b ≅ T. Define the monodromy group as the image of the representation in Aut(V_b)."
    acceptance = "`just test-file LeanCategories/Topology/LocalSystem.lean` passes with `monodromyRepresentation` and the marking criterion."

### Unit U17: T512
Paths: LeanCategories/Topology/LocalSystemTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 2h
Agent: standard
- [ ] T512 id = "T512"
    order = 17
    prerequisites = ["T511"]
    requirements = ["FR-004"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Test on the circle: for the double covering z ↦ z² the direct image of the constant sheaf ℤ is the local system with fibre ℤ² whose monodromy along the generator is the exchange of the two coordinates. It has no marking."
    acceptance = "`just test-file LeanCategories/Topology/LocalSystemTests.lean` passes with the matrix ((0,1),(1,0))."

### Unit U18: T006
Paths: LeanCategories/Geometry/VariationOfHodgeStructure.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T006 id = "T006"
    order = 18
    prerequisites = ["T511", "T501", "dzackgarza/lean-categories#1:T043", "dzackgarza/lean-categories#7:T526", "dzackgarza/lean-categories#7:T529"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Geometry/VariationOfHodgeStructure.lean`. For a complex manifold B define a polarized variation of Hodge structure of weight w: a local system V of finitely generated free abelian groups, the holomorphic bundle 𝒱 = V ⊗ 𝒪_B with its flat connection ∇ (Mathlib `CovariantDerivative`), a decreasing filtration F^• by holomorphic subbundles with ∇F^p ⊆ F^{p−1} ⊗ Ω¹_B, a pure Hodge structure of weight w on each fibre (F^p ⊕ conj F^{w−p+1} = 𝒱_b), and a flat form ψ with the sign convention of FOUNDATIONS Def. 61.2. Define morphisms, which preserve ψ, and the pullback along holomorphic maps. The definition over a period domain from 002 T043 becomes an instance, and no second definition of variation remains."
    acceptance = "`just test-file LeanCategories/Geometry/VariationOfHodgeStructure.lean` passes with `PolarizedVHS`, its category and its pullback functors."

### Unit U19: T513
Paths: LeanCategories/Geometry/VariationOfHodgeStructure.lean, LeanCategories/Geometry/VariationOfHodgeStructureTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T513 id = "T513"
    order = 19
    prerequisites = ["T006", "T504"]
    requirements = ["FR-005"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Construct the constant variation and the tautological variation of weight 2 over Ω_T: V = T, F² the line ω, F¹ = ω^⊥, F⁰ = T_ℂ, ψ = −(−,−). Prove Griffiths transversality ∇F² ⊆ F¹ ⊗ Ω¹ from the derivative of (ω,ω) = 0, and the signs: ψ is negative on (ω, ω̄), where i^{2−0} = −1, and the form is negative definite on the real part of type (1,1). The sign of ψ is opposite to the lattice form because Ω_T uses positive lines."
    acceptance = "`just test-file LeanCategories/Geometry/VariationOfHodgeStructureTests.lean` passes: over ℍ × ℍ the tautological variation of U ⊥ U satisfies all conditions."

### Unit U20: T007
Paths: LeanCategories/Geometry/PeriodMap.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T007 id = "T007"
    order = 20
    prerequisites = ["T513", "T505"]
    requirements = ["FR-006"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Geometry/PeriodMap.lean`. Let V be a polarized variation of weight 2 over a connected complex manifold B whose fibres are isometric to (T, −(−,−)) with F² of rank 1, and let Γ ⊆ O(T) contain the image of the monodromy. Construct the period map B → [Ω_T/Γ]: P is the covering of isometries T → V_b up to the chosen reduction to Γ, and φ sends an isometry to the line of F²_b in T_ℂ. Prove that φ is holomorphic and equivariant. For a marked variation the covering is trivial and the period map lifts to B → Ω_T. Prove that the variation over B is the pullback of the tautological one of T513."
    acceptance = "`just test-file LeanCategories/Geometry/PeriodMap.lean` passes with `periodMap` and `markedPeriodMap`."

### Unit U21: T514
Paths: LeanCategories/Geometry/PeriodMap.lean, LeanCategories/Geometry/PeriodMapTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T514 id = "T514"
    order = 21
    prerequisites = ["T007"]
    requirements = ["FR-006"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Functoriality. For a holomorphic map h : B' → B prove that the period map of h^*V is isomorphic to the composite of h with the period map of V, with the coherence for two composable maps, and that for Γ ⊆ Γ' the period map to [Ω_T/Γ'] is the composite with [Ω_T/Γ] → [Ω_T/Γ']."
    acceptance = "`just test-file LeanCategories/Geometry/PeriodMapTests.lean` passes with the base change statement."

### Unit U22: T515
Paths: LeanCategories/Geometry/PeriodMap.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T515 id = "T515"
    order = 22
    prerequisites = ["T514", "dzackgarza/lean-categories#39:T011"]
    requirements = ["FR-006"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the period map of a moduli problem: let ℳ be a pseudofunctor into groupoids on complex manifolds (as in 007 T011, on this site) with a morphism of pseudofunctors ℳ → PVHS that sends a family to a variation of the type of T007 together with a reduction of its monodromy to Γ. Prove that T007 and T514 define a morphism of stacks ℳ → [Ω_T/Γ], and that it is an equivalence for ℳ equal to the stack of such variations with Γ-structure whose period map is given."
    acceptance = "`just test-file LeanCategories/Geometry/PeriodMap.lean` passes with `modularPeriodMap`."

### Unit U23: T516
Paths: LeanCategories/Geometry/PeriodMapTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T516 id = "T516"
    order = 23
    prerequisites = ["T515", "T508"]
    requirements = ["FR-006"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Worked example: the morphism from a base to a monodromy quotient of a period domain. For Γ ⊆ O⁺(T) acting freely on Ω⁺ let B = Γ∖Ω⁺ with the quotient of the tautological variation. Prove that its monodromy group is Γ and that its period map B → [Ω⁺/Γ] is an equivalence with the stack of the manifold B. This is the classical truncation of the derived period map of Di Natale and Holstein, The global derived period map, arXiv:1607.05984; the derived statement is not part of this feature."
    acceptance = "`just test-file LeanCategories/Geometry/PeriodMapTests.lean` passes with the equivalence."

### Unit U24: T008
Paths: LeanCategories/Lattices/Valued/CoblePeriodTarget.lean, LeanCategories/Lattices/Valued/CoblePeriodTargetTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T008 id = "T008"
    order = 24
    prerequisites = ["T001"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Lattices/Valued/CoblePeriodTarget.lean` over the existing `cobleLattice` with basis h of norm 2, U(2) and E₈(2), and the group `cobleGammaCo`, which `cobleGammaCo_eq_top` identifies with O(T_Co). State the results of research D6 as theorems: signature (2,9) from `cobleFiniteLattice_integralSignature`, determinant −2¹¹, discriminant group (ℤ/2)¹¹, the discriminant form is odd (h/2 has value 1/2), and an isometry T_Co ≅ I_{2,9}(2) from an explicit unimodular change of basis of ⟨1⟩ ⊥ U ⊥ E₈. The source is Dolgachev and Kondō, arXiv:1201.6093, §3, equations (3.6) and (3.7)."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/CoblePeriodTargetTests.lean` passes: the signature (2,9), the determinant −2¹¹ and the discriminant group (ℤ/2)¹¹ of the declared lattice are proved."

### Unit U25: T517
Paths: LeanCategories/Geometry/PeriodMap.lean, LeanCategories/Geometry/PeriodMapTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T517 id = "T517"
    order = 25
    prerequisites = ["T008", "T508", "T514"]
    requirements = ["FR-007"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the period target of the Coble family as [Ω_{T_Co}/O(T_Co)]. Prove that O(T_Co) exchanges the components, by the reflection in h with h² = 2, which preserves T_Co because (h, T_Co) = 2ℤ; hence the target is equivalent to [Ω⁺/O⁺(T_Co)], of dimension 9. Define the period map of a family whose variation has fibres (T_Co, −(−,−)). No family of Coble surfaces is constructed here, and no statement about its image is made."
    acceptance = "`just test-file LeanCategories/Geometry/PeriodMapTests.lean` passes with the equivalence and the dimension 9."

## Milestone v5.468: Cusps and compactifications of arithmetic quotients
Deliverable: the cusp poset, the Baily–Borel compactification as a Proj, toroidal data and semitoroidal compactifications
Inspect: In `BailyBorelTests.lean` check that the cusps of O⁺(U ⊥ U ⊥ E₈) have one line orbit, one plane orbit and a single incidence edge. In `ToroidalTests.lean` compare the arrangement semifan with the Coxeter fan at the zero-dimensional cusp.
Acceptance: just test-push

### Unit U26: T009
Paths: LeanCategories/Analytic/BailyBorel.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T009 id = "T009"
    order = 26
    prerequisites = ["T003"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Analytic/BailyBorel.lean`. Use the primitive isotropic submodules of rank 1 and 2 (`PrimitiveIsotropic`) and their Γ-orbits (`CuspOrbits`) of `Lattices/Valued/Cusps.lean`. Define the cusp poset of (T, Γ): the 0-dimensional cusps are the orbits of lines I, the 1-dimensional cusps are the orbits of planes J, and [I] ≤ [J] when some representatives satisfy I ⊂ J, compared with `CuspIncidence`. Define the rational boundary component of J as the upper half plane of lines in J_ℂ of a fixed orientation and of I as a point, and prove that the stabilizer of J in Γ acts on it through a subgroup of finite index in GL(J)."
    acceptance = "`just test-file LeanCategories/Analytic/BailyBorel.lean` passes with `cuspPoset` and the action on boundary components."

### Unit U27: T537
Paths: LeanCategories/Lattices/Valued/EvenUnimodularRankEight.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T537 id = "T537"
    order = 27
    prerequisites = ["T001", "dzackgarza/lean-categories#280:T40103", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-008", "FR-014"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `nonempty_isometry_typeE₈RootLattice_of_isEven` in `TauCeti/LinearAlgebra/IntegralLattice/PosDef/SmallRankUnimodular.lean`. Differences: positive definite unimodular even ℤ-lattices of rank 8. Left to do here: the translation to the project's lattices. New file `Lattices/Valued/EvenUnimodularRankEight.lean`. Prove that each even unimodular positive definite ℤ-lattice of rank 8 is isometric to the root lattice E₈. Neither Mathlib nor this repository has this statement, and the uniqueness of `034.even-unimodular` covers only indefinite lattices. Proof by 2-neighbours with `lattice-genera.neighbour-graph`: the graph of the genus is connected, so it is enough that each even 2-neighbour of E₈ is isometric to E₈. The even 2-neighbours correspond to the 135 nonzero vectors of E₈/2E₈ with N(x)/2 ≡ 0 mod 2; the 2160 vectors of norm 4 of E₈ map onto them with fibres of 16 elements, and the Weyl group acts transitively on the vectors of norm 4, so all neighbours are isometric, and one of them is computed to be E₈."
    acceptance = "`just test-file LeanCategories/Lattices/Valued/EvenUnimodularRankEight.lean` passes with `evenUnimodular_rank_eight_equiv_E8` and the count 2160 = 135 · 16."

### Unit U28: T518
Paths: LeanCategories/Analytic/BailyBorelTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T518 id = "T518"
    order = 28
    prerequisites = ["T009", "T537", "dzackgarza/lean-categories#280:T40071"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Compute the cusps of Γ = O⁺(U ⊥ U ⊥ E₈). T is even unimodular of signature (2,10). A primitive isotropic line I splits off a hyperbolic plane and I^⊥/I is even unimodular of signature (1,9), hence isometric to U ⊥ E₈; there is one orbit. For a plane J the lattice J^⊥/J is even unimodular and negative definite of rank 8, hence isometric to E₈; there is one orbit. The first classification is `034.even-unimodular`, the second is T537. The incidence graph is a single edge."
    acceptance = "`just test-file LeanCategories/Analytic/BailyBorelTests.lean` passes: one 0-dimensional cusp, one 1-dimensional cusp, and the first lies below the second."

### Unit U29: T519
Paths: LeanCategories/Analytic/BailyBorel.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T519 id = "T519"
    order = 29
    prerequisites = ["T009", "T504"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define modular forms of weight k ≥ 0 for Γ ⊆ O⁺(T): holomorphic functions F on the cone over Ω⁺ in T_ℂ, homogeneous of degree −k and Γ-invariant, whose Fourier expansion at each 0-dimensional cusp, in the tube coordinates of T504, has exponents in the closure of the positive cone. The condition at the cusps is stated for every n; for n larger than the Witt index of T it follows from the others by Koecher's principle, which is not used. Prove that the forms of all weights are a graded ℂ-algebra and an integral domain."
    acceptance = "`just test-file LeanCategories/Analytic/BailyBorel.lean` passes with `modularForms T Γ` as a graded algebra."

### Unit U30: T520
Paths: LeanCategories/Analytic/BailyBorel.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T520 id = "T520"
    order = 30
    prerequisites = ["T519"]
    requirements = ["FR-008"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the Baily–Borel compactification as the scheme Proj of the graded algebra of T519 over ℂ. Prove functoriality for Γ' ⊆ Γ of finite index as a rational map defined where the forms of Γ have no common zero. State in the module text that finite generation of the algebra, projectivity and the comparison of the open part with Γ∖Ω⁺ are the theorem of Baily and Borel and are not claimed."
    acceptance = "`just test-file LeanCategories/Analytic/BailyBorel.lean` passes with `bailyBorel T Γ : Scheme`."

### Unit U31: T010
Paths: LeanCategories/Analytic/Toroidal.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T010 id = "T010"
    order = 31
    prerequisites = ["T009"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Analytic/Toroidal.lean`. For a primitive isotropic line I = ℤe let K = I^⊥/I of signature (1, n−1), C the positive cone of K_ℝ determined by Ω⁺ and C^rc the convex hull of the rational points of its closure. Define a toroidal datum for (T, Γ): for each I a decomposition Σ_I of C^rc into rational polyhedral cones that is locally finite in C, invariant under the stabilizer Γ_I with finitely many orbits of cones, and compatible with isometries g ∈ Γ, gΣ_I = Σ_{gI}. Prove that the compatibility along a 1-dimensional cusp J ⊃ I is automatic: the cone of J is the single ray J/I ⊗ ℝ₊ in the boundary of C."
    acceptance = "`just test-file LeanCategories/Analytic/Toroidal.lean` passes with `ToroidalDatum` and the statement on 1-dimensional cusps."

### Unit U32: T521
Paths: LeanCategories/Analytic/ToroidalTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T521 id = "T521"
    order = 32
    prerequisites = ["T010", "T518", "dzackgarza/lean-categories#8:T510"]
    requirements = ["FR-009"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Construct the datum of the Coxeter fan at the cusp of O⁺(U ⊥ U ⊥ E₈). There K = U ⊥ E₈ and the reflection group of K in its vectors of norm −2 has Vinberg's fundamental chamber with 10 walls, whose diagram is E₁₀; use `Lattices/Valued/VinbergE10Chamber.lean`, where `e10Lattice` is K with the form multiplied by 2 and has the same chamber. The cones are the faces of the images of the chamber, by the Wythoff functor of 006 T510 for the trivial subset. Every face that meets the boundary of the cone meets it in rational isotropic rays, because the chamber has finite volume."
    acceptance = "`just test-file LeanCategories/Analytic/ToroidalTests.lean` passes with a `ToroidalDatum` whose maximal cones form one orbit."

### Unit U33: T011
Paths: LeanCategories/Analytic/Toroidal.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T011 id = "T011"
    order = 33
    prerequisites = ["T010", "dzackgarza/lean-categories#1:T117"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define a semifan for (T, Γ) with the axioms of Looijenga (arXiv:math/0201218v2, §6) through 002 T117: for each I a locally rational decomposition of C^rc, whose cones need not be polyhedral, invariant under Γ, such that for I ⊂ J the vector space spanned by the cones that belong to J, taken in J^⊥/J, does not depend on I. Connect the predicate `IsAdmissibleDecomposition` and the arrangement `semifanArrangement` of `Lattices/Valued/SemifanArrangement.lean`. Prove that a toroidal datum is a semifan and that the trivial decomposition, with the open cone C and its rational boundary rays, is a semifan; for n ≥ 3 the latter is not a toroidal datum."
    acceptance = "`just test-file LeanCategories/Analytic/Toroidal.lean` passes with `Semifan` and the two instances."

### Unit U34: T522
Paths: LeanCategories/Analytic/Toroidal.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T522 id = "T522"
    order = 34
    prerequisites = ["T011", "T507"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the semitoroidal compactification of a semifan Σ as a locally ringed space. For a cone σ of Σ_I let V_σ be the complex span of σ in K_ℂ, and for J the subspace of J^⊥/J of the axiom; the boundary stratum of σ is the image of Ω⁺ under the projection of ℙ(T_ℂ) from the corresponding subspace of I^⊥. The space is Γ∖(Ω⁺ ⊔ strata) with the topology generated by the sets of Looijenga, §6, and the sheaf of continuous functions that are holomorphic on each stratum. Prove that Γ∖Ω⁺ is open and dense in it, and that a refinement of semifans gives a morphism."
    acceptance = "`just test-file LeanCategories/Analytic/Toroidal.lean` passes with `semitoroidalCompactification` and the open dense embedding."

### Unit U35: T523
Paths: LeanCategories/Analytic/ToroidalTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T523 id = "T523"
    order = 35
    prerequisites = ["T522"]
    requirements = ["FR-010"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Test with an arrangement. Let T = U ⊥ U ⊥ E₈ and take the hyperplanes δ^⊥ for all δ ∈ T with δ² = −2. Prove that the traces of these hyperplanes on the cones C of T010 define the arrangement semifan by `semifanArrangement`, and that it equals the Coxeter fan of T521 at the 0-dimensional cusp. State in the module text that for a Heegner divisor H_δ the closure in a semitoroidal compactification of Γ∖Ω⁺ is not identified with a semitoroidal compactification of the divisor; no declaration makes that identification."
    acceptance = "`just test-file LeanCategories/Analytic/ToroidalTests.lean` passes with the equality of the two decompositions."

## Milestone v5.469: Kulikov degenerations and their dual complexes
Deliverable: semistable degenerations of K3 surfaces, their monodromy with type I, II or III, and the integral-affine sphere of a type III degeneration
Inspect: open LeanCategories/Geometry/KulikovDegenerationTests.lean: the tetrahedron with four planes blown up in 24 points
Acceptance: just test-push

### Unit U36: T012
Paths: LeanCategories/Geometry/KulikovDegeneration.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T012 id = "T012"
    order = 36
    prerequisites = ["T005", "dzackgarza/lean-categories#1:T124", "dzackgarza/lean-categories#1:T125", "dzackgarza/lean-categories#39:T002", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `IsK3` in `TauCeti/AlgebraicGeometry/K3Surface/Basic.lean`. Differences: K3 surfaces over a field. Left to do here: Kulikov degenerations. New file `Geometry/KulikovDegeneration.lean`. Define a Kulikov degeneration: a proper holomorphic map π : X → Δ from a complex manifold of dimension 3 to the unit disc, smooth over Δ∖{0} with K3 surfaces as fibres, whose central fibre X₀ is a reduced divisor with simple normal crossings, and a trivialization of the canonical bundle K_X. A K3 surface is a compact connected complex manifold of dimension 2 with trivial canonical bundle and H¹(𝒪) = 0. Inputs: 002 T124, 002 T125, 007 T002. The existence of such a model for a given family is the theorem of Kulikov and of Persson and Pinkham and is not claimed."
    acceptance = "`just test-file LeanCategories/Geometry/KulikovDegeneration.lean` passes with `KulikovDegeneration` and, for a K3 surface X₁, the projection X₁ × Δ → Δ as an instance."

### Unit U37: T524
Paths: LeanCategories/Geometry/KulikovDegeneration.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T524 id = "T524"
    order = 37
    prerequisites = ["T012", "T511"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the monodromy M of the local system R²π_*ℤ on Δ∖{0} along the positive generator. State unipotency of M as the hypothesis `IsUnipotentMonodromy`, which holds for reduced normal crossings by a theorem that is not proved here. Define N = log M = Σ_{k≥1} (−1)^{k−1}(M−1)^k/k on H² ⊗ ℚ and the type: I when N = 0, II when N ≠ 0 = N², III when N² ≠ 0 = N³. Prove that N is skew for the cup form, that the types exclude each other, and that N³ = 0 when the variation has weight 2 and N maps F^p to F^{p−1} in the limit, given as a hypothesis."
    acceptance = "`just test-file LeanCategories/Geometry/KulikovDegeneration.lean` passes with `monodromyLog` and `degenerationType`."

### Unit U38: T525
Paths: LeanCategories/Lattices/Valued/IsotropicNilpotent.lean, LeanCategories/Geometry/KulikovDegenerationTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T525 id = "T525"
    order = 38
    prerequisites = ["T012"]
    requirements = ["FR-011"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Lattices/Valued/IsotropicNilpotent.lean`. For a lattice L, a primitive isotropic e and λ ∈ e^⊥ define N(x) = (x, λ)e − (x, e)λ on L ⊗ ℚ. Prove: N is skew; N(e) = 0; N(λ) = (λ,λ)e; N²(x) = −(λ,λ)(x, e)e; N³ = 0. Hence N² ≠ 0 exactly when (λ,λ) ≠ 0, and for (λ,λ) = 0 one has N ≠ 0 exactly when λ is not a rational multiple of e. Prove that exp(N) is an isometry."
    acceptance = "`just test-file LeanCategories/Geometry/KulikovDegenerationTests.lean` passes: in U ⊥ U ⊥ ⟨−2⟩ with e = e₁, λ = e₂ + 2f₂ one has (λ,λ) = 4, N²(f₁) = −4e₁ and N³ = 0; with λ = e₂ one has N ≠ 0 = N²."

### Unit U39: T013
Paths: LeanCategories/Geometry/KulikovDegeneration.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T013 id = "T013"
    order = 39
    prerequisites = ["T524"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the dual complex of a degeneration: a vertex for each component V_i of X₀, an edge for each double curve, a triangle for each triple point, with the incidence of the strata; for components that meet in several curves it is a Δ-complex and not a simplicial complex (`Topology/DeltaComplex.lean`). For a type III degeneration define the normalized double curve D_i on V_i, a cycle of rational curves with (V_i, D_i) an anticanonical pair, and state that the complex is a triangulated 2-sphere as the property `IsSphereComplex`; it is an input of T526 and is proved for the example of T527."
    acceptance = "`just test-file LeanCategories/Geometry/KulikovDegeneration.lean` passes with `dualComplex` and `IsSphereComplex`."

### Unit U40: T526
Paths: LeanCategories/Geometry/KulikovDegeneration.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T526 id = "T526"
    order = 40
    prerequisites = ["T013", "dzackgarza/lean-categories#1:T124"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Construct the integral-affine structure with singularities of a type III dual complex, with the atlases of 002 T124. Each triangle is the standard triangle of area 1/2 of ℤ². Around the vertex v_i with neighbours e₁,…,e_n in cyclic order, corresponding to the components D_{ij} of D_i, glue neighbouring triangles by e_{j−1} + e_{j+1} = d_j e_j with d_j = −D_{ij}² on V_i. For n ≥ 3 and smooth D_{ij}; the edges glue consistently because D_{ij}²|_{V_i} + D_{ij}²|_{V_j} = −2 (the triple point formula). Define the charge Q(V, D) = 12 − D² − n, where D² = Σ D_j² + 2n, and prove that Q = 0 for toric pairs, in which case the structure extends over the vertex."
    acceptance = "`just test-file LeanCategories/Geometry/KulikovDegeneration.lean` passes with the atlas on the complement of the vertices and `charge`."

### Unit U41: T527
Paths: LeanCategories/Geometry/KulikovDegenerationTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T527 id = "T527"
    order = 41
    prerequisites = ["T526", "T525"]
    requirements = ["FR-012"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Example: the combinatorial data of the degeneration of a quartic surface to a tetrahedron of planes. Four components, each ℙ² with the triangle of coordinate lines; each of the 6 edges carries 4 of the 24 singular points of the total space, which are resolved by blowing up points on one of the two adjacent planes. Prove for the resulting data: D_{ij}² on both sides adds up to 1 + 1 − 4 = −2; the complex is the boundary of a tetrahedron, with 4 vertices, 6 edges and 4 triangles and Euler number 2; the charge of an unblown plane is 12 − 9 − 3 = 0 and each blowup adds 1, so the total charge is 24; the number of triple points 4 equals (λ,λ) in the normal form of T525."
    acceptance = "`just test-file LeanCategories/Geometry/KulikovDegenerationTests.lean` passes with total charge 24, the sum −2 for each edge and the sphere property."

## Milestone v5.470: Compute the cohomology and divisor lattices of complex surfaces
Deliverable: The cup product, first Chern class and Hodge decomposition identify the Néron–Severi and transcendental lattices of a smooth projective surface. Automorphisms act by Hodge isometries, and a point blowup adds an orthogonal exceptional class of square −1.
Inspect: In `LeanCategories/Geometry/SurfaceLatticesTests.lean` recover U and zero transcendental lattice for ℙ¹ × ℙ¹ and interchange the rulings. For the plane blown up in k points check I_{1,k} and K² = 9 − k.
Acceptance: just test-push

### Unit U42: T538
Paths: LeanCategories/Geometry/ComplexPoints.lean, LeanCategories/Topology/NeronSeveriCohomologyData.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T538 id = "T538"
    order = 42
    prerequisites = ["T500", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Already formalized. Take from TauCeti at `454fb9bf9e` (Apache-2.0): `complexSchemeAnalytification` in `TauCeti/Geometry/ComplexAnalyticSpace/SchemeAnalytification.lean`; the file `TauCeti/Geometry/ComplexAnalyticSpace/ComplexPoint.lean`; the file `TauCeti/Geometry/ComplexAnalyticSpace/Manifold.lean`. Differences: analytification of schemes locally of finite type over ℂ as a functor, with the points X(ℂ). Left to do here: the manifold of a smooth scheme in the project's category, if the files stop at the analytic space. New file `Geometry/ComplexPoints.lean`. For a scheme X locally of finite type over ℂ define the set X(ℂ) with the analytic topology: for a closed subscheme of 𝔸ⁿ the subspace topology of ℂⁿ, glued over affine opens; prove independence of the embedding, functoriality and that X(ℂ) is Hausdorff for X separated and compact for X proper. For X smooth of pure dimension d construct the complex manifold X^an of dimension d. Prove (ℙⁿ_ℂ)^an ≅ ℙ(ℂ^{n+1}) of T500. Correct `Topology/NeronSeveriCohomologyData.lean`: `SchemeIntegralH2Data` takes the singular cohomology of the underlying space of the scheme, which has the Zariski topology and gives the wrong group (for ℙ¹ over ℂ it is 0, because a space with a generic point is contractible); replace it by H²(X(ℂ), ℤ) for the analytic topology and change its uses."
    acceptance = "`just test-file LeanCategories/Geometry/ComplexPoints.lean` and `just test-file LeanCategories/Topology/NeronSeveriCohomologyData.lean` pass, and `grep -n \"X : TopCat\" LeanCategories/Topology/NeronSeveriCohomologyData.lean` finds nothing."

### Unit U43: T014
Paths: LeanCategories/Geometry/SurfaceLattices.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T014 id = "T014"
    order = 43
    prerequisites = ["T538"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Geometry/SurfaceLattices.lean`. For a smooth projective connected surface X over ℂ, with the compact complex manifold X^an of T538, define H²(X, ℤ)/torsion with the cup form evaluated on the fundamental class of the complex orientation, as a unimodular symmetric lattice (Poincaré duality), contravariant for holomorphic maps of degree 1. Use the cohomology of `Topology/FourManifoldIntersectionData.lean`. The orientation is part of the data: the opposite orientation changes the sign of the form."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLattices.lean` passes with `surfaceH2 X` and its unimodularity."

### Unit U44: T528
Paths: LeanCategories/Geometry/SurfaceLattices.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T528 id = "T528"
    order = 44
    prerequisites = ["T014", "dzackgarza/lean-categories#1:T044", "dzackgarza/lean-categories#1:T049"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Port from callitanything/lean-complex-geometry at `486aa0ec5f` (Apache-2.0): `firstChern` in `ComplexGeometry/LineBundle/Picard/Chern.lean`; the file `ComplexGeometry/LineBundle/Picard/ChernLifting.lean`. Differences: the first Chern class on the analytic Picard group. Left to do here: the comparison with the algebraic Picard group and the intersection form. Define the first Chern class c₁ : Pic(X) → H²(X, ℤ), the Néron–Severi group NS(X) as its image, and the intersection form on Pic(X) from 002 T049. Prove that c₁ is an isometry onto NS(X) modulo torsion with the cup form, that numerical equivalence on Pic(X) is the kernel of the map to NS(X)/torsion, and the comparison of the class of a divisor (002 T044) with `NeronSeveriCohomologyData` of `Topology/NeronSeveriCohomologyData.lean`."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLattices.lean` passes with `neronSeveri X` and the isometry."

### Unit U45: T529
Paths: LeanCategories/Geometry/SurfaceLattices.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T529 id = "T529"
    order = 45
    prerequisites = ["T014", "dzackgarza/lean-categories#7:T526"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the Hodge decomposition of H²(X, ℂ) by linear algebra from the holomorphic 2-forms: H^{2,0} is the space of classes of holomorphic 2-forms, which are closed; (ω, ω) = 0 and (ω, ω̄) > 0 for ω ≠ 0 by integration; F² = H^{2,0}, F¹ = (F²)^⊥, H^{1,1} = F¹ ∩ conj F¹. Prove F² ⊕ conj F¹ = H² from the positivity, so this is a pure Hodge structure of weight 2 in the sense of 003 T526. Prove that a class in NS(X) is of type (1,1). The converse is Lefschetz's theorem and is a named hypothesis `LefschetzOneOne X` where it is used."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLattices.lean` passes with `surfaceHodge X`."

### Unit U46: T530
Paths: LeanCategories/Geometry/SurfaceLattices.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T530 id = "T530"
    order = 46
    prerequisites = ["T528", "T529"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Define the transcendental lattice T(X) = NS(X)^⊥ in H²(X, ℤ)/torsion, a primitive sublattice. Prove that T(X)_ℂ contains H^{2,0} and that T(X) is a Hodge substructure. With h^{2,0} = p_g, h^{1,1} and the Picard number ρ, prove under the hypotheses `HodgeIndex X` (the form on H^{1,1}_ℝ has signature (1, h^{1,1} − 1)) and X projective that NS(X) has signature (1, ρ − 1) and T(X) has signature (2p_g, h^{1,1} − ρ)."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLattices.lean` passes with `transcendentalLattice X` and its signature."

### Unit U47: T531
Paths: LeanCategories/Geometry/SurfaceLattices.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T531 id = "T531"
    order = 47
    prerequisites = ["T530", "T006"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Polarization. Prove that the full lattice H²(X, ℤ) with the cup form is not polarized when h^{1,1} > 1, since the form is indefinite on H^{1,1}. For an ample class h prove, under `HodgeIndex X`, that ψ = −(−,−) polarizes the Hodge structure on the primitive part h^⊥ and on T(X). Hence for p_g = 1 the point [H^{2,0}] is a point of the period domain of T(X)."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLattices.lean` passes with the polarization on h^⊥."

### Unit U48: T532
Paths: LeanCategories/Geometry/SurfaceLattices.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 3h
Agent: standard
- [ ] T532 id = "T532"
    order = 48
    prerequisites = ["T529", "T528"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Automorphisms. For an automorphism g of X prove that g^* on H²(X, ℤ)/torsion is a Hodge isometry that preserves NS(X), T(X) and the ample cone, and that g ↦ (g⁻¹)^* is a homomorphism from Aut(X) to the group of Hodge isometries; g ↦ g^* reverses products."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLattices.lean` passes with the homomorphism `autToHodgeIsometry`."

### Unit U49: T533
Paths: LeanCategories/Geometry/SurfaceLatticesTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T533 id = "T533"
    order = 49
    prerequisites = ["T532"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Example ℙ¹ × ℙ¹. Prove that H² is free with basis the classes e, f of the two rulings, e² = f² = 0, (e, f) = 1, so the lattice is U and NS = H²; that T(X) = 0; and that the exchange of the factors acts by e ↔ f. For comparison ℙ² has the odd lattice ⟨1⟩."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLatticesTests.lean` passes with the isometry to U and the matrix ((0,1),(1,0)) of the exchange."

### Unit U50: T534
Paths: LeanCategories/Geometry/SurfaceLattices.lean, LeanCategories/Geometry/SurfaceLatticesTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T534 id = "T534"
    order = 50
    prerequisites = ["T528", "dzackgarza/lean-categories#39:T006", "dzackgarza/lean-categories#39:T511", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-013"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/AlgebraicGeometry/Blowup/Picard.lean`; the file `TauCeti/AlgebraicGeometry/Blowup/Canonical.lean`. Differences: Pic and the canonical class of the blowup of a point. Left to do here: the statement in H²(X, ℤ). Blowups. For the blowup b : X' → X of a point with exceptional curve E prove H²(X') = b^*H²(X) ⊥ ℤE with E² = −1, with the blowup of 007 T006 and its exceptional curve 007 T511. Deduce by induction that the blowup of ℙ² in k points, which may be infinitely near, has the lattice I_{1,k} with basis H, E₁,…,E_k of total transforms, and K = −3H + ΣE_i with K² = 9 − k."
    acceptance = "`just test-file LeanCategories/Geometry/SurfaceLatticesTests.lean` passes for k = 1 and k = 9: I_{1,1} and I_{1,9} with K² = 8 and K² = 0."

## Milestone v5.471: Compute the height lattice of sections on a rational elliptic surface
Deliverable: A client can recover the Mordell–Weil pairing from the surface lattice. For a cubic pencil with irreducible fibres the height lattice is E₈(−1) in the library convention, with 240 sections of height two.
Inspect: In `Geometry/MordellWeilTests.lean` split off the unimodular span of the zero section and fibre, identify its orthogonal complement, and count the minimal sections disjoint from the zero section. Follow MW and the period and surface functors in `Catalogue/Semantics/Geometry/Periods.lean` and check the six measured criteria.
Acceptance: just test-push

### Unit U51: T015
Paths: LeanCategories/Geometry/MordellWeil.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T015 id = "T015"
    order = 51
    prerequisites = ["T528", "dzackgarza/lean-categories#7:T558"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Partly formalized already. Take from TauCeti at `454fb9bf9e` (Apache-2.0): the file `TauCeti/AlgebraicGeometry/GenusOneFibration/Basic.lean`. Differences: genus-one fibrations. Left to do here: the Mordell–Weil group, its height pairing and the lattice. New file `Geometry/MordellWeil.lean`. Let π : X → C be a relatively minimal elliptic surface over a smooth projective curve with zero section O and at least one singular fibre. The group MW of sections is the group of rational points of the generic fibre. Define the trivial lattice Triv, spanned by O, a fibre F and the components of fibres that do not meet O; for a section P let φ(P) ∈ NS(X) ⊗ ℚ be the class congruent to P modulo Triv ⊗ ℚ and orthogonal to Triv; define ⟨P, Q⟩ = −(φ(P), φ(Q)). Prove bilinearity from additivity of φ, and the formula ⟨P, Q⟩ = χ + (P·O) + (Q·O) − (P·Q) − (local terms), χ = χ(𝒪_X), where the local terms vanish if all fibres are irreducible. Definiteness needs `HodgeIndex X`."
    acceptance = "`just test-file LeanCategories/Geometry/MordellWeil.lean` passes with `heightPairing` and its formula."

### Unit U52: T535
Paths: LeanCategories/Geometry/MordellWeil.lean, LeanCategories/Geometry/MordellWeilTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T535 id = "T535"
    order = 52
    prerequisites = ["T015", "T534", "T537"]
    requirements = ["FR-014"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Example: a rational elliptic surface X, the blowup of ℙ² in the 9 base points of a pencil of cubics, with all fibres irreducible. NS(X) = I_{1,9}, F = −K = 3H − ΣE_i, O = E₉. Prove that O, F have Gram matrix ((−1,1),(1,0)) of determinant −1, so Triv is unimodular and splits off; its complement in I_{1,9} is even, negative definite and unimodular of rank 8, hence E₈ by T537; and that MW with the height pairing is isometric to E₈(−1), the positive definite lattice. Each nonzero section has height at least 2, with equality exactly for sections disjoint from O, and there are 240 of them."
    acceptance = "`just test-file LeanCategories/Geometry/MordellWeilTests.lean` passes with the Gram matrix, the isometry to E₈(−1) and the number 240 of vectors of norm 2."

### Unit U53: T016
Paths: LeanCategories/Catalogue/Semantics/Geometry/Periods.lean, LeanCategories/Catalogue/Registry/SnapshotTests.lean, LeanCategories/All.lean, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 4h
Agent: standard
- [ ] T016 id = "T016"
    order = 53
    prerequisites = ["T504", "T510", "T517", "T523", "T527", "T531", "T535"]
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "New file `Catalogue/Semantics/Geometry/Periods.lean` with the registry rows of the categories of this feature: local systems on a space with values in a category, polarized variations of Hodge structure over a complex manifold, their marked form with the functor that forgets the marking, period stacks of pairs (T, Γ) with inclusions Γ ⊆ Γ', toroidal data and semifans with the functor from the first to the second, Kulikov degenerations with the functors to families over the punctured disc and to dual complexes, smooth projective complex surfaces with the contravariant functors to lattices and to Hodge structures on the category of isomorphisms, and elliptic surfaces with a section with the functor MW to positive definite rational lattices. Each functor is one of the declarations above."
    acceptance = "`just test-file LeanCategories/Catalogue/Registry/SnapshotTests.lean` passes and lists each of these rows."

### Unit U54: T536
Paths: FOUNDATIONS.md, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 2h
Agent: standard
- [ ] T536 id = "T536"
    order = 54
    prerequisites = ["T016"]
    requirements = ["FR-015"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Update the paragraphs \"Lean realization status\" of FOUNDATIONS.md §§61 and 62: name the declaration and file of this feature for each of the definitions 61.1 to 61.8 and 62.1, 62.2, 62.5, 62.6, 62.7, and state for the theorems of Torelli, Baily and Borel, Kulikov, and Lefschetz that no declaration exists."
    acceptance = "Each declaration name written in the changed paragraphs occurs in `LeanCategories/` (checked with grep), and `just test-commit` passes."

### Unit U55: T017
Paths: specs/008-manifolds-hodge-and-periods/spec.md, specs/008-manifolds-hodge-and-periods/quickstart.md, specs/008-manifolds-hodge-and-periods/tasks.md
Budget: 2h
Agent: standard
- [ ] T017 id = "T017"
    order = 55
    prerequisites = ["T536"]
    requirements = ["FR-016"]
    evidence = {"pending": "the commit that passes the acceptance command"}
    goals = []
    description = "Close the feature. Run each command of quickstart.md, write the measured value beside each row SC-001 to SC-006 of spec.md, and check that `#print axioms` for the period map, the stack instance of [Ω_T/Γ], the semitoroidal compactification and the examples of T533, T534 and T535 lists only `propext`, `Classical.choice` and `Quot.sound`. This task changes no Lean file."
    acceptance = "`just test-push` and `just test-ci` pass at the revision of this commit, and every measured value equals the required one."

<!-- itree-task-document:v1:end -->
