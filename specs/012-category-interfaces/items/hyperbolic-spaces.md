# hyperbolic-spaces: Hyperbolic spaces, geodesics and isometries
objects: (V,q,C): V a real vector space of dimension n+1, q a symmetric bilinear form of signature (n,1), C one of the two components of {x : q(x,x) < 0}; H(V) = {x ∈ C : q(x,x) = −1}. Forms of signature (1,n) enter through −q
morphisms: linear isometries V → V' (injective) carrying C into C'; they induce totally geodesic embeddings
kind: chosen
paired-with: the abstract Riemannian manifold H^n; models in coordinates hyperbolic-spaces.models
equality: of points as vectors; projectively as rays in C; numerically only up to interval bounds
forgets-to: hyperbolic-spaces.to-riemannian
parallel-routes: distance from q against length metric of the induced Riemannian metric: equal, hyperbolic-spaces.to-riemannian


### hyperbolic-spaces.hyperboloid
kind: constructor
statement: H(V) with T_xH = x^⊥, positive definite under q; d(x,y) = arcosh(−q(x,y)); projectivization H(V) → ℙ(V) injective with image {[x] : q(x,x) < 0}. For V = L⊗ℝ, L a lattice of signature (n,1), points in L⊗ℚ are exact up to one square root.
as-functor: Functor from pointed-cone Lorentzian spaces to metric spaces, embeddings to isometric embeddings.
why: signature (n,1): truth, for (n−1,2) the restriction to x^⊥ is indefinite
origin: native
compute: Store x up to positive scalar, compare q(x,y)²/(q(x,x)q(y,y)) exactly.
engines: Sage: HyperbolicModelHM (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_model.html); Sage: HyperbolicSpace (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_interface.html)
formal: lean-categories LeanCategories.Lattices.Valued.positiveCone, LeanCategories.Lattices.Valued.positiveCone.upper, LeanCategories.Lattices.Valued.mul_self_le_associated_sq (cone of −q, its sheets, reversed Cauchy–Schwarz) ; new for H(V), its tangent spaces and the metric
needs: 031.formed quadratic-spaces.signature
test: n = 1: x = (sinh s,cosh s), d = |s−s'|. not: d(x,y) = √(q(x−y,x−y)).
from: cap:hyperbolic-geometry.hyperbolic-models-and-points ; spec 006 hyperbolic space of a reflection group

### hyperbolic-spaces.to-riemannian
kind: functor
statement: H(V) with g_x = q|_{x^⊥}: complete, simply connected, dimension n, constant sectional curvature −1 for n ≥ 2; geodesic distance = arcosh(−q(x,y)).
as-functor: Faithful functor to Riemannian manifolds with isometric immersions; image on morphisms = totally geodesic ones.
why: none
origin: native
compute: Restrict the Gram matrix to a basis of x^⊥.
engines: Sage: HyperbolicPlane (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_interface.html); Sage: Manifold (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/manifold.html)
formal: new (constant curvature metric)
needs: hyperbolic-spaces.hyperboloid riemannian-manifolds.metric riemannian-manifolds.curvature
test: Upper half plane metric (dx²+dy²)/y². not: H² embeds isometrically and smoothly in 𝔼³ as a complete surface.
from: cap:hyperbolic-geometry.hyperbolic-models-and-points

