# presentations-r: Modules with a chosen finite presentation
objects: linear maps d : R^k → R^n (k, n ∈ ℕ), standing for the module coker d with its n generators and k relations. For R commutative d is a matrix in Mat_{n×k}(R), relations being the columns; for left modules over noncommutative R use Mat over R^op. The variant with arbitrary index sets K, N contains the finite one as a full subcategory.
morphisms: from (d : R^k → R^n) to (d' : R^{k'} → R^{n'}): matrices A ∈ Mat_{n'×n}(R) with A·im d ⊆ im d' (equivalently Ad = d'B for some B), modulo A ∼ A' iff im(A−A') ⊆ im d' (equivalently A−A' = d'C for some C). The matrix B is not part of the morphism.
kind: chosen
paired-with: finitely-presented-modules-r (existence); functor presentations-r.to-modules, which is an equivalence onto it; choice presentations-r.choose-presentation. It differs from 052: there relations exist but are not listed.
equality: morphisms by presentations-r.equality-of-morphisms; elements by membership of a difference in im d (presentations-r.element-equality); both decidable when linear systems over R are solvable (ℤ, k[x_1..x_n], quotients, ℤ/n).
forgets-to: presentations-r.to-modules presentations-r.to-cover
parallel-routes: to Mod_R by presentations-r.to-modules then finitely-presented-modules-r.inclusion, and on objects by presentations-r.to-cover then 052: cell presentations-r.cover-square

