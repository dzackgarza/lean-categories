# lattice-genera: Genera and spinor genera of lattices
objects: genera: classes of lattices (V,b,L) over the integers R of a global field K (R = ℤ in the named algorithms) under L ~ M iff V ≅ W over K and L_v ≅ M_v for every nonarchimedean v, together with their isometry and spinor classes
morphisms: the groupoid whose objects are the lattices of one genus and whose morphisms are isometries; genera themselves form a discrete commutative monoid under ⊥
kind: existence
paired-with: none; a representative lattice is chosen data, functor lattice-genera.representative is a multivalued choice
equality: equality of genera is equality of local symbols (decidable); equality of spinor genera and of isometry classes are finer relations
forgets-to: lattice-genera.symbols lattice-genera.discriminant-form
parallel-routes: lattice to genus to discriminant form against lattice to discriminant form: cell lattice-genera.discriminant-comparison (isometry of finite quadratic modules, not canonical, so stated on isomorphism classes)


### lattice-genera.same-genus
kind: decision
statement: gen(L) = gen(M) iff rk, signatures and L_v ≅ M_v for all v | 2𝔡(L)𝔡(M) agree (R = ℤ; over other global fields also det V = det W in K^×/K^{×2}). Equivalently L̂ ≅ M̂ and L_∞ ≅ M_∞; equivalently L⊥U ≅ M⊥U for R = ℤ and even or odd L of any rank ≥ 1.
as-functor: Equality of images under the functor L ↦ (L̂,L_∞) on π_0.
why: determinants: outside 2𝔡(L)𝔡(M) unimodular lattices of one rank are isometric iff their determinants agree modulo squares of units; over ℤ the listed places fix the determinant; the last criterion needs R = ℤ: truth, L⊥U is indefinite of rank ≥ 3 with one class in its genus
origin: native
compute: Local symbols at finitely many primes.
engines: Hecke: genus (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Sage: Genus (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/all.html); Magma: IsGenus, Genus (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.SameGenus, LeanCategories.Lattices.Valued.sameGenus_iff_sameAdeleGenus, LeanCategories.Lattices.Valued.sameGenus_iff_isClassicallyLocallyIsometric (over ℤ) ; new for the finite set of places and other fields
needs: local-lattices.isometric 034.signature quadratic-spaces.hasse-minkowski
test: E8² and D16⁺ are in one genus. not: ⟨1,1⟩ and ⟨2⟩⊥⟨2⟩ are.
from: m:forms:genus cap:quadratic-forms.arithmetic-and-genera ; spec 003 FR-021 ring-adelic genus

### lattice-genera.symbols
kind: method
statement: The Conway–Sloane symbol of a ℤ-lattice: signature and for each p | 2d the canonical p-adic symbol; determinant, rank, scale, norm, level, parity are functions of it. The placewise criterion: a genus is a family (L_v)_v of local classes with global conditions of lattice-genera.exists.
as-functor: Injective map from genera of rank n and determinant d to finite families of local symbols.
why: finitely many p: truth, at p ∤ 2d the local class is determined by n and d
origin: native
compute: Jordan decompositions.
engines: Sage: QuadraticForm.CS_genus_symbol_list, QuadraticForm.global_genus_symbol, GenusSymbol_global_ring.local_symbols (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html); Hecke: local_symbols (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/genusherm.md); Magma: ConwaySymbol (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: lean-categories LeanCategories.Lattices.Valued.SameGenus (the relation) ; new for the symbols
needs: lattice-genera.same-genus local-lattices.dyadic-normal-form
test: A2: II_{2,0}(3^{−1}). not: A1 has an even 2-adic symbol of scale 1.
from: m:forms:CS_genus_symbol_list m:forms:global_genus_symbol ; spec 003 FR-021 placewise criterion

### lattice-genera.exists
kind: theorem
statement: A family of local symbols with (s,t), rank n and determinant d ∈ ℤ is a genus iff each symbol exists, their determinants agree with d modulo squares of units, sign d = (−1)^t, and the oddity formula s−t + Σ_{p odd} p-excess ≡ oddity mod 8 holds.
as-functor: Image of lattice-genera.symbols.
why: R = ℤ: over number fields replace the oddity formula by ∏_v s_v = 1
origin: native
compute: Check congruences.
engines: Hecke: integer_genera (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/Zgenera.md); Sage: genera (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html); Magma: Genera (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (quadratic-spaces.from-invariants and local lattices)
needs: lattice-genera.symbols quadratic-spaces.from-invariants
test: 1^{+8}_{II}, (8,0) exists. not: 1^{+4}_{II}, (4,0) exists.
from:  ; spec 003 FR-021, Conway–Sloane chapter 15

### lattice-genera.nikulin-exists
kind: theorem
statement: An even ℤ-lattice with signature (s,t) and discriminant form q on A exists iff (1) s−t ≡ sign q mod 8; (2) s,t ≥ 0, s+t ≥ ℓ(A); (3) for odd p with s+t = ℓ(A_p): (−1)^t|A| ≡ discr K(q_p) mod ℤ_p^{×2}; (4) if s+t = ℓ(A_2) and q_2 has no summand q_θ(2): |A| ≡ ±discr K(q_2) mod ℤ_2^{×2}. K(q_p): the lattice of rank ℓ(A_p) with form q_p.
as-functor: Image of (signature, disc_q) on π_0(EvenLattice(ℤ)).
why: even: truth, for odd lattices only b and a parity refinement are defined
origin: native
compute: Compare determinants of p-adic lattices.
engines: Hecke: genus (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Sage: TorsionQuadraticModule.is_genus (https://doc.sagemath.org/html/en/reference/modules/sage/modules/torsion_quadratic_module.html)
formal: new (Nikulin, Theorem 1.10.1)
needs: lattice-genera.exists finite-quadratic-modules.normal-form finite-quadratic-modules.length finite-quadratic-modules.milgram
test: Sufficient (Corollary 1.10.2): (1) and s+t > ℓ(A). not: condition (1) alone suffices: q = disc(A1^{⊥9}) has sign 9 ≡ 1, but (s,t) = (1,0) has rank 1 < ℓ = 9.
from:  ; spec 003 FR-033 Nikulin 1.10.1, 1.10.2

### lattice-genera.nikulin-genus
kind: theorem
statement: Two even ℤ-lattices are in one genus iff they have the same signature and isometric discriminant quadratic forms (Nikulin 1.9.4). Hence genera of even lattices ↔ triples (s,t,q) of lattice-genera.nikulin-exists.
as-functor: lattice-genera.discriminant-form together with the signature is injective on genera of even lattices.
why: even: truth, ⟨1⟩^{⊥8} and E8 have equal signature and trivial discriminant bilinear form
origin: native
compute: Normal forms of q.
engines: Hecke: genus (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: lean-categories LeanCategories.Lattices.Valued.SameGenus, LeanCategories.Lattices.Valued.discriminantQuadraticMap (the two sides) ; new for Nikulin's theorem
needs: lattice-genera.same-genus 034.discriminant-quadratic-form finite-quadratic-modules.isometric
test: E8⊥E8 and D16⁺ have signature (16,0) and q = 0. not: equal signature and isomorphic groups A_L suffice: x²+xy+4y² and 2x²+xy+2y² have A_L ≅ ℤ/15 and lie in different genera.
from:  ; spec 003 FR-033 Nikulin 1.9.4

### lattice-genera.discriminant-form
kind: functor
statement: gen(L) ↦ class of (A_L,b_L), and q_L for even genera; well defined because A_L = ⊕A_{L_p}.
as-functor: Monoid homomorphism from genera under ⊥ to isometry classes of finite quadratic modules.
why: none
origin: native
compute: From the local symbols.
engines: Sage: GenusSymbol_global_ring.discriminant_form (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html)
formal: lean-categories LeanCategories.Lattices.Valued.discriminantGroup (of a lattice) ; new for invariance within a genus
needs: lattice-genera.symbols 034.discriminant-bilinear-form
test: gen(E7) ↦ q = 3/2 on ℤ/2. not: it is injective.
from:  ; spec 003 FR-005

### lattice-genera.discriminant-comparison
kind: cell
statement: For a lattice L the class of disc(L) equals the discriminant class of gen(L); on objects any isometry L_p ≅ M_p induces the comparison, which depends on that isometry.
as-functor: Equality of functions π_0(IntegralLattice(ℤ)) → π_0(finite quadratic modules).
why: none
origin: native
compute: Identity on classes.
engines: none
formal: new, for lean-categories LeanCategories.Lattices.Valued.discriminantGroup
needs: lattice-genera.discriminant-form
test: For A2 both give 2/3 on ℤ/3. not: the comparison of groups is canonical for two lattices of the genus.
from:  ; category structure

### lattice-genera.nikulin-unique
kind: theorem
statement: An even indefinite ℤ-lattice T with n = rk T ≥ 3 is unique in its genus if for each odd p: n ≥ 2+ℓ(A_p) or q_p has a summand q_θ(p^k)⊥q_θ'(p^k); and for p = 2: n ≥ 2+ℓ(A_2) or q_2 has a summand u(2^k), v(2^k) or q_θ(2^k)⊥q_θ'(2^{k+1}) (1.13.2). In particular if s,t ≥ 1 and n ≥ 2+ℓ(A) (1.13.3). U⊥T is unique for every even T (1.13.4).
as-functor: Statement that π_0 of the genus groupoid is a point.
why: indefinite: truth, E8² and D16⁺; n ≥ 3: truth, the binary forms of discriminant 229 are one genus with 3 proper classes, 2 up to isometry
origin: native
compute: Check ranks and scales.
engines: Hecke: spinor_genera_in_genus (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Herm/GenusRep.jl)
formal: new (Nikulin, Theorem 1.13.2 and corollaries)
needs: lattice-genera.nikulin-genus lattice-genera.spinor-genus lattice-genera.strong-approximation
test: U⊥E8(−2) is unique in its genus. not: every even lattice of rank ≥ 2+ℓ(A) is unique in its genus.
from:  ; spec 003 FR-033 Nikulin 1.13.2, 1.13.3, 1.13.4

### lattice-genera.split-hyperbolic
kind: theorem
statement: An even ℤ-lattice with s,t ≥ 1 and n ≥ 3+ℓ(A) is ≅ U⊥T for some even T, of signature (s−1,t−1) and q_T ≅ q_L.
as-functor: Existence statement in Core(EvenLattice(ℤ)).
why: n ≥ 3+ℓ(A): truth, ⟨2⟩⊥⟨−2⟩ has n = 2, ℓ = 2 and no summand U
origin: derived lattice-genera.nikulin-exists lattice-genera.nikulin-unique
compute: Construct T from (s−1,t−1,q) and compare.
engines: Hecke: is_isometric_with_isometry (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: new (Nikulin, Corollary 1.13.5)
needs: lattice-genera.nikulin-exists lattice-genera.nikulin-unique
test: Every even lattice of signature (1,t), t ≥ 2+ℓ(A), contains U as an orthogonal summand. not: every even indefinite lattice does.
from:  ; spec 003 FR-033

### lattice-genera.adelic-description
kind: comparison
statement: For L ⊂ V: M ↦ g with M̂ = gL̂ identifies isometry classes in gen(L) with O(V)(K)\O(V)(𝔸_{K,f})/K_L, K_L = O(L̂) = ∏_v O(L_v). Proper classes use SO.
as-functor: Equivalence of groupoids between the genus groupoid (lattices in V) and the double coset groupoid.
why: archimedean places enter through V only: truth, V is fixed by quadratic-spaces.hasse-minkowski
origin: native
compute: By neighbour enumeration of the double cosets, lattice-genera.neighbour-graph.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.SameAdeleGenus (the relation) ; new for the double coset description
needs: lattice-genera.same-genus local-lattices.finite-adeles
test: For E8 the double coset space is a point. not: for ⟨1⟩^{⊥9} it is a point (E8⊥⟨1⟩ is a second class).
from:  ; spec 003 FR-021 double coset O(V)(K)\O(V)(𝔸_{K,f})/K_L

### lattice-genera.finite-classes
kind: theorem
statement: Each genus contains finitely many isometry classes; for given n and d ≠ 0 there are finitely many classes of ℤ-lattices. The class number is h(gen L) = |π_0|.
as-functor: π_0 of the genus groupoid is a finite set, a function on genera.
why: d ≠ 0: truth, degenerate forms cx² in two variables; integers of a global field: truth, over k[t] with k infinite class sets can be infinite
origin: native
compute: lattice-genera.representatives.
engines: Hecke: genus_representatives (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories.Lattices.Valued.genus_finite (positive definite over ℤ), LeanCategories.Lattices.Valued.classNumber (its number of classes) ; new for indefinite lattices and for finiteness at given n and d
needs: lattice-genera.adelic-description based-lattices.minkowski
test: h = 2 for even unimodular rank 16, 24 for rank 24. not: h(gen(L⊥M)) = h(gen L)h(gen M).
from:  ; spec 003 FR-022 finite class set, class number

### lattice-genera.representatives
kind: method
statement: A list of pairwise non-isometric lattices representing all classes of a genus, and one representative; definite case with |O(M_i)| and the check Σ1/|O(M_i)| = mass.
as-functor: Multivalued section of lattice-genera.symbols; the output set is canonical up to isometry.
why: definite for the neighbour method with mass check; indefinite: one per spinor genus for n ≥ 3
origin: native
compute: Kneser neighbours at a prime p with isotropic L_p of rank ≥ 3, connected per spinor genus.
engines: Hecke: genus_representatives (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Magma: GenusRepresentatives (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Sage: GenusSymbol_global_ring.representatives, GenusSymbol_global_ring.representative (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html)
formal: lean-categories LeanCategories.Lattices.Valued.classNumber
needs: lattice-genera.finite-classes lattice-genera.mass rational-lattices.neighbours definite-lattices.isometry
test: The genus of ⟨1⟩^{⊥9} gives ⟨1⟩^{⊥9}, E8⊥⟨1⟩. not: neighbours of ⟨1⟩^{⊥5} yield a second class.
from:  ; spec 003 FR-022

### lattice-genera.neighbour-graph
kind: constructor
statement: For a prime p with L_p unimodular, L_2 even if p = 2, and n ≥ 3 the finite graph with vertices the classes of the genus and edges weighted by the number of p-neighbours: N_{ij} = |{p-neighbours of L_i isometric to L_j}|, with |O(L_i)|^{−1}N_{ij} = |O(L_j)|^{−1}N_{ji}. The operators for different p commute.
as-functor: Hecke operator on functions on π_0 of the genus.
why: L_p isotropic: truth, otherwise there are no neighbours
origin: native
compute: Orbits of isotropic lines.
engines: Magma: AdjacencyMatrix (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (counting on the double coset groupoid)
needs: lattice-genera.representatives rational-lattices.neighbours
test: For E8, p = 2, the single entry is 135. not: N is a symmetric matrix always.
from:  ; Kneser neighbours, spec 003 FR-022

### lattice-genera.mass
kind: method
statement: For definite L: mass(gen L) = Σ_{[M]} 1/|O(M)|, a positive rational; Smith–Minkowski–Siegel: mass = 2π^{−n(n+1)/4}∏_{j=1}^nΓ(j/2)∏_p 2m_p(L) for n ≥ 2 over ℤ, with m_p of local-lattices.mass-factor; in density form with ∏α_p(L,L)^{−1}.
as-functor: Groupoid cardinality of the genus groupoid.
why: definite: truth, O(M) is infinite otherwise and the sum is replaced by covolumes; n ≥ 2: Tamagawa number 2 of SO_n for n ≥ 3 and a separate statement for n = 2
origin: native
compute: Standard mass with ζ-values, corrected at p | 2d.
engines: Hecke: mass (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md); Sage: QuadraticForm.conway_mass, QuadraticForm.conway_standard_mass, QuadraticForm.GHY_mass__maximal, QuadraticForm.shimura_mass__maximal, QuadraticForm.mass__by_Siegel_densities, QuadraticForm.siegel_product (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: lean-categories LeanCategories.Lattices.Valued.genusMass, LeanCategories.Lattices.Valued.genusMass_pos (positive definite over ℤ) ; new for the Smith–Minkowski–Siegel formula
needs: local-lattices.mass-factor local-lattices.density lattice-genera.adelic-description
test: mass(II_{8,0}) = 1/696729600. not: mass(II_{16,0}) = 1/|O(E8²)|.
from: m:forms:conway_mass m:forms:conway_standard_mass m:forms:GHY_mass__maximal m:forms:shimura_mass__maximal m:forms:mass__by_Siegel_densities m:forms:siegel_product ; spec 003 FR-022, FR-036 Smith–Minkowski–Siegel

### lattice-genera.siegel-weil
kind: theorem
statement: For definite L with n ≥ 5 (n ≥ 3 with care of convergence) the average r̄(c) = mass^{−1}Σ_M r_M(c)/|O(M)| equals α_∞(c)∏_pα_p(c,L), an Eisenstein coefficient of weight n/2.
as-functor: Equality of two functions on genera.
why: n ≥ 5: absolute convergence of the Eisenstein series; n = 3,4 by Hecke's limit: truth, no modification of the product is needed for c ≠ 0 but convergence is conditional
origin: native
compute: Product of densities; finitely many nonstandard primes.
engines: Sage: QuadraticForm.siegel_product (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/quadratic_form.html)
formal: new (statement on finite sums)
needs: lattice-genera.mass local-lattices.density definite-lattices.theta-series
test: For E8: r(2) = 240. not: for a genus with h > 1 each class has r_M = r̄.
from: m:forms:siegel_product ; spec 003 FR-036

### lattice-genera.spinor-genus
kind: decision
statement: spn(L): lattices M ∈ gen(L) with M = σ u L-locally, σ ∈ O(V), u_v ∈ O'(V_v)O(L_v) (proper version with SO). For n ≥ 3 the number of proper spinor genera in gen(L) is the index [𝔸_K^× : θ(SO(V))·∏_vθ(SO(L_v))], a power of 2 (θ-groups taken as full preimages containing squares; L_v = V_v at archimedean v).
as-functor: Relation between isometry and genus; quotient of the double coset space by the normal subgroup O'(𝔸).
why: none
origin: native
compute: Idele class computation from local spinor norm groups.
engines: Hecke: spinor_genera_in_genus (https://github.com/thofma/Hecke.jl/blob/master/src/QuadForm/Herm/GenusRep.jl); Magma: SpinorGenus, SpinorGenera, IsSpinorGenus (https://magma.maths.usyd.edu.au/magma/handbook/lattices); Sage: GenusSymbol_global_ring.spinor_generators (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html)
formal: lean-categories LeanCategories.Lattices.Valued.spinorNormOfNondegenerate ; new for the spinor genus and the index formula
needs: lattice-genera.adelic-description local-lattices.spinor-norm-group
test: A genus with L_p having a modular component of rank ≥ 2 (≥ 3 at p = 2) for all p has one spinor genus. not: every genus of rank 3 has one.
from:  ; spec 003 FR-025 spinor genus

### lattice-genera.strong-approximation
kind: theorem
statement: If n ≥ 3 and V_v is isotropic for some archimedean v (V indefinite over ℤ), every spinor genus is one isometry class: h = number of spinor genera; Spin(V)(K) is dense in Spin(V)(𝔸_{K,f}).
as-functor: The map π_0(genus) → set of spinor genera is a bijection.
why: n ≥ 3: truth, Spin_2 is a torus and binary genera split into cosets of squares in class groups; isotropic archimedean place: truth, definite counterexamples E8², D16⁺
origin: native
compute: Reduces lattice-genera.representatives to lattice-genera.spinor-genus.
engines: Hecke: genus_representatives (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: new (Eichler, Kneser strong approximation)
needs: lattice-genera.spinor-genus
test: The genus of an even indefinite lattice of rank ≥ 3 with squarefree determinant has one class. not: it holds for n = 2: discriminant 229 has one genus with 3 proper classes, 2 up to isometry.
from:  ; spec 003 FR-030 strong approximation

### lattice-genera.infinite-orthogonal
kind: theorem
statement: For a ℤ-lattice of indefinite signature, O(L) is infinite except for n = 2 with V isotropic (disc a square), where it is finite; it is an arithmetic lattice in O(s,t), of finite covolume for n ≥ 3 and for n = 2 with V anisotropic.
as-functor: Statement about 034.orthogonal-group on indefinite objects.
why: V anisotropic or n ≥ 3: truth, O(U) has order 4
origin: native
compute: Pell units for n = 2; Eichler transvections for isotropic V, n ≥ 3.
engines: none
formal: new (Dirichlet units; Borel–Harish-Chandra)
needs: 034.orthogonal-group 034.eichler-transvection
test: O(⟨1⟩⊥⟨−2⟩) is infinite. not: O(U) is.
from:  ; spec 003 FR-030 infinitude of O(L)

### lattice-genera.sum-of-genera
kind: functor
statement: gen(L)+gen(M) = gen(L⊥M), with unit gen(0); symbols concatenate and are normalized. gen(L⊗M) and gen(L(r)) are also determined.
as-functor: Commutative monoid structure; π_0(lattices,⊥) → genera is a monoid homomorphism.
why: none
origin: native
compute: Jordan constituents merge per scale.
engines: Sage: GenusSymbol_global_ring.direct_sum (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html); Hecke: direct_sum (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md)
formal: new (local sums)
needs: lattice-genera.symbols 034.orthogonal-sum
test: gen(E8)+gen(E8) = gen(D16⁺). not: the monoid of genera is cancellative: U⊥⟨1⟩ and ⟨1,−1⟩⊥⟨1⟩ have one genus, U and ⟨1,−1⟩ do not.
from: m:forms:direct_sum

### lattice-genera.representative
kind: constructor
statement: From a genus over ℤ a lattice in it: rational form with the local invariants, a maximal lattice, then local modification at each p | 2d.
as-functor: Multivalued section of L ↦ gen(L).
why: none
origin: native
compute: As stated; ends after finitely many primes.
engines: Hecke: representative (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/discriminant_group.md); Sage: GenusSymbol_global_ring.representative (https://doc.sagemath.org/html/en/reference/quadratic_forms/sage/quadratic_forms/genera/genus.html); Magma: Representative (https://magma.maths.usyd.edu.au/magma/handbook/lattices)
formal: new (quadratic-spaces.from-invariants, rational-lattices.local-modification)
needs: lattice-genera.exists quadratic-spaces.from-invariants rational-lattices.local-modification rational-lattices.maximal
test: For II_{8,0} the output is ≅ E8. not: the output is canonical for II_{16,0}.
from:  ; Conway–Sloane chapter 15

### lattice-genera.embeds-in-genus
kind: decision
statement: Does a lattice N embed (primitively) in some lattice of gen(L)? iff N_v embeds (primitively) in L_v for all v and N_∞ in V_∞. For primitive N the complements fall into finitely many genera.
as-functor: Relation between isometry classes and genera.
why: none
origin: native
compute: Local representation at finitely many primes.
engines: Hecke: is_locally_represented_by (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/basics.md)
formal: new (local-global gluing of sublattices)
needs: lattice-genera.same-genus local-lattices.represents rational-lattices.local-modification
test: ⟨7⟩ embeds in gen(⟨1⟩^{⊥4}). not: ⟨7⟩ embeds in gen(⟨1⟩^{⊥3}).
from:  ; spec 003 FR-033
