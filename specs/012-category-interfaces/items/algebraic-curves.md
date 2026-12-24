# algebraic-curves: Algebraic curves
objects: separated schemes of finite type over a field k, equidimensional of dimension 1; main full subcategory: smooth projective geometrically integral curves
morphisms: k-morphisms; nonconstant morphisms of smooth projective curves
kind: existence
paired-with: embedded-projective-schemes (chosen equations), function-fields-with-coordinate (chosen x), weierstrass-curves for genus 1
equality: as for schemes; isomorphism decidable for smooth projective curves over effective perfect fields through function fields
forgets-to: algebraic-curves.to-schemes algebraic-curves.function-field
parallel-routes: smooth projective model of the function field against the curve: cell algebraic-curves.model-comparison


### algebraic-curves.curve
kind: constructor
statement: Full subcategory of Schemes/k; smooth projective geometrically integral curves form a full subcategory in which every nonconstant map is finite and flat.
as-functor: Inclusion.
why: the hypothesis smooth projective: truth, an open immersion of an affine curve is nonconstant and not finite
origin: native
compute: Jacobian criterion and dimension of the ideal.
engines: Sage: Curve (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/all.html); Oscar: projective_curve (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Curves/ProjectiveCurve.jl); Macaulay2: isSmooth (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Varieties/html/index.html)
formal: mathlib AlgebraicGeometry.SmoothOfRelativeDimension (the condition) ; new for the category of curves
needs: algebraic-varieties.variety 037.smooth
test: x³+y³+z³ = 0 in char ≠ 3. not: V(x) ∪ {point off it} in ℙ² is a curve.
from: cap:curves.plane-and-projective-curves ; spec 007 curves

### algebraic-curves.to-schemes
kind: functor
statement: Inclusion into Schemes/k.
as-functor: Fully faithful.
why: none
origin: native
compute: Identity.
engines: none
formal: mathlib CategoryTheory.ObjectProperty.ι
needs: algebraic-curves.curve
test: ℙ¹ ↦ ℙ¹. not: base change to k̄ preserves integrality of all integral curves.
from:  ; category structure

### algebraic-curves.function-field
kind: functor
statement: C ↦ k(C), for integral C a finitely generated extension of transcendence degree 1; for regular projective C: anti-equivalence with such extensions and k-embeddings; closed points ↔ places.
as-functor: Contravariant functor on integral curves with dominant morphisms.
why: regular projective: truth, 𝔸¹ and ℙ¹ have the same field
origin: native
compute: Frac of the coordinate ring.
engines: Sage: IntegralProjectiveCurve.function_field (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/projective_curve.html)
formal: mathlib AlgebraicGeometry.Scheme.functionField
needs: algebraic-curves.curve algebraic-varieties.function-field
test: k(ℙ¹) = k(t). not: covariant.
from: cap:curves.plane-and-projective-curves

### algebraic-curves.model-comparison
kind: cell
statement: For an integral curve C the regular projective model C̃ of k(C), with birational C̃ ⇢ C defined everywhere for C projective (normalization); C ≅ C̃ iff C regular projective.
as-functor: Counit C̃ → C of the coreflection of regular projective curves in integral projective curves with dominant morphisms; invertible exactly on regular curves.
why: none
origin: native
compute: Integral closure in two charts.
engines: Sage: AffineCurve_field.resolution_of_singularities (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/affine_curve.html); Singular: normal (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/normal.lib)
formal: mathlib AlgebraicGeometry.Scheme.Hom.normalization, AlgebraicGeometry.Scheme.Hom.normalizationDesc (normalization in a morphism) ; new for the regular projective model of k(C) and the comparison
needs: algebraic-curves.function-field 036.normal
test: Nodal cubic: C̃ = ℙ¹, two points over the node. not: C̃ embeds in ℙ² always (genus 2).
from: cap:curves.plane-and-projective-curves

