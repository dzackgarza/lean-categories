# hausdorff-spaces: Hausdorff spaces
objects: a topological space in which distinct points have disjoint open neighbourhoods; equivalently the diagonal is closed in X×X.
morphisms: continuous maps; full subcategory of 082-topological-spaces.
kind: both-none
paired-with: none
equality: as in 082; two maps into a Hausdorff space agreeing on a dense subset are equal.
forgets-to: hausdorff-spaces.forget-to-topological-spaces
parallel-routes: none

### hausdorff-spaces.is-hausdorff
kind: decision
statement: Whether distinct points of X can be separated by disjoint open sets; the constructor. Equivalent: limits of filters are unique.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms; passes to subspaces, products and coproducts, not quotients.
why: none
origin: native
compute: finite X: iff discrete. By proof otherwise.
engines: none
formal: mathlib T2Space, t2_iff_nhds, t2_iff_ultrafilter
needs: 082.topological-space
test: every metric space. not: the line with two origins.
from: ; survey 2.8

### hausdorff-spaces.forget-to-topological-spaces
kind: functor
statement: Full inclusion Haus ⊂ Top; creates limits and coproducts; right adjoint of hausdorff-spaces.reflection.
as-functor: fully faithful right adjoint.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib T2Space, CategoryTheory.ObjectProperty.ι, compHausToTop.reflective (the compact Hausdorff analogue) ; new for the category of Hausdorff spaces, for limits and for the adjunction
needs: hausdorff-spaces.is-hausdorff
test: products in Haus are those of Top. not: coequalizers in Haus are those of Top.
from: ; mathematics

### hausdorff-spaces.reflection
kind: universal
statement: X → X/R with R the smallest equivalence relation with Hausdorff quotient; each continuous map to a Hausdorff space factors uniquely. A single quotient by the closure of the relation "not separable" may need transfinite iteration.
as-functor: H : Top → Haus, left adjoint to the inclusion.
why: none
origin: native
compute: none in general.
engines: none
formal: mathlib T2Quotient, T2Quotient.lift, T2Quotient.lift_mk, T2Quotient.unique_lift
needs: 082.quotient-space hausdorff-spaces.is-hausdorff
test: the line with two origins ↦ ℝ. not: X → H(X) is injective for every T₁ space X.
from: ; Mathlib Topology/Separation/Hausdorff.lean

### hausdorff-spaces.colimit
kind: universal
statement: hausdorff-spaces.reflection applied to the colimit in Top.
as-functor: colim : Fun(J,Haus) → Haus for small J.
why: none
origin: derived hausdorff-spaces.reflection 082.colimit
compute: none in general.
engines: none
formal: new colimits in Haus
needs: hausdorff-spaces.reflection 082.colimit
test: cokernel pair of ℚ ⊂ ℝ in Haus is ℝ. not: epimorphisms in Haus are surjective.
from: ; mathematics

### hausdorff-spaces.agreement-set-is-closed
kind: theorem
statement: For continuous f, g : X → Y with Y Hausdorff, {x : f(x) = g(x)} is closed; so epimorphisms of Haus are exactly the maps with dense image, and graphs of continuous maps are closed.
as-functor: equalizers in Haus are closed embeddings.
why: none
origin: native
compute: none needed.
engines: none
formal: mathlib isClosed_eq, DenseRange.equalizer, Continuous.isClosed_graph ; new for the converse (epimorphisms have dense image)
needs: hausdorff-spaces.is-hausdorff 082.limit
test: f = g on ℚ implies f = g for maps ℝ → ℝ. not: this holds for a target with two origins.
from: ; Mathlib Topology/Separation/Hausdorff.lean

### hausdorff-spaces.limit-of-filter
kind: map
statement: lim F ∈ X for a proper filter F on X (∅ ∉ F), defined when F converges; at most one value. Limits of nets and sequences are the special cases; sequences determine the topology only for sequential spaces.
as-functor: partial natural map from filters on U(X) to U(X).
why: F proper: the improper filter converges to every point.
origin: native
compute: none for general input; computable with a modulus in metric spaces.
engines: none
formal: mathlib tendsto_nhds_unique, tendsto_nhds_limUnder, SequentialSpace
needs: hausdorff-spaces.is-hausdorff
test: 1/n → 0 in ℝ. not: in Ind({a,b}) limits are unique.
from: ; Mathlib Topology/Separation/Hausdorff.lean