### hyperbolic-spaces.models
kind: comparison
statement: For q = Σ_{i≤n}x_i²−x_0²: Klein k = x/x_0 in the unit ball; Poincaré ball b = x/(1+x_0), k = 2b/(1+|b|²); upper half space {(y,t): t > 0} from the ball by inversion; n = 2: disc w ↦ i(1+w)/(1−w) ∈ ℍ is one Cayley map. Geodesics: chords; circles orthogonal to the boundary.
as-functor: Isomorphisms of Riemannian manifolds between the models; Poincaré models conformal, Klein and hyperboloid models not.
why: none
origin: native
compute: Rational maps in both directions, square root from Klein to hyperboloid.
engines: Sage: HyperbolicModelUHP, HyperbolicModelPD, HyperbolicModelKM, HyperbolicModelHM (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_model.html); Sage: HyperbolicModelCoercion (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_coercion.html); Sage: HyperbolicPoint.to_model (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_point.html)
formal: mathlib UpperHalfPlane (n = 2), Complex.UnitDisc (the set, without a metric) ; new for the Klein and ball models, all n, and the comparison maps
needs: hyperbolic-spaces.hyperboloid
test: Centre 0 of the disc ↦ i. not: Klein angles equal hyperbolic angles.
from: cap:hyperbolic-geometry.hyperbolic-models-and-points

### hyperbolic-spaces.distance
kind: method
statement: d(x,y) = arcosh(−q(x,y)); ℍ: cosh d = 1+|z−w|²/(2 Im z Im w); disc: cosh d = 1+2|z−w|²/((1−|z|²)(1−|w|²)). d ≥ 0, triangle inequality, unique geodesic; δ-hyperbolic with one constant for all n; CAT(−1).
as-functor: Invariant under isometries; full invariant of pairs of points.
why: none
origin: native
compute: Compare cosh d algebraically; numerical arcosh.
engines: Sage: HyperbolicModel.dist (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_model.html); Sage: HyperbolicPlane (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_interface.html)
formal: mathlib UpperHalfPlane.cosh_dist, UpperHalfPlane.dist_eq, UpperHalfPlane.instMetricSpace (n = 2, half plane) ; new for the disc, dimension n, unique geodesics, δ-hyperbolicity and CAT(−1)
needs: hyperbolic-spaces.hyperboloid hyperbolic-spaces.models 083.metric-space
test: d(i,2i) = log 2. not: d is a rational function of coordinates.
from: cap:hyperbolic-geometry.hyperbolic-models-and-points

### hyperbolic-spaces.boundary
kind: functor
statement: ∂H(V) = isotropic rays in the closure of C ≅ S^{n−1}; H∪∂H a closed ball; ideal points of ℍ: ℝ∪{∞}. For L⊗ℚ: cusps = rational isotropic lines. Conformal structure on ∂H.
as-functor: Functor: Isom(H^n) acts faithfully on ∂H for n ≥ 2, with image the Möbius group; for n ≥ 3 that is all conformal and anticonformal diffeomorphisms of S^{n−1}.
why: n ≥ 3: truth of the last clause, every diffeomorphism of S¹ is conformal
origin: native
compute: Isotropic vectors, exact over the field of coordinates.
engines: Sage: HyperbolicPoint.is_boundary (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_point.html); Sage: HyperbolicModel.boundary_point_in_model, HyperbolicModel.bdry_point_test (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_model.html)
formal: new
needs: hyperbolic-spaces.hyperboloid quadratic-spaces.isotropic
test: n = 2: x²+y² = z² with rational points ↔ ℙ¹(ℚ). not: every rational Lorentzian space has rational boundary points (n = 2, x²+y²−3z²).
from: cap:hyperbolic-geometry.hyperbolic-models-and-points

### hyperbolic-spaces.geodesic
kind: constructor
statement: Two distinct points p, q ∈ H∪∂H span a hyperbolic plane W ⊂ V; geodesic = H∩W with two endpoints in ∂H; unit speed γ(s) = x cosh s+v sinh s, v ∈ x^⊥, q(v,v) = 1. Data: unoriented segment, ray or line, oriented by order. For n = 2 lines ↔ positive vectors up to nonzero scalars, i.e. unit normals up to sign.
as-functor: Isometries send lines to lines and preserve parameters up to shift and sign.
why: none
origin: native
compute: Span; ideal endpoints by a quadratic equation.
engines: Sage: HyperbolicGeodesic, HyperbolicGeodesic.ideal_endpoints, HyperbolicGeodesic.complete, HyperbolicGeodesic.length (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_geodesic.html); Sage: HyperbolicModel.get_geodesic (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_model.html)
formal: new (intersection with a hyperbolic plane)
needs: hyperbolic-spaces.boundary hyperbolic-spaces.distance
test: Through i and 1+i: circle centre ½, radius √5/2. not: three points always lie on one geodesic.
from: cap:hyperbolic-geometry.hyperbolic-geodesics

