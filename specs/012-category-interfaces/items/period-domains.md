# period-domains: Period domains of type IV, quotients and compactifications
objects: (T,Ω⁺,Γ) with T a nondegenerate integral lattice of signature (2,n), Ω⁺ a chosen component of Ω_T and Γ ⊂ O⁺(T) of finite index
morphisms: (g: T → T' isometric embedding or isomorphism, compatible with components and with gΓg⁻¹ ⊂ Γ')
kind: chosen
paired-with: 034-integral-lattice; functor period-domains.to-lattices
equality: of points (lines in T_ℂ, exact algebraic coordinates), of cusps as Γ-orbits, of divisors by orbit labels; decidable for Γ given by congruence conditions on the discriminant
forgets-to: period-domains.to-lattices
parallel-routes: Ω_T as isotropic lines against oriented positive 2-planes: cell period-domains.planes-comparison


### period-domains.domain
kind: constructor
statement: Ω_T = {[ω] ∈ ℙ(T_ℂ) : (ω,ω) = 0, (ω,ω̄) > 0}, open in a quadric of dimension n; for signature (2,n) two connected components interchanged by complex conjugation, each a symmetric domain of type IV.
as-functor: Functor from signature (2,n) lattices with isometries to complex manifolds; an embedding T' ⊂ T of signature (2,n') gives Ω_{T'} = Ω_T∩ℙ(T'_ℂ).
why: signature (2,n): truth, (ω,ω̄) > 0 has connected solution set for signature (r,n), r ≥ 3
origin: native
compute: Points as exact vectors in number fields.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.latticePeriodDomainData (the set of lines with (ω,ω) = 0 and (ω,ω̄) > 0, for any integral bilinear form) ; new for the open embedding in the quadric, the complex structure, the two components in signature (2,n) and type IV
needs: 034.signature complex-manifolds.atlas
test: n = 1, T = U⊥⟨2⟩: two half planes. not: Ω_T is compact.
from:  ; spec 008 FR-001 Ω_T, two components; spec 003 FR-024 type IV domains

### period-domains.to-lattices
kind: functor
statement: (T,Ω⁺,Γ) ↦ T.
as-functor: Forgetful functor to integral lattices with isometric embeddings.
why: none
origin: native
compute: Projection.
engines: none
formal: new (forgetful)
needs: period-domains.domain 034.lattice
test: (U⊥U,Ω⁺,O⁺) ↦ U⊥U. not: every isometry T → T' is in the image (it may exchange components).
from:  ; category structure

### period-domains.group-action
kind: method
statement: O(T_ℝ) acts holomorphically and transitively on Ω_T; O⁺(T_ℝ) = stabilizer of a component = elements with spinor norm trivial on positive definite 2-planes (preserve their orientation); index 2; Ω⁺ ≅ SO⁺(2,n)/(SO(2)×SO(n)); −1 acts trivially and lies in O⁺.
as-functor: Functor lift of period-domains.domain to group actions.
why: none
origin: native
compute: Orientation sign of a real 2×2 determinant.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/K3ArithmeticPeriodQuotientData.lean:83 (the projective transformation induced by an integral isometry, for the lattice ℓ^⊥ of a K3 polarization) ; new for the action of O(T_ℝ) on the domain, transitivity, O⁺, its index and the homogeneous description
needs: period-domains.domain 034.o-plus
test: s_v ∈ O⁺ for v² < 0, ∉ O⁺ for v² > 0. not: O(T) = O⁺(T) always (fails for U⊥U).
from:  ; spec 008 FR-001 O(T_ℝ), O⁺(T)

### period-domains.planes-comparison
kind: cell
statement: [ω] ↦ oriented plane ⟨Re ω,Im ω⟩: Ω_T ≅ oriented positive definite 2-planes in T_ℝ, O(T_ℝ)-equivariant diffeomorphism; conjugation ↔ reversal.
as-functor: Invertible cell of two constructions.
why: none
origin: native
compute: Orthonormalize.
engines: none
formal: new (linear algebra)
needs: period-domains.domain
test: Two orientations ↔ ω, ω̄. not: scaling ω changes the plane.
from:  ; spec 008 FR-001 oriented positive 2-planes

