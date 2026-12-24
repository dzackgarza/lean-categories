# definite-lattices: Positive definite lattices
objects: rational-lattices over ℤ (K = ℚ) with b positive definite; or over the integers of a totally real field with b totally positive definite, reduced to ℤ by the trace form
morphisms: isometric embeddings
kind: existence
paired-with: based-lattices (positive definite Gram matrix)
equality: isometry is decidable (definite-lattices.isometry); the finite sets below are canonical
forgets-to: definite-lattices.to-rational definite-lattices.to-euclidean
parallel-routes: none


### definite-lattices.to-rational
kind: functor
statement: Full inclusion into rational-lattices(ℤ); closed under ⊥, ⊗, duals, sublattices. The condition is Sylvester's on any Gram matrix.
as-functor: Fully faithful monoidal functor.
why: ℤ or totally real integers: positivity needs an ordering of K
origin: native
compute: Leading minors.
engines: Magma: IsPositiveDefinite (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: is_positive_definite (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.definiteForget ; new for the closure properties
needs: rational-lattices.lattice quadratic-spaces.definite
test: A2 is an object. not: U is.
from: m:forms:is_positive_definite m:forms:is_definite

### definite-lattices.to-euclidean
kind: functor
statement: L ↦ (L_ℝ, L) a cocompact discrete subgroup of a Euclidean space with inner product b_ℝ.
as-functor: Functor to pairs (Euclidean space, ℤ-lattice).
why: none
origin: native
compute: Exact Gram matrix; coordinates in a real closed field only when asked.
engines: none
formal: mathlib IsZLattice (the target property) ; lean-categories LeanCategories/Lattices/Valued/Topological.lean (realLatticeImageIsZLattice), LeanCategories/Lattices/Valued/RealTorus.lean (realQuotient_compact) ; new for functoriality on isometries
needs: definite-lattices.to-rational rational-lattices.real-space-lattice
test: A2 ↦ the hexagonal lattice with minimal length √2. not: every Euclidean ℤ-lattice has a rational Gram matrix.
from:  ; spec 003 ZLattice comparison

### definite-lattices.short-vectors
kind: method
statement: For c ≥ 0 the finite set L_{≤c} = {x : N(x) ≤ c} and the shells L_c = {x : N(x) = c}, closed under ±; r_L(c) = |L_c|. Primitive vectors: the subset with x ∉ kL for all k ≥ 2.
as-functor: Functors L ↦ L_{≤c} from definite lattices with isometric embeddings to finite sets; O(L) acts.
why: definite: truth, in U the set N(x) = 0 is infinite
origin: native
compute: Fincke–Pohst enumeration after LLL.
engines: Sage: FreeQuadraticModule_integer_symmetric.short_vectors, FreeQuadraticModule_integer_symmetric.enumerate_short_vectors (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Sage: QuadraticForm.short_vector_list_up_to_length, QuadraticForm.short_primitive_vector_list_up_to_length, QuadraticForm.vectors_by_length, QuadraticForm.representation_vector_list (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); PARI: qfminim, qfrep (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html); Hecke: short_vectors (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: ShortVectors (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.representationSet, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.representationSet_finite, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.representationNumber ; new for the balls and the primitive vectors
needs: definite-lattices.to-rational based-lattices.cholesky
test: E8: 240 vectors of norm 2, 2160 of norm 4. not: A2 has 12 vectors of norm 2.
from: m:forms:enumerate_short_vectors m:forms:short_primitive_vector_list_up_to_length m:forms:short_vector_list_up_to_length m:forms:short_vectors m:forms:vectors_by_length m:forms:representation_number_list m:forms:representation_vector_list ; spec 003 FR-030

### definite-lattices.minimum
kind: method
statement: min(L) = min{N(x) : x ≠ 0}, attained for L ≠ 0; Min(L) = its shell, kissing number |Min(L)|; packing radius ½√min. max over a negative definite lattice is −min(L(−1)).
as-functor: Function on Core; L ⊆ M ⇒ min(L) ≥ min(M).
why: none
origin: derived definite-lattices.short-vectors
compute: definite-lattices.short-vectors with c = smallest Gram diagonal.
engines: Sage: FreeQuadraticModule_integer_symmetric.minimum, FreeQuadraticModule_integer_symmetric.maximum (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: minimum, shortest_vectors (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: Minimum, KissingNumber, ShortestVectors, PackingRadius (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.IsMinimalVector, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.exists_isMinimalVector ; new for the kissing number and the packing radius
needs: definite-lattices.short-vectors
test: min(E8) = 2, kissing number 240. not: min(L^#) = 1/min(L): for A2 it is 2/3.
from: m:based:shortest_vector m:forms:minimum m:forms:maximum

### definite-lattices.successive-minima
kind: method
statement: λ_i(L) = least c with rank ⟨L_{≤c}⟩ ≥ i, i = 1..n. Minkowski: d(L) ≤ ∏λ_i ≤ γ_n^n d(L), γ_n the Hermite constant.
as-functor: Order-preserving functions on Core.
why: none
origin: derived definite-lattices.short-vectors
compute: Enumerate up to the largest basis norm.
engines: Magma: SuccessiveMinima (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: successive_minima (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/IntegerLattices/ShortVectors.jl)
formal: new (rank of spans of shells)
needs: definite-lattices.short-vectors
test: ⟨1⟩⊥⟨3⟩: 1,3. not: vectors attaining all λ_i form a basis in every rank.
from:  ; Magma Lattices

### definite-lattices.hermite
kind: method
statement: γ(L) = min(L)/d(L)^{1/n}, centre density δ = (min/4)^{n/2}/d^{1/2}, density Δ = δ·vol(B_n); invariants of similarity.
as-functor: Functions on definite lattices up to similitude with values in real algebraic numbers (γ^n rational).
why: none
origin: derived definite-lattices.minimum 034.determinant
compute: Exact γ^n ∈ ℚ.
engines: Magma: HermiteNumber, HermiteConstant, CentreDensity, Density (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.exists_ne_zero_pairing_le (γ(L) ≤ n for positive definite integral lattices) ; new for γ, the centre density and the density
needs: definite-lattices.minimum
test: γ(E8) = 2, γ(A2)² = 4/3. not: γ(L^#) = γ(L) for all L.
from: m:based:gaussian_heuristic m:based:hadamard_ratio ; Magma Lattices

### definite-lattices.close-vectors
kind: method
statement: For t ∈ V and c: {x ∈ L : N(x−t) ≤ c}, finite; dist(t,L)² = min_x N(x−t), attained; the closest vectors.
as-functor: Functor on pairs (L,t) with isometries; L-translation equivariant: x ↦ x+l.
why: definite: truth, as definite-lattices.short-vectors
origin: native
compute: Enumeration with offset; Babai start.
engines: Sage: FreeQuadraticModule_integer_symmetric.enumerate_close_vectors (https://doc.sagemath.org/html/en/reference/modules/sage/modules/free_quadratic_module_integer_symmetric.html); Hecke: close_vectors (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: CloseVectors, ClosestVectors (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.representationSet_finite (finite shells about t = 0) ; new for balls about any t and for closest vectors
needs: definite-lattices.short-vectors based-lattices.nearest-plane
test: In ℤ², t = (½,½): 4 closest vectors at squared distance ½. not: the closest vector is unique for all t.
from: m:based:closest_vector m:forms:enumerate_close_vectors

### definite-lattices.voronoi-cell
kind: universal
statement: Vor(L) = {t ∈ V_ℝ : N(t) ≤ N(t−x) ∀x ∈ L}, a polytope tiling V_ℝ under L; facets ↔ relevant vectors x (±x are the only shortest vectors in x+2L), opposite facets ↔ pairs ±x; at most 2(2^n−1) facets. Its dual tiling is the Delaunay subdivision.
as-functor: Functor Core → polytopes with lattice action.
why: definite: truth, the cell of an indefinite form is not bounded
origin: native
compute: Minimal vectors of the 2^n−1 nonzero classes of L/2L, then vertex enumeration.
engines: Magma: VoronoiCell, VoronoiGraph, VoronoiRelevantVectors (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (convex-polyhedra from finitely many half-spaces)
needs: definite-lattices.close-vectors convex-polyhedra.from-inequalities
test: A2: a hexagon. not: the Voronoi cell of every rank-2 lattice is a hexagon.
from: m:based:voronoi_cell m:based:voronoi_relevant_vectors ; Magma Lattices

### definite-lattices.covering-radius
kind: method
statement: μ(L)² = max_t dist(t,L)², attained at vertices of Vor(L) (holes; deep holes are the maxima); rational for rational L.
as-functor: Function on Core; holes form a finite O(L)-set modulo L.
why: none
origin: derived definite-lattices.voronoi-cell
compute: Circumcentres of Delaunay polytopes.
engines: Magma: CoveringRadius, Holes, DeepHoles (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (maximum over finitely many vertices)
needs: definite-lattices.voronoi-cell
test: μ(ℤ^n)² = n/4; μ(E8)² = 1. not: μ(A2)² = ½ (it is 2/3).
from:  ; Magma Lattices

### definite-lattices.theta-series
kind: functor
statement: θ_L(τ) = Σ_{x∈L} q^{N(x)/2}, q = e^{2πiτ}; as a formal series Σ_c r_L(c)q^{c/2}. θ_{L⊥M} = θ_Lθ_M. Coefficients to any precision; θ determines n, d(L), min(L), not L.
as-functor: Monoid homomorphism π_0(definite lattices,⊥) → formal series under multiplication, natural in no larger class of maps.
why: definite: truth, coefficients are infinite otherwise
origin: native
compute: Enumeration, or basis of a modular form space with finitely many coefficients.
engines: Sage: QuadraticForm.theta_series, QuadraticForm.theta_by_pari, QuadraticForm.theta_by_cholesky (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Magma: ThetaSeries (https://magma.maths.usyd.edu.au/magma/handbook/lattices); PARI: qfrep (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.thetaSeries, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.coeff_thetaSeries (formal series Σ r_L(c)X^c for integral lattices) ; new for θ_{L⊥M} = θ_Lθ_M, the function of τ and the determination of n, d(L), min(L)
needs: definite-lattices.short-vectors
test: θ_{E8} = 1+240q+2160q²+6720q³+…. not: θ_L = θ_M implies L ≅ M: E8², D16⁺.
from: m:forms:theta_series m:forms:theta_by_cholesky m:forms:theta_by_pari ; spec 003 FR-035 theta series

### definite-lattices.theta-modular
kind: theorem
statement: Poisson: θ_L(−1/τ) = (τ/i)^{n/2}d(L)^{−1/2}θ_{L^#}(τ). For L even of even rank n and level N, θ_L ∈ M_{n/2}(Γ_0(N),χ), χ(a) = ((−1)^{n/2}d/a); half-integral weight for n odd. Even unimodular: level 1, n ≡ 0 mod 8.
as-functor: Compatibility of L ↦ L^# with the Fricke type transformation.
why: even: truth, for ⟨1⟩ only the theta subgroup acts; the character and n even: truth
origin: native
compute: Coefficients up to the Sturm bound determine θ_L.
engines: Magma: ThetaSeriesModularFormSpace, ThetaSeriesModularForm (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: mathlib jacobiTheta, jacobiTheta_S_smul (the case L = ℤ) ; new for rank n, level N, the character and even unimodular lattices
needs: definite-lattices.theta-series 034.level 034.metric-dual
test: θ_{E8} = E_4. not: θ_{A2} ∈ M_1(SL_2(ℤ)).
from:  ; spec 003 FR-035 modular transformation, Poisson

### definite-lattices.theta-harmonic
kind: method
statement: For P harmonic of degree k on V_ℝ: θ_{L,P} = Σ P(x)q^{N(x)/2}, of weight n/2+k, a cusp form for k > 0. A shell is a spherical t-design iff Σ_{x∈L_c}P(x) = 0 for 1 ≤ deg P ≤ t.
as-functor: Linear in P, O(L)-invariant; averages over O(L) reduce to invariant harmonics.
why: harmonic: truth, for P = N^k quasi-modular forms arise
origin: native
compute: Exact sums over shells.
engines: Magma: ThetaSeries (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (finite sums over shells)
needs: definite-lattices.theta-series
test: The norm-2 shell of E8 is a 7-design. not: it is an 8-design.
from:  ; Venkov designs

### definite-lattices.theta-degree-g
kind: method
statement: For g ≥ 1: θ_L^{(g)}(Z) = Σ_{X∈L^g} exp(πi tr(Gram(X)Z)), coefficients r_L(T) = |{X ∈ L^g: Gram(X) = T}| for T positive semidefinite g×g; θ^{(g)} for g = n determines L.
as-functor: Multiplicative for ⊥; T-coefficients are counts of maps 032 from the form T.
why: definite: finiteness of counts
origin: native
compute: Backtracking over short vectors.
engines: Sage: QuadraticForm.theta_series_degree_2 (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (counting tuples)
needs: definite-lattices.theta-series
test: For ⟨1⟩, g = 2, T = [[1,1],[1,1]]: 2. not: θ^{(2)} distinguishes E8² from D16⁺.
from: m:forms:theta_series_degree_2

### definite-lattices.automorphism-group
kind: constructor
statement: O(L) for L definite is finite; it is faithfully represented on L_{≤c} when L_{≤c} generates V, and is the group of permutations of that set preserving inner products and extending to L.
as-functor: Restriction of 034.orthogonal-group; functor Core → finite groups.
why: definite: truth, O(⟨1⟩⊥⟨−2⟩) is infinite
origin: native
compute: Plesken–Souvignier backtracking with fingerprints.
engines: Sage: QuadraticForm.automorphism_group, TernaryQF.automorphisms, TernaryQF.number_of_automorphisms (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: automorphism_group_generators, automorphism_group_order (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: AutomorphismGroup (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action); PARI: qfauto (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.orthogonalGroup_finite, LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.orthogonalGroupCard ; new for the action on a shell
needs: definite-lattices.short-vectors 034.orthogonal-group
test: |O(ℤ^n)| = 2^n n!; |O(A2)| = 12. not: O(A2) = W(A2).
from: m:forms:automorphism_group m:forms:automorphisms m:forms:number_of_automorphisms m:forms:set_number_of_automorphisms

### definite-lattices.isometry
kind: decision
statement: Decide L ≅ M and return an isometry: images of basis vectors are searched among vectors of the same norm.
as-functor: Restriction of 034.isometric.
why: definite: finiteness of candidate sets
origin: native
compute: Plesken–Souvignier with invariants (theta coefficients, genus) first.
engines: Hecke: is_isometric_with_isometry (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Magma: IsIsometric (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action); PARI: qfisom (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html); Sage: QuadraticForm.is_globally_equivalent_to (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: mathlib QuadraticMap.Equivalent (the relation) ; new for the search
needs: definite-lattices.short-vectors definite-lattices.automorphism-group
test: A3 ≅ D3. not: E8² ≅ D16⁺.
from: m:forms:is_globally_equivalent_to

### definite-lattices.root-type
kind: method
statement: The norm-2 vectors of an integral definite lattice L form a finite simply laced root system in their span; its type is a multiset of A_n, D_n, E_n, and the root sublattice is the sum of these lattices. With the k pairs of norm-1 vectors: L = ⟨1⟩^k⊥L', L' without norm-1 vectors, and the vectors of norm 1 and 2 form B_k plus the roots of L'.
as-functor: Functor from integral definite lattices with isometric embeddings to simply laced root systems with injective, inner-product preserving maps of roots.
why: integral: truth, for non-integral forms 2b(x,y)/b(y,y) need not be integral
origin: derived definite-lattices.short-vectors 034.roots
compute: Shell, simple roots by a generic functional, Dynkin components.
engines: Hecke: root_lattice_recognition, root_lattice_recognition_fundamental (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.rootLatticeRootPairing (for root lattices) ; new for the type of a general lattice
needs: definite-lattices.short-vectors 034.root-lattice 034.roots
test: D16⁺ has root type D16. not: the Leech lattice has roots.
from:  ; spec 003 FR-030 ADE classification

### definite-lattices.ade-classification
kind: theorem
statement: A definite even lattice generated by norm-2 vectors is ≅ a unique orthogonal sum of A_n (n≥1), D_n (n≥4), E_6, E_7, E_8. Finite simply laced root systems ↔ such lattices ↔ finite unions of these Dynkin diagrams, independently of the realization chosen.
as-functor: Equivalence Core(simply laced finite root systems) ≃ Core(definite root lattices).
why: definite: truth, affine diagrams give semidefinite forms; norm 2: truth, ℤ is generated by norm-1 vectors and is not in the list
origin: native
compute: definite-lattices.root-type.
engines: Hecke: root_lattice_recognition (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.rootLatticeRootPairing (the root pairing of a root lattice) ; new for the classification
needs: definite-lattices.root-type 034.root-lattice 034.orthogonal-decomposition
test: A3 = D3 is counted once. not: D4 ≅ A2⊥A2.
from:  ; spec 003 ADE realizations, independence and uniqueness

### definite-lattices.perfect-form
kind: decision
statement: L is perfect iff the x⊗x, x ∈ Min(L), span Sym²(V); eutactic iff the inverse form is a positive combination of them; extreme (local maximum of γ) iff both (Voronoi). In each rank finitely many perfect forms up to similitude.
as-functor: Predicates on similarity classes.
why: positive definite: truth, Min(L) is finite; finite number of classes is Voronoi's theorem in fixed rank
origin: native
compute: Rank of a matrix of size n(n+1)/2; linear programming; Voronoi's algorithm for enumeration.
engines: PARI: qfperfection (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: new (linear algebra on the minimal shell)
needs: definite-lattices.minimum
test: A_n, D_n (n≥4), E_n are extreme. not: ℤ² is perfect.
from:  ; Voronoi's algorithm

### definite-lattices.sublattices
kind: method
statement: For m ≥ 1 the finite set of sublattices of index m, up to O(L), and of overlattices M ⊇ L integral; those isometric to a given lattice.
as-functor: Functors Core → finite O(L)-sets.
why: finite rank gives finiteness: every sublattice of index m contains mL and L/mL is finite; for overlattices, M ⊆ L^#
origin: native
compute: Hermite normal forms; isotropic subgroups for overlattices.
engines: Magma: Sublattices, SublatticeClasses (https://magma.maths.usyd.edu.au/magma/handbook/lattices_with_group_action)
formal: lean-categories LeanCategories/Algebra/SubgroupFiniteness.lean (finite_subgroups_of_index, for any finitely generated group) ; new for orbits under O(L), overlattices and the isometry condition
needs: definite-lattices.automorphism-group 034.overlattice
test: ℤ² has 3 sublattices of index 2. not: they form one O(ℤ²)-orbit (D2 and ⟨1,4⟩).
from: m:forms:sublattice

### definite-lattices.niemeier
kind: theorem
statement: Even unimodular definite lattices: rank 8: E8; 16: E8², D16⁺; 24: 24 classes, determined by their root systems, 23 with roots spanning V and constant Coxeter number, and the Leech lattice without roots.
as-functor: Classification of π_0 in ranks 8,16,24.
why: even unimodular definite, rank ≤ 24: truth, in rank 32 the mass exceeds 4·10⁷
origin: native
compute: Neighbours and mass check.
engines: Hecke: genus_representatives (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: LatticeDatabase (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (classification; lean-categories has e8Lattice_isUnimodular in LeanCategories/Lattices/Valued/Standard.lean and the Gram matrix leechGramMatrixData in LeanCategories/Lattices/Valued/LeechLatticeData.lean)
needs: definite-lattices.root-type lattice-genera.mass
test: E8³ and D16⁺⊥E8 both have Coxeter number 30. not: root systems classify even unimodular lattices of rank 32.
from:  ; Niemeier 1973
