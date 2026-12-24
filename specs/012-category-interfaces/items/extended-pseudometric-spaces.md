# extended-pseudometric-spaces: Extended pseudometric spaces
objects: a set X with d : X×X → [0,∞], d(x,x) = 0, d(x,y) = d(y,x), d(x,z) ≤ d(x,y)+d(y,z). Distance ∞ and distance 0 between distinct points are allowed; this is the general case, with all limits and colimits.
morphisms: nonexpansive maps, d(f x, f y) ≤ d(x,y).
kind: both-none
paired-with: none
equality: points: equality in X, different from d(x,y) = 0. Maps: equality of functions. Isomorphism: bijective isometry.
forgets-to: extended-pseudometric-spaces.forget-to-sets extended-pseudometric-spaces.to-uniform-spaces
parallel-routes: (extended-pseudometric-spaces.to-uniform-spaces then to topological spaces and sets) and extended-pseudometric-spaces.forget-to-sets: cell extended-pseudometric-spaces.carrier-comparison

### extended-pseudometric-spaces.extended-pseudometric-space
kind: constructor
statement: From X and d with the three laws. Values in [0,∞], as real numbers or ∞. The constructor refuses a function violating symmetry or the triangle inequality; the largest pseudometric below a given function is extended-pseudometric-spaces.generated-pseudometric.
as-functor: object over Sets; a category enriched in ([0,∞],≥,+) that is symmetric.
why: none
origin: native
compute: finite X with values in ordered field with decidable comparison: check triples.
engines: none
formal: mathlib PseudoEMetricSpace
needs: 001.product
test: two points at distance ∞. not: d(x,y) = (x−y)² on ℝ.
from: ; Mathlib Topology/EMetricSpace/Defs.lean

### extended-pseudometric-spaces.generated-pseudometric
kind: universal
statement: For any function w : X×X → [0,∞], d(x,y) = inf Σ w̄(x_{i−1},x_i) over finite chains from x to y, w̄ the symmetrization with w̄(x,x) = 0: the largest extended pseudometric ≤ w. Shortest-path distance of a weighted graph is this.
as-functor: left adjoint to the inclusion into sets with a weight function and nonexpansive maps.
why: finite chains: definition; infima need not be attained for infinite X.
origin: native
compute: finite X: all-pairs shortest paths.
engines: Sage: Graph.distance_all_pairs (https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generic_graph.html)
formal: mathlib PseudoMetricSpace.ofPreNNDist (for symmetric w with finite values and w(x,x) = 0), SimpleGraph.edist (all weights 1); new for values in [0,∞], symmetrization and the adjunction
needs: extended-pseudometric-spaces.extended-pseudometric-space
test: path graph 0–1–2 with unit weights: d(0,2) = 2. not: a disconnected graph has only finite distances.
from: ; Mathlib Topology/Metrizable/Uniformity.lean

### extended-pseudometric-spaces.nonexpansive-map
kind: constructor
statement: A function f with d(f x, f y) ≤ d(x,y) for all x, y. Other classes of maps on the same objects: K-Lipschitz, isometric embeddings, uniformly continuous, continuous; each gives its own category and is an attribute of a map here.
as-functor: lift of a function along extended-pseudometric-spaces.forget-to-sets.
why: none
origin: native
compute: finite X: check pairs. ℝ-valued piecewise linear functions: slopes. In general proof.
engines: none
formal: mathlib LipschitzWith (with constant 1), LipschitzWith.comp, LipschitzWith.id
needs: extended-pseudometric-spaces.extended-pseudometric-space 001.map
test: x ↦ x/2 on ℝ. not: x ↦ 2x on ℝ.
from: ; Mathlib Topology/EMetricSpace/Lipschitz.lean

### extended-pseudometric-spaces.forget-to-sets
kind: functor
statement: U; its left adjoint gives X all distances ∞ off the diagonal, its right adjoint all distances 0. Initial and final lifts exist for every family.
as-functor: topological functor to Sets.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib PseudoEMetricSpace.induced (initial lift of one map); new the topological functor and its two adjoints
needs: extended-pseudometric-spaces.nonexpansive-map
test: every function from the space with d = ∞ is nonexpansive. not: every function into it is.
from: ; mathematics

