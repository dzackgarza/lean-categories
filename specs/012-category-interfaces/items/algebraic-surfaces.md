# algebraic-surfaces: Smooth projective surfaces, K3 surfaces and Looijenga pairs
objects: smooth projective geometrically integral surfaces X over a field k (over ℂ where topology is used); pairs (Y,D)
morphisms: k-morphisms; isomorphisms and birational morphisms as subcategories
kind: existence
paired-with: embedded-projective-schemes (equations), 034-integral-lattice through algebraic-surfaces.h2-lattice
equality: as for varieties; isomorphism of lattice polarized K3 surfaces by Torelli
forgets-to: algebraic-surfaces.to-varieties
parallel-routes: intersection form through algebraic-surfaces.neron-severi against cup product through algebraic-surfaces.h2-lattice: cell algebraic-surfaces.cycle-class-comparison


### algebraic-surfaces.surface
kind: constructor
statement: Smooth projective geometrically integral k-schemes of dimension 2; invariants q = h¹(O), p_g = h²(O), K², e, b_2; Noether 12χ(O) = K²+e; over ℂ signature τ = (K²−2e)/3.
as-functor: Full subcategory of varieties; invariants are functions on Core.
why: none
origin: native
compute: Cohomology of Koszul or free resolutions.
engines: Oscar: geometric_genus (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Curves/ProjectiveCurves.md); Macaulay2: HH (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: lean-categories LeanCategories/Schemes/BirationalSurfaceModels.lean:46 (SmoothProjectiveComplexSurface: integral, smooth of relative dimension 2, projective over ℂ) ; new over other fields and for the invariants
needs: algebraic-varieties.variety divisors-line-bundles.riemann-roch
test: K3: K² = 0, e = 24, τ = −16. not: e is a birational invariant.
from:  ; spec 007 FR-002 surfaces

### algebraic-surfaces.to-varieties
kind: functor
statement: Inclusion into varieties.
as-functor: Fully faithful.
why: none
origin: native
compute: Identity.
engines: none
formal: mathlib CategoryTheory.ObjectProperty.ι
needs: algebraic-surfaces.surface
test: ℙ² ↦ ℙ². not: products of curves exhaust the image.
from:  ; category structure

### algebraic-surfaces.h2-lattice
kind: functor
statement: Over ℂ: H²(X,ℤ)/torsion with cup product, unimodular of signature (2p_g+1,h^{1,1}−1); w_2 = K mod 2 characteristic: even iff K_X ∈ 2H²/torsion. K3: U^{⊥3}⊥E_8^{⊥2} (E_8 negative definite); Enriques: U⊥E_8; Bl_kℙ²: I_{1,k}; ℙ¹×ℙ¹: U.
as-functor: Contravariant functor from surfaces with isomorphisms to unimodular lattices; f^* multiplies the form by deg f for finite f.
why: none
origin: native
compute: Topological: triangulation or handle data; algebraic: generators for rational surfaces.
engines: Hecke: k3_lattice (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/quad_forms/integer_lattices.md)
formal: lean-categories LeanCategories/Topology/FourManifoldIntersectionData.lean:135 (the cup product form on H²/torsion, as a predicate on a supplied form and fundamental class; the file does not compile with the pinned Mathlib), LeanCategories.Lattices.Valued.k3Lattice, LeanCategories.Lattices.Valued.k3Lattice_isUnimodular, LeanCategories.Lattices.Valued.k3Lattice_integralSignature, LeanCategories/Lattices/Valued/CobleLattice.lean:111 (cobleEnriquesLattice, E_8⊥U) ; new for the existence of the form, for its signature and for the identification with the lattices
needs: algebraic-surfaces.surface 034.lattice 034.even-unimodular
test: ℙ²: ⟨1⟩. not: H² of Enriques surfaces is torsion-free.
from:  ; spec 008 FR-013 H²(X,ℤ)/torsion with cup form, U and I_{1,k}

### algebraic-surfaces.neron-severi
kind: functor
statement: X/ℂ: NS(X) = image of Pic X → H²(X,ℤ) (c_1), with intersection form C·D; NS/torsion of signature (1,ρ−1), ρ ≤ h^{1,1}; Pic → NS surjective with kernel Pic⁰(X); Pic X = NS X iff q = 0 (over ℂ).
as-functor: Contravariant to hyperbolic lattices; subfunctor of algebraic-surfaces.h2-lattice.
why: projective: truth, a nonprojective K3 may have NS negative definite or 0
origin: native
compute: Lower bounds by curves, upper bounds by two reductions mod p.
engines: Oscar: abstract_K3_surface, elliptic_surface (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/IntersectionTheory/docs/src/AbstractVarieties.md)
formal: lean-categories LeanCategories/Topology/NeronSeveriCohomologyData.lean:90 (NeronSeveriCohomologyData, the image of a supplied divisor class map, and picardNumberData; the file does not compile with the pinned Mathlib) ; new for the class map c_1, for the intersection form and for the signature
needs: algebraic-surfaces.h2-lattice divisors-line-bundles.numerical-group
test: Fermat quartic: ρ = 20, disc −64. not: NS X = Pic X for abelian surfaces.
from:  ; spec 008 FR-013 NS, Pic, intersection form

### algebraic-surfaces.cycle-class-comparison
kind: cell
statement: For X/ℂ: (c_1(L)∪c_1(M))[X] = L·M; c_1: Pic X → H²(X,ℤ) has image H²∩H^{1,1} (Lefschetz (1,1)); O_X(C) ↦ Poincaré dual of [C].
as-functor: Natural transformation Pic → H², isometric on numerical classes.
why: none
origin: native
compute: Compare on generators.
engines: none
formal: new (exponential sequence)
needs: algebraic-surfaces.neron-severi divisors-line-bundles.cartier-to-line-bundle
test: Exceptional curve: −1. not: c_1 is injective for q > 0.
from:  ; spec 008 FR-013 cycle class map

### algebraic-surfaces.hodge-decomposition
kind: functor
statement: H²(X,ℂ) = H^{2,0}⊕H^{1,1}⊕H^{0,2}, weight 2 ℤ-Hodge structure, polarized on the primitive part h^⊥, h ample; T(X) = NS(X)^⊥ transcendental lattice, sign (2p_g,h^{1,1}−ρ); K3: line H^{2,0} = ℂω, (ω,ω) = 0, (ω,ω̄) > 0.
as-functor: Contravariant functor to Hodge structures.
why: projective: polarization by h
origin: native
compute: Periods of 2-forms.
engines: none
formal: lean-categories LeanCategories.Lattices.Valued.WeightTwoHodgeStructureData, LeanCategories.Lattices.Valued.IsWeightTwoPolarizationData, LeanCategories.Lattices.Valued.IsK3TypeWeightTwoHodgeData (decompositions and predicates on a finite free ℤ-module) ; new for the decomposition of H²(X,ℂ) and for T(X)
needs: algebraic-surfaces.h2-lattice hodge-structures.pure hodge-structures.polarization 034.orthogonal-complement
test: ρ = 20 K3: T(X) positive definite of rank 2. not: NS⊕T = H² (index |disc NS| for unimodular H²).
from:  ; spec 008 FR-013 Hodge decomposition, transcendental lattice NS^⊥

### algebraic-surfaces.automorphism-isometry
kind: map
statement: g ∈ Aut(X) ↦ (g⁻¹)^* ∈ O(H²(X,ℤ)), a Hodge isometry preserving NS, T(X), the ample cone. ℙ¹×ℙ¹: the swap exchanges the two isotropic generators of U.
as-functor: Homomorphism Aut(X) → O_Hdg(H²).
why: none
origin: native
compute: Pullback of divisor classes.
engines: Oscar: K3_surface_automorphism_group (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Surfaces/K3Surfaces.md)
formal: new (functoriality of .hodge-decomposition)
needs: algebraic-surfaces.hodge-decomposition hodge-structures.hodge-isometry
test: K3: injective. not: injective for ℙ² (PGL_3 acts trivially).
from:  ; spec 008 FR-013 Hodge isometry of an automorphism, swap on U

### algebraic-surfaces.blow-up
kind: method
statement: π: Bl_pX → X: NS(Bl_p) = NS(X)⊥⟨−1⟩E, K = π^*K+E, K² drops by 1, e rises by 1; Castelnuovo: smooth rational C with C² = −1 (over k̄) contracts to a smooth point; minimal model; strict transform C̃ = π^*C−m_pC·E.
as-functor: Orthogonal sum with ⟨−1⟩ on lattices.
why: none
origin: native
compute: Divisor class arithmetic.
engines: Oscar: blow_up (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/BlowupMorphisms.md); Macaulay2: adjunctionProcess (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/AdjunctionForSurfaces/html/index.html)
formal: lean-categories LeanCategories/Topology/PointBlowupData.lean:46 (affineOrigin, the blow-up of affine space at the origin as an incidence set; IsMinusOneCurveData), LeanCategories/Schemes/BirationalSurfaceModels.lean:78 (IsMinimal) ; new for the blow-up of a surface, for NS and for Castelnuovo's theorem (036.blow-up in dimension 2)
needs: algebraic-surfaces.neron-severi 036.blow-up
test: Bl_9ℙ²: K² = 0. not: minimal models are unique for rational surfaces.
from:  ; spec 007 FR-004 blowups

### algebraic-surfaces.enriques-kodaira
kind: theorem
statement: Minimal surfaces by κ: κ = −∞: rational or ruled; κ = 0: K3 (q = 0, K = 0), Enriques, abelian, bielliptic; κ = 1: properly elliptic; κ = 2: K² > 0, K²≤ 9χ(O) over ℂ; Castelnuovo: rational iff q = P_2 = 0 (k algebraically closed).
as-functor: Partition of birational classes.
why: algebraically closed: truth, a surface with q = P_2 = 0 over k may be a nonrational form; ℂ for K² ≤ 9χ(O): the inequality fails in positive characteristic
origin: native
compute: Plurigenera and nef tests.
engines: Macaulay2: adjunctionProcess (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/AdjunctionForSurfaces/html/index.html)
formal: lean-categories LeanCategories/Schemes/KodairaDimensionData.lean:96 (IsKodairaDimensionData, from a supplied section ring), LeanCategories/Schemes/BiellipticSurfaceData.lean:109 (IsBiellipticSurfaceData), LeanCategories/Topology/K3SurfaceData.lean:43 (IsK3SurfaceData, relative to a supplied notion of trivial canonical bundle) ; new for the other classes and for the classification (theorem input)
needs: algebraic-surfaces.blow-up algebraic-varieties.plurigenera
test: Quartic surface: K3. not: p_g = q = 0 implies rational (Enriques).
from:  ; surface classification

### algebraic-surfaces.k3
kind: constructor
statement: K3: ω_X ≅ O_X, h¹(O) = 0; H² = II_{3,19}; quasi-polarized (X,h), h² = 2d primitive nef and big; M-polarized: primitive embedding M ⊂ Pic X with ample class condition; period in Ω of h^⊥ = U^{⊥2}⊥E_8^{⊥2}⊥⟨−2d⟩.
as-functor: Groupoid of polarized K3 surfaces with isomorphisms → period-domains.
why: none
origin: native
compute: Quartics, double sextics, complete intersections (2,3), (2,2,2).
engines: Macaulay2: K3 (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/K3Surfaces/html/index.html); Oscar: abstract_K3_surface (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/IntersectionTheory/docs/src/AbstractVarieties.md)
formal: lean-categories LeanCategories.Lattices.Valued.k3PolarizedPeriodDomainData
needs: algebraic-surfaces.hodge-decomposition period-domains.period-map
test: Double plane branched on a smooth sextic: d = 1. not: every even lattice of signature (1,18) is the Picard lattice of a K3 (length of A_M is at most 3).
from:  ; spec 008 K3 surfaces

### algebraic-surfaces.torelli
kind: theorem
statement: K3 over ℂ: a Hodge isometry φ: H²(X') → H²(X) mapping an ample class to an ample class is f^* for a unique isomorphism f: X → X'. Any Hodge isometry becomes such after ±1 and reflections in (−2)-classes. Surjectivity: every point of the period domain of signature (3,19) occurs. Moduli F_{2d} ≅ Õ⁺(h^⊥)\Ω⁺, ADE K3 surfaces with ample h.
as-functor: Isomorphism classes of polarized ADE K3 surfaces (X̄,h) = Õ⁺\Ω⁺; Aut(X̄,h) = Stab_{Õ⁺}(period)/W with W the finite group generated by reflections in the (−2)-vectors of NS∩h^⊥. So the moduli groupoid is equivalent to [Ω⁺/Õ⁺] only off the (−2)-Heegner divisors.
why: ample to ample: truth, s_δ is a Hodge isometry not induced by an automorphism
origin: native
compute: Chamber computations.
engines: none
formal: new (Torelli theorem as input)
needs: algebraic-surfaces.k3 period-domains.quotient-stack period-domains.heegner-divisor
test: dim F_{2d} = 19. not: X ≅ X' iff T(X) ≅ T(X') Hodge isometric (Fourier–Mukai partners).
from:  ; spec 008 FR-006 period map

### algebraic-surfaces.k3-automorphisms
kind: method
statement: Aut(X) for K3 X = {(φ,ψ) ∈ O(NS)×O_Hdg(T(X)) : φ(Amp) = Amp, φ and ψ agree on A_NS ≅ A_T}, O_Hdg(T(X)) finite cyclic; the image in O⁺(NS)/W^{(2)} has finite index and the kernel is finite; finitely many orbits of smooth rational curves and elliptic fibrations; finite iff W^{(2)} has finite index.
as-functor: Group functor on Core.
why: projective: truth, for nonprojective K3 NS can be degenerate or negative definite and T(X) is defined differently; field ℂ: Torelli theorem
origin: native
compute: Borcherds–Shimada method.
engines: Oscar: K3_surface_automorphism_group, borcherds_method, isomorphism_classes_elliptic_fibrations (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Surfaces/K3Surfaces.md)
formal: new (from .torelli)
needs: algebraic-surfaces.torelli lorentzian-lattices.chamber 034.discriminant-quadratic-form
test: ρ = 20: Aut(X) infinite. not: Aut is always finite for ρ = 2.
from:  ; K3 automorphisms

### algebraic-surfaces.enriques
kind: method
statement: Enriques Y: K_Y ≁ 0, 2K_Y = 0 (char ≠ 2), universal double cover K3 X → Y, NS(Y)/tors = U⊥E_8, π^*NS = U(2)⊥E_8(2), anti-invariant lattice U⊥U(2)⊥E_8(2); moduli O(T)\(Ω∖⋃H_{−2}), one −2 orbit; nodal divisor from −4 vectors; Aut and nodal chambers.
as-functor: Y ↦ (X,σ) is a bijection on isomorphism classes with K3 surfaces with free involution; each isomorphism of Y has exactly two lifts to X, Aut(Y) = Aut(X,σ)/⟨σ⟩.
why: char ≠ 2: truth, the cover may be inseparable or α_2 in char 2
origin: native
compute: Vinberg and Borcherds methods.
engines: Oscar: enriques_surface_automorphism_group, generic_enriques_surface, invariant_lattice_of_K3_cover (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Surfaces/EnriquesSurfaces.md)
formal: lean-categories LeanCategories.Lattices.Valued.k3EnriquesPeriodDomainData, LeanCategories.Lattices.Valued.k3EnriquesAntiInvariantRootSetData (the period domain without the (−2)-hyperplanes, in coordinates of the K3 lattice) ; new for the surfaces, the double cover, the arithmetic quotient and the nodal chambers
needs: algebraic-surfaces.k3 equivariant-lattices.invariant period-domains.heegner-divisor
test: dim moduli = 10. not: Aut(Y) finite for generic Y.
from:  ; spec 006 folding, spec 008

### algebraic-surfaces.coble-surface
kind: method
statement: Coble surface S: smooth rational projective, |−K_S| = ∅, |−2K_S| ≠ ∅; one boundary component: −2K_S = [C], C smooth rational, C² = −4, K_S² = −1, ρ = 11; general one is the blow-up of ℙ² at the 10 nodes of a rational sextic; double cover branched on C is K3 with invariant lattice I_{1,10}(2); contracting C gives S̄ with a ¼(1,1) point, 2K_{S̄} ~ 0.
as-functor: Groupoid; period map to period-domains.coble-period-target.
why: char ≠ 2: double cover
origin: native
compute: Blow-up lattice arithmetic.
engines: none
formal: lean-categories LeanCategories/AlgebraicGeometry/TenNodalStratumClosure.lean:1067 (IsTenNodalSextic), LeanCategories/Lattices/Valued/CobleLattice.lean:122 (cobleLattice, ⟨2⟩⊥E(2)) ; new for the surface (.blow-up and double covers)
needs: algebraic-surfaces.blow-up algebraic-surfaces.k3 divisors-line-bundles.cyclic-cover period-domains.coble-period-target
test: K_S² = 9−10 = −1. not: C survives on S̄.
from:  ; spec 007 FR-013 Coble instance, 2K_S+C ~ 0, C² = −4; spec 008 FR-007 Coble family

### algebraic-surfaces.elliptic-surface
kind: constructor
statement: k algebraically closed, f: X → C with section O, relatively minimal, generic fibre E/K, K = k(C); singular fibres by Kodaira type; e(X) = 12χ(O) = Σe(X_v) for char k ≠ 2,3 (in general plus the wild conductor terms); trivial lattice Triv = ⟨O,F⟩⊥⊕_vR_v (R_v negative definite ADE); NS/Triv ≅ E(K) if f has a singular fibre; ρ = 2+Σ(m_v−1)+rk E(K).
as-functor: Equivalence, on isomorphisms, with elliptic curves over K (minimal model).
why: char ≠ 2,3 for Σe(X_v): wild ramification adds Swan conductors; a singular fibre: truth, for E×C the group E(K) is not finitely generated
origin: native
compute: Tate's algorithm over k(C).
engines: Oscar: elliptic_surface, trivial_lattice, weierstrass_model (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Surfaces/EllipticSurface.md)
formal: new (relative minimal model)
needs: algebraic-surfaces.neron-severi weierstrass-curves.reduction 034.root-lattice
test: Rational: χ = 1, e = 12. not: X is a minimal surface whenever f is relatively minimal (rational case).
from:  ; spec 008 FR-014 elliptic surfaces

### algebraic-surfaces.mordell-weil-lattice
kind: functor
statement: Height ⟨P,Q⟩ = χ+P·O+Q·O−P·Q−Σ_vcontr_v(P,Q) on E(K)/tors, positive definite; E(K)/tors ≅ image of NS under projection to Triv^⊥⊗ℚ with sign changed; narrow lattice E(K)⁰ = Triv^⊥(−1) even; det formula |det NS| = |det Triv|·det(height)/|tors|².
as-functor: Functor to positive definite ℚ-lattices.
why: none
origin: native
compute: Intersection numbers and fibre components.
engines: Oscar: mordell_weil_lattice, mordell_weil_torsion, mordell_weil_sublattice (https://github.com/oscar-system/Oscar.jl/blob/master/src/deprecations.jl)
formal: new (.elliptic-surface)
needs: algebraic-surfaces.elliptic-surface rational-lattices.lattice 034.orthogonal-complement
test: Rational, all fibres irreducible: NS = I_{1,9}, Triv Gram [[−1,1],[1,0]], Triv^⊥ = E_8 negative definite, E(K) = E_8(−1) positive definite. not: E(K) even integral when fibres are reducible.
from:  ; spec 008 FR-014 Shioda height pairing, E_8 example

### algebraic-surfaces.rational-double-points
kind: method
statement: Du Val singularities A_n, D_n, E_6, E_7, E_8 (k algebraically closed, char 0): ℂ²/G, G ⊂ SL_2 finite; hypersurface equations; minimal resolution with exceptional (−2)-curves of dual graph the ADE diagram, unique smooth surface without (−1)-curves over X, K_{X̃} = π^*K; equivalent: canonical surface singularities.
as-functor: Germs ↔ simply laced Dynkin diagrams.
why: char 0: truth, several analytic types share a graph in char 2,3,5
origin: native
compute: Successive blow-ups.
engines: Oscar: is_du_val_singularity, decide_du_val_singularity, has_du_val_singularities (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/RationalPointsAffine.md)
formal: lean-categories LeanCategories/Topology/HirzebruchJungResolutionData.lean:132 (duValAHypersurface, uv=w^{n+1}, and the quotient by μ_{n+1} with its resolution data) ; new for D_n and E_n, for the resolution and for the equivalences
needs: algebraic-surfaces.blow-up 037.finite-quotient 034.root-lattice
test: xy = z²: A_1. not: ¼(1,1) is Du Val.
from:  ; spec 007 FR-004 minimal resolutions of rational double points with minimality

### algebraic-surfaces.looijenga-pair
kind: constructor
statement: (Y,D): Y smooth projective rational surface, D ∈ |−K_Y| a reduced cycle of n rational curves (n = 1: nodal irreducible curve); toric iff Y∖D torus; charge Q(Y,D) = 12−D²−n = e(Y∖D) ≥ 0, zero iff toric.
as-functor: Groupoid; invariants: cycle of self-intersections (−D_i²), D^⊥ ⊂ Pic Y, period D^⊥ → Pic⁰(D) ≅ k^×.
why: over algebraically closed k: splitting of components
origin: native
compute: Class arithmetic in Pic Y.
engines: none
formal: new (Looijenga pairs)
needs: algebraic-surfaces.blow-up algebraic-surfaces.rational-double-points
test: (ℙ²,triangle): 12−9−3 = 0. not: (ℙ²,smooth cubic) is a Looijenga pair.
from:  ; spec 006 FR-008 Looijenga pair, charge 12−D²−n, FR-009 registry

### algebraic-surfaces.corner-blow-up
kind: method
statement: Blow-up at a node of D, D' = π^*D−E (total reduced transform): D'² = D²−1, n' = n+1, Q preserved. Interior blow-up at a smooth point of D, D' = strict transform: D'² = D²−1, n' = n, Q rises by 1. Every pair is obtained from a toric one by corner blow-ups, interior blow-ups and corner blow-downs.
as-functor: Morphisms of pairs; Q is additive along them.
why: none
origin: native
compute: Integer sequence update.
engines: none
formal: new (theorem from .blow-up)
needs: algebraic-surfaces.looijenga-pair
test: Charge of 12 interior blow-ups of a toric pair: 12. not: an interior blow-up preserves Y∖D.
from:  ; spec 006 FR-008 corner blowup preserves, interior blowup raises the charge

### algebraic-surfaces.kulikov-degeneration
kind: constructor
statement: 𝒳 → Δ proper, 𝒳 smooth, K_𝒳 ~ 0, 𝒳_0 = ∪V_i reduced normal crossings, 𝒳_t K3 for t ≠ 0. Type I: 𝒳_0 smooth; II: chain, elliptic double curves, rational ends, elliptic ruled middle; III: V_i rational with anticanonical cycles D_i, dual complex a triangulated S². Friedman–Miranda conservation Σ_iQ(Ṽ_i,D_i) = 24 in type III.
as-functor: Morphisms over Δ; flops (elementary modifications M0, M1, M2).
why: char 0, after base change: existence (Kulikov, Persson–Pinkham); 𝒳 may be nonprojective
origin: native
compute: Combinatorial data (triangulation, self-intersections).
engines: none
formal: new (degenerations)
needs: algebraic-surfaces.k3 algebraic-surfaces.corner-blow-up 037.flat
test: Degenerate quartic x_0x_1x_2x_3+tf after small resolutions: tetrahedron. not: the dual complex of type II is S².
from:  ; spec 008 FR-011 Kulikov degenerations

### algebraic-surfaces.monodromy
kind: method
statement: Unipotent monodromy T on H²(𝒳_t,ℤ), N = log T: N(x) = (x,λ)e−(x,e)λ with e primitive isotropic, λ ∈ e^⊥, defined modulo ℤe; N³ = 0; type I: N = 0; II: N ≠ 0, N² = 0 (λ² = 0, λ ∉ ℚe); III: N² ≠ 0, N²x = −λ²(x,e)e, λ² = number of triple points = number of triangles.
as-functor: Conjugacy class in Lie algebra so(H_ℚ) ≅ Λ²; limiting mixed Hodge structure with W(N).
why: semistable: unipotence
origin: native
compute: Picard–Lefschetz–Clemens formula.
engines: none
formal: new (nilpotent endomorphisms of lattices)
needs: algebraic-surfaces.kulikov-degeneration 034.isotropic-reduction hodge-structures.mixed
test: Tetrahedron quartic: λ² = 4. not: N determines 𝒳.
from:  ; spec 008 FR-011 monodromy, logarithm, types by nilpotency

### algebraic-surfaces.integral-affine-dual-complex
kind: functor
statement: Γ(𝒳_0) for type III: triangulated S² with integral-affine structure: each triangle a lattice triangle of area ½, charts at v_i from the pair (V_i,D_i) by the relation e_{j−1}+e_{j+1} = d_{ij}e_j, with d_{ij} = −(D_{ij}|_{V_i})²; singular at v_i with charge Q(V_i,D_i), total 24; nonsingular iff the pair is toric; transition maps in GL_2(ℤ)⋉ℤ²; polarization ↦ integral-affine divisor.
as-functor: Functor from type III Kulikov models with isomorphisms to integral-affine spheres with singularities.
why: none
origin: native
compute: Developing map from the integers d_{ij}.
engines: none
formal: new (integral-affine structures)
needs: algebraic-surfaces.kulikov-degeneration algebraic-surfaces.looijenga-pair simplicial-complexes.complex
test: 24 focus-focus points. not: the affine structure is determined by the complex alone.
from:  ; spec 008 FR-012 dual complex with integral-affine structure
