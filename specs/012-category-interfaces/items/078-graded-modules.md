# 078-graded-modules: I-graded modules over a commutative ring R, and graded modules over graded rings
objects: a family (M_i)_{i∈I} of R-modules, I any set (a commutative monoid for tensor products, a group for shifts); the underlying module is ⊕_iM_i. Over an I-graded ring A: in addition maps A_i⊗M_j→M_{i+j}
morphisms: families f_i:M_i→N_i (degree 0 maps); maps of degree d are Hom(M,N(d)) and are a separate notion
kind: chosen (the grading is data)
paired-with: none; "admits a grading" is not used as a property
equality: elements: finitely many components; morphisms: degreewise; isomorphism in the graded category is finer than isomorphism of underlying modules
forgets-to: 078.forget-to-modules 078.evaluation
parallel-routes: none

### 078.object
kind: constructor
statement: A family (M_i)_{i∈I}; equivalently a module M with submodules M_i such that ⊕M_i→M is an isomorphism (internal grading). The two descriptions are equivalent through 078.forget-to-modules.
as-functor: GrMod_R^I=Fun(I,Mod_R) for the discrete category I.
why: none
origin: native
compute: decomposing an element needs the decomposition map M→⊕M_i as data
engines: Sage: homogeneous_component (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/steenrod/steenrod_algebra.py) ; Sage: degree_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/graded_modules_with_basis.py) ; Oscar: graded_free_module, grade (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl)
formal: mathlib CategoryTheory.GradedObject, DirectSum.Decomposition
needs: 025.direct-sum
test: R[x] with M_n=Rx^n ; not: R[x]=ΠRx^n
from: api:078-A01 leaf:078-r01 cat:graded_modules:GradedModules; Mathlib/Algebra/DirectSum/Decomposition.lean

### 078.hom
kind: map
statement: Hom(M,N)=Π_iHom_R(M_i,N_i). A linear map g:⊕M_i→⊕N_i is graded iff π_jgι_i=0 for i≠j, and then f_i=π_igι_i.
as-functor: Hom bifunctor to Mod_R; GrMod is an abelian category, exactness and all limits and colimits degreewise.
why: none
origin: native
compute: test on homogeneous generators
engines: Sage: FPModuleMorphism (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/morphism.py) ; Oscar: is_homogeneous (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl)
formal: mathlib CategoryTheory.GradedObject.categoryOfGradedObjects (morphisms are families), CategoryTheory.GradedObject.eval, DirectSum.lmap (the map of total modules) ; new for the criterion on ⊕M_i→⊕N_i and the abelian structure
needs: 078.object 025.linear-map
test: multiplication by x on R[x] is not of degree 0 ; not: every linear map of underlying modules is graded
from: api:078-A01

### 078.forget-to-modules
kind: functor
statement: Tot:GrMod_R^I→Mod_R, M↦⊕_iM_i with inclusions ι_i and projections π_i. Faithful, exact, preserves colimits and has right adjoint N↦(N)_i constant. It preserves finite products; for infinite I it does not preserve infinite ones.
as-functor: GrMod_R^I→Mod_R.
why: finite products: for infinite products see the test
origin: native
compute: identity on data for internal gradings
engines: none
formal: mathlib CategoryTheory.GradedObject.total, DirectSum.decomposeLinearEquiv
needs: 078.object 025.direct-sum
test: Tot(R[x])=R[x] ; not: Tot commutes with infinite products (Π_n of R in degree n: ΠM^{(n)} has total ⊕R, the module product is ΠR)
from: api:078-A01 leaf:078-r01; Mathlib/CategoryTheory/GradedObject.lean

