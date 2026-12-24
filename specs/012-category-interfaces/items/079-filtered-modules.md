# 079-filtered-modules: I-filtered modules over a commutative ring R, I a linearly ordered set (partially ordered where stated)
objects: a module M with submodules F_i⊆M, F_i⊆F_j for i≤j (increasing; a decreasing filtration is an increasing one over I^op); equivalently M with a functor I→Sub(M). Exhaustive, separated, bounded below, complete are properties, not part of the definition
morphisms: linear maps f with f(F_iM)⊆F_iN
kind: chosen (the filtration is data)
paired-with: none
equality: filtrations: equality of each F_i; morphisms as linear maps; filtered isomorphism is finer than bijective filtered map
forgets-to: 079.forget-to-modules 079.filtration-step
parallel-routes: none

### 079.object
kind: constructor
statement: The data of the header. From elements m_s with degrees d_s∈I: F_i=span{m_s:d_s≤i}, the smallest filtration with m_s∈F_{d_s}. For decreasing filtrations F^n over ℤ use I=ℤ^op, F^n=F_{−n}.
as-functor: FilMod_R^I: full subcategory, on the triples with all D_i→M injective, of the category of triples (D:I→Mod_R, M, cocone D⇒M).
why: none
origin: native
compute: F_i as submodules by generators; containment tests F_i⊆F_j
engines: Sage: FilteredVectorSpace, get_degree (https://github.com/sagemath/sage/blob/develop/src/sage/modules/filtered_vector_space.py)
formal: mathlib IsFiltration (an increasing family in a preorder of subobjects with the family of the suprema of the smaller steps) ; new for the smallest filtration with m_s∈F_{d_s}
needs: 028.submodule 009.linear-order
test: F_n=polynomials of degree ≤n in R[x] ; not: polynomials of degree exactly n together with 0 form F_n
from: con:Filtered api:079-A01 leaf:079-r01 cat:filtered_modules:FilteredModules cap:modules.filtered-graded-and-quadratic; Mathlib/RingTheory/FilteredAlgebra/Basic.lean

### 079.hom
kind: map
statement: Linear maps preserving every F_i. The category is additive with kernels (F_i∩ker f), cokernels (images of F_i), products (ΠF_i), direct sums (⊕F_i); it is not abelian.
as-functor: FilMod_R^I is quasi-abelian; Hom is a bifunctor to Mod_R.
why: none
origin: native
compute: test on generators m_s
engines: none
formal: new from Submodule.map and IsFiltration
needs: 079.object 025.linear-map
test: multiplication by x on R[x] with F_n is filtered of degree 1 and not of degree 0 ; not: a bijective filtered map is an isomorphism (id:(R,F_0=0,F_1=R)→(R,F_0=R))
from: api:079-A01

### 079.forget-to-modules
kind: functor
statement: (M,F)↦M; faithful, has left adjoint (F_i=0 for all i) and right adjoint (F_i=M for all i), so preserves all limits and colimits.
as-functor: FilMod_R^I→Mod_R.
why: none
origin: native
compute: identity on data
engines: none
formal: new (no category of filtered modules exists)
needs: 079.object
test: (R;F_0=0,F_1=R) and (R;F_0=R) have underlying module R ; not: this functor is conservative
from: api:079-A01

### 079.filtration-step
kind: functor
statement: M↦F_iM and the inclusions F_i⊆F_j natural in M. F_i preserves kernels and products; it preserves cokernels only up to the induced quotient filtration.
as-functor: FilMod_R^I→Fun(I,Mod_R), fully faithful onto diagrams of monomorphisms into a cocone; for exhaustive filtrations M=colim F_i.
why: exhaustive: with F_i=0 for all i the diagram does not recover M
origin: native
compute: the stored submodules
engines: Sage: get_degree (https://github.com/sagemath/sage/blob/develop/src/sage/modules/filtered_vector_space.py) ; Sage: basis, homogeneous_component (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: mathlib IsFiltration
needs: 079.object 079.hom
test: F_1 of R[x] has basis 1,x ; not: F_i is right exact on all maps with cokernel
from: api:079-A02 leaf:079-r02

### 079.order-of-element
kind: method
statement: For I=ℤ (or any I where the infimum exists in I∪{±∞}), ord(m)=inf{i:m∈F_i}; For I=ℤ, m has order i exactly if m∈F_i∖F_{<i}, F_{<i}=Σ_{j<i}F_j. ord(m+n)≤max(ord m,ord n), equality if the orders differ. A filtered map does not increase ord.
as-functor: ord:Und(M)→I∪{±∞}.
why: none
origin: native
compute: smallest i with m∈F_i; termination needs a lower bound for ord on m
engines: Sage: degree, maximal_degree (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: new from InfSet.sInf and IsFiltration
needs: 079.filtration-step
test: ord(x²+x)=2 ; not: ord(m+n)=max(ord m,ord n) always (x and −x+1)
from: op:filtered_modules_with_basis:FilteredModulesWithBasis.ElementMethods.maximal_degree op:filtered_modules_with_basis:FilteredModulesWithBasis.Subobjects.ElementMethods.degree op:filtered_modules_with_basis:FilteredModulesWithBasis.Subobjects.ElementMethods.maximal_degree

### 079.associated-graded
kind: functor
statement: gr_i(M)=F_i/F_{<i}, gr(M)=(gr_iM)_i; for I=ℤ, F_{<i}=F_{i−1}. The symbol σ_i:F_i→gr_i. gr(f)σ_i=σ_i f.
as-functor: gr:FilMod_R^I→GrMod_R^I (078), additive; not exact on all kernels, exact on strict sequences.
why: none
origin: native
compute: quotient of consecutive steps
engines: Sage: graded (https://github.com/sagemath/sage/blob/develop/src/sage/modules/filtered_vector_space.py) ; Sage: graded_algebra, induced_graded_map (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: new from Submodule.mkQ and CategoryTheory.GradedObject ; lean-categories Ideal.Filtration.gradedSMulPowers (filtrations by powers of an ideal)
needs: 079.filtration-step 025.quotient 078.object
test: gr_n(R[x])=R·σ(x^n) ; not: gr is faithful (a map lowering degree has gr=0)
from: api:079-A03 leaf:079-r03 op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.graded_algebra op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.induced_graded_map cap:algebras.associated-graded

### 079.exhaustive-separated-complete
kind: decision
statement: Exhaustive: ∪F_i=M (for directed I). Separated: ∩F_i=0. Complete: M→lim_iM/F_i is an isomorphism (contains separated). Bounded below: F_i=0 for some i; finite: also F_j=M for some j; discrete: gr supported in a well-ordered set. Each is a full subcategory.
as-functor: full subcategories of FilMod_R^I; finite ⇒ exhaustive, complete.
why: directed I: otherwise ∪F_i need not be a submodule
origin: native
compute: finite filtrations: finite check; otherwise from generators with degrees
engines: Sage: is_exhaustive, is_separating (https://github.com/sagemath/sage/blob/develop/src/sage/modules/filtered_vector_space.py)
formal: mathlib IsHausdorff, IsAdicComplete (for the adic filtration) ; new for general filtrations
needs: 079.object
test: the p-adic filtration on ℤ_(p) is separated and not complete ; not: every filtration is exhaustive
from: api:079-A01; Mathlib/RingTheory/AdicCompletion/Basic.lean

### 079.gr-detects
kind: theorem
statement: Let f:M→N be filtered with gr(f) an isomorphism, and let M be complete and exhaustive, N separated and exhaustive (I=ℤ). Then f is a filtered isomorphism. If the filtrations are bounded below, injectivity (surjectivity) of gr(f) gives that of f and strictness, given exhaustiveness.
as-functor: gr is conservative on complete exhaustive filtered modules.
why: exhaustive: F_i=0 for all i has gr=0 for any M; separated: F_i=M for all i has gr=0; completeness of the source: ℤ_(p)→ℤ_p is an isomorphism on gr and not bijective (source separated only)
origin: native
compute: —
engines: none
formal: new, for mathlib AdicCompletion in the adic case
needs: 079.associated-graded 079.exhaustive-separated-complete
test: an endomorphism 1−u with u lowering the filtration degree of a finite filtration is invertible ; not: gr(f) iso implies f iso with no hypothesis
from: cap:algebras.associated-graded

### 079.strict-maps
kind: decision
statement: f is strict if f(M)∩F_iN=f(F_iM) for all i. A sequence A→B→C with gf=0 of exhaustive, bounded below filtrations is strict exact iff gr A→gr B→gr C is exact. Coimage→image is bijective always, a filtered isomorphism iff f is strict.
as-functor: strict short exact sequences give the exact structure for which gr is exact.
why: bounded below and exhaustive as in 079.gr-detects
origin: native
compute: compare two submodules for each jump
engines: none
formal: new from Submodule.comap and Submodule.map
needs: 079.associated-graded 079.gr-detects
test: inclusion of a submodule with induced filtration is strict ; not: the composite of strict maps is strict (k→k²→k, inclusion e₁ and projection along e₁−e₂, F_0=span(e₂), F_1=k²)
from: survey; Deligne

### 079.induced-filtrations
kind: functor
statement: On N⊆M: F_iN=N∩F_iM; on M/N: image of F_i; on M⊕N, ΠM_s termwise; on M⊗N over a field or for flat pieces: F_k=Σ_{i+j=k}im(F_iM⊗F_jN); Hom: F_d={f:f(F_i)⊆F_{i+d}}. gr(N)⊆gr(M) and gr(M/N)=gr(M)/gr(N).
as-functor: the operations of FilMod; ⊗ and Hom need I an ordered abelian group.
why: field or flat for gr(M⊗N)≅gr M⊗gr N: over ℤ, F_0=2ℤ⊆F_1=ℤ gives F_0⊗ℤ/2→ℤ⊗ℤ/2 zero
origin: native
compute: intersections and images of submodules
engines: Sage: direct_sum, tensor_product, dual, exterior_power, symmetric_power, shift (https://github.com/sagemath/sage/blob/develop/src/sage/modules/filtered_vector_space.py)
formal: mathlib Submodule.comap, Submodule.map (one step on N and on M/N) ; new for the filtrations on sums, products, tensor and Hom and for gr of them
needs: 079.object 079.associated-graded 025.tensor
test: degree on k[x]⊗k[y] is total degree ; not: gr(M⊗N)=gr M⊗gr N over any ring
from: cat:filtered_modules_with_basis:FilteredModulesWithBasis.Subobjects op:filtered_modules_with_basis:FilteredModulesWithBasis.Subobjects.ParentMethods.degree_on_basis cap:modules.filtered-graded-and-quadratic

### 079.filtration-from-grading
kind: functor
statement: A graded M over linearly ordered I has the filtration F_i=⊕_{j≤i}M_j, exhaustive since supports are finite; for I=ℤ separated. gr∘Fil≅id naturally.
as-functor: Fil:GrMod_R^I→FilMod_R^I, faithful, right inverse of gr up to natural isomorphism.
why: separated: for I with least element 0, F_0=M_0 lies in every step; for I=ℤ finite supports give ∩F_i=0
origin: native
compute: identity on homogeneous components
engines: Sage: from_graded_conversion, to_graded_conversion (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: new from DirectSum and IsFiltration
needs: 079.associated-graded 078.object
test: Fil(R[x])=degree filtration ; not: Fil is full (x↦x+1 is filtered)
from: op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.from_graded_conversion

### 079.splitting
kind: method
statement: A splitting is a filtered isomorphism s:Fil(gr M)→M with gr(s)=id. It exists if the filtration over ℤ is exhaustive, bounded below and each gr_i is projective; two splittings differ by an automorphism inducing 1 on gr. It is chosen data and not natural in M.
as-functor: torsor under {g∈Aut(M):gr g=1} when nonempty.
why: gr_i projective: 2ℤ⊆ℤ with F_0=2ℤ,F_1=ℤ has gr=ℤ⊕ℤ/2; bounded below: otherwise the induction has no start (a complete filtration allows infinite sums instead)
origin: native
compute: solving section problems degree by degree
engines: Sage: to_graded_conversion, projection (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: mathlib LinearMap.exists_rightInverse_of_surjective, Module.projective_lifting_property (one projective quotient F_i→gr_i) ; new for the splitting of the filtration
needs: 079.filtration-from-grading 079.gr-detects 054.basis
test: basis x^n+lower terms gives a splitting of R[x] ; not: the splitting is unique (x↦x or x↦x+1)
from: op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.to_graded_conversion op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.projection

### 079.filtered-basis
kind: constructor
statement: A based module with degree function d:S→I and F_i=span{b_s:d_s≤i}. gr_i has basis σ(b_s), d_s=i; the basis determines a splitting.
as-functor: filtered based modules→FilMod_R and →based modules, with identity cell over Mod_R.
why: none
origin: native
compute: degree of Σr_sb_s is max d_s over the support
engines: Sage: FilteredModulesWithBasis, degree_on_basis, homogeneous_component_basis, truncate (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: new from Module.Basis
needs: 079.splitting 054.basis
test: PBW monomials of U(𝔤) by length ; not: every basis of M is filtered (1,1+x of span(1,x) is; x,x+1 is not)
from: cat:vector_spaces:VectorSpaces.Filtered cat:vector_spaces:VectorSpaces.WithBasis.Filtered cat:filtered_modules_with_basis:FilteredModulesWithBasis op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.basis op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.homogeneous_component

### 079.hilbert-function
kind: method
statement: i↦ℓ(F_i) if finite, and Σℓ(gr_i)t^i; for exhaustive filtrations by finite length modules with F_i=0 for i≪0: ℓ(F_n)=Σ_{i≤n}ℓ(gr_i).
as-functor: additive on strict exact sequences.
why: finite length of F_i: definition of ℓ
origin: derived 079.associated-graded 078.hilbert-series
compute: from gr
engines: Sage: hilbert_series (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_modules_with_basis.py)
formal: new from Module.length, Module.length_eq_add_of_exact
needs: 079.associated-graded 078.hilbert-series
test: R[x] over a field: ℓ(F_n)=n+1 ; not: the Hilbert series determines the filtration on a given module
from: op:filtered_modules_with_basis:FilteredModulesWithBasis.ParentMethods.hilbert_series cat:filtered_modules_with_basis:FilteredModulesWithBasis.FiniteDimensional

### 079.hilbert-samuel
kind: method
statement: Let R be a commutative noetherian local ring with maximal ideal 𝔪, I an 𝔪-primary ideal, M≠0 finitely generated, d=dim M. For the I-adic filtration, n↦length(M/I^nM) is finite and for n≫0 equal to a polynomial P(n) of degree d with leading coefficient e(I,M)/d!, where e(I,M) is a positive integer, the multiplicity. For d=0 it is length(M).
as-functor: Core of finitely generated nonzero modules→ℚ[n].
why: 𝔪-primary: for I=0 and dim M>0 the length of M/IM is infinite. M≠0: for M=0 the polynomial is 0 and has no leading coefficient. n≫0: for small n the values can differ from P.
origin: derived 079.hilbert-function
compute: Hilbert series of the associated graded module over gr_I(R), from a standard basis in a local order.
engines: Singular: hilb, mult (https://www.singular.uni-kl.de/Manual/latest/index.htm) ; Macaulay2: multiplicity in package ReesAlgebra (https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/ReesAlgebra/html/)
formal: lean-categories LeanCategories/Algebra/HilbertSamuel.lean:32 (hilbertSamuelFunction, n↦length(R/𝔪^n) only), LeanCategories.Algebra.EventuallyPolynomialData ; new for modules, for the existence and degree of the polynomial and for the multiplicity
needs: 079.hilbert-function 079.associated-graded 025.length 030.krull-dimension local-rings.is-local noetherian-rings.is-noetherian
test: R=M=k[[x,y]]/(y²−x³), I=𝔪: length(R/𝔪^n)=2n−1 for n≥1, so e=2. not: e(I,M)=1 for every domain R=M and I=𝔪.
from: ; standard theory

### 079.connected
kind: decision
statement: An ℕ-filtered module (or algebra) is connected if F_0≅R; for algebras F_0=R·1 with R→F_0 bijective. For a graded object: M_0≅R.
as-functor: full subcategory; gr and Fil preserve it.
why: none
origin: native
compute: rank 1 free test for F_0
engines: none
formal: new from IsFiltration
needs: 079.object 079.associated-graded
test: Sym(M), Λ(M), T(M) are connected ; not: R×R with F_0=R×R is connected
from: cat:filtered_modules:FilteredModules.Connected op:filtered_modules:FilteredModules.SubcategoryMethods.Connected

### 079.rees-module
kind: functor
statement: For I=ℤ: Rees(M)=⊕_iF_it^i⊆M[t,t⁻¹], a graded R[t]-module, |t|=1; Rees/t≅gr(M), Rees[t⁻¹]≅M[t,t⁻¹] for exhaustive F, Rees/(t−1)≅M.
as-functor: equivalence of FilMod_R^ℤ (exhaustive) with t-torsion free graded R[t]-modules, quasi-inverse N↦colim_t N_i.
why: exhaustive: the inverse construction only sees ∪F_i
origin: native
compute: generators m_st^{d_s}
engines: none
formal: mathlib reesAlgebra (adic case) ; new for filtered modules and the specializations
needs: 079.object 079.associated-graded 078.modules-over-graded-ring
test: Rees(R[x])=R[t][xt] ; not: Rees(M)≅gr(M)⊗R[t] in general (F_0=2ℤ,F_1=ℤ)
from: survey; Mathlib/RingTheory/ReesAlgebra.lean

### 079.completion
kind: functor
statement: For a decreasing filtration F^n, M^=lim_nM/F^nM with F^nM^=ker(M^→M/F^n); complete, and M→M^ induces an isomorphism on gr. Left adjoint to the inclusion of complete filtered modules.
as-functor: FilMod→complete FilMod, reflector.
why: none
origin: native
compute: elements to finite precision; equality undecidable from finite precision
engines: none
formal: mathlib AdicCompletion (adic filtration) ; new for general filtrations and the adjunction
needs: 079.exhaustive-separated-complete 025.limit
test: ℤ with 2-adic filtration gives ℤ_2 ; not: completion for the adic filtration is exact on all modules
from: survey

### 079.multi-filtration
kind: constructor
statement: Families of filtrations (F^s)_{s∈S} on one module, S any set; maps preserve each. Two filtrations on a finite dimensional vector space have a common adapted basis; three in general do not.
as-functor: FilMod^S: fibre product of FilMod over Mod_R.
why: two: lines in k² spanned by e₁, e₂, e₁+e₂ have no common adapted basis
origin: native
compute: sums and intersections of subspaces
engines: Sage: MultiFilteredVectorSpace, get_filtration (https://github.com/sagemath/sage/blob/develop/src/sage/modules/multi_filtered_vector_space.py)
formal: new limit over Mod_R
needs: 079.object 079.splitting
test: Klyachko data of a toric vector bundle: one ℤ-filtration per ray ; not: gr for one filtration determines the other
from: cap:modules.filtered-graded-and-quadratic

### 079.tensor-filtration
kind: functor
statement: R commutative, M and N filtered by F and G. H_k=Σ_{i+j≤k}im(F_i⊗G_j→M⊗N) filters M⊗N. The map gr(M)⊗gr(N)→gr(M⊗N), [x]⊗[y]↦[x⊗y], is surjective in each degree and natural; it is bijective if all steps are direct summands, for example over a field.
as-functor: ⊗:FilMod_R×FilMod_R→FilMod_R, with a natural transformation gr⊗gr⇒gr(−⊗−).
why: direct summands: for R=ℤ, F_0=2ℤ⊂F_1=ℤ and N=ℤ/2 in degree 0 the map is ℤ/2→0 in degree 0 (truth).
origin: native
compute: images of finitely presented steps; for infinitely many pairs (i,j) with i+j≤k only if the filtrations are bounded below.
engines: none
formal: new from Submodule.map₂ (the step im(F_i⊗G_j))
needs: 079.filtration-step 079.associated-graded 025.tensor 028.sum
test: for ℤ filtered by F_0=2ℤ⊂F_1=ℤ and N=ℤ/2 in degree 0, H_0=0 and H_1=ℤ/2. not: gr(M)⊗gr(N)→gr(M⊗N) is injective for these two modules.
from: api:079-A03 leaf:079-r03
