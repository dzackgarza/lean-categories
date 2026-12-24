# elliptic-curves: Elliptic curves
objects: (E → S, O) with E → S proper smooth, geometric fibres connected of genus 1, and a section O; no equation chosen
morphisms: S-morphisms preserving O (automatically homomorphisms); nonzero ones over a field are isogenies
kind: existence
paired-with: weierstrass-curves
equality: as schemes over S; isomorphism over fields by j and twists; isogeny decidable over finite and number fields
forgets-to: elliptic-curves.to-abelian-varieties elliptic-curves.to-curves
parallel-routes: E as an abelian variety → scheme against E as a curve → scheme: cell elliptic-curves.scheme-comparison


### elliptic-curves.elliptic-curve
kind: constructor
statement: (E,O) as above; the unique commutative group law with zero O via E ≅ Pic⁰_{E/S}, P ↦ O(P−O).
as-functor: Category fibred in groupoids over Schemes (isomorphisms); an algebraic stack M_{1,1}.
why: none
origin: native
compute: Over fields by a Weierstrass equation from elliptic-curves.riemann-roch of 3O.
engines: Sage: EllipticCurve (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/all.html)
formal: new (Mathlib has only equations: WeierstrassCurve.IsElliptic) ; lean-categories LeanCategories/Schemes/BiellipticSurfaceData.lean (a predicate for elliptic curves among schemes, without group law)
needs: algebraic-curves.jacobian 037.proper 037.smooth
test: A cubic with a rational point. not: every genus 1 curve over ℚ is one: 3x³+4y³+5z³ = 0.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### elliptic-curves.to-abelian-varieties
kind: functor
statement: (E,O) ↦ E as abelian variety of dimension 1 (S = Spec k).
as-functor: Fully faithful with image dimension 1.
why: none
origin: native
compute: Identity.
engines: none
formal: new (rigidity)
needs: elliptic-curves.elliptic-curve abelian-varieties.abelian-variety
test: E ↦ E. not: E×E is in the image.
from:  ; category structure

### elliptic-curves.to-curves
kind: functor
statement: (E,O) ↦ E.
as-functor: Faithful, not full: translations.
why: none
origin: native
compute: Forget O.
engines: none
formal: new (forgetful)
needs: elliptic-curves.elliptic-curve algebraic-curves.curve
test: E ↦ E. not: Aut of the curve is finite over ℚ̄.
from:  ; category structure

### elliptic-curves.scheme-comparison
kind: cell
statement: The two composites of forgetful functors to Schemes/k coincide.
as-functor: Identity cell.
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: elliptic-curves.to-abelian-varieties elliptic-curves.to-curves abelian-varieties.to-schemes algebraic-curves.to-schemes
test: E ↦ E. not: the composites agree as pointed schemes.
from:  ; category structure