### hyperbolic-spaces.geodesic-pairs
kind: method
statement: Two distinct lines in H²: intersect, asymptotically parallel (one common ideal end), or ultraparallel (common perpendicular, unique), according to |q(a,b)| < 1, = 1, > 1 for unit normals a, b; cos of the angle = |q(a,b)|, cosh of the distance = |q(a,b)|. Midpoint (x+y)/|x+y|; perpendicular bisector (x−y)^⊥∩H.
as-functor: Invariants of pairs; complete up to isometry in H².
why: n = 2: trichotomy by one number; in H^n, n ≥ 3 skew lines also have two parameters
origin: native
compute: Exact sign of q(a,b)²−q(a,a)q(b,b).
engines: Sage: HyperbolicGeodesic.intersection, HyperbolicGeodesic.is_asymptotically_parallel, HyperbolicGeodesic.is_ultra_parallel, HyperbolicGeodesicUHP.common_perpendicular, HyperbolicGeodesic.midpoint, HyperbolicGeodesic.perpendicular_bisector, HyperbolicGeodesic.angle (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_geodesic.html)
formal: new (position of two hyperplanes)
needs: hyperbolic-spaces.geodesic
test: Re z = 0 and Re z = 1: common end ∞. not: asymptotically parallel lines have a common perpendicular.
from: cap:hyperbolic-geometry.hyperbolic-geodesics

