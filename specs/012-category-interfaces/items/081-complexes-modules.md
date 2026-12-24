# 081-complexes-modules: chain complexes of modules over a commutative ring R (one-sided statements also over any ring)
objects: families (C_i)_{i∈ℤ} with d_i:C_i→C_{i−1}, d_{i−1}d_i=0. No boundedness, freeness or finiteness. Cochain notation C^n=C_{−n}, d raising the upper index
morphisms: chain maps, f_i:C_i→D_i with df=fd
kind: chosen (grading and differential are data)
paired-with: none
equality: chain maps degreewise; homotopy, quasi-isomorphism and isomorphism are three further relations, none of them equality
forgets-to: 081.forget-differential 081.evaluation
parallel-routes: none

### 081.object
kind: constructor
statement: The data of the header. From finitely many matrices: missing degrees are 0. Also M[0] for a module M in degree 0. In any preadditive category (or left modules over any ring S) the same definition.
as-functor: Ch(R): additive functors from the category with objects ℤ, one generator i→i−1 and relation d²=0.
why: finitely many matrices is one input format; the definition has no finiteness
origin: native
compute: d²=0 checked per degree; an infinite complex needs d as a function of i
engines: Sage: ChainComplex, differential, free_module (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex.py) ; Macaulay2: complex (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2) ; QPA: FiniteComplex, ZeroComplex (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd)
formal: mathlib HomologicalComplex, ChainComplex, HomologicalComplex.single (M in one degree)
needs: 025.linear-map
test: ℤ→²ℤ in degrees 1,0 ; not: R→¹R→¹R is a complex
from: api:081-A01 leaf:081-r01 cat:chain_complexes:ChainComplexes op:chain_complexes:ChainComplexes.ParentMethods.differential cap:complexes.finite-free-construction cap:homology.chain-complexes; Mathlib/Algebra/Homology/HomologicalComplex.lean

### 081.hom
kind: map
statement: Chain maps, an R-module under degreewise operations. Ch(R) is abelian with degreewise kernels, cokernels, images, limits, colimits, and filtered colimits are exact.
as-functor: Hom_{Ch}:Ch^op×Ch→Mod_R.
why: none
origin: native
compute: linear system df=fd; for a map given by matrices, check each square
engines: Sage: ChainComplexMorphism (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex_morphism.py) ; Macaulay2: isCommutative, randomComplexMap, inducedMap (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplexMap.m2)
formal: mathlib HomologicalComplex.Hom
needs: 081.object 025.kernel 025.cokernel 025.limit
test: multiplication by r is a chain map ; not: any family f_i is a chain map
from: api:081-A01 cap:complexes.chain-maps

### 081.evaluation
kind: functor
statement: ev_i:C↦C_i, exact, with left adjoint M↦(M→¹M) in degrees i,i−1 and right adjoint M↦(M→¹M) in degrees i+1,i.
as-functor: Ch(R)→Mod_R; jointly conservative over i∈ℤ.
why: none
origin: native
compute: projection
engines: none
formal: mathlib HomologicalComplex.eval, HomologicalComplex.exact_iff_degreewise_exact ; new for the two adjoints
needs: 081.object
test: ev_0(M[0])=M ; not: the left adjoint of ev_i is M concentrated in degree i
from: api:081-A01 leaf:081-r01

### 081.forget-differential
kind: functor
statement: C↦(C_i)_i in GrMod_R^ℤ (078); left adjoint M↦⊕_i(M_i→¹M_i in degrees i,i−1), right adjoint M↦⊕_i(M_i→¹M_i in degrees i+1,i).
as-functor: Ch(R)→GrMod_R; Ch(R)=modules over R[d]/(d²), |d|=−1, in GrMod with the super sign.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib HomologicalComplex.forget ; new for the two adjoints and for R[d]/(d²)-modules
needs: 081.object 078.object
test: ℤ→²ℤ and ℤ→³ℤ have the same graded module ; not: this functor is full
from: api:081-A01

### 081.single-complex
kind: functor
statement: M↦M[0], fully faithful Mod_R→Ch(R), left adjoint C↦C_0/B_0 and right adjoint C↦Z_0 (degree n: C_n/B_n, Z_n). On complexes with C_i=0 for i<0 the left adjoint is H_0.
as-functor: exact; H_n(M in degree n)=M naturally.
why: none
origin: native
compute: trivial
engines: none
formal: mathlib HomologicalComplex.single
needs: 081.object
test: Hom_{Ch}(C,M[0]) for C_{−1}=0 is Hom(H_0C,M) ; not: Hom_{Ch}(C,M[0])=Hom(H_0C,M) for all C (R→¹R in degrees 0,−1)
from: survey; Mathlib/Algebra/Homology/Single.lean

### 081.cycles-boundaries
kind: functor
statement: Z_i=ker d_i, B_i=im d_{i+1}, B_i⊆Z_i⊆C_i. Z_i preserves limits, C_i/B_i preserves colimits; 0→Z_i→C_i→B_{i−1}→0 is exact.
as-functor: Z_i,B_i,C_i/B_i:Ch(R)→Mod_R.
why: none
origin: native
compute: kernel and image of a matrix over an effective ring
engines: Macaulay2: cycles (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/DGAlgebras.m2) ; Macaulay2: boundaries (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/SpectralSequences.m2) ; Sage: cocycles, coboundaries (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/commutative_dga.py) ; QPA: CyclesOfComplex, BoundariesOfComplex (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd)
formal: mathlib HomologicalComplex.cycles, HomologicalComplex.opcycles (C_i/B_i), HomologicalComplex.cyclesFunctor, HomologicalComplex.opcyclesFunctor ; new for B_i as a functor and the exact sequence 0→Z_i→C_i→B_{i−1}→0
needs: 081.object 025.kernel 025.image 025.quotient
test: ℤ→²ℤ: Z_0=ℤ, B_0=2ℤ ; not: Z_i preserves epimorphisms
from: api:081-A02 leaf:081-r02

