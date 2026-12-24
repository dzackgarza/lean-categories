# uniform-spaces: Uniform spaces
objects: a set X with a filter of entourages U ⊆ X×X, each containing the diagonal, closed under U ↦ U^{-1}, and with V∘V ⊆ U for some V. Not assumed separated.
morphisms: uniformly continuous maps.
kind: both-none
paired-with: none
equality: points as in X; maps as functions.
forgets-to: uniform-spaces.to-topological-spaces
parallel-routes: none

### uniform-spaces.uniform-space
kind: constructor
statement: From a filter of entourages, a base of entourages, or a family of pseudometrics. Every uniformity comes from its uniformly continuous pseudometrics.
as-functor: object of Unif over Sets.
why: none
origin: native
compute: pseudometric presentations.
engines: none
formal: mathlib UniformSpace, UniformSpaceCat, UniformSpace.Core.mkOfBasis (from a base), UniformSpace.pseudoMetrizableSpace (one pseudometric if countably generated) ; new for families of pseudometrics
needs: 082.topological-space
test: ℝ with |x−y| < ε. not: {{(x,y): x ≤ y}} generates a uniformity on ℝ.
from: ; Mathlib Topology/UniformSpace/Defs.lean

### uniform-spaces.to-topological-spaces
kind: functor
statement: Neighbourhoods of x: U[x] = {y : (x,y) ∈ U}. The image consists of the completely regular spaces.
as-functor: Unif → Top, faithful, preserves limits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib UniformSpaceCat.hasForgetToTop, UniformSpace.toCompletelyRegularSpace, CompletelyRegularSpace.exists_uniformSpace (the image)
needs: uniform-spaces.uniform-space
test: ℝ and (0,1) are homeomorphic images of nonisomorphic uniform spaces. not: the functor is full.
from: ; Mathlib Topology/Category/UniformSpace.lean

### uniform-spaces.limit
kind: universal
statement: Set limit with the initial uniformity; products, subspaces and equalizers; unique uniformly continuous mediators.
as-functor: created up to initial lift by the functor to Sets; uniform-spaces.to-topological-spaces preserves it.
why: none
origin: native
compute: as presented.
engines: none
formal: mathlib Pi.uniformSpace, uniformContinuous_pi (products), UniformSpace.comap (subspaces) ; new for limits in UniformSpaceCat
needs: 001.limit uniform-spaces.uniform-space
test: ℝ^ℕ. not: colimits are preserved by uniform-spaces.to-topological-spaces.
from: ; Mathlib Topology/UniformSpace/Pi.lean

### uniform-spaces.completion
kind: universal
statement: X̂ complete and separated with a uniformly continuous X → X̂ of dense image; uniformly continuous maps to complete separated spaces extend uniquely. X → X̂ is injective iff X is separated.
as-functor: Unif → complete separated uniform spaces, left adjoint to the inclusion.
why: none
origin: native
compute: elements as Cauchy filters with moduli; equality co-semidecidable at best.
engines: none
formal: mathlib UniformSpaceCat.completionFunctor, UniformSpaceCat.adj, UniformSpace.Completion.denseRange_coe, UniformSpace.Completion.extension_unique, UniformSpace.Completion.coe_injective (for separated X)
needs: uniform-spaces.uniform-space
test: ℚ ↦ ℝ. not: the completion depends only on the topology ((0,1) and ℝ).
from: ; Mathlib Topology/UniformSpace/Completion.lean

### uniform-spaces.from-topological-group
kind: functor
statement: For a topological group G: left entourages {(x,y) : x^{-1}y ∈ N}, N a neighbourhood of 1, and right ones; equal for abelian G. Continuous homomorphisms are uniformly continuous.
as-functor: TopGrp → Unif, two functors (left, right) related by inversion.
why: none
origin: native
compute: as presented.
engines: none
formal: mathlib IsTopologicalGroup.leftUniformSpace, IsTopologicalGroup.rightUniformSpace, isUniformGroup_of_commGroup, uniformContinuous_monoidHom_of_continuous (uniform groups, for example abelian) ; new for homomorphisms of arbitrary groups
needs: uniform-spaces.uniform-space 013.group
test: p-adic uniformity on ℤ from subgroups p^nℤ. not: left and right uniformities always coincide.
from: cat:groups:Groups.Topological ; Mathlib Topology/Algebra/IsUniformGroup/Defs.lean
