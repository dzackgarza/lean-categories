# local-lattices: Lattices over complete discrete valuation rings and their adelic products
objects: rational-lattices over R = O_v, the valuation ring of a nonarchimedean local field K_v of characteristic ≠ 2 with uniformizer π, residue field k of q elements; the adelic items take families over all places of a global field
morphisms: isometric embeddings of spaces preserving lattices
kind: both-none
paired-with: based-lattices over O_v
equality: isometry is decided by invariants to finite precision; equality of matrices over O_v is only semidecidable from below (inequality is detected at finite precision)
forgets-to: local-lattices.to-rational
parallel-routes: completion of the metric dual against metric dual of the completion: cell rational-lattices.dual-localization


### local-lattices.completion
kind: functor
statement: L ↦ L_v = O_v⊗_R L for a prime v of a Dedekind domain R, a composite R → R_{(v)} → O_v; V_v = K_v⊗V; L_v free. For real v only V_v exists.
as-functor: rational-lattices(R) → local-lattices(O_v), monoidal, commuting with duals.
why: Dedekind: truth, O_v is then a discrete valuation ring and L_v free
origin: derived rational-lattices.localize 032.base-change
compute: Same Gram matrix, entries exact in K.
engines: Hecke: local_basis_matrix (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.baseChangeFiniteIntegral ; mathlib IsDedekindDomain.HeightOneSpectrum.adicCompletionIntegers ; new for the rational space at a real place
needs: rational-lattices.localize 032.base-change
test: A2⊗ℤ_5 is unimodular. not: A2⊗ℤ_3 is.
from: m:forms:change_ring ; spec 003 FR-015 places R → R_p → R_v

### local-lattices.to-rational
kind: functor
statement: Inclusion of local-lattices(O_v) in rational-lattices with R = O_v.
as-functor: Fully faithful, monoidal.
why: none
origin: native
compute: Identity.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.rationalization ; new for the full inclusion
needs: rational-lattices.lattice
test: ⟨3⟩ over ℤ_3 has scale 3ℤ_3. not: it is essentially surjective over all R.
from:  ; category structure

### local-lattices.places
kind: method
statement: For a number field K: nonarchimedean places ↔ maximal ideals of O_K, archimedean ones ↔ embeddings up to conjugation; for L, distinguished places: v | 2, v | 𝔡(L), v | ∞, and those where L_v is not integral. For all other v L_v ≅ ⟨1,…,1,d⟩ is unimodular.
as-functor: Set-valued functor on fields; the finite set S(L) is an isometry invariant.
why: non-integral places: ⟨3⟩⊥⟨1/3⟩ has determinant 1 and is not unimodular at 3; number field: truth, finiteness of S(L) uses that a nonzero ideal has finitely many prime divisors and that K has finitely many archimedean places
origin: native
compute: Factor 2𝔡(L) and the denominators of the scale of L.
engines: Hecke: bad_primes (https://github.com/thofma/Hecke.jl/blob/master/src/EllCrv/LocalData.jl)
formal: mathlib IsDedekindDomain.HeightOneSpectrum
needs: local-lattices.completion
test: S(A2) = {2,3,∞}. not: A2⊗ℤ_2 is not unimodular.
from: m:forms:list_external_initializations ; spec 003 FR-015, FR-016 dyadic places

### local-lattices.finite-adeles
kind: constructor
statement: For a Dedekind R with infinitely many or finitely many primes: R̂ = ∏_v O_v, 𝔸_{K,f} = K⊗_R R̂ = restricted product of K_v with respect to O_v. L̂ = R̂⊗L = ∏ L_v, and L = V ∩ L̂ in V̂.
as-functor: Functors L ↦ L̂ to lattices over R̂ and V ↦ 𝔸_{K,f}⊗V.
why: finitely generated L: truth, R̂⊗L → ∏L_v is not surjective for L of infinite rank
origin: native
compute: Elements to finite precision: finitely many places, congruences.
engines: none
formal: mathlib IsDedekindDomain.FiniteAdeleRing ; lean-categories LeanCategories.Lattices.Valued.finiteIntegralAdeleBaseChange (over a number field) ; new for L = V ∩ L̂
needs: local-lattices.completion rational-lattices.localize
test: 1/6 ∈ 𝔸_{ℚ,f}, and 1/6 ∉ ℤ̂. not: (1/p)_p ∈ 𝔸_{ℚ,f}.
from:  ; spec 003 FR-019 finite adeles

### local-lattices.ring-adeles
kind: constructor
statement: For K a number field with integers R: the field adeles 𝔸_K = K_∞ × 𝔸_{K,f} and the integral ring adeles 𝔸_R = K_∞ × R̂; 𝔸_ℤ ≅ ℝ × ∏_p ℤ_p; 𝔸_K = K⊗_R 𝔸_R; K is discrete and cocompact in 𝔸_K.
as-functor: Functors of L: 𝔸_R⊗L = L_∞ × L̂ and 𝔸_K⊗V.
why: number field: truth, K_∞ uses the archimedean places
origin: native
compute: Finite precision representation.
engines: none
formal: mathlib NumberField.AdeleRing ; lean-categories LeanCategories.RingAdeleRing ; new for discreteness and compactness of the quotient
needs: local-lattices.finite-adeles
test: 𝔸_ℤ/ℤ ≅ solenoid, compact connected. not: 𝔸_ℤ is a field.
from:  ; spec 003 FR-019, FR-020 ring adeles

### local-lattices.unimodular-odd
kind: theorem
statement: If 2 ∈ O_v^×: a unimodular L is ≅ ⟨1,…,1,d⟩, d ∈ O_v^×/O_v^{×2} ≅ k^×/k^{×2}, classified by rank and d; L ↦ L/πL is a bijection on isometry classes with nondegenerate k-spaces.
as-functor: Equivalence on π_0 with quadratic spaces over k.
why: 2 a unit: truth, over ℤ_2 U and ⟨1,−1⟩ have equal rank and d
origin: native
compute: Hensel lifting.
engines: Hecke: jordan_decomposition (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md)
formal: lean-categories LeanCategories/Lattices/Valued/PadicHilbert.lean:87 (over the p-adic integers for odd p a unit is a square iff its residue is one) ; new (the diagonal form of a unimodular lattice and the classification by rank and discriminant)
needs: local-lattices.completion quadratic-spaces.local-classification
test: ⟨2,2⟩ ≅ ⟨1,1⟩ over ℤ_3. not: ⟨1,2⟩ ≅ ⟨1,1⟩ over ℤ_3.
from:  ; O'Meara §92

### local-lattices.jordan
kind: universal
statement: L = L_1⊥…⊥L_t with L_i 𝔭^{s_i}-modular, s_1 < … < s_t. The s_i, ranks and norms 𝔫(L^{𝔭^{s_i}}) are invariants. If 2 is a unit each L_i is unique up to isometry.
as-functor: Existence; the splitting is a multivalued choice, the type is a function on π_0.
why: 2 a unit (uniqueness): truth, over ℤ_2 ⟨1⟩⊥⟨2⟩ ≅ ⟨3⟩⊥⟨6⟩ with non-isometric components
origin: native
compute: Pivot on an entry of minimal valuation, preferring the diagonal.
engines: Hecke: jordan_decomposition (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/lattices.md); Sage: QuadraticForm.jordan_blocks_by_scale_and_unimodular, QuadraticForm.jordan_blocks_in_unimodular_list_by_scale_power, QuadraticForm.has_equivalent_Jordan_decomposition_at_prime (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Magma: pAdicJordanDecomposition (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.exists_jordanDecomposition (2 invertible) ; new for the dyadic case and the invariants
needs: local-lattices.unimodular-odd rational-lattices.i-modular 032.perfect-splitting
test: A2 over ℤ_3 ≅ ⟨2⟩⊥⟨6⟩. not: over ℤ_2 every Jordan component is diagonalizable.
from: m:forms:jordan_blocks_by_scale_and_unimodular m:forms:jordan_blocks_in_unimodular_list_by_scale_power m:forms:has_equivalent_Jordan_decomposition_at_prime ; spec 003 FR-017 Jordan decomposition

### local-lattices.dyadic-normal-form
kind: universal
statement: Over ℤ_2 a unimodular lattice is odd (Type I, ≅ ⟨ε_1,…,ε_n⟩) or even (Type II, ≅ U^a ⊥ V^b, b ≤ 1, V = [[2,1],[1,2]]). Symbol of a Jordan decomposition: scale q, rank n, sign ε = (2/det), type, oddity (trace mod 8); two symbols give isometric lattices iff related by oddity fusion in compartments and sign walking in trains.
as-functor: Complete invariant on π_0(ℤ_2-lattices).
why: R = ℤ_2: other dyadic rings need O'Meara 93:28 (more norm groups and weights)
origin: native
compute: Canonical symbol of Conway–Sloane.
engines: Sage: QuadraticForm.local_normal_form, QuadraticForm.local_genus_symbol (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: genus (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Magma: ConwaySymbol, Oddity (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.JordanDecomposition (the structure) ; new for the dyadic symbols
needs: local-lattices.jordan
test: U⊥⟨1⟩ ≅ ⟨1,1,−1⟩ over ℤ_2. not: U ≅ V over ℤ_2.
from: m:forms:local_normal_form m:forms:local_genus_symbol m:forms:parity ; spec 003 FR-017 dyadic Type I, Type II, oddity

### local-lattices.isometric
kind: decision
statement: L ≅ M over O_v iff the invariants agree: for 2 a unit, for each scale rank and determinant class; over ℤ_2 the canonical 2-adic symbol; over general dyadic O_v O'Meara's invariants (scales, norm groups, weights, determinant congruences and space embeddings).
as-functor: Equality in π_0 of Core.
why: none
origin: native
compute: Gram matrix to precision v(4𝔡)+1 for integral L: a congruent matrix is isometric by Newton iteration; then compare invariants.
engines: Sage: QuadraticForm.is_locally_equivalent_to (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: is_locally_isometric (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.JordanDecomposition (the structure) ; new for the complete invariants
needs: local-lattices.jordan local-lattices.dyadic-normal-form
test: A2 ≅ ⟨2,6⟩ over ℤ_3. not: A2 ≅ ⟨2,6⟩ over ℤ_2 (determinants 3 and 12).
from: m:forms:is_locally_equivalent_to ; spec 003 FR-021 placewise

### local-lattices.represents
kind: decision
statement: Representation of c ∈ K_v (or of a lattice N) by L_v: c = b(x,x) for some x ∈ L_v, also x primitive. The set of represented c is a union of cosets of O_v^{×2}, described by finitely many classes of L-dependent valuations and a periodicity c ↦ π²c; L_v is universal iff it represents every c ∈ O_v.
as-functor: Image of the norm map on points; Hom(N,L_v) ≠ ∅.
why: none
origin: native
compute: Hensel lifting: solve modulo 4πc by solution type, with recursion on the Jordan scales.
engines: Sage: QuadraticForm.is_locally_represented_number_at_place, QuadraticForm.is_locally_represented_number, QuadraticForm.local_representation_conditions, QuadraticForm.is_locally_universal_at_prime (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: is_locally_represented_by (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md)
formal: new (Hensel's lemma)
needs: local-lattices.jordan quadratic-spaces.represents
test: x²+y²+z² over ℤ_2 misses 7. not: it misses 3.
from: m:forms:QuadraticFormLocalRepresentationConditions m:forms:is_locally_represented m:forms:is_locally_represented_at_place m:forms:is_locally_represented_number m:forms:is_locally_represented_number_at_place m:forms:is_locally_universal_at_all_places m:forms:is_locally_universal_at_all_primes m:forms:is_locally_universal_at_prime m:forms:is_universal_at_all_finite_primes m:forms:is_universal_at_all_places m:forms:is_universal_at_prime m:forms:local_conditions_vector_for_prime m:forms:local_representation_conditions

### local-lattices.congruence-count
kind: method
statement: r_{p^k}(q,m) = |{x ∈ (ℤ/p^k)^n : q(x) ≡ m}|, split by solution type: zero (x ≡ 0 mod p), good (Hx ≢ 0 mod p), bad I/II (otherwise, by which scales are nonzero mod p). Good solutions lift p^{n−1}-fold.
as-functor: Function on forms modulo p^k; multiplicative in coprime moduli.
why: finite ring: cardinalities
origin: native
compute: Counting by blocks and convolution of Gauss sums.
engines: Sage: QuadraticForm.count_congruence_solutions, QuadraticForm.count_congruence_solutions__good_type, QuadraticForm.count_congruence_solutions__zero_type, QuadraticForm.count_congruence_solutions__bad_type (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (finite counting and Hensel lifting)
needs: quadratic-spaces.finite-field-count based-quadratic-modules.evaluate
test: x²+y² ≡ 1 mod 3 has 4 solutions, mod 9 12. not: zero-type solutions of x² ≡ 1 mod 3 exist.
from: m:forms:count_congruence_solutions m:forms:count_congruence_solutions__bad_type m:forms:count_congruence_solutions__bad_type_I m:forms:count_congruence_solutions__bad_type_II m:forms:count_congruence_solutions__good_type m:forms:count_congruence_solutions__zero_type m:forms:count_congruence_solutions_as_vector

### local-lattices.density
kind: method
statement: α_p(m,q) = lim_{k→∞} p^{−k(n−1)} r_{p^k}(q,m), stationary for k large, with a bound from v_p(4m) and the Jordan scales, if m ≠ 0; for m = 0 the limit exists when q is nondegenerate with n ≥ 3; primitive density counts x ≢ 0 mod p. More generally α_p(N,L) for representing a lattice N, and α_p(L,L) enters the mass.
as-functor: Function on local isometry classes of pairs.
why: m ≠ 0 or n ≥ 3 (for m = 0 the vectors in pL contribute a factor p^{2−n}): truth, xy = 0 has r_{p^k} ~ k·p^k
origin: native
compute: Recursion by types: α = good + zero + bad reductions.
engines: Sage: QuadraticForm.local_density, QuadraticForm.local_primitive_density, QuadraticForm.local_density_congruence, QuadraticForm.local_good_density_congruence, QuadraticForm.local_zero_density_congruence, QuadraticForm.local_bad_density_congruence (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: lean-categories LeanCategories/Lattices/Valued/LocalDensity.lean, LeanCategories/Lattices/Valued/DensityProduct.lean (the self-density as a Haar volume of the integral orthogonal group, and the product over the places) ; new (the densities as limits of congruence counts and their stationarity)
needs: local-lattices.congruence-count
test: For x²+y², m = 1, p = 3: α_3 = 4/3. not: α_p(q,m) = 1 for all p ∤ 2m det q.
from: m:forms:local_density m:forms:local_density_congruence m:forms:local_primitive_density m:forms:local_primitive_density_congruence m:forms:local_good_density_congruence m:forms:local_good_density_congruence_even m:forms:local_good_density_congruence_odd m:forms:local_zero_density_congruence m:forms:local_bad_density_congruence m:forms:local_badI_density_congruence m:forms:local_badII_density_congruence ; spec 003 FR-036 local densities

### local-lattices.mass-factor
kind: method
statement: The p-mass m_p(L) of Conway–Sloane: ∏_q M_q(f_q) · ∏_{q<q'}(q'/q)^{½n(q)n(q')} · 2^{n(I,I)−n(II)} (last factor for p = 2). Species 0: M_q = 1; 2s−1: ½∏_{i<s}(1−p^{−2i})^{−1}; 2s with sign ε: the same times (1−εp^{−s})^{−1}; species determined by f_q and its neighbours. Equal to std_p for p ∤ 2 det L.
as-functor: Function on π_0(ℤ_p-lattices).
why: R = ℤ_p: the 2-adic bookkeeping is for ℤ_2
origin: native
compute: From the Jordan symbol: species, diagonal factor, cross product, type factor.
engines: Sage: QuadraticForm.conway_p_mass, QuadraticForm.conway_diagonal_factor, QuadraticForm.conway_cross_product_doubled_power, QuadraticForm.conway_type_factor, QuadraticForm.conway_species_list_at_2, QuadraticForm.conway_species_list_at_odd_prime, QuadraticForm.conway_standard_p_mass (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (.jordan and finite orthogonal group orders)
needs: local-lattices.jordan local-lattices.dyadic-normal-form quadratic-spaces.finite-field-count
test: For E8, m_p = std_p for every odd p. not: m_3(A2) = std_3.
from: m:forms:conway_cross_product_doubled_power m:forms:conway_diagonal_factor m:forms:conway_octane_of_this_unimodular_Jordan_block_at_2 m:forms:conway_p_mass m:forms:conway_species_list_at_2 m:forms:conway_species_list_at_odd_prime m:forms:conway_standard_p_mass m:forms:conway_type_factor m:forms:Kitaoka_mass_at_2 m:forms:Watson_mass_at_2 m:forms:Pall_mass_density_at_odd_prime m:forms:mass_at_two_by_counting_mod_power

### local-lattices.spinor-norm-group
kind: method
statement: θ(SO(L_v)) ⊆ K_v^×/K_v^{×2}. If 2 is a unit and L_v is unimodular of rank ≥ 2 it is O_v^×K_v^{×2}/K_v^{×2}; if a modular component has rank ≥ 2 (v odd) or ≥ 3 (v dyadic) it contains O_v^×.
as-functor: Function on π_0; image of quadratic-spaces.spinor-norm on the stabilizer of L_v.
why: rank ≥ 2: truth, for ⟨1⟩ SO is trivial
origin: native
compute: Kneser and Earnest–Hsia formulas from the Jordan type.
engines: Magma: SpinorCharacters, IsSpinorNorm, AutomorphousClasses (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Hecke: _spinor_generators (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Quad/GenusRep.jl)
formal: lean-categories LeanCategories.Lattices.Valued.spinorNormOfNondegenerate ; new for the local values
needs: local-lattices.jordan quadratic-spaces.spinor-norm
test: For ⟨1,3⟩ over ℤ_3: generated by 3. not: for ⟨1,1⟩ over ℤ_3 it contains 3.
from:  ; spec 003 FR-025
