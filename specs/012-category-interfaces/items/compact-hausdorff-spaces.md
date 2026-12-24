# compact-hausdorff-spaces: Compact Hausdorff spaces
objects: a space that is compact and Hausdorff; it is then normal.
morphisms: continuous maps; full subcategory. Every such map is closed, and bijective ones are homeomorphisms.
kind: both-none
paired-with: none
equality: as in hausdorff-spaces.
forgets-to: compact-hausdorff-spaces.forget-to-topological-spaces compact-hausdorff-spaces.forget-to-uniform-spaces
parallel-routes: (compact-hausdorff-spaces.forget-to-uniform-spaces then uniform-spaces.to-topological-spaces) and compact-hausdorff-spaces.forget-to-topological-spaces: cell compact-hausdorff-spaces.uniform-route-comparison

### compact-hausdorff-spaces.is-compact-hausdorff
kind: decision
statement: Whether X is compact and Hausdorff; the constructor.
as-functor: isomorphism-invariant truth value: functor Core(Top) → Ω (Ω discrete); not functorial for other morphisms
why: none
origin: derived 082.is-compact hausdorff-spaces.forget-to-topological-spaces
compute: by proof; finite X iff discrete.
engines: none
formal: mathlib CompHaus
needs: 082.is-compact hausdorff-spaces.is-hausdorff
test: [0,1]. not: the Sierpiński space.
from: ; Mathlib Topology/Category/CompHaus/Basic.lean

### compact-hausdorff-spaces.forget-to-topological-spaces
kind: functor
statement: Full inclusion CompHaus ⊂ Top, right adjoint of compact-hausdorff-spaces.stone-cech; creates limits.
as-functor: monadic over Sets: algebras for the ultrafilter monad.
why: choice: that infinite products of compact Hausdorff spaces are compact uses the ultrafilter lemma, and that a product of nonempty ones is nonempty uses it too.
origin: native
compute: immediate.
engines: none
formal: mathlib compHausToTop, CompHausLike.fullyFaithfulCompHausLikeToTop, compHausToTop.reflective, compHausToTop.createsLimits
needs: compact-hausdorff-spaces.is-compact-hausdorff
test: an arbitrary product of copies of [0,1]. not: infinite coproducts in CompHaus are those of Top.
from: ; Mathlib Topology/Category/CompHaus/Basic.lean

### compact-hausdorff-spaces.closed-map-theorem
kind: theorem
statement: A continuous map from a compact to a Hausdorff space is closed; so a bijective one is a homeomorphism and a surjective one a quotient map.
as-functor: CompHaus → Sets is conservative.
why: none
origin: native
compute: none needed.
engines: none
formal: mathlib Continuous.isClosedMap, Continuous.homeoOfEquivCompactToT2, IsClosedMap.isQuotientMap
needs: compact-hausdorff-spaces.is-compact-hausdorff 082.homeomorphism
test: [0,1]/(0~1) → circle is a homeomorphism. not: [0,1) → circle is a homeomorphism.
from: ; Mathlib Topology/Separation/Hausdorff.lean

### compact-hausdorff-spaces.limit-and-colimit
kind: universal
statement: Limits as in Top. Finite coproducts as in Top; general colimits are compact-hausdorff-spaces.stone-cech of the colimit in Top.
as-functor: lim and colim on Fun(J,CompHaus), J small.
why: none
origin: derived 082.limit compact-hausdorff-spaces.forget-to-topological-spaces
compute: none in general; inverse limits of finite sets through their stages.
engines: none
formal: mathlib CompHaus.limitCone
needs: 082.limit compact-hausdorff-spaces.stone-cech 082.colimit
test: an inverse limit of nonempty compact Hausdorff spaces is nonempty. not: ∐_ℕ point is ℕ in CompHaus.
from: ; Mathlib Topology/Category/CompHaus/Basic.lean

### compact-hausdorff-spaces.stone-cech
kind: universal
statement: β X compact Hausdorff with X → βX: every continuous map from X to a compact Hausdorff space extends uniquely. X → βX is an embedding iff X is completely regular and T₀.
as-functor: β : Top → CompHaus, left adjoint to the inclusion.
why: choice: compactness of βX for infinite X uses the ultrafilter lemma; without it β(ℕ) as a set of ultrafilters could consist of the principal ones.
origin: native
compute: none for infinite X; β of a finite discrete space is itself.
engines: none
formal: mathlib topToCompHaus, stoneCechEquivalence, StoneCech, stoneCechExtend, t35Space_iff_isEmbedding_stoneCechUnit
needs: compact-hausdorff-spaces.forget-to-topological-spaces
test: β(ℕ) = ultrafilters on ℕ. not: β((0,1)) = [0,1].
from: ; Mathlib Topology/Compactification/StoneCech.lean