### period-domains.tube-model
kind: comparison
statement: For e ∈ T primitive isotropic and f ∈ T_ℚ isotropic with (e,f) = 1, K = ⟨e,f⟩^⊥ ≅ (e^⊥/e)_ℚ of signature (1,n−1): z ↦ [f+z−½(z,z)e] is an isomorphism {z ∈ K_ℂ : Im z ∈ C⁺} ≅ Ω⁺, C⁺ a component of the positive cone. T = U⊥U gives ℌ×ℌ, T = U⊥⟨2N⟩ gives ℌ.
as-functor: Isomorphism of domains with action of the stabilizer of e; translations by e^⊥/e act as Eichler transvections.
why: none
origin: native
compute: Rational coordinate change.
engines: none
formal: new (linear algebra over ℂ)
needs: period-domains.domain 034.isotropic-reduction 034.eichler-transvection
test: U⊥U, K = ⟨e',f'⟩: (z,w) ↦ f+ze'+wf'−zwe. not: an isotropic vector exists for every T with n ≤ 2.
from:  ; spec 008 FR-001 U⊥U gives ℌ×ℌ

### period-domains.arithmetic-subgroup
kind: constructor
statement: Γ ⊂ O⁺(T) of finite index: full O⁺(T), stable Õ⁺(T) = ker(O⁺(T) → O(A_T)), stabilizers Γ_h of polarization classes, principal congruence subgroups Γ(m) (torsion-free for m ≥ 3); neat subgroups; quotient image in PO.
as-functor: Filtered system under inclusion; conjugation action.
why: finite index: truth, arithmeticity
origin: native
compute: Membership by discriminant action or reduction mod m; generators through period-domains.cusps and lorentzian-lattices.vinberg data when available.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.OrthogonalGroup.stableOrthogonalGroup (kernel of O(T) → O(A_T)), LeanCategories/Lattices/Valued/Cusps.lean:40 (FiniteIndexSubgroup of O(T)), LeanCategories/Lattices/Valued/CobleLattice.lean:1921 (cobleOPlus, O⁺ for the Coble lattice only) ; new for O⁺(T) in general, polarization stabilizers, principal congruence subgroups, torsion-freeness and neatness
needs: period-domains.group-action 034.discriminant-quadratic-form
test: Õ⁺ has index ≤ |O(A_T)|. not: Õ⁺(T) is torsion-free (contains s_v for v² = −2).
from:  ; spec 008 FR-002 arithmetic subgroups

### period-domains.quotient-stack
kind: constructor
statement: [Ω_T^+/Γ] over complex analytic spaces: objects over S are principal Γ-bundles with equivariant maps to Ω⁺; separated DM analytic stack; coarse space Γ\Ω⁺ with sheaf of Γ-invariant holomorphic functions, normal analytic space, finite quotient singularities, quasi-projective (Baily–Borel, Borel).
as-functor: Functor in (T,Ω⁺,Γ); coarse map is universal to analytic spaces.
why: proper discontinuity: truth from discreteness of Γ and compact stabilizers
origin: native
compute: Stabilizers as finite groups of definite lattices.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/K3ArithmeticPeriodQuotientData.lean:111 (the set of orbits, for ℓ^⊥ of a K3 polarization with the root hyperplanes removed) ; new for the stack, the analytic structure, the quotient singularities and quasi-projectivity
needs: period-domains.arithmetic-subgroup algebraic-stacks.quotient-stack
test: n = 1: modular curves. not: the stack equals its coarse space (−1 acts trivially).
from:  ; spec 008 FR-002 [Ω_T/Γ], coarse quotient