### presentations-r.presentation
kind: constructor
statement: From d : R^k → R^n the module M = coker d = R^n/im d with generators ē_i and relations Σ_i d_ij ē_i = 0. The exact sequence R^k → R^n → M → 0 is the chosen datum; k = 0 gives R^n, and k = n = 0 gives 0.
as-functor: object of the arrow category of Mat(R); presentations-r.to-modules applies 025.cokernel.
why: k, n finite define this category; ℚ over ℤ has infinite presentations only.
origin: native
compute: storing one matrix.
engines: CAP: AsLeftPresentation (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/ModulePresentationObject.gd#L47) ; Oscar: cokernel (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModule.jl#L587) ; Sage: FGP_Module (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L232) ; Hecke: abelian_group (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L33) ; AbstractAlgebra: quo (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/QuotientModule.jl#L20)
formal: mathlib Module.Relations, Module.Relations.Quotient, Module.Presentation ; lean-categories LeanCategories/Modules/Presented.lean:21 (PresentedModule, modules with a chosen presentation, all maps of modules) ; new for the finite case with matrices
needs: matrices-r.matrix 025.cokernel
test: d = [6] presents ℤ/6. not: d = [2 3] (one generator, two relations) presents ℤ/2⊕ℤ/3 (it presents 0).
from: api:052-A04 m:based:relations_matrix m:based:FGP_Module m:based:V m:based:W cap:modules.fg-pid m:based:module m:based:quotient_module

### presentations-r.well-defined-matrix
kind: decision
statement: A matrix A ∈ Mat_{n'×n}(R) induces a map coker d → coker d', ē_j ↦ Σ_i a_ij ē'_i, iff every column of Ad lies in im d'. The set Z of these A is an additive subgroup of Mat_{n'×n}(R), closed under composition, and a submodule when R is commutative.
as-functor: kernel pair description: Z = {A : p'Ad = 0} with p' : R^{n'} → coker d'.
why: none
origin: derived matrices-r.solve 051.hom-by-images
compute: k linear systems d'·b = (column of Ad).
engines: CAP: PresentationMorphism (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/ModulePresentationMorphism.gd#L52) ; Oscar: is_welldefined (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModuleHom.jl#L520) ; Macaulay2: isWellDefined (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/isWellDefined-doc.m2#L7) ; AbstractAlgebra: module_homomorphism (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/ModuleHomomorphism.jl#L257)
formal: mathlib Submodule.mapQ [Mathlib/LinearAlgebra/Quotient/Basic.lean:173] ; new for the group of matrices
needs: presentations-r.presentation matrices-r.solve 051.hom-by-images
test: [3] : ([2]) → ([6]) is well defined, 3·2 = 6. not: [1] : ([2]) → ([6]) is well defined.
from: api:052-A03 m:based:FGP_Morphism m:based:im_gens

### presentations-r.equality-of-morphisms
kind: decision
statement: Two well-defined matrices A, A' induce the same map coker d → coker d' iff every column of A−A' lies in im d'. The set of null matrices is N = d'·Mat_{k'×n}(R), and Hom(coker d,coker d') ≅ Z/N.
as-functor: hom sets of the category are Z/N; composition of matrices descends because A N ⊆ N and Z-composites of null matrices are null.
why: none
origin: derived matrices-r.solve 051.compatible-lifts
compute: linear systems over R.
engines: CAP: PresentationMorphism (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/ModulePresentationMorphism.gd#L52) ; Macaulay2: map (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/map-doc.m2#L9) ; Oscar: lift (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModuleHom.jl#L643)
formal: new: from Submodule.hasQuotient of Matrix spaces
needs: presentations-r.well-defined-matrix 051.compatible-lifts matrices-r.solve
test: [3] and [9] are equal maps ([2]) → ([6]). not: [3] and [0] are equal maps ([2]) → ([6]).
from: api:052-A03 api:051-A06

### presentations-r.to-modules
kind: functor
statement: d ↦ coker d, [A] ↦ induced map: fully faithful, with essential image the finitely presented modules (with arbitrary index sets: all modules, an equivalence with Mod_R).
as-functor: equivalence from this category to finitely-presented-modules-r, composed with the inclusion into Mod_R.
why: finite k and n for the image to be finitely presented.
origin: native
compute: none; elements of coker d are vectors modulo im d.
engines: CAP: LeftPresentations (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/ModulePresentationsForCAP.gd#L35)
formal: mathlib Module.Relations.Quotient (on objects) [Mathlib/Algebra/Module/Presentation/Basic.lean:70] ; new for the functor and the equivalence
needs: presentations-r.equality-of-morphisms 025.cokernel
test: ([2]) and the presentation of ℤ/2 by d = [[2,0],[0,1]] are isomorphic here. not: isomorphic objects have matrices of equal size.
from: api:052-A04 leaf:052-r04

### presentations-r.from-cover
kind: constructor
statement: From a finite cover q : R^n ↠ M and a finite generating family of ker q, written as the columns of d, one gets the object d and an isomorphism coker d ≅ M over q. Another generating family of ker q gives an object isomorphic by the matrix 1_n.
as-functor: functor from (cover, generating family of relations) to this category; the class of 1_n is the comparison between two choices.
why: ker q must be finitely generated: for R = k[x_1,x_2,…], M = k = R/(x_1,…) it is not.
origin: derived 052.free-cover 051.relations
compute: syzygies.
engines: Macaulay2: presentation (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/presentation-doc.m2#L15) ; Oscar: presentation (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Iterators.jl#L323) ; Sage: relations (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3807) ; AbstractAlgebra: rels (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/generic/FreeModule.jl#L27)
formal: mathlib Module.Presentation.ofExact [Mathlib/Algebra/Module/Presentation/Cokernel.lean:147]
needs: 052.free-cover 051.relations presentations-r.to-modules
test: the cover (2,3) of ℤ with relation (3,−2)ᵀ presents ℤ. not: (6,−4)ᵀ with this cover presents ℤ.
from: api:052-A04 leaf:052-r04 api:051-A08 leaf:051-r08 m:based:relations m:based:cover

### presentations-r.choose-presentation
kind: constructor
statement: Selecting for every finitely presented M a finite presentation gives a quasi-inverse of presentations-r.to-modules: a map f is sent to the class of a matrix lifting it, which does not depend on the lift. Two selections are uniquely isomorphic over the identities of the M.
as-functor: quasi-inverse functor from finitely-presented-modules-r to this category.
why: a finite cover with finitely generated kernel exists only for finitely presented M; choice for all M at once.
origin: derived 058.choose-cover presentations-r.from-cover finitely-presented-modules-r.from-presentation
compute: syzygies of the chosen generators.
engines: Macaulay2: presentation (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/presentation-doc.m2#L15) ; Oscar: presentation (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Iterators.jl#L323)
formal: mathlib Module.FinitePresentation.exists_fin' (n, m and an exact sequence R^m → R^n → M → 0) ; new for the quasi-inverse functor
needs: 058.choose-cover presentations-r.from-cover presentations-r.to-modules finitely-presented-modules-r.from-presentation
test: ℤ/6 may get [6] or the presentation of the generators 2̄,3̄. not: the selected matrices of a composite are equal to the products of the selected matrices.
from: api:058-A01 api:052-A04 ; choice counterpart of A052-4

### presentations-r.to-cover
kind: functor
statement: Forget the listed relations: d ↦ (R^n ↠ coker d). On morphisms it is defined on the category of matrices A before the quotient; it sends classes to lifts modulo relations, that is to covers with compatible lifts.
as-functor: functor to the category of finite covers with maps Hom of modules (051.compatible-lifts modulo ∼).
why: none
origin: derived 025.cokernel
compute: none.
engines: Sage: cover (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L830)
formal: mathlib Module.Relations.Quotient [Mathlib/Algebra/Module/Presentation/Basic.lean:70]
needs: presentations-r.presentation 052.free-cover 051.compatible-lifts
test: [6] ↦ (ℤ ↠ ℤ/6). not: the relation matrix can be recovered from the cover ([6] and [6 12]).
from: m:based:cover

### presentations-r.cover-square
kind: cell
statement: The module of the cover presentations-r.to-cover(d) equals presentations-r.to-modules(d): both are R^n/im d, with the identity as comparison, natural for morphisms of presentations.
as-functor: identity natural isomorphism of functors to Mod_R.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: presentations-r.to-cover presentations-r.to-modules 052.forget-to-finitely-generated
test: both give ℤ/6 for [6]. not: the component is multiplication by 6.
from: none ; coherence of A052-4

### presentations-r.elements
kind: comparison
statement: Elements of coker d are vectors x ∈ R^n modulo im d; the sum, scalar multiples and images under [A] are computed on representatives. Linear maps R → coker d correspond to elements.
as-functor: U(coker d) ≅ Hom(∅-relation object R, d), natural in d.
why: none
origin: derived 025.quotient
compute: vector arithmetic.
engines: Sage: FGP_Element (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_element.py#L27) ; Oscar: SubquoModuleElem (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModuleElem.jl#L10) ; Hecke: preimage (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Fields.jl#L174)
formal: mathlib Module.Relations.Quotient [Mathlib/Algebra/Module/Presentation/Basic.lean:70]
needs: presentations-r.presentation 025.quotient
test: in ([6]) the class of 7 equals the class of 1. not: representatives are unique.
from: m:based:FGP_Element m:based:lift m:based:gens m:based:gen m:based:coordinates

### presentations-r.element-equality
kind: decision
statement: x̄ = ȳ iff x−y ∈ im d. With a Hermite, Howell or Gröbner basis of im d there is a unique normal form of x, so equality is comparison of normal forms; the coordinates modulo Smith invariants (presentations-r.smith-decomposition) are another normal form over a PID.
as-functor: characteristic map of the diagonal of U(coker d).
why: R effective: for arbitrary computable commutative rings ideal membership is undecidable in general.
origin: derived matrices-r.solve
compute: ℤ, k[x_1..x_n], quotients, ℤ/n.
engines: Oscar: simplify (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModElem.jl#L246) ; Macaulay2: remainder (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/quotient-remainder-doc.m2#L230) ; Sage: reduce (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_polynomial_dense.pyx#L3217) ; Hecke: howell_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LinearAlgebra/Howell.jl#L12) ; Singular 4.3.2: reduce, std (kernel commands)
formal: mathlib Submodule.Quotient.eq [Mathlib/LinearAlgebra/Quotient/Defs.lean:85]
needs: presentations-r.elements matrices-r.solve matrices-r.hermite-form
test: 5 ≡ −1 in ([6]). not: 2 ≡ 3 in ([6]).
from: m:based:is_zero m:based:reduce m:based:normalized

### presentations-r.inverse-matrix
kind: decision
statement: [A] : coker d → coker d' is surjective iff im(A|d') = R^{n'}, injective iff every x with Ax ∈ im d' lies in im d, and an isomorphism iff there is B with AB−1 ∈ N' and BA−1 ∈ N (null matrices). B is a solution of a linear system.
as-functor: isomorphisms of the category = isomorphisms of modules.
why: none
origin: derived presentations-r.equality-of-morphisms presentations-r.kernel presentations-r.cokernel
compute: linear systems and syzygies.
engines: CAP: IsIsomorphism (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/CategoryMorphismsOperations.gd#L66) ; Macaulay2: isIsomorphism (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/shared.m2#L59) ; Oscar: is_isomorphism (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Rings/ReesAlgebra.jl#L118) ; Sage: is_bijective (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/matrix_morphism.py#L1042)
formal: new: from .to-modules
needs: presentations-r.equality-of-morphisms presentations-r.kernel presentations-r.cokernel
test: [5] : ([6]) → ([6]) is an isomorphism with inverse [5]. not: [2] : ([6]) → ([6]) is injective.
from: m:based:is_injective m:based:is_surjective m:based:is_bijective m:based:inverse

### presentations-r.cokernel
kind: method
statement: coker([A] : d → d') is presented by (A | d') ∈ Mat_{n'×(n+k')}(R), with projection [1_{n'}]. The induced map from a map [T] with TA null is [T] again.
as-functor: cokernel in the category; exact for every ring.
why: none
origin: derived matrices-r.biproduct
compute: concatenation, no linear algebra.
engines: CAP: CokernelObject (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd#L212) ; Oscar: cokernel (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModule.jl#L587) ; Sage: quotient_map (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L1929)
formal: mathlib Module.Presentation.cokernel (generators of the target, relations of the target together with lifts of the images) ; new for the finite matrix form (A | d')
needs: presentations-r.to-modules matrices-r.biproduct 025.cokernel
test: coker([2] : ([4]) → ([4])) is presented by (2 4), i.e. ℤ/2. not: it is ℤ/4.
from: m:based:quotient_module m:based:quotient_map m:based:quotient_abstract m:based:cokernel_projection

### presentations-r.kernel
kind: method
statement: Suppose syzygies over R are finitely generated and computable (for finite generation: R left coherent, 025.coherent). Let (X;Y) be generators of {(x,y) : Ax = d'y}; then X generates the preimage of ker[A], and ker[A] is presented by the syzygies {z : Xz ∈ im d}. The image is presented by {z : Az ∈ im d'} on n generators.
as-functor: kernel in the category; exists for all morphisms iff R is left coherent.
why: left coherent (025.coherent): otherwise the kernel of a map between finitely presented modules need not be finitely generated.
origin: derived matrices-r.kernel matrices-r.solve
compute: ℤ, k[x]: Hermite form; k[x_1..x_n]: Gröbner bases; ℤ/n: Howell form.
engines: CAP: KernelObject (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd#L54) ; Macaulay2: kernel (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_modules.m2#L756) ; Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeModuleHom.jl#L455) ; Hecke: kernel (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Dual.jl#L199) ; AbstractAlgebra: kernel (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Solve.jl#L716)
formal: new: from LinearMap.ker and Module.Presentation.ofExact
needs: presentations-r.to-modules matrices-r.kernel matrices-r.solve 025.kernel 025.coherent
test: ker([2] : ([4]) → ([4])) ≅ ([2]) with inclusion [2]. not: it is 0.
from: m:based:kernel m:based:image m:based:inverse_image

### presentations-r.image-and-preimage
kind: method
statement: im[A] with inclusion [A] and presentation by relations {z : Az ∈ im d'}; for a submodule of coker d' generated by the columns of B the preimage under [A] is generated by {x : Ax ∈ im(B|d')}.
as-functor: epi–mono factorisation and pullback of subobjects, as 025.image.
why: coherent for finite generation of the relations.
origin: derived presentations-r.kernel presentations-r.cokernel
compute: as presentations-r.kernel.
engines: CAP: ImageObject (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd#L2341) ; Oscar: image (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubQuoHom.jl#L523) ; Macaulay2: image (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/MultiprojectiveVarieties.m2#L3569) ; AbstractAlgebra: preimage (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/MapTypes.jl#L109) ; Sage: inverse_image (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_morphism.py#L326)
formal: mathlib LinearMap.range [Mathlib/Algebra/Module/Submodule/Range.lean:61] ; new for the presentations
needs: presentations-r.kernel presentations-r.cokernel 025.image
test: im([2] : ([4]) → ([4])) ≅ ([2]) on the generator 2̄. not: the preimage of 0 under [2] : ([4]) → ([4]) is 0.
from: m:based:image m:based:inverse_image m:based:preimage

### presentations-r.subquotient
kind: constructor
statement: For matrices G, H with n rows the module (im G+im H)/im H is presented on the columns of G by {z : Gz ∈ im H}. Every finitely presented module is one, with G = 1; intersections, sums and homology ker/im of a complex are of this form.
as-functor: functor from pairs (G,H) with compatible matrices to this category.
why: coherent for finite relations.
origin: derived presentations-r.kernel 025.quotient
compute: one syzygy computation.
engines: Oscar: SubquoModule (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModule.jl#L10) ; Macaulay2: subquotient (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/subquotient-doc.m2#L6) ; Singular 4.3.2: modulo (kernel command)
formal: new: from Submodule.map and comap
needs: presentations-r.kernel 025.quotient
test: G = [2], H = [6] over ℤ gives ([3]). not: G = [2], H = [6] gives ([12]).
from: m:based:saturation m:based:submodule m:based:is_submodule

### presentations-r.direct-sum
kind: constructor
statement: d⊕d' = diag(d,d') with [1,0]ᵀ, [0,1]ᵀ, [1,0], [0,1]: a biproduct.
as-functor: biproduct functor, preserved by presentations-r.to-modules.
why: finite sums.
origin: derived matrices-r.biproduct
compute: copying.
engines: CAP: DirectSum (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/CAP/gap/UniversalObjects.gd#L690) ; Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/DirectSum.jl#L153) ; AbstractAlgebra: direct_sum (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/DirectSum.jl#L62) ; Hecke: direct_product (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L722)
formal: mathlib Module.Presentation.directSum [Mathlib/Algebra/Module/Presentation/DirectSum.lean:115]
needs: presentations-r.to-modules matrices-r.biproduct 025.direct-sum
test: ([2])⊕([3]) = (diag(2,3)) ≅ ([6]). not: ([2])⊕([2]) ≅ ([4]).
from: m:based:direct_sum

### presentations-r.tensor
kind: constructor
statement: R commutative: coker d⊗coker d' is presented by (d⊗1_{n'} | 1_n⊗d') on nn' generators ē_i⊗ē'_j; [A]⊗[B] = [A⊗B].
as-functor: symmetric monoidal structure; presentations-r.to-modules is strong monoidal.
why: R commutative.
origin: derived matrices-r.kronecker 025.tensor
compute: Kronecker products.
engines: CAP: TensorProductOnObjects (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/MonoidalCategories/gap/MonoidalCategoriesTensorProductOnObjectsAndTensorUnit.gd#L30) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2378) ; Macaulay2: tensor (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_modules.m2#L512) ; AbstractAlgebra: kronecker_product (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1832)
formal: mathlib Module.Presentation.tensor [Mathlib/Algebra/Module/Presentation/Tensor.lean:114]
needs: presentations-r.to-modules matrices-r.kronecker 025.tensor
test: ([4])⊗([6]) is presented by (4 6) ≅ ([2]). not: ([4])⊗([6]) ≅ ([24]).
from: m:based:tensor_product

### presentations-r.hom-module
kind: constructor
statement: R commutative and coherent: Hom(coker d,N) = ker(d^* : N^n → N^k) for any N; for N = coker d' it is Z/B with Z = {A ∈ Mat_{n'×n}(R) : Ad has columns in im d'} = ker(Mat_{n'×n}(R) → (coker d')^k) and B = {A : A has columns in im d'}, presented through presentations-r.kernel, with evaluation z ↦ the morphism it represents.
as-functor: internal hom: Hom(d,−) right adjoint to −⊗d.
why: commutative for the R-module structure; coherent for a finite presentation.
origin: derived presentations-r.kernel presentations-r.tensor 025.hom-module
compute: one kernel computation.
engines: CAP: InternalHomOnObjects (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/MonoidalCategories/gap/ClosedMonoidalCategories.gd#L33) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; Macaulay2: Hom (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_modules.m2#L520) ; Macaulay2: homomorphism (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/Hom.m2#L124) ; Sage: FGP_Homset (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_morphism.py#L461)
formal: new: from Module.FinitePresentation and LinearMap.ker
needs: presentations-r.kernel presentations-r.tensor 025.hom-module
test: Hom(([4]),([6])) ≅ ([2]) with generator [3]. not: Hom(([2]),R) ≅ ([2]) over ℤ (it is 0).
from: m:based:FGP_Homset m:based:hom

### presentations-r.base-change
kind: functor
statement: φ : R → S: d ↦ φ(d); coker φ(d) ≅ S⊗_R coker d. [A] ↦ [φ(A)].
as-functor: functor lying over 025.extension-of-scalars; pseudofunctorial in φ.
why: none
origin: derived matrices-r.base-change 025.extension-of-scalars
compute: apply φ to entries.
engines: Oscar: change_base_ring (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L3139) ; Macaulay2: promote (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/promote-doc.m2#L113) ; AbstractAlgebra: change_base_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7790)
formal: mathlib FinitePresentation.of_isBaseChange (finite presentation is preserved, R and S commutative) ; new for the matrix φ(d)
needs: presentations-r.to-modules matrices-r.base-change 025.extension-of-scalars
test: ([6]) over ℤ becomes ([1]) = 0 over ℤ/5. not: base change commutes with kernels for all φ.
from: m:based:base_extend m:based:change_ring

### presentations-r.tietze-moves
kind: theorem
statement: These operations on d give isomorphic objects: d ↦ dV (V ∈ GL_k); d ↦ Ud (U ∈ GL_n), isomorphism [U]; adding a relation in im d or deleting a relation in the span of the others; adding a generator e with a relation e = Σc_iē_i, or deleting one with a relation having a unit coefficient. Conversely two finite presentations of isomorphic modules are related by finitely many such moves.
as-functor: connectedness of the groupoid of finite presentations of a fixed module.
why: finite presentations for finitely many moves.
origin: native
compute: the moves are matrix operations; finding a sequence from a given isomorphism is explicit.
engines: CAP: LessGeneratorsTransformationTripleLeft (https://github.com/homalg-project/CAP_project/blob/a6563adbd400912e4ab29ad100403e350639f9f4/ModulePresentationsForCAP/gap/Tools.gd#L13) ; Oscar: prune_with_map (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/Presentation.jl#L682) ; Macaulay2: prune (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/minimalPresentation-doc.m2#L15) ; Macaulay2: trim (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/MultiprojectiveVarieties.m2#L4034)
formal: new: from .schanuel-comparison
needs: presentations-r.to-modules matrices-r.elementary-operations
test: ([2]) ∼ (diag(2,1)). not: ([2]) ∼ ([4]).
from: m:based:optimized m:based:with_added_multiple_of_row

### presentations-r.simplify
kind: constructor
statement: Deleting generators with a unit coefficient in some relation until none is left gives a presentation with no unit entries, together with mutually inverse matrices. Over a local ring (or graded, for homogeneous relations over a field) the result has the minimal number of generators; if redundant relations are also removed until k is minimal, the matrix is unique up to GL_n × GL_k; over ℤ it need not be minimal.
as-functor: object-level choice inside the isomorphism class.
why: local: over ℤ, (2 3) has no unit entry and presents 0.
origin: derived presentations-r.tietze-moves
compute: unit tests on entries.
engines: Macaulay2: minimalPresentation (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/minimalPresentation-doc.m2#L9) ; Macaulay2: prune (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/minimalPresentation-doc.m2#L15) ; Oscar: prune_with_map (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/Presentation.jl#L682) ; Oscar: simplify_light (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/HomologicalAlgebra.jl#L275) ; Singular 4.3.2: prune (kernel command) ; Sage: optimized (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L1379)
formal: new: from .tietze-moves
needs: presentations-r.tietze-moves 052.minimal-cover
test: [[1,0],[0,4]] simplifies to ([4]). not: simplification over ℤ reduces every presentation of 0 to the empty one.
from: m:based:optimized

### presentations-r.smith-decomposition
kind: constructor
statement: R a PID, U d V = D in Smith form: [U] : (d) → (D) is an isomorphism with inverse [U⁻¹], and (D) ≅ ⊕R/(d_i)⊕R^{n−r}; deleting rows with unit d_i gives the invariant factor presentation. Coordinates of x̄ are (Ux)_i mod d_i; generator i of the Smith basis is column i of U⁻¹.
as-functor: representative of the isomorphism class; (D) is a function of d, the isomorphism depends on U.
why: PID.
origin: derived matrices-r.smith-form
compute: ℤ, k[x]: transformation U and its inverse; V is not needed.
engines: Sage: smith_form_gens (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L1016) ; Sage: gens_to_smith (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L1046) ; Sage: smith_to_gens (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L1095) ; Hecke: snf (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L417) ; AbstractAlgebra: snf (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6344) ; GAP: IndependentGeneratorsOfAbelianGroup (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/grp.gd#L3117) ; Sage: linear_combination_of_smith_form_gens (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L636)
formal: mathlib Submodule.exists_smith_normal_form_of_le, Submodule.quotientEquivDirectSum (R^n/N as a direct sum of cyclic modules, only for N of rank n) ; new for the matrix form U d V = D
needs: matrices-r.smith-form presentations-r.to-modules
test: (diag(2,3)) → (diag(1,6)) by U = [[−1,1],[−3,2]]. not: U = 1 works for diag(2,3).
from: m:based:gens_to_smith m:based:smith_to_gens m:based:smith_form_gens m:based:smith_form_gen m:based:coordinate_vector m:based:linear_combination_of_smith_form_gens m:based:invariants m:based:ngens

### presentations-r.isomorphism-decision
kind: decision
statement: R a PID: d ≅ d' iff the non-unit invariant factors and n−rank d agree. For k[x_1..x_n], k a computable field, isomorphism of finite-dimensional or graded modules is decided by solving for an invertible element of Hom; for finitely presented modules over a general effective ring no algorithm is part of this specification.
as-functor: characteristic function on isomorphism classes.
why: PID in the stated algorithm.
origin: derived presentations-r.smith-decomposition 058.isomorphism-decision
compute: Smith forms.
engines: AbstractAlgebra: is_isomorphic (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Module.jl#L334) ; Hecke: is_isomorphic (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L628) ; Macaulay2 1.22: isIsomorphic (built in)
formal: new: from .smith-decomposition
needs: presentations-r.smith-decomposition 058.isomorphism-decision
test: (diag(2,3)) ≅ ([6]). not: (diag(2,2)) ≅ ([4]).
from: m:based:has_canonical_map_to

### presentations-r.fitting-ideal
kind: method
statement: R commutative: Fitt_i(coker d) = D_{n−i}(d), the ideal of (n−i)-minors (R for i ≥ n). It depends only on the module; Fitt_i ⊆ Fitt_{i+1}; Fitt_0 ⊆ Ann(M) and Ann(M)^n ⊆ Fitt_0; Fitt_i(S⊗M) = Fitt_i(M)S; Fitt_0(M⊕N) = Fitt_0(M)Fitt_0(N). M is projective of constant rank r iff Fitt_{r−1} = 0 and Fitt_r = R.
as-functor: functor from Core(finitely presented modules) to chains of ideals.
why: commutative for minors.
origin: derived matrices-r.determinantal-ideals presentations-r.tietze-moves
compute: minors; equality of ideals needs membership tests.
engines: Oscar: fitting_ideal (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/homological-algebra.jl#L61) ; Macaulay2: fittingIdeal (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L281) ; Sage: fitting_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L16849) ; Singular 4.3.2: fitting (homolog.lib)
formal: lean-categories LeanCategories.Lattices.Valued.FiniteProjectiveLatticeCat.fittingDiscriminantIdeal (only Fitt_0 of the discriminant)
needs: matrices-r.determinantal-ideals presentations-r.tietze-moves
test: Fitt_0(ℤ/2⊕ℤ/6) = 12ℤ, Fitt_1 = 2ℤ. not: Fitt_0(M) = Ann(M) for M = ℤ/2⊕ℤ/6.
from: m:based:fitting_ideal

### presentations-r.annihilator
kind: method
statement: R commutative: Ann(coker d) = ∩_j {r : r e_j ∈ im d}; for d square with det d a nonzerodivisor, det(d) ∈ Ann. Over a PID it is generated by the last invariant factor.
as-functor: on the core a functor to ideals.
why: commutative.
origin: derived 058.annihilator matrices-r.solve
compute: ideal quotients and intersections.
engines: Oscar: annihilator (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModule.jl#L1517) ; Macaulay2: annihilator (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/quotient.m2#L24) ; Sage: annihilator (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/fg_pid/fgp_module.py#L1858) ; Singular 4.3.2: quotient (kernel command)
formal: mathlib Module.annihilator (the definition) ; new for det(d) ∈ Ann and the generator over a PID
needs: 058.annihilator matrices-r.solve
test: Ann((diag(2,3))) = 6ℤ. not: Ann((diag(2,2))) = 4ℤ.
from: m:based:annihilator

### presentations-r.transpose-presentation
kind: constructor
statement: Over any ring R the Auslander transpose of d is the presentation dᵀ : (R^n)^* → (R^k)^* over R^op. With M = coker d there is an exact sequence 0 → M^* → (R^n)^* → (R^k)^* → Tr M → 0. Tr M is determined by M up to free (projective) summands only.
as-functor: duality of the stable category of finitely presented modules modulo maps through projectives; on matrices the functor transpose.
why: not a functor on finitely presented modules: ([1]) and (0×0) both present 0, with transposes ([1]) ≅ 0 and 0; ([2 0]) and ([2]) have transposes with cokernels ℤ/2⊕ℤ and ℤ/2.
origin: derived matrices-r.transpose presentations-r.cokernel
compute: transposition.
engines: Macaulay2: transpose (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/TensorComplexes.m2#L2012)
formal: new: Auslander transpose
needs: matrices-r.transpose presentations-r.cokernel presentations-r.to-modules
test: Tr of ([2]) over ℤ is ([2]). not: Tr M depends only on M up to isomorphism.
from: m:based:transpose

### presentations-r.homotopy-comparison
kind: comparison
statement: A pair (A,B) with Ad = d'B is a map of two-term complexes; the class [A] = 0 iff A = d'C for some C, which is the first half of a chain homotopy. H_0 is a full functor from two-term complexes up to homotopy to this category, not faithful, because B may change by maps into ker d'. After extending d and d' to free resolutions, chain maps up to homotopy are exactly the morphisms here.
as-functor: equivalence of this category with the full subcategory of K_{≥0}(free modules) on resolutions of finitely presented modules, by H_0.
why: exactness of the continued resolution: for two-term complexes alone (A,B) with A null-homotopic need not have B determined.
origin: derived 051.free-resolution 051.compatible-lifts
compute: lifting through the next syzygies.
engines: Macaulay2: resolution (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/ChainComplexExtras.m2#L1112) ; Oscar: free_resolution (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeResolutions.jl#L116)
formal: mathlib CategoryTheory.ProjectiveResolution.lift, CategoryTheory.ProjectiveResolution.liftHomotopy, CategoryTheory.ProjectiveResolution.homotopyEquiv ; new for the two-term version and the equivalence of categories
needs: 051.free-resolution presentations-r.equality-of-morphisms
test: [6] : ([6]) → ([6]) is zero since 6 = 6·1. not: H_0 is faithful on homotopy classes of maps of two-term complexes over ℤ/4 with d = d' = [2] (A = 0, B = 2).
from: m:based:free_resolution

### presentations-r.schanuel-comparison
kind: comparison
statement: For presentations d, d' of the same module M through covers q, q': im d ⊕ R^{n'} ≅ im d' ⊕ R^n, and the matrices diag(d,1_{n'},0) and diag(1_n,d',0) of suitable equal size are equivalent under GL×GL (Fitting's theorem).
as-functor: M ↦ equivalence class of d up to stabilisation is a complete invariant of M.
why: finite n, n' for matrices.
origin: derived 051.schanuel
compute: explicit block matrices from lifts between the covers.
engines: none
formal: new: Fitting's equivalence theorem
needs: 051.schanuel matrices-r.biproduct presentations-r.presentation
test: [2] and [[2,0],[0,1]] are stably equivalent. not: [2] and [6] are stably equivalent over ℤ.
from: none ; survey 5.5

### presentations-r.cardinality
kind: method
statement: R = ℤ: coker d is finite iff rank d = n, and then |coker d| = gcd of the n×n minors = ∏d_i = |det d| for k = n. For R = k[x]: dim_k coker d = degree of that gcd, finite iff rank d = n. In general the length over an Artinian quotient.
as-functor: 005.cardinality of the underlying set; ℕ∪{∞}-valued on the core.
why: ℤ has infinite cyclic modules, k[x] infinite-dimensional ones.
origin: derived presentations-r.fitting-ideal 058.order-and-length
compute: determinant or Hermite form.
engines: Sage: cardinality (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L914) ; GAP: Size (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd#L1535) ; Hecke: order (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Dual.jl#L131) ; AbstractAlgebra: order (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Groups.jl#L74)
formal: mathlib Submodule.natAbs_det_equiv, AddSubgroup.index_eq_natAbs_det (R = ℤ, N of rank n: |M/N| = |det|), Module.length ; new for the gcd of minors and R = k[x]
needs: presentations-r.fitting-ideal 058.order-and-length 005.cardinality
test: |coker [[2,1],[0,3]]| = 6. not: |coker (2 4)| = 8.
from: m:based:cardinality m:based:is_finite

### presentations-r.enumeration
kind: method
statement: R = ℤ or 𝔽_q[x]: with invariant factors d_i the elements of coker d are the tuples of residues modulo d_i through presentations-r.smith-decomposition, a finite product of enumerated sets ℤ/d_i (and ℤ for d_i = 0). The enumeration depends on U and on the enumerations of the factors.
as-functor: transport of a product enumeration along an isomorphism of sets.
why: none
origin: derived presentations-r.smith-decomposition 046.product-traversal
compute: from the Smith form.
engines: GAP: Enumerator (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/coll.gd#L1820) ; Sage: list (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L121) ; Hecke: gens (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Elem.jl#L54)
formal: mathlib Encodable.ofEquiv (transport of the structure) ; new for the product enumeration of residues
needs: presentations-r.smith-decomposition 046.enumeration 046.product-traversal
test: coker diag(2,2) has the four elements 0, e_1, e_2, e_1+e_2. not: coker diag(2,3) has 5 elements.
from: m:based:list m:based:cardinality

