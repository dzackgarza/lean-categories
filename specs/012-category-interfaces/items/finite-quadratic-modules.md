# finite-quadratic-modules: Torsion bilinear and quadratic modules
objects: R a Dedekind domain with 2 ≠ 0, K its fraction field, A a finitely generated torsion R-module with symmetric b: A×A → K/R perfect (A ≅ Hom(A,K/R)); quadratic version: q: A → K/2R with q(rx) = r²q(x) and q(x+y)−q(x)−q(y) = 2b(x,y)
morphisms: R-linear maps preserving b (resp. q); they are injective because b is perfect
kind: both-none
paired-with: none; presentations are matrices over R modulo row relations (matrices-r)
equality: of elements modulo relations; of submodules; isometry of objects (finite-quadratic-modules.isometric); all decidable for finite A
forgets-to: finite-quadratic-modules.bilinear-of-quadratic finite-quadratic-modules.to-modules
parallel-routes: disc_q then finite-quadratic-modules.bilinear-of-quadratic against disc_b of the lattice: cell finite-quadratic-modules.disc-comparison (identity)


### finite-quadratic-modules.bilinear
kind: constructor
statement: (A,b) from a torsion module and a perfect symmetric pairing into K/R. A presentation: A = R^n/ΔR^n with b(e_i,e_j) = c_ij ∈ K/R, valid iff ΔᵀC ∈ Mat(R).
as-functor: Core(torsion modules with form); transport of structure.
why: torsion, finitely generated: truth, perfection against K/R; Dedekind: 034.discriminant-group lands here, over other domains finite length is not automatic
origin: native
compute: Check relations and the invertibility of the adjoint on each primary part.
engines: Sage: TorsionQuadraticModule (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: torsion_quadratic_module (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Modules.Bilinear.Valued.NonsingularFiniteTorsionBilinModuleCat ; new for presentations
needs: 025.quotient
test: (ℤ/3, 2xy/3). not: (ℤ/3, xy/9) is defined.
from:  ; spec 003 FR-023 finite quadratic modules

### finite-quadratic-modules.quadratic
kind: constructor
statement: (A,q) with q: A → K/2R as in the header; b is determined by q through b = ½(q(x+y)−q(x)−q(y)) ∈ K/R. For A of odd order (2 a unit on A) q is determined by b.
as-functor: Core; q ∘ g = q.
why: values in K/2R: truth, halving maps K/2R onto K/R
origin: native
compute: Table on generators and pairs.
engines: Sage: TorsionQuadraticForm, TorsionQuadraticModule.gram_matrix_quadratic (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: torsion_quadratic_module (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Modules.Quadratic.Valued.NonsingularFiniteTorsionQuadModuleCat ; new for odd order
needs: finite-quadratic-modules.bilinear
test: (ℤ/2, x²/2 mod 2) has b(1,1) = ½. not: b determines q on ℤ/2: q = 3x²/2 has the same b.
from:  ; spec 003 FR-023

### finite-quadratic-modules.bilinear-of-quadratic
kind: functor
statement: (A,q) ↦ (A,b_q); faithful; an equivalence on modules on which 2 acts invertibly.
as-functor: Core(quadratic) → Core(bilinear), monoidal for ⊥.
why: 2 invertible on A (equivalence): truth, the two forms on ℤ/2 above
origin: native
compute: Halve.
engines: none
formal: mathlib QuadraticMap.polarBilin (on forms) ; new for the functor and the equivalence
needs: finite-quadratic-modules.quadratic
test: q(1) = 2/3 on ℤ/3 ↦ b(1,1) = 2/3. not: the functor is full on Core for 2-groups.
from:  ; spec 003 FR-005

### finite-quadratic-modules.disc-comparison
kind: cell
statement: For an even lattice L, finite-quadratic-modules.bilinear-of-quadratic(disc_q(L)) = disc_b(L), identity on L^#/L.
as-functor: Invertible 2-cell between functors Core(EvenLattice(R)) → Core(torsion bilinear modules).
why: none
origin: native
compute: Identity.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.discriminantQuadraticMap, LeanCategories.Lattices.Valued.discriminantBilinObject ; new for the comparison
needs: finite-quadratic-modules.bilinear-of-quadratic 034.discriminant-quadratic-form
test: At A1: b = ½ on both sides. not: disc_q is defined on odd lattices.
from:  ; spec 003 FR-005

### finite-quadratic-modules.to-modules
kind: functor
statement: (A,b) ↦ A, faithful, torsion finitely generated R-modules.
as-functor: Forgetful functor.
why: none
origin: native
compute: Projection.
engines: none
formal: lean-categories LeanCategories/Modules/Quadratic/Valued/Subcategories.lean:109 (finiteTorsionQuadModuleForget; the perfect ones are LeanCategories.Modules.Quadratic.Valued.NonsingularFiniteTorsionQuadModuleCat)
needs: finite-quadratic-modules.bilinear
test: disc(A2) ↦ ℤ/3. not: full.
from:  ; category structure

### finite-quadratic-modules.primary
kind: universal
statement: A = ⊥_𝔭 A_𝔭, orthogonal decomposition into 𝔭-primary parts, canonical; A_𝔭 = disc(L_𝔭) if A = disc(L).
as-functor: Natural isomorphism of the identity with the sum of the functors A ↦ A_𝔭.
why: none
origin: native
compute: Exponent factorization.
engines: Sage: TorsionQuadraticModule.primary_part (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: primary_part (https://github.com/thofma/Hecke.jl/blob/master/src/GrpAb/GrpAbFinGen.jl)
formal: mathlib Submodule.isInternal_prime_power_torsion (of modules) ; new for orthogonality and localization
needs: finite-quadratic-modules.bilinear
test: disc(⟨6⟩) = ℤ/2 ⊥ ℤ/3. not: A_𝔭 is always cyclic.
from:  ; spec 003 FR-023

### finite-quadratic-modules.normal-form
kind: universal
statement: R = ℤ (or ℤ_p). p odd: A_p ≅ ⊥ of (ℤ/p^k, 2θx²/p^k), θ ∈ {1, nonresidue}, unique per k by rank and det class. p = 2: sums of q_θ(2^k) = θx²/2^k, θ ∈ {±1,±5}, u(2^k) = 2xy/2^k and v(2^k) = 2(x²+xy+y²)/2^k; a canonical choice exists under the Conway–Sloane relations.
as-functor: Section of π_0 on 2-groups and p-groups.
why: R = ℤ: residue fields with one nonresidue class and dyadic theory for ℤ_2
origin: native
compute: Diagonalize over ℤ_p to finite precision.
engines: Sage: TorsionQuadraticModule.normal_form (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: normal_form (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: new (local classification)
needs: finite-quadratic-modules.primary local-lattices.jordan local-lattices.dyadic-normal-form
test: disc(D4) = v(2). not: u(2) ≅ v(2).
from:  ; spec 003 FR-023, Nikulin 1.8

### finite-quadratic-modules.length
kind: method
statement: ℓ(A) = minimal number of generators; ℓ(A) = max_𝔭 ℓ(A_𝔭), ℓ(A_𝔭) = dim A/𝔭A. For A = disc(L), ℓ(A) ≤ rk L.
as-functor: Function on isomorphism classes; ℓ(A⊕B) ≤ ℓ(A)+ℓ(B), additive on 𝔭-parts.
why: torsion: truth, A is a module over a finite product of local principal rings; the ideal (2,1+√−5) needs 2 generators and is locally generated by 1
origin: native
compute: Smith form.
engines: Hecke: elementary_divisors (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/finiterings/basics.md)
formal: mathlib Submodule.spanFinrank (the definition) ; new for the local formula and the bound by rk L
needs: finite-quadratic-modules.primary
test: ℓ(ℤ/6) = 1, ℓ(disc(D4)) = 2. not: ℓ(ℤ/2⊕ℤ/3) = 2.
from:  ; spec 003 FR-033 ℓ(A) = max ℓ(A_p)

### finite-quadratic-modules.parity-delta
kind: method
statement: For A a 2-elementary quadratic module over ℤ: δ = 0 if q(A) ⊆ ℤ/2ℤ, else 1. (ℓ,δ,signature mod 8) classify such q up to isometry.
as-functor: Invariant of Core(2-elementary quadratic modules).
why: 2-elementary: truth, on ℤ/4 finer scales exist
origin: native
compute: Values on generators.
engines: Hecke: is_elementary (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: new (values of q)
needs: finite-quadratic-modules.normal-form finite-quadratic-modules.milgram
test: δ(u(2)) = 0, δ(disc A1) = 1. not: δ is additive.
from:  ; spec 003 (r,a,δ)

### finite-quadratic-modules.orthogonal-submodule
kind: universal
statement: B^⊥ = {x : b(x,B) = 0}; |B||B^⊥| = |A| for finite A, B^⊥⊥ = B, A/B^⊥ ≅ Hom(B,K/R). If B ∩ B^⊥ = 0, A = B⊥B^⊥.
as-functor: Order-reversing involution of the submodule lattice, natural for isometries.
why: perfect: truth, B^⊥⊥ = B uses Pontryagin duality
origin: native
compute: Linear congruences.
engines: Sage: TorsionQuadraticModule.orthogonal_submodule_to (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: orthogonal_submodule (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories/Modules/Bilinear/Valued/Witt.lean:24 (orthogonalSubmodule, the definition) ; new for |B||B^⊥|=|A|, B^⊥⊥=B and the splitting
needs: finite-quadratic-modules.bilinear
test: In ℤ/4 with x²/4: ⟨2⟩^⊥ = ⟨2⟩. not: B⊥B^⊥ = A for that B.
from:  ; spec 003 FR-023

### finite-quadratic-modules.isotropic-submodules
kind: method
statement: The poset of H ≤ A with q|_H = 0 (b|_H = 0 for the bilinear version), with O(A)-action; each is contained in H^⊥; H^⊥/H carries the descended perfect form.
as-functor: Functor Core → posets; H ↦ H^⊥/H is a functor on pairs.
why: finite A: the enumeration terminates
origin: native
compute: Subgroup enumeration up to O(A).
engines: Sage: TorsionQuadraticModule.all_submodules (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: submodules (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Lattices.Valued.EvenDiscriminantIsotropicSubgroup (of a discriminant form) ; new for abstract modules and the descended form
needs: finite-quadratic-modules.orthogonal-submodule finite-quadratic-modules.quadratic
test: u(2) has isotropic H = 0, ⟨e⟩, ⟨f⟩. not: v(2) has a nonzero isotropic subgroup.
from:  ; spec 003 FR-013

### finite-quadratic-modules.orthogonal-group
kind: constructor
statement: O(A,q) ≤ O(A,b) ≤ Aut_R(A), finite for finite A; O(A) = ∏_𝔭 O(A_𝔭).
as-functor: Functor Core → Groups by conjugation.
why: finite A: as stated; the decomposition holds always
origin: native
compute: Lifting generators from p-adic normal forms, or orbit methods.
engines: Sage: TorsionQuadraticModule.orthogonal_group (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html)
formal: lean-categories LeanCategories/Modules/Quadratic/Valued/OrthogonalGroup.lean:33 (OrthogonalGroup, for q), LeanCategories/Modules/Bilinear/Valued/OrthogonalGroup.lean:35 (OrthogonalGroup, for b) ; new for finiteness and the product over primes
needs: finite-quadratic-modules.quadratic finite-quadratic-modules.primary
test: O(disc A2) = {±1}; O(u(2)) has order 2, O(v(2)) ≅ S_3. not: O(A,q) = O(A,b) for A = u(2).
from:  ; spec 003 FR-014

### finite-quadratic-modules.isometric
kind: decision
statement: Decide (A,q) ≅ (A',q') and return an isometry or anti-isometry (q' ∘ g = −q).
as-functor: Equality in π_0 Core.
why: finite: termination
origin: native
compute: Compare finite-quadratic-modules.normal-form, or per element brute force.
engines: Hecke: is_isometric_with_isometry, is_anti_isometric_with_anti_isometry (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: new (.normal-form)
needs: finite-quadratic-modules.normal-form
test: disc(E7) ≅ −disc(A1). not: disc(A1) ≅ −disc(A1).
from:  ; spec 003 FR-013

### finite-quadratic-modules.sum-and-twist
kind: functor
statement: (A,q)⊥(A',q'); scaling (A, uq) for u ∈ R prime to A; subquotient; restriction to B with b|_B perfect.
as-functor: Symmetric monoidal structure on Core, and an action of units of R/ann(A) on bilinear and of R/2ann(A) on quadratic modules: on ℤ/2, q and 3q differ, b and 3b do not.
why: none
origin: native
compute: Block tables.
engines: Sage: TorsionQuadraticModule.twist (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: direct_sum, rescale (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories/Modules/Quadratic/Valued/IsometryClasses.lean:86 (orthogonalSum, with the commutative monoid of isometry classes) ; new for scaling, subquotients of any finite form and the monoidal structure on Core
needs: finite-quadratic-modules.quadratic
test: u(2)⊥u(2) ≅ v(2)⊥v(2). not: q_1(2)⊥q_1(2) ≅ u(2).
from:  ; spec 003 FR-005

### finite-quadratic-modules.gauss-sum
kind: method
statement: γ(q) = |A|^{−1/2}Σ_{x∈A} exp(πi q(x)) for finite A over ℤ; an eighth root of unity e^{2πiσ/8}, σ = sign(q) ∈ ℤ/8, additive for ⊥. The Brown invariant of 2-parts is the 2-primary contribution.
as-functor: Monoid homomorphism π_0(finite quadratic modules) → μ_8.
why: finite, perfect: truth, the absolute value 1 needs nondegeneracy; for (ℤ/2,0) the sum is 2/√2
origin: native
compute: Normal form and local values, exact in ℤ/8.
engines: Sage: TorsionQuadraticModule.brown_invariant (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: brown_invariant (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories/Algebra/QuadraticGaussSum.lean:59 (quadraticGaussSum, with quadraticGaussSum_mul_conj for the modulus) ; new for the eighth root of unity and additivity
needs: finite-quadratic-modules.quadratic finite-quadratic-modules.primary
test: disc(A1): (1+i)/√2, σ = 1; disc(A2): σ = 2. not: σ(v(2)) = 0 (it is 4).
from:  ; spec 003 FR-024 Milgram

### finite-quadratic-modules.milgram
kind: theorem
statement: For an even ℤ-lattice L of signature (s,t): γ(disc_q L) = exp(2πi(s−t)/8), i.e. sign(q_L) ≡ s−t mod 8.
as-functor: Compatibility of the homomorphisms sign∘disc_q and (s,t) ↦ s−t mod 8 on π_0(EvenLattice(ℤ)).
why: even over ℤ: truth, for odd L the exponential is not well defined on A
origin: native
compute: Evaluate both sides.
engines: Sage: TorsionQuadraticModule.brown_invariant (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html)
formal: lean-categories LeanCategories/Algebra/QuadraticGaussSum.lean:172 (MilgramStatement, the statement as a proposition only) ; new for the proof and the link with disc_q L
needs: finite-quadratic-modules.gauss-sum 034.signature 034.discriminant-quadratic-form
test: E8: 1 = e^{2πi}. not: with exponent s+t in place of s−t it holds for U⊥A1(−1).
from:  ; spec 003 FR-024 Milgram formula

### finite-quadratic-modules.witt-class
kind: method
statement: (A,q) is metabolic iff H = H^⊥ with q|_H = 0 exists; the Witt group WQ(R) of such modules; A ~ H^⊥/H. Exact sequence 0 → W(R) → W(K) → ⊕_𝔭 W(R/𝔭) for symmetric bilinear forms over Dedekind R.
as-functor: Functor from Dedekind domains to abelian groups; the boundary of a lattice L is [disc L].
why: Dedekind: truth for exactness on the left
origin: native
compute: Anisotropic reduction prime by prime.
engines: none
formal: lean-categories LeanCategories/Modules/Bilinear/Valued/Witt.lean:64 (IsMetabolic), LeanCategories/Modules/Quadratic/Valued/RationalWittResidueData.lean:105 (IsRationalWittBoundaryData, the boundary over ℚ as a relation) ; new for the Witt group of torsion forms and the exact sequence
needs: finite-quadratic-modules.isotropic-submodules quadratic-spaces.witt-ring
test: W(ℤ) = ℤ by the signature. not: W(ℚ) = ℤ.
from:  ; Witt groups

### finite-quadratic-modules.realize
kind: theorem
statement: Every finite quadratic module over ℤ is disc_q(L) of an even lattice L (Wall); L is determined up to stable equivalence L⊥(even unimodular).
as-functor: Essential surjectivity and fibres of disc_q on stable classes.
why: R = ℤ: truth is claimed there and for ℤ_p
origin: native
compute: Local lattices from the normal form, glued by lattice-genera.exists.
engines: Sage: TorsionQuadraticModule.genus (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html); Hecke: genus (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: new (Wall 1963)
needs: finite-quadratic-modules.normal-form lattice-genera.exists
test: v(2) = disc(D4). not: ℤ/3 with q = 2/3 is disc of an even lattice of rank 1.
from:  ; spec 003 FR-033

### finite-quadratic-modules.weil-representation
kind: functor
statement: For (A,q) finite of even signature a representation ρ_A of SL_2(ℤ) on ℂ[A]: T e_x = e^{πi q(x)}e_x, S e_x = (γ̄/√|A|)Σ_y e^{−2πi b(x,y)}e_y, with factoring through SL_2(ℤ/N), N the level; of the metaplectic group in general.
as-functor: Contravariant: Core → representations; ρ_{A⊥B} ≅ ρ_A⊗ρ_B; O(A) commutes with ρ_A.
why: finite: ℂ[A] finite-dimensional; even signature: truth, S² = Z acts by i^{−σ}e_{−x} and defines a representation of SL_2 iff σ is even
origin: native
compute: Exact matrices over cyclotomic fields.
engines: none
formal: new (finite Fourier transform)
needs: finite-quadratic-modules.gauss-sum
test: For A = 0 it is trivial. not: it is a representation of SL_2(ℤ) for A = disc(A1).
from:  ; vector-valued modular forms for spec 008
