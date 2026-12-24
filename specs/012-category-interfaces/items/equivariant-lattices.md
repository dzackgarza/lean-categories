# equivariant-lattices: Lattices with a group action
objects: (L,ρ) with L an integral lattice over a domain R and ρ: G → O(L) a homomorphism from a group G; equivalently a functor BG → Core(IntegralLattice(R))
morphisms: G-equivariant form maps; for varying G pairs (φ: G → G', f) with f(gx) = φ(g)f(x)
kind: both-none
paired-with: none; a single isometry is G = ℤ or C_m with a chosen generator (integer lattice with isometry)
equality: conjugacy of representations in O(L) is the isomorphism relation; decidable for finite G and L definite, or by discriminant and genus methods
forgets-to: equivariant-lattices.forget-action equivariant-lattices.forget-form
parallel-routes: forget action then form against forget form then action: cell equivariant-lattices.module-comparison (identity on L)


### equivariant-lattices.action
kind: constructor
statement: From generators g_i of G and isometries satisfying the relations, (L,ρ). For G = ⟨g⟩ a pair (L,f), f ∈ O(L).
as-functor: Functor category [BG, Core(IntegralLattice(R))] extended by equivariant form maps.
why: none
origin: native
compute: Verify relations and AᵀGA = G.
engines: Oscar: integer_lattice_with_isometry (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/NumberTheory/QuadFormAndIsom/latwithisom.md); Magma: IsGLattice (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: lean-categories LeanCategories/Lattices/Valued/Equivariant.lean (EquivariantLatticeCat, orthogonalRepresentation: finite projective lattices) ; mathlib PresentedGroup.toGroup (action from generators and relations)
needs: 034.orthogonal-group
test: (U, swap) with G = C_2. not: every linear representation on a lattice preserves its form.
from:  ; spec 003 FR-014 G-lattices BG → Lat

### equivariant-lattices.forget-action
kind: functor
statement: (L,ρ) ↦ L; has restriction along subgroups H → G; for finite index an induced lattice Ind = ⊕_{G/H} gL.
as-functor: Functor to IntegralLattice(R).
why: finite index: for infinite G/H the sum ⊕gL is not finitely generated
origin: native
compute: Projection.
engines: none
formal: mathlib Action.forget, Action.res (for LeanCategories/Lattices/Valued/Equivariant.lean, EquivariantLatticeCat) ; new for the induced lattice
needs: equivariant-lattices.action
test: (A2,−1) ↦ A2. not: it is injective on isomorphism classes.
from:  ; spec 003 FR-014

### equivariant-lattices.forget-form
kind: functor
statement: (L,ρ) ↦ the R[G]-module L.
as-functor: Functor to modules over the group ring (084-group-modules).
why: none
origin: native
compute: Projection.
engines: none
formal: lean-categories LeanCategories/Lattices/Valued/Equivariant.lean (carrierRepresentation, groupAlgebraModule) ; mathlib Representation.asModule ; new for the functor on morphisms
needs: equivariant-lattices.action
test: (U,swap) ↦ ℤ[C_2]. not: isomorphic R[G]-modules give isomorphic G-lattices.
from:  ; spec 003 FR-014

### equivariant-lattices.module-comparison
kind: cell
statement: Both forgetful composites to Mod_R give L, with identity comparison.
as-functor: Invertible 2-cell with identity components.
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: equivariant-lattices.forget-action equivariant-lattices.forget-form
test: At (U,swap) id of ℤ². not: the comparison is the action of a generator.
from:  ; category structure

### equivariant-lattices.invariant
kind: universal
statement: L^G = {x : gx = x ∀g}, primitive in L; L_G = (L^G)^⊥ the coinvariant lattice (for G finite, |G| ≠ 0 in R; then L^G is nondegenerate if L is); L^G⊥L_G ⊆ L of finite index, killed by |G|; projection x ↦ |G|⁻¹Σgx.
as-functor: L ↦ L^G is right adjoint to the trivial action functor; L_G functorial for isomorphisms.
why: G finite: truth, for g a unipotent isometry fixing e ∈ L^G ∩ (L^G)^⊥ the form on L^G is degenerate; |G| ≠ 0 in R: the projection divides by |G|
origin: native
compute: Kernel of (g_i − 1)_i.
engines: Oscar: invariant_lattice, coinvariant_lattice, invariant_coinvariant_pair (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/NumberTheory/QuadFormAndIsom/latwithisom.md)
formal: mathlib Representation.invariants ; new for the coinvariant lattice, primitivity and the index
needs: equivariant-lattices.action 034.orthogonal-complement
test: (U,swap): L^G = ⟨2⟩, L_G = ⟨−2⟩, index 2. not: L = L^G⊥L_G always.
from: api:034-A10 leaf:034-r10 ; spec 003 FR-014 invariant and coinvariant lattices

### equivariant-lattices.discriminant-action
kind: functor
statement: G → O(A_L) by functoriality; for L unimodular, A_{L^G} ≅ A_{L_G} and G acts trivially on both. G acts on q_L for even L.
as-functor: Composite of ρ with 034.discriminant-representation.
why: none
origin: derived equivariant-lattices.action 034.discriminant-representation
compute: Matrices modulo the relation lattice.
engines: Oscar: index_image_discriminant_representation_coinvariant (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/OscarDB/src/LeechPairs.jl)
formal: lean-categories LeanCategories.Lattices.Valued.OrthogonalGroup.discriminantRepresentation ; new for the unimodular case
needs: equivariant-lattices.invariant 034.primitive-glue
test: For (U,swap): both groups are ℤ/2. not: G acts trivially on A_L for every L.
from:  ; spec 003 FR-014 discriminant action

### equivariant-lattices.centralizer
kind: constructor
statement: O(L,ρ) = centralizer of ρ(G) in O(L); normalizer N = Aut of the pair with φ ∈ Aut(G); stabilizers of vectors and sublattices; N acts on L^G and L_G, with image determined by gluing.
as-functor: Automorphism groups in the fixed-G and varying-G categories.
why: none
origin: native
compute: Definite: finite groups. Otherwise by hermitian structure (equivariant-lattices.hermitian-transfer) and gluing.
engines: Oscar: image_centralizer_in_Oq (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/NumberTheory/QuadFormAndIsom/latwithisom.md)
formal: lean-categories LeanCategories/Lattices/Valued/Equivariant.lean (orthogonalCentralizer, orthogonalNormalizer, invariants, coinvariantLattice) ; new for the stabilizers and the image of N on the invariant and coinvariant lattices
needs: equivariant-lattices.action 034.extend-isometry
test: For −1 the centralizer is O(L). not: it is always of finite index in O(L).
from:  ; spec 003 FR-014 centralizer, normalizer, stabilizer

### equivariant-lattices.involutions
kind: theorem
statement: Let L be even unimodular over ℤ and ι ∈ O(L), ι² = 1. S = L^ι is 2-elementary, as is S^⊥, A_S ≅ (ℤ/2)^a. If S and S^⊥ are indefinite, ι is determined up to conjugacy in O(L) by the signature of S and (r,a,δ), r = rk S.
as-functor: Bijection from conjugacy classes of involutions to primitive 2-elementary sublattices up to O(L).
why: unimodular: truth, for L = A2 the swap has S = ⟨2⟩ and S^⊥ = ⟨6⟩, which is not 2-elementary; indefinite: truth, definite S need not be determined by its genus
origin: native
compute: Enumerate admissible (r,a,δ); construct by gluing.
engines: Oscar: enumerate_classes_of_lattices_with_isometry (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/NumberTheory/QuadFormAndIsom/enumeration.md)
formal: lean-categories LeanCategories/Lattices/Valued/Involution.lean (invariantLattice, coinvariantLattice, invariantCoinvariantGlue_isTorsionBy_two) ; new for A_S ≅ (ℤ/2)^a and conjugacy by (r,a,δ)
needs: equivariant-lattices.invariant 034.elementary finite-quadratic-modules.parity-delta 034.extend-isometry
test: Enriques involution on Λ_K3: S = U(2)⊥E8(−2), (10,10,0). not: (10,10,1) and (10,10,0) give the same class.
from:  ; spec 003 FR-023 involutions C_2, (r,a,δ)

### equivariant-lattices.isotypic
kind: universal
statement: For G finite, K = Frac R of characteristic 0: V = ⊕_λ V_λ over irreducible K-representation types, V_λ ⊥ V_μ unless μ ≅ λ*; L_λ = L∩V_λ; ⊕L_λ ⊆ L has torsion quotient (the defect), killed by |G| when R is integrally closed.
as-functor: Functors L ↦ L_λ on G-lattices; idempotents e_λ ∈ (1/|G|)R[G]-centre.
why: G finite, char 0: truth, Maschke; integrally closed: |G|e_λ has coefficients that are integral over ℤ and lie in K
origin: native
compute: Kernels of cyclotomic factors for cyclic G, central idempotents in general.
engines: Magma: Constituents (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: lean-categories LeanCategories/Lattices/Valued/Equivariant.lean (isotypicSubmodule, card_smul_mem_sup for the invariant and coinvariant parts) ; mathlib isotypicComponent ; new for L∩V_λ, orthogonality for μ ≇ λ* and the defect of the whole decomposition
needs: equivariant-lattices.invariant equivariant-lattices.forget-form
test: (U,swap): quotient ℤ/2. not: ⊕L_λ = L.
from:  ; spec 003 FR-014 isotypic constituents L∩V_λ

### equivariant-lattices.invariant-forms
kind: method
statement: For an R[G]-lattice M the module Bil(M)^G of G-invariant forms, its symmetric and alternating parts; ≅ Hom_{R[G]}(M,M*). Rank 1 when M_K is absolutely irreducible self-dual. Positive definite invariant forms exist for finite G over R ⊂ ℝ.
as-functor: Contravariant functor R[G]-modules → Mod_R.
why: finite G (last claim): truth, averaging; the infinite group generated by [[1,1],[0,1]] fixes no positive definite form
origin: native
compute: Linear system.
engines: Magma: InvariantForms, SymmetricForms, AntisymmetricForms, PositiveDefiniteForm (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: new (invariants of 032.form)
needs: equivariant-lattices.forget-form 032.form
test: For S_3 on A2: rank 1. not: for the trivial group on ℤ² the symmetric forms have rank 1.
from:  ; Magma lattices with group action

### equivariant-lattices.hermitian-transfer
kind: comparison
statement: If f ∈ O(L) has minimal polynomial the m-th cyclotomic polynomial, m ≥ 3, L is a module over E = ℤ[ζ_m] and b = Tr∘h for a unique hermitian form h with values in the inverse different; O(L,f) = U(L,h).
as-functor: Isomorphism of categories (lattices with such f) ≅ hermitian lattices over ℤ[ζ_m] with values in the inverse different.
why: minimal polynomial Φ_m: truth, otherwise L is not a ℤ[ζ_m]-module
origin: native
compute: Dualize the trace.
engines: Oscar: hermitian_structure (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/NumberTheory/QuadFormAndIsom/latwithisom.md); Hecke: hermitian_structure, trace_lattice_with_isometry (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Lattices.jl)
formal: new (trace duality)
needs: equivariant-lattices.action sesquilinear-forms.hermitian sesquilinear-forms.trace-form
test: A2 with f of order 3: ℤ[ω] with h = xȳ·c. not: it applies to f = −1.
from:  ; lattices with isometry

### equivariant-lattices.classify-finite-order
kind: method
statement: For a genus and m: representatives of conjugacy classes of f ∈ O(L) of order m with given characteristic polynomial, by gluing Φ_d-kernels.
as-functor: Enumeration of π_0 of the groupoid of (L,f).
why: finite order: truth, infinite order isometries form infinitely many classes
origin: native
compute: Hermitian genera, class representatives, equivariant primitive extensions.
engines: Oscar: enumerate_classes_of_lattices_with_isometry, representatives_of_hermitian_type, splitting (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/NumberTheory/QuadFormAndIsom/enumeration.md)
formal: new (.hermitian-transfer and 034.extend-isometry)
needs: equivariant-lattices.hermitian-transfer 034.extend-isometry lattice-genera.representatives
test: E8 has one class of f without fixed vectors of order 5: char. poly Φ_5². not: A2 has an isometry of order 5.
from:  ; lattices with isometry
