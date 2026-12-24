# complete-metric-spaces: Complete metric spaces
objects: a metric space in which every Cauchy sequence converges.
morphisms: nonexpansive maps; full subcategory of 083-metric-spaces. The completion also extends all uniformly continuous maps.
kind: both-none
paired-with: none
equality: as in 083-metric-spaces; points given by Cauchy sequences are equal iff the distance tends to 0, which is not decidable.
forgets-to: complete-metric-spaces.forget-to-metric-spaces
parallel-routes: none

### complete-metric-spaces.is-complete
kind: decision
statement: Whether every Cauchy sequence of X converges in X; the constructor. Not a topological property: (0,1) ≅ ℝ. Closed subspaces of complete spaces are complete, and complete subspaces are closed.
as-functor: isomorphism-invariant truth value: functor Core(Met) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: by proof; finite spaces are complete.
engines: none
formal: mathlib CompleteSpace, IsClosed.completeSpace_coe, IsComplete.isClosed
needs: 083.metric-space
test: ℝ, ℚ_p. not: ℚ.
from: cat:metric_spaces:MetricSpaces.Complete op:metric_spaces:MetricSpaces.SubcategoryMethods.Complete

### complete-metric-spaces.forget-to-metric-spaces
kind: functor
statement: Full inclusion, right adjoint of complete-metric-spaces.completion; creates the limits that exist in Met.
as-functor: fully faithful, reflective.
why: none
origin: native
compute: immediate.
engines: none
formal: new full subcategory of metric spaces cut out by CompleteSpace (Mathlib has the reflective subcategory CpltSepUniformSpace of uniform spaces only)
needs: complete-metric-spaces.is-complete
test: finite products of complete spaces are complete. not: images of complete spaces under nonexpansive maps are complete.
from: cat:metric_spaces:MetricSpaces.Complete.CartesianProducts op:metric_spaces:MetricSpaces.Complete.CartesianProducts.extra_super_categories

### complete-metric-spaces.completion
kind: universal
statement: X → X̂ isometric with dense image and X̂ complete; every uniformly continuous map from X to a complete space extends uniquely, and nonexpansive maps extend to nonexpansive ones.
as-functor: Met → CMet, left adjoint to the inclusion.
why: none
origin: native
compute: points as fast Cauchy sequences (d(x_n,x_m) ≤ 2^{−min(n,m)}); distances to any precision; equality co-semidecidable.
engines: none
formal: mathlib UniformSpace.Completion, UniformSpace.Completion.instMetricSpace, UniformSpace.Completion.coe_isometry, UniformSpace.Completion.extension, UniformSpace.Completion.uniformContinuous_extension, UniformSpace.Completion.extension_unique, LipschitzWith.completion_extension
needs: complete-metric-spaces.is-complete uniform-spaces.completion
test: ℚ ↦ ℝ and ℤ with the p-adic distance ↦ ℤ_p. not: X̂ is compact for every bounded X.
from: ; Mathlib Topology/MetricSpace/Completion.lean

### complete-metric-spaces.contraction-fixed-point
kind: theorem
statement: For X complete nonempty and f with d(f x, f y) ≤ K d(x,y), K < 1: exactly one fixed point x*, with d(f^n x, x*) ≤ K^n/(1−K)·d(x, f x). (Banach)
as-functor: pairs (X,f) with f a contraction → points; natural for maps commuting with the contractions.
why: none
origin: native
compute: iteration with the stated error bound.
engines: none
formal: mathlib ContractingWith.fixedPoint
needs: complete-metric-spaces.is-complete 083.nonexpansive-map
test: f(x) = x/2+1 on ℝ has fixed point 2. not: every nonexpansive map of ℝ has a fixed point.
from: ; Mathlib Topology/MetricSpace/Contracting.lean

### complete-metric-spaces.baire
kind: theorem
statement: In a complete metric space (and in a locally compact Hausdorff space) a countable intersection of dense open sets is dense.
as-functor: a property of the topology of X.
why: countability: truth, the uncountably many dense open sets ℝ∖{x}, x ∈ ℝ, have empty intersection. The proof uses dependent choice (none for separable X).
origin: native
compute: a point of the intersection is computable from effective dense open sets.
engines: none
formal: mathlib BaireSpace.of_completelyPseudoMetrizable, BaireSpace.of_t2Space_locallyCompactSpace
needs: complete-metric-spaces.is-complete 082.closure-interior
test: ℝ is uncountable. not: ℚ has this property.
from: ; Mathlib Topology/Baire/CompleteMetrizable.lean

### complete-metric-spaces.polish
kind: decision
statement: Whether a topological space is second countable and admits a complete metric for its topology. Open subsets and countable products of Polish spaces are Polish.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms
why: countability is part of the definition.
origin: native
compute: with a dense sequence and computable distance: computable Polish spaces.
engines: none
formal: mathlib PolishSpace, IsOpen.polishSpace (countable products are an instance there)
needs: complete-metric-spaces.is-complete 082.countability 083.to-topological-spaces
test: ℝ∖ℚ. not: ℚ.
from: ; Mathlib Topology/MetricSpace/Polish.lean

### complete-metric-spaces.inverse-limit
kind: constructor
statement: For complete X_n with nonexpansive X_{n+1} → X_n, the set limit with d(x,y) = sup_n 2^{−n} min(1, d_n(x_n,y_n)) is complete and has the limit topology. The metric is a choice; the topology is not.
as-functor: functor from inverse sequences in CMet, with levelwise nonexpansive maps, to CMet; the underlying space is the limit in Top.
why: none
origin: native
compute: to any precision from finite stages.
engines: none
formal: mathlib PiNat.dist, Metric.PiNatEmbed
needs: complete-metric-spaces.is-complete 082.limit
test: lim ℤ/p^n ≅ ℤ_p. not: this metric is the categorical limit distance in extended pseudometric spaces.
from: ; Mathlib Topology/MetricSpace/PiNat.lean
