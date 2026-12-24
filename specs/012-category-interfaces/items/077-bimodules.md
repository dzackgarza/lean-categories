# 077-bimodules: (R,S)-bimodules over rings R, S (not assumed commutative)
objects: an abelian group M with a left R-action and a right S-action, (rm)s=r(ms); equivalently a left module over R⊗_ℤS^op
morphisms: additive maps f with f(rms)=rf(m)s
kind: both-none
paired-with: none
equality: elements as in M; morphisms on bimodule generators; subbimodules by mutual membership; isomorphism separate
forgets-to: 077.forget-to-left-modules 077.forget-to-right-modules
parallel-routes: Bimod(R,S)→Mod_R→Ab and Bimod(R,S)→Mod_{S^op}→Ab: cell 077.abelian-group-cell (identities); for R=S commutative the two functors Bimod(R,R)→Mod_R by left and by right action: two functors 077.forget-to-left-modules 077.forget-to-right-modules

### 077.object
kind: constructor
statement: The data of the header. A right S-module structure is a left S^op-module structure: s^op·m=ms. Regular bimodule _RR_R; for ring maps α:R→T, β:S→T the bimodule _αT_β, r·t·s=α(r)tβ(s).
as-functor: Bimod(R,S)=Mod_{R⊗_ℤS^op}; two-sided ideals of R are the subobjects of _RR_R.
why: none
origin: native
compute: commutation of the actions is checked on ring generators and module generators
engines: GAP: BiAlgebraModule, BiAlgebraModuleByGenerators, LeftActingAlgebra, RightActingAlgebra (https://github.com/gap-system/gap/blob/master/lib/algrep.gd)
formal: mathlib Bimod, ModuleCat.monModuleEquivalenceAlgebra (bimodule objects over two monoid objects of a monoidal category; for C the ℤ-modules the monoids are the rings), Subbimodule.mk (the unbundled form: commuting actions of A and B on M) ; new for the regular bimodule and for _αT_β
needs: 025.from-action 020.opposite
test: ℤ^{m×n} is an (M_m(ℤ),M_n(ℤ))-bimodule ; not: a left R-module over noncommutative R becomes an (R,R)-bimodule by mr=rm
from: api:077-A01 leaf:077-r01 cat:bimodules:Bimodules op:bimodules:Bimodules.left_base_ring op:bimodules:Bimodules.right_base_ring; Mathlib/CategoryTheory/Monoidal/Bimod.lean

### 077.hom
kind: map
statement: Hom_{R,S}(M,N), an abelian group; for R-algebra structures over a central k a k-module. End_{R,R}(_RR_R)=Z(R), f↦f(1).
as-functor: Hom bifunctor to Ab (to Mod_k over a central base k).
why: none
origin: native
compute: linear system over a central base when M, N are finite there
engines: none
formal: mathlib Bimod.Hom (as 077.object) ; new for the module structure over k and for End_{R,R}(R)=Z(R)
needs: 077.object 025.hom-group
test: End of the regular (M₂(k),M₂(k))-bimodule is k ; not: every left R-linear map R→R is a bimodule map (right multiplications are left linear only)
from: api:077-A01

### 077.forget-to-left-modules
kind: functor
statement: L:Bimod(R,S)→Mod_R; it is restriction of scalars along R→R⊗S^op, hence exact with both adjoints; left adjoint N↦N⊗_ℤS.
as-functor: Bimod(R,S)→Mod_R.
why: none
origin: derived 077.enveloping-ring 025.restriction-of-scalars
compute: identity on data
engines: none
formal: mathlib Bimod.forget (to the underlying object of C), ModuleCat.restrictScalars, ModuleCat.restrictCoextendScalarsAdj (any rings: the right adjoint) ; new for the left adjoint N↦N⊗_ℤS, since ModuleCat.extendRestrictScalarsAdj is for commutative rings
needs: 077.object 025.from-action 077.enveloping-ring 025.restriction-of-scalars
test: L(_ℤℚ_ℚ)=ℚ as abelian group ; not: L is full
from: api:077-A01

### 077.forget-to-right-modules
kind: functor
statement: Rt:Bimod(R,S)→Mod_{S^op}, restriction along S^op→R⊗S^op; left adjoint N↦R⊗_ℤN.
as-functor: Bimod(R,S)→Mod_{S^op}.
why: none
origin: derived 077.enveloping-ring 025.restriction-of-scalars
compute: identity on data
engines: none
formal: mathlib ModuleCat.restrictScalars
needs: 077.object 025.from-action 077.enveloping-ring 025.restriction-of-scalars
test: for the twisted bimodule _1ℂ_σ (σ conjugation), i acts on the left by i and on the right by −i ; not: L and Rt are isomorphic functors Bimod(ℂ,ℂ)→Mod_ℂ
from: api:077-A01

### 077.abelian-group-cell
kind: cell
statement: 025.forget-to-abelian-groups∘L=025.forget-to-abelian-groups∘Rt with identity components.
as-functor: natural isomorphism of functors Bimod(R,S)→Ab.
why: none
origin: native
compute: identity
engines: none
formal: new from the carrier with its addition
needs: 077.forget-to-left-modules 077.forget-to-right-modules 025.forget-to-abelian-groups
test: the sum m+n is the same computed on either side ; not: for R=S commutative there is an identity cell between the two functors to Mod_R
from: survey

### 077.enveloping-ring
kind: comparison
statement: Bimod(R,S)≅Mod_{R⊗_ℤS^op}, (r⊗s^op)m=rms. If R, S are algebras over a commutative k and one wants km=mk, replace ⊗_ℤ by ⊗_k; for R=S=A this is A^e=A⊗_kA^op.
as-functor: isomorphism of categories, natural in R and S.
why: none
origin: native
compute: generators r⊗1, 1⊗s
engines: QPA: EnvelopingAlgebra, AlgebraAsModuleOverEnvelopingAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalgtensor.gd)
formal: mathlib TensorProduct.Algebra.module (commuting actions of A and B give a module over A⊗_kB; put B=S^op) ; new for the isomorphism of categories
needs: 077.object 020.opposite 075.tensor-product 025.from-action
test: A as A^e-module for A=k[x] is k[x,y]/(x−y) ; not: ⊗_ℤ and ⊗_k give the same bimodules (_1ℂ_σ is not a ℂ⊗_ℂℂ-module)
from: api:077-A01; Mathlib/Algebra/Module/Bimodule.lean