### hyperbolic-spaces.isometry-group
kind: method
statement: Isom H(V) = O(V,q)_C = isometries preserving C ≅ PO(n,1); orientation preserving part SO^+(n,1) connected. n = 2: PGL_2(ℝ), with SL_2(ℝ) by z ↦ (az+b)/(cz+d) and det −1 by z̄; n = 3: PSL_2(ℂ)⋊⟨conjugation⟩. Action transitive on frames, stabilizer of a point O(n).
as-functor: Functor on isomorphisms; Isom ≅ Aut in the category.
why: none
origin: native
compute: Matrices over the coordinate field; Sym² of a 2×2 matrix gives the 3×3 one.
engines: Sage: HyperbolicIsometry, HyperbolicIsometry.matrix, HyperbolicIsometry.preserves_orientation, HyperbolicIsometry.to_model (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_isometry.html); Sage: HyperbolicModel.get_isometry (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_model.html)
formal: mathlib Matrix.SpecialLinearGroup (the groups for n = 2, 3) ; new for O(n,1) and the identifications
needs: hyperbolic-spaces.hyperboloid hyperbolic-spaces.models matrix-groups.isometry-groups
test: z ↦ z+1 is unipotent of index 3 in SO(2,1). not: −1 ∈ O(V) acts on H(V).
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-spaces.classification
kind: decision
statement: g ≠ id: elliptic: fixes a point of H; parabolic: no fixed point in H, exactly one in ∂H; hyperbolic (loxodromic): no fixed point in H, exactly two in ∂H, acts on the axis by translation. n = 2, det 1: |tr| < 2, = 2, > 2. n = 2, orientation reversing: reflection or glide reflection. n = 3: tr² ∈ [0,4), = 4, else.
as-functor: Conjugacy invariant; exhaustive and exclusive.
why: none
origin: native
compute: Exact comparison of the trace, or eigenvectors of g in V.
engines: Sage: HyperbolicIsometry.classification (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_isometry.html)
formal: mathlib Matrix.IsParabolic, Matrix.IsElliptic, Matrix.IsHyperbolic (2×2 matrices) ; new for fixed points and higher dimension
needs: hyperbolic-spaces.isometry-group hyperbolic-spaces.boundary
test: S elliptic, T parabolic, [[2,1],[1,1]] hyperbolic. not: finite order isometries can be parabolic.
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-spaces.translation-length
kind: method
statement: ℓ(g) = inf_{x∈H} d(x,gx); attained iff g is not parabolic; ℓ = 0 for elliptic and parabolic g; hyperbolic: ℓ = log of spectral radius of g on V. n = 2: |tr| = 2 cosh(ℓ/2); axis = line of the two boundary fixed points; attracting and repelling fixed point; fixed point set H∩V^g.
as-functor: Conjugacy invariant, ℓ(g^m) = |m|ℓ(g).
why: hyperbolic: axis exists; attracting point needs ℓ > 0
origin: native
compute: Eigenvectors for λ^{±1}.
engines: Sage: HyperbolicIsometry.translation_length, HyperbolicIsometry.axis, HyperbolicIsometry.fixed_point_set, HyperbolicIsometry.attracting_fixed_point, HyperbolicIsometry.repelling_fixed_point (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_isometry.html)
formal: new (displacement function; mathlib has the types Matrix.IsElliptic, Matrix.IsParabolic, Matrix.IsHyperbolic for 2×2 matrices)
needs: hyperbolic-spaces.classification hyperbolic-spaces.geodesic
test: diag(2,½): ℓ = 2 log 2, axis from 0 to ∞. not: ℓ(gh) = ℓ(g)+ℓ(h).
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-spaces.isometry-from-data
kind: constructor
statement: n = 2: (r,a) ∈ ∂H², r ≠ a: orientation-preserving hyperbolic isometries with repelling r and attracting a form one family indexed by ℓ > 0; one member needs ℓ. Three distinct boundary points to three distinct boundary points: unique element of PGL_2(ℝ). Frame to frame: unique isometry for all n.
as-functor: Torsor statements: ordered triples in ∂H² are a torsor under PGL_2(ℝ); orthonormal frames under O(V)_C.
why: n = 2 for triples; n = 3 with PSL_2(ℂ) on ℙ¹(ℂ)
origin: native
compute: Conjugate diag(λ,1) by the matrix with columns the fixed points.
engines: Sage: HyperbolicModel.isometry_from_fixed_points (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_model.html)
formal: new (simple transitivity on frames)
needs: hyperbolic-spaces.translation-length
test: 0,1,∞ ↦ 1,∞,0: z ↦ 1/(1−z). not: two boundary points determine a unique isometry exchanging them.
from: cap:hyperbolic-geometry.hyperbolic-isometries