### compact-hausdorff-spaces.one-point-compactification
kind: constructor
statement: X⁺ = X ∪ {∞}, neighbourhoods of ∞ the complements of closed compact sets. Compact for every X; Hausdorff iff X is locally compact Hausdorff. For compact X the point ∞ is isolated.
as-functor: functor on proper maps, not on all continuous maps.
why: none
origin: native
compute: with a description of compact sets.
engines: none
formal: mathlib OnePoint, OnePoint.instCompactSpace, OnePoint.instNormalSpaceOfWeaklyLocallyCompactSpaceOfR1Space, OnePoint.instT1Space, OnePoint.isOpen_compl_image_coe ; new for X locally compact Hausdorff when OnePoint X is Hausdorff
needs: compact-hausdorff-spaces.is-compact-hausdorff 082.local-properties
test: ℝ^n ↦ the n-sphere. not: ℚ⁺ is Hausdorff.
from: ; Mathlib Topology/Compactification/OnePoint/Basic.lean

### compact-hausdorff-spaces.forget-to-uniform-spaces
kind: functor
statement: The unique uniformity inducing the topology of a compact Hausdorff space: all neighbourhoods of the diagonal. Continuous maps are uniformly continuous.
as-functor: CompHaus → Unif, fully faithful.
why: none
origin: native
compute: as given.
engines: none
formal: mathlib uniformSpaceOfCompactR1, unique_uniformity_of_compact, nhdsSet_diagonal_eq_uniformity, CompactSpace.uniformContinuous_of_continuous ; new for the functor to UniformSpaceCat
needs: uniform-spaces.uniform-space compact-hausdorff-spaces.is-compact-hausdorff
test: continuous functions on [0,1] are uniformly continuous. not: x² is uniformly continuous on ℝ.
from: ; Mathlib Topology/UniformSpace/Compact.lean

### compact-hausdorff-spaces.uniform-route-comparison
kind: cell
statement: The topology underlying the uniformity of X is the given one: identity comparison.
as-functor: invertible 2-cell.
why: none
origin: native
compute: identity.
engines: none
formal: new identity 2-cell
needs: compact-hausdorff-spaces.forget-to-uniform-spaces uniform-spaces.to-topological-spaces compact-hausdorff-spaces.forget-to-topological-spaces
test: identity at [0,1]. not: another compatible uniformity exists on [0,1].
from: ; owner of parallel routes

### compact-hausdorff-spaces.gelfand-duality
kind: functor
statement: X ↦ C(X,ℂ), a commutative unital C*-algebra; X ≅ its character space. Contravariant equivalence with commutative unital C*-algebras; the algebra side belongs to that category.
as-functor: CompHaus^op ≃ commutative unital C*-algebras.
why: none
origin: native
compute: none.
engines: none
formal: mathlib WeakDual.CharacterSpace.homeoEval, gelfandStarTransform, WeakDual.CharacterSpace.homeoEval_naturality, gelfandStarTransform_naturality ; new for the bundled equivalence of categories
needs: compact-hausdorff-spaces.is-compact-hausdorff
test: C(two points) = ℂ². not: every commutative ring is some C(X,ℂ).
from: ; Mathlib Analysis/CStarAlgebra/GelfandDuality.lean

### compact-hausdorff-spaces.closed-equivalence-quotient
kind: universal
statement: For X compact Hausdorff and an equivalence relation R ⊆ X×X, the quotient space X/R is Hausdorff iff R is closed, and then it is the coequalizer of R ⇉ X in CompHaus with kernel pair R. Every surjection X → Y in CompHaus is the quotient by its kernel pair. For any R the coequalizer in CompHaus is the quotient by the least closed equivalence relation containing R.
as-functor: closed equivalence relations on X ↔ quotient objects of X; CompHaus is an exact category.
why: closed: truth, ℝ/ℤ modulo the image of ℚ has the indiscrete topology.
origin: native
compute: none for general input.
engines: none
formal: mathlib CompHaus.effectiveEpi_tfae (every surjection is the quotient by its kernel pair), T2Quotient (the largest Hausdorff quotient) ; new for X/R Hausdorff iff R closed
needs: compact-hausdorff-spaces.is-compact-hausdorff compact-hausdorff-spaces.closed-map-theorem 082.quotient-space
test: [0,1] with 0 ~ 1 gives the circle. not: X/R is Hausdorff for every equivalence relation R.
from: ; Bourbaki, General Topology I §10.4; Mathlib Topology/Separation/Hausdorff.lean

### compact-hausdorff-spaces.urysohn-tietze
kind: theorem
statement: For X normal, in particular compact Hausdorff: disjoint closed A, B ⊆ X have a continuous f : X → [0,1] with f = 0 on A and f = 1 on B (Urysohn); every continuous g : A → ℝ on a closed A extends to X, with values in [a,b] if g has values in [a,b] (Tietze).
as-functor: C(X,ℝ) → C(A,ℝ) is surjective for closed A ⊆ X; [0,1] is a cogenerator of CompHaus and injective for closed embeddings.
why: closed: truth, 1/x on (0,1] does not extend to [0,1]. The proof uses dependent choice.
origin: native
compute: in a metric space f = d(x,A)/(d(x,A)+d(x,B)) for A, B nonempty; otherwise none.
engines: none
formal: mathlib exists_continuous_zero_one_of_isClosed, ContinuousMap.exists_restrict_eq, ContinuousMap.exists_restrict_eq_forall_mem_of_closed
needs: compact-hausdorff-spaces.is-compact-hausdorff 082.separation-axioms
test: points of a compact Hausdorff space are separated by maps to [0,1]. not: the extension of g is unique.
from: ; Mathlib Topology/UrysohnsLemma.lean, Topology/TietzeExtension.lean
