# weierstrass-curves: Weierstrass equations
objects: (R; a_1,a_2,a_3,a_4,a_6) with R a commutative ring: E: y²+a_1xy+a_3y = x³+a_2x²+a_4x+a_6; elliptic iff Δ ∈ R^×
morphisms: changes of variables (u,r,s,t), u ∈ R^×, x = u²x'+r, y = u³y'+su²x'+t; a groupoid for fixed R
kind: chosen
paired-with: elliptic-curves; functor weierstrass-curves.to-elliptic-curves
equality: of coefficient tuples; isomorphism by change of variables, decidable over effective fields through j and twists
forgets-to: weierstrass-curves.to-elliptic-curves weierstrass-curves.coefficients
parallel-routes: base change of equations against base change of curves: cell weierstrass-curves.base-change-comparison


### weierstrass-curves.curve
kind: constructor
statement: Constructor from (a_1..a_6); short form (A,B) if 6 ∈ R^×; from j ∈ K: curve with given j; from a plane cubic with a rational flex or any smooth cubic with point.
as-functor: Representing object: Weierstrass data on R = Hom(ℤ[a_1,…,a_6],R).
why: none
origin: native
compute: Immediate.
engines: Sage: EllipticCurve_generic, EllipticCurve_from_j (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/homset.html); PARI: ellinit, ellfromj (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html); Hecke: elliptic_curve (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/elliptic_curves/basics.md)
formal: mathlib WeierstrassCurve, WeierstrassCurve.exists_variableChange_isShortNF (short form), WeierstrassCurve.ofJ, WeierstrassCurve.ofJ_j (given j) ; new for the constructor from a plane cubic
needs: 022.polynomial-ring
test: (0,−1,1,−10,−20): 11a1. not: j determines the equation.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### weierstrass-curves.coefficients
kind: functor
statement: E ↦ (a_i) ∈ R⁵; b_2, b_4, b_6, b_8, c_4, c_6, Δ, j = c_4³/Δ; relations 4b_8 = b_2b_6−b_4², 1728Δ = c_4³−c_6².
as-functor: Weight-graded invariants: c_4 = u⁴c_4', Δ = u^{12}Δ' under weierstrass-curves.change; j invariant.
why: none
origin: native
compute: Polynomial formulas.
engines: Sage: EllipticCurve_generic.b_invariants, EllipticCurve_generic.c_invariants, EllipticCurve_generic.discriminant, EllipticCurve_generic.j_invariant (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_generic.html); PARI: ellj (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.b₂, WeierstrassCurve.c₄, WeierstrassCurve.Δ, WeierstrassCurve.j (Δ a unit), WeierstrassCurve.b_relation, WeierstrassCurve.c_relation
needs: weierstrass-curves.curve
test: y² = x³−x: Δ = 64, j = 1728. not: Δ is an isomorphism invariant.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### weierstrass-curves.change
kind: method
statement: (u,r,s,t)·E; group structure of such tuples; isomorphisms E → E' over a field K correspond to them; Aut(E) over K̄: μ_2, μ_4 (j = 1728), μ_6 (j = 0) for char ≠ 2,3; order 12 in char 3, 24 in char 2 at j = 0; twists classified by H¹(K,Aut).
as-functor: Action groupoid.
why: none
origin: native
compute: char ≠ 2,3: solve for u from c_4, c_6, then r,s,t; char 2,3: solve the polynomial system for (u,r,s,t) directly.
engines: Sage: EllipticCurve_generic.isomorphism_to, EllipticCurve_generic.automorphisms, EllipticCurve_field.quadratic_twist (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_generic.html); PARI: ellchangecurve, ellisisom, elltwist (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.VariableChange (group with action), WeierstrassCurve.variableChange_j, WeierstrassCurve.exists_variableChange_of_j_eq (separably closed field) ; new for Aut(E), twists and the comparison with isomorphisms of curves
needs: weierstrass-curves.coefficients
test: y² = x³+x and y² = x³+4x are isomorphic over ℚ(√2). not: same j implies isomorphic over ℚ.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### weierstrass-curves.to-elliptic-curves
kind: functor
statement: (E, Δ ∈ R^×) ↦ (projective closure in ℙ²_R, point at infinity O).
as-functor: Functor from the groupoid of elliptic equations to elliptic curves over R; fully faithful on isomorphisms; essentially surjective if Pic R = 0, in particular over fields.
why: Pic R = 0: truth, ω_{E/R} may be a nontrivial line bundle
origin: native
compute: Homogenize.
engines: none
formal: mathlib WeierstrassCurve.Projective (only the equation in projective coordinates) ; new for the closed subscheme of ℙ²_R with its section and the functor
needs: weierstrass-curves.change elliptic-curves.elliptic-curve
test: Over ℚ every pointed genus 1 curve arises. not: singular equations map to elliptic curves.
from:  ; category structure

### weierstrass-curves.base-change-comparison
kind: cell
statement: For φ: R → R': (φ(a_i)) defines E×_RR', compatibly with weierstrass-curves.to-elliptic-curves and weierstrass-curves.change.
as-functor: Invertible cell.
why: none
origin: native
compute: Apply φ.
engines: Sage: EllipticCurve_generic.base_extend (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_generic.html)
formal: mathlib WeierstrassCurve.map, WeierstrassCurve.map_variableChange, WeierstrassCurve.Affine.Point.map ; new for the comparison with the fibre product of schemes
needs: weierstrass-curves.to-elliptic-curves 037.base-change
test: Reduction mod 7 of y² = x³−x. not: Δ(E) unit iff Δ(E') unit.
from:  ; category structure

### weierstrass-curves.points
kind: method
statement: E(K) = affine solutions ∪ {O}, K a field, with chord-tangent law: P+Q+R = O iff collinear; negation (x,−y−a_1x−a_3); scalar multiples, order; formal group law and parameter z = −x/y; for nonsingular points of singular E: 𝔾_a, 𝔾_m or its twist.
as-functor: Functor K ↦ E(K) to abelian groups (nonsingular locus).
why: none
origin: native
compute: Rational formulas.
engines: Sage: EllipticCurve_generic.formal_group (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_generic.html); PARI: elladd, ellmul, ellneg, ellorder, ellformalw, ellformallog (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.Affine.Point, WeierstrassCurve.Affine.Point.instAddCommGroup (nonsingular points over a field) ; new for the formal group law and the singular cases 𝔾_a, 𝔾_m
needs: weierstrass-curves.curve
test: On y² = x³+1: (2,3) has order 6. not: (x,y) ↦ (x,−y) is negation for a_1 ≠ 0.
from: cap:elliptic.point-group-law cap:arithmetic-curves.elliptic-curve-arithmetic

### weierstrass-curves.division-polynomials
kind: method
statement: ψ_n ∈ ℤ[a_i][x,y] modulo the equation, with [n]P = (φ_n/ψ_n²,ω_n/ψ_n³); roots of ψ_n = affine n-torsion points; deg ψ_n² = n²−1 with leading coefficient n²; E[n] ≅ (ℤ/n)² over K̄ for char ∤ n; division points and division field K(E[n]).
as-functor: Endomorphism [n] in coordinates.
why: char ∤ n: truth, supersingular E[p](K̄) = 0
origin: native
compute: Recurrences; factorization.
engines: Sage: EllipticCurve_generic.division_polynomial, EllipticCurve_field.division_field (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_generic.html); PARI: elldivpol, ellisdivisible (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.ψ, WeierstrassCurve.φ, WeierstrassCurve.Φ, WeierstrassCurve.natDegree_ΨSq, WeierstrassCurve.leadingCoeff_ΨSq (degree n²−1, coefficient n²) ; new for ω_n, the formula for [n]P, the torsion points and E[n] ≅ (ℤ/n)²
needs: weierstrass-curves.points
test: ψ_2² = 4x³+b_2x²+2b_4x+b_6. not: deg ψ_3 = 3.
from: cap:arithmetic-curves.elliptic-curve-arithmetic

### weierstrass-curves.integral-model
kind: method
statement: Over K = Frac R, R a discrete valuation ring: minimal equation (v(Δ) minimal among integral equations); over a Dedekind R: minimal discriminant ideal, global minimal equation iff the Weierstrass class in Cl(R) is trivial; over ℤ unique reduced (a_1,a_3 ∈ {0,1}, a_2 ∈ {−1,0,1}).
as-functor: Reflection of the isomorphism class to a normal form over ℤ.
why: class group: truth, obstruction over number fields; over ℤ always exists
origin: native
compute: Tate; Laska–Kraus–Connell.
engines: Sage: EllipticCurve_rational_field.minimal_model, EllipticCurve_number_field.global_minimal_model (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html); PARI: ellminimalmodel, ellintegralmodel (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.IsMinimal (discrete valuation rings) ; new for the global model
needs: weierstrass-curves.change dedekind-domains.class-group
test: y² = x³+64 is nonminimal at 2 and isomorphic to y² = x³+1. not: v(Δ) ≥ 12 implies nonminimal (type I_12).
from: cap:elliptic.global-minimal-model

### weierstrass-curves.reduction
kind: method
statement: Tate's algorithm over a discrete valuation ring with perfect residue field: Kodaira type I_n,II,III,IV,I_n^*,IV^*,III^*,II^*, Tamagawa number c_p, conductor exponent f = v(Δ_min)−m+1 (Ogg), good / split, nonsplit multiplicative / additive reduction; E_0(K) → Ẽ_ns(k).
as-functor: Invariant of E/K; compatible with unramified base change.
why: perfect residue field: truth, additional types occur otherwise
origin: native
compute: Tate's algorithm.
engines: Sage: EllipticCurveLocalData (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_local_data.html); PARI: elllocalred, ellglobalred (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html); Hecke: kodaira_symbol (https://github.com/thofma/Hecke.jl/blob/master/src/EllCrv/LocalData.jl)
formal: mathlib WeierstrassCurve.IsMinimal, WeierstrassCurve.exists_isMinimal, WeierstrassCurve.HasGoodReduction, WeierstrassCurve.HasMultiplicativeReduction, WeierstrassCurve.HasSplitMultiplicativeReduction, WeierstrassCurve.HasAdditiveReduction ; new for Tate's algorithm, Kodaira type, Tamagawa number, conductor exponent and the map on points
needs: weierstrass-curves.integral-model
test: 11a1 at 11: I_5, c = 5, f = 1. not: potentially good implies good.
from: cap:elliptic.local-reduction cap:arithmetic-curves.elliptic-curve-local-arithmetic

### weierstrass-curves.conductor
kind: method
statement: N(E/K) = ∏𝔭^{f_𝔭}; f = 0 good, 1 multiplicative, 2+δ additive, δ = 0 for residue characteristic ≥ 5; over ℚ N ≤ bound v_2 ≤ 8, v_3 ≤ 5; isogeny invariant.
as-functor: Function on isogeny classes.
why: number field: finiteness of bad primes
origin: derived weierstrass-curves.reduction
compute: Factor Δ_min; Tate at each prime.
engines: Sage: EllipticCurve_rational_field.conductor (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html); PARI: ellglobalred (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html); Hecke: conductor (https://github.com/thofma/Hecke.jl/blob/master/docs/src/manual/number_fields/class_fields.md)
formal: new (.reduction)
needs: weierstrass-curves.reduction
test: y² = x³−x: N = 32. not: N = rad Δ_min.
from: cap:elliptic.conductor

### weierstrass-curves.finite-field-points
kind: method
statement: E over 𝔽_q: |E(𝔽_q)| = q+1−a, |a| ≤ 2√q; group ≅ ℤ/m×ℤ/n, m | n, m | q−1; generators; supersingular iff p | a; Frobenius T²−aT+q; zeta function; discrete logarithms; curves with given order by CM.
as-functor: Functor E ↦ E(𝔽_q); isogenous iff equal a (Tate).
why: finite field: truth
origin: native
compute: Schoof–Elkies–Atkin; baby-step giant-step; Weil pairing for structure.
engines: PARI: ellcard, ellgroup, ellap, ellissupersingular, elllog (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html); Sage: EllipticCurve_finite_field.cardinality, EllipticCurve_finite_field.abelian_group, EllipticCurve_finite_field.trace_of_frobenius (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_finite_field.html)
formal: new (Hasse bound as theorem)
needs: weierstrass-curves.points
test: y² = x³+x+1 over 𝔽_5 has 9 points. not: E(𝔽_q) is always cyclic.
from: cap:elliptic.finite-field-point-count

### weierstrass-curves.search-points
kind: method
statement: All P ∈ E(K), K a number field, with naive height ≤ B (finite); integral points and S-integral points (Siegel: finite); saturation of a given subgroup; upper bounds on the difference h_naive−ĥ.
as-functor: Filtered family of finite sets exhausting E(K).
why: number field, bound: truth of finiteness
origin: native
compute: Quadratic sieving; elliptic logarithms with lattice reduction for integral points.
engines: Sage: EllipticCurve_rational_field.point_search, EllipticCurve_rational_field.integral_points, EllipticCurve_rational_field.S_integral_points, EllipticCurve_rational_field.saturation (https://doc.sagemath.org/html/en/reference/arithmetic_curves/sage/schemes/elliptic_curves/ell_rational_field.html); PARI: ellratpoints (https://pari.math.u-bordeaux.fr/dochtml/html/Elliptic_curves.html)
formal: mathlib WeierstrassCurve.Affine.finite_naiveHeight_le (finiteness for bounded naive height), NumberField.finite_setOfPred_logHeight₁_le ; new for the search, integral points, saturation and the difference with the canonical height
needs: weierstrass-curves.points embedded-projective-schemes.height
test: y² = x³−2: integral points (3,±5). not: E(ℚ) is finite for every E.
from: cap:elliptic.bounded-rational-points cap:elliptic.mordell-weil-point-search
