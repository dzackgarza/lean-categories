# 083-metric-spaces: Metric spaces
objects: a set X with d : X×X → ℝ_{≥0}, d(x,y) = 0 iff x = y, d(x,y) = d(y,x), d(x,z) ≤ d(x,y)+d(y,z). The empty space is allowed. Distances are finite, which excludes infinite products and coproducts in general.
morphisms: nonexpansive maps, d(f x, f y) ≤ d(x,y). Isometries, Lipschitz, uniformly continuous and continuous maps are larger or smaller classes with their own functors.
kind: both-none
paired-with: none
equality: points: equality, equivalent to d(x,y) = 0; maps: equality of functions; spaces: equality of d on one set, distinct from isometry.
forgets-to: 083.forget-to-extended-pseudometric-spaces 083.to-topological-spaces
parallel-routes: (083.forget-to-extended-pseudometric-spaces then to uniform and topological spaces) and 083.to-topological-spaces: cell 083.topology-comparison

### 083.metric-space
kind: constructor
statement: From X and d with the axioms, d real-valued. Violations are refused with the points involved. X may be infinite; the values may be any real numbers given with a comparison procedure or a proof.
as-functor: object of Met, full subcategory of extended pseudometric spaces.
why: none
origin: native
compute: finite X with exact values (ℚ, real algebraic): all triples. Otherwise a proof.
engines: none
formal: mathlib MetricSpace
needs: extended-pseudometric-spaces.extended-pseudometric-space
test: p-adic distance on ℚ. not: d(x,y) = |x²−y²| on ℝ.
from: op:sets_cat:Sets.SubcategoryMethods.Metric con:Metric api:083-A01 leaf:083-r01 cat:metric_spaces:MetricSpaces

