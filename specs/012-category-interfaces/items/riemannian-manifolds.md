# riemannian-manifolds: Pseudo-Riemannian manifolds and submanifolds
objects: (M,g) with M a smooth manifold and g a symmetric (0,2)-tensor field, nondegenerate at each point, of constant signature (p,q); Riemannian: q = 0; Lorentzian: q = 1
morphisms: smooth f with f^*g' = g (isometric immersions); isometries are the isomorphisms
kind: chosen
paired-with: smooth manifolds admitting a metric of signature (p,q)
equality: of tensors; isometry; conformal equivalence g' = e^{2u}g is coarser
forgets-to: riemannian-manifolds.to-smooth riemannian-manifolds.to-metric-spaces
parallel-routes: topology of the length metric against the manifold topology: equal for connected Riemannian M


### riemannian-manifolds.metric
kind: constructor
statement: g_x: T_xM×T_xM → ℝ; components g_{ab}, inverse g^{ab}; signature locally constant by nondegeneracy. Pullback f^*g is a metric for immersions if g is Riemannian. Riemannian metrics exist on every M and form a convex cone; signature (d−1,1) exists on closed M iff χ(M) = 0.
as-functor: Sections of S²T^*M; Riemannian metrics are contravariant for immersions.
why: Riemannian: pullback nondegenerate, a null line in Minkowski plane has pullback 0
origin: native
compute: Symmetric matrices of scalar fields.
engines: Sage: PseudoRiemannianMetric, PseudoRiemannianMetric.signature, PseudoRiemannianMetric.inverse, PseudoRiemannianMetric.restrict (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/metric.html); Sage: PseudoRiemannianManifold (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/pseudo_riemannian.html); Sage: Minkowski, Kerr (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/catalog.html)
formal: mathlib Bundle.ContMDiffRiemannianMetric (Riemannian) ; lean-categories LeanCategories/Topology/PseudoRiemannianMetric.lean:45 (PseudoRiemannianMetricData, constant signature) ; new for existence and pullback
needs: smooth-manifolds.tensor-fields vector-bundles.metric quadratic-spaces.signature
test: dr²+r²dφ² is the flat metric. not: S² has a Lorentzian metric.
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.to-smooth
kind: functor
statement: (M,g) ↦ M.
as-functor: Faithful functor to smooth manifolds with immersions.
why: none
origin: native
compute: Forget g.
engines: Sage: PseudoRiemannianMetric (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/metric.html)
formal: new (forgetful)
needs: riemannian-manifolds.metric
test: Every round sphere S²(r) ↦ S². not: injective on isomorphism classes.
from:  ; category structure

