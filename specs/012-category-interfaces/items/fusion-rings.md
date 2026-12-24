# fusion-rings: Fusion rings and modular data
objects: A ring A free as a Z-module on a chosen finite basis B ∋ 1 with xy = ΣN_{xy}^z z, N ≥ 0, and an involution * of B extending to an anti-involution with N_{xy}^1 = δ_{y,x*}. Modular data, twists and F-symbols are further chosen data attached to a categorification.
morphisms: Based ring homomorphisms (non-negative matrices, preserving 1 and *).
kind: chosen
paired-with: none
equality: Coordinates in B.
forgets-to: 020.additive-group
parallel-routes: none

### fusion-rings.from-fusion-coefficients
kind: constructor
statement: A ring from a tensor N; axioms: associativity Σ_eN_{ab}^eN_{ec}^d = Σ_fN_{bc}^fN_{af}^d, unit, duality; multiplicity-free if N ≤ 1.
as-functor: Functor on bijections of bases.
why: none
origin: native
compute: direct
engines: Sage: sage.algebras.fusion_rings.fusion_ring FusionRing.{N_ijk, Nk_ij, is_multiplicity_free, get_order, fusion_labels} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/fusion_ring.html)
formal: new from 025.free
needs: 025.free
test: Z/n group ring; not: any associative N with unit has duals.
from: cap:algebras.fusion-rings-and-modular-data; Sage names of the same operation: algebras.fusion_rings.fusion_ring *

### fusion-rings.frobenius-perron
kind: method
statement: FPdim(x) = Perron eigenvalue of N_x: the unique ring homomorphism A → R positive on B; total Σ FPdim².
as-functor: Natural: preserved by based homomorphisms.
why: finite basis: Perron-Frobenius
origin: native
compute: algebraic numbers
engines: Sage: sage.algebras.fusion_rings.fusion_ring FusionRing.Element.q_dimension (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/fusion_ring.html), sage.algebras.fusion_rings.fusion_ring FusionRing.global_q_dimension
formal: new from fusion-rings.from-fusion-coefficients
needs: fusion-rings.from-fusion-coefficients
test: Fibonacci: FPdim(τ) = (1+√5)/2; not: FPdim is always an integer.
from: cap:algebras.fusion-rings-and-modular-data

### fusion-rings.affine-lie-type
kind: constructor
statement: FR(X_n, level k): basis dominant weights with <λ,θ^∨> ≤ k; product by Kac-Walton (affine Weyl group reduction of the tensor product) = Verlinde ring; central charge c = k dim g/(k+h^∨).
as-functor: Quotient of the representation ring by the fusion ideal.
why: none
origin: native
compute: direct
engines: Sage: sage.algebras.fusion_rings.fusion_ring FusionRing (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/fusion_ring.html), sage.algebras.fusion_rings.fusion_ring FusionRing.{fusion_level, fusion_l, virasoro_central_charge}
formal: new from weyl-characters.weight-ring and based-root-systems.alcove-geometry
needs: weyl-characters.weight-ring based-root-systems.alcove-geometry
test: A_1 level 1 is Z[Z/2]; not: it is a subring of the representation ring.
from: cap:algebras.fusion-rings-and-modular-data

### fusion-rings.modular-data
kind: method
statement: S-matrix s_{ij}, T = diag(θ_i), charge conjugation C, D_±, total order; (ST)³ = p^+S², S² ∝ C; ribbon element and twist θ_i = q^{(λ,λ+2ρ)}; conjugate S.
as-functor: Projective representation of SL_2(Z) attached to a modular category.
why: modular: S invertible
origin: native
compute: cyclotomic field
engines: Sage: sage.algebras.fusion_rings.fusion_ring FusionRing.{s_matrix, s_ij, s_ijconj, twists_matrix, conj_matrix, D_plus, D_minus, total_q_order, root_of_unity} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/fusion_ring.html), sage.algebras.fusion_rings.fusion_ring FusionRing.Element.{ribbon, twist}
formal: new from fusion-rings.affine-lie-type
needs: fusion-rings.affine-lie-type
test: S is symmetric; not: S is always real.
from: cap:algebras.fusion-rings-and-modular-data

