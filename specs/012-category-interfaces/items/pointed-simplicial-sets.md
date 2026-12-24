# pointed-simplicial-sets: Pointed simplicial sets
objects: (X,x) with x ∈ X_0, equivalently a map Δ⁰ → X
morphisms: simplicial maps f with f(x) = x'
kind: chosen
paired-with: nonempty simplicial sets (existence of a point), functor pointed-simplicial-sets.forget
equality: as simplicial sets and of base points
forgets-to: pointed-simplicial-sets.forget
parallel-routes: realization then base point against base point then realization: equal


### pointed-simplicial-sets.set-base-point
kind: constructor
statement: X with a chosen x ∈ X_0. X is pointed as extra data; the property available without a choice is X ≠ ∅. The base point as a map: b: Δ⁰ → X, b(0) = x, and s_0^nx in degree n.
as-functor: Coslice category Δ⁰/sSet; the choices for X are the fibre X_0 of pointed-simplicial-sets.forget.
why: none
origin: native
compute: Record the vertex.
engines: Sage: SimplicialSets.ParentMethods.is_pointed, SimplicialSets.ParentMethods.set_base_point, SimplicialSets.Pointed.ParentMethods.base_point, SimplicialSets.Pointed.ParentMethods.base_point_map (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html)
formal: new (coslice under Δ⁰, CategoryTheory.Under)
needs: simplicial-sets.simplicial-set 062.point
test: Δ¹ has 2 base points, not isomorphic as pointed objects. not: every simplicial set can be pointed.
from: op:simplicial_sets:SimplicialSets.ParentMethods.set_base_point op:simplicial_sets:SimplicialSets.ParentMethods.is_pointed cat:simplicial_sets:SimplicialSets.Pointed op:simplicial_sets:SimplicialSets.SubcategoryMethods.Pointed op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.base_point op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.base_point_map

### pointed-simplicial-sets.forget
kind: functor
statement: (X,x) ↦ X.
as-functor: Faithful, conservative; left adjoint X ↦ X_+ = X ⊔ Δ⁰; preserves limits and connected colimits.
why: none
origin: native
compute: Drop the vertex.
engines: Sage: SimplicialSets.Pointed.Finite.ParentMethods.unset_base_point (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html)
formal: new (CategoryTheory.Under.forget)
needs: pointed-simplicial-sets.set-base-point
test: ((S¹)_+ forgotten) has 2 components. not: preserves coproducts.
from: op:simplicial_sets:SimplicialSets.Pointed.Finite.ParentMethods.unset_base_point

### pointed-simplicial-sets.limits-colimits
kind: universal
statement: Limits as for simplicial sets with base point (x_i); coproduct = wedge ⋁X_i = ⊔X_i/(x_i ~ x_j); Δ⁰ is a zero object; pushouts and quotients as for simplicial sets.
as-functor: Bicomplete pointed category.
why: finite: a finite wedge or product of finite sets is finite
origin: native
compute: Merge base vertices.
engines: Sage: SimplicialSet_arbitrary.wedge (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); Sage: WedgeOfSimplicialSets, ProductOfSimplicialSets_finite.wedge_as_subset (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_constructions.html)
formal: mathlib CategoryTheory.Under.hasLimit_of_hasLimit_comp_forget, CategoryTheory.Under.createsLimitsOfSize, CategoryTheory.Under.instHasColimitsOfSizeOfHasWidePushouts, CategoryTheory.Under.createsColimitsOfShapeForgetOfIsConnected, CategoryTheory.Under.mkIdInitial (existence, for the coslice under Δ⁰) ; new for the description as wedge
needs: pointed-simplicial-sets.set-base-point simplicial-sets.limits-colimits
test: S¹∨S¹: one vertex, 2 edges. not: X∨Y → X×Y is an isomorphism for X = Y = S¹.
from: cat:simplicial_sets:SimplicialSets.Pointed.Finite

