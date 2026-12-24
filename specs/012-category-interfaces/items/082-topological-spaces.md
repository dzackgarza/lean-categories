# 082-topological-spaces: Topological spaces
objects: a set X with a family τ of subsets (open sets) containing ∅ and X, closed under arbitrary unions and finite intersections. No separation, countability or finiteness is assumed.
morphisms: continuous maps f, f^{-1}(V) open for every open V.
kind: both-none
paired-with: none
equality: points: equality in X (specialization-equivalent points may differ). Maps: equality of functions. Spaces on one set: equality of τ, distinct from homeomorphism. Decidable for finite spaces; for infinite spaces only in presented families.
forgets-to: 082.forget-to-sets 082.opens-functor 082.specialization
parallel-routes: (082.specialization then preorders.forget-to-sets) and 082.forget-to-sets: cell 082.specialization-carrier

### 082.topological-space
kind: constructor
statement: From a set X and a family τ of subsets with the axioms; or, equivalently, from closed sets, from a closure operator with cl(A∪B) = cl A ∪ cl B and cl ∅ = ∅, or from neighbourhood filters. A family violating an axiom is refused, not completed; completion is 082.generated-topology.
as-functor: object of Top over X, a lift along 082.forget-to-sets.
why: only finite intersections are required: definition; unions are arbitrary, not only binary.
origin: native
compute: finite X: check the family, where binary unions suffice. Infinite X: τ is given by a basis or a construction.
engines: none
formal: mathlib TopCat, TopologicalSpace, TopologicalSpace.ofClosed, TopologicalSpace.mkOfNhds ; new for the construction from a closure operator
needs: 001.powerset
test: {∅,{1},{1,2}} on {1,2}. not: {∅,{1},{2}} on {1,2}.
from: op:sets_cat:Sets.SubcategoryMethods.Topological con:Topological api:082-A01 leaf:082-r01 cat:topological_spaces:TopologicalSpaces

### 082.generated-topology
kind: universal
statement: For a family 𝒮 of subsets of X, the coarsest topology containing 𝒮: arbitrary unions of finite intersections of members. 𝒮 is a subbasis; it is a basis if it covers X and each S∩S′ is a union of members. f : Y → (X,τ(𝒮)) is continuous iff f^{-1}(S) is open for S ∈ 𝒮.
as-functor: right adjoint (coreflection) of the inclusion of Top into the category of sets with a family of subsets, whose morphisms f : (Y,𝒯) → (X,𝒮) satisfy f^{-1}(S) ∈ 𝒯 for S ∈ 𝒮; for a fixed X, 𝒮 ↦ τ(𝒮) is a closure operator on 𝒫(𝒫(X)).
why: finite intersections: definition.
origin: native
compute: finite X; otherwise a rule for basic opens.
engines: none
formal: mathlib TopologicalSpace.generateFrom, TopologicalSpace.isTopologicalBasis_of_subbasis, continuous_generateFrom_iff ; new for the category of sets with a family of subsets and the adjunction
needs: 082.topological-space
test: open rays generate the usual topology of ℝ. not: {{1},{2}} is a basis of a topology on {1,2,3}.
from: ; Mathlib Topology/Bases.lean

### 082.continuous-map
kind: constructor
statement: From a function f with f^{-1}(V) open for all open V; it suffices to test a subbasis of the target. Identities and composites are continuous; a continuous bijection need not have continuous inverse.
as-functor: lift of a function along the faithful functor 082.forget-to-sets.
why: none
origin: native
compute: finite spaces: decidable. Otherwise a proof, or a modulus on basic opens.
engines: none
formal: mathlib ContinuousMap, continuous_generateFrom_iff (test on a subbasis)
needs: 082.generated-topology 001.map
test: x ↦ x² on ℝ. not: the floor function ℝ → ℝ.
from: ; Mathlib Topology/Category/TopCat/Basic.lean

### 082.forget-to-sets
kind: functor
statement: U : Top → Sets. Every family f_i : X → U(Y_i) has an initial topology on X (coarsest making all f_i continuous), and every family out of spaces a final one; topologies on X form a complete lattice.
as-functor: topological functor; has both adjoints, so preserves and lifts all limits and colimits.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib TopCat (its CategoryTheory.ConcreteCategory instance)
needs: 082.topological-space
test: [0,1) and the circle have the same cardinality but are not homeomorphic. not: U is full.
from: api:082-A03 leaf:082-r03