### riemannian-manifolds.to-metric-spaces
kind: functor
statement: M connected, g Riemannian: d(x,y) = inf of lengths ∫|γ'| over piecewise C^1 curves. Complete as a metric space ⟺ geodesically complete ⟺ closed bounded sets compact (Hopf–Rinow); then any two points are joined by a minimizing geodesic. Isometries = distance preserving bijections (Myers–Steenrod).
as-functor: Functor to metric spaces with nonexpansive maps.
why: Riemannian: definiteness, null curves have length 0; connected: finite distance
origin: native
compute: Shoot geodesics; closed formulas for constant curvature.
engines: Sage: EuclideanSpace.dist (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/examples/euclidean.html)
formal: mathlib IsRiemannianManifold
needs: riemannian-manifolds.metric 083.metric-space
test: Antipodes on S²(1): π. not: d = chord length on S².
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.musical
kind: method
statement: ♭: TM ≅ T^*M, X ↦ g(X,·); ♯ inverse; raising and lowering indices; inner products on tensors and forms; grad f = (df)^♯; norm.
as-functor: Isomorphism of bundles, natural for isometries.
why: nondegenerate: truth of invertibility
origin: native
compute: Multiply by g_{ab} or g^{ab}.
engines: Sage: TensorField.up, TensorField.down (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/tensorfield.html); Sage: VectorField.dot_product, VectorField.norm (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/vectorfield.html); Sage: grad (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/operators.html)
formal: lean-categories LeanCategories/Topology/RiemannianMusical.lean:58 (♭), :108 (♯), :129 (raising indices), :148 (gradient) ; new for smoothness, the bundle isomorphism and tensors
needs: riemannian-manifolds.metric 031.formed
test: Polar coordinates: grad f = ∂_rf ∂_r+r^{−2}∂_φf ∂_φ. not: grad f = Σ∂_if ∂_i in all coordinates.
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.affine-connection
kind: constructor
statement: ∇ on TM: Christoffel symbols ∇_{e_b}e_a = Γ^c_{ab}e_c in the frame order fixed here (last index = direction); torsion T(X,Y) = ∇_XY−∇_YX−[X,Y]; extends to all tensors by Leibniz and contraction; pullback by local diffeomorphisms.
as-functor: Affine space over 𝒯^{1,2}(M).
why: none
origin: native
compute: Coefficients in frames; change by Γ' = P^{−1}ΓPP+P^{−1}∂P.
engines: Sage: AffineConnection, AffineConnection.coef, AffineConnection.torsion, AffineConnection.connection_form (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/affine_connection.html)
formal: mathlib CovariantDerivative, CovariantDerivative.torsion, CovariantDerivative.finiteAffineCombination ; new for Christoffel symbols and the extension to tensors
needs: vector-bundles.connection smooth-manifolds.frames
test: Flat connection of a parallelization has torsion −C^c_{ab}. not: Γ is a tensor.
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.levi-civita
kind: universal
statement: Unique ∇ with ∇g = 0 and T = 0: Γ^c_{ab} = ½g^{cd}(∂_ag_{bd}+∂_bg_{ad}−∂_dg_{ab}) in coordinates.
as-functor: Natural for isometries; section of connections over metrics.
why: nondegenerate: existence and uniqueness; torsion-free: uniqueness
origin: native
compute: Koszul formula.
engines: Sage: LeviCivitaConnection, LeviCivitaConnection.coef (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/levi_civita_connection.html); Sage: PseudoRiemannianMetric.connection, PseudoRiemannianMetric.christoffel_symbols (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/metric.html)
formal: mathlib CovariantDerivative.IsLeviCivitaConnection, CovariantDerivative.isLeviCivitaConnection_leviCivitaConnection, CovariantDerivative.IsLeviCivitaConnection.uniqueness, CovariantDerivative.IsLeviCivitaConnection.apply_eq (Koszul formula) ; new for signature (p,q) and the coordinate formula
needs: riemannian-manifolds.metric riemannian-manifolds.affine-connection
test: Polar: Γ^r_{φφ} = −r, Γ^φ_{rφ} = 1/r. not: g determines ∇ without the torsion condition.
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.geodesics
kind: method
statement: ∇_{γ'}γ' = 0; unique maximal geodesic with given (x,v); exp_x(v) = γ_v(1), a local diffeomorphism at 0; parallel transport linear, isometric for Levi-Civita; holonomy group. Riemannian: critical points of energy, locally minimizing. Killing fields: L_Xg = 0, dimension ≤ d(d+1)/2.
as-functor: exp commutes with isometries.
why: Riemannian: minimizing property
origin: native
compute: Second order system, numerical integration; symbolic for symmetric metrics.
engines: Sage: IntegratedGeodesic, IntegratedAutoparallelCurve (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/integrated_curve.html); Sage: DifferentiableManifold.integrated_geodesic (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/manifold.html)
formal: new (autoparallel curves)
needs: riemannian-manifolds.levi-civita smooth-manifolds.flow
test: Great circles on S². not: every pair of points of a connected M is joined by a geodesic (punctured plane).
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.curvature
kind: method
statement: R(X,Y)Z = ∇_X∇_YZ−∇_Y∇_XZ−∇_{[X,Y]}Z; Ric(Y,Z) = tr(X ↦ R(X,Y)Z); scalar s = tr_gRic; sectional K(X,Y) = g(R(X,Y)Y,X)/(g(X,X)g(Y,Y)−g(X,Y)²). R skew in X,Y, skew for g, first and second Bianchi. Schouten, Weyl, Cotton. R = 0 iff locally isometric to ℝ^{p,q}; for d ≥ 4 Weyl = 0, for d = 3 Cotton = 0 iff conformally flat.
as-functor: Natural under isometries; Weyl (1,3) conformally invariant.
why: d ≥ 4 or d = 3: truth of the two conformal criteria
origin: native
compute: Derivatives of Γ with symmetry reduction.
engines: Sage: AffineConnection.riemann, AffineConnection.ricci (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/affine_connection.html); Sage: PseudoRiemannianMetric.weyl, PseudoRiemannianMetric.schouten, PseudoRiemannianMetric.cotton, PseudoRiemannianMetric.ricci_scalar (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/metric.html)
formal: new (curvature tensor)
needs: riemannian-manifolds.levi-civita smooth-manifolds.tensor-fields
test: S²(r): K = r^{−2}, s = 2r^{−2}. not: s = 0 implies flat (Schwarzschild).
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.volume-hodge
kind: method
statement: M oriented: vol_g = √|det g|dx¹∧…∧dx^d; α∧*β = ⟨α,β⟩vol; ** = (−1)^{p(d−p)+q} on Ω^p. Codifferential δ = (−1)^{dp+d+1+q}*d* on Ω^p; Δ = dδ+δd; compact Riemannian: H^p_{dR} ≅ ker Δ (Hodge).
as-functor: Natural for orientation preserving isometries; * is conformally invariant on middle forms.
why: compact Riemannian: truth of the Hodge theorem; oriented: *, otherwise twisted forms
origin: native
compute: √|det| and index contraction.
engines: Sage: PseudoRiemannianMetric.volume_form, PseudoRiemannianMetric.hodge_star, PseudoRiemannianMetric.sqrt_abs_det (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/metric.html); Sage: DiffForm.hodge_dual (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/diff_form.html)
formal: mathlib exteriorPower.hodgeStar (one free module with a perfect form and a volume), Orientation.volumeForm (one inner product space) ; lean-categories LeanCategories/Topology/RiemannianIntegrationData.lean:35 (integral against vol_g) ; new for forms on M, δ, Δ and the Hodge theorem
needs: riemannian-manifolds.musical smooth-manifolds.differential-forms smooth-manifolds.integration
test: Euclidean plane: *dx = dy, *dy = −dx. not: ** = 1 on 1-forms in dimension 2.
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.vector-calculus
kind: method
statement: div X = tr∇X, d(ι_Xvol) = div(X)vol; Laplacian Δf = div grad f (sign opposite to dδ+δd on functions); Lorentzian: d'Alembertian □. d = 3 oriented: X×Y = *(X^♭∧Y^♭)^♯, curl X = (*dX^♭)^♯; curl grad = 0, div curl = 0.
as-functor: Natural operators for isometries (oriented where * occurs).
why: d = 3: definition of × and curl
origin: native
compute: Components with √|g|.
engines: Sage: grad, div, curl, laplacian, dalembertian (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/operators.html); Sage: VectorField.curl, VectorField.cross_product (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/vectorfield.html)
formal: mathlib gradient, Laplacian.laplacian, crossProduct (flat space) ; lean-categories LeanCategories/Topology/RiemannianMusical.lean:148 (gradient on M) ; new for div, Δ on M, □ and curl
needs: riemannian-manifolds.volume-hodge riemannian-manifolds.levi-civita
test: Δ(1/r) = 0 on ℝ³∖0. not: curl curl = −Δ on all vector fields of ℝ³.
from: cap:euclidean-spaces.geometry

### riemannian-manifolds.euclidean-space
kind: constructor
statement: 𝔼^n: ℝ^n as an affine space with metric Σdx_i². Charts on their domains: polar (r>0, 0<φ<2π), cylindrical, spherical (r,θ,φ) with 0<θ<π, with transitions and orthonormal frames. Isom = ℝ^n⋊O(n). Spheres and ℝ^{p,q} likewise.
as-functor: Point of Riem for each n; affine isometries are morphisms.
why: none
origin: native
compute: Stored transition maps with domain conditions.
engines: Sage: EuclideanSpace, EuclideanPlane.polar_coordinates, Euclidean3dimSpace.spherical_coordinates, Euclidean3dimSpace.cylindrical_coordinates, Euclidean3dimSpace.spherical_frame (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/examples/euclidean.html); Sage: Sphere (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/examples/sphere.html)
formal: mathlib EuclideanSpace, AffineIsometryEquiv, polarCoord ; new for cylindrical and spherical charts, frames and Isom = ℝ^n⋊O(n)
needs: riemannian-manifolds.metric riemannian-manifolds.to-metric-spaces
test: Spherical: dr²+r²dθ²+r²sin²θ dφ². not: polar coordinates form a chart on all of ℝ²∖0 (φ is discontinuous).
from: cap:euclidean-spaces.geometry

### riemannian-manifolds.submanifold-geometry
kind: method
statement: ι: S → (M,g) with ι^*g nondegenerate; normal bundle; ∇^M_XY = ∇^S_XY+II(X,Y); shape operator g(A_νX,Y) = g(II(X,Y),ν); mean curvature H = tr II/dim S; hypersurface: principal curvatures = eigenvalues of A_ν, Gauss–Codazzi equations.
as-functor: Natural for isometries of pairs; ν ↦ −ν changes signs of A and H.
why: nondegenerate ι^*g: definition; hypersurface with chosen unit normal: scalar II
origin: native
compute: Project ambient derivatives to the normal bundle.
engines: Sage: PseudoRiemannianSubmanifold, PseudoRiemannianSubmanifold.second_fundamental_form, PseudoRiemannianSubmanifold.shape_operator, PseudoRiemannianSubmanifold.mean_curvature, PseudoRiemannianSubmanifold.principal_curvatures, PseudoRiemannianSubmanifold.projector (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/pseudo_riemannian_submanifold.html)
formal: new (second fundamental form)
needs: riemannian-manifolds.curvature smooth-manifolds.submanifolds
test: S²(r) ⊂ ℝ³, inner normal: A = r^{−1}id. not: II vanishes on every flat submanifold (cylinder).
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.foliation-slicing
kind: method
statement: Family of spacelike hypersurfaces Σ_t in a Lorentzian M given by an immersion Σ×I → M: ∂_t = Nn+β, lapse N > 0, shift β tangent to Σ_t, induced metric γ, extrinsic curvature K; g = −(N²−|β|²)dt²+2β_idx^idt+γ_{ij}dx^idx^j.
as-functor: Functor of foliated immersions; reparametrizing Σ changes β.
why: spacelike slices: definition of n and N
origin: native
compute: Solve the linear system for (N,β).
engines: Sage: PseudoRiemannianSubmanifold.lapse, PseudoRiemannianSubmanifold.shift, PseudoRiemannianSubmanifold.extrinsic_curvature, PseudoRiemannianSubmanifold.gradt (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/pseudo_riemannian_submanifold.html)
formal: new (3+1 decomposition)
needs: riemannian-manifolds.submanifold-geometry
test: Minkowski, t = const: N = 1, β = 0, K = 0. not: K depends only on γ.
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.degenerate-metric
kind: constructor
statement: Symmetric (0,2)-tensor field of constant rank < d with radical Rad = ker g ⊂ TM; screen S with TM = S⊕Rad (choice), rigging or transversal vector for null hypersurfaces; g descends to M/leaves when Rad is integrable and L_Xg = 0 for X ∈ Rad.
as-functor: Category of (M,g) with isometric maps; nondegenerate metrics are the case Rad = 0.
why: constant rank: Rad is a subbundle
origin: native
compute: Kernel of the component matrix over scalar fields.
engines: Sage: DegenerateMetric, DegenerateMetric.signature (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/metric.html); Sage: Screen, DegenerateSubmanifold (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/degenerate_submanifold.html)
formal: new (radical of a field of forms)
needs: riemannian-manifolds.metric 031.left-radical
test: Light cone in ℝ^{1,3}: rank 2, radical of rank 1. not: a degenerate metric has a unique screen.
from: cap:manifolds.metrics-and-connections

### riemannian-manifolds.parametrized-surface
kind: constructor
statement: X: U ⊂ ℝ² → ℝ³ with X_u×X_v ≠ 0: I = Edu²+2Fdudv+Gdv², II = Ldu²+2Mdudv+Ndv² with n = X_u×X_v/|X_u×X_v|; K = (LN−M²)/(EG−F²), mean H = (EN−2FM+GL)/(2(EG−F²)); principal directions; Gauss map n: U → S²; area element √(EG−F²).
as-functor: Reparametrizations are morphisms; K invariant, H changes sign with orientation. K depends only on I (theorema egregium).
why: immersion: definition of n
origin: native
compute: Symbolic derivatives.
engines: Sage: ParametrizedSurface3D, ParametrizedSurface3D.first_fundamental_form_coefficients, ParametrizedSurface3D.gauss_curvature, ParametrizedSurface3D.mean_curvature, ParametrizedSurface3D.principal_directions, ParametrizedSurface3D.geodesics_numerical (https://doc.sagemath.org/html/en/reference/riemannian_geometry/sage/geometry/riemannian_manifolds/parametrized_surface3d.html)
formal: new (surfaces in Euclidean space)
needs: riemannian-manifolds.submanifold-geometry riemannian-manifolds.euclidean-space
test: Torus (R,r): K = cos v/(r(R+r cos v)). not: H depends only on I (plane, cylinder).
from: cap:riemannian-geometry.parametrized-surfaces

### riemannian-manifolds.surface-library
kind: constructor
statement: Named parametrizations with parameters and domain: sphere, ellipsoid, torus, Klein bottle, helicoid, catenoid, Enneper, Dini, paraboloid, monkey saddle, crosscap, Whitney umbrella. Catenoid, helicoid, Enneper: H = 0. Dini: K constant negative. Crosscap and Whitney umbrella are not immersions at their pinch points.
as-functor: Points of the category of parametrized surfaces, on the regular locus for the last two.
why: regular locus: definition of curvature at a point
origin: native
compute: Stored formulas.
engines: Sage: SurfaceGenerators.Sphere, SurfaceGenerators.Torus, SurfaceGenerators.Helicoid, SurfaceGenerators.Catenoid, SurfaceGenerators.Enneper, SurfaceGenerators.Dini, SurfaceGenerators.Crosscap, SurfaceGenerators.WhitneyUmbrella, SurfaceGenerators.MonkeySaddle, SurfaceGenerators.Ellipsoid, SurfaceGenerators.Paraboloid, SurfaceGenerators.Klein (https://doc.sagemath.org/html/en/reference/riemannian_geometry/sage/geometry/riemannian_manifolds/surface3d_generators.html)
formal: new (table)
needs: riemannian-manifolds.parametrized-surface
test: Catenoid of parameter c: K = −1/(c²cosh⁴(v/c)). not: the Klein bottle parametrization is an embedding.
from: cap:riemannian-geometry.surface-library

### riemannian-manifolds.gauss-bonnet
kind: theorem
statement: M closed oriented Riemannian of dimension 2n: ∫_MPf(Ω/2π) = χ(M) up to the orientation-independent sign convention making S^{2n} positive; surface with boundary: ∫K dA+∫_{∂M}κ_gds+Σ(π−θ_i) = 2πχ(M).
as-functor: Equality of the Chern–Weil Euler form class with e(TM).
why: compact: truth, the Euclidean plane has ∫K = 0 and χ = 1; closed or with boundary term
origin: native
compute: Integrate the Euler form.
engines: Sage: EulerAlgorithm (https://doc.sagemath.org/html/en/reference/manifolds/sage/manifolds/differentiable/characteristic_cohomology_class.html)
formal: new (Gauss–Bonnet–Chern)
needs: riemannian-manifolds.curvature vector-bundles.characteristic-classes smooth-manifolds.integration
test: S²(r): r^{−2}·4πr² = 4π. not: ∫K dA depends on the metric for closed M.
from: cap:riemannian-geometry.parametrized-surfaces

### riemannian-manifolds.space-forms
kind: theorem
statement: Complete connected Riemannian M of constant sectional curvature κ, d ≥ 2: universal cover isometric to S^d(κ^{−1/2}), 𝔼^d or H^d(|κ|^{−1/2}); M = quotient by a discrete subgroup of isometries acting freely. Compact flat M: finitely covered by a torus (Bieberbach).
as-functor: Isometry classes of M ↔ conjugacy classes of discrete groups of isometries acting freely (torsion free for κ ≤ 0; finite for κ > 0).
why: complete: truth, an open hemisphere has κ = 1
origin: native
compute: Test R = κ(g∧g)/2 in components.
engines: none
formal: new (Killing–Hopf)
needs: riemannian-manifolds.curvature riemannian-manifolds.to-metric-spaces hyperbolic-spaces.hyperboloid topological-manifolds.coverings
test: ℝP^d: κ = 1. not: constant scalar curvature suffices for d ≥ 3.
from: cap:manifolds.metrics-and-connections