### pointed-simplicial-sets.smash
kind: functor
statement: X∧Y = X×Y/X∨Y; unit S⁰ = Δ⁰_+; Hom_*(X∧Y,Z) = Hom_*(X,Map_*(Y,Z)); associative and symmetric; |X∧Y| = |X|∧|Y| in compactly generated spaces.
as-functor: Closed symmetric monoidal structure; X ↦ X_+ is strong monoidal from ×.
why: none
origin: native
compute: Collapse pairs with a base coordinate.
engines: Sage: SimplicialSets.Pointed.Finite.ParentMethods.smash_product (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html); Sage: SmashProductOfSimplicialSets_finite (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_constructions.html)
formal: lean-categories LeanCategories.Topology.smashObj, LeanCategories.Topology.smashMap (the smash product of based topological spaces) ; new for pointed simplicial sets, the adjunction and the comparison under realization
needs: pointed-simplicial-sets.limits-colimits simplicial-sets.mapping-space
test: H̃_2(S¹∧S¹) = ℤ. not: S¹∧S¹ is isomorphic to the minimal S² as a simplicial set.
from: op:simplicial_sets:SimplicialSets.Pointed.Finite.ParentMethods.smash_product

### pointed-simplicial-sets.fat-wedge
kind: method
statement: T^n(X) = {(x_1,…,x_n) ∈ X^n : some x_i in the image of the base point}; X^n/T^n(X) = X^{∧n}; T²(X) = X∨X; T¹(X) = Δ⁰.
as-functor: Subfunctor of X ↦ X^n on pointed maps.
why: none
origin: native
compute: Union of n coordinate subcomplexes.
engines: Sage: SimplicialSets.Pointed.Finite.ParentMethods.fat_wedge (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html); Sage: ProductOfSimplicialSets_finite.fat_wedge_as_subset (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_constructions.html)
formal: new from SSet.Subcomplex (subcomplex of a power)
needs: pointed-simplicial-sets.smash pointed-simplicial-sets.limits-colimits
test: T³(S¹) is the 2-skeleton of the 3-torus: H_2 = ℤ³, H_3 = 0. not: T³(X) = X∨X∨X.
from: op:simplicial_sets:SimplicialSets.Pointed.Finite.ParentMethods.fat_wedge

### pointed-simplicial-sets.suspension-loop
kind: universal
statement: ΣX = S¹∧X, S¹ = Δ¹/∂Δ¹; ΩY = Map_*(S¹,Y) for Y Kan; reduced cone X∧Δ¹, Δ¹ pointed at 0; cofibre sequence X → Y → C_f → ΣX. H̃_{n+1}(ΣX) = H̃_n(X).
as-functor: Σ ⊣ Ω on pointed simplicial sets.
why: Y Kan: truth, so that ΩY has the homotopy type of the loop space
origin: native
compute: Smash with S¹.
engines: Sage: SuspensionOfSimplicialSet (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_constructions.html); Sage: SimplicialSet_arbitrary.suspension (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html)
formal: new (adjunction)
needs: pointed-simplicial-sets.smash simplicial-sets.constructions simplicial-sets.kan
test: ΣS¹ has the homology of S². not: Ω of the minimal S¹ (not Kan) models Ω|S¹|.
from: cap:topology.remaining-constructive