### 081.homology
kind: functor
statement: H_i(C)=Z_i/B_i, equivalently ker(C_i/B_i→C_{i−1}). H_i(f)[z]=[fz]. H_i commutes with direct sums, products and filtered colimits. C is acyclic (exact) if all H_i=0. Degreewise 025.homology.
as-functor: H_i:Ch(R)→Mod_R, additive, neither left nor right exact; H_*:Ch(R)→GrMod_R.
why: none
origin: native
compute: Smith form over a principal ideal domain; Gröbner syzygies over polynomial rings; ranks over fields; per degree, each needs only d_i, d_{i+1}
engines: Sage: homology, betti, torsion_list (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex.py) ; Oscar: homology (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Macaulay2: HH (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Macaulay2Doc/functions/HH-doc.m2) ; QPA: HomologyOfComplex (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd)
formal: mathlib HomologicalComplex.homologyFunctor, HomologicalComplex.homologyMap ; new for commutation with products, direct sums and filtered colimits of modules
needs: 081.cycles-boundaries 025.homology
test: H_0(ℤ→²ℤ)=ℤ/2, H_1=0 ; not: H_i(C⊗M)=H_i(C)⊗M (M=ℤ/2 gives H_1≠0)
from: api:081-A02 leaf:081-r02 cat:chain_complexes:HomologyFunctor op:chain_complexes:ChainComplexes.ParentMethods.homology cap:homology.chain-complexes

### 081.homology-representatives
kind: method
statement: The quotient q:Z_i→H_i; reduce: z↦[z]; lift: a map of sets s:H_i→Z_i with qs=id. s can be chosen linear iff q splits, e.g. H_i projective. s is not natural in C.
as-functor: q is a natural transformation Z_i⇒H_i; s is chosen data on one complex.
why: H_i projective for a linear section: H_0(ℤ→²ℤ)=ℤ/2→ℤ has none
origin: native
compute: transformation matrices of the Smith form give representatives
engines: Sage: lift_from_homology, reduce_to_homology (https://github.com/sagemath/sage/blob/develop/src/sage/categories/chain_complexes.py) ; Sage: homology (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex.py)
formal: mathlib HomologicalComplex.homologyπ (reduce) ; new for the section s
needs: 081.homology matrices-r.smith-form
test: [2n+1] reduces to 1∈ℤ/2 ; not: lift is additive for every complex
from: op:chain_complexes:ChainComplexes.ParentMethods.lift_from_homology op:chain_complexes:ChainComplexes.ParentMethods.reduce_to_homology cap:complexes.homology-with-representatives

### 081.shift
kind: functor
statement: C[n]_i=C_{i−n}, d_{C[n]}=(−1)^nd_C; upper index: C[n]^i=C^{i+n}. H_i(C[n])=H_{i−n}(C). C[n][m]=C[n+m]. C[n]≅R[n]⊗C with the signs of 081.tensor-complex; C⊗R[n] is isomorphic by (−1)^{n|x|}.
as-functor: action of ℤ by automorphisms of Ch(R).
why: none
origin: native
compute: reindex and sign
engines: Sage: shift (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex.py) ; QPA: Shift (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd) ; Oscar: shift (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/DoubleAndHyperComplexes/src/Morphisms/shifted_complexes.jl)
formal: mathlib CochainComplex.shiftFunctor (upper index, d with the sign (−1)^n), CochainComplex.shiftEval, CochainComplex.shiftFunctorAdd', CategoryTheory.HasShift ; new for C[n]≅R[n]⊗C
needs: 081.object 078.shift
test: ℤ[1] is ℤ in chain degree 1 ; not: C[1] has differential d without the sign in this convention
from: api:081-A03 cap:complexes.shift

### 081.direct-sums
kind: universal
statement: Products and direct sums of any families degreewise: (⊕C^s)_i=⊕C^s_i with d=⊕d^s; H_i commutes with both.
as-functor: limits and colimits in Ch(R).
why: none
origin: derived 081.hom 025.direct-sum
compute: block diagonal
engines: Sage: cartesian_product (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex.py) ; Macaulay2: directSum (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Macaulay2Doc/functions/directSum-doc.m2)
formal: mathlib HomologicalComplex.preservesLimitsOfShape_of_eval, HomologicalComplex.preservesColimitsOfShape_of_eval, HomologicalComplex.isLimitOfEval, HomologicalComplex.isColimitOfEval ; new for commutation with H_i
needs: 081.hom 025.direct-sum 025.product
test: H_1 of ⊕_{n∈ℕ}(circle complexes) is ℤ^{(ℕ)} ; not: the sum must be finite
from: cap:complexes.finite-direct-sum

### 081.homotopy
kind: cell
statement: h:f≃g is a family h_i:C_i→D_{i+1} with f−g=dh+hd. Reflexive, symmetric, transitive by 0, −h, h+h'; compatible with composition on both sides. It is data. Equal effect: f≃g implies H_*(f)=H_*(g).
as-functor: Ch(R) is enriched in complexes (081.hom-complex), a homotopy is an element of Hom(C,D)_1 with boundary f−g; Ch(R) is a 2-category with 2-cells homotopies modulo boundaries of degree 2 elements.
why: 2-cells modulo boundaries: interchange holds only up to d of h∘h'
origin: native
compute: linear system for h; h stored and checked
engines: Sage: ChainHomotopy, is_algebraic_gradient_vector_field (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_homotopy.py) ; Macaulay2: isNullHomotopic, nullHomotopy (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplexMap.m2)
formal: mathlib Homotopy, Homotopy.trans, Homotopy.homologyMap_eq, CochainComplex.HomComplex.Cochain.equivHomotopy (elements of Hom(C,D) of degree −1 with boundary f−g) ; new for the 2-category
needs: 081.hom 081.homology
test: on R→¹R, id≃0 with h=1 ; not: H_*(f)=H_*(g) implies f≃g (ℤ→²ℤ mapping to ℤ[1] by 1 is 0 on H and not null)
from: cap:complexes.chain-homotopy; Mathlib/Algebra/Homology/Homotopy.lean

### 081.homotopy-category
kind: functor
statement: K(R): objects of Ch(R), morphisms chain maps modulo homotopy. H_i factors uniquely through Ch(R)→K(R). Homotopy equivalence: isomorphism in K(R).
as-functor: universal functor identifying homotopic maps; K(R) is triangulated with shift [1] and cones.
why: none
origin: native
compute: H_0 of the Hom complex
engines: none
formal: mathlib HomotopyCategory, HomotopyCategory.quotient, HomotopyCategory.homologyFunctor, HomotopyEquiv, CategoryTheory.Quotient.lift (the universal property)
needs: 081.homotopy
test: R→¹R is 0 in K(R) ; not: K(R) is abelian (R=ℤ)
from: survey; Mathlib/Algebra/Homology/HomotopyCategory.lean

### 081.contraction
kind: constructor
statement: A strong deformation retract: i:D→C, p:C→D, h with pi=1, 1−ip=dh+hd, and side conditions ph=0, hi=0, h²=0, which can always be arranged from pi=1 and the homotopy. Contractible: D=0.
as-functor: data on one pair; composes; tensor product of contractions is a contraction.
why: none
origin: native
compute: over a field, a contraction onto H_*(C) with d=0 exists and is computed from echelon forms
engines: Sage: ChainContraction, algebraic_topological_model (https://github.com/sagemath/sage/blob/develop/src/sage/homology/algebraic_topological_model.py) ; Sage: dual (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_homotopy.py)
formal: mathlib HomotopyEquiv (without pi=1 and the side conditions) ; new for strong deformation retracts, composition and tensor products
needs: 081.homotopy
test: over ℚ, ℚ→²ℚ contracts to 0 with h=1/2 ; not: every complex over ℤ contracts to its homology (ℤ→²ℤ)
from: cap:complexes.chain-contraction

### 081.perturbation-lemma
kind: theorem
statement: Given a contraction (i,p,h) of (C,d) onto D and δ with (d+δ)²=0 and Σ(δh)^n locally finite, (C,d+δ) contracts onto (D,d_D+pΣ_{n≥0}(−1)^n(δh)^nδi) for h with 1−ip=dh+hd.
as-functor: transfer of contractions along perturbations.
why: local finiteness (e.g. δh nilpotent on each element): the series is otherwise undefined
origin: native
compute: finite sums per element
engines: none
formal: new from 081.contraction and nilpotent sums
needs: 081.contraction
test: total complex of a double complex contracted columnwise ; not: the formula holds for δ=−d (δh is not locally nilpotent)
from: cap:complexes.chain-contraction; Brown, Gugenheim

### 081.quasi-isomorphism
kind: decision
statement: f is a quasi-isomorphism if every H_i(f) is an isomorphism; equivalently cone(f) is acyclic. Closed under composition, two-out-of-three, contains homotopy equivalences.
as-functor: a wide subcategory W⊆Ch(R).
why: none
origin: native
compute: test homology of the cone
engines: Macaulay2: isQuasiIsomorphism (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplexMap.m2)
formal: mathlib QuasiIso, quasiIsoAt_iff_isIso_homologyMap, HomologicalComplex.quasiIso, homotopyEquivalences_le_quasiIso ; new for the criterion that cone(f) is acyclic
needs: 081.homology 081.cone
test: (ℤ→²ℤ)→ℤ/2 ; not: quasi-isomorphisms have homotopy inverses (this one has none)
from: api:081-A02 leaf:081-r02

### 081.cone
kind: universal
statement: cone(f)_i=D_i⊕C_{i−1}, d(y,x)=(dy+fx,−dx). A map cone(f)→E is a map u:D→E with a null homotopy of uf. Natural in commuting squares; for squares commuting up to homotopy it needs the homotopy as data.
as-functor: cone:Arr(Ch(R))→Ch(R), exact; D→cone(f)→C[1].
why: none
origin: native
compute: block matrices
engines: QPA: MappingCone (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd) ; Macaulay2: cone (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2)
formal: mathlib CochainComplex.mappingCone (upper index), HomologicalComplex.homotopyCofiber (any shape), CochainComplex.mappingCone.desc, CochainComplex.mappingCone.map, CochainComplex.mappingCone.triangle
needs: 081.shift 081.homotopy
test: cone(id) is contractible ; not: cone is a functor on Arr(K(R)) (it is only unique up to non-unique isomorphism)
from: api:081-A03 leaf:081-r03; Mathlib/Algebra/Homology/HomotopyCategory/MappingCone.lean

### 081.cylinder-and-cocone
kind: functor
statement: cyl(f)_i=C_i⊕C_{i−1}⊕D_i, d(x,x',y)=(dx−x',−dx',dy+fx'); C→cyl(f)→D with the second a homotopy equivalence and the first degreewise split. Maps E→cocone(f)=cone(f)[−1] are maps u:E→C with a null homotopy of fu.
as-functor: factorization functor Arr→Ch.
why: none
origin: native
compute: block matrices
engines: Macaulay2: cylinder (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplexMap.m2)
formal: mathlib HomologicalComplex.cylinder (f an identity), HomologicalComplex.cylinder.homotopyEquiv, CochainComplex.mappingCocone, CochainComplex.mappingCocone.lift ; new for cyl(f) of a map and the factorization
needs: 081.cone
test: cyl(id_C) classifies homotopies: maps from it are triples (f,g,h) with h a homotopy between f and g ; not: C→cyl(f) is surjective
from: survey; Mathlib/Algebra/Homology/HomotopyCofiber.lean

### 081.long-exact-sequence
kind: theorem
statement: For 0→A→B→C→0 exact in Ch(R): …→H_i(A)→H_i(B)→H_i(C)→^∂H_{i−1}(A)→…, ∂[c]=[a] where b↦c and a↦db. ∂ is natural in the sequence. For a map f the sequence of D→cone(f)→C[1] has ∂=H(f).
as-functor: exact sequences in Ch(R)→long exact sequences; ∂:H_i(C)⇒H_{i−1}(A).
why: none
origin: native
compute: two lifts and one application of d
engines: Macaulay2: connectingMap, longExactSequence (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplexMap.m2)
formal: mathlib CategoryTheory.ShortComplex.ShortExact.δ, CategoryTheory.ShortComplex.ShortExact.homology_exact₁, CategoryTheory.ShortComplex.ShortExact.homology_exact₂, CategoryTheory.ShortComplex.ShortExact.homology_exact₃, HomologicalComplex.HomologySequence.δ_naturality
needs: 081.homology 025.snake-lemma 025.long-exact-homology
test: 0→ℤ→²ℤ→ℤ/2→0 tensored with a degreewise free C gives the Bockstein H_i(C⊗ℤ/2)→H_{i−1}(C) ; not: ∂=0 implies that the sequence splits
from: api:081-A02 leaf:081-r02

### 081.truncation
kind: functor
statement: Canonical τ_{≥n}C: C_i for i>n, Z_n in degree n, 0 below (chain index), subcomplex with the same H_i for i≥n; τ_{≤n}C: C_i for i<n, C_n/B_n in degree n. Naive σ_{≤n}: C_i for i≤n, 0 above, a subcomplex.
as-functor: τ_{≥n},τ_{≤n},σ_{≤n}:Ch(R)→Ch(R); τ preserves quasi-isomorphisms, σ does not.
why: none
origin: native
compute: kernel or cokernel in one degree
engines: Macaulay2: canonicalTruncation, naiveTruncation (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2) ; QPA: GoodTruncation, BrutalTruncation (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd)
formal: mathlib HomologicalComplex.truncGE (for cochain complexes a quotient of C), HomologicalComplex.truncLE (a subcomplex), HomologicalComplex.stupidTrunc, HomologicalComplex.quasiIsoAt_ιTruncLE, HomologicalComplex.quasiIsoAt_πTruncGE (all for an embedding of complex shapes)
needs: 081.cycles-boundaries
test: H_0(τ_{≤0}C)=H_0(C) ; not: H_n(σ_{≤n}C)=H_n(C)
from: survey; Mathlib/Algebra/Homology/Embedding

### 081.tensor-complex
kind: functor
statement: (C⊗D)_n=⊕_{i+j=n}C_i⊗D_j (infinite direct sum allowed), d(x⊗y)=dx⊗y+(−1)^{|x|}x⊗dy, unit R[0]. No boundedness or freeness is needed for the definition.
as-functor: Ch(R)×Ch(R)→Ch(R), right exact and colimit preserving in each variable; f≃f' implies f⊗g≃f'⊗g.
why: none
origin: native
compute: block matrices, finite in each degree for bounded below complexes of finite rank
engines: Sage: tensor (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex.py) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/DoubleAndHyperComplexes/src/Morphisms/tensor_product.jl) ; Macaulay2: tensor (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2)
formal: mathlib HomologicalComplex.tensorObj
needs: 081.object 081.shift 078.tensor
test: (ℤ→²ℤ)⊗(ℤ→²ℤ) has H_1=ℤ/2 ; not: ⊗ preserves quasi-isomorphisms for all D (ℤ/2[0])
from: api:081-A03 leaf:081-r03 cap:complexes.tensor-product; Mathlib/Algebra/Homology/Monoidal.lean

### 081.tensor-coherence
kind: cell
statement: Associator without sign, unitors, symmetry x⊗y↦(−1)^{|x||y|}y⊗x; chain maps because of the sign in d. The plain swap is not a chain map.
as-functor: (Ch(R),⊗,R[0]) symmetric monoidal; 081.forget-differential is symmetric monoidal to 078 with the Koszul symmetry.
why: none
origin: native
compute: signs
engines: none
formal: mathlib HomologicalComplex.associator, HomologicalComplex.monoidalCategory ; new for the signed symmetry
needs: 081.tensor-complex 078.koszul-symmetry
test: hexagon on x⊗y⊗z of odd degrees ; not: d(y⊗x)=swap(d(x⊗y)) without sign for |x| odd
from: api:081-A03

### 081.hom-complex
kind: functor
statement: Hom(C,D)_n=Π_iHom_R(C_i,D_{i+n}), δ(f)=df−(−1)^nfd. Z_0=chain maps, H_0=homotopy classes, H_n=Hom_{K(R)}(C[n],D). Hom(C⊗D,E)≅Hom(C,Hom(D,E)).
as-functor: Ch(R)^op×Ch(R)→Ch(R); closed symmetric monoidal structure; Ch(R) as dg category.
why: none
origin: native
compute: product over i: finite if C bounded
engines: Macaulay2: Hom (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/DoubleAndHyperComplexes/src/Morphisms/induced_homs.jl)
formal: mathlib CochainComplex.HomComplex, CochainComplex.HomComplex.Cocycle
needs: 081.tensor-coherence 081.homotopy 078.internal-hom
test: Hom(R[0],C)=C ; not: Hom(C,D)_0 consists of chain maps
from: api:081-A03 leaf:081-r03

### 081.dual-complex
kind: functor
statement: C^∨=Hom(C,R[0]): (C^∨)_n=Hom(C_{−n},R), δφ=−(−1)^nφd. C→C^∨∨ is an isomorphism if every C_i is finitely generated projective; C^∨⊗D→Hom(C,D) is an isomorphism if moreover C is bounded.
as-functor: Ch(R)^op→Ch(R).
why: finitely generated projective for reflexivity: ℤ^{(ℕ)}; bounded for the tensor formula: ⊕ versus Π over i
origin: derived 081.hom-complex 025.dual
compute: transposes with sign
engines: Sage: dual (https://github.com/sagemath/sage/blob/develop/src/sage/homology/chain_complex.py) ; Macaulay2: dual (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2)
formal: mathlib CochainComplex.linearHomComplex (Hom(C,D) in R-modules), CochainComplex.HomComplex (in abelian groups) ; new for C^∨, biduality and C^∨⊗D→Hom(C,D)
needs: 081.hom-complex 025.dual
test: (ℤ→²ℤ)^∨=(ℤ→^{±2}ℤ) in degrees 0,−1 ; not: H_n(C^∨)=H_{−n}(C)^∨ (ℤ→²ℤ over ℤ)
from: cap:complexes.finite-free-dual

### 081.perfect-complex
kind: decision
statement: C is perfect if it is quasi-isomorphic to a bounded complex of finitely generated projective modules. Equivalently C is dualizable in (D(R),⊗^L), with dual RHom(C,R); equivalently C is a compact object: Hom_{D(R)}(C,−) commutes with direct sums. Perfect objects are closed under shifts, cones and direct summands.
as-functor: thick subcategory Perf(R)⊆D(R), generated by R[0]; C↦RHom(C,R) is an anti-equivalence of it; extension of scalars preserves it.
why: finitely generated projective: Hom(R^{(ℕ)},−) does not commute with direct sums; bounded: over k[x]/(x²) the module k has an infinite minimal resolution and is not perfect (truth)
origin: native
compute: over k[x₁..x_n], PIDs and other computable Noetherian rings of finite global dimension every bounded complex with finitely generated homology is perfect; over a local ring by finiteness of the minimal resolution
engines: none
formal: new from DerivedCategory and bounded complexes of finite projective modules
needs: 081.k-projective-and-derived 081.dual-complex 081.cone 081.tensor-complex
test: ℤ/2[0] is perfect over ℤ with RHom(ℤ/2,ℤ)≅ℤ/2[−1]. not: every finitely generated module over a Noetherian ring is a perfect complex (k over k[x]/(x²)).
from: ; Stacks project, More on Algebra, section Perfect complexes

### 081.universal-coefficients-kunneth
kind: theorem
statement: R a principal ideal domain (or hereditary), C degreewise free (projective): 0→⊕_{i+j=n}H_i(C)⊗H_j(D)→H_n(C⊗D)→⊕_{i+j=n−1}Tor_1(H_i(C),H_j(D))→0, natural, split if D is also free, the splitting not natural; 0→Ext^1(H_{n−1}(C),M)→H^n(Hom(C,M))→Hom(H_n(C),M)→0. If R is a field H_*(C⊗D)=H_*(C)⊗H_*(D).
as-functor: natural exact sequences of functors of C and D.
why: hereditary: over ℤ/4 with C=(…→²ℤ/4→²ℤ/4) the sequence fails; C projective: for C=D=ℤ/2[0] over ℤ, H_1(C⊗D)=0 and Tor_1(ℤ/2,ℤ/2)≠0
origin: native
compute: from Smith forms
engines: none
formal: new from 081.tensor-complex and 081.ext-tor
needs: 081.tensor-complex 081.hom-complex 081.ext-tor
test: H_1((ℤ→²ℤ)^{⊗2})=Tor(ℤ/2,ℤ/2)=ℤ/2 ; not: the splitting is natural
from: survey; Cartan–Eilenberg

### 081.free-resolution
kind: constructor
statement: A projective resolution of M: P_•→M[0] quasi-isomorphism, P_i projective, P_i=0 for i<0. The functorial bar (free) resolution P_0=R^{(M)},… exists for every M; lifting f:M→N gives P→Q unique up to homotopy. Injective resolutions dually. No finiteness is needed for existence.
as-functor: resolution:Mod_R→K(R), fully faithful; the functorial one lands in Ch(R).
why: projective P: the comparison lift P_0→N along Q_0→N
origin: native
compute: finitely presented M over a coherent effective ring: iterated syzygies; minimal ones over local or graded rings
engines: Oscar: free_resolution (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/FreeResolutions.jl) ; Sage: FreeResolution (https://github.com/sagemath/sage/blob/develop/src/sage/homology/free_resolution.py) ; Macaulay2: freeResolution, resolutionMap (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2) ; QPA: ProjectiveResolution (https://github.com/gap-packages/qpa/blob/master/lib/complex.gd) ; Singular: mres, sres (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib) ; Singular: res (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/central.lib)
formal: mathlib CategoryTheory.ProjectiveResolution, CategoryTheory.projectiveResolutions (the functor Mod_R→K(R)), CategoryTheory.ProjectiveResolution.lift, CategoryTheory.ProjectiveResolution.homotopyEquiv, CategoryTheory.InjectiveResolution ; new for the bar resolution of a module
needs: 081.quasi-isomorphism 025.free 052.free-cover 025.free-resolution
test: ℤ/2: ℤ→²ℤ ; not: resolutions of a finitely generated module are finite (k over k[x]/(x²))
from: api:081-A02 cap:resolutions.free-and-graded

### 081.horseshoe
kind: constructor
statement: For 0→M'→M→M''→0 and projective resolutions P',P'': a resolution P_i=P'_i⊕P''_i of M with a degreewise split exact sequence of complexes. The differential on P depends on choices of lifts.
as-functor: existence, unique up to homotopy compatible with the ends.
why: P'' projective: lifts P''_0→M are needed
origin: native
compute: one lift per degree
engines: Macaulay2: horseshoeResolution (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplexMap.m2)
formal: new from CategoryTheory.Projective.factorThru
needs: 081.free-resolution 081.long-exact-sequence
test: for M=M'⊕M'' the direct sum ; not: P=P'⊕P'' as complexes in general
from: survey

### 081.ext-tor
kind: functor
statement: Tor_i^R(M,N)=H_i(P⊗N), Ext^i_R(M,N)=H_{−i}Hom(P,N), P→M a projective resolution (equivalently Q→N or an injective resolution of N): independent of choices by canonical isomorphisms. Long exact sequences in each variable. Ext^1=extension classes; Yoneda product Ext^i(N,L)×Ext^j(M,N)→Ext^{i+j}(M,L). For Ext over noncommutative rings, left modules. These are 025.ext and 025.tor, with the cochain-level model Hom(P,N), P⊗N in Ch(R) as additional structure.
as-functor: derived functors of ⊗ and Hom; Tor_i:Mod×Mod→Mod, Ext^i:Mod^op×Mod→Mod.
why: none
origin: native
compute: resolution then homology of finite matrices
engines: Oscar: ext, tor (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/HomologicalAlgebra.jl) ; Macaulay2: Ext, Tor, yonedaProduct, yonedaExtension (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes.m2) ; QPA: ExtOverAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gd) ; Singular: Ext_R, Tor (https://github.com/Singular/Singular/blob/spielwiese/Singular/LIB/homolog.lib)
formal: mathlib CategoryTheory.Abelian.Ext, CategoryTheory.Abelian.Ext.comp (Yoneda product), CategoryTheory.ShortComplex.ShortExact.extClass, CategoryTheory.Abelian.Ext.covariant_sequence_exact₂, CategoryTheory.Tor (derived in the second variable), CategoryTheory.Tor' (in the first) ; new for the balance of Tor and its long exact sequences
needs: 081.free-resolution 081.tensor-complex 081.hom-complex 025.ext 025.tor
test: Tor_1(ℤ/m,ℤ/n)=ℤ/gcd ; not: Ext^i(M,N)=0 for i>0 whenever N is projective
from: api:081-A02; Mathlib/CategoryTheory/Abelian/Ext.lean

### 081.homological-dimension
kind: method
statement: pd M=inf length of projective resolutions=sup{i:Ext^i(M,−)≠0}, id, fd similarly, gl.dim R=sup pd. depth via Ext or Koszul. Hilbert: gl.dim k[x₁..x_n]=n.
as-functor: invariant, monotone on exact sequences.
why: Noetherian for l.gl.dim=r.gl.dim
origin: native
compute: minimal resolution over graded or local rings; over a finite dimensional algebra pd of simples
engines: QPA: GlobalDimension, ProjDimension (https://github.com/gap-packages/qpa/blob/master/lib/modulehomalg.gi) ; Oscar: depth (https://github.com/oscar-system/Oscar.jl/blob/master/src/Groups/pcgroup.jl)
formal: mathlib CategoryTheory.projectiveDimension, CategoryTheory.injectiveDimension ; lean-categories LeanCategories.Homological.globalDimension ; new for Hilbert's theorem and flat dimension over a commutative ring
needs: 081.ext-tor
test: gl.dim ℤ=1 ; not: gl.dim k[x]/(x²) is finite
from: survey

### 081.k-projective-and-derived
kind: functor
statement: D(R)=Ch(R)[W^{-1}], W=quasi-isomorphisms. P is K-projective if Hom(P,−) preserves acyclics; bounded below (chain) complexes of projectives are; every C has a K-projective replacement; D(R)≃K(K-projectives). Derived ⊗^L, RHom for unbounded complexes.
as-functor: localization Q:Ch(R)→D(R), triangulated; H_i factors through it.
why: bounded below for complexes of projectives: over ℤ/4 the unbounded …→²ℤ/4→²ℤ/4→… is acyclic and not contractible
origin: native
compute: Hom_{D}(M,N[i])=Ext^i by resolutions
engines: QPA: ProjectiveResolutionOfComplex (https://github.com/gap-packages/qpa/blob/master/lib/derivedcat.gd)
formal: mathlib DerivedCategory, DerivedCategory.Q, CochainComplex.IsKProjective, CochainComplex.isKProjective_of_projective, CochainComplex.IsKInjective ; new for K-projective replacements, D(R)≃K(K-projectives) and ⊗^L ; lean-categories LeanCategories/Homological/DerivedTensorProduct.lean and LeanCategories/Homological/DerivedHom.lean (bounded cases)
needs: 081.quasi-isomorphism 081.free-resolution 081.homotopy-category
test: Hom_{D(ℤ)}(ℤ/2,ℤ[1])=ℤ/2 ; not: Hom_{D}(C,D)=homotopy classes for all C
from: survey; Spaltenstein

### 081.double-complex
kind: functor
statement: C_{p,q} with commuting or anticommuting differentials; Tot^⊕_n=⊕_{p+q=n}C_{pq}, d=d'+(−1)^pd'' (commuting case); Tot^Π with products. They agree when finitely many C_{pq} per n. Row/column exactness plus boundedness gives exactness of Tot.
as-functor: Ch(Ch(R))→Ch(R).
why: boundedness: for (C_{pq}) with C_{p,−p}=C_{p+1,−p}=R (p∈ℤ), all nonzero d′,d″=1, rows and columns are exact, but H_0(Tot^⊕)=R (alternating sum of coordinates) and H_1(Tot^Π)=R
origin: native
compute: finite sums per degree
engines: Oscar: total_complex (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/DoubleAndHyperComplexes/src/Morphisms/total_complexes.jl)
formal: mathlib HomologicalComplex₂, HomologicalComplex₂.total
needs: 081.object 081.tensor-complex
test: C⊗D is Tot^⊕ of C_p⊗D_q ; not: Tot^⊕=Tot^Π always
from: survey; Mathlib/Algebra/Homology/TotalComplex.lean

### 081.filtered-complex
kind: constructor
statement: A complex with subcomplexes F_pC, F_p⊆F_{p+1}; gr_pC=F_p/F_{p−1} a complex. Filtration on homology F_pH_n=im(H_n(F_pC)→H_n(C)). Complexes in FilMod_R (079).
as-functor: Ch(FilMod_R^ℤ); gr to Ch^ℤ.
why: none
origin: native
compute: generators with filtration degree, d not raising it
engines: Macaulay2: filteredComplex (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/SpectralSequences.m2)
formal: lean-categories LeanCategories/Homological/FilteredComplexExplicitPage.lean (increasing filtrations of a chain complex and gr) ; new for the category Ch(FilMod_R) and the filtration on homology
needs: 081.object 079.object 079.associated-graded
test: column filtration of a double complex ; not: gr H(C)=H(gr C)
from: api:081-A03 leaf:081-r04

### 081.spectral-sequence
kind: functor
statement: E^r_{p,q}=Z^r_p/(Z^{r−1}_{p−1}+dZ^{r−1}_{p+r−1}), Z^r_p=F_pC∩d^{-1}F_{p−r}C, in total degree p+q; d^r:E^r_{p,q}→E^r_{p−r,q+r−1}; E^{r+1}=H(E^r,d^r). E^0=gr C, E^1_{p,q}=H_{p+q}(gr_pC).
as-functor: filtered complexes→spectral sequences, functorial from r=0.
why: none
origin: native
compute: finitely many matrices for each page when C is finite rank per degree with finite filtration
engines: Macaulay2: spectralSequence, spectralSequencePage, page (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/SpectralSequences.m2) ; Oscar: spectral_sequence (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/DoubleAndHyperComplexes/src/SpectralSequences.jl)
formal: lean-categories LeanCategories/Homological/FilteredComplexExplicitPage.lean (Z^r_p, B^r_p and the page E^r_{p,q} of a filtered complex) ; mathlib CategoryTheory.SpectralSequence (the structure), CategoryTheory.Abelian.SpectralObject.spectralSequence (from a spectral object) ; new for the functor from filtered complexes
needs: 081.filtered-complex 081.homology
test: two step filtration gives the long exact sequence with d^1=∂ ; not: E^2 determines H(C)
from: api:081-A03 leaf:081-r04; Mathlib/Algebra/Homology/SpectralSequence/Basic.lean

### 081.spectral-convergence
kind: theorem
statement: If the filtration is exhaustive and bounded below in each degree (for each n some s with F_sC_n=0), then E^∞_{p,q}≅gr_pH_{p+q}(C) and F is exhaustive and bounded below on H. A filtered map inducing an isomorphism on some E^r, r≥1, is then a quasi-isomorphism. For complete exhaustive filtrations convergence is conditional and needs lim^1 vanishing.
as-functor: comparison E^∞≅gr H, natural.
why: exhaustive: F_p=0 for all p has E=0; bounded below: F_p=C for all p has E=0, H(C) arbitrary
origin: native
compute: stops at r larger than filtration length in degree n±1
engines: none
formal: mathlib CategoryTheory.Abelian.SpectralObject.spectralSequence (the spectral sequence) ; new for convergence
needs: 081.spectral-sequence 079.exhaustive-separated-complete
test: first quadrant double complexes converge ; not: E^∞ determines H_n up to isomorphism (extension problem: ℤ/4 and ℤ/2⊕ℤ/2)
from: api:081-A03 leaf:081-r04; Boardman

### 081.standard-spectral-sequences
kind: constructor
statement: Double complex (two), hyperhomology H_p(M;H_q(C)) for P⊗C, Grothendieck: E²_{p,q}=L_pG(L_qF(M))⇒L_{p+q}(GF)(M) when F sends projectives to G-acyclics; change of rings, Künneth spectral sequence Tor_p(H_i C,H_j D)⇒H(C⊗D) for C, D bounded below, C flat.
as-functor: each natural in its inputs.
why: F(projective) G-acyclic: otherwise L(GF)≠LG∘LF
origin: native
compute: as in 081.spectral-sequence
engines: none
formal: new for each of the named spectral sequences ; mathlib CategoryTheory.Abelian.SpectralObject.E₂SpectralSequence (the general construction), HomologicalComplex₂.total (the total complex) ; lean-categories LeanCategories/Homological/DoubleComplexFiltrations.lean (the two filtrations of a double complex)
needs: 081.spectral-convergence 081.double-complex 081.ext-tor
test: base change Tor for R→R/x ; not: composition formula for arbitrary F,G
from: survey

### 081.euler-characteristic
kind: method
statement: If all C_i have finite length (finite rank) and C is bounded, χ(C)=Σ(−1)^iℓ(C_i)=Σ(−1)^iℓ(H_i). Additive in exact sequences, χ(C[1])=−χ(C); over a field χ(C⊗D)=χ(C)χ(D). It suffices that H_* is finite and bounded for the second form.
as-functor: K_0 of bounded finite complexes→ℤ; Lefschetz number of an endomorphism over a field Σ(−1)^itr(f_i).
why: bounded and finite length: the alternating sum must be finite; field for the product formula
origin: native
compute: ranks
engines: Macaulay2: euler (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Macaulay2Doc/functions/euler-doc.m2)
formal: mathlib HomologicalComplex.eulerChar
needs: 081.homology
test: χ(K(f₁..f_n))=0 for n≥1 ; not: χ(C)=0 implies C acyclic
from: survey; Mathlib/Algebra/Homology/EulerCharacteristic.lean

### 081.koszul-complex
kind: functor
statement: For a linear form φ:E→R on a module E: K(φ)=(Λ^•E, ι_φ); for f₁..f_n∈R, K(f)=⊗(R→^{f_i}R), E=R^n. The ideal (f) annihilates H_*(K(f)). If f is a regular sequence, K(f)→R/(f) is a resolution; the converse holds for R Noetherian local, f_i in the maximal ideal.
as-functor: from modules with a form to graded-commutative dg algebras.
why: Noetherian local for the converse: f=(0,1) has K acyclic and 0 is not regular
origin: native
compute: exterior powers of matrices
engines: Sage: KoszulComplex (https://github.com/sagemath/sage/blob/develop/src/sage/homology/koszul_complex.py) ; Oscar: koszul_complex (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/homological-algebra.jl) ; Macaulay2: koszulComplex (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2)
formal: lean-categories koszulComplex, koszulComplex.ofList (the complex; the two statements about homology are new)
needs: 081.tensor-complex 075.exterior-algebra 075.interior-product
test: K(x,y) over k[x,y] resolves k ; not: H_1(K(f))=0 for every f (K(0) has H_1=R)
from: cap:resolutions.free-and-graded

### 081.change-of-rings
kind: functor
statement: R→S: S⊗_RC⊣restriction degreewise; symmetric monoidal. For S flat H_i(S⊗C)=S⊗H_i(C). Any additive functor F:Mod_R→Mod_S induces Ch(F), preserving homotopies; preserving quasi-isomorphisms iff F is exact.
as-functor: Ch:additive categories→additive categories, a 2-functor.
why: flat: ℤ→ℤ/2 and ℤ→²ℤ
origin: native
compute: degreewise
engines: none
formal: mathlib CategoryTheory.Functor.mapHomologicalComplex, CategoryTheory.Functor.mapHomotopy, ModuleCat.extendRestrictScalarsAdj (the adjunction in one degree) ; new for the adjunction on complexes and for S⊗H_i(C)≅H_i(S⊗C), S flat
needs: 081.object 081.homology 025.extension-of-scalars
test: ℚ⊗(ℤ→²ℤ) acyclic ; not: H(ℤ/2⊗C)=ℤ/2⊗H(C)
from: api:081-A03

### 081.dold-kan
kind: comparison
statement: Normalized chains N:sMod_R→Ch_{≥0}(R), N_n=∩_{i>0}ker d_i with differential d_0, is an equivalence, inverse K(C)_n=⊕_{[n]↠[k]}C_k; π_n(X)=H_n(NX). N is lax and oplax monoidal by shuffle and Alexander–Whitney maps, not strong.
as-functor: equivalence of categories; valid in idempotent complete additive categories.
why: none
origin: native
compute: faces and degeneracies of finite simplicial data
engines: none
formal: mathlib CategoryTheory.Abelian.DoldKan.equivalence (abelian categories), CategoryTheory.Idempotents.DoldKan.equivalence (idempotent complete) ; new for the shuffle and Alexander–Whitney maps ; lean-categories LeanCategories/Homological/AlexanderWhitney.lean (the components)
needs: 081.object 081.homology
test: N of the constant simplicial module M is M[0] ; not: N(X⊗Y)=NX⊗NY
from: survey; Mathlib/AlgebraicTopology/DoldKan

### 081.minimal-and-split-complexes
kind: method
statement: Over a field C≅H_*(C)⊕contractible. Over a principal ideal domain a bounded below complex of finite free modules is a direct sum of R[i] and (R→^{a}R)[i]. Over a local (graded) ring a bounded below finite free complex is minimal⊕contractible, minimal part unique up to isomorphism.
as-functor: decomposition not natural.
why: finite free over a PID: Smith form exists for finite matrices; local: over ℤ minimal numbers of generators do not detect cancellation ((2,3) generates ℤ minimally)
origin: native
compute: Smith form degree by degree, cancelling unit entries
engines: Macaulay2: minimize (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/ChainComplex.m2) ; Oscar: simplify (https://github.com/oscar-system/Oscar.jl/blob/master/experimental/DoubleAndHyperComplexes/src/DerivedPushforward.jl)
formal: lean-categories LeanCategories/Homological/VectorSpaceSplitting.lean (over a field: C is homotopy equivalent to its homology with zero differential) ; new for principal ideal domains, from matrices-r.smith-form, and for minimal complexes over local rings
needs: 081.contraction matrices-r.smith-form 081.homology
test: ℤ²→ℤ, (2,3) splits as (ℤ→¹ℤ)⊕ℤ[1] ; not: the splitting is compatible with chain maps
from: cap:complexes.homology-with-representatives