### algebraic-curves.divisor-group
kind: method
statement: Div C = free abelian group on closed points, deg ΣnP = Σn[κ(P):k]; Pic⁰ = degree-zero classes; div(f) has degree 0 (C regular projective); support, effectivity, gcd.
as-functor: Covariant for finite maps (norm), contravariant by pullback; deg f^*D = deg f·deg D.
why: projective: truth, div(x) on 𝔸¹ has degree 1
origin: native
compute: Places by factorization.
engines: Sage: Divisor_curve, DivisorGroup_curve (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/curve.html)
formal: lean-categories LeanCategories.Schemes.WeilDivisor, LeanCategories.Schemes.WeilDivisor.IsEffective, LeanCategories.Schemes.WeilDivisorClassCarrierData, LeanCategories/Algebra/OneDimensionalPrincipalDivisorData.lean (`principalDivisorData`; the file does not compile with the pinned Mathlib) ; mathlib AlgebraicGeometry.AlgebraicCycle.weilDivisors ; new for the degree weighted by [κ(P):k] (LeanCategories.Schemes.WeilDivisor.degree is the sum of the coefficients, the case of an algebraically closed field) and for deg div(f)=0
needs: algebraic-curves.function-field divisors-line-bundles.weil
test: div(x) = (0)−(∞) on ℙ¹. not: degree-0 divisors are principal on elliptic curves.
from: cap:curves.plane-and-projective-curves

### algebraic-curves.riemann-roch
kind: theorem
statement: C smooth projective geometrically integral of genus g = h⁰(ω): ℓ(D)−ℓ(K−D) = deg D+1−g; basis of L(D) = {f : div f+D ≥ 0}∪{0}; deg K = 2g−2.
as-functor: D ↦ L(D) monotone; case of divisors-line-bundles.riemann-roch.
why: geometrically integral: H⁰(O) = k
origin: native
compute: Hess or Brill–Noether.
engines: Sage: AffinePlaneCurve_finite_field.riemann_roch_basis (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/affine_curve.html); Singular: BrillNoether (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/brnoeth.lib)
formal: lean-categories LeanCategories/Algebra/RiemannSurfaceLinearSystemData.lean (`curveLinearSystemCarrierData`; the file does not compile with the pinned Mathlib) (the set L(D) on a Riemann surface) ; new for the finite dimension and the formula
needs: algebraic-curves.divisor-group quasicoherent-sheaves.serre-duality
test: g = 0: ℓ(D) = deg D+1 for deg D ≥ −1. not: ℓ(D) = deg D+1−g for all D.
from: cap:curves.plane-and-projective-curves

### algebraic-curves.genus
kind: method
statement: Arithmetic genus p_a = 1−χ(O_C), geometric genus g = genus of the normalization, p_a = g+Σδ_P for C projective, geometrically integral, k perfect; plane degree d: p_a = (d−1)(d−2)/2.
as-functor: Isomorphism invariants; g birational.
why: perfect: truth, genus can drop under inseparable extension
origin: native
compute: Adjoint ideal or δ-invariants.
engines: Sage: Curve_generic.geometric_genus, ProjectiveCurve_field.arithmetic_genus (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/curve.html); Oscar: geometric_genus, arithmetic_genus (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Curves/ProjectiveCurves.md); Macaulay2: genus (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html)
formal: new (.riemann-roch)
needs: algebraic-curves.curve quasicoherent-sheaves.cohomology
test: Cuspidal cubic: p_a = 1, g = 0. not: p_a is birational.
from: cap:curves.plane-and-projective-curves

### algebraic-curves.hurwitz
kind: theorem
statement: f: C → D finite separable of smooth projective geometrically integral curves: 2g_C−2 = deg f(2g_D−2)+deg R, R = Σ length(Ω_{C/D})_P[P]; tame: coefficient e_P−1.
as-functor: Exactness of f^*Ω_D → Ω_C → Ω_{C/D}.
why: separable: truth, Frobenius ℙ¹ → ℙ¹ has Ω_{C/D} ≠ 0 everywhere; tame: truth, y^p−y = x
origin: native
compute: Different divisor of the function field extension.
engines: none
formal: new (theorem from .riemann-roch and differentials)
needs: algebraic-curves.genus quasicoherent-sheaves.differentials
test: Double cover of ℙ¹ with 2g+2 branch points has genus g (char ≠ 2). not: coefficients are e_P−1 in the wild case.
from:  ; Riemann–Hurwitz