### pointed-simplicial-sets.homotopy-groups
kind: method
statement: X Kan: π_n(X,x) = {s ∈ X_n : d_is = s_0^{n−1}x for all i}/homotopy relative to the boundary, group for n ≥ 1, abelian for n ≥ 2; general X: π_n(Ex^∞X) = π_n(|X|,x). Long exact sequence of a Kan fibration.
as-functor: Functor to groups; jointly with π_0 at all base points detects weak equivalences of Kan complexes.
why: X Kan: truth of the direct formula, the minimal S¹ has no simplex representing 2 ∈ π_1
origin: native
compute: For X finite with X simply connected: Postnikov tower with effective homology; no algorithm exists for all finite X since π_1 = 1 is undecidable.
engines: Sage: KenzoSimplicialSet.homotopy_group (https://doc.sagemath.org/html/en/reference/interfaces/sage/interfaces/kenzo.html); GAP HAP: HomotopyGroup (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib SSet.PtSimplex, SSet.PtSimplex.RelStruct, SSet.PtSimplex.MulStruct (representatives, homotopy and product relations), HomotopyGroup.group, HomotopyGroup.commGroup (topological spaces) ; new for the groups of a Kan complex, Ex^∞ and the long exact sequence
needs: pointed-simplicial-sets.set-base-point simplicial-sets.kan presented-groups.decision-limits
test: π_3(S²) = ℤ, π_4(S³) = ℤ/2. not: π_n of a finite complex is always finitely generated (π_2(S¹∨S²)).
from: cap:topology.remaining-constructive

### pointed-simplicial-sets.fundamental-group
kind: method
statement: X connected: π_1(|X|,x) = generators X_1 nondegenerate, relations: edges of a maximal tree = 1 and d_2(t)·d_0(t) = d_1(t) for nondegenerate t ∈ X_2, a degenerate edge being 1. Product = path composition left to right.
as-functor: Functor to groups; preserves finite products and wedges go to free products.
why: finite 2-skeleton: finite presentation
origin: derived simplicial-sets.realization topological-manifolds.fundamental-group
compute: Spanning tree, then relators; Tietze simplification.
engines: Sage: SimplicialSets.Pointed.ParentMethods.fundamental_group (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html); GAP HAP: FundamentalGroup (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib SSet.FundamentalGroupoid, SSet.FundamentalGroupoid.homMk, SSet.FundamentalGroupoid.desc (the groupoid presented by edges and 2-simplices) ; new for the presentation by a maximal tree and the comparison with π_1(|X|,x)
needs: pointed-simplicial-sets.homotopy-groups presented-groups.presentation
test: Torus: ⟨a,b,c | ab = c, ba = c⟩ = ℤ². not: depends on X_3.
from: op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.fundamental_group

### pointed-simplicial-sets.is-simply-connected
kind: decision
statement: X connected and π_1(X,x) = 1. Undecidable for finite X; a presentation simplified to the empty one proves truth, a finite nontrivial quotient or nonzero H_1 proves falsity.
as-functor: Property invariant under weak equivalence.
why: finite: input; undecidable since every finitely presented group occurs
origin: native
compute: Tietze moves, coset enumeration, H_1; answer true, false or not settled by the search bound.
engines: Sage: SimplicialSets.Pointed.ParentMethods.is_simply_connected (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html)
formal: mathlib SimplyConnectedSpace (of the realization SSet.toTop)
needs: pointed-simplicial-sets.fundamental-group presented-groups.decision-limits
test: S² true, ℝP² false. not: H_1 = 0 implies simply connected (Poincaré sphere).
from: op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.is_simply_connected

### pointed-simplicial-sets.connectivity
kind: method
statement: X is n-connected: nonempty and π_i(X) = 0 for i ≤ n. conn X = sup of such n, ∞ if weakly contractible. For X simply connected: conn X = (least i ≥ 2 with H̃_i(X;ℤ) ≠ 0) − 1.
as-functor: Invariant under weak equivalence; conn(X∧Y) ≥ conn X+conn Y+1.
why: simply connected: truth of the homology formula (Hurewicz)
origin: native
compute: After π_1 = 1: first nonzero integral homology group.
engines: Sage: SimplicialSets.Pointed.ParentMethods.connectivity (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html)
formal: lean-categories LeanCategories.Topology.IsNConnected (based topological spaces, definition) ; new for conn X and its computation by homology
needs: pointed-simplicial-sets.is-simply-connected pointed-simplicial-sets.hurewicz
test: conn S^n = n−1; Sage returns the degree n of the first nonzero homotopy group instead. not: ℝP² has connectivity 1.
from: op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.connectivity

### pointed-simplicial-sets.hurewicz
kind: theorem
statement: h: π_n(X,x) → H̃_n(X;ℤ), [s] ↦ [s]. X (n−1)-connected: n = 1: H_1 = π_1^{ab}; n ≥ 2: h is an isomorphism, and H̃_i = 0 for i < n; h is onto in degree n+1.
as-functor: Natural transformation π_n → H_n.
why: (n−1)-connected: truth, π_2(S¹∨S²) = ℤ[t^{±1}] → H_2 = ℤ is not injective
origin: native
compute: Lift cycles in the first nonzero degree.
engines: Sage: SimplicialSet_arbitrary.homology (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html)
formal: new (Hurewicz)
needs: pointed-simplicial-sets.homotopy-groups simplicial-sets.chains
test: π_n(S^n) = ℤ. not: h is injective in degree n+1 (π_3(S²) = ℤ, H_3 = 0).
from: cap:topology.remaining-constructive

### pointed-simplicial-sets.covers
kind: functor
statement: X connected, G = π_1(X,x). For a G-set S: X_S = {(y,s)} with (X_S)_n = X_n×S and d_0(y,s) = (d_0y, g(y)^{−1}s), d_i(y,s) = (d_iy,s), g(y) the class of the edge from vertex 0 to vertex 1 closed by the tree. An epimorphism χ: G → Q with S = Q gives a regular cover with group Q.
as-functor: Equivalence of G-sets with coverings of X; pointed connected covers ↔ subgroups.
why: Q finite: X_S finite if X is
origin: native
compute: Twisted product with the listed action.
engines: Sage: SimplicialSets.Pointed.ParentMethods.cover, SimplicialSets.Pointed.ParentMethods.covering_map (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html)
formal: mathlib IsCoveringMap, IsCoveringMap.monodromyFunctor (topological covering maps and the action of π_1 on the fibres) ; new for the cover X_S of a G-set S
needs: pointed-simplicial-sets.fundamental-group 074.g-set
test: ℝP² with ℤ/2 → ℤ/2: cover S², χ = 2. not: a nonconnected S gives a connected cover.
from: op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.cover op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.covering_map

### pointed-simplicial-sets.universal-cover
kind: method
statement: X̃ = X_S for S = G acting on itself, with projection X̃ → X; X̃ simply connected; G = deck group; H_2(X̃) = π_2(X).
as-functor: Functor on connected pointed simplicial sets; initial among pointed connected covers.
why: G finite: X̃ is finite if X is; for infinite G it exists and is infinite
origin: derived pointed-simplicial-sets.covers 074.regular-action
compute: Coset table of the trivial subgroup.
engines: Sage: SimplicialSets.Pointed.ParentMethods.universal_cover, SimplicialSets.Pointed.ParentMethods.universal_cover_map (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html); GAP HAP: UniversalCover (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib IsCoveringMap ; lean-categories LeanCategories.Topology.IsUniversalCover, LeanCategories.Topology.deckGroup (definitions) ; new for the construction and H_2(X̃) = π_2(X)
needs: pointed-simplicial-sets.covers presented-groups.coset-enumeration
test: Universal cover of ℝP³ has the homology of S³. not: is a finite simplicial set for the torus.
from: op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.universal_cover op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.universal_cover_map

### pointed-simplicial-sets.twisted-chains
kind: functor
statement: For an R[G]-module M, G = π_1(X,x): N_n(X;M) = M⊗R[nondegenerate X_n], ∂(m⊗y) = m·g(y)⊗d_0y + Σ_{i≥1}(−1)^i m⊗d_iy (right module M) ≅ M⊗_{R[G]}N(X̃;R). H_*(X;M). For M = R[G^{ab}]: a module over the group ring, Laurent polynomials if G^{ab} is free.
as-functor: Bifunctor in X and M; long exact sequences in M.
why: R[G^{ab}] Noetherian: finite presentation of H_n for finite X
origin: native
compute: Matrices over the group ring; Gröbner bases over Laurent polynomials.
engines: Sage: SimplicialSets.Pointed.ParentMethods.twisted_chain_complex, SimplicialSets.Pointed.ParentMethods.twisted_homology (https://doc.sagemath.org/html/en/reference/categories/sage/categories/simplicial_sets.html); GAP HAP: ChainComplexOfUniversalCover (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: new from SSet.homotopyEquivNormalizedChainComplex (untwisted normalized chains; local coefficients missing)
needs: pointed-simplicial-sets.covers 084.object 081.object
test: S¹ with M = ℤ[t^{±1}]: ∂ = t−1, H_0 = ℤ, H_1 = 0. not: H_n(X;M) = H_n(X;ℤ)⊗M.
from: op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.twisted_chain_complex op:simplicial_sets:SimplicialSets.Pointed.ParentMethods.twisted_homology
