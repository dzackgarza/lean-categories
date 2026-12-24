# 051-free-cover-indexed: Modules with a chosen generating family (free covers with arbitrary index set)
objects: triples (S, M, q) with S a set, M a left R-module, q : R^(S) ↠ M a surjective R-linear map from the free module on S; equivalently a family (a_s)_{s∈S} of elements of M that generates M, a_s = q(e_s). R is any ring; S may be empty or infinite; repetitions a_s = a_t and zero generators are allowed.
morphisms: (S,M,q) → (T,N,r) is a pair (σ : S → T, f : M → N linear) with f∘q = r∘R^(σ), that is f(a_s) = b_{σ(s)}. The fibre FreeCover(R,S) has σ = id_S, so f preserves the chosen generators index by index. f is determined by σ. Arbitrary linear maps with chosen lifts are 051.compatible-lifts, not morphisms here.
kind: chosen
paired-with: 025-modules-r: every module has some generating family, so the existence version is Mod_R itself; functor 051.forget-to-modules, with the canonical section 051.canonical-cover. The finite version is the pair 052-free-cover / 058-finitely-generated-modules.
equality: morphisms: σ = σ' (then f = f'), decidable when equality in T is decidable on the values used. Elements of M: q(c) = q(c') iff c − c' ∈ ker q, decidable when membership in ker q is. Isomorphism in a fibre: ker q = ker r as submodules of R^(S), not only M ≅ N.
forgets-to: 051.forget-to-modules 051.forget-to-index
parallel-routes: to Sets there are two different functors, the index set S (051.forget-to-index) and the underlying set of M (051.forget-to-modules then 025.forget-to-sets): two functors 051.forget-to-index 051.forget-to-modules; the family s ↦ a_s is a natural transformation between them (051.generators), not an isomorphism in general.

### 051.from-generators
kind: constructor
statement: For a module M over a ring R and a family a : S → U(M) whose values generate M, there is a unique linear q : R^(S) → M with q(e_s) = a_s, and (S,M,q) is an object. Conversely every object arises once from its family; so free covers indexed by S on M correspond bijectively to generating families S → U(M).
as-functor: bijection, natural in isomorphisms of M and in bijections of S, between epimorphisms R^(S) ↠ M and generating families; the transpose of a under 025.free-forgetful-adjunction.
why: generation: for S = {1} and a_1 = 2 ∈ ℤ the transpose ℤ → ℤ is not surjective, so it is no object (use .span-cover).
origin: native
compute: any R, S with computable arithmetic: evaluation q(Σ c_s e_s) = Σ c_s a_s is a finite sum; checking that a family generates needs an algorithm for M = span a (Hermite form over ℤ or k[x], Gröbner bases over k[x_1..x_n]).
engines: Sage: cover (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L830) ; Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModuleElem.jl#L480) ; Macaulay2: map (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/map-doc.m2#L9)
formal: lean-categories LeanCategories.Modules.FreeCover (R commutative; epimorphic augmentation of LeanCategories.Modules.StandardFreeModule) ; mathlib Finsupp.linearCombination
needs: 025.free 025.free-forgetful-adjunction
test: over ℤ the family (2,3) in ℤ is an object with S = {1,2}, although ℤ has rank 1. not: the family (2,4) in ℤ defines a free cover of ℤ.
from: api:051-A01 leaf:051-r01 m:based:cover ; lean-categories Modules/TruncatedResolutions.lean

### 051.generators
kind: method
statement: For (S,M,q) the generator family a : S → U(M), a_s = q(e_s). It generates M and determines q.
as-functor: natural transformation from 051.forget-to-index to 025.forget-to-sets ∘ 051.forget-to-modules on the category of free covers; naturality is f(a_s) = b_{σ(s)}.
why: none
origin: native
compute: every object given by its family; evaluation at one index costs one lookup.
engines: Sage: gens (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L2644) ; Oscar: gens (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModElem.jl#L168) ; AbstractAlgebra: gens (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Groups.jl#L153) ; GAP: GeneratorsOfLeftVectorSpace (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/vspc.gd#L186)
formal: mathlib Finsupp.linearCombination [Mathlib/LinearAlgebra/Finsupp/LinearCombination.lean:55]
needs: 051.from-generators
test: for the cover (2,3) of ℤ the generator at index 2 is 3. not: the generator family of a cover is always injective (1,1 generate ℤ).
from: m:based:gens m:based:ngens m:based:gen api:051-A04 leaf:051-r04

### 051.forget-to-modules
kind: functor
statement: The functor (S,M,q) ↦ M, (σ,f) ↦ f to Mod_R. It is surjective on objects (every M has the cover by U(M)). It is not full, and it is faithful on each fibre FreeCover(R,S).
as-functor: FreeCover(R) → Mod_R; on the fibre over S its restriction is FreeCover(R,S) → Mod_R.
why: none
origin: native
compute: projection of stored data; no algorithm.
engines: none
formal: lean-categories LeanCategories.Modules.FreeCover.forget (R commutative) ; new for a noncommutative ring
needs: 051.from-generators
test: the cover ℤ^(2) ↠ ℤ/2, e_1 ↦ 1, e_2 ↦ 0 is sent to ℤ/2. not: the functor is faithful on the category with varying S (for a cover of 0 by two generators, id and the swap both have f = id).
from: api:051-A02 leaf:051-r02

### 051.forget-to-index
kind: functor
statement: The functor (S,M,q) ↦ S, (σ,f) ↦ σ to Sets. It is faithful, a Grothendieck fibration and opfibration (051.reindex), and it has a left adjoint S ↦ (S, R^(S), id).
as-functor: FreeCover(R) → Sets; left adjoint S ↦ (S,R^(S),id), since a map from the identity cover over σ exists and is unique for every σ : S → T.
why: none
origin: native
compute: projection of stored data.
engines: none
formal: new: codomain projection of the arrow category of Mod_R restricted along ModuleCat.free
needs: 051.from-generators
test: Hom((S,R^(S),id),(T,N,r)) has |T|^{|S|} elements for finite S, T. not: the functor is full (over σ = id there is no map from the cover 1 ↦ 1̄ of ℤ/2 to the identity cover of ℤ).
from: none ; the index is part of the object in sources A051-1

### 051.relations
kind: method
statement: The relation submodule K = ker q ⊆ R^(S) with its inclusion: c ∈ K iff Σ c_s a_s = 0 (finite sum). M ≅ R^(S)/K through q.
as-functor: functor from the fibre FreeCover(R,S) to the poset Sub(R^(S)); for varying S it is lax: R^(σ)(ker q) ⊆ ker r.
why: none
origin: derived 051.forget-to-modules 025.kernel
compute: whenever the kernel of q is computable: R Noetherian with a syzygy algorithm (ℤ, k[x_1..x_n], quotients), or finite-dimensional linear algebra over a computable field.
engines: Sage: relations (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3807) ; AbstractAlgebra: rels (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/generic/FreeModule.jl#L27) ; Macaulay2: syz (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/syz-doc.m2#L7) ; Singular 4.3.2: syz (kernel command)
formal: mathlib LinearMap.ker [Mathlib/Algebra/Module/Submodule/Ker.lean:61]
needs: 025.kernel 051.from-generators
test: for the cover (2,3) of ℤ the relations are ℤ·(3,−2). not: (2,−3) is a relation for the generators (2,3).
from: api:051-A05 leaf:051-r05 m:based:relations

### 051.fibre-is-poset
kind: comparison
statement: Between two covers q : R^(S) ↠ M, r : R^(S) ↠ N with the same index set there is at most one morphism over id_S, and it exists iff ker q ⊆ ker r. So q ↦ ker q is an equivalence of categories FreeCover(R,S) ≃ (Sub(R^(S)), ⊆), with inverse K ↦ (R^(S) → R^(S)/K).
as-functor: equivalence of categories; essentially surjective, full and faithful. Composition of cover maps corresponds to transitivity of ⊆.
why: none
origin: native
compute: deciding whether the map exists is submodule inclusion: ℤ and k[x] by Hermite form, k[x_1..x_n] by Gröbner bases, for finite S.
engines: Sage: is_submodule (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L1583) ; Macaulay2: isSubset (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/isSubset-doc.m2#L7) ; Oscar: issubset (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubModuleOfFreeModule.jl#L393)
formal: new: from LinearMap.ker, Submodule.liftQ and the thinness of epimorphic structured arrows
needs: 051.relations 025.quotient
test: over ℤ with S = {1}: ℤ→ℤ/4 maps to ℤ→ℤ/2 preserving the generator. not: there is a cover-preserving map ℤ/2 → ℤ/4 for the generators 1̄.
from: api:051-A05 leaf:051-r05

### 051.span-cover
kind: constructor
statement: For any family a : S → U(M), not assumed generating, the transpose ã : R^(S) → M factors as R^(S) ↠ ⟨a⟩ ↪ M; the first map is a free cover of the submodule ⟨a⟩ generated by the family, the second its inclusion.
as-functor: functor from the comma category (Sets ↓ U) of families in modules to FreeCover(R) (with the inclusion ⟨a⟩ ↪ M natural): (S,M,a) ↦ (S,⟨a⟩,ã).
why: none
origin: derived 025.free-forgetful-adjunction 025.image
compute: as 025.image; a normal form of the image (echelon basis) is extra data and replaces the family, which this constructor keeps.
engines: Sage: submodule (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L1872) ; Sage: span (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L617) ; Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModuleElem.jl#L480) ; GAP: SubmoduleNC (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/module.gd#L647)
formal: mathlib Submodule.span [Mathlib/LinearAlgebra/Span/Defs.lean:48]
needs: 025.image 051.from-generators
test: the family (4,6) in ℤ spans 2ℤ with cover (4,6). not: ⟨4,6⟩ in ℤ has index 24.
from: api:051-A03 leaf:051-r03 m:based:span m:based:submodule

### 051.canonical-cover
kind: functor
statement: For every module M the counit ε_M : R^(U(M)) → M, e_m ↦ m, is surjective, so M ↦ (U(M), M, ε_M) is a functor Mod_R → FreeCover(R), a strict section of 051.forget-to-modules; it is fully faithful and right adjoint to 051.forget-to-modules, because a map (S,M,q) → (U(N),N,ε_N) is determined by f, with σ(s) = f(a_s). No choice is made. Hence every module is a quotient of a free module, functorially.
as-functor: right adjoint functor Mod_R → FreeCover(R), f ↦ (U(f), f); composite with 051.forget-to-modules is the identity.
why: none
origin: derived 025.free-forgetful-adjunction 025.forget-to-sets
compute: element-wise computable, but the index set is the underlying set of M; it is finite only for finite M, so for finite presentations a selected cover (058.choose-cover) is used instead.
engines: none
formal: mathlib ModuleCat.adj (its counit) [Mathlib/Algebra/Category/ModuleCat/Adjunctions.lean:95]
needs: 025.free-forgetful-adjunction
test: for M = ℤ/2 over ℤ the canonical cover has two generators, e_0 ↦ 0 and e_1 ↦ 1. not: there is a functor choosing for every ℤ-module M a finite generating family (ℚ has none).
from: none ; survey 5.1, Mathlib Algebra/Category/ModuleCat/Adjunctions

### 051.reindex
kind: functor
statement: For σ : S → T: (1) a cover r : R^(T) ↠ N pulls back to the cover of im(r∘R^(σ)) by the family b∘σ; it covers N itself when b∘σ still generates, for example when σ is surjective. (2) a cover q : R^(S) ↠ M pushes forward to R^(T) ↠ R^(T)/R^(σ)(ker q). (3) for σ bijective both are the transport q∘R^(σ⁻¹), an equivalence of fibres with inverse transport along σ⁻¹.
as-functor: σ_! : FreeCover(R,S) → FreeCover(R,T) is left adjoint to σ^* : FreeCover(R,T) → FreeCover(R,S); they are the cocartesian and cartesian transports of 051.forget-to-index.
why: none
origin: derived 025.free 025.image 025.quotient
compute: finite S, T: relabelling of the family and a quotient by finitely many relations.
engines: none
formal: lean-categories LeanCategories.Modules.FreeAugmentation.reindex (R commutative, bijections) ; new for a noncommutative ring and other index maps
needs: 051.fibre-is-poset 025.free 025.image 025.quotient
test: transporting along the swap of {1,2} and back is the identity. not: σ^* of the cover (1,0) of ℤ along {1} → {1,2}, 1 ↦ 2, is a cover of ℤ (it covers 0).
from: api:051-A07 leaf:051-r07 api:051-A04

### 051.representations
kind: method
statement: For y ∈ M the set q⁻¹(y) of coefficient families representing y, y = Σ c_s a_s, is nonempty and is a torsor under K = ker q: c, c' ∈ q⁻¹(y) differ by a unique element of K. A selected representative is a section value, not a linear function of y in general.
as-functor: the fibre of U(q) over a point: pointed modules (M,y) with cover ↦ K-torsor; functorial for cover maps with f(y) = y'.
why: none
origin: derived 025.forget-to-sets 001.pullback
compute: finite S and linear systems solvable over R (field, ℤ, k[x_1..x_n] with syzygies): one solution plus generators of K.
engines: Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L793) ; Oscar: coordinates (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Posur.jl#L455) ; Oscar: repres (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModElem.jl#L114) ; AbstractAlgebra: preimage (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/MapTypes.jl#L109) ; Macaulay2: lift (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/lift-doc.m2#L27) ; GAP: SolutionMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1273)
formal: new: Set.preimage of a point under the surjection with the AddTorsor structure of a coset of LinearMap.ker
needs: 051.relations 025.forget-to-sets 001.pullback
test: for the cover (2,3) of ℤ the element 1 has representations (−1,1)+ℤ(3,−2). not: every element of ℤ has a unique representation in the generators 2,3.
from: api:051-A05 leaf:051-r05 m:based:lift

### 051.hom-by-images
kind: universal
statement: Let (S,M,q) be a cover and y : S → U(N) a family in a module N. There is a linear f : M → N with f(a_s) = y_s for all s iff every relation Σ c_s a_s = 0 implies Σ c_s y_s = 0; then f is unique. Thus Hom_R(M,N) ≅ {y ∈ N^S : K ⊆ ker ỹ}.
as-functor: natural isomorphism of functors of N, Hom_R(M,−) ≅ {y ∈ U(−)^S : ỹ|_K = 0}; it says M = coker(K → R^(S)).
why: none
origin: derived 025.free-forgetful-adjunction 025.quotient
compute: the condition needs only a generating set of K, so it is a finite check for finitely presented M with decidable equality in N.
engines: Sage: hom (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3148) ; GAP: LeftModuleHomomorphismByImages (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/vspchom.gd#L118) ; AbstractAlgebra: module_homomorphism (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/ModuleHomomorphism.jl#L257) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; Oscar: is_welldefined (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModuleHom.jl#L520)
formal: mathlib Submodule.liftQ [Mathlib/LinearAlgebra/Quotient/Basic.lean:119]
needs: 025.free-forgetful-adjunction 025.quotient 051.relations
test: there is a map ℤ/4 → ℤ/2 with 1̄ ↦ 1̄. not: there is a map ℤ/2 → ℤ/4 with 1̄ ↦ 1̄ (2·1̄ = 0 but 2·1̄ ≠ 0 in ℤ/4).
from: m:based:hom m:based:im_gens api:051-A06 leaf:051-r06

### 051.equality-on-generators
kind: decision
statement: Two linear maps f, g : M → N agree iff f(a_s) = g(a_s) for all s in a generating family. More generally {m : f(m) = g(m)} is a submodule, so it suffices to test generators.
as-functor: the map Hom_R(M,N) → U(N)^S, f ↦ (f(a_s))_s, is injective, natural in N.
why: S finite and decidable equality in N make the test finite (computability); the statement holds for all S.
origin: derived 051.hom-by-images 001.equalizer
compute: finite S, decidable equality in N.
engines: Sage: is_equal_function (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/matrix_morphism.py#L1202)
formal: mathlib LinearMap.ext_on [Mathlib/LinearAlgebra/Span/Basic.lean:872]
needs: 051.hom-by-images
test: two maps ℤ² → ℤ that agree on (1,0) and (1,1) are equal. not: two maps ℤ² → ℤ that agree on (1,0) and (2,0) are equal.
from: m:based:is_equal_function m:based:is_identity m:based:is_zero

### 051.compatible-lifts
kind: comparison
statement: For covers q : R^(S) ↠ M, r : R^(T) ↠ N put Comp(q,r) = {A : R^(S) → R^(T) | A(ker q) ⊆ ker r}. Each A descends to a unique f with f q = r A, and the sequence of abelian groups 0 → Hom_R(R^(S), ker r) → Comp(q,r) → Hom_R(M,N) → 0 is exact: every f has a lift, and two lifts differ by a map into ker r.
as-functor: Comp is the hom functor of the category "covers with compatible lifts"; descent is a full functor from it to Mod_R that is the identity on underlying modules and becomes an equivalence onto Mod_R after dividing by maps into ker r.
why: surjectivity on the right picks a preimage under r for every s ∈ S: for infinite S this uses choice (truth: free modules are projective).
origin: native
compute: finite S and solvable linear systems over R: lift each f(a_s) through r; descent needs no algorithm.
engines: Oscar: lift_homomorphism_covariant (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/HomologicalAlgebra.jl#L315) ; Macaulay2: map (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/map-doc.m2#L9) ; Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L793)
formal: mathlib Module.projective_lifting_property [Mathlib/Algebra/Module/Projective.lean:87]
needs: 051.hom-by-images 051.representations
test: multiplication by 3 on ℤ lifts the identity of ℤ/2 with covers 1 ↦ 1̄. not: the lift of a map between covered modules is unique.
from: api:051-A06 leaf:051-r06 api:051-A08 leaf:051-r08

### 051.schanuel
kind: comparison
statement: For two covers q : R^(S) ↠ M and r : R^(T) ↠ M of the same module, ker q ⊕ R^(T) ≅ ker r ⊕ R^(S). Explicitly the fibre product P = R^(S) ×_M R^(T) is an extension of R^(S) by ker r and of R^(T) by ker q, and chosen lifts of q through r and r through q split both.
as-functor: object-level isomorphism depending on the two chosen lifts; it is natural for isomorphisms that preserve covers and lifts.
why: none
origin: native
compute: from the two lifts of 051.compatible-lifts; the isomorphism is a block matrix when S and T are finite.
engines: none
formal: new: from Module.projective_lifting_property and the splitting of surjections onto free modules
needs: 051.compatible-lifts 025.pullback 025.direct-sum
test: covers ℤ → ℤ/2 and (1̄,1̄) : ℤ² → ℤ/2 give kernels of rank 1 and 2 with 1+2 = 2+1. not: the kernels of two covers of the same module are isomorphic.
from: none ; survey 5.5, standard homological algebra

### 051.quotient-cover
kind: constructor
statement: If (S,M,q) is a cover and p : M ↠ Q is surjective, then (S,Q,p∘q) is a cover, with relations ker(p∘q) = q⁻¹(ker p) and generators the projected family p(a_s); (id_S,p) is a morphism of covers.
as-functor: functor from the category of pairs (cover of M, quotient of M) to FreeCover(R); it is the cocartesian transport along p for 051.forget-to-modules restricted to epimorphisms.
why: none
origin: derived 025.quotient 051.from-generators
compute: composition only.
engines: Sage: quotient_map (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L1929)
formal: mathlib Submodule.Quotient.mk_surjective [Mathlib/LinearAlgebra/Quotient/Defs.lean:211]
needs: 051.from-generators 025.quotient
test: the generators 1 of ℤ project to the generator 1̄ of ℤ/6 with relations 6ℤ. not: the projected generators of a minimal generating family are again minimal ((2,3) of ℤ in ℤ/2).
from: api:058-A02

### 051.direct-sum
kind: constructor
statement: For covers (S_i,M_i,q_i), i ∈ I any set, the map ⊕q_i : R^(⊔S_i) ≅ ⊕R^(S_i) ↠ ⊕M_i is a cover with relations ⊕ker q_i. It is the coproduct in FreeCover(R).
as-functor: coproduct functor FreeCover(R)^I → FreeCover(R), lying over 025.direct-sum and 001.coproduct.
why: none
origin: derived 025.direct-sum 001.coproduct
compute: concatenation of finite families.
engines: none
formal: mathlib Finsupp.sumFinsuppLEquivProdFinsupp (two summands) [Mathlib/LinearAlgebra/Finsupp/SumProd.lean:45] ; new for any family and the coproduct property
needs: 051.from-generators 025.direct-sum 001.coproduct
test: covers of ℤ/2 and ℤ/3 by one generator each give a cover of ℤ/2⊕ℤ/3 by two generators with relations 2ℤ⊕3ℤ. not: for M_i = ℤ, i ∈ ℕ, the canonical map ⊕ℤ → ∏ℤ is a cover of the product.
from: none ; Mathlib LinearAlgebra/Finsupp

### 051.tensor
kind: constructor
statement: For R commutative and covers (S,M,q), (T,N,r) the map q⊗r : R^(S×T) ≅ R^(S)⊗R^(T) ↠ M⊗_R N is a cover by the pure tensors a_s⊗b_t; its relations are the images of ker q⊗R^(T) and R^(S)⊗ker r.
as-functor: functor FreeCover(R)² → FreeCover(R) over 025.tensor and 001.product; symmetric monoidal.
why: R commutative: over a noncommutative ring M⊗N needs a right module and carries no R-module structure.
origin: derived 025.tensor 001.product
compute: finite S, T: relation generators k⊗e_t and e_s⊗l.
engines: Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2378) ; Macaulay2: tensor (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_modules.m2#L512)
formal: mathlib TensorProduct.map_ker [Mathlib/LinearAlgebra/TensorProduct/RightExactness.lean:434]
needs: 051.from-generators 025.tensor 001.product
test: ℤ/2⊗ℤ/3 is covered by 1̄⊗1̄ with relations 2ℤ+3ℤ = ℤ, so it is 0. not: ker(q⊗r) = ker q ⊗ ker r.
from: none ; survey 5.6

### 051.base-change
kind: constructor
statement: For a ring map φ : R → R' and a cover (S,M,q), R'⊗_R q : R'^(S) ↠ R'⊗_R M is a cover by 1⊗a_s; its relation module is the image of R'⊗ker q, generated by the φ-images of generators of ker q.
as-functor: functor FreeCover(R) → FreeCover(R') over 025.extension-of-scalars, identity on index sets.
why: none
origin: derived 025.extension-of-scalars 051.quotient-cover
compute: apply φ to the coefficients of the relations.
engines: Sage: change_ring (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L1665) ; Oscar: base_change (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/Schemes/AffineSchemeOpenSubscheme/Objects/Methods.jl#L212)
formal: mathlib LinearMap.baseChange (commutative rings) [Mathlib/LinearAlgebra/TensorProduct/Tower.lean:672] ; new for noncommutative rings and the relation module
needs: 051.from-generators 025.extension-of-scalars
test: base change of ℤ → ℤ/4 to ℤ/2 has relations 0 and gives ℤ/2 = R'. not: R'⊗ker q → ker(R'⊗q) is always injective (M = ℤ/2, R' = ℤ/2: 2 ↦ 0).
from: none ; survey 5.5

### 051.free-resolution
kind: constructor
statement: Iterating covers: from M choose a cover q_0 of M, q_1 of ker q_0, q_2 of ker q_1, …; the composites give an exact complex … → R^(S_2) → R^(S_1) → R^(S_0) → M → 0. With 051.canonical-cover at each step it is a functor of M; with selected covers it is functorial up to chain homotopy, any two being homotopy equivalent over M by 051.compatible-lifts.
as-functor: functor Mod_R → Ch_{≥0}(Mod_R) for canonical covers; for selected covers a functor to the homotopy category K_{≥0}(free modules).
why: none
origin: native
compute: each finite stage over a Noetherian ring with a syzygy algorithm and finite covers; termination after finitely many steps only when a free syzygy module appears (Hilbert: over k[x_1..x_n]).
engines: Sage: free_resolution (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L1930) ; Oscar: free_resolution (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeResolutions.jl#L116) ; Macaulay2: resolution (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/ChainComplexExtras.m2#L1112) ; Singular 4.3.2: res, mres (kernel commands)
formal: mathlib ModuleCat.projectiveResolution, CategoryTheory.Abelian.LeftResolution.chainComplexFunctor, CategoryTheory.Abelian.LeftResolution.exactAt_map_chainComplex_succ (the functorial resolution from the free module on the set of M), CategoryTheory.ProjectiveResolution.homotopyEquiv ; new for resolutions from selected covers
needs: 051.relations 051.compatible-lifts 051.canonical-cover
test: ℤ/2 over ℤ has the resolution 0 → ℤ → ℤ with map 2. not: ℤ/2 as a ℤ/4-module has a finite resolution by free modules of finite rank.
from: m:based:free_resolution