### elliptic-curves.j-invariant
kind: method
statement: j(E) ∈ Γ(S,O_S); over algebraically closed k: E ≅ E' iff j equal, all j occur; 𝔸¹ is the coarse space of M_{1,1}.
as-functor: Morphism M_{1,1} → 𝔸¹, base change compatible.
why: algebraically closed: truth, twists
origin: native
compute: c_4³/Δ.
engines: PARI: ellj (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.j, WeierstrassCurve.exists_variableChange_of_j_eq ; new for the coarse space
needs: elliptic-curves.elliptic-curve weierstrass-curves.coefficients
test: j(y² = x³+1) = 0. not: M_{1,1} ≅ 𝔸¹ as stacks.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### elliptic-curves.isogeny
kind: method
statement: φ: E → E' nonzero: deg φ, separable degree, dual φ̂ with φ̂φ = [deg φ]; E/G for finite subgroup G; factorization through given kernels; isogeny class over ℚ (Mazur: prime degrees 2,3,5,7,11,13,17,19,37,43,67,163); composites.
as-functor: Hom(E,E') is a free ℤ-module of rank ≤ 4 with quadratic form deg, positive definite.
why: finite subgroup G: for infinite G, such as E(K̄)_tors, there is no quotient curve; nonzero φ: the zero map has no finite kernel
origin: native
compute: Vélu; modular polynomials.
engines: Sage: EllipticCurveIsogeny, EllipticCurveIsogeny.dual, EllipticCurve_field.isogenies_prime_degree (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/all.html); PARI: ellisogeny, ellisomat, ellmodulareqn (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: new (.elliptic-curve homomorphisms)
needs: elliptic-curves.elliptic-curve definite-lattices.minimum
test: 11a: three curves linked by 5-isogenies. not: E/G ≅ E implies G = 0.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### elliptic-curves.endomorphisms
kind: method
statement: End(E) over a field: ℤ, an order in an imaginary quadratic field, or a maximal order (over k̄) in the quaternion algebra ramified at p, ∞ (supersingular); CM j-invariants ↔ proper ideal classes of orders; Hilbert class polynomials.
as-functor: Endomorphism ring functor; quadratic form deg.
why: over k̄: truth for the maximal order
origin: native
compute: Class polynomials; isogeny volcanoes.
engines: Sage: EllipticCurve_finite_field.is_supersingular, EllipticCurve_number_field.cm_discriminant (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_finite_field.html); PARI: elliscm, ellissupersingular (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: new (.isogeny)
needs: elliptic-curves.isogeny
test: y² = x³−x: End = ℤ[i] over ℚ(i), and ℤ over ℚ. not: End over k̄ is commutative for every curve in char p.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### elliptic-curves.weil-pairing
kind: method
statement: e_n: E[n]×E[n] → μ_n bilinear, alternating, perfect, for n invertible on S; e_n(φP,Q) = e_n(P,φ̂Q); Tate pairing E(K)[n]×E(K)/n → K^×/K^{×n} for K finite with μ_n ⊂ K.
as-functor: Natural alternating perfect pairing of finite étale group schemes.
why: n invertible: truth, for n = p the pairing exists on group schemes only (Cartier duality), not perfect on points
origin: native
compute: Miller's algorithm.
engines: PARI: ellweilpairing, elltatepairing (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: new (function with divisor n(P)−n(O))
needs: elliptic-curves.elliptic-curve weierstrass-curves.division-polynomials
test: e_2(P,Q) = −1 for distinct nonzero P,Q ∈ E[2]. not: e_n(P,Q) = e_n(Q,P) for n ≥ 3.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### elliptic-curves.mordell-weil
kind: method
statement: E(K), K a number field, finitely generated: E(K)_tors ⊕ ℤ^r; over ℚ torsion is ℤ/n (n ≤ 10, 12) or ℤ/2×ℤ/2m (m ≤ 4); generators and rank bounds.
as-functor: Functor to finitely generated abelian groups.
why: number field: truth, E(ℂ) uncountable
origin: native
compute: Descent and point search; unconditional only when bounds meet; no proof of termination in general.
engines: Sage: EllipticCurve_rational_field.gens, EllipticCurve_rational_field.rank, EllipticCurve_rational_field.torsion_subgroup (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html); PARI: ellrank, ellgenerators, elltors (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.Affine.finite_torsion (finitely many rational torsion points on a Weierstrass equation) ; new for finite generation and the list of torsion groups
needs: elliptic-curves.elliptic-curve weierstrass-curves.search-points 058.finitely-generated
test: 37a: ℤ, generator (0,0). not: r = 0 for 389a (r = 2).
from: cap:elliptic.mordell-weil-point-search

### elliptic-curves.canonical-height
kind: method
statement: ĥ: E(K̄) → ℝ_{≥0}, ĥ(P) = lim 4^{−n}h_x(2^nP)/2 with h_x the absolute logarithmic height of x, quadratic, zero iff torsion; bilinear form on E(K)/tors positive definite; regulator; local decomposition ĥ = Σλ_v; p-adic heights and regulators.
as-functor: Functor to positive definite real lattices; ĥ(φP) = deg φ·ĥ(P).
why: global field: product formula
origin: native
compute: Silverman's algorithm, Tate's series.
engines: PARI: ellheight, ellheightmatrix, ellpadicheight, ellpadicregulator (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.Affine.Point.naiveHeight, WeierstrassCurve.Affine.approx_parallelogram_law, WeierstrassCurve.Affine.finite_naiveHeight_le (naive height) ; new for the limit, the quadratic form, regulator and local heights
needs: elliptic-curves.mordell-weil 034.metric-dual
test: ĥ(2P) = 4ĥ(P). not: ĥ equals the naive height.
from: cap:arithmetic-curves.elliptic-curve-heights-and-lseries

### elliptic-curves.selmer
kind: method
statement: 0 → E'(K)/φE(K) → Sel^φ(E/K) → Ш(E/K)[φ] → 0; Sel finite; 2-coverings, 2- and 4-descent, isogeny descent; Cassels–Tate pairing on Ш alternating, |Ш| a square if finite.
as-functor: Functor in φ; Galois cohomology with local conditions.
why: global field: truth of finiteness
origin: native
compute: Class and unit groups of K(E[n]) or resolvent algebras; quartic search.
engines: Sage: EllipticCurve_rational_field.selmer_rank, EllipticCurve_rational_field.sha (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html); PARI: ell2cover, ellrank (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib ContinuousCohomology.tateShafarevich (for a Galois module and a family of field extensions: the classes in the kernel of all restrictions) ; new (the Tate-Shafarevich and Selmer groups of an elliptic curve, the exact sequence, finiteness, descents and the Cassels-Tate pairing)
needs: elliptic-curves.isogeny elliptic-curves.mordell-weil
test: 571a: Ш[2] ≅ (ℤ/2)². not: rank Sel² = r + dim E(ℚ)[2] always.
from: cap:arithmetic-curves.elliptic-curve-descent-and-modular-data

### elliptic-curves.l-series
kind: method
statement: L(E/K,s) = ∏_𝔭 L_𝔭; over ℚ entire (modularity) with root number w, order of vanishing (analytic rank, provable only for small orders); BSD formula leading coefficient = Ω·Reg·|Ш|∏c_p/|tors|² (conjecture, theorem parts for analytic rank ≤ 1); real and complex periods; p-adic L-series.
as-functor: Isogeny invariant function.
why: ℚ: analytic continuation known by modularity (also totally real, CM cases)
origin: native
compute: Approximate functional equation with error bounds.
engines: PARI: elllseries, ellL1, ellanalyticrank, ellrootno, ellbsd, ellpadicL, ellperiods (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html); Sage: EllipticCurve_rational_field.lseries (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html)
formal: mathlib WeierstrassCurve.LSeries
needs: weierstrass-curves.reduction
test: 11a1: L(E,1)/Ω = 1/5. not: numerical L(E,1) ≈ 0 proves L(E,1) = 0.
from: cap:arithmetic-curves.elliptic-curve-heights-and-lseries

### elliptic-curves.modular-data
kind: method
statement: X_0(N) → E over ℚ, modular degree, Manin constant, newform f_E with a_n(E), modular symbols, Heegner points of discriminant D (Heegner hypothesis), congruence number; Cremona labels.
as-functor: Isogeny classes over ℚ ↔ rational newforms of weight 2.
why: over ℚ: truth of modularity
origin: native
compute: Modular symbols; eta products and periods.
engines: PARI: ellmoddegree, ellheegner, elltaniyama, ellidentify, ellmaninconstant (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html); Sage: EllipticCurve_rational_field.modular_parametrization, EllipticCurve_rational_field.newform, EllipticCurve_rational_field.modular_symbol (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html)
formal: new (modularity theorem as input)
needs: elliptic-curves.l-series elliptic-curves.isogeny
test: 37a: modular degree 2. not: isogenous curves have equal modular degree.
from: cap:arithmetic-curves.elliptic-curve-descent-and-modular-data

### elliptic-curves.galois-representation
kind: method
statement: ρ_ℓ: G_K → GL(T_ℓE), det = cyclotomic character, tr Frob_𝔭 = a_𝔭; image of ρ̄_ℓ; surjective for all but finitely many ℓ if no CM (Serre); irreducibility ↔ no ℓ-isogeny over K.
as-functor: Functor to continuous representations; T_ℓ covariant for isogenies.
why: ℓ ≠ char K: truth of rank 2
origin: native
compute: Sample Frobenius traces; isogeny test.
engines: Sage: GaloisRepresentation (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/gal_reps.html)
formal: new (Tate module)
needs: elliptic-curves.isogeny weierstrass-curves.division-polynomials
test: 11a: reducible at 5. not: ρ̄_2 is irreducible if E has a 2-torsion point.
from: cap:arithmetic-curves.elliptic-curve-descent-and-modular-data

### elliptic-curves.uniformization
kind: functor
statement: Λ ⊂ ℂ lattice ↦ ℂ/Λ ≅ E_Λ: y² = 4x³−g_2x−g_3 by (℘,℘'); equivalence lattices up to homothety ≅ elliptic curves over ℂ; elliptic exponential and logarithm; τ ∈ ℌ/SL_2(ℤ); Tate curve K^×/q^ℤ ≅ E_q(K) for K nonarchimedean local, |j| > 1 split.
as-functor: Equivalence of categories (nonzero homotheties α with αΛ ⊂ Λ' ↔ isogenies).
why: |j| > 1: truth, good reduction curves have no q
origin: native
compute: AGM; q-series.
engines: PARI: ellperiods, ellwp, ellztopoint, ellpointtoz, ellzeta, ellsigma, elltaniyama (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html); Sage: PeriodLattice_ell, TateCurve (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/period_lattice.html)
formal: mathlib PeriodPair, PeriodPair.weierstrassP, PeriodPair.derivWeierstrassP_sq (the cubic equation for ℘ and ℘') ; new for the isomorphism, the equivalence with lattices and the Tate curve
needs: elliptic-curves.elliptic-curve abelian-varieties.complex-torus
test: Λ = ℤ[i]: g_3 = 0. not: ℂ/Λ ≅ ℂ/Λ' only if Λ = Λ'.
from: cap:arithmetic-curves.elliptic-curve-local-arithmetic