### hyperbolic-spaces.reflection
kind: method
statement: r ∈ V, q(r,r) > 0: s_r(x) = x−2q(x,r)/q(r,r)·r fixes the hyperplane r^⊥∩H; in H: point involution about x: −id on x^⊥, +1 on x; reflection in a geodesic. Reflections generate Isom H(V), at most n+1 factors.
as-functor: gs_rg^{−1} = s_{gr}.
why: q(r,r) > 0: truth, for q(r,r) < 0, −s_r is the point involution
origin: native
compute: Matrix of s_r.
engines: Sage: HyperbolicGeodesic.reflection_involution (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_geodesic.html); Sage: HyperbolicPoint.symmetry_involution (https://doc.sagemath.org/html/en/reference/hyperbolic_geometry/sage/geometry/hyperbolic_space/hyperbolic_point.html)
formal: lean-categories LeanCategories.Lattices.Valued.reflectIn, LeanCategories.Lattices.Valued.reflectIn_apply, LeanCategories.Lattices.Valued.reflectIn_mem_positiveConeStabilizer ; new for point involutions and for generation of Isom H(V) by at most n+1 reflections
needs: hyperbolic-spaces.isometry-group 031.pairing
test: z ↦ −z̄: reflection in the imaginary axis. not: the product of two reflections is always elliptic.
from: cap:hyperbolic-geometry.hyperbolic-isometries ; spec 006 reflections

### hyperbolic-spaces.horospheres
kind: method
statement: For isotropic e ∈ ∂C: Busemann function b_e(x) = log(−q(x,e)); horospheres {b_e = c}, flat of dimension n−1; stabilizer of e = (similarities), unipotent radical ≅ e^⊥/e acting by translations. Scaling e shifts b_e.
as-functor: b_{ge}(gx) = b_e(x).
why: e isotropic: definition
origin: native
compute: Linear form x ↦ q(x,e).
engines: SnapPy: cusp_neighborhood (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/manifold.pyx)
formal: new (Busemann function)
needs: hyperbolic-spaces.boundary hyperbolic-spaces.isometry-group
test: ℍ, e = ∞: horizontal lines Im z = c. not: horospheres are totally geodesic.
from: cap:hyperbolic-geometry.hyperbolic-models-and-points ; spec 006 cusps

### hyperbolic-spaces.polyhedra
kind: method
statement: P = ∩{x ∈ H : q(x,r_i) ≤ 0}, r_i of norm 1, locally finite; Gram matrix (q(r_i,r_j)); for acute-angled P (q(r_i,r_j) ≤ 0 for i≠j) faces and ideal vertices are read from the positive definite and parabolic principal submatrices (Vinberg); for finitely many r_i, n ≥ 2 and P with interior, finite volume iff P is the hull of finitely many points of H∪∂H. n = 2: area = (m−2)π−Σθ_i. n even: vol(P) by χ of dihedral angles (Gauss–Bonnet); n = 3: Lobachevsky function; ideal tetrahedron volume Λ(α)+Λ(β)+Λ(γ).
as-functor: Invariant under isometries; Gram matrix determines P up to isometry if it has rank n+1.
why: finitely many faces: algorithm; acute-angled: without it a positive definite principal submatrix need not belong to a face
origin: native
compute: Vertex enumeration in the cone over P.
engines: SnapPy: DirichletDomain, volume (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/dirichlet.pyx); Oscar: vinberg_algorithm (https://github.com/oscar-system/Oscar.jl/blob/master/docs/src/NumberTheory/vinberg.md)
formal: new (hyperbolic polyhedra)
needs: hyperbolic-spaces.geodesic-pairs rational-cones.dual
test: Ideal triangle: area π; regular ideal tetrahedron: volume 1.0149 to four decimals. not: areas of triangles are unbounded.
from: cap:hyperbolic-geometry.hyperbolic-geodesics ; spec 006 fundamental polyhedra

### hyperbolic-spaces.discrete-group
kind: method
statement: Γ ⊂ Isom H(V) discrete ⟺ properly discontinuous. Dirichlet domain D(x) = {y : d(y,x) ≤ d(y,γx) ∀γ} for Γ_x = 1; side pairings generate Γ, cycle relations present it (Poincaré). Orbifold H/Γ; lattice iff finite volume, uniform iff compact quotient, then Γ is finitely presented.
as-functor: H/Γ is the coarse quotient of the action stack.
why: trivial stabilizer of x: D(x) is a fundamental domain; finite volume: finitely many sides
origin: native
compute: Enumerate short elements until the face pairing conditions hold.
engines: SnapPy: dirichlet_domain, DirichletDomain (https://github.com/3-manifolds/SnapPy/blob/master/src/snappy/extensions/SnapPy/cython_src/core/manifold.pyx)
formal: mathlib ProperlyDiscontinuousSMul (the notion only), MeasureTheory.IsFundamentalDomain ; new for discrete ⟺ properly discontinuous, Dirichlet domains, Poincaré's theorem and finite presentation
needs: hyperbolic-spaces.polyhedra 013.group presented-groups.presentation
test: PSL_2(ℤ), x = 2i: |Re z| ≤ ½, |z| ≥ 1. not: every finitely generated subgroup of PSL_2(ℝ) is discrete.
from: cap:hyperbolic-geometry.hyperbolic-isometries