### 082.discrete-and-indiscrete
kind: functor
statement: Disc(X) with all subsets open and Ind(X) with only ∅, X. Disc ⊣ U ⊣ Ind: the unit X → U Disc X and the counit U Ind X → X are identities; Disc U T → T and T → Ind U T are identities on points.
as-functor: Disc, Ind : Sets → Top, fully faithful.
why: none
origin: native
compute: immediate.
engines: none
formal: mathlib TopCat.discrete, TopCat.trivial, TopCat.adj₁, TopCat.adj₂
needs: 082.forget-to-sets
test: every function from Disc(X) is continuous. not: every function to Disc(X) is continuous.
from: api:082-A03 leaf:082-r03

### 082.opens-functor
kind: functor
statement: O(X): the open sets under inclusion, a frame; f ↦ f^{-1}. O determines X up to homeomorphism when X is sober.
as-functor: Top^op → Frm, frames.opens.
why: none
origin: derived frames.opens 082.topological-space
compute: finite X.
engines: none
formal: mathlib topCatOpToFrm, Locale.adjunctionTopToLocalePT ; new for the reconstruction of a sober space
needs: frames.opens
test: O(point) = {0<1}. not: O distinguishes Ind({a,b}) from a point.
from: ; survey 2.8

### 082.specialization
kind: functor
statement: x ⤳ y iff y ∈ cl{x}, iff every open set containing y contains x. The preorder is x ≤ y :⇔ y ⤳ x, that is, every open set containing x contains y; so open sets are upper sets. Continuous maps are monotone.
as-functor: Spec : Top → Preord, right adjoint of 082.alexandrov: Hom_Top(Alex P, X) = Hom_Preord(P, Spec X).
why: none
origin: native
compute: finite X, or given closures of points.
engines: none
formal: mathlib topToPreord, Specialization
needs: 082.topological-space preorders.preorder
test: in the Sierpiński space {0,1} with {1} open: 0 ≤ 1. not: distinct points of ℝ are comparable.
from: ; survey 2.8

### 082.specialization-carrier
kind: cell
statement: The two routes Top → Sets through Preord and directly are equal; identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: 082.specialization preorders.forget-to-sets
test: identity on ℝ. not: the component collapses topologically indistinguishable points.
from: ; owner of parallel routes

### 082.alexandrov
kind: functor
statement: For a preorder P, the space on U(P) whose open sets are all upper sets. Monotone = continuous. Essential image: spaces where arbitrary intersections of opens are open; in particular all finite spaces, so finite preorders ≅ finite spaces, posets ↔ T₀.
as-functor: Alex : Preord → Top, fully faithful, left adjoint to 082.specialization.
why: none for the functor; finite spaces are a special case of its image.
origin: native
compute: immediate.
engines: none
formal: mathlib Topology.WithUpperSet, Topology.IsUpperSet.monotone_iff_continuous, orderIsoSpecializationWithUpperSetTopology, homeoWithUpperSetTopologyorderIso (spaces with AlexandrovDiscrete), Finite.toAlexandrovDiscrete ; new for the functor Preord→Top and the adjunction
needs: 082.specialization 008.upper-sets
test: Alex({0<1}) is the Sierpiński space. not: ℝ is in the essential image.
from: ; Mathlib Topology/Order/UpperLowerSetTopology.lean

### 082.limit
kind: universal
statement: For small D : J → Top the set limit with the coarsest topology making the projections continuous; mediators are continuous and unique. Includes products with the product topology, equalizers with the subspace topology, pullbacks, inverse limits; the terminal object is one point.
as-functor: lim, right adjoint to constant diagrams; preserved and lifted by 082.forget-to-sets.
why: none
origin: native
compute: basis from finitely many coordinates; finite diagrams of finite spaces are explicit.
engines: none
formal: mathlib TopCat.limitCone, TopCat.limitConeIsLimit
needs: 001.limit 082.generated-topology
test: {0,1}^ℕ is not discrete. not: the box topology on ℝ^ℕ is the product in Top.
from: cat:topological_spaces:TopologicalSpaces.CartesianProducts; survey 2.8