### algebraic-curves.plane-curve
kind: method
statement: C = V_+(F) ⊂ ℙ²: singular points, multiplicity m_P, tangents, delta invariant, ordinary or not, intersection multiplicity I_P(F,G) = dim O_{ℙ²,P}/(F,G), Bézout Σ I_P = de over k̄ without common component; inflection points via the Hessian (char ∤ 2(d−1)); dual curve.
as-functor: PGL_3-equivariant.
why: no common component: truth of finiteness; char ∤ 2(d−1) (Hessian): truth, in char 2 the Hessian determinant of every ternary form is 0 (alternating 3×3 matrix)
origin: native
compute: Local standard bases; resultants.
engines: Sage: AffinePlaneCurvePoint_field.is_ordinary_singularity, AffinePlaneCurvePoint_field.tangents (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/point.html); Sage: SchemeMorphism_point_affine_field.intersection_multiplicity (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/affine/affine_point.html); Oscar: intersection_multiplicity (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Curves/AffinePlaneCurves.md); Singular: deltaLoc (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/normal.lib)
formal: lean-categories LeanCategories.Schemes.localIntersectionMultiplicityData, LeanCategories.Schemes.curveIntersectionNumberData (definitions, curves on a surface over ℂ) ; new for Bézout, multiplicities, tangents, delta invariant, inflection points and the dual curve
needs: algebraic-curves.curve embedded-affine-schemes.tangent-cone
test: Line and conic tangent: I_P = 2. not: I_P = m_P(F)m_P(G) always.
from: cap:curves.plane-and-projective-curves

### algebraic-curves.parametrize
kind: decision
statement: A geometrically integral projective C of geometric genus 0 is birational to a smooth conic; birational to ℙ¹ over k iff the conic has a k-point; parametrization ℙ¹ → C as certificate.
as-functor: Predicate, stable under field extension.
why: none
origin: native
compute: Adjoint curves; conic point search.
engines: Sage: AffinePlaneCurve.rational_parameterization (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/affine_curve.html); Oscar: parametrization (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Curves/ParametrizationPlaneCurves.md); Singular: paraPlaneCurve (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/paraplanecurves.lib)
formal: new (theorem from .riemann-roch)
needs: algebraic-curves.genus algebraic-curves.conic
test: y² = x²(x+1): t ↦ (t²−1,t(t²−1)). not: x²+y²+z² = 0 over ℚ is parametrizable over ℚ.
from: cap:curves.plane-and-projective-curves

