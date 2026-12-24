# simplicial-sets: Simplicial sets
objects: functors X: Δ^op → Set, Δ = category of finite nonempty ordinals [n] = {0<…<n} and monotone maps; X_n = X([n]), faces d_i, degeneracies s_i
morphisms: natural transformations
kind: both-none
paired-with: simplicial-sets.from-nondegenerate, finite presentation data
equality: of simplices in X_n; of maps on nondegenerate simplices; homotopy is simplicial-sets.homotopy; weak equivalence is simplicial-sets.kan
forgets-to: simplicial-sets.realization simplicial-sets.chains
parallel-routes: chains of the nerve of an ordered complex against simplicial chains: simplicial-sets.from-ordered-complex


### simplicial-sets.simplicial-set
kind: constructor
statement: Data (X_n), d_i: X_n → X_{n−1}, s_i: X_n → X_{n+1} with d_id_j = d_{j−1}d_i (i<j), s_is_j = s_{j+1}s_i (i≤j), d_is_j = s_{j−1}d_i (i<j), id (i = j, j+1), s_jd_{i−1} (i>j+1). Yoneda: Hom(Δ^n,X) = X_n. ∂Δ^n and Λ^n_i are the unions of faces of Δ^n.
as-functor: Presheaf category; Yoneda embedding Δ → sSet.
why: none
origin: native
compute: Structure maps as functions; identity checked on generators.
engines: Sage: SimplicialSet (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); Sage: Simplex, Horn (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_examples.html); GAP HAP: SimplicialMap (https://github.com/gap-packages/hap/blob/master/lib/hap.gd)
formal: mathlib SSet, SSet.stdSimplex, SSet.boundary, SSet.horn
needs: 001.map 001.coproduct
test: Δ^n has (n+1)-choose-(k+1) nondegenerate k-simplices. not: the face identities alone determine a simplicial set.
from: cat:simplicial_sets:SimplicialSets cap:topology.remaining-constructive

### simplicial-sets.from-nondegenerate
kind: constructor
statement: Every x ∈ X_n is uniquely s^*y with s: [n] ↠ [m] and y nondegenerate (Eilenberg–Zilber). So X is given by nondegenerate simplices with faces of the form s_{i_1}…s_{i_r}y. X is finite: finitely many nondegenerate simplices; then every X_n is finite, and nonempty for all n if X ≠ ∅.
as-functor: Presentation of X as a colimit of standard simplices attached along boundaries.
why: finite: input format; the normal form holds for every X
origin: native
compute: Rewrite degeneracy words to s_{i_r}…s_{i_1}, i_r > … > i_1.
engines: Sage: AbstractSimplex, NonDegenerateSimplex, standardize_degeneracies, all_degeneracies (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); Sage: SimplicialSet_arbitrary.nondegenerate_simplices (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html)
formal: mathlib SSet.exists_nonDegenerate, SSet.unique_nonDegenerate_dim, SSet.unique_nonDegenerate_simplex, SSet.unique_nonDegenerate_map
needs: simplicial-sets.simplicial-set
test: S¹ = Δ¹/∂Δ¹: nondegenerate v, e with d_0e = d_1e = v. not: faces of nondegenerate simplices are nondegenerate.
from: cat:simplicial_sets:SimplicialSets.Finite op:simplicial_sets:SimplicialSets.ParentMethods.is_finite

### simplicial-sets.homset
kind: method
statement: Hom(X,Y) = natural transformations; composition is degreewise and End(X) is a monoid with unit (id_{X_n})_n. A map is determined by images of nondegenerate simplices; injective iff injective on X_n for all n.
as-functor: Hom: sSet^op × sSet → Set.
why: X finite, Y levelwise finite: enumeration of Hom(X,Y)
origin: native
compute: Assign images by increasing dimension subject to face equations.
engines: Sage: SimplicialSetHomset, SimplicialSetMorphism.is_injective, SimplicialSetMorphism.image (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_morphism.html)
formal: mathlib CategoryTheory.NatTrans
needs: simplicial-sets.from-nondegenerate 012.endomorphism-monoid
test: Hom(Δ¹,Δ¹) has 3 elements. not: Hom(S¹,Δ¹) contains a map onto Δ¹.
from: cat:simplicial_sets:SimplicialSets.Homsets op:simplicial_sets:SimplicialSets.Homsets.Endset.ParentMethods.one

### simplicial-sets.limits-colimits
kind: universal
statement: (lim X^i)_n = lim X^i_n, (colim X^i)_n = colim X^i_n: products, equalizers, pullbacks, coproducts, coequalizers, pushouts, quotients X/A.
as-functor: Evaluation X ↦ X_n preserves limits and colimits and jointly reflects isomorphisms.
why: finite products of finite X stay finite; infinite ones need not
origin: native
compute: Degreewise; nondegenerate simplices of X×Y are pairs with no common degeneracy.
engines: Sage: SimplicialSet_arbitrary.product, SimplicialSet_arbitrary.pushout, SimplicialSet_arbitrary.pullback, SimplicialSet_arbitrary.coproduct, SimplicialSet_arbitrary.quotient (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); Sage: SimplicialSetMorphism.equalizer, SimplicialSetMorphism.coequalizer (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_morphism.html)
formal: mathlib SSet
needs: simplicial-sets.simplicial-set 001.limit 001.colimit
test: Δ¹×Δ¹ has 2 nondegenerate 2-simplices. not: nondegenerate simplices of X×Y are pairs of nondegenerate ones.
from: cap:topology.remaining-constructive

### simplicial-sets.mapping-space
kind: universal
statement: Map(X,Y)_n = Hom(X×Δ^n,Y); Hom(X×Z,Y) = Hom(Z,Map(X,Y)); if Y is Kan so is Map(X,Y).
as-functor: Right adjoint of −×X; sSet is cartesian closed.
why: Y Kan: truth of the last clause, Map(pt,Δ¹) = Δ¹ is not Kan
origin: native
compute: Enumerate maps from prisms.
engines: Sage: SimplicialSetHomset (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_morphism.html)
formal: mathlib CategoryTheory.MonoidalClosed, SSet.instKanComplexObjIhom
needs: simplicial-sets.limits-colimits simplicial-sets.homset
test: Map(Δ⁰,Y) = Y. not: Map(X,Y)_n = Hom(X,Y) for all n (X = Δ⁰, Y = Δ¹, n = 1: 3 against 2).
from: cap:topology.remaining-constructive

### simplicial-sets.skeleton
kind: universal
statement: sk_n X = subobject generated by X_{≤n}; cosk_n X = right Kan extension of X|_{Δ≤n}; Hom(sk_nX,Y) = Hom(X,cosk_nY). dim X = sup of dimensions of nondegenerate simplices.
as-functor: sk_n ⊣ cosk_n; X = colim sk_nX.
why: none
origin: native
compute: Discard nondegenerate simplices above n.
engines: Sage: SimplicialSet_finite.n_skeleton (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html)
formal: mathlib SSet.skeleton, SSet.iSup_skeleton, SSet.coskAdj (truncation and coskeleton), SSet.HasDimensionLT
needs: simplicial-sets.from-nondegenerate
test: sk_{n−1}Δ^n = ∂Δ^n. not: dim(X×Y) = max(dim X,dim Y).
from: cap:topology.remaining-constructive

### simplicial-sets.from-ordered-complex
kind: functor
statement: Ordered simplicial complex K ↦ K_• with K_n = weakly increasing (v_0 ≤ … ≤ v_n) with {v_i} ∈ K; nondegenerate = strictly increasing. Its normalized chains equal simplicial chains of K for that order. Geometric realizations agree.
as-functor: Fully faithful functor from ordered complexes and simplicial maps weakly monotone on each face; products go to products.
why: none
origin: native
compute: List faces in order.
engines: Sage: SimplicialSet (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html)
formal: new ; mathlib PartOrd.nerveFunctor (the case of the order complex of a poset)
needs: simplicial-sets.chains simplicial-complexes.chains simplicial-complexes.ordered-product
test: Triangle boundary: 3 vertices, 3 edges. not: S¹ with one vertex and one edge comes from an ordered complex.
from: cap:topology.remaining-constructive

### simplicial-sets.nerve
kind: functor
statement: N(C)_n = Fun([n],C) = composable n-chains; X ≅ N(C) iff every inner horn has a unique filler. Left adjoint X ↦ hoX generated by edges with relations from X_2.
as-functor: Fully faithful functor Cat → sSet, right adjoint of ho.
why: finite C with chains of nonidentity morphisms of bounded length: only for finiteness of N(C); the functor needs no hypothesis
origin: native
compute: Chains of composable nonidentity morphisms.
engines: Sage: Nerve (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_examples.html); Sage: ClassifyingSpace (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_examples.html)
formal: mathlib CategoryTheory.nerve, CategoryTheory.nerveAdjunction, CategoryTheory.nerveFunctor.fullyfaithful, CategoryTheory.Nerve.isStrictSegal ; new for the criterion by unique inner horn fillers
needs: simplicial-sets.simplicial-set 012.nerve categories.category
test: N([n]) = Δ^n; N(ℤ/2) has one nondegenerate simplex in each degree. not: N(C) is Kan for every category C.
from: cap:topology.remaining-constructive

### simplicial-sets.realization
kind: universal
statement: |X| = ∫^n X_n × |Δ^n|; Sing(T)_n = Top(|Δ^n|,T); Hom(|X|,T) = Hom(X,Sing T). |X| is a CW complex with one n-cell for each nondegenerate n-simplex; |X×Y| → |X|×|Y| is a homeomorphism for the compactly generated product.
as-functor: |−| ⊣ Sing.
why: the product topology is compactly generated (one factor locally finite, or both countable): truth for the ordinary product
origin: native
compute: Cell data from nondegenerate simplices.
engines: none
formal: mathlib SSet.toTop, sSetTopAdj, SSet.relativeCellComplex (cells of X, before realization) ; new for the CW structure of |X| and the product homeomorphism
needs: simplicial-sets.simplicial-set 082.colimit cw-complexes.complex
test: |Δ¹/∂Δ¹| = S¹. not: Sing(T) is finite for T = S¹.
from: cap:topology.remaining-constructive

### simplicial-sets.kan
kind: decision
statement: Kan: every horn Λ^n_i → X, n ≥ 1, 0 ≤ i ≤ n, extends to Δ^n; quasicategory: for 0 < i < n. Sing(T) and simplicial groups are Kan. Kan complexes and simplicial homotopy classes ≃ CW complexes and homotopy classes. Replacement X → Ex^∞X.
as-functor: Full subcategory; Ex^∞ is a fibrant replacement functor preserving finite products.
why: none
origin: native
compute: Finite horn check only for coskeletal X; no general test for infinite X.
engines: none
formal: mathlib SSet.KanComplex
needs: simplicial-sets.simplicial-set simplicial-sets.realization
test: Δ¹ is not Kan: Λ²_0 with edges 0→0, 0→1 is filled but 0→1, 0→0 is not. not: ∂Δ² is a quasicategory.
from: cap:topology.remaining-constructive

### simplicial-sets.homotopy
kind: cell
statement: H: X×Δ¹ → Y from f to g. For Y Kan this is an equivalence relation on Hom(X,Y); in general take the generated one. π_0X = coequalizer of d_0,d_1: X_1 ⇉ X_0.
as-functor: 2-cells; π_0 is left adjoint to constant simplicial sets and preserves finite products.
why: Y Kan: truth of symmetry and transitivity
origin: native
compute: π_0 by union-find on edges.
engines: Sage: SimplicialSet_arbitrary.is_connected, SimplicialSet_arbitrary.graph (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html)
formal: mathlib SSet.Homotopy, SSet.π₀Functor
needs: simplicial-sets.kan simplicial-sets.limits-colimits
test: The two maps Δ⁰ → Δ¹ are homotopic from 0 to 1. not: homotopic from 1 to 0 in one step.
from: cap:topology.remaining-constructive

### simplicial-sets.chains
kind: functor
statement: Normalized chains N_n(X;R) = R[X_n]/R[degenerate], ∂ = Σ(−1)^id_i; the quotient from the unnormalized complex is a homotopy equivalence. H_*(X;R) = H_*(|X|;R).
as-functor: Functor to complexes of R-modules; sends weak equivalences to quasi-isomorphisms.
why: finite: matrices finite; levelwise finite suffices for each degree
origin: native
compute: Sparse boundary on nondegenerate simplices; Smith form for homology.
engines: Sage: SimplicialSet_arbitrary.chain_complex, SimplicialSet_arbitrary.homology, SimplicialSet_arbitrary.cohomology, SimplicialSet_arbitrary.betti (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); GAP HAP: ChainComplexOfSimplicialGroup (https://github.com/gap-packages/hap/blob/master/lib/SimplicialGroups/hapbar.gd)
formal: mathlib SSet.normalizedChainComplex, SSet.homotopyEquivNormalizedChainComplex, SSet.homology ; new for the comparison with |X|
needs: simplicial-sets.from-nondegenerate 081.dold-kan 081.homology
test: Dunce-type set with d_0t = e, d_1t = e, d_2t = e: H_* = H_*(pt). not: ∂t = 0 there.
from: cap:topology.remaining-constructive

### simplicial-sets.eilenberg-zilber
kind: cell
statement: Shuffle map N(X)⊗N(Y) → N(X×Y) and Alexander–Whitney AW: N(X×Y) → N(X)⊗N(Y), AW(x,y) = Σ d_{p+1}…d_nx ⊗ d_0^py; AW∘Sh = id, Sh∘AW ≃ id by a natural homotopy. Cup product via AW and the diagonal; Steenrod squares by higher diagonals.
as-functor: Natural contraction; Sh is lax symmetric monoidal, AW only comonoidal.
why: none
origin: native
compute: Sum over (p,q)-shuffles.
engines: Sage: SimplicialSet_arbitrary.alexander_whitney (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); Sage: GenericCellComplex.cohomology_ring (https://doc.sagemath.org/html/en/reference/topology/sage/topology/cell_complex.html)
formal: lean-categories LeanCategories/Homological/AlexanderWhitney.lean (degreewise Alexander–Whitney and shuffle components of a bisimplicial object) ; new for the chain maps, the contraction and the products
needs: simplicial-sets.chains 081.tensor-complex 081.contraction steenrod-algebras.forget-to-hopf-algebras
test: S¹×S¹: cup product of the degree 1 classes generates H². not: the cochain cup product is commutative.
from: cap:topology.remaining-constructive

### simplicial-sets.constructions
kind: functor
statement: Unreduced cone CX = X×Δ¹/X×{1}; suspension CX/X; mapping cylinder and cone of f; mapping torus of an endomorphism; join (X*Y)_n = ⊔_{i+j=n−1}X_i×Y_j with X_{−1} = pt; disjoint union.
as-functor: Functors of X (or of the arrow f); join is monoidal with unit ∅.
why: none
origin: native
compute: Pushouts of finite presentations.
engines: Sage: SimplicialSet_arbitrary.cone, SimplicialSet_arbitrary.suspension, SimplicialSet_arbitrary.join (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set.html); Sage: SimplicialSetMorphism.mapping_cone (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_morphism.html)
formal: new
needs: simplicial-sets.limits-colimits
test: Δ^m * Δ^n = Δ^{m+n+1}. not: the join is commutative up to isomorphism of simplicial sets.
from: cap:topology.remaining-constructive

### simplicial-sets.examples
kind: constructor
statement: Finite models with stated nondegenerate simplices: Δ^n, ∂Δ^n, Λ^n_i, S^n (one vertex, one n-simplex), torus, Klein bottle, ℝP^n (one simplex in each degree ≤ n), ℂP^n skeleta for n ≤ 4, presentation 2-complex of a group, Hopf map S³ → S², BG for a finite monoid (levelwise finite).
as-functor: Points of the groupoid; BG is functorial in G.
why: finite n: finiteness; ℝP^∞ and BG are infinite with finite skeleta
origin: native
compute: Stored face tables, homology check.
engines: Sage: Sphere, Torus, RealProjectiveSpace, ComplexProjectiveSpace, HopfMap, ClassifyingSpace, PresentationComplex (https://doc.sagemath.org/html/en/reference/topology/sage/topology/simplicial_set_examples.html)
formal: mathlib SSet.S1, SSet.stdSimplex, SSet.boundary, SSet.horn ; new for the other models
needs: simplicial-sets.from-nondegenerate simplicial-sets.nerve
test: H_*(ℝP³;ℤ) = ℤ, ℤ/2, 0, ℤ. not: the minimal S² is the boundary of a 3-simplex.
from: cap:topology.remaining-constructive