### 082.colimit
kind: universal
statement: For small D the set colimit with the finest topology making the injections continuous: V open iff all i_j^{-1}(V) open. Includes disjoint unions, quotient spaces, pushouts and sequential unions; mediators are unique. Colimits need not commute with −×Y.
as-functor: colim, left adjoint to constant diagrams; preserved by 082.forget-to-sets.
why: none
origin: native
compute: finite diagrams of finite spaces.
engines: none
formal: mathlib TopCat.colimit_topology, TopCat.isColimitCoconeOfForget
needs: 001.colimit 082.topological-space
test: [0,1] ⊔ [0,1] glued at ends is a circle. not: for every space Y the functor −×Y preserves quotient maps (Y = ℚ is a counterexample).
from: ; Mathlib Topology/Category/TopCat/Limits/Basic.lean

### 082.subspace
kind: constructor
statement: For an injective map j : J → U(T), the topology {j^{-1}(V)}, with j continuous. h : W → T with image in j(J) factors uniquely and continuously. Embeddings are maps homeomorphic onto such a subspace.
as-functor: initial lift along 082.forget-to-sets; regular monomorphisms of Top are the embeddings.
why: none
origin: native
compute: as the ambient space.
engines: none
formal: mathlib Topology.IsEmbedding, Topology.IsInducing.continuous_iff ; new for the embeddings as the regular monomorphisms
needs: 082.topological-space 001.map
test: [0,1/2) is open in the subspace [0,1] of ℝ. not: an open set of a subspace is open in the ambient space.
from: api:082-A02 leaf:082-r02

### 082.quotient-space
kind: universal
statement: For a surjection q : X → Y of sets: V ⊆ Y open iff q^{-1}(V) open. Continuous maps out of Y are continuous maps out of X constant on fibres. For an equivalence relation: X/~.
as-functor: final lift; regular epimorphisms of Top are the quotient maps.
why: none
origin: derived 082.colimit 082.forget-to-sets
compute: finite X.
engines: none
formal: mathlib Topology.IsQuotientMap, Topology.IsQuotientMap.lift, TopCat.effectiveEpi_iff_isQuotientMap
needs: 082.colimit 001.quotient 082.forget-to-sets
test: [0,1]/(0~1) ≅ circle. not: every surjective continuous map is a quotient map ([0,1) → circle).
from: ; survey 2.8

### 082.closure-interior
kind: map
statement: cl(A) = least closed set ⊇ A; int(A) = X∖cl(X∖A); ∂A = cl(A)∖int(A). f is continuous iff f(cl A) ⊆ cl f(A). A is dense if cl A = X.
as-functor: cl is a closure operator on 𝒫(U X), lax natural for direct image.
why: none
origin: native
compute: finite X; for semialgebraic or polyhedral sets in ℝ^n by their own algorithms.
engines: none
formal: mathlib closure, interior, frontier
needs: 082.topological-space preorders.closure-operator
test: cl(ℚ) = ℝ. not: int(A∪B) = int A ∪ int B always.
from: ; survey 2.8

### 082.homeomorphism
kind: decision
statement: Isomorphism in Top: a continuous bijection with continuous inverse. For given f: f bijective, continuous and open. Whether two spaces are homeomorphic is a different question from equality of topologies.
as-functor: arrows of Core(Top).
why: none
origin: native
compute: finite spaces: preorder isomorphism. Closed triangulated manifolds: undecidable in dimension ≥ 4, classified in dimension 2.
engines: none
formal: mathlib Homeomorph, IsHomeomorph
needs: 082.continuous-map
test: (0,1) ≅ ℝ. not: the identity from ℝ discrete to ℝ usual is a homeomorphism.
from: ; survey 2.8

### 082.map-classes
kind: decision
statement: For continuous f : X → Y. Open: f(U) open for U open. Closed: f(A) closed for A closed. Proper: f×id_Z closed for every space Z; equivalently f closed with compact fibres. Local homeomorphism: each x has an open neighbourhood mapped homeomorphically onto an open set. Covering: each y has a neighbourhood V with f^{-1}(V) ≅ V×F over V, F discrete. Covering ⇒ local homeomorphism ⇒ open.
as-functor: open, closed, proper maps and local homeomorphisms form wide subcategories of Top; open and proper maps, local homeomorphisms and coverings are stable under base change, closed maps are not. Coverings are not closed under composition in general.
why: every space Z in the definition of proper: ℝ → point is closed but not proper (truth).
origin: native
compute: finite spaces: all opens, all fibres. Otherwise by proof.
engines: none
formal: mathlib IsOpenMap, IsClosedMap, IsProperMap, isProperMap_iff_universally_closed, isProperMap_iff_isClosedMap_and_compact_fibers, IsLocalHomeomorph, IsCoveringMap, IsCoveringMap.isLocalHomeomorph, IsLocalHomeomorph.isOpenMap
needs: 082.continuous-map 082.limit 082.is-compact 082.homeomorphism
test: t ↦ e^{2πit}, ℝ → circle, is a covering and is not proper. not: every local homeomorphism is a covering ((0,2) → circle, t ↦ e^{2πit}).
from: ; Mathlib Topology/Maps/Basic.lean, Topology/Maps/Proper/Basic.lean, Topology/IsLocalHomeomorph.lean, Topology/Covering/Basic.lean