### 077.tensor
kind: universal
statement: For M∈Bimod(R,S), N∈Bimod(S,T): M⊗_SN=(M⊗_ℤN)/(ms⊗n−m⊗sn), with r(m⊗n)t=rm⊗nt; biadditive S-balanced maps M×N→P, R- and T-linear outside, correspond to bimodule maps M⊗_SN→P. S need not be commutative.
as-functor: ⊗_S:Bimod(R,S)×Bimod(S,T)→Bimod(R,T), right exact in each variable, f⊗g on pure tensors.
why: none
origin: native
compute: presentation of M and N gives one of M⊗_SN over a central base
engines: Macaulay2: tensor (https://github.com/Macaulay2/M2/blob/stable/M2/Macaulay2/packages/Complexes/Tor.m2)
formal: mathlib Bimod.tensorBimod (in a monoidal category whose tensor preserves coequalizers) ; lean-categories LeanCategories.Homological.RelativeTensor, LeanCategories.Homological.relativeTensorModule (the quotient M⊗_ℤN/(ms⊗n−m⊗sn) for a noncommutative ring) ; new for the universal property of balanced maps
needs: 077.object 025.tensor 025.cokernel
test: k^{m×1}⊗_kk^{1×n}≅k^{m×n} ; not: M⊗_SN has a natural S-module structure for noncommutative S and one-sided M, N
from: api:077-A02 leaf:077-r02

### 077.associator
kind: cell
statement: a_{M,N,P}:(M⊗_SN)⊗_TP→M⊗_S(N⊗_TP), (m⊗n)⊗p↦m⊗(n⊗p), and unitors R⊗_RM→M, r⊗m↦rm, M⊗_SS→M, m⊗s↦ms; invertible bimodule maps, natural in all variables.
as-functor: 2-cells of the bicategory whose objects are rings.
why: none
origin: native
compute: on pure tensors
engines: none
formal: mathlib Bimod.associatorBimod, Bimod.leftUnitorBimod, Bimod.rightUnitorBimod
needs: 077.tensor
test: ((m⊗n)⊗p)↦m⊗(n⊗p) is well defined on ms⊗n=m⊗sn ; not: (M⊗N)⊗P and M⊗(N⊗P) are equal objects, so that the cell may be omitted
from: api:077-A02

### 077.bicategory
kind: theorem
statement: Rings, bimodules R⇸S and bimodule maps form a bicategory: composition M,N↦M⊗_SN, units _RR_R; the pentagon for a and the triangle for a with the unitors hold, and the interchange law (f⊗g)(f'⊗g')=ff'⊗gg'.
as-functor: BIM; for each R, (Bimod(R,R),⊗_R,R) is a monoidal category, in general without a braiding.
why: none
origin: native
compute: identities on pure tensors
engines: none
formal: mathlib Bimod.monBicategory, Bimod.pentagon_bimod, Bimod.triangle_bimod
needs: 077.associator
test: the two composites ((M⊗N)⊗P)⊗Q→M⊗(N⊗(P⊗Q)) agree ; not: M⊗_RN≅N⊗_RM for all M,N∈Bimod(R,R) (for R=k×k and distinct corners they differ)
from: api:077-A02 leaf:077-r02

### 077.hom-bimodule
kind: functor
statement: For M∈Bimod(R,S), P∈Bimod(R,T): Hom_R(M,P)∈Bimod(S,T) by (sft)(m)=f(ms)t. Similarly right-linear maps Hom_{T}(N,P)∈Bimod(R,S) for N∈Bimod(S,T), P∈Bimod(R,T).
as-functor: contravariant in M, covariant in P, left exact.
why: none
origin: derived 077.object 025.hom-group
compute: linear system
engines: none
formal: mathlib LinearMap.module (the action of T through the target P), LinearMap.instModuleDomMulActOfSMulCommClass (the action through the source M) ; new for the two actions as one bimodule
needs: 077.hom 077.tensor
test: Hom_R(R,P)≅P by f↦f(1) ; not: Hom_R(M,P) is an R-module for noncommutative R and one-sided M, P
from: survey

### 077.tensor-hom-adjunction
kind: universal
statement: Hom_{R,T}(M⊗_SN,P)≅Hom_{S,T}(N,Hom_R(M,P)), f↦(n↦(m↦f(m⊗n))), and ≅Hom_{R,S}(M,Hom_{T}(N,P)). Unit n↦(m↦m⊗n), counit m⊗f↦f(m).
as-functor: M⊗_S−:Bimod(S,T)→Bimod(R,T) left adjoint to Hom_R(M,−); bicategory BIM is closed on both sides.
why: none
origin: native
compute: transposes are direct formulas
engines: none
formal: mathlib TensorProduct.lift.equiv (one commutative ring), ModuleCat.extendRestrictScalarsAdj (a map of commutative rings) ; new for bimodules over noncommutative rings
needs: 077.tensor 077.hom-bimodule
test: for R=S commutative and M=R^{(I)}: M⊗_RN=N^{(I)}, Hom_R(M,P)=P^I, and both sides are Hom_R(N,P)^I ; not: Hom_R(M,−) is left adjoint to M⊗−
from: survey

### 077.companion-conjoint
kind: functor
statement: For q:R→S: q_*= _SS_R (companion) with _SS_R⊗_RN=S⊗_RN extension, and q^*= _RS_S with _RS_S⊗_SN=N restricted. Unit R→ _RS_S⊗_S _SS_R≅S, r↦q(r), counit S⊗_RS→S, s⊗s'↦ss', satisfy the triangle identities. (qp)_*≅q_*⊗p_*.
as-functor: Ring→BIM^{op} (1-cells reversed: q_* is a 1-cell S⇸R in the convention of 077.bicategory), identity on objects, q↦q_*, a pseudofunctor with right adjoints q^*.
why: none
origin: native
compute: direct
engines: none
formal: mathlib ModuleCat.extendScalars, ModuleCat.restrictScalars, ModuleCat.extendRestrictScalarsAdj, ModuleCat.extendScalarsComp (commutative rings) ; new for the bimodules q_* and q^* and for noncommutative rings
needs: 077.tensor 077.associator 025.restriction-of-scalars 025.extension-of-scalars
test: for ℤ→ℚ the counit ℚ⊗_ℤℚ→ℚ is an isomorphism ; not: the counit is an isomorphism for every q (ℤ→ℤ×ℤ)
from: api:077-A03 leaf:077-r03

### 077.eilenberg-watts
kind: theorem
statement: A functor F:Mod_S→Mod_R that is additive, right exact and preserves direct sums (equivalently preserves all colimits) is naturally isomorphic to F(S)⊗_S−, F(S)∈Bimod(R,S) by functoriality in right multiplications.
as-functor: Bimod(R,S)≃Fun^{colim}(Mod_S,Mod_R), and ⊗ corresponds to composition: a biequivalence onto the 2-category of module categories.
why: preservation of direct sums: N↦N^ℕ is additive and exact and is not a tensor functor
origin: native
compute: F(S) with its two actions
engines: none
formal: new from ModuleCat colimits and tensor products
needs: 077.tensor 077.hom-bimodule 025.colimit 025.bimodule-functor-classification
test: N↦N/2N is ℤ/2⊗_ℤ− ; not: N↦N^{ℕ} is a tensor functor
from: survey; Eilenberg, Watts

### 077.central-bimodules
kind: functor
statement: For commutative R, M↦(M with rm=mr) embeds Mod_R fully faithfully in Bimod(R,R), with image {M:rm=mr}; the embedding is strong monoidal for ⊗_R, and there the swap is a symmetry. It has left adjoint M/(rm−mr) and right adjoint {m:rm=mr}.
as-functor: Mod_R→Bimod(R,R), monoidal.
why: none
origin: native
compute: check on ring generators
engines: none
formal: mathlib IsCentralScalar (the condition) ; new for the embedding and its adjoints
needs: 077.bicategory 025.tensor
test: the twisted _1ℂ_σ is not central and _1ℂ_σ⊗_ℂ _1ℂ_σ≅ℂ ; not: every (R,R)-bimodule over commutative R is central
from: api:077-A03 leaf:077-r03

### 077.invertible-and-picard
kind: method
statement: M∈Bimod(R,S) is invertible if there are N∈Bimod(S,R) and bimodule isomorphisms M⊗_SN≅R, N⊗_RM≅S; then N≅Hom_R(M,R). Pic(R) is the group of isomorphism classes of invertible (R,R)-bimodules; Aut(R)→Pic(R), α↦ _1R_α, has kernel the inner automorphisms.
as-functor: automorphism group of R in the bicategory BIM; central invertible ones give the commutative Picard group.
why: none
origin: native
compute: over finite dimensional algebras by progenerator tests
engines: none
formal: mathlib MoritaEquivalence (an equivalence of module categories, linear over a central k), CommRing.Pic (commutative rings, central modules) ; lean-categories LeanCategories/Homological/MoritaContext.lean:47 (WeibelMoritaContext, the pair of bimodules with M⊗_SN≅R and N⊗_RM≅S) ; new for the group Pic(R) of a noncommutative ring and for Aut(R)→Pic(R)
needs: 077.bicategory 077.central-bimodules
test: _1ℂ_σ has order 2 in the Picard group of bimodules of ℂ over ℝ ; not: that group is trivial because ℂ is a field
from: survey

### 077.morita-equivalence
kind: theorem
statement: Mod_R≃Mod_S iff there is an invertible M∈Bimod(R,S), iff S≅End_R(P)^op for a progenerator P (finitely generated projective generator of Mod_R). The equivalence is M⊗_S−. Morita equivalent rings have isomorphic centers, ideal lattices, HH₀ and K₀. This is 025.morita-equivalence read in BIM.
as-functor: equivalences in BIM.
why: finitely generated projective: for P=R^{(ℕ)} End is not Morita equivalent to R
origin: native
compute: for finite dimensional algebras: compare basic algebras eAe
engines: QPA: IsBasicAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/algebra.gd)
formal: mathlib IsMoritaEquivalent, MoritaEquivalence.symm
needs: 077.invertible-and-picard 077.eilenberg-watts 075.corner-algebra 025.morita-equivalence
test: M_n(R) with P=R^n is Morita equivalent to R ; not: Morita equivalent commutative rings may be non-isomorphic (their centers are isomorphic, so they are isomorphic)
from: survey; Mathlib/RingTheory/Morita/Matrix.lean

