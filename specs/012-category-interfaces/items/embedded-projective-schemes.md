# embedded-projective-schemes: Projective schemes with chosen equations
objects: (R, grading, J) with ambient ℙ^n_R, a product ∏ℙ^{n_i}_R or a weighted ℙ(w_0..w_n)_R, homogeneous coordinates, and a (multi)homogeneous ideal J with chosen generators; X = V_+(J)
morphisms: R-morphisms of schemes X → Y
kind: chosen
paired-with: 037-schemes-over-ring; functor embedded-projective-schemes.forget-equations
equality: of subschemes: equality of saturated ideals; of morphisms: proportionality of representatives on overlaps; both decidable over effective fields
forgets-to: embedded-projective-schemes.forget-equations embedded-projective-schemes.homogeneous-ring
parallel-routes: Proj of the homogeneous ring against forget-equations: cell embedded-projective-schemes.proj-comparison (identity)


### embedded-projective-schemes.subscheme
kind: constructor
statement: J ↦ V_+(J) = Proj R[x_0..x_n]/J ⊂ ℙ^n_R; V_+(J) = V_+(J') iff J, J' have the same saturation by (x_0..x_n).
as-functor: Functor from homogeneous ideals (reverse inclusion) to closed subschemes; factors through saturated ideals bijectively.
why: none
origin: native
compute: Saturation by quotients.
engines: Sage: ProjectiveSpace_ring.subscheme (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/projective/projective_space.html); Oscar: variety, projective_scheme (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/Cycles.md); Macaulay2: variety (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Varieties/html/index.html)
formal: mathlib AlgebraicGeometry.Proj ; new for closed subschemes and saturation
needs: 036.proj 036.closed-subscheme
test: In ℙ¹: V_+(x_0²,x_0x_1) = V_+(x_0), a reduced point. not: homogeneous ideals ↔ subschemes bijectively.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.forget-equations
kind: functor
statement: X ↦ (X → Spec R), fully faithful onto schemes projective in ℙ^n_R.
as-functor: embedded-projective-schemes(R) → Schemes/Spec R.
why: none
origin: native
compute: Identity.
engines: none
formal: mathlib AlgebraicGeometry.Proj ; new for the functor
needs: embedded-projective-schemes.subscheme
test: ℙ¹ and the conic xz = y² have isomorphic images. not: isomorphic subschemes are projectively equivalent.
from:  ; category structure

### embedded-projective-schemes.homogeneous-ring
kind: functor
statement: X ↦ S(X) = R[x]/J^sat graded; for R a field S(X) ⊆ Γ_*(O_X) = ⊕_m H⁰(O_X(m)) with quotient H¹_𝔪(S(X)), so equality iff X → ℙ^n has all restriction maps H⁰(O_{ℙ^n}(m)) → H⁰(O_X(m)) onto.
as-functor: Contravariant for linear projections and inclusions; not a functor on all morphisms.
why: none
origin: native
compute: Gröbner bases.
engines: Oscar: homogeneous_coordinate_ring (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/ProjectiveSchemes.md)
formal: mathlib HomogeneousIdeal ; new for the saturation and the comparison with sections
needs: embedded-projective-schemes.subscheme
test: Rational quartic in ℙ³: Γ_* ≠ S(X). not: S(X) depends only on X as a scheme.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.proj-comparison
kind: cell
statement: embedded-projective-schemes.forget-equations = 036.proj∘embedded-projective-schemes.homogeneous-ring, identity components.
as-functor: Invertible 2-cell on the groupoid of projective equivalences.
why: none
origin: native
compute: Identity.
engines: none
formal: new (definitional)
needs: embedded-projective-schemes.homogeneous-ring embedded-projective-schemes.forget-equations
test: For the empty ideal: ℙ^n. not: Proj remembers the grading shift.
from:  ; category structure

### embedded-projective-schemes.points
kind: method
statement: X(K) = {[a_0:…:a_n] : f_j(a) = 0}, a ≠ 0, modulo K^×; normal form by the last (or first) nonzero coordinate 1; over a PID R X(R) = X(K) by primitive vectors; enumeration over finite fields, bounded height over number fields.
as-functor: Functor of field extensions; X(R) for general R by line bundles.
why: PID: truth, over ℤ[√−5] the point [2:1+√−5] has no unimodular coordinate vector; finite field, height: termination
origin: native
compute: Search with sieving.
engines: Sage: ProjectiveSpace_finite_field.rational_points, ProjectiveSpace_ring.points_of_bounded_height (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/projective/projective_space.html); Oscar: rational_points (https://github.com/oscar-system/Oscar.jl/blob/master/src/AlgebraicGeometry/Schemes/ProjectiveVariety/Objects/Methods.jl)
formal: mathlib Projectivization
needs: embedded-projective-schemes.subscheme 037.section
test: |ℙ²(𝔽_3)| = 13. not: [1:2] ≠ [2:4].
from: cap:schemes.projective-schemes

### embedded-projective-schemes.height
kind: method
statement: H(P) = ∏_v max|a_i|_v (normalized), h = log H, independent of coordinates; Northcott: finitely many points of bounded degree and height.
as-functor: Function on ℙ^n(K̄); h(φ(P)) = d·h(P)+O(1) for morphisms of degree d.
why: number field: product formula
origin: native
compute: Exact as a product of norms and real algebraic numbers.
engines: Sage: SchemeMorphism_point_projective_ring.global_height, SchemeMorphism_point_projective_ring.local_height (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/projective/projective_point.html)
formal: mathlib Projectivization.mulHeight, Projectivization.logHeight, Height.logHeight_smul_eq_logHeight, NumberField.finite_setOfPred_mulHeight₁_le (finitely many elements of K of bounded height) ; new for the absolute normalization of points and for Northcott on ℙ^n(K) and in bounded degree
needs: embedded-projective-schemes.points
test: h([1:2]) = log 2. not: h is invariant under PGL.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.morphism
kind: method
statement: X integral: rational maps X ⇢ ℙ^m by forms (g_0..g_m) of one degree d, not all in I(X); two tuples agree iff g_ig'_j−g_jg'_i ∈ I(X); domain of definition: union of the loci {some representative ≠ 0}; a morphism iff this domain is X; graph closure.
as-functor: Partial functor of composition (dominant maps); morphisms compose totally.
why: integral: truth, on a reducible X the relation g_ig'_j=g_jg'_i is not transitive (tuples vanishing on a component)
origin: native
compute: Syzygies give all representatives; base locus by saturation.
engines: Sage: SchemeMorphism_polynomial_projective_space, SchemeMorphism_polynomial_projective_space_field.indeterminacy_locus (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/projective/projective_morphism.html); Macaulay2: rationalMap (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Cremona/html/index.html)
formal: new (coordinates of a line bundle quotient)
needs: embedded-projective-schemes.subscheme algebraic-varieties.rational-map
test: [x:y:z] ↦ [yz:xz:xy] is undefined at 3 points. not: it is a morphism on ℙ².
from: cap:schemes.projective-schemes

### embedded-projective-schemes.hilbert-polynomial
kind: method
statement: HF_X(m) = dim(S/J)_m, HP_X polynomial with HF = HP for m ≫ 0; HP_X(m) = χ(O_X(m)); dim X = deg HP, degree = (dim X)!·leading coefficient, arithmetic genus (−1)^{dim}(HP(0)−1).
as-functor: Invariant of (X,O_X(1)); additive for exact sequences.
why: R a field: dimensions
origin: native
compute: Leading ideal of a Gröbner basis.
engines: Oscar: hilbert_polynomial, degree, arithmetic_genus (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/CommutativeAlgebra/affine_algebras.md); Macaulay2: hilbertPolynomial (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html); Sage: AlgebraicScheme_subscheme_projective.hilbert_polynomial (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/projective/projective_subscheme.html)
formal: lean-categories LeanCategories/AlgebraicGeometry/ProjectiveHilbertData.lean:58 (projectiveHilbertFunctionData, ProjectiveHilbertPolynomialData, projectiveDegreeValueData, for vanishing ideals over an algebraically closed field) ; new for general graded ideals, for existence, χ and the genus
needs: embedded-projective-schemes.homogeneous-ring quasicoherent-sheaves.cohomology
test: Plane curve of degree d: dm+1−(d−1)(d−2)/2. not: HP determines X up to isomorphism.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.affine-patches
kind: comparison
statement: X = ∪D_+(x_i)∩X with charts Spec of the degree-0 localization (x_i = 1), transitions x_j/x_i; for weighted spaces charts are quotients by μ_{w_i}.
as-functor: Restriction functor to embedded-affine-schemes for each i.
why: none
origin: native
compute: Dehomogenize.
engines: Sage: ToricVariety_field.affine_patch (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html); Oscar: affine_charts (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Schemes/CoveringsAndGluings.md)
formal: mathlib AlgebraicGeometry.Proj.basicOpen
needs: embedded-projective-schemes.subscheme embedded-affine-schemes.subscheme
test: x²+y² = z² at z = 1. not: ℙ(1,1,2) at the last coordinate is 𝔸².
from: cap:schemes.projective-schemes

### embedded-projective-schemes.segre
kind: functor
statement: ℙ^m×ℙ^n → ℙ^{mn+m+n}, [x],[y] ↦ [x_iy_j], closed immersion with ideal of 2×2 minors; products of embedded schemes, multigraded ideals, partial Hilbert functions, projections.
as-functor: Lax monoidal structure of ℙ on free modules: ℙ(V)×ℙ(W) → ℙ(V⊗W).
why: none
origin: native
compute: Elimination.
engines: Sage: ProductProjectiveSpaces_ring.segre_embedding, ProductProjectiveSpaces (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/product_projective/space.html)
formal: new (tensor of line bundle quotients)
needs: embedded-projective-schemes.subscheme 036.fibre-product
test: ℙ¹×ℙ¹ ≅ V(xw−yz) ⊂ ℙ³. not: ℙ¹×ℙ¹ ≅ ℙ².
from: cap:schemes.product-projective-schemes

### embedded-projective-schemes.product-points
kind: method
statement: Points, morphisms and subschemes of ∏ℙ^{n_i}: tuples of points; forms multihomogeneous; bounded height enumeration for the product height; maps X → ∏ℙ^{n_i} are tuples of maps.
as-functor: Limit description of points.
why: none
origin: derived embedded-projective-schemes.points embedded-projective-schemes.segre
compute: Componentwise.
engines: Sage: ProductProjectiveSpaces_ring (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/product_projective/space.html)
formal: mathlib Height.mulHeight_fun_prod_eq (the product height is the height of the tuple of products) ; new for the points, forms, enumeration and maps (product of points)
needs: embedded-projective-schemes.segre embedded-projective-schemes.points
test: |(ℙ¹×ℙ¹)(𝔽_2)| = 9. not: multidegree (1,0) forms define divisors ample on ℙ¹×ℙ¹.
from: cap:schemes.product-projective-schemes

### embedded-projective-schemes.veronese
kind: map
statement: v_d: ℙ^n → ℙ^{N}, N = C(n+d,d)−1, all monomials of degree d; closed immersion with v_d^*O(1) = O(d); corresponds to the Veronese subring S^{(d)}.
as-functor: Natural in V: ℙ(V) → ℙ(Sym^dV).
why: none
origin: native
compute: Monomials.
engines: Sage: ProjectiveSpace_ring.veronese_embedding (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/projective/projective_space.html)
formal: new (sections of O(d))
needs: embedded-projective-schemes.morphism
test: v_2(ℙ¹): conic. not: v_d is linear.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.weighted
kind: constructor
statement: ℙ(w_0..w_n)_R = Proj R[x_0..x_n], deg x_i = w_i > 0: points (a) ~ (λ^{w_i}a_i); quotient of ℙ^n by ∏μ_{w_i}; O(m) reflexive, for well-formed w (every n of the weights coprime) invertible iff lcm(w) | m; every ℙ(w) over a field is isomorphic to a well-formed one.
as-functor: Proj on weighted polynomial rings; contravariant for graded homomorphisms.
why: positive weights: truth, properness; well-formed: truth, on ℙ(1,2,2) ≅ ℙ² the sheaf O(1) is invertible though lcm = 2
origin: native
compute: Normal forms of points over finite fields by orbit enumeration.
engines: Sage: WeightedProjectiveSpace (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/weighted_projective/all.html); Oscar: weighted_projective_space (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/ToricVarieties/NormalToricVarieties.md)
formal: mathlib AlgebraicGeometry.Proj ; new for the quotient description and the sheaves O(m)
needs: 036.proj
test: ℙ(1,1,2) ≅ quadric cone xz = y² in ℙ³. not: ℙ(1,1,2) is smooth.
from: cap:schemes.weighted-projective-schemes

### embedded-projective-schemes.grassmannian
kind: constructor
statement: Gr(k,n)_R(T) = quotients O_T^n→Q with Q locally free of rank k, equivalently subbundles of rank n−k (their kernels); Q ↦ Λ^kQ is the Plücker embedding into ℙ(Λ^kO^n), line bundle quotients of Λ^kO^n, with quadratic relations; Schubert cells; flag varieties as chains of quotients.
as-functor: Representable functor; GL_n-equivariant.
why: none
origin: native
compute: Plücker coordinates; Schubert calculus in the Chow ring.
engines: Oscar: grassmann_pluecker_ideal, abstract_grassmannian (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/AlgebraicGeometry/Miscellaneous/miscellaneous.md); Macaulay2: Grassmannian (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/index.html); Macaulay2: schubertCycle (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Schubert2/html/index.html)
formal: mathlib Module.Grassmannian (over a ring) ; new for the scheme and the Plücker embedding
needs: embedded-projective-schemes.subscheme divisors-line-bundles.chow-ring
test: Gr(2,4) is a quadric in ℙ⁵; |Gr(2,4)(𝔽_2)| = 35. not: Gr(2,4) ≅ ℙ⁴.
from:  ; Schubert2

### embedded-projective-schemes.hyperplane-sections
kind: method
statement: Linear subspaces through given points, joins, sections X∩H, projection from a point or subspace, dual variety, tangent hyperplanes, Chow form of X.
as-functor: PGL-equivariant operations on closed subschemes.
why: none
origin: native
compute: Linear algebra and elimination.
engines: Macaulay2: dualVariety, chowEquations (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Resultants/html/index.html)
formal: new (.morphism and .subscheme)
needs: embedded-projective-schemes.morphism embedded-projective-schemes.subscheme
test: The dual of a smooth conic is a smooth conic (char ≠ 2). not: the dual of the dual is X in all characteristics.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.projective-equivalence
kind: decision
statement: X, X' ⊂ ℙ^n are projectively equivalent iff g(X) = X' for some g ∈ PGL_{n+1}(K); a unique g carries n+2 points in general position to n+2 others.
as-functor: Isomorphism in the groupoid with morphisms PGL.
why: none
origin: native
compute: Solve polynomial system in the entries of g; closed formula for points.
engines: Sage: ProjectiveSpace_ring.point_transformation_matrix, ProjectiveSpace_ring.is_linearly_independent (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/projective/projective_space.html)
formal: mathlib Projectivization (the space) ; new for the action on subschemes
needs: embedded-projective-schemes.points
test: All smooth conics over ℂ are equivalent. not: all smooth cubic curves over ℂ are.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.point-count
kind: method
statement: |X(𝔽_{q^r})| and Z(X,t) = exp(Σ|X(𝔽_{q^r})|t^r/r) ∈ ℚ(t) (Dwork); for X smooth projective of dimension d: factorization ∏P_i^{(−1)^{i+1}}, functional equation, |roots| = q^{−i/2} (Deligne).
as-functor: X ↦ Z(X,t) multiplicative for disjoint unions of a closed subscheme and its complement.
why: finite field: counts; smooth projective: truth of purity (nodal cubic fails)
origin: native
compute: Enumeration up to a bound on degree; p-adic cohomology.
engines: Sage: ToricVariety_field.count_points, Scheme.zeta_function, Scheme.zeta_series (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/toric/variety.html)
formal: new (statement; Dwork's theorem as input)
needs: embedded-projective-schemes.points 036.closed-points
test: Z(ℙ¹,t) = 1/((1−t)(1−qt)). not: Z(X,t) is a polynomial.
from: cap:schemes.projective-schemes

### embedded-projective-schemes.containing-locus
kind: method
statement: k a field, S=k[x_0,…,x_n], r≤n, degrees d_1,…,d_r≤d. For a regular sequence g_1,…,g_r with deg g_i=d_i, the hypersurfaces F=0 of degree d that contain the complete intersection g_1=…=g_r=0 are those with F=Σg_ih_i, deg h_i=d−d_i. The derivative of (g,h)↦Σg_ih_i at (g,h) has image (g_1,…,g_r,h_1,…,h_r)_d. So in characteristic 0 the closure of the set of such F has dimension dim (g_1,…,g_r,h_1,…,h_r)_d for general (g,h), and its codimension in S_d is dim(S/(g_1,…,g_r,h_1,…,h_r))_d.
as-functor: equivariant for GL_{n+1}(k).
why: r≤n: then the ideal (g_1,…,g_r) is saturated; characteristic 0: then the map onto its image is generically smooth; general (g,h): the rank of the derivative is lower semicontinuous.
origin: derived embedded-projective-schemes.subscheme
compute: the Hilbert function of S/(g,h) in degree d, by linear algebra or a Gröbner basis
engines: Macaulay2: hilbertFunction (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/_hilbert__Function.html)
formal: new MvPolynomial, Ideal.span
needs: embedded-projective-schemes.subscheme embedded-projective-schemes.hilbert-polynomial
test: surfaces of degree d≥4 in ℙ³ that contain a line have codimension d−3, so 1 for quartics. not: a general quartic surface contains a line.
from: ; lean-categories #243