### 082.separation-axioms
kind: decision
statement: T₀: distinct points have distinct closures. T₁: points are closed. R₁ and T₂: see hausdorff-spaces. Regular, T₃; completely regular, T_{3½}; normal, T₄. T₄ ⇒ T_{3½} ⇒ T₃ ⇒ T₂ ⇒ T₁ ⇒ T₀.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms; T₀–T_{3½} pass to subspaces and products, normality to neither.
why: none
origin: native
compute: finite X: T₁ iff discrete. In general by proof.
engines: none
formal: mathlib T0Space, T1Space, R1Space, T2Space, RegularSpace, T3Space, CompletelyRegularSpace, T35Space, NormalSpace, T4Space
needs: 082.topological-space
test: ℝ is normal. not: the cofinite topology on ℤ is T₂.
from: ; survey 2.8

### 082.kolmogorov-quotient
kind: universal
statement: X/~ with x ~ y iff they lie in the same open sets, the quotient space; it is T₀, X → X/~ is open, closed and a bijection on open sets, and every continuous map from X to a T₀ space factors uniquely.
as-functor: Top → Top_{T₀}, left adjoint to the inclusion.
why: none
origin: native
compute: finite X.
engines: none
formal: mathlib SeparationQuotient, SeparationQuotient.instT0Space, SeparationQuotient.isOpenMap_mk, SeparationQuotient.isClosedMap_mk, SeparationQuotient.lift, SeparationQuotient.continuous_lift_iff ; new for the functor and the adjunction
needs: 082.quotient-space 082.separation-axioms
test: Ind(X) ↦ point for X ≠ ∅. not: it is always Hausdorff.
from: ; Mathlib Topology/Separation/Basic.lean

### 082.is-sober
kind: decision
statement: Whether every irreducible closed set is cl{x} for exactly one x. Hausdorff ⇒ sober ⇒ T₀; T₁ and sober are independent. Sobrification X → pt O(X) is the reflection into sober spaces.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: native
compute: finite T₀ spaces are sober.
engines: none
formal: mathlib QuasiSober with T0Space, irreducibleSetEquivPoints, R1Space.quasiSober ; new for the sobrification as a reflection
needs: 082.opens-functor 082.kolmogorov-quotient
test: spectra of commutative rings. not: the cofinite topology on ℤ.
from: ; Mathlib Topology/Sober.lean

### 082.is-compact
kind: decision
statement: Whether every open cover has a finite subcover, no Hausdorff condition. Equivalent: every ultrafilter converges. Images of compact spaces are compact, closed subspaces of compact spaces are compact, and arbitrary products of compact spaces are compact (Tychonoff, using choice).
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms; preserved by surjections and all products.
why: finite subcover is the definition; products over any index set.
origin: native
compute: finite spaces: true. Otherwise by proof; decidable for finite simplicial complexes and polyhedra.
engines: none
formal: mathlib CompactSpace, isCompact_iff_finite_subcover, isCompact_iff_ultrafilter_le_nhds, IsCompact.image, IsClosed.isCompact, Pi.compactSpace
needs: 082.limit
test: {0,1}^ℕ. not: ℝ.
from: cat:topological_spaces:TopologicalSpaces.Compact cat:topological_spaces:TopologicalSpaces.Compact.CartesianProducts op:topological_spaces:TopologicalSpaces.Compact.CartesianProducts.extra_super_categories op:topological_spaces:TopologicalSpaces.SubcategoryMethods.Compact