### period-domains.heegner-divisor
kind: constructor
statement: For v ∈ T primitive, v² < 0: H_v = v^⊥∩Ω⁺ ≅ Ω for v^⊥ of signature (2,n−1); H(m,γ) = ⋃{H_v: v²=m, v/div(v) ≡ γ} locally finite, Γ-invariant for Γ ⊂ Õ⁺; labels: norm, divisibility, class v/div(v) ∈ A_T, Γ-orbit; reflective ones: s_v ∈ Γ up to sign, branch divisors of Ω⁺ → Γ\Ω⁺.
as-functor: Functorial for isometries; descends to ℚ-Cartier divisors on the quotient.
why: v² < 0: truth, for v² ≥ 0 the intersection with Ω is empty
origin: native
compute: Orbit enumeration by Eichler criterion when T contains U⊥U: orbits of Õ⁺ ↔ (v²,v/div(v)).
engines: Oscar: borcherds_method (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Surfaces/EnriquesSurfaces.md); Hecke: short_vectors (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.latticePeriodOrthogonalDomainData (the locus of periods orthogonal to a sublattice, for S = ℤv the set H_v), LeanCategories.Lattices.Valued.k3EnriquesRootHyperplaneIntersectionData ; new for the signature of v^⊥, H(m,γ), local finiteness, invariance and branch divisors
needs: period-domains.domain period-domains.arithmetic-subgroup 034.primitive 034.discriminant-quadratic-form
test: K3 degree 2: (−2)-orbits: unigonal and nodal divisors. not: finitely many H_v for fixed m.
from:  ; spec 008 FR-003 Heegner divisors with norm, divisibility and orbit labels

### period-domains.cusps
kind: method
statement: Rational boundary components of Ω⁺ ↔ primitive isotropic sublattices I ⊂ T: rank 1 (0-dimensional cusps), rank 2 (1-dimensional cusps, ≅ ℌ); poset of Γ-orbits with I ⊂ J reversed for closures: point of I in closure of curve of J; labels: isometry class of I^⊥/I, div, image in A_T.
as-functor: Functor Core → finite posets.
why: finite index: finiteness (Borel)
origin: native
compute: Isotropic orbits in A_T and genus enumeration of I^⊥/I; Witt cancellation where U splits.
engines: Hecke: genus_representatives (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories/Lattices/Valued/Cusps.lean:201 (CuspOrbits, orbits of primitive isotropic sublattices of rank k; CuspIncidence at line 212), LeanCategories/Lattices/Valued/CuspPlaneIncidence.lean:603 (IsPlaneIncidentOrbit) ; new for the correspondence with rational boundary components, the closure relation and the labels
needs: period-domains.arithmetic-subgroup 034.isotropic-reduction lattice-genera.representatives
test: Even II_{2,18}: one 0-cusp; two 1-cusps E_8², D_16⁺. not: cusps of rank 2 exist when T is anisotropic modulo a line.
from:  ; spec 008 FR-008 boundary components, cusp poset

### period-domains.modular-forms
kind: functor
statement: M_k(Γ,χ): holomorphic F on the affine cone over Ω⁺, F(tω) = t^{−k}F(ω), F(γω) = χ(γ)F(ω), holomorphic at cusps (automatic for n ≥ 3 by Koecher, more precisely when n exceeds the Witt index); graded ring ⊕M_k finitely generated; cusp forms; canonical forms of weight n.
as-functor: Contravariant functor to graded algebras; sections of λ^k on the quotient stack.
why: n > Witt index (Koecher): truth, n = 1, 2 with cusps need the condition
origin: native
compute: Theta lifts, Borcherds products from weakly holomorphic vector-valued forms of weight 1−n/2.
engines: none
formal: new (functions on the cone)
needs: period-domains.quotient-stack period-domains.cusps finite-quadratic-modules.weil-representation
test: n = 1: elliptic modular forms (weight doubled). not: M_k ≠ 0 for negative k.
from:  ; spec 008 FR-008 Γ-modular forms

### period-domains.baily-borel
kind: constructor
statement: (Γ\Ω⁺)^{BB} = Proj ⊕_kM_k(Γ), normal projective, containing Γ\Ω⁺ as open subvariety with boundary the finite union of 0- and 1-dimensional cusps; λ extends to an ample ℚ-line bundle; codimension of the boundary ≥ n−1.
as-functor: Functor in (T,Ω⁺,Γ) with finite maps; for torsion-free Γ every smooth normal crossings compactification of Γ\Ω⁺ maps to it (Borel extension).
why: none
origin: native
compute: Strata from period-domains.cusps; equations rarely explicit.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/K3SBBBoundaryData.lean:145 (the set of the period domain with the closures of its rational boundary components adjoined, before the quotient, for K3 surfaces of degree two) ; new for Proj of the ring of modular forms, normality, projectivity, ampleness of λ and the codimension
needs: period-domains.modular-forms period-domains.cusps 036.proj
test: n = 1: modular curve plus cusps. not: BB is smooth.
from:  ; spec 008 FR-008 Baily–Borel compactification

### period-domains.toroidal-datum
kind: constructor
statement: For every rank one isotropic I, a Γ_I-invariant fan Σ_I (polyhedral-fans) with support the rational closure C(I)^{rc} of the positive cone of (I^⊥/I)⊗I, finite modulo Γ_I, with Σ_{γI} = γΣ_I; compatibility under incidence is automatic: for J ⊃ I of rank 2 the ray (J/I)⊗I is a cone of Σ_I and the cone at J is one-dimensional, so no choice exists there.
as-functor: Refinement of data induces proper morphisms; result X^Σ → X^{BB} proper, smooth stack for basic Σ and neat Γ.
why: finite modulo Γ_I: truth, X^Σ is of finite type only then; invariance: gluing
origin: native
compute: Finite orbits of cones; perfect cone and Coxeter fans as examples.
engines: none
formal: new (fans with group action)
needs: period-domains.cusps polyhedral-fans.fan
test: Boundary over J ⊃ I: fibre product of universal elliptic curves. not: Σ is determined by Γ.
from:  ; spec 008 FR-009 admissible Γ-invariant decompositions

### period-domains.semitoroidal
kind: constructor
statement: Looijenga: for each 0-cusp I a Γ_I-invariant semifan Σ_I on C(I)^{rc} (locally rational polyhedral on C(I)), and for each J ⊃ I of rank 2 the image V_J ⊂ (J^⊥/J)_ℚ of the intersection of the linear spans of all cones of Σ_I with the ray of J in their closure is the same for all I ⊂ J; output: normal compactification X^Σ with X^{tor} → X^Σ → X^{BB}, equal to BB for the trivial semifan and toroidal for a fan.
as-functor: Functor from semifan data ordered by refinement to normal compactifications over BB.
why: independence of I ⊂ J: truth, gluing along 1-cusps
origin: native
compute: Hyperplane arrangements of Heegner divisors: Σ_I = cells cut out by H_v ∋ I.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/ConicalLocus.lean:904 (IsAdmissibleDecomposition, Looijenga's datum), LeanCategories/Lattices/Valued/Semifan.lean:1379 (the Baily–Borel decomposition is admissible) ; new for the compactification X^Σ, its normality and the maps X^{tor} → X^Σ → X^{BB}
needs: period-domains.toroidal-datum polyhedral-fans.semifan period-domains.baily-borel
test: Arrangement of (−2)-divisors for degree 2 K3 surfaces. not: X^Σ → X^{BB} is small for toroidal Σ.
from:  ; spec 008 FR-010 semifans, semitoroidal compactification

### period-domains.local-system
kind: functor
statement: Local systems of R-modules on X ↔ functors Π_1(X) → R-Mod; for X connected, locally simply connected: representations of π_1(X,x) (monodromy representation); pullback along maps; marking: isomorphism with a constant system.
as-functor: Equivalence Loc(X) ≅ Fun(Π_1(X),R-Mod), contravariant in X.
why: connected, locally simply connected: truth, for the monodromy equivalence
origin: native
compute: Images of generators of a finitely presented π_1.
engines: Sage: RiemannSurface.monodromy_group (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/riemann_surfaces/riemann_surface.html)
formal: mathlib FundamentalGroupoid, FundamentalGroupoid.map, IsCoveringMap.monodromy (transport of fibres of a covering map) ; new for local systems of modules, the equivalence with functors on Π_1(X), monodromy representations and markings
needs: topological-manifolds.fundamental-group 025.forget-to-sets
test: Punctured disc: one invertible matrix. not: local systems on S¹ are constant.
from:  ; spec 008 FR-004 local systems, monodromy representation, markings

### period-domains.variation
kind: constructor
statement: PVHS of weight w over a complex manifold B: local system 𝕍 of finite projective ℤ-modules, holomorphic subbundles F^p of 𝕍⊗O_B, each fibre a Hodge structure, ∇F^p ⊂ F^{p−1}⊗Ω¹ (Griffiths), flat ψ polarizing every fibre.
as-functor: Contravariant in B; for a smooth projective f: R^wf_*ℤ/torsion.
why: transversality: truth, not implied for h^{2,0} ≥ 2 or w ≥ 3; automatic for K3 type
origin: native
compute: Picard–Fuchs operators; Gauss–Manin connection by Griffiths–Dwork reduction.
engines: none
formal: new (local system with filtration)
needs: period-domains.local-system hodge-structures.polarization vector-bundles.flat-connection
test: Legendre family. not: F^p are flat.
from:  ; spec 008 FR-005 polarized variation, Griffiths transversality

### period-domains.period-map
kind: functor
statement: For a K3-type PVHS on B with fibres T, marking on the universal cover: B̃ → Ω_T equivariant for monodromy ρ: π_1(B) → O(T); if ρ lands in Γ: B → [Ω_T^+/Γ] morphism of analytic stacks; for a marked family B → Ω_T; compatible with base change; for a moduli stack M: M → [Ω/Γ].
as-functor: Natural transformation from families to the quotient stack.
why: signature (2,n), h^{2,0} = 1: truth, other cases map to other domains with Griffiths constraint
origin: native
compute: Numerical periods with certified integration; exact for CM or modular families.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.markedWeightTwoHodgeData (the period plane of one marked weight two Hodge structure) ; new for families, equivariance for monodromy and the map to the quotient
needs: period-domains.variation period-domains.quotient-stack
test: Isotrivial family: constant map. not: the lift B → Ω_T exists without a marking.
from:  ; spec 008 FR-006 period map as morphism of stacks, functorial

### period-domains.hodge-locus
kind: constructor
statement: 𝕍 a polarized variation of Hodge structures of weight 2p on a complex manifold B, U⊆B simply connected, λ a flat section of 𝕍_ℤ over U. The Hodge locus of λ is NL_λ={b∈U : λ_b∈F^p_b}, the zero space of the section of (𝕍⊗O)/F^p given by λ; for b∈NL_λ the class λ_b is of type (p,p). Its tangent space at b is the kernel of T_bB→H^{p−1,p+1}_b, v↦∇̄_v(λ_b), and it is defined locally by h^{p−1,p+1} equations. If B is a smooth quasi-projective variety, the union of the images in B of all NL_λ is a countable union of closed algebraic subsets (Cattani–Deligne–Kaplan).
as-functor: pullback of (𝕍,λ) along B'→B gives the preimage of NL_λ.
why: U simply connected: on B the section λ is only defined up to monodromy; quasi-projective B for the algebraicity.
origin: derived period-domains.variation hodge-structures.hodge-classes
compute: the tangent space from the derivative of the period map, for hypersurfaces by multiplication in the Jacobian ring
engines: none
formal: new period-domains.variation
needs: period-domains.variation hodge-structures.hodge-classes
test: for K3 surfaces with period domain Ω_T, T of signature (2,n) with n≥1, and δ∈T with (δ,δ)<0 the locus is Ω_T∩δ^⊥, of codimension 1; for δ≠0 with (δ,δ)≥0 it is empty. not: the codimension is always h^{p−1,p+1}: quintic surfaces with a line have codimension 2 and h^{0,2}=4.
from: ; lean-categories #243

### period-domains.coble-period-target
kind: constructor
statement: T_Co = U(2)⊥E_8(2)⊥⟨2⟩ ≅ I_{2,9}(2) (E_8 negative definite), 2-elementary of signature (2,9), a = 11, δ = 1, the anti-invariant lattice in H²(K3 cover) of a Coble surface with one boundary curve; Γ_Co = O(T_Co) = O(I_{2,9}); target [Ω_{T_Co}/Γ_Co], dimension 9; the invariant lattice is I_{1,10}(2).
as-functor: Period map of Coble families is an instance of period-domains.period-map; Ω_{T_Co} is the divisor δ^⊥, δ² = −2, in the Enriques domain of U⊥U(2)⊥E_8(2).
why: none
origin: derived period-domains.quotient-stack period-domains.heegner-divisor
compute: Lattice arithmetic.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/CobleLattice.lean:122 (cobleLattice), LeanCategories/Lattices/Valued/CobleQuotientSignature.lean:138 (signature (2,9)) ; new for the isomorphism with I_{2,9}(2), O(T_Co) = O(I_{2,9}), the invariant lattice and the quotient
needs: period-domains.quotient-stack period-domains.heegner-divisor equivariant-lattices.invariant
test: disc = 2^{11}. not: T_Co is even unimodular scaled by 2.
from:  ; spec 008 FR-007 T_Co, Γ_Co, Coble target