### 083.dist
kind: map
statement: d_X : U(X)² → ℝ_{≥0}; nonexpansive in (x,y) for the sum distance: |d(x,y)−d(x′,y′)| ≤ d(x,x′)+d(y,y′). For a space with a chosen point 0, |x| = d(x,0).
as-functor: a family of maps, lax natural: d_Y∘(f×f) ≤ d_X.
why: none
origin: native
compute: to any precision for computable metrics.
engines: Sage: MetricSpaces.ParentMethods.dist, metric_function (https://doc.sagemath.org/html/en/reference/categories/sage/categories/metric_spaces.html)
formal: mathlib Dist
needs: 083.metric-space
test: d(1/3,1/2) = 1/6 in ℚ. not: d(x,y) can be negative.
from: op:metric_spaces:MetricSpaces.ParentMethods.dist op:metric_spaces:MetricSpaces.ElementMethods.dist op:metric_spaces:MetricSpaces.ElementMethods.abs op:metric_spaces:MetricSpaces.ParentMethods.metric_function op:metric_spaces:MetricSpaces.WithRealizations.ParentMethods.dist

### 083.forget-to-extended-pseudometric-spaces
kind: functor
statement: Full inclusion of the spaces with finite distances and d(x,y)=0 ⇒ x=y. It creates finite limits and all limits whose supremum distance is finite.
as-functor: fully faithful; the separated extended spaces are reflective, Met is not reflective.
why: finite distances: definition of a metric; finite limits: truth, the supremum over infinitely many factors may be ∞.
origin: native
compute: immediate.
engines: none
formal: mathlib MetricSpace.toEMetricSpace (the full subcategory statement is new)
needs: 083.metric-space
test: nonexpansive maps are the same in both categories. not: two points at distance ∞ are in the image.
from: ; Mathlib Topology/MetricSpace/Defs.lean

### 083.nonexpansive-map
kind: constructor
statement: f with d(f x, f y) ≤ d(x,y): extended-pseudometric-spaces.nonexpansive-map on the full subcategory. Composites and identities qualify.
as-functor: arrows of Met.
why: none
origin: derived 083.forget-to-extended-pseudometric-spaces extended-pseudometric-spaces.nonexpansive-map
compute: finite X: all pairs.
engines: none
formal: mathlib LipschitzWith (with constant 1), LipschitzWith.comp, LipschitzWith.id
needs: extended-pseudometric-spaces.nonexpansive-map 083.forget-to-extended-pseudometric-spaces
test: |·| : ℝ → ℝ. not: x ↦ x² on ℝ.
from: api:083-A02 leaf:083-r02

### 083.isometry
kind: decision
statement: f is isometric if d(f x, f y) = d(x,y) for all x, y; then f is injective, and an isomorphism of Met is exactly a surjective isometry. Whether two spaces are isometric: existence of such f.
as-functor: Core(Met) consists of the bijective isometries; isometric embeddings are a wide subcategory of Met.
why: none
origin: native
compute: finite spaces: search on distance matrices, up to relabelling.
engines: none
formal: mathlib Isometry, Isometry.injective, IsometryEquiv
needs: 083.nonexpansive-map
test: x ↦ x+1 on ℝ. not: every bijective nonexpansive map is an isometry (x ↦ x/2).
from: ; Mathlib Topology/MetricSpace/Isometry.lean

### 083.lipschitz-map
kind: decision
statement: f is L-Lipschitz (L ≥ 0 real) if d(f x, f y) ≤ L·d(x,y); Lip(f) = least such L if one exists. For L > 0: f is L-Lipschitz iff f : (X, L·d) → Y is nonexpansive. Lip(gf) ≤ Lip(g)Lip(f). Lipschitz ⇒ uniformly continuous ⇒ continuous; no converse. Bi-Lipschitz: a bijection with f, f^{-1} Lipschitz.
as-functor: Met ⊂ metric spaces with Lipschitz maps → uniform spaces, faithful and identity on carriers; scaling d ↦ L·d is an automorphism of Met for L > 0.
why: L > 0 for the scaled metric: for L = 0 the scaled distance is not a metric when |X| > 1 (truth).
origin: native
compute: finite X: maximum of d(f x, f y)/d(x,y) over pairs x ≠ y.
engines: none
formal: mathlib LipschitzWith, LipschitzWith.uniformContinuous, LipschitzWith.comp, AntilipschitzWith
needs: 083.nonexpansive-map extended-pseudometric-spaces.to-uniform-spaces
test: Lip(x ↦ 3x on ℝ) = 3. not: x ↦ √x on [0,1] is Lipschitz.
from: ; Mathlib Topology/MetricSpace/Lipschitz.lean, Topology/EMetricSpace/Lipschitz.lean

### 083.to-topological-spaces
kind: functor
statement: The topology with basis the open balls B(x,r), r > 0; continuous maps between metric spaces are those with the ε–δ property. The images, metrizable spaces, are Hausdorff, normal and first countable.
as-functor: Met → Top, faithful, not full; preserves finite limits.
why: none is assumed; first countable is a consequence, by the balls of radius 1/n.
origin: native
compute: balls as basic opens; second countable when a countable dense set is given.
engines: none
formal: mathlib PseudoMetricSpace.toUniformSpace, Metric.isOpen_iff, Metric.continuous_iff, TopologicalSpace.MetrizableSpace (the property of the images); new the functor from metric spaces to topological spaces
needs: 083.metric-space 082.generated-topology
test: d and d/(1+d) give the same topology. not: every topological space is metrizable.
from: api:083-A06 leaf:083-r06

### 083.topology-comparison
kind: cell
statement: The topology from balls equals the one from the uniformity {d < ε}: identity comparison of the two routes Met → Top.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: mathlib Metric.nhds_basis_ball, Metric.uniformity_basis_dist (the topology of a metric space is by definition that of its uniformity and the balls are a basis of it)
needs: 083.to-topological-spaces extended-pseudometric-spaces.to-uniform-spaces uniform-spaces.to-topological-spaces
test: identity at ℚ_p. not: the two routes give discrete and usual topology on ℝ.
from: ; owner of parallel routes

### 083.balls
kind: map
statement: B(x,r) = {y : d(x,y) < r}, closed ball {d ≤ r}, sphere {d = r}, r real. cl B(x,r) ⊆ closed ball, possibly strictly. f nonexpansive: f(B(x,r)) ⊆ B(f x, r).
as-functor: U(X)×ℝ → 𝒫(U X), monotone in r.
why: none
origin: native
compute: y ∈ B(x,r) is semidecidable for computable d, decidable for exact values.
engines: none
formal: mathlib Metric.ball, Metric.closedBall, Metric.sphere
needs: 083.dist
test: B(0,1) = (−1,1) in ℝ. not: in a discrete space with distances 1, cl B(x,1) is the closed ball of radius 1.
from: api:083-A06 leaf:083-r06

### 083.subspace
kind: constructor
statement: For injective j : J → U(X), the distance d(jx,jy) on J; j is isometric, and nonexpansive maps into X with image in j(J) factor uniquely. Its topology is the subspace topology.
as-functor: initial lift along U; 082.subspace is its image under 083.to-topological-spaces.
why: none
origin: native
compute: as X.
engines: none
formal: mathlib MetricSpace.induced, MetricSpace.isometry_induced
needs: 083.metric-space 082.subspace
test: the circle in ℝ² with chord distance. not: arc length is the induced distance on the circle.
from: api:083-A03 leaf:083-r03

### 083.finite-limit
kind: universal
statement: Finite products with max distance, equalizers {f = g} and pullbacks with the restricted distance of the product, one point as empty product; unique nonexpansive mediators. An infinite product exists only for families in which all sup distances are finite, for example uniformly bounded ones.
as-functor: right adjoint to constant diagrams for finite J, computed by extended-pseudometric-spaces.limit.
why: finiteness of J: truth, ℝ^ℕ has points at supremum distance ∞.
origin: derived 083.forget-to-extended-pseudometric-spaces extended-pseudometric-spaces.limit
compute: maximum of finitely many values.
engines: none
formal: mathlib dist_pi_def, Prod.dist_eq, LipschitzWith.prodMk; new the universal property in the category of metric spaces
needs: extended-pseudometric-spaces.limit 083.forget-to-extended-pseudometric-spaces
test: ({0,1} with d=1)^ℕ exists, with distance 1. not: ℝ^ℕ with the sup distance is an object of Met.
from: api:083-A04 leaf:083-r04 api:083-A05 leaf:083-r05 cat:metric_spaces:MetricSpaces.CartesianProducts op:metric_spaces:MetricSpaces.CartesianProducts.ParentMethods.dist op:metric_spaces:MetricSpaces.CartesianProducts.extra_super_categories

### 083.other-product-metrics
kind: constructor
statement: On X×Y for 1 ≤ p < ∞: d_p = (d_X^p+d_Y^p)^{1/p}. Same topology as the max distance; d_1 is the tensor product of extended-pseudometric-spaces.tensor-and-hom. None but max is the categorical product.
as-functor: bifunctors Met × Met → Met with comparison d_∞ ≤ d_p ≤ d_1.
why: none
origin: native
compute: exact for p = 1, 2 in real algebraic numbers.
engines: none
formal: mathlib WithLp.instProdMetricSpace
needs: 083.finite-limit extended-pseudometric-spaces.tensor-and-hom
test: ℝ² with d_2 is Euclidean. not: the diagonal ℝ → (ℝ², d_1) is nonexpansive.
from: ; survey 2.8

### 083.gluing
kind: universal
statement: For isometric embeddings φ : Z → X, ψ : Z → Y with Z nonempty: X ⊔_Z Y with d(x,y) = inf_z d(x,φz)+d(ψz,y); points at distance 0 are identified. It is a pushout of nonexpansive maps, and X, Y embed isometrically. Two nonempty spaces have no coproduct in Met.
as-functor: pushout in Met, computed by extended-pseudometric-spaces.colimit and separation.
why: none
origin: derived extended-pseudometric-spaces.colimit extended-pseudometric-spaces.separation-quotient
compute: finite Z: minimum.
engines: none
formal: mathlib Metric.GlueSpace, Metric.toGlueL_isometry, Metric.toGlueR_isometry, Metric.toGlue_commute; new the universal property of the pushout
needs: extended-pseudometric-spaces.colimit extended-pseudometric-spaces.separation-quotient
test: two segments glued at a point. not: 1 ⊔ 1 exists in Met.
from: ; Mathlib Topology/MetricSpace/Gluing.lean

### 083.inductive-limit
kind: universal
statement: For isometric embeddings X₀ → X₁ → …, the union with the common distance; nonexpansive maps out are compatible families, uniquely.
as-functor: colimit of sequences of isometric embeddings; directed systems likewise.
why: none
origin: native
compute: at a finite stage.
engines: none
formal: mathlib Metric.InductiveLimit, Metric.toInductiveLimit, Metric.toInductiveLimit_isometry, Metric.toInductiveLimit_commute; new the universal property and directed systems other than sequences
needs: 083.isometry
test: ⋃ ℝ^n with Euclidean distances. not: the union of complete spaces is complete.
from: ; Mathlib Topology/MetricSpace/Gluing.lean

### 083.distance-to-subset
kind: map
statement: For S ≠ ∅: d(x,S) = inf_{s} d(x,s), a nonexpansive function of x, zero exactly on cl S. Diameter diam S = sup d(s,s′) ∈ [0,∞].
as-functor: nonexpansive functions on X; antitone in S; diam monotone in S.
why: S ≠ ∅: for S = ∅ the infimum is ∞, not a real number: totality.
origin: native
compute: finite S: exact; compact S given by finite nets: to any precision.
engines: none
formal: mathlib Metric.infDist, Metric.ediam (Metric.diam is real valued and 0 on unbounded sets)
needs: 083.dist 082.closure-interior
test: d(0,[1,2]) = 1. not: d(x,S) = 0 implies x ∈ S.
from: ; Mathlib Topology/MetricSpace/HausdorffDistance.lean

### 083.hausdorff-distance
kind: constructor
statement: On nonempty compact subsets: d_H(A,B) = max(sup_a d(a,B), sup_b d(b,A)), a metric; K(X) with it is complete or compact when X is. Gromov–Hausdorff distance between compact spaces: infimum of d_H over isometric embeddings in a common space; zero iff isometric.
as-functor: K : Met → Met, f ↦ direct image, nonexpansive.
why: compactness: truth, for arbitrary subsets the value may be ∞ or 0 for distinct sets; nonempty closed bounded subsets also have a metric, but nonexpansive maps do not preserve closed sets and Gromov–Hausdorff distance 0 no longer gives isometry. Nonempty: d(a,∅) = ∞.
origin: native
compute: finite sets: exact. Gromov–Hausdorff distance of finite spaces: finite search, NP-hard.
engines: none
formal: mathlib TopologicalSpace.NonemptyCompacts.instMetricSpace, Metric.hausdorffDist, TopologicalSpace.NonemptyCompacts.instCompleteSpace, GromovHausdorff.ghDist, GromovHausdorff.toGHSpace_eq_toGHSpace_iff_isometryEquiv; new the action on nonexpansive maps
needs: 083.distance-to-subset 082.is-compact
test: d_H({0},{0,1}) = 1. not: d_H([0,1],(0,1)) > 0.
from: ; Mathlib Topology/MetricSpace/GromovHausdorff.lean

### 083.is-totally-bounded
kind: decision
statement: Whether for each ε > 0 finitely many balls of radius ε cover X. X is compact iff it is complete and totally bounded, iff every sequence has a convergent subsequence. Compact ⇒ separable.
as-functor: isomorphism-invariant truth value: functor Core(Met) → Ω (Ω discrete); not functorial for other morphisms; preserved by uniformly continuous surjections.
why: finitely many balls: definition.
origin: native
compute: a net for each ε is the effective datum.
engines: none
formal: mathlib TotallyBounded, isCompact_iff_totallyBounded_isComplete, isCompact_iff_isSeqCompact
needs: 083.balls complete-metric-spaces.is-complete 082.is-compact
test: (0,1). not: ℕ with d = 1 for distinct points.
from: ; Mathlib Topology/UniformSpace/Cauchy.lean

### 083.is-ultrametric
kind: decision
statement: Whether d(x,z) ≤ max(d(x,y),d(y,z)). Then balls are open and closed, every point of a ball is a centre, and the space is totally disconnected.
as-functor: isomorphism-invariant truth value: functor Core(Met) → Ω (Ω discrete); not functorial for other morphisms; full subcategory closed under subspaces and finite products.
why: none
origin: native
compute: finite: triples.
engines: none
formal: mathlib IsUltrametricDist, IsUltrametricDist.isClopen_ball, IsUltrametricDist.ball_eq_of_mem
needs: 083.metric-space
test: ℚ_p. not: ℚ with the absolute value.
from: ; Mathlib Topology/MetricSpace/Ultra/Basic.lean

### 083.metrizability
kind: theorem
statement: A regular T₁ second countable space is metrizable (Urysohn). A uniform space comes from a pseudometric iff its uniformity has a countable base. No functorial choice of metric exists.
as-functor: characterizes the image of 083.to-topological-spaces.
why: countability: truth, an uncountable product of copies of [0,1] is not metrizable.
origin: native
compute: from an effective basis, a metric to any precision.
engines: none
formal: mathlib TopologicalSpace.metrizableSpace_of_t3_secondCountable, UniformSpace.pseudoMetricSpace, UniformSpace.metrizableSpace
needs: 083.to-topological-spaces 082.countability 082.separation-axioms
test: every compact Hausdorff second countable space. not: every compact Hausdorff space.
from: ; Mathlib Topology/Metrizable/Urysohn.lean

### 083.kuratowski-embedding
kind: constructor
statement: x ↦ (d(x,x_n) − d(x_0,x_n))_n embeds a nonempty separable X with dense sequence (x_n) isometrically in ℓ^∞(ℕ). Without a dense sequence, X embeds in bounded functions on X.
as-functor: depends on the chosen sequence; not natural.
why: separability only for the countable index set: totality of the target ℓ^∞(ℕ).
origin: native
compute: coordinates of points.
engines: none
formal: mathlib kuratowskiEmbedding, kuratowskiEmbedding.isometry
needs: 083.isometry 046.enumeration
test: finite X with n points embeds in ℝ^n with max distance. not: every finite metric space embeds isometrically in a Euclidean space.
from: ; Mathlib Topology/MetricSpace/Kuratowski.lean

### 083.dimension
kind: map
statement: Hausdorff dimension: inf{s : the s-dimensional Hausdorff measure of X is 0} ∈ [0,∞]. Invariant under bi-Lipschitz bijections, not under homeomorphisms.
as-functor: isomorphism-invariant value: functor Core(Met) → [0,∞] (a discrete category); not functorial for other morphisms; f Lipschitz ⇒ dim f(X) ≤ dim X.
why: none
origin: native
compute: self-similar sets with separation by an equation; not in general.
engines: none
formal: mathlib dimH, LipschitzWith.dimH_image_le
needs: 083.balls
test: Cantor set: log 2/log 3. not: ℚ has dimension 1.
from: ; Mathlib Topology/MetricSpace/HausdorffDimension.lean