### algebraic-curves.conic
kind: method
statement: Plane conics V_+(q), q ternary quadratic; smooth iff q regular (half-discriminant unit); smooth conics up to isomorphism ↔ similarity classes ↔ quaternion algebras; point exists iff q isotropic; parametrization by degree 2 forms from a point; over ℚ or number fields decided locally.
as-functor: Functor from regular ternary quadratic spaces with similitudes to genus 0 curves; with isomorphisms: full and essentially surjective, the kernel on automorphisms is the group k^× of scalars.
why: none
origin: derived quadratic-spaces.isotropic quadratic-spaces.parametrize-quadric quadratic-spaces.quaternion
compute: Lattice reduction (Simon), Hilbert symbols.
engines: Sage: ProjectiveConic_field.has_rational_point, ProjectiveConic_field.parametrization, ProjectiveConic_field.diagonalization (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/plane_conics/con_field.html); PARI: qfsolve, qfparam (https://pari.math.u-bordeaux.fr/dochtml/html/Arithmetic_functions.html)
formal: mathlib QuadraticForm (the forms) ; new for conics, similarity classes and quaternion algebras
needs: algebraic-curves.curve quadratic-spaces.isotropic quadratic-spaces.parametrize-quadric quadratic-spaces.quaternion
test: x²+y² = 3z² has no ℚ-point. not: some conic over ℚ has points over every ℚ_p and none over ℝ (reciprocity).
from: cap:curves.plane-conics

### algebraic-curves.quartic
kind: method
statement: Smooth plane quartics = canonical models of nonhyperelliptic genus 3 curves; 28 bitangents over k̄ (char ≠ 2) ↔ odd theta characteristics; Dixmier–Ohno invariants; construction from 7 points in general position (Aronhold sets).
as-functor: Equivalence onto nonhyperelliptic genus 3 curves with isomorphisms ↔ PGL_3.
why: characteristic ≠ 2: truth, 7, 4, 2 or 1 bitangents in char 2
origin: native
compute: Elimination for bitangents.
engines: Sage: QuarticCurve_generic (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/plane_quartics/quartic_generic.html)
formal: new (.canonical-map in genus 3)
needs: algebraic-curves.canonical-map algebraic-curves.plane-curve
test: x³y+y³z+z³x: |Aut| = 168 over ℂ. not: every genus 3 curve is a plane quartic.
from: cap:curves.plane-quartics

### algebraic-curves.canonical-map
kind: method
statement: g ≥ 2: φ_K: C → ℙ^{g−1}, closed immersion iff C is not geometrically hyperelliptic; then degree 2g−2, ideal generated by quadrics except for trigonal curves and plane quintics (Petri); otherwise degree 2 onto a rational normal curve. Gonality.
as-functor: Functorial for isomorphisms: Aut(C) → PGL(H⁰(K)^*) .
why: g ≥ 2: truth, |K| empty or a point for g ≤ 1
origin: native
compute: Riemann–Roch basis and elimination.
engines: Macaulay2: canonicalCurve (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/RandomCurves/html/index.html)
formal: new (from .riemann-roch)
needs: algebraic-curves.riemann-roch divisors-line-bundles.linear-system
test: g = 4: (2,3) complete intersection in ℙ³ or on a cone. not: genus 2 curves are canonically embedded.
from:  ; curve theory

### algebraic-curves.hyperelliptic
kind: constructor
statement: C: y²+h(x)y = f(x), deg h ≤ g+1, deg f ≤ 2g+2, smooth in ℙ(1,g+1,1), g ≥ 1; involution (x,y) ↦ (x,−y−h); Weierstrass points; isomorphisms given by GL_2 and y-scalings; Igusa invariants for g = 2, Shioda for g = 3; odd degree model iff a rational Weierstrass point; twists.
as-functor: Functor from pairs (f,h) with GL_2-substitutions to curves with a degree 2 map to a conic with point.
why: char 2 allowed only with h ≠ 0: truth, y² = f is not smooth there
origin: native
compute: Reduction of binary forms.
engines: Sage: HyperellipticCurve_generic, HyperellipticCurve_g2, HyperellipticCurve_generic.odd_degree_model, HyperellipticCurve_generic.is_x_coord (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/hyperelliptic_curves/constructor.html)
formal: new (weighted projective model)
needs: algebraic-curves.curve embedded-projective-schemes.weighted
test: y² = x⁵−x: genus 2, |Aut| = 48 over ℂ. not: every curve with a degree 2 map to a conic has such a model over k.
from: cap:arithmetic-curves.hyperelliptic-curves

### algebraic-curves.count-points
kind: method
statement: C smooth projective over 𝔽_q geometrically integral: Z(C,t) = P(t)/((1−t)(1−qt)), P ∈ ℤ[t] of degree 2g, P(t) = ∏(1−α_it), |α_i| = √q; |C(𝔽_{q^r})| = q^r+1−Σα_i^r; |Jac(𝔽_q)| = P(1); a-number and p-rank through Cartier–Manin matrix.
as-functor: Euler characteristic of Frobenius, additive on disjoint unions.
why: finite field: truth of finiteness
origin: native
compute: Kedlaya, Hypellfrob, enumeration to r = g.
engines: Sage: HyperellipticCurve_finite_field.frobenius_polynomial, HyperellipticCurve_finite_field.zeta_function, HyperellipticCurve_finite_field.Cartier_matrix, HyperellipticCurve_finite_field.p_rank (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/hyperelliptic_curves/hyperelliptic_finite_field.html)
formal: new (Weil's theorem as input)
needs: algebraic-curves.curve embedded-projective-schemes.point-count
test: |C(𝔽_q)| ≤ q+1+g⌊2√q⌋ (Serre). not: P determines C.
from: cap:arithmetic-curves.hyperelliptic-curves

### algebraic-curves.jacobian
kind: universal
statement: J(C) = Pic⁰_{C/k}, abelian variety of dimension g for C smooth projective geometrically integral; with P ∈ C(k): a_P: C → J, Q ↦ [Q−P], universal for pointed maps to abelian varieties (Albanese); principal polarization Θ; J(k) = Pic⁰(C) if C(k) ≠ ∅; Torelli over k̄: (J,Θ) determines C.
as-functor: Covariant (Albanese) and contravariant (Pic) functors; Curves_* → AbVar.
why: smooth projective: truth, singular curves give extensions by linear groups; k-point: truth, Pic_{C/k}(k) can exceed Pic(C)
origin: native
compute: Points as classes of divisors.
engines: Sage: Jacobian_generic, Jacobian_generic.curve, Jacobian_generic.base_extend (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/jacobians/abstract_jacobian.html); Oscar: jacobian (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/AlgebraicStatistics/docs/src/multigraded_implicitization.md)
formal: lean-categories LeanCategories/Schemes/RelativePicardData.lean (`RelativePicardZeroQuotientData`; the file does not compile with the pinned Mathlib) (the functor Pic⁰(X/T) on objects), LeanCategories.AlgebraicGeometry.AbelianVariety ; new for the representability, the Albanese property, Θ and Torelli
needs: algebraic-curves.divisor-group abelian-varieties.polarization
test: g = 1 with point: J = C. not: C → J surjective for g = 2.
from: cap:curves.jacobians cat:schemes:Jacobians op:schemes:Jacobians.ParentMethods.base_curve

### algebraic-curves.jacobian-arithmetic
kind: method
statement: Mumford representation (u,v) with v²+hv−f ≡ 0 mod u, deg v < deg u ≤ g, for hyperelliptic C with one rational point at infinity; Cantor composition and reduction; Kummer surface and its map for g = 2; p-adic (Coleman) integration, Monsky–Washnitzer cohomology.
as-functor: Computes the group functor J on fields.
why: one point at infinity: uniqueness of reduced divisors; balanced divisors for two points
origin: native
compute: Cantor's algorithm.
engines: Sage: KummerSurface, HyperellipticCurve_padic_field.coleman_integral, MonskyWashnitzerDifferentialRing (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/hyperelliptic_curves/all.html)
formal: new (polynomial identities)
needs: algebraic-curves.jacobian algebraic-curves.hyperelliptic
test: Order-two classes: (x−a,0) for roots a of f. not: |J(𝔽_q)| = |C(𝔽_q)| for g = 2.
from: cap:arithmetic-curves.hyperelliptic-curves cap:curves.jacobians

### algebraic-curves.riemann-surface
kind: functor
statement: C ↦ C(ℂ), compact connected Riemann surface for C smooth projective integral over ℂ; equivalence with compact connected Riemann surfaces (nonconstant maps); homology basis, period matrix Ω = (ω_1|ω_2), Riemann matrix τ = ω_1⁻¹ω_2 ∈ ℌ_g; monodromy of f: C → ℙ¹; Abel–Jacobi map; endomorphisms of J from periods.
as-functor: Fully faithful, essentially surjective (Riemann existence).
why: compact: truth, the disk is not algebraic
origin: native
compute: Certified path tracking and integration.
engines: Sage: RiemannSurface.period_matrix, RiemannSurface.monodromy_group, RiemannSurface.abel_jacobi, RiemannSurface.endomorphism_basis, RiemannSurface.riemann_matrix (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/riemann_surfaces/riemann_surface.html)
formal: lean-categories LeanCategories.Algebra.IsCurveHomologyPeriodFunctionalData, LeanCategories.Algebra.CurveJacobianQuotientData, LeanCategories/Algebra/RiemannSurfaceAbelJacobiData.lean (`IsCurveAbelJacobiMapData`; the file does not compile with the pinned Mathlib) (definitions on compact Riemann surfaces) ; new for the analytification functor, the equivalence, period matrices and monodromy
needs: algebraic-varieties.analytification algebraic-curves.jacobian symplectic-modules.symplectic-basis
test: y² = x³+1: τ equivalent to e^{2πi/3}. not: every τ ∈ ℌ_4 is a period matrix.
from: cap:curves.riemann-surfaces

### algebraic-curves.zariski-van-kampen
kind: method
statement: For a plane affine curve C ⊂ ℂ² : π_1(ℂ²∖C) = ⟨g_1..g_d | g_i = β(g_i)⟩ over the braid monodromy β: π_1(ℂ∖Δ) → B_d of a generic (or nongeneric with extra relations) projection; adding the relation of the line at infinity gives π_1(ℙ²∖C̄).
as-functor: Invariant under isotopy of pairs and equisingular deformation.
why: generic linear projection: truth, vertical asymptotes add meridian relations
origin: native
compute: Certified root braids; Tietze simplification.
engines: Sage: AffinePlaneCurve_field.fundamental_group, AffinePlaneCurve_field.braid_monodromy, fundamental_group_arrangement (https://doc.sagemath.org/html/en/reference/curves/sage/schemes/curves/affine_curve.html)
formal: new (presentation from a fibration)
needs: algebraic-curves.plane-curve topological-manifolds.fundamental-group
test: Smooth degree d projective curve: ℤ/d. not: π_1 depends only on the degree (Zariski sextics with 6 cusps on or off a conic).
from: cap:curves.zariski-van-kampen

### algebraic-curves.automorphisms
kind: method
statement: Aut(C) for smooth projective geometrically integral C of genus g ≥ 2: finite, |Aut| ≤ 84(g−1) in char 0; g = 0: PGL_2 or form; g = 1: extension of a finite group by J(C)(k), the translations; isomorphism test.
as-functor: Group functor on Core.
why: g ≥ 2: truth of finiteness; char 0: truth, Hermitian curves exceed the bound
origin: native
compute: Function field automorphisms or canonical model.
engines: none
formal: new (from .canonical-map)
needs: algebraic-curves.canonical-map
test: Klein quartic: 168 = 84·2. not: Aut(ℙ¹) is finite.
from:  ; curve theory

### algebraic-curves.genus-two-endomorphisms
kind: decision
statement: C a smooth projective geometrically integral curve of genus 2 over a number field K, J its Jacobian, E = End(J_{K̄})⊗ℚ. J_{K̄} is simple iff E is a division algebra, and then E is ℚ, a real quadratic field, a quartic CM field, or an indefinite quaternion division algebra over ℚ. Otherwise J_{K̄} is isogenous to E_1×E_2 and E is a product of two fields, each ℚ or imaginary quadratic (E_1, E_2 not isogenous), or M_2 of one such field. Questions: is E a field; is End(J_{K̄}) = ℤ. For good primes 𝔭, E embeds in End(J̄_{𝔭,𝔽̄})⊗ℚ, which is known from the characteristic polynomial of Frobenius.
as-functor: Invariant of J up to isogeny over K̄; E is functorial for isogenies.
why: number field: over 𝔽_q the algebra is never ℚ, and quaternion algebras ramified at p and ∞ occur
origin: native
compute: decidable: upper bound for E from finitely many Frobenius polynomials, lower bound from endomorphisms found numerically and verified as correspondences; a search over good primes up to a bound B alone proves only the answers "field" and "ℤ" (Lombardo)
engines: Sage: HyperellipticJacobian_generic.{geometric_endomorphism_algebra_is_field, geometric_endomorphism_ring_is_ZZ} for K = ℚ (https://github.com/sagemath/sage/blob/10.9/src/sage/schemes/hyperelliptic_curves/jacobian_endomorphism_utils.py)
formal: new
needs: algebraic-curves.jacobian algebraic-curves.count-points algebraic-curves.hyperelliptic abelian-varieties.isogeny
test: y² = x^5+1 over ℚ: E = ℚ(ζ_5), a field. not: End(J_{ℚ̄}) = ℤ for that curve.
from: m:geometry:genus2_endomorphisms