### 077.tensor-ring
kind: functor
statement: For M∈Bimod(R,R), T_R(M)=⊕_{n≥0}M^{⊗_Rn} is a ring over R: ring maps T_R(M)→B correspond to pairs (φ:R→B, bimodule map M→ _φB_φ). For central M it is 075.tensor-algebra.
as-functor: Bimod(R,R)→R/Ring, left adjoint to B↦B as bimodule.
why: none
origin: native
compute: degreewise
engines: none
formal: new from iterated 077.tensor
needs: 077.tensor 077.bicategory 075.tensor-algebra
test: path algebras are T_R(M) with R=k^{vertices}, M=span of arrows ; not: T_R(M) is an R-algebra for noncentral M
from: survey

### 077.square-zero-extension
kind: functor
statement: For a ring A and M∈Bimod(A,A), A⋉M=A⊕M with (a,m)(b,n)=(ab,an+mb), M²=0. Sections of A⋉M→A that are ring maps are the derivations A→M. Triangular rings [[R,M],[0,S]] are the case A=R×S.
as-functor: Bimod(A,A)→Ring/A; Hom_{Ring/A}(B,A⋉M)=Der(B,M), natural in B and M.
why: none
origin: native
compute: direct formula
engines: QPA: TrivialExtensionOfQuiverAlgebra (https://github.com/gap-packages/qpa/blob/master/lib/pathalgtensor.gd)
formal: mathlib TrivSqZeroExt, TrivSqZeroExt.liftEquiv (the maps out of A⋉M, noncommutative A) ; lean-categories LeanCategories/Homological/HochschildExtensions.lean (square-zero extensions of a noncommutative algebra by a bimodule) ; new for sections = derivations and for triangular rings
needs: 077.object 077.derivations-and-hochschild
test: R⋉R=R[ε]/(ε²) for commutative R ; not: A⋉M has a nonzero product on M
from: survey; Mathlib/Algebra/TrivSqZeroExt

### 077.derivations-and-hochschild
kind: functor
statement: Let A be a k-algebra, M an A-bimodule central over k. HH_n(A,M) is the homology of C_n=M⊗_kA^{⊗n}, b(m,a₁..a_n)=(ma₁,a₂..)+Σ(−1)^i(..a_ia_{i+1}..)+(−1)^n(a_nm,a₁..a_{n−1}); HH^n(A,M) that of Hom_k(A^{⊗n},M). HH^0=M^A, HH_0=M/[A,M], HH^1=Der_k(A,M)/inner. If A is projective over k, HH_n=Tor_n^{A^e}(A,M), HH^n=Ext^n_{A^e}(A,M).
as-functor: HH_*(A,−), covariant in M; HH_*(A,A) covariant in A.
why: A projective over k for the Tor/Ext formula: for A=ℤ/2 over ℤ the bar complex is not a projective resolution
origin: native
compute: linear algebra when A, M are finite free over k; no finiteness in the definition
engines: Sage: HochschildComplex, homology, cohomology (https://github.com/sagemath/sage/blob/develop/src/sage/homology/hochschild_complex.py) ; Sage: hochschild_complex (https://github.com/sagemath/sage/blob/develop/src/sage/categories/algebras_with_basis.py)
formal: lean-categories LeanCategories/Homological/HochschildComplex.lean:116 (hochschildHomology, hochschildCohomology with their complexes), LeanCategories/Homological/HochschildDerivations.lean:35 (hochschildDerivations, principalDerivations) ; new for HH^1 = derivations modulo inner ones and for the comparison with Tor and Ext over A^e
needs: 077.enveloping-ring 081.homology 081.ext-tor magmatic-algebras.derivations
test: HH_0(M_n(k),M_n(k))≅k and HH_n=0 for n>0 ; not: HH^1(k[x],k[x])=0 (d/dx is not inner)
from: op:algebras_with_basis:AlgebrasWithBasis.ParentMethods.hochschild_complex cap:homology.chain-complexes; Loday