### fusion-rings.verlinde-formula
kind: theorem
statement: N_{ij}^k = Σ_r S_{ir}S_{jr}S_{kr}^*/S_{0r} for normalized unitary S; characters x_i ↦ S_{ir}/S_{0r} diagonalize the fusion ring. The right side is a nonnegative integer when S comes from a modular tensor category.
as-functor: Natural for Galois conjugation of S.
why: none
origin: derived fusion-rings.modular-data
compute: exact cyclotomic
engines: Sage: sage.algebras.fusion_rings.fusion_ring FusionRing.N_ijk (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/fusion_ring.html)
formal: new from fusion-rings.modular-data
needs: fusion-rings.modular-data
test: for Z/2: S = (1/√2)[[1,1],[1,-1]]; not: it holds with S_{0r} = 0 allowed.
from: cap:algebras.fusion-rings-and-modular-data

### fusion-rings.quantum-double
kind: constructor
statement: Twisted or untwisted Drinfeld double D(G) of a finite group: basis pairs (conjugacy class g, irreducible character of the centralizer); S, T, dimensions, fusion.
as-functor: Functor on isomorphisms of finite groups; center of Vec_G.
why: finite G
origin: native
compute: finite
engines: Sage: sage.algebras.fusion_rings.fusion_double FusionDouble (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/fusion_double.html)
formal: new from fusion-rings.modular-data
needs: fusion-rings.modular-data
test: S_3 gives rank 8; not: rank is the number of conjugacy classes of G.
from: cap:algebras.fusion-rings-and-modular-data; Sage names of the same operation: algebras.fusion_rings.fusion_double *

### fusion-rings.f-symbols
kind: method
statement: Solutions F^{abc}_d (matrices) of the pentagon equations with chosen gauge; multiplicity-free case; orthogonal or cyclotomic gauge; Gröbner solving with symmetries; certification of pentagons.
as-functor: Associator of a fusion category; solutions up to gauge ↔ categorifications (finitely many, Ocneanu rigidity).
why: characteristic 0 field for rigidity
origin: native
compute: polynomial systems
engines: Sage: sage.algebras.fusion_rings.f_matrix FMatrix (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/f_matrix.html), sage.algebras.fusion_rings.f_matrix FMatrix.{fmatrix, fmat, get_defining_equations, certify_pentagons, find_orthogonal_solution, find_cyclotomic_solution, field}
formal: mathlib CategoryTheory.MonoidalCategory (pentagon as an axiom on associators) ; new for matrix solutions, gauges, solving and certification, from fusion-rings.from-fusion-coefficients
needs: fusion-rings.from-fusion-coefficients
test: the Ising fusion rules have two solutions up to gauge over C; not: every fusion ring has a solution.
from: cap:algebras.fusion-rings-and-modular-data; Sage names of the same operation: algebras.fusion_rings.f_matrix * algebras.fusion_rings.fast_parallel_* * algebras.fusion_rings.poly_tup_engine * algebras.fusion_rings.shm_managers *

### fusion-rings.r-symbols-and-braids
kind: method
statement: R^{ab}_c with hexagon equations; braid group B_n representation on Hom(d, a^{⊗n}) computed from F and R; relation check; unitary and locality structure.
as-functor: Functor from the braid groupoid.
why: none
origin: native
compute: finite matrices
engines: Sage: sage.algebras.fusion_rings.fusion_ring FusionRing.{r_matrix, get_braid_generators, gens_satisfy_braid_gp_rels, get_computational_basis, get_fmatrix} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/fusion_rings/fusion_ring.html)
formal: mathlib CategoryTheory.BraidedCategory (hexagons as axioms on braidings) ; new for matrix solutions and for braid group representations, from fusion-rings.f-symbols and coxeter-systems.braid-group
needs: fusion-rings.f-symbols coxeter-systems.braid-group
test: R^{ab}_cR^{ba}_c = θ_c/(θ_aθ_b); not: R² = 1 for Fibonacci.
from: cap:algebras.fusion-rings-and-modular-data
