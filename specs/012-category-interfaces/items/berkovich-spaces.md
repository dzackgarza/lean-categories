# berkovich-spaces: Berkovich analytic spaces over a nonarchimedean field
objects: for an algebraically closed field K complete for a nontrivial nonarchimedean absolute value (standard case ℂ_p): the affine line 𝔸¹_Berk and projective line ℙ¹_Berk; for finite type K-algebras A the spaces (Spec A)^an, glued for finite type schemes X
morphisms: continuous maps induced by morphisms of K-schemes and by analytic maps of affinoid domains
kind: both-none
paired-with: X(K) with its classical totally disconnected topology, dense in X^an
equality: of points as seminorms; of discs D(a,r) = D(b,s) iff r = s and |a−b| ≤ r
forgets-to: berkovich-spaces.to-topological-spaces
parallel-routes: ℙ¹_Berk by gluing two discs, by homogeneous seminorms or as analytification: homeomorphic, berkovich-spaces.projective-line


### berkovich-spaces.seminorm-space
kind: constructor
statement: A a K-algebra of finite type: A^an = multiplicative seminorms |·|_x: A → ℝ_{≥0} extending |·| on K, weakest topology making x ↦ |f|_x continuous for each f. Banach algebra version ℳ(A): bounded seminorms, compact and nonempty for A ≠ 0. ℋ(x) = completed fraction field of A/ker x.
as-functor: Contravariant functor from K-algebras to locally compact Hausdorff spaces.
why: finite type: local compactness; bounded: compactness of ℳ
origin: native
compute: Points handled through finite data only in dimension 1, berkovich-spaces.points.
engines: Sage: Berkovich_Cp_Affine (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_space.html)
formal: new (MulRingSeminorm is one multiplicative seminorm on a ring; the space of all of them extending the absolute value of K, its topology and the completed residue fields do not exist)
needs: 035.finite-type valued-fields.absolute-value 082.topological-space
test: A = K: one point. not: every point of A^an comes from a maximal ideal of A.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.points
kind: method
statement: 𝔸¹_Berk: every point is lim of ζ(a_i,r_i), |f|_{ζ(a,r)} = sup_{D(a,r)}|f|, for nested discs. Type I: r = 0; II: r ∈ |K^×|; III: r ∉ |K^×|, r > 0; IV: ∩D(a_i,r_i) = ∅, then lim r_i > 0. ζ(a,r) = ζ(b,s) iff discs are equal.
as-functor: Type is invariant under automorphisms and under K-analytic isomorphisms.
why: K algebraically closed and complete: truth of the list; type IV exists iff K is not spherically complete (ℂ_p is not)
origin: native
compute: (centre,radius) or (centre, exponent of p); type IV by a function or a list with precision bound.
engines: Sage: Berkovich_Element_Cp_Affine (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_cp_element.html); Sage: Berkovich_Element_Cp.type_of_point, Berkovich_Element_Cp.center, Berkovich_Element_Cp.radius, Berkovich_Element_Cp.power, Berkovich_Element_Cp.diameter (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_cp_element.html)
formal: new (Berkovich classification)
needs: berkovich-spaces.seminorm-space
test: Gauss point ζ(0,1): type II. not: finitely many discs represent a type IV point exactly.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.projective-line
kind: constructor
statement: ℙ¹_Berk = 𝔸¹_Berk ∪ {∞} = two copies of ℳ(K⟨z⟩) glued along |z| = 1 by z ↦ 1/z; compact, Hausdorff, contractible, uniquely path connected; metrizable iff K has a countable dense subset (true for ℂ_p). z ↦ 1/z sends ζ(a,r) to ζ(0,1/r) if |a| ≤ r, r > 0, and to ζ(1/a,r/|a|²) if |a| > r.
as-functor: One-point compactification of 𝔸¹_Berk; PGL_2(K) acts.
why: countable dense subset: metrizability only
origin: native
compute: Pair (centre in ℙ¹(K),radius) with a chart.
engines: Sage: Berkovich_Cp_Projective (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_space.html); Sage: Berkovich_Element_Cp_Projective.as_affine_point, Berkovich_Element_Cp_Projective.involution_map (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_cp_element.html)
formal: new (Berkovich projective line)
needs: berkovich-spaces.points 036.proj
test: ζ(0,p) ↦ ζ(0,1/p). not: ℙ¹(K) is compact.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.order-and-join
kind: method
statement: x ≤ y iff |f|_x ≤ |f|_y for all f ∈ K[z]; for discs: inclusion. x ∨ y = least upper bound: ζ(a,r)∨ζ(b,s) = ζ(a,max(r,s,|a−b|)). Join relative to a base point ζ: the point common to the paths x–y, y–ζ, ζ–x. [x,y] unique path; membership x ∈ [y,z].
as-functor: Order on 𝔸¹_Berk invariant under affine maps; the ternary median is invariant under PGL_2(K).
why: affine: order uses the point ∞
origin: native
compute: Compare |a−b| with radii.
engines: Sage: Berkovich_Element_Cp_Affine.join, Berkovich_Element_Cp_Affine.gt, Berkovich_Element_Cp_Affine.lt, Berkovich_Element_Cp_Affine.contained_in_interval (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_cp_element.html)
formal: new (join semilattice of discs)
needs: berkovich-spaces.points 008.poset
test: 0∨1 = ζ(0,1). not: any two points are comparable.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.kernels
kind: method
statement: diam(ζ(a,r)) = r = inf of diam over larger discs, 0 on type I. Hsia kernel δ(x,y)_∞ = diam(x∨y), extends |x−y|; δ(x,y)_ζ = spherical kernel normalized at ζ; spherical kernel ‖x,y‖ = p^{−j(x,y)}, j = potential kernel ⟨x,y⟩_{Gauss} = length of [ζ_G,x∨_Gy]. ⟨x,y⟩_ζ = length of the common part of [ζ,x], [ζ,y].
as-functor: Upper semicontinuous symmetric kernels; δ(·,·)_∞ is continuous at (x,y) for x≠y and at (x,x) for x of type I, and discontinuous at (x,x) for all other x; ultrametric triangle inequality.
why: none
origin: native
compute: Joins and logarithms of radii.
engines: Sage: Berkovich_Element_Cp.Hsia_kernel, Berkovich_Element_Cp.Hsia_kernel_infinity, Berkovich_Element_Cp.potential_kernel, Berkovich_Element_Cp.spherical_kernel, Berkovich_Element_Cp.diameter (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_cp_element.html)
formal: new (Hsia kernel)
needs: berkovich-spaces.order-and-join
test: x, y ∈ K: δ(x,y)_∞ = |x−y|. not: δ(x,x)_∞ = 0 for x of type II.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.metrics
kind: method
statement: On ℍ_Berk = points not of type I: ρ(x,y) = 2 log_p diam(x∨y)−log_p diam x−log_p diam y, the path length metric, invariant under PGL_2(K), complete. On ℙ¹_Berk: small metric d(x,y) = 2 diam_G(x∨_Gy)−diam_G x−diam_G y ≤ 2, diam_G(x) = p^{−ρ(ζ_G,x)}.
as-functor: (ℍ_Berk,ρ) is an ℝ-tree with branching at type II points in bijection with ℙ¹ of the residue field.
why: not type I: ρ finite; both topologies are strictly finer than the Berkovich topology
origin: native
compute: Closed formula from joins.
engines: Sage: Berkovich_Element_Cp.path_distance_metric, Berkovich_Element_Cp.big_metric, Berkovich_Element_Cp.small_metric, Berkovich_Element_Cp.hyperbolic_metric (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_cp_element.html)
formal: new (path metric)
needs: berkovich-spaces.kernels 083.metric-space
test: ρ(ζ(0,1),ζ(0,1/p)) = 1. not: ρ induces the subspace topology of ℙ¹_Berk.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.rational-action
kind: functor
statement: φ ∈ K(z) nonconstant acts: |f|_{φ(x)} = |f∘φ|_x. Image of ζ(a,r) for polynomial φ: ζ(φ(a),s), s = max_{i≥1}|c_i|r^i with φ(a+w) = φ(a)+Σc_iw^i. Local degree multiplicities sum to deg φ over each fibre. PGL_2(K) is transitive on type I and on type II points.
as-functor: Monoid action extending the action on ℙ¹(K); preserves types; continuous, open, finite fibres.
why: nonconstant: definition; type II: reduction of φ in coordinates gives the action on directions
origin: native
compute: Taylor expansion; for poles in the disc use partial fractions and joins of images.
engines: Sage: DynamicalSystem_Berkovich, DynamicalSystem_Berkovich_projective (https://doc.sagemath.org/html/en/reference/dynamics/sage/dynamics/arithmetic_dynamics/berkovich_ds.html)
formal: new (functoriality)
needs: berkovich-spaces.projective-line berkovich-spaces.order-and-join
test: z ↦ z² with p ≠ 2: ζ(1,r) ↦ ζ(1,r) for r < 1. not: φ is a ρ-isometry for deg φ ≥ 2.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.reduction
kind: method
statement: Gauss point direction map: ℙ¹_Berk∖{ζ_G} → ℙ¹(κ), κ residue field, by the component containing x; type I: usual reduction of points. In general: X proper with an 𝒪_K-model 𝒳 flat proper: red: X^an → 𝒳_κ, anticontinuous; generic points of components of 𝒳_κ (reduced, normal along them) have one preimage each.
as-functor: Functor on models; for a semistable model of a curve X^an retracts onto the dual graph (skeleton).
why: model flat and proper: definition; semistable: retraction
origin: native
compute: Reduce coordinates mod the maximal ideal.
engines: none
formal: new (reduction map)
needs: berkovich-spaces.projective-line algebraic-stacks.dual-graph valued-fields.residue-map-and-lift
test: Tate curve: skeleton a circle of length v(q). not: red is continuous for the Zariski topology.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.analytification
kind: functor
statement: X finite type over K ↦ X^an, points = (P ∈ X, extension of |·| to κ(P)). X separated ⟺ X^an Hausdorff; proper ⟺ compact (separated X); connected ⟺ path connected; X^an locally contractible. GAGA for proper X. Tropicalization trop: X^an → ℝ^n, x ↦ (−log|f_i|_x) for f_i units.
as-functor: Functor to locally ringed analytic spaces over K, preserves fibre products and étale maps.
why: proper: GAGA; subvariety of a torus: trop with closed polyhedral image
origin: native
compute: Through models and tropical geometry.
engines: none
formal: new (Berkovich analytification)
needs: berkovich-spaces.seminorm-space 037.finite-type 037.proper polyhedral-fans.tropical-variety
test: 𝔾_m^an retracts to ℝ by −log|z|. not: (𝔸¹)^an is compact.
from: cap:schemes.berkovich-spaces

### berkovich-spaces.to-topological-spaces
kind: functor
statement: X^an ↦ underlying space; X(K) ⊂ X^an dense when |K^×| is nontrivial.
as-functor: Faithful on reduced X with K-points dense; not conservative.
why: nontrivial absolute value: density
origin: native
compute: Forget the analytic functions.
engines: Sage: Berkovich (https://doc.sagemath.org/html/en/reference/schemes/sage/schemes/berkovich/berkovich_space.html)
formal: new
needs: berkovich-spaces.seminorm-space 082.topological-space
test: ℙ¹_Berk over ℂ_p and over ℂ_ℓ are homeomorphic (both are the universal dendrite) although the fields are not isometric for p ≠ ℓ. not: X^an of an elliptic curve is always contractible (Tate curve).
from:  ; category structure
