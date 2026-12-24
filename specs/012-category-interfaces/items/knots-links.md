# knots-links: Knots and links in the 3-sphere
objects: (S³,L): S³ oriented, L ⊂ S³ a closed oriented 1-dimensional smooth submanifold (finitely many circles); knot: one circle; variants: ordered components, unoriented, framed
morphisms: orientation preserving diffeomorphisms of S³ carrying L to L' with orientation
kind: existence
paired-with: diagrams link-diagrams, functor link-diagrams.to-links
equality: isomorphism = ambient isotopy, since orientation preserving diffeomorphisms of S³ are isotopic to the identity (Cerf); mirror images are different objects in general
forgets-to: knots-links.complement
parallel-routes: invariants from diagrams, from Seifert surfaces and from the complement: stated in each item


### knots-links.link
kind: constructor
statement: L from: embedding of circles by coordinates; diagram; braid closure; link of a plane curve singularity f = 0 in a small S³; 1-skeleton choices of triangulated S³. PL and smooth theories agree.
as-functor: Objects of a groupoid; adding components gives functors between orders and orientations.
why: tame: definition; wild knots form uncountably many classes
origin: native
compute: Project generically, sort crossings by height.
engines: Sage: Link (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Sage: Knot, Knots (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knot.html); Spherogram: Link (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/links_base.py)
formal: new (submanifold of the 3-sphere)
needs: smooth-manifolds.submanifolds
test: x² = y³ in ℂ²: trefoil. not: every knot is isotopic to its mirror image (trefoil).
from: cap:knots.invariants

### knots-links.complement
kind: functor
statement: X_L = S³ minus open tubular neighbourhood, compact, boundary tori with meridians μ_i and longitudes λ_i (lk(λ_i,L_i) = 0). H_1(X_L) = ℤ^μ. Knots: X_K ≅ X_{K'} orientation preserving ⇒ K ≅ K' up to reversal (Gordon–Luecke).
as-functor: Functor to compact oriented 3-manifolds with boundary.
why: knots: truth, links are not determined by complements
origin: native
compute: Triangulate from a diagram.
engines: SnapPy: Manifold, Triangulation (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/__init__.py); Spherogram: exterior (https://github.com/3-manifolds/Spherogram/blob/master/dev/DTcodes.py)
formal: new (link exterior)
needs: knots-links.link topological-manifolds.with-boundary
test: Unknot: D²×S¹. not: links of two components are determined by their complements.
from: cap:knots.invariants

### knots-links.fundamental-group
kind: method
statement: π_L = π_1(S³∖L): Wirtinger presentation, one generator for each arc of a diagram, relation x_k = x_i^{±1}x_jx_i^{∓1} at each crossing, one relation redundant; π^{ab} = ℤ^μ; knot K trivial iff π_K ≅ ℤ. (π_K,μ,λ) is a complete invariant of oriented knots (Waldhausen).
as-functor: Functor to groups up to inner automorphism.
why: peripheral pair (μ,λ): completeness; square and granny knots have isomorphic groups
origin: derived knots-links.complement topological-manifolds.fundamental-group
compute: Read a diagram.
engines: Sage: Link.fundamental_group (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); SnapPy: fundamental_group (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/orbifold.pyx); GAP HAP: KnotGroup (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib FundamentalGroup (π_1 of any space, so of the complement) ; new for the presentation of Wirtinger, the abelianization and the peripheral invariant
needs: knots-links.complement presented-groups.presentation link-diagrams.pd-code
test: Trefoil: ⟨x,y | xyx = yxy⟩. not: π_K determines K up to isotopy.
from: cap:knots.invariants

### knots-links.linking-matrix
kind: method
statement: lk(L_i,L_j) ∈ ℤ for i ≠ j, symmetric: class of L_i in H_1(S³∖L_j) = ℤ; framed link: diagonal entries = framings. Total linking number. Link homotopy invariants beyond it: Milnor's μ̄.
as-functor: Framed links → symmetric bilinear forms on based lattices ℤ^μ; reversal of L_i changes signs of row and column i.
why: none
origin: native
compute: Signed crossing count.
engines: Spherogram: linking_matrix, linking_number (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/invariants.py)
formal: new (linking number)
needs: knots-links.complement 032.form
test: Hopf link: ±1. not: lk = 0 implies split (Whitehead link).
from: cap:knots.invariants

### knots-links.surgery
kind: functor
statement: Framed L ↦ 4-manifold W_L = D⁴∪2-handles with intersection form the linking matrix A, and ∂W_L = S³_L; H_1(∂W_L) = coker A; if det A ≠ 0 the linking form on coker A is ±A^{−1} mod 1. Every closed connected oriented 3-manifold is some ∂W_L (Lickorish–Wallace); equal boundaries ⟺ Kirby moves.
as-functor: Framed links with handle slides → cobordisms; A changes by congruence and by ⊥⟨±1⟩.
why: det A ≠ 0: linking form on a finite group; oriented: signs
origin: native
compute: Linking matrix, Smith form.
engines: SnapPy: dehn_fill, filled_triangulation (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/manifold.pyx)
formal: new (Kirby calculus)
needs: knots-links.linking-matrix topological-manifolds.intersection-form 034.lattice
test: E_8 plumbing link: Poincaré sphere. not: ∂W_L determines A up to isometry.
from: cap:knots.invariants ; discriminant form of a surgery presentation

### knots-links.alexander-polynomial
kind: method
statement: X̃ → X_L with group ℤ (t = every meridian): A = H_1(X̃;ℤ) over ℤ[t^{±1}]; Δ_L = generator of the first Fitting-type order, Δ = det(V−tV^T) up to ±t^k; Conway form ∇(L_+)−∇(L_−) = z∇(L_0), ∇(unknot) = 1, Δ(t) = ∇(t^{1/2}−t^{−1/2}). Multivariable Δ(t_1,…,t_μ). Knots: Δ(1) = 1, Δ(t^{−1}) = Δ(t).
as-functor: Isotopy invariant, mirror invariant for knots; Δ_{K#K'} = ΔΔ'.
why: knots: Δ(1) = 1 truth, for links of ≥ 2 components Δ(1) = 0
origin: native
compute: Determinant of a Seifert, Fox or grid matrix.
engines: Sage: Link.alexander_polynomial, Link.conway_polynomial (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Spherogram: alexander_polynomial (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/invariants.py); GAP HAP: AlexanderPolynomial (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new (order of the Alexander module)
needs: knots-links.fundamental-group link-diagrams.seifert-matrix pointed-simplicial-sets.twisted-chains presented-groups.alexander-matrix
test: Trefoil t−1+t^{−1}; figure eight −t+3−t^{−1}. not: Δ = 1 implies unknot (Conway knot).
from: cap:knots.invariants

### knots-links.signatures
kind: method
statement: σ_ω(L) = sign((1−ω)V+(1−ω̄)V^T), |ω| = 1, ω ≠ 1; σ = σ_{−1} = sign(V+V^T); convention: right trefoil −2. det L = |det(V+V^T)| = |Δ(−1)|. Arf(K) = Arf of x ↦ V(x,x) mod 2; Δ_K(−1) ≡ ±1 mod 8 ⟺ Arf = 0. |σ| ≤ 2g_4(K).
as-functor: Additive under #; σ_ω piecewise constant, jumps at roots of Δ; factors through concordance away from those roots.
why: knots: Arf; ω not a root of Δ: concordance invariance
origin: native
compute: Exact signature by symmetric diagonalization over the field of ω.
engines: Sage: Link.signature, Link.omega_signature, Link.determinant (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Sage: Knot.arf_invariant (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knot.html); Spherogram: signature, signature_function (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/presentations.py)
formal: new (Tristram–Levine signature)
needs: link-diagrams.seifert-matrix 034.signature sesquilinear-forms.hermitian
test: Figure eight: σ = 0, det 5, Arf 1. not: σ = 0 implies slice.
from: cap:knots.invariants

### knots-links.jones-polynomial
kind: method
statement: V(unknot) = 1, t^{−1}V(L_+)−tV(L_−) = (t^{1/2}−t^{−1/2})V(L_0). Bracket: ⟨D⟩ = A⟨D_A⟩+A^{−1}⟨D_B⟩ for the two smoothings of a crossing, ⟨O⟩ = 1, ⟨D⊔O⟩ = −(A²+A^{−2})⟨D⟩, V = (−A³)^{−w}⟨D⟩ at t = A^{−4}. V(L^*)(t) = V(L)(t^{−1}). span V ≤ n(D) for connected D, equality for reduced alternating D. Coloured version J_N from the N-dimensional representation of U_q(sl_2), J_2 = V.
as-functor: Isotopy invariant; multiplicative under #.
why: alternating: Tait's conjectures; for all links only the inequality
origin: native
compute: State sum by local gluing along a sweep of the diagram; #P-hard in general, polynomial for bounded treewidth.
engines: Sage: Link.jones_polynomial (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Sage: Knot.colored_jones_polynomial (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knot.html); Spherogram: jones_polynomial, colored_jones_polynomial (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/jones.py)
formal: new (Kauffman bracket)
needs: link-diagrams.crossing-data link-diagrams.to-links
test: Right trefoil t+t³−t⁴. not: V distinguishes mutants.
from: cap:knots.invariants

### knots-links.homfly-kauffman
kind: method
statement: P(unknot) = 1, aP(L_+)−a^{−1}P(L_−) = zP(L_0): a = 1: Conway; a = t^{−1}, z = t^{1/2}−t^{−1/2}: Jones. Kauffman F(a,z) = a^{−w}Λ with Λ(+)+Λ(−) = z(Λ(0)+Λ(∞)) and curl factor a^{±1}. Links–Gould LG(t_0,t_1) with LG(t,−t^{−1}) = Δ(t²).
as-functor: Isotopy invariants; P(L^*)(a,z) = P(L)(a^{−1},−z).
why: none
origin: native
compute: Hecke algebra trace of a braid; R-matrix state sum for LG.
engines: Sage: Link.homfly_polynomial, Link.links_gould_polynomial (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Sage: KnotInfoBase.kauffman_polynomial (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knotinfo.html)
formal: new (skein polynomials)
needs: knots-links.alexander-polynomial knots-links.jones-polynomial link-diagrams.braid-closure
test: Right trefoil: P = 2a^{−2}−a^{−4}+z²a^{−2}. not: P determines F.
from: cap:knots.invariants

### knots-links.khovanov-homology
kind: functor
statement: Kh^{i,j}(L): bigraded abelian groups from the cube of resolutions with the Frobenius algebra ℤ[x]/x²; Σ(−1)^iq^j rk Kh^{i,j} = (q+q^{−1})V(L)|_{t^{1/2} = −q}. Detects the unknot (Kronheimer–Mrowka). Rasmussen's s gives |s(K)| ≤ 2g_4(K).
as-functor: Functor from links with cobordisms in S³×I to bigraded groups up to sign; sign fixed by Blanchet foams.
why: knots, field coefficients: definition of s
origin: native
compute: Local simplification of tangle complexes.
engines: Sage: Link.khovanov_homology, Link.khovanov_polynomial (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html)
formal: new (Khovanov complex)
needs: knots-links.jones-polynomial 081.homology
test: Unknot: ℤ in (0,±1). not: Kh determines the link.
from: cap:knots.invariants

### knots-links.knot-floer
kind: method
statement: HFK^(K) = ⊕HFK_m(K,a), bigraded finite-dimensional 𝔽_2-spaces, Σ(−1)^m t^a dim = Δ_K(t). max{a : HFK(K,a) ≠ 0} = g(K); K fibred ⟺ rank 1 in degree g(K). τ(K): |τ| ≤ g_4(K).
as-functor: Invariant; functorial for decorated concordances.
why: knots in S³: genus and fibredness theorems (Ozsváth–Szabó, Ghiggini, Ni)
origin: native
compute: Bordered algebra along a planar sweep.
engines: Spherogram: knot_floer_homology (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/invariants.py)
formal: new (knot Floer homology)
needs: knots-links.alexander-polynomial knots-links.genus 081.homology
test: Figure eight: ranks 1,3,1 in a = 1,0,−1. not: computed by Δ for all knots.
from: cap:knots.invariants

### knots-links.genus
kind: method
statement: Seifert surface: compact connected oriented F ⊂ S³ with ∂F = L. g(K) = min genus; 2g(K) ≥ deg-span Δ_K, equality for alternating K; surface from a diagram has genus (n−s+1)/2 for a knot. g(K#K') = g(K)+g(K'); g = 0 iff unknot. Fibred: X_K → S¹ with fibre int F; then Δ_K is monic.
as-functor: Knots under #: monoid map to ℕ.
why: alternating: truth of equality, Kinoshita–Terasaka knot has Δ = 1 and g = 2
origin: native
compute: Normal surface theory or knots-links.knot-floer.
engines: Sage: Link.genus (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); Sage: KnotInfoBase.three_genus, KnotInfoBase.is_fibered (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knotinfo.html)
formal: new (minimal genus)
needs: knots-links.complement knots-links.alexander-polynomial topological-manifolds.surface-classification
test: T(p,q): (p−1)(q−1)/2. not: monic Δ implies fibred for all knots.
from: cap:knots.invariants

### knots-links.is-isotopic
kind: decision
statement: Decide L ≅ L'. Decidable: Haken's hierarchy (Hemion, Matveev) for complements with peripheral data; unknot recognition in NP ∩ coNP. In practice: hyperbolic links by canonical decompositions with meridians; unequal invariants prove inequality.
as-functor: Isomorphism relation of the groupoid.
why: hyperbolic complement: the canonical decomposition decides completely
origin: native
compute: Diagram simplification, invariants, isometry of complements respecting meridians.
engines: Sage: Link.is_isotopic (https://doc.sagemath.org/html/en/reference/knots/sage/knots/link.html); SnapPy: is_isometric_to (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/__init__.py)
formal: new (decidability)
needs: knots-links.fundamental-group hyperbolic-manifolds.isometry-and-spectrum link-diagrams.table
test: Perko pair 10_161, 10_162 of the original table: equal. not: equal HOMFLY and Khovanov invariants decide isotopy.
from: cap:knots.invariants

### knots-links.symmetry-and-chirality
kind: decision
statement: Sym(S³,L) = π_0 of diffeomorphisms of the pair. K: reversible K ≅ rK; positive amphicheiral K ≅ K^*; negative amphicheiral K ≅ rK^*; chiral if neither. Hyperbolic K: Sym = Isom(S³∖K) finite, cyclic or dihedral.
as-functor: Aut group of the object with reversed variants.
why: hyperbolic: truth of Sym = Isom and finiteness; composite knots can have infinite Sym
origin: native
compute: Isometry group with action on (μ,λ).
engines: SnapPy: symmetry_group (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/manifold.pyx); Sage: KnotInfoBase.is_reversible, KnotInfoBase.is_amphicheiral, KnotInfoBase.symmetry_type (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knotinfo.html)
formal: new (symmetry group)
needs: knots-links.complement hyperbolic-manifolds.isometry-and-spectrum
test: Figure eight: fully amphicheiral. not: every knot is reversible (8_17).
from: cap:knots.invariants

### knots-links.prime-decomposition
kind: theorem
statement: Oriented knots under # form a free commutative monoid on prime knots with unit the unknot (Schubert). Nontrivial prime K is exactly one of: torus knot, satellite, hyperbolic (Thurston); JSJ decomposition of X_K gives a tree of pieces.
as-functor: Isomorphism classes of knots = free commutative monoid.
why: oriented: # is well defined
origin: native
compute: Essential annuli and tori by normal surfaces.
engines: SnapPy: splitting_surfaces, identify (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/manifold.pyx)
formal: new (unique factorization)
needs: link-diagrams.operations knots-links.complement 021.free-commutative-monoid
test: 3_1#3_1 ≠ 3_1#3_1^*. not: the unknot has a nontrivial inverse for #.
from: cap:knots.invariants

### knots-links.minimal-numbers
kind: method
statement: Crossing number c, braid index b, bridge number, unknotting number u, minimum over diagrams or closures. MFW: a-span of P ≤ 2(b−1). u ≥ |σ|/2, u ≥ g_4. T(p,q), 2 ≤ p < q: c = (p−1)q, b = p, u = (p−1)(q−1)/2. b(K#K') = b+b'−1.
as-functor: Isotopy invariants; only upper bounds come from one diagram.
why: reduced alternating diagram: c = n(D)
origin: native
compute: Bounds from invariants with enumeration of diagrams.
engines: Sage: KnotInfoBase.crossing_number, KnotInfoBase.braid_index (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knotinfo.html); Spherogram: bridge_upper_bound (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/bridge_bound.py)
formal: new (minimal complexity)
needs: knots-links.jones-polynomial knots-links.homfly-kauffman knots-links.signatures link-diagrams.braid-closure
test: Trefoil: 3,2,2,1. not: MFW is an equality for all knots (9_42).
from: cap:knots.invariants

### knots-links.concordance
kind: method
statement: K_0 ~ K_1 iff joined by a smooth annulus in S³×I (locally flat: topological version). Classes form an abelian group 𝒞 under #, −K = rK^*. Slice = class 0; g_4. V ↦ algebraic concordance group 𝒢 ≅ ℤ^∞⊕(ℤ/2)^∞⊕(ℤ/4)^∞, slice ⇒ Δ_K = f(t)f(t^{−1}).
as-functor: Monoid map from knots; 𝒞 → 𝒢 onto, kernel nonzero (Casson–Gordon).
why: smooth or locally flat: different groups, Δ = 1 ⇒ topologically slice only
origin: native
compute: Obstructions σ_ω, s, τ; ribbon search for proofs.
engines: Sage: SymmetryMutant.concordance_inverse (https://doc.sagemath.org/html/en/reference/knots/sage/knots/knotinfo.html); Spherogram: ribbon_concordant_links (https://github.com/3-manifolds/Spherogram/blob/master/spherogram_src/links/invariants.py)
formal: new (concordance group)
needs: knots-links.signatures link-diagrams.operations
test: K#rK^* is slice; figure eight has order 2. not: the Conway knot is smoothly slice.
from: cap:knots.invariants

### knots-links.cyclic-branched-cover
kind: functor
statement: Σ_n(L) → S³ branched along L with group ℤ/n sending meridians to 1. H_1(Σ_2;ℤ) = coker(V+V^T), linking form ±(V+V^T)^{−1} mod 1; |H_1(Σ_2)| = det L (0 = infinite); knots: |H_1(Σ_n)| = ∏_{ζ^n=1}|Δ_K(ζ)| (Fox).
as-functor: Functor on oriented links to closed oriented 3-manifolds with ℤ/n-action; Σ_2(K#K') = Σ_2(K)#Σ_2(K').
why: det L ≠ 0: finite linking form
origin: native
compute: Smith form of V+V^T.
engines: SnapPy: homology_of_cyclic_branched_cover, cover (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/snap/slice_obs_HKL/basics.py)
formal: new (branched covering)
needs: link-diagrams.seifert-matrix knots-links.complement 034.discriminant-group
test: Two-bridge p/q: lens space L(p,q). not: Σ_2 determines the knot.
from: cap:knots.invariants ; discriminant forms of links