### 082.is-connected
kind: decision
statement: Whether X ≠ ∅ and X is not a union of two disjoint nonempty open sets; equivalently each continuous map to Disc{0,1} is constant and X ≠ ∅. Images, and products of any family of connected spaces, are connected.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms; preserved by surjections and all products.
why: none
origin: native
compute: finite X: graph connectivity of the specialization preorder. Otherwise by proof; finite complexes: decidable.
engines: none
formal: mathlib ConnectedSpace, isPreconnected_iff_subset_of_disjoint, preconnectedSpace_of_forall_constant, IsConnected.image, instConnectedSpaceForall
needs: 082.discrete-and-indiscrete 082.limit
test: ℝ^ℕ. not: ℚ.
from: cat:topological_spaces:TopologicalSpaces.Connected cat:topological_spaces:TopologicalSpaces.Connected.CartesianProducts op:topological_spaces:TopologicalSpaces.Connected.CartesianProducts.extra_super_categories op:topological_spaces:TopologicalSpaces.SubcategoryMethods.Connected

### 082.components
kind: functor
statement: Components: maximal connected subspaces, closed, partitioning X. Path components π₀(X): classes of points joined by a path; each lies in a component. They agree when X is locally path connected. X is the coproduct of its components when these are open.
as-functor: Top → Sets for each; on locally connected spaces components are left adjoint to 082.discrete-and-indiscrete.
why: none
origin: native
compute: finite spaces and finite complexes: graph search.
engines: none
formal: mathlib ConnectedComponents, ZerothHomotopy
needs: 082.is-connected 082.quotient-space
test: ℚ has one component per point. not: ℚ is the topological disjoint union of its components.
from: ; survey 2.8

### 082.local-properties
kind: decision
statement: Locally compact: every point has a neighbourhood basis of compact sets. Locally connected, locally path connected: likewise with connected (path connected) sets. Irreducible: nonempty and not a union of two proper closed subsets. Noetherian: opens satisfy the ascending chain condition.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms
why: local compactness: compactness is the definition; Noetherian is a chain condition on opens, unrelated to |X|.
origin: native
compute: finite spaces are locally compact, locally path connected and Noetherian; irreducibility is decided from the specialization preorder.
engines: none
formal: mathlib LocallyCompactSpace, LocallyConnectedSpace, LocallyPathConnectedSpace, IrreducibleSpace, TopologicalSpace.NoetherianSpace
needs: 082.is-compact 082.is-connected
test: ℝ^n is locally compact. not: ℚ is locally compact.
from: ; survey 2.8

### 082.countability
kind: decision
statement: First countable: each point has a countable neighbourhood basis. Second countable: a countable basis; implies first countable, separable (a countable dense subset) and Lindelöf. A chosen countable basis is extra data and is the input of effective topology.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms; second countability passes to subspaces and countable products.
why: countability is the content.
origin: native
compute: with a chosen basis, opens are enumerated unions.
engines: none
formal: mathlib FirstCountableTopology, SecondCountableTopology, TopologicalSpace.SecondCountableTopology.to_firstCountableTopology, TopologicalSpace.SecondCountableTopology.to_separableSpace
needs: 082.generated-topology 045.countable
test: ℝ. not: an uncountable discrete space is second countable.
from: ; survey 2.8

### 082.mapping-space
kind: universal
statement: C(X,Y) with the compact-open topology. For X locally compact, Hom(Z×X, Y) ≅ Hom(Z, C(X,Y)) for all Z, Y, so −×X has a right adjoint. If X is not core-compact, then for some Y (the Sierpiński space) no topology on C(X,Y) has this property for all Z.
as-functor: (−×X) ⊣ C(X,−) for locally compact X; Top is not cartesian closed.
why: locally compact: ℚ has no exponential; truth. −×X has a right adjoint iff X is core-compact, which for sober X is the same as locally compact.
origin: native
compute: pointwise evaluation only.
engines: none
formal: mathlib ContinuousMap.curry, ContinuousMap.uncurry (X locally compact) ; new for the adjunction of functors on Top and the converse for spaces that are not core-compact
needs: 082.limit 082.local-properties
test: C(point, Y) ≅ Y. not: −×ℚ preserves all quotient maps.
from: ; Mathlib Topology/CompactOpen.lean

### 082.krull-dimension
kind: map
statement: Supremum of lengths n of chains Z₀ ⊊ … ⊊ Z_n of irreducible closed subsets; 0 for nonempty Hausdorff spaces, −∞ for ∅. Not the covering dimension.
as-functor: isomorphism-invariant value: functor Core(Top) → ℕ ∪ {−∞,∞} (a discrete category); not functorial for other morphisms; monotone for subspaces.
why: none
origin: native
compute: finite spaces: longest chain; spectra by commutative algebra.
engines: none
formal: mathlib topologicalKrullDim
needs: 082.local-properties 008.height-of-element
test: Spec ℤ has dimension 1. not: ℝ has Krull dimension 1.
from: ; Mathlib Topology/KrullDimension.lean

