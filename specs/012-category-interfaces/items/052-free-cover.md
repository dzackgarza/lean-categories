# 052-free-cover: Modules with a chosen finite generating family
objects: triples (n, M, q) with n ∈ ℕ, M a left R-module and q : R^n ↠ M surjective; equivalently an n-tuple (a_0,…,a_{n−1}) of generators. n = 0 is allowed and forces M = 0. For fixed n this is FreeCover(R, Fin n).
morphisms: as in 051: (σ : Fin n → Fin m, f : M → N linear) with f(a_i) = b_{σ(i)}; over a fixed n, σ = id and f preserves the generators in order.
kind: chosen
paired-with: 058-finitely-generated-modules (existence); functor 052.forget-to-finitely-generated, choice in the other direction 058.choose-cover
equality: morphisms by σ; elements of M by membership of a coefficient difference in ker q; isomorphism in the fibre over n is equality of relation submodules of R^n. Decidable over ℤ, k[x], k[x_1..x_n] and quotients.
forgets-to: 052.to-indexed 052.forget-to-finitely-generated
parallel-routes: to Mod_R by 052.to-indexed then 051.forget-to-modules and by 052.forget-to-finitely-generated then 058.forget-to-modules: cell 052.forget-square, components identity maps of M.

### 052.free-cover
kind: constructor
statement: For M over any ring R and a tuple (a_0,…,a_{n−1}) generating M, the surjection q : R^n ↠ M, q(c) = Σ c_i a_i. This is the chosen datum whose existence is finite generation.
as-functor: object map; bijection between generating n-tuples of M and surjections R^n ↠ M, natural for isomorphisms of M.
why: n finite is the content of the category: ℚ over ℤ has no such object for any n.
origin: derived 052.to-indexed 051.from-generators 052.source-comparison
compute: evaluation always; checking generation as in 051.from-generators.
engines: Sage: cover (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L830) ; CAP: CoverByFreeModule (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/ModulePresentationMorphism.gd#L141) ; Oscar: free_module (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeMod.jl#L56)
formal: lean-categories LeanCategories.Modules.FreeCover (I = Fin n, R commutative) ; new for a noncommutative ring
needs: 051.from-generators 052.source-comparison
test: (6,10,15) generates ℤ, giving ℤ³ ↠ ℤ. not: (6,10) gives a free cover of ℤ (it generates 2ℤ).
from: api:052-A01 leaf:052-r01 api:052-A02 leaf:052-r02 m:based:cover m:based:gens_vector ; Sage's gens_vector is the coordinate row q⁻¹ of a selected lift

### 052.to-indexed
kind: functor
statement: The inclusion of covers indexed by Fin n into covers indexed by arbitrary sets, (n,M,q) ↦ (Fin n, M, q∘κ⁻¹) with κ : R^(Fin n) ≅ R^n of 052.source-comparison. It is fully faithful; its essential image is the covers with finite index set.
as-functor: fully faithful functor FreeCover_fin(R) → FreeCover(R); on fibres an isomorphism FreeCover(R,Fin n) ≅ fibre over Fin n.
why: none
origin: native
compute: relabelling.
engines: none
formal: lean-categories LeanCategories.Modules.FreeCover (instance I = Fin n, R commutative) ; new for the functor and a noncommutative ring
needs: 052.source-comparison 051.from-generators
test: a cover with index set {a,b} is isomorphic to one with index set Fin 2, once {a,b} is ordered. not: the isomorphism is canonical without an order (the swap gives another).
from: api:052-A02 leaf:052-r02

### 052.source-comparison
kind: cell
statement: For finite S the map κ_S : R^(S) → R^S, finitely supported functions to all functions, is an isomorphism, natural in bijections of S and, with pushforward (R^(σ)c)(t) = Σ_{σ(s)=t} c_s on both sides, in all maps of finite sets. For infinite S and R ≠ 0 it is injective and not surjective.
as-functor: invertible natural transformation between the two functors FinSet → Mod_R, S ↦ R^(S) and S ↦ R^S (covariant by summation over fibres).
why: S finite: for S = ℕ, R ≠ 0, the constant function 1 is not finitely supported.
origin: native
compute: identity on data; drop or insert zero entries.
engines: none
formal: mathlib Finsupp.linearEquivFunOnFinite [Mathlib/LinearAlgebra/Finsupp/Defs.lean:68]
needs: 025.free 025.product
test: κ sends e_0+2e_2 in R^(Fin 3) to (1,0,2). not: κ_S is an isomorphism for S = ℕ and R = ℤ.
from: api:052-A01 leaf:052-r01

### 052.forget-to-finitely-generated
kind: functor
statement: (n,M,q) ↦ M is a functor to the full subcategory of finitely generated modules, essentially surjective (surjective on objects), not full and not faithful in general.
as-functor: FreeCover_fin(R) → FGMod_R, (σ,f) ↦ f.
why: none
origin: native
compute: projection.
engines: none
formal: new: Module.Finite from a surjection out of R^n (Module.Finite.of_surjective) as an object property
needs: 052.free-cover 058.finitely-generated
test: the images of (1) and (2,3) on ℤ are the same object ℤ. not: multiplication by −1 on ℤ lifts to a map of the cover (1) to itself.
from: none ; api:058-A01 states the converse choice

### 052.forget-square
kind: cell
statement: The two routes from finite covers to modules, through arbitrary covers and through finitely generated modules, are equal: both send (n,M,q) to M and (σ,f) to f.
as-functor: identity natural isomorphism 051.forget-to-modules ∘ 052.to-indexed = 058.forget-to-modules ∘ 052.forget-to-finitely-generated.
why: none
origin: native
compute: no computation; components are identities.
engines: none
formal: new: reflexivity
needs: 052.to-indexed 052.forget-to-finitely-generated 051.forget-to-modules 058.forget-to-modules
test: both routes send the cover (2,3) of ℤ to ℤ. not: the component at a cover is q itself.
from: none ; coherence of the chosen/existence square

### 052.matrix-lift
kind: comparison
statement: R commutative, covers q : R^n ↠ M, r : R^m ↠ N. An m×n matrix A gives a map f : M → N with f q = r∘(x ↦ Ax) iff the columns of A·K lie in ker r for a generating matrix K of ker q; every f : M → N arises, and A, A' give the same f iff every column of A − A' lies in ker r.
as-functor: surjection {A ∈ Mat_{m×n}(R) : A ker q ⊆ ker r} → Hom_R(M,N) of R-modules, natural in both covered modules; restriction of 051.compatible-lifts along matrices-r.to-modules.
why: R commutative only so that columns-as-coordinates composes by the ordinary matrix product; for general R use matrices over the opposite ring. n, m finite: entries of A form a finite array.
origin: derived matrices-r.to-modules 051.compatible-lifts
compute: ℤ, k[x], k[x_1..x_n]: membership of columns in ker r and lifting of r(b) by linear solving.
engines: Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; CAP: PresentationMorphism (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/ModulePresentationMorphism.gd#L52) ; Macaulay2: map (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/map-doc.m2#L9)
formal: new: from Module.projective_lifting_property and Matrix.toLin'
needs: 051.compatible-lifts matrices-r.to-modules
test: [2] : ℤ → ℤ induces ℤ/2 → ℤ/4. not: [1] induces a map ℤ/2 → ℤ/4 for the covers 1 ↦ 1̄.
from: api:052-A03 leaf:052-r03 api:052-A05 leaf:052-r05

### 052.relation-quotient
kind: comparison
statement: For a cover q : R^n ↠ M and a linear d : R^(K) → R^n with im d = ker q (a presentation), the induced map coker d → M is an isomorphism commuting with the projections from R^n; it is the unique such map.
as-functor: natural isomorphism coker ∘ (relation map) ≅ 052.forget-to-finitely-generated on pairs (cover, generating family of its relations); target category presentations-r.
why: none
origin: derived 025.cokernel presentations-r.from-cover
compute: no algorithm beyond a generating family d of ker q (syzygies).
engines: Sage: relations (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3807) ; AbstractAlgebra: rels (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/generic/FreeModule.jl#L27) ; Oscar: presentation (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Iterators.jl#L323) ; Macaulay2: presentation (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/presentation-doc.m2#L15)
formal: mathlib Module.Relations.Solution.IsPresentation.linearEquiv [Mathlib/Algebra/Module/Presentation/Basic.lean:295]
needs: 025.cokernel 051.relations
test: for ℤ ↠ ℤ/6 and d = [6] the comparison coker[6] → ℤ/6 is an isomorphism. not: d = [12] also presents ℤ/6 through 1 ↦ 1̄.
from: api:052-A04 leaf:052-r04

### 052.minimal-cover
kind: constructor
statement: Let R be a commutative local ring with maximal ideal m, k = R/m, M finitely generated. A tuple generates M iff its images span M/mM; so a k-basis of M/mM lifts to a cover with n = dim_k M/mM generators, no cover has fewer, and any two such covers q, q' of M satisfy q' = q∘A for some invertible A ∈ GL_n(R). Equivalently ker q ⊆ mR^n.
as-functor: on objects a choice; the number n is a functor Core(FGMod_R) → ℕ (058.minimal-number-of-generators).
why: M finitely generated: ℚ over ℤ_(p) has ℚ/pℚ = 0 but is not 0. R local: over ℤ the minimal generating families (1) and (2,3) of ℤ have different sizes.
origin: native
compute: residue field linear algebra on a finite presentation: reduce the relation matrix (rows = relations) modulo m, bring it to echelon form over k, and keep the generators whose columns contain no pivot.
engines: Macaulay2: mingens (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/mingens-doc.m2#L49) ; Macaulay2: minimalPresentation (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/minimalPresentation-doc.m2#L9) ; Oscar: minimal_generating_set (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Rings/MPolyQuo.jl#L1658) ; Singular 4.3.2: prune (kernel command)
formal: mathlib IsLocalRing.map_mkQ_eq_top [Mathlib/RingTheory/LocalRing/Module.lean:71]
needs: 052.free-cover 058.nakayama
test: over ℤ_(2) the module ℤ/2⊕ℤ/4 needs exactly 2 generators. not: over ℤ every irredundant generating family of ℤ has one element.
from: m:based:optimized ; Sage FGP optimized removes redundant generators

### 052.enumeration-with-repetition
kind: method
statement: From an enumeration of U(R) one gets a surjection ℕ or Fin(k) ⇀ U(M) by composing the enumeration of U(R)^n with U(q): every element of M is listed, possibly several times. With decidable equality in M repetitions can be dropped, which gives an enumeration of U(M).
as-functor: transport along the map of sets U(q) : U(R)^n → U(M), functorial for cover maps with σ = id and a fixed enumeration of R.
why: finite n and countable R: U(M) is countable then; over R = ℝ the module ℝ itself has no enumeration. Decidable equality is only for removing repetitions (computability).
origin: derived 025.forget-to-sets 046.product-traversal 001.map
compute: any enumerated R; removal of repetitions when ker q has decidable membership.
engines: GAP: EnumeratorByBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L366) ; Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L914)
formal: mathlib Function.Surjective.countable [Mathlib/Basic/Countable/Defs.lean:60]
needs: 052.free-cover 046.enumeration 046.product-traversal
test: for ℤ ↠ ℤ/2 the list 0,−1,1,−2,… maps to 0,1,1,0,…, with repetitions. not: the listing by U(q) is injective whenever n = 1.
from: none ; survey 5.7