### 078.evaluation
kind: functor
statement: ev_i:M↦M_i, exact with left and right adjoint N↦N[i] concentrated in degree i. π_i, ι_i relate ev_i and Tot naturally.
as-functor: GrMod_R^I→Mod_R for each i∈I.
why: none
origin: native
compute: projection
engines: Oscar: homogeneous_component (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl) ; Sage: homogeneous_component (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: mathlib CategoryTheory.GradedObject.eval, CategoryTheory.GradedObject.single
needs: 078.object
test: ev_2(R[x,y]) is free of rank 3 ; not: ev_i is faithful for |I|>1
from: api:078-A01; Mathlib/CategoryTheory/GradedObject/Single.lean

### 078.homogeneous-elements
kind: method
statement: x∈Tot(M) is homogeneous if x=ι_i(m) for some i; if x≠0, i is unique and is deg x. Every x is uniquely Σ_ix_i, finitely many x_i≠0. For I linearly ordered: top degree max{i:x_i≠0}, truncation Σ_{i<n}x_i.
as-functor: degree is an invariant of graded isomorphisms; x↦x_i is natural.
why: finitely many components: Tot is the direct sum, not the product
origin: derived 078.evaluation 078.forget-to-modules
compute: from the decomposition
engines: Sage: is_homogeneous, homogeneous_degree, maximal_degree, truncate (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py) ; Oscar: is_homogeneous, degree (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl)
formal: mathlib SetLike.IsHomogeneousElem, DirectSum.decompose
needs: 078.evaluation 078.forget-to-modules
test: x²+3x in ℤ[x] has components 3x, x² ; not: 0 has a well-defined degree
from: op:filtered_modules_with_basis:FilteredModulesWithBasis.ElementMethods.is_homogeneous op:filtered_modules_with_basis:FilteredModulesWithBasis.ElementMethods.homogeneous_degree op:filtered_modules_with_basis:FilteredModulesWithBasis.ElementMethods.homogeneous_component op:filtered_modules_with_basis:FilteredModulesWithBasis.ElementMethods.truncate; Mathlib/Algebra/DirectSum/Decomposition.lean

### 078.shift
kind: functor
statement: For an abelian group I and a∈I: suspension M[a]_i=M_{i−a} (moves degree 0 to degree a) and Serre twist M(a)_i=M_{a+i}; M(a)=M[−a]. M[a][b]=M[a+b]. A[a] is the free graded A-module on one generator of degree a, A(−a) the same module.
as-functor: Σ^a:GrMod→GrMod, an action of I by automorphisms, strict for the family description.
why: group: over I=ℕ the twist M(a) loses the components of degree <a; suspension exists for cancellative monoids with M[a]_i=0 when i∉a+I
origin: native
compute: reindexing
engines: Oscar: twist (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl) ; Sage: suspension (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/module.py)
formal: mathlib CategoryTheory.GradedObject.hasShift
needs: 078.object
test: R[x](1) has generator in degree −1 ; not: M[a]=M(a)
from: api:078-A02 leaf:078-r02

### 078.tensor
kind: functor
statement: For a commutative monoid I: (M⊗N)_k=⊕_{i+j=k}M_i⊗_RN_j, unit R in degree 0. The sum is over all pairs with i+j=k, infinite in number for I=ℤ, and is a direct sum with no support condition. Tot(M⊗N)≅Tot(M)⊗Tot(N).
as-functor: monoidal structure on GrMod_R^I (Day convolution); Tot is strong monoidal; f⊗g on homogeneous tensors.
why: none
origin: native
compute: homogeneous generators and relations
engines: Sage: tensor (https://github.com/sagemath/sage/blob/develop/src/sage/categories/modules_with_basis.py) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl)
formal: mathlib CategoryTheory.GradedObject.Monoidal.tensorObj, CategoryTheory.GradedObject.monoidalCategory, TensorProduct.directSum (Tot(M⊗N)≅Tot(M)⊗Tot(N)) ; new for Tot as a strong monoidal functor
needs: 078.object 025.tensor 025.direct-sum
test: R[x]⊗R[y]=R[x,y] with total degree ; not: the definition needs M and N to be nonzero in finitely many degrees
from: api:078-A02 leaf:078-r02; Mathlib/CategoryTheory/GradedObject/Monoidal.lean

### 078.koszul-symmetry
kind: cell
statement: For a homomorphism p:I→ℤ/2 (for I=ℤ, reduction mod 2), τ(x⊗y)=(−1)^{p(|x|)p(|y|)}y⊗x is a symmetry on (GrMod_R^I,⊗); the plain swap is another. The two symmetric monoidal categories are different and both are used.
as-functor: symmetries on one monoidal category; more generally any bicharacter χ:I×I→R^× with χ(i,j)χ(j,i)=1 gives one.
why: none
origin: native
compute: sign of the permutation of odd elements
engines: none
formal: mathlib TensorProduct.gradedComm, TensorProduct.gradedComm_symm (the sign (−1)^{ij} on the total modules), CategoryTheory.GradedObject.symmetricCategory (the plain swap) ; new for the signed symmetric monoidal structure and for bicharacters
needs: 078.tensor
test: for |x|=|y|=1, τ(x⊗y)=−y⊗x ; not: the plain swap and the Koszul swap are equal over ℤ
from: api:080-A02; Mathlib/CategoryTheory/GradedObject/Braiding.lean

### 078.internal-hom
kind: functor
statement: Over an abelian group I, Hom(M,N)_d=Π_iHom_R(M_i,N_{i+d}), maps of degree d; Hom(M⊗N,P)≅Hom(M,Hom(N,P)). Graded dual D(M)_{d}=Hom_R(M_{−d},R).
as-functor: closed monoidal structure on GrMod_R^I.
why: none
origin: native
compute: finitely generated M: finitely many matrices; M=⊕ over all degrees gives an infinite product
engines: Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/Hom_and_ext.jl)
formal: new from CategoryTheory.GradedObject families of ModuleCat homs
needs: 078.tensor 078.shift 025.hom-module
test: multiplication by x is in Hom(R[x],R[x])_1 ; not: Tot(Hom(M,N))=Hom_R(Tot M,Tot N) for M with infinitely many degrees
from: survey

### 078.graded-free
kind: universal
statement: For a graded set S→I, s↦d_s, the free graded module ⊕_sR[d_s] with homogeneous basis e_s of degree d_s: maps to N are families n_s∈N_{d_s}. Over a graded ring A: ⊕_sA[d_s]. S is any set over I.
as-functor: Set/I→GrMod_A, left adjoint to homogeneous elements; Hilbert series Σt^{d_s}·H_A when finite in each degree.
why: none
origin: native
compute: coordinates of homogeneous elements
engines: Oscar: graded_free_module (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl) ; Sage: free_graded_module (https://github.com/sagemath/sage/blob/develop/src/sage/categories/graded_algebras_with_basis.py) ; Sage: FreeGradedModule (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/free_module.py)
formal: new from CategoryTheory.GradedObject.single and direct sums
needs: 078.shift 078.evaluation 025.free
test: A=k[x]: degree 3 part of A[1]⊕A[2] is k{x²e₁,xe₂} ; not: a graded module that is free as a module has a basis in degree 0
from: cat:vector_spaces:VectorSpaces.Graded cat:vector_spaces:VectorSpaces.WithBasis.Graded op:graded_algebras_with_basis:GradedAlgebrasWithBasis.ParentMethods.free_graded_module

### 078.homogeneous-basis
kind: constructor
statement: A graded module with basis carries a basis (b_s) with each b_s homogeneous of degree d_s; M_n has basis {b_s:d_s=n}. Then the grading is recovered from s↦d_s. This is a separate category with the basis as data.
as-functor: graded based modules→GrMod_R and →based modules; both composites to Mod_R agree by an identity cell.
why: none
origin: native
compute: selecting indices of given degree needs decidable equality in I
engines: Sage: degree_on_basis, homogeneous_component_basis, basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: mathlib Module.Basis, DirectSum.IsInternal.collectedBasis
needs: 078.graded-free 054.basis
test: monomials form a homogeneous basis of k[x,y] ; not: every basis of a graded free module is homogeneous (1+x, x of k[x]_{≤1})
from: cat:graded_modules_with_basis:GradedModulesWithBasis op:filtered_modules_with_basis:FilteredModulesWithBasis.ElementMethods.degree_on_basis op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.homogeneous_component_basis

### 078.scaling-action
kind: method
statement: For I=ℤ and a unit u∈R^×, x_n↦u^nx_n is an automorphism of M, natural and monoidal; u=−1 is degree negation. A ℤ-grading on M is the same as a comodule structure over R[t,t⁻¹], x_n↦x_n⊗t^n.
as-functor: R^×→Aut^⊗(id_{GrMod}); for the ℕ grading any u∈R acts by endomorphisms.
why: none
origin: native
compute: componentwise
engines: Sage: degree_negation (https://github.com/sagemath/sage/blob/develop/src/sage/categories/graded_modules_with_basis.py)
formal: mathlib LaurentPolynomial, DirectSum.lmap (the notions) ; new for the action and the comodule description
needs: 078.object coalgebras-r.comodules
test: on Λ(M), u=−1 is the grade involution ; not: x_n↦n·x_n is a monoidal automorphism (it is a derivation)
from: op:graded_modules_with_basis:GradedModulesWithBasis.ElementMethods.degree_negation op:graded_modules_with_basis:GradedModulesWithBasis.ParentMethods.degree_negation

### 078.graded-submodule-quotient
kind: universal
statement: A submodule N⊆Tot M is graded if x∈N implies every x_i∈N; equivalently N is generated by homogeneous elements. Then M/N is graded with (M/N)_i=M_i/N_i. Kernels, images, cokernels of graded maps are graded.
as-functor: subobjects and quotients in GrMod.
why: none
origin: native
compute: homogeneous Gröbner bases or degreewise linear algebra; the residue of b_s off the leading terms is a homogeneous basis over a field
engines: Sage: submodule, quotient_module (https://github.com/sagemath/sage/blob/develop/src/sage/categories/graded_modules_with_basis.py) ; Oscar: quo, sub (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModuleElem.jl)
formal: mathlib HomogeneousSubmodule
needs: 078.hom 025.quotient 028.submodule
test: (x²,y)⊆k[x,y] is graded ; not: (x+1) is a graded submodule of k[x]
from: op:graded_modules_with_basis:GradedModulesWithBasis.ParentMethods.submodule op:graded_modules_with_basis:GradedModulesWithBasis.ParentMethods.quotient_module cat:graded_modules_with_basis:GradedModulesWithBasis.Quotients op:graded_modules_with_basis:GradedModulesWithBasis.Quotients.ElementMethods.degree op:graded_modules_with_basis:GradedModulesWithBasis.Quotients.ParentMethods.degree_on_basis

### 078.change-of-grading
kind: functor
statement: For a map θ:I→J: θ_!M_j=⊕_{θ(i)=j}M_i, left adjoint to θ^*N_i=N_{θ(i)}; θ_*M_j=Π_{θ(i)=j}M_i right adjoint. For a monoid homomorphism θ_! is strong monoidal. J a point: θ_!=Tot. Fibres may be infinite.
as-functor: θ_!⊣θ^*⊣θ_*:GrMod^I↔GrMod^J.
why: none
origin: native
compute: regrouping
engines: none
formal: mathlib CategoryTheory.GradedObject.map (θ_!), CategoryTheory.GradedObject.comap (θ^*) ; new for θ_*, the two adjunctions and the monoidal structure of θ_!
needs: 078.object 078.forget-to-modules
test: ℤ²→ℤ, (a,b)↦a+b gives total degree on k[x,y] ; not: a ℤ-grading determines a ℤ²-grading
from: api:080-A01; Mathlib/CategoryTheory/GradedObject.lean

### 078.hilbert-series
kind: method
statement: If every M_i has finite length ℓ(M_i) over R, H_M:I→ℕ, i↦ℓ(M_i), written Σℓ(M_i)t^i. Over a field, dimension. Additive on exact sequences; H_{M⊗N}=H_MH_N over a field when the convolution is finite in each degree; H_{M[a]}=t^aH_M.
as-functor: invariant on Core, additive: K₀→functions I→ℤ.
why: finite length in each degree: k[x_n:n∈ℕ] with all degrees 1 has infinite M₁; the tensor formula needs finite convolution, false for k[x,x⁻¹]⊗k[x,x⁻¹]; a field, as ℓ(ℤ/2⊗ℤ/3)=0
origin: native
compute: finitely presented graded modules over k[x₁..x_n]: rational function Q(t)/Π(1−t^{d_i}) from a Gröbner basis
engines: Oscar: hilbert_series, hilbert_function, hilbert_polynomial (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/mpoly-affine-algebras.jl) ; Sage: hilbert_series (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py) ; Macaulay2: hilbertSeries (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Macaulay2Doc/functions/hilbertSeries-doc.m2)
formal: new from Module.length and PowerSeries.mk ; lean-categories LeanCategories.Algebra.GradedModuleHilbertPolynomialData (the eventually polynomial case over a field)
needs: 078.object 078.shift 078.tensor
test: H of k[x,y] is 1/(1−t)² ; not: H_M determines M up to isomorphism for modules over a graded ring (k[x]/(x²) and k⊕k[1] over k[x])
from: op:filtered_modules_with_basis:FilteredModulesWithBasis.FiniteDimensional.ParentMethods.hilbert_series

### 078.modules-over-graded-ring
kind: functor
statement: For an I-graded ring A (graded-algebras), GrMod_A: graded M with A_iM_j⊆M_{i+j}, degree 0 maps. It is abelian with direct sums, projective generators A[a] (I a group) and a forgetful functor to Mod_A that is exact and faithful. For a graded algebra map A→B: B⊗_A− ⊣ restriction.
as-functor: GrMod_A→Mod_{Tot A}; GrMod_A→GrMod_R.
why: none
origin: native
compute: presentations with homogeneous matrices
engines: Oscar: graded_free_module, graded_map, twist (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl) ; Sage: FPModule (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/module.py)
formal: mathlib GradedRing, HomogeneousSubmodule (graded modules as a category are new)
needs: 078.object graded-algebras.object 025.from-action
test: A=k[x], M=A/(x²)[1] ; not: an A-module that admits a grading admits only one
from: cap:modules.fp-graded-and-matrix

### 078.minimal-generators
kind: theorem
statement: Let A be ℕ-graded with A₀=k a field, 𝔪=⊕_{i>0}A_i and M bounded below. If M=𝔪M then M=0. Homogeneous m_s generate M iff they span M/𝔪M; a minimal homogeneous generating set maps to a basis of M/𝔪M; a graded projective bounded below module is graded free. M need not be finitely generated.
as-functor: M↦M/𝔪M=k⊗_AM, right exact.
why: bounded below: M=k[x,x⁻¹] over k[x] has 𝔪M=M; A₀ a field (or local): over A₀=ℤ, minimal generating sets have different sizes ({1} and {2,3} of ℤ)
origin: native
compute: over a field: linear algebra degree by degree
engines: Sage: minimal_presentation, generator_degrees (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/module.py) ; Oscar: minimal_generating_set (https://github.com/oscar-system/Oscar.jl/blob/master/src/Rings/MPolyQuo.jl)
formal: new graded Nakayama lemma by induction on degree
needs: 078.modules-over-graded-ring 078.graded-free
test: k[x,y]: 𝔪 has 2 minimal generators ; not: the lemma holds for ungraded modules over k[x] (k[x]/(x−1))
from: cap:modules.fp-graded-and-matrix

### 078.fp-graded-modules
kind: constructor
statement: M is finitely presented graded if it is the cokernel of a homogeneous map ⊕A[e_j]→⊕A[d_i] of finite rank. For A connected, finite in each degree over a field, kernels, images, cokernels, Hom in a degree, lifts through surjections and resolutions up to a given degree are finite computations, also for noncommutative A such as the Steenrod algebra.
as-functor: full subcategory of GrMod_A; closed under cokernels, under kernels when A is graded coherent.
why: finite presentation: gives finite data. Coherence for kernels: for A=k[x,y₁,y₂,…]/(xy_i : i≥1), |x|=1, |y_i|=i, the kernel (y₁,y₂,…) of x:A[1]→A is not finitely generated. The mod p Steenrod algebra is coherent: it is a union of finite subalgebras A(n) over which it is free, and a map of finitely presented modules is induced from some A(n).
origin: native
compute: truncated linear algebra per degree
engines: Sage: FPModule (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/free_morphism.py) ; Sage: resolution (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/free_module.py) ; Sage: homology (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/morphism.py) ; Sage: suspension (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/free_module.py) ; Sage: vector_presentation (https://github.com/sagemath/sage/blob/develop/src/sage/modules/fp_graded/element.py)
formal: new cokernels in 078.modules-over-graded-ring
needs: 078.modules-over-graded-ring 078.minimal-generators
test: A/(Sq¹) in degree 1 is 0 for the mod 2 Steenrod algebra A ; not: every graded module over A is finitely presented
from: cap:modules.fp-graded-and-matrix

### 078.betti-numbers
kind: method
statement: For A as in 078.minimal-generators and M bounded below, a graded free resolution F_• is minimal if d(F_i)⊆𝔪F_{i−1}; it exists, is unique up to (non-unique) isomorphism, and F_i≅⊕_jA[j]^{β_{ij}}, β_{ij}=dim_kTor_i^A(k,M)_j. Regularity sup{j−i:β_{ij}≠0}. Finiteness of β_{ij} needs A finite in each degree with M finitely generated per degree.
as-functor: M↦Tor^A(k,M), functorial; the resolution functorial up to homotopy.
why: hypotheses on A as in 078.minimal-generators
origin: native
compute: Schreyer syzygies and minimization
engines: Oscar: minimal_betti_table, betti_table, cm_regularity (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl) ; Sage: betti, shifts (https://github.com/sagemath/sage/blob/develop/src/sage/homology/graded_resolution.py) ; Macaulay2: regularity, betti (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Macaulay2Doc/functions/betti-doc.m2)
formal: new from 078.minimal-generators and 081.ext-tor
needs: 078.minimal-generators 081.free-resolution 081.ext-tor
test: k over k[x,y]: β=1,2,1 in internal degrees 0,1,2 ; not: M and its Betti numbers determine each other
from: m:based:graded_free_resolution cap:resolutions.free-and-graded

### 078.truncation-and-veronese
kind: method
statement: For A=k[x₁..x_n] with a positive grading, the truncation M_{≥d}=⊕_{i≥d}M_i is a graded submodule; for the standard grading and M finitely generated, M_{≥d} is generated in degree d for every d≥reg M. Veronese A^{(r)}=⊕A_{ri}.
as-functor: truncation is an exact subfunctor of the identity of GrMod_A for ℕ-graded A.
why: ℕ-graded A: A_iM_{≥d}⊆M_{≥d} needs i≥0
origin: native
compute: degreewise
engines: Macaulay2: truncate, basis (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2) ; Oscar: truncate (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/ModulesGraded.jl)
formal: new graded submodule
needs: 078.modules-over-graded-ring 078.betti-numbers
test: k[x]_{≥2}=(x²) ; not: M_{≥d} is a direct summand of M in GrMod_A
from: survey