### 082.homotopy
kind: constructor
statement: f ≃ g if some H : X×[0,1] → Y restricts to f and g; an equivalence relation compatible with composition. Quotient: the homotopy category. Homotopy groups and homology belong to other categories.
as-functor: Top → hTop, universal functor inverting X×[0,1] → X.
why: none
origin: native
compute: undecidable for finite complexes, since triviality of the fundamental group reduces to it.
engines: none
formal: mathlib ContinuousMap.Homotopy, ContinuousMap.Homotopic.equivalence, ContinuousMap.Homotopic.comp ; new for the homotopy category and its universal property
needs: 082.limit 082.continuous-map
test: ℝ^n is homotopy equivalent to a point. not: the circle is homotopy equivalent to a point.
from: ; survey 2.8

### 082.sheaves-site
kind: functor
statement: The category of opens O(X) with open covers as a site; f ↦ the continuous functor f^{-1} between sites. Sheaves on X are owned by the category of sheaves.
as-functor: Top^op → sites.
why: none
origin: native
compute: none.
engines: none
formal: mathlib Opens.grothendieckTopology, TopologicalSpace.Opens.map, coverPreserving_opens_map ; new for the functor into a category of sites
needs: 082.opens-functor
test: a cover of ∅ may be empty. not: a finite cover condition is imposed.
from: ; survey 2.8

### 082.singular-homology
kind: functor
statement: S_n(X)=free abelian group on the continuous maps Δ^n→X, with d=Σ(−1)^i∂_i. H_n(X;A)=H_n(S(X)⊗A) and H^n(X;A)=H^n(Hom(S(X),A)) for an abelian group A. Homotopic maps induce equal maps; H_0(X;ℤ) is free on the path components.
as-functor: H_n(−;A):Top→Ab, covariant and additive in A; H^n(−;A):Top^op→Ab; both factor through the homotopy category.
why: none
origin: native
compute: X given as the realization of a finite simplicial or cubical complex: normalized chains and Smith form. For a general X no algorithm.
engines: Sage: homology, cohomology of cell complexes (https://github.com/sagemath/sage/blob/10.9/src/sage/topology/cell_complex.py)
formal: mathlib AlgebraicTopology.singularHomologyFunctor (coefficients in any A), TopCat.Homotopy.congr_homologyMap_singularChainComplexFunctor, TopCat.singularHomology₀Iso ; lean-categories LeanCategories/Topology/CohomologyRingData.lean:52 (cohomology groups on objects) ; new for the cohomology functor
needs: 082.homotopy 081.homology 081.tensor-complex 081.hom-complex 025.free
test: H₁ of the circle is ℤ and z↦z² induces multiplication by 2. not: H₁ of a wedge of two circles is its fundamental group.
from: ; Mathlib AlgebraicTopology/SingularHomology

### 082.sheaf-cohomology
kind: functor
statement: For a space X and a sheaf F of abelian groups, H^i(X,F) are the right derived functors of the global sections F(X). A short exact sequence of sheaves gives a long exact sequence. For f:Y→X there are maps H^i(X,F)→H^i(Y,f⁻¹F). For a locally contractible X and constant A, H^i(X,A)=082.singular-homology's H^i(X;A).
as-functor: H^i(X,−):Sh(X,Ab)→Ab; contravariant along the pairs (f, f⁻¹F→G).
why: locally contractible: for the Hawaiian earring the two differ in degree 1 (truth).
origin: native
compute: a finite open cover whose finite intersections have no higher cohomology, with finitely generated groups of sections: the Čech complex and Smith form.
engines: none
formal: mathlib CategoryTheory.Sheaf.H, CategoryTheory.Sheaf.H.longSequence_exact ; new for the maps along f:Y→X and the comparison with singular cohomology
needs: 082.sheaves-site 081.homology 081.k-projective-and-derived 081.long-exact-sequence 082.singular-homology
test: H¹ of the circle with constant coefficients ℤ is ℤ. not: H¹([0,1],F)=0 for every F (the extension by zero of ℤ from (0,1) gives ℤ).
from: ; Mathlib CategoryTheory/Sites/SheafCohomology