### extended-pseudometric-spaces.to-uniform-spaces
kind: functor
statement: Entourages {(x,y) : d(x,y) < ε}, ε > 0; nonexpansive maps are uniformly continuous. Composite with uniform-spaces.to-topological-spaces: balls form a basis.
as-functor: EPMet → Unif; image: uniformities with a countable base.
why: none
origin: native
compute: ball membership.
engines: none
formal: mathlib uniformSpaceOfEDist
needs: extended-pseudometric-spaces.extended-pseudometric-space uniform-spaces.uniform-space
test: d and min(d,1) have the same image. not: d and 2d are isomorphic in EPMet for every X.
from: ; Mathlib Topology/EMetricSpace/Defs.lean

### extended-pseudometric-spaces.carrier-comparison
kind: cell
statement: All routes to Sets return U(X) with the same functions; identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: extended-pseudometric-spaces.to-uniform-spaces extended-pseudometric-spaces.forget-to-sets
test: identity on ℝ. not: the component identifies points at distance 0.
from: ; owner of parallel routes

### extended-pseudometric-spaces.limit
kind: universal
statement: Set limit with d(x,y) = sup_j d_j(p_j x, p_j y): products with the supremum distance for any index set, equalizers and pullbacks with the restricted distance; the one-point space is terminal. Mediators are nonexpansive and unique.
as-functor: right adjoint to constant diagrams; created as initial lift.
why: none
origin: native
compute: finite J: maxima. Infinite J: supremum is a limit from below.
engines: none
formal: mathlib edist_pi_def (finite products) | new supremum distance on infinite products, from iSup in ENNReal
needs: 001.limit extended-pseudometric-spaces.forget-to-sets
test: ℝ² with max(|x|,|y|). not: the Euclidean plane is the product ℝ×ℝ here.
from: ; survey 2.8

### extended-pseudometric-spaces.colimit
kind: universal
statement: Coproduct: distance ∞ between summands. General: set colimit with extended-pseudometric-spaces.generated-pseudometric of the final function. Mediators are nonexpansive and unique.
as-functor: left adjoint to constant diagrams; preserved by extended-pseudometric-spaces.forget-to-sets.
why: none
origin: native
compute: finite spaces: shortest paths.
engines: none
formal: new (mathlib has Metric.glueDist for gluings and Metric.Sum.dist with a finite distance between summands, neither is this colimit)
needs: 001.colimit extended-pseudometric-spaces.generated-pseudometric
test: [0,1]⊔[0,1] glued at 1~0′ is [0,2]. not: the coproduct has finite distance between summands.
from: ; survey 2.8

### extended-pseudometric-spaces.tensor-and-hom
kind: universal
statement: X ⊗ Y: product set with d = d_X + d_Y. [X,Y]: nonexpansive maps with d(f,g) = sup_x d(f x, g x). Hom(Z⊗X, Y) ≅ Hom(Z,[X,Y]); the category is closed symmetric monoidal and not cartesian closed.
as-functor: (−⊗X) ⊣ [X,−].
why: none
origin: native
compute: finite X.
engines: none
formal: new Lawvere's closed structure
needs: extended-pseudometric-spaces.limit extended-pseudometric-spaces.nonexpansive-map
test: evaluation [X,Y]⊗X → Y is nonexpansive. not: evaluation from [X,Y]×X with the maximum distance is nonexpansive.
from: cat:metric_spaces:MetricSpaces.Homsets; Lawvere 1973

### extended-pseudometric-spaces.separation-quotient
kind: universal
statement: X/~ with x ~ y iff d(x,y) = 0; separated, and every nonexpansive map to a separated space factors uniquely.
as-functor: left adjoint to the inclusion of separated spaces.
why: none
origin: native
compute: decidable when d(x,y) = 0 is; for real values given by approximations it is not.
engines: none
formal: mathlib SeparationQuotient.instMetricSpace (finite distances), instEMetricSpaceSeparationQuotient, SeparationQuotient.lift
needs: 001.quotient extended-pseudometric-spaces.extended-pseudometric-space
test: L^p seminorm functions modulo null functions. not: X → X/~ changes distances.
from: ; Mathlib Topology/MetricSpace/Basic.lean

### extended-pseudometric-spaces.finite-components
kind: map
statement: x ~ y iff d(x,y) < ∞ is an equivalence relation, and X is the coproduct of the classes, each a pseudometric space with finite distances. "Finite" refers to the value of d, not to the size of X.
as-functor: EPMet → Sets, the set of classes; left adjoint to the space with all distances ∞.
why: finite values: definition.
origin: native
compute: from the presentation of d.
engines: none
formal: mathlib Metric.edistLtTopSetoid, Metric.boundedComponent; new the decomposition as coproduct and the adjunction
needs: extended-pseudometric-spaces.colimit
test: a graph with shortest-path distance: its connected components. not: ℝ has two classes.
from: ; mathematics
