# 076-bialgebras-and-hopf-algebras: bialgebras and Hopf algebras over a commutative ring R
objects: bialgebra: an R-module B with an associative unital algebra (μ,η) and a coalgebra (Δ,ε) such that Δ:B→B⊗B and ε:B→R are algebra maps. Hopf algebra: a bialgebra for which id_B has a convolution inverse S (antipode)
morphisms: linear maps that are algebra and coalgebra maps; between Hopf algebras these automatically commute with S, so Hopf_R⊂Bialg_R is a full subcategory
kind: both-none; the antipode is unique when it exists, so being Hopf is a property and S is not a choice
paired-with: none; with a chosen module basis every structure map is a table on basis indices, see algebras-with-basis and coalgebras-r.from-basis
equality: elements as in the module; morphisms on algebra generators; isomorphism separate
forgets-to: 076.forget-to-algebras 076.forget-to-coalgebras
parallel-routes: Bialg→Ass_R→Mod_R and Bialg→Coalg_R→Mod_R: cell 076.module-cell (identities)

### 076.bialgebra
kind: constructor
statement: (B,μ,η,Δ,ε) with Δ(ab)=Δ(a)Δ(b), Δ(1)=1⊗1, ε(ab)=ε(a)ε(b), ε(1)=1. Equivalently μ and η are coalgebra maps: Mon(Coalg_R)=Comon(Ass_R).
as-functor: Bialg_R=Comon(Ass_R,⊗).
why: none
origin: native
compute: compatibility on algebra generators suffices because both sides are algebra maps
engines: none
formal: mathlib Bialgebra, BialgCat
needs: 075.tensor-product coalgebras-r.object
test: R[x] with Δx=x⊗1+1⊗x, εx=0 ; not: the matrix algebra M₂(k) has a bialgebra structure over a field k (ε would be an algebra map M₂(k)→k)
from: api:076-A01 leaf:076-r01 cat:bialgebras:Bialgebras cat:bialgebras_with_basis:BialgebrasWithBasis op:finite_dimensional_bialgebras_with_basis:FiniteDimensionalBialgebrasWithBasis; Mathlib/RingTheory/Bialgebra/Basic.lean

### 076.hom
kind: map
statement: Hom_{Bialg}(B,C): algebra maps f with (f⊗f)Δ=Δf, εf=ε. For Hopf B, C: f∘S_B=S_C∘f follows.
as-functor: Hom bifunctor; Hopf_R→Bialg_R full.
why: none
origin: native
compute: check on algebra generators
engines: none
formal: mathlib BialgHom, BialgEquiv
needs: 076.bialgebra coalgebras-r.hom 075.hom
test: Hom_{Bialg}(k[x],k[y]), char k=0, both primitive: x↦cy ; not: x↦y² is a bialgebra map there
from: api:076-A01; Mathlib/RingTheory/Bialgebra/Hom.lean

### 076.forget-to-algebras
kind: functor
statement: U_alg:Bialg_R→Ass_R, (B,…)↦(B,μ,η); faithful, conservative, creates colimits (comonoids in Ass_R).
as-functor: Bialg_R→Ass_R.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib BialgCat.hasForgetToAlgebra
needs: 076.bialgebra 075.hom
test: one algebra k[x] has bialgebra structures with x primitive and with x group-like ; not: the comultiplication is determined by the algebra
from: api:076-A01; Mathlib/Algebra/Category/BialgCat/Basic.lean

### 076.forget-to-coalgebras
kind: functor
statement: U_co:Bialg_R→Coalg_R, (B,…)↦(B,Δ,ε); faithful, conservative, creates limits (monoids in Coalg_R); left adjoint C↦T(C) with Δ extended multiplicatively.
as-functor: Bialg_R→Coalg_R.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib BialgCat.hasForgetToCoalgebra
needs: 076.bialgebra coalgebras-r.hom 075.tensor-algebra
test: T(R^{(S)}) with s group-like is R[012.free-monoid S] ; not: U_co determines the product
from: api:076-A01; Mathlib/Algebra/Category/BialgCat/Basic.lean

### 076.module-cell
kind: cell
statement: 075.forget-to-modules∘U_alg=coalgebras-r.forget-to-modules∘U_co, identity components.
as-functor: natural isomorphism of functors Bialg_R→Mod_R.
why: none
origin: native
compute: identity
engines: none
formal: mathlib BialgCat.hasForgetToAlgebra, BialgCat.hasForgetToCoalgebra (the two functors) ; new for the identity cell
needs: 076.forget-to-algebras 076.forget-to-coalgebras 075.forget-to-modules coalgebras-r.forget-to-modules
test: a basis of R[G] found on either route is usable on the other ; not: the antipode may serve as the declared cell without changing coordinates
from: survey

### 076.monoid-algebra
kind: functor
statement: For ANY monoid M, R[M]=025.free(|M|) with [m][n]=[mn], 1=[1], Δ[m]=[m]⊗[m], ε[m]=1. Σa_m[m]·Σb_n[n]=Σ_k(Σ_{mn=k}a_mb_n)[k], a finite sum by finite support. R[f][m]=[f(m)].
as-functor: R[−]:Mon→Bialg_R; also R[M]≅R⊗_ℤℤ[M] and R[M×N]≅R[M]⊗R[N].
why: no condition on M; finite support is what makes the product a finite sum: for M=ℕ all functions also multiply, for M=ℤ they do not
origin: native
compute: finite supports; equality decidable when it is in R and M
engines: Sage: GroupAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/group_algebra.py) ; GAP: FreeMagmaRing (https://github.com/gap-system/gap/blob/master/lib/mgmring.gd) ; Hecke: group_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgGrp.jl)
formal: mathlib MonoidAlgebra, MonoidAlgebra.mapDomainBialgHom
needs: 076.bialgebra 025.free 012.monoid
test: ℤ[ℕ²]≅ℤ[x,y] ; not: R[M] needs M finite (R[ℕ]=R[t])
from: op:algebra_functor:AlgebrasCategory.ParentMethods.coproduct_on_basis cat:additive_groups:AdditiveGroups.Algebras cat:additive_groups:AdditiveGroups.Algebras.ParentMethods cat:additive_groups:AdditiveGroups.Finite.Algebras cat:additive_groups:AdditiveGroups.Finite.Algebras.ParentMethods cat:additive_semigroups:AdditiveSemigroups.Algebras cat:additive_semigroups:AdditiveSemigroups.Algebras.ParentMethods cat:commutative_additive_groups:CommutativeAdditiveGroups.Algebras cat:finite_groups:FiniteGroups.Algebras cat:finite_groups:FiniteGroups.Algebras.ParentMethods cat:monoids:Monoids.Algebras cat:monoids:Monoids.Algebras.ElementMethods cat:monoids:Monoids.Algebras.ParentMethods cat:semigroups:Semigroups.Algebras cat:semigroups:Semigroups.Algebras.ParentMethods op:additive_magmas:AdditiveMagmas.Algebras.ParentMethods.algebra_generators op:additive_semigroups:AdditiveSemigroups.Algebras.ParentMethods.algebra_generators op:monoids:Monoids.Algebras.ParentMethods.algebra_generators op:semigroups:Semigroups.Algebras.ParentMethods.algebra_generators op:semigroups:Semigroups.Algebras.ParentMethods.gen op:semigroups:Semigroups.Algebras.ParentMethods.gens op:semigroups:Semigroups.Algebras.ParentMethods.ngens api:076-A02 leaf:076-r02 op:monoid_algebras:MonoidAlgebras cap:algebras.monoid-group-algebra op:group_algebras:GroupAlgebras.ParentMethods.coproduct_on_basis; Mathlib/RingTheory/Bialgebra/MonoidAlgebra.lean

### 076.monoid-algebra-adjunction
kind: universal
statement: For every algebra A: Hom_{Ass_R}(R[M],A)≅Hom_Mon(M,(A,·)), F↦F([−]), inverse f↦Σa_m[m]↦Σa_mf(m). The same construction for semigroups lands in nonunital algebras and for magmas in magmatic algebras; for monoids with zero one divides by [0].
as-functor: U_alg∘R[−]:Mon→Ass_R left adjoint to 020.multiplicative-monoid∘075.forget-to-rings.
why: none
origin: native
compute: evaluation, finite
engines: none
formal: mathlib MonoidAlgebra.lift, NonUnitalAlgHom
needs: 076.monoid-algebra 075.multiplicative-magma 020.multiplicative-monoid
test: a map ℚ[C₃]→ℚ^{3×3} is a 3×3 matrix g with g³=1 ; not: ring maps ℤ[M]→A correspond to additive maps M→A
from: api:076-A02 cap:algebras.monoid-group-algebra; Mathlib/Algebra/MonoidAlgebra/Basic.lean

### 076.group-like-monoid
kind: functor
statement: G(B)={b:Δb=b⊗b, εb=1} is a submonoid of (B,·), a group if B is Hopf with b⁻¹=S(b). G(B)≅Hom_{Bialg}(R[t],B) for t group-like, for Hopf B equal to Hom(R[t,t⁻¹],B).
as-functor: G:Bialg_R→Mon, restricting to Hopf_R→Grp.
why: none
origin: native
compute: solve Δb=b⊗b, εb=1; for finite dimensional B over a field through algebra maps B^∨→k
engines: Sage: is_grouplike (https://github.com/sagemath/sage/blob/develop/src/sage/categories/bialgebras.py)
formal: mathlib groupLikeSubmonoid, IsGroupLikeElem.isUnit
needs: 076.bialgebra coalgebras-r.group-like-elements
test: G(k[x]) for primitive x over a field is {1} ; not: 0 is group-like (ε(0)≠1)
from: api:076-A03 leaf:076-r03; Mathlib/RingTheory/Bialgebra/GroupLike.lean

### 076.group-like-adjunction
kind: universal
statement: Hom_{Bialg}(R[M],B)≅Hom_Mon(M,G(B)) for every monoid M and bialgebra B; unit M→G(R[M]), m↦[m], counit R[G(B)]→B, Σa_b[b]↦Σa_bb. Restricted: Hom_{Hopf}(R[Γ],H)≅Hom_Grp(Γ,G(H)).
as-functor: R[−]:Mon→Bialg_R left adjoint to G.
why: none
origin: native
compute: direct
engines: none
formal: mathlib MonoidAlgebra.liftGroupLikeBialgHom, MonoidAlgebra.liftMulEquiv
needs: 076.monoid-algebra 076.group-like-monoid
test: Hom_{Hopf}(R[C₂],R[x,x⁻¹])={trivial map} for R a field ; not: the counit is always injective (R=𝔽₂×𝔽₂, B=R[C₂])
from: api:076-A03 leaf:076-r03; Mathlib/RingTheory/Bialgebra/MonoidAlgebra.lean

### 076.group-likes-of-monoid-algebra
kind: theorem
statement: G(R[M]) is the set of families of orthogonal idempotents (e_m)_{m∈M}, finitely many nonzero, with Σe_m=1, by Σe_m[m]; equivalently locally constant maps Spec R→M. So M→G(R[M]) is bijective for all M iff R is connected (R≠0 with only the idempotents 0,1).
as-functor: the unit of 076.group-like-adjunction; natural in M and R.
why: connected: over 𝔽₂×𝔽₂, R[C₂] has the 4 group-likes corresponding to maps of two points to C₂; no finiteness of M is needed since every element has finite support
origin: native
compute: idempotents of R
engines: none
formal: mathlib MonoidAlgebra.isGroupLikeElem_iff_mem_range_of
needs: 076.group-like-adjunction 020.idempotents
test: G(ℤ[ℤ])≅ℤ ; not: G(R[M])=M for R=ℤ/6 and M≠1 
from: api:076-A03 leaf:076-r03; Mathlib/RingTheory/Bialgebra/MonoidAlgebra.lean

### 076.primitive-lie-algebra
kind: functor
statement: P(B)={x:Δx=x⊗1+1⊗x} is a Lie subalgebra of (B,[,]); U(L)→B ↔ L→P(B) for a Lie algebra L, with U(L) having L primitive. In characteristic p (pR=0), P(B) is closed under x↦x^p.
as-functor: P:Bialg_R→Lie_R, right adjoint to U:Lie_R→Bialg_R.
why: none
origin: native
compute: kernel of the linear map Δ−(−⊗1)−(1⊗−)
engines: Sage: is_primitive (https://github.com/sagemath/sage/blob/develop/src/sage/categories/bialgebras.py)
formal: mathlib Bialgebra.IsPrimitiveElem.commutator, UniversalEnvelopingAlgebra.lift
needs: 076.bialgebra coalgebras-r.primitive-elements 075.commutator-lie-algebra
test: P(ℚ[x])=ℚx and P(𝔽_p[x])=span(x^{p^i}) ; not: P(B) is an ideal of the algebra B
from: survey; Mathlib/RingTheory/Bialgebra/Primitive.lean

### 076.convolution-power
kind: method
statement: For linear maps f_i:B→A, f₁*…*f_n=μ^{(n−1)}(f₁⊗…⊗f_n)Δ^{(n−1)}. Ψ^n=id^{*n}:B→B, Ψ^0=ηε, Ψ^1=id, Ψ^m*Ψ^n=Ψ^{m+n}, and Ψ^{-1}=S for Hopf B. If B is commutative or cocommutative Ψ^mΨ^n=Ψ^{mn}; commutative: Ψ^n is an algebra map.
as-functor: natural in bialgebra maps: Ψ^n:U⇒U.
why: none
origin: derived coalgebras-r.convolution coalgebras-r.iterated-coproduct
compute: finite sums
engines: Sage: convolution_power_of_id, convolution_product (https://github.com/sagemath/sage/blob/develop/src/sage/categories/bialgebras_with_basis.py)
formal: mathlib LinearMap.convMul, LinearMap.convRing (powers on WithConv), LinearMap.convCommRing, HopfAlgebraStruct.antipode ; new for Ψ^mΨ^n=Ψ^{mn} and the algebra map statement
needs: 076.bialgebra coalgebras-r.convolution
test: on R[G], Ψ^n([g])=[g^n] ; not: Ψ^n is an algebra map on ℤ[S₃] ((gh)²≠g²h²)
from: op:bialgebras_with_basis:BialgebrasWithBasis.ElementMethods.convolution_power_of_id op:bialgebras_with_basis:BialgebrasWithBasis.ElementMethods.convolution_product

### 076.antipode
kind: method
statement: S=(id_B)^{*−1}: μ(S⊗id)Δ=ηε=μ(id⊗S)Δ. Unique when it exists; S(ab)=S(b)S(a), S(1)=1, Δ(Sa)=ΣS(a₂)⊗S(a₁), εS=ε. S²=id if H is commutative or cocommutative. Every bialgebra map commutes with antipodes.
as-functor: S:H→H^{op,cop} natural on Hopf_R; hence S'=φSφ^{-1} in another realization φ:H≅H'.
why: none
origin: native
compute: with S on algebra generators, by anti-multiplicativity; finite free H: linear system
engines: Sage: antipode, antipode_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_hopf_algebras_with_basis.py)
formal: mathlib HopfAlgebra.antipode, HopfAlgebra.antipode_mul_antidistrib, HopfAlgebra.eq_antipode_of_convMul_id_eq_one
needs: 076.bialgebra 076.convolution-power
test: S[g]=[g⁻¹] on R[G]; S(x)=−x for primitive x ; not: S²=id for every Hopf algebra (Sweedler's 4-dimensional one has S of order 4)
from: api:076-A01 api:076-A02 leaf:076-r01 leaf:076-r02 cat:hopf_algebras:HopfAlgebras cat:hopf_algebras_with_basis:HopfAlgebrasWithBasis op:hopf_algebras:HopfAlgebras.ElementMethods.antipode op:hopf_algebras_with_basis:HopfAlgebrasWithBasis.ParentMethods.antipode op:hopf_algebras_with_basis:HopfAlgebrasWithBasis.ParentMethods.antipode_on_basis op:hopf_algebras:HopfAlgebras.Realizations.ParentMethods.antipode_by_coercion; Mathlib/RingTheory/HopfAlgebra/Convolution.lean

### 076.is-hopf
kind: decision
statement: A bialgebra is Hopf iff the Galois map β:B⊗B→B⊗B, a⊗b↦Σa₁⊗a₂b, is bijective; then β⁻¹(a⊗b)=Σa₁⊗S(a₂)b. R[M] (R≠0) is Hopf iff M is a group.
as-functor: full subcategory Hopf_R⊆Bialg_R; group objects of comonoid type: Hopf commutative =(Grp(Aff_R))^op.
why: none
origin: native
compute: finite free B: invertibility of the matrix of β
engines: none
formal: mathlib HopfAlgebra.ofConvInverse (a convolution inverse of the identity is an antipode) ; new for the Galois map and monoid algebras
needs: 076.antipode 012.is-unit
test: R[{1,e}] with e²=e is not Hopf (S(e)e=1 is impossible since e is a non-unit) ; not: R[ℕ] is Hopf
from: survey; Mathlib/RingTheory/HopfAlgebra/Basic.lean

### 076.group-algebra
kind: functor
statement: For any group G, R[G] is a cocommutative Hopf algebra with S[g]=[g⁻¹]. The group G is chosen data of the presentation; from the Hopf algebra it is recovered as G(R[G]) when R is connected.
as-functor: R[−]:Grp→Hopf_R, left adjoint to G; inside Ass_R left adjoint to 075.units-functor.
why: none
origin: derived 076.monoid-algebra 013.forget-to-monoids
compute: finite supports
engines: GAP: GroupRing (https://github.com/gap-system/gap/blob/master/lib/mgmring.gd) ; Hecke: group_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AlgGrp.jl) ; Sage: GroupAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/group_algebra.py)
formal: mathlib MonoidAlgebra.instHopfAlgebra
needs: 076.monoid-algebra 076.antipode 076.group-likes-of-monoid-algebra 013.forget-to-monoids
test: R[C_n]≅R[t]/(t^n−1) ; not: ℂ[D₄] and ℂ[Q₈] are isomorphic Hopf algebras (they are isomorphic only as algebras)
from: cat:group_algebras:GroupAlgebras op:group_algebras:GroupAlgebras.ParentMethods.antipode_on_basis op:group_algebras:GroupAlgebras.ParentMethods.group op:group_algebras:GroupAlgebras.ParentMethods.counit op:group_algebras:GroupAlgebras.ParentMethods.counit_on_basis; Mathlib/RingTheory/HopfAlgebra/MonoidAlgebra.lean

### 076.augmentation-ideal
kind: method
statement: I_B=ker ε. For R[G]: I_G is free on [g]−1, g≠1, generated as a left ideal by [s]−1 for s in a generating set of G; I_G/I_G²≅R⊗G^{ab}, g↦[g]−1. For a normal subgroup N, ker(R[G]→R[G/N])=R[G]·I_N.
as-functor: I:Bialg_R→nonunital algebras; I/I² the cotangent (indecomposables) functor.
why: no finiteness: [g]−1 is a finite combination for each g
origin: native
compute: coefficient sum; Fox calculus for generators
engines: GAP: AugmentationIdeal (https://github.com/gap-system/gap/blob/master/lib/mgmring.gd) ; Hecke: augmentation (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/Elem.jl)
formal: lean-categories MonoidAlgebra.groupAugmentationIdeal
needs: 076.group-algebra 025.kernel
test: for G=ℤ, I_G=(t−1) ; not: I_G is a finitely generated left ideal for every G
from: op:group_algebras:GroupAlgebras.ParentMethods.counit

### 076.center-of-group-algebra
kind: method
statement: Z(R[G]) is free with basis the class sums C_σ=Σ_{h∈cl(σ)}h over the FINITE conjugacy classes of G; the coefficient of a central x is constant on classes. For finite G all classes occur, C_iC_j=Σa_{ijk}C_k with a_{ijk}=#{(x,y)∈C_i×C_j:xy=z_k}.
as-functor: functorial for isomorphisms and for all surjections G→H, since a surjective ring map sends central elements to central elements; not for all homomorphisms (C₂⊂S₃).
why: finite classes: elements have finite support; for a free group of rank 2 the center is R·1
origin: derived 076.group-algebra 075.center
compute: orbits of conjugation
engines: Sage: center_basis, central_form (https://github.com/sagemath/sage/blob/develop/src/sage/categories/group_algebras.py) ; GAP: ClassMultiplicationCoefficient (https://github.com/gap-system/gap/blob/master/lib/ctbl.gd)
formal: new from MonoidAlgebra and ConjClasses with Finsupp support
needs: 076.group-algebra 075.center
test: Z(ℚ[S₃]): 1, sum of 3 transpositions, sum of 2 three-cycles; the square of the transposition sum is 3+3·(3-cycle sum) ; not: the class sums over infinite classes are elements of R[G]
from: op:magmas:Magmas.Algebras.ParentMethods.is_field op:monoids:Monoids.Algebras.ElementMethods.is_central op:monoids:Monoids.Algebras.ParentMethods.is_field op:group_algebras:GroupAlgebras.ParentMethods.center_basis op:group_algebras:GroupAlgebras.ElementMethods.central_form

### 076.group-algebra-is-domain
kind: decision
statement: For a domain R: if R[G] has no zero divisors then G is torsion-free, since g of order n gives ([g]−1)Σ_{i<n}[g^i]=0. Conversely R[G] is a domain when G has unique products, in particular when G is left orderable; for all torsion-free G this is Kaplansky's zero divisor conjecture, a statement not known.
as-functor: an isomorphism invariant of (R,G).
why: domain R: R⊆R[G]; torsion-free: the identity above
origin: native
compute: decided for finitely generated abelian G (Laurent polynomials) and for every G with an exhibited torsion element
engines: Sage: is_integral_domain (https://github.com/sagemath/sage/blob/develop/src/sage/categories/group_algebras.py)
formal: mathlib UniqueProds (R[G] is a domain when G has unique products: unnamed IsDomain instance in Mathlib/Algebra/MonoidAlgebra/NoZeroDivisors.lean), TwoUniqueProds.of_covariant_left, TwoUniqueProds.of_covariant_right (orderable groups) ; new for torsion-freeness of G when R[G] is a domain
needs: 076.group-algebra 020.is-domain
test: ℤ[ℤ²] is a domain ; not: ℤ[C₂] is a domain ((1−g)(1+g)=0)
from: op:group_algebras:GroupAlgebras.ParentMethods.is_integral_domain

### 076.tensor-product
kind: functor
statement: H⊗K with factorwise μ, η, Δ, ε, S_H⊗S_K. In commutative bialgebras it is the coproduct; in cocommutative ones the product, with projections id⊗ε, ε⊗id.
as-functor: symmetric monoidal structures on Bialg_R and Hopf_R; forgetful functors strong monoidal.
why: none
origin: derived 075.tensor-product coalgebras-r.tensor-product
compute: factorwise
engines: Sage: antipode_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_hopf_algebras_with_basis.py) ; Sage: coproduct_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/clifford_algebra.py)
formal: mathlib TensorProduct.instHopfAlgebra, TensorProduct.antipode_def ; new for the coproduct of commutative and the product of cocommutative bialgebras
needs: 076.bialgebra 076.antipode 075.tensor-product coalgebras-r.tensor-product
test: R[G]⊗R[H]≅R[G×H] ; not: H⊗K is the product of Hopf algebras for noncocommutative H, K
from: cat:hopf_algebras:HopfAlgebras.TensorProducts cat:hopf_algebras_with_basis:HopfAlgebrasWithBasis.TensorProducts; Mathlib/RingTheory/HopfAlgebra/TensorProduct.lean

### 076.quotient
kind: universal
statement: A biideal is a two-sided ideal that is a coideal, a Hopf ideal in addition satisfies S(I)⊆I. H/I is universal among Hopf maps killing I. The first isomorphism theorem holds over a field; ker f is then a Hopf ideal.
as-functor: on pairs (H,I).
why: field for kernels: over ℤ, ker(f⊗f) may exceed ker f⊗H+H⊗ker f when im f⊗im f→K⊗K is not injective
origin: native
compute: ideal operations plus check on generators of I
engines: none
formal: mathlib Ideal.IsHopfIdeal, Submodule.IsCoideal
needs: 076.bialgebra 075.quotient coalgebras-r.quotient-by-coideal
test: R[G]·I_N gives R[G/N] ; not: every two-sided ideal is a biideal
from: survey; Mathlib/RingTheory/HopfAlgebra/Quotient.lean

### 076.dual
kind: functor
statement: If H is finitely generated projective over R, H^∨ is a Hopf algebra with μ=Δ^∨, Δ=μ^∨, S=S^∨, and H≅H^∨∨ naturally. R[G]^∨=functions on finite G with Δe_g=Σ_{hk=g}e_h⊗e_k. Over a field the finite dual H° works for every H.
as-functor: (−)^∨:Hopf_{R,fgp}^op→Hopf_{R,fgp}, an involutive equivalence exchanging commutative and cocommutative.
why: finite projective: for infinite G, R[G]^∨ is the algebra of all functions and Δ lands in functions on G×G, larger than R^G⊗R^G
origin: derived coalgebras-r.dual-of-coalgebra coalgebras-r.dual-of-algebra
compute: transposed tables
engines: Sage: dual (https://github.com/sagemath/sage/blob/develop/src/sage/categories/hopf_algebras.py)
formal: new from the convolution algebra and the dual coalgebra of finite projective modules
needs: 076.antipode coalgebras-r.dual-of-coalgebra coalgebras-r.dual-of-algebra
test: ℂ[C_n]^∨≅ℂ[C_n] after choosing a primitive n-th root of unity ; not: ℚ[C₃]^∨≅ℚ[C₃] as Hopf algebras
from: cat:hopf_algebras:HopfAlgebras.DualCategory op:hopf_algebras:HopfAlgebras.dual

### 076.affine-group-schemes
kind: comparison
statement: For a commutative bialgebra (Hopf algebra) H, h_H:Alg_R→Mon (Grp), B↦Hom_{Alg_R}(H,B) with f·g=μ(f⊗g)Δ, unit ε, inverse f∘S. This is an equivalence of (commutative Hopf algebras)^op with representable group functors.
as-functor: restricted Yoneda; compatible with 035.points-functor by forgetting the group structure.
why: none
origin: native
compute: multiplication of points by substitution
engines: none
formal: mathlib commBialgCatEquivComonCommAlgCat
needs: 076.antipode 035.points-functor
test: H=R[a,b,c,d][1/(ad−bc)], Δ matrix product, represents GL₂ ; not: every functor Alg_R→Grp is representable
from: survey; Mathlib/Algebra/Category/CommBialgCat.lean

### 076.diagonalizable
kind: theorem
statement: A Hopf algebra H is diagonalizable if H≅R[M] for a commutative group M (for bialgebras: a commutative monoid). H is spanned by group-likes iff R[G(H)]→H is surjective; over a domain with H torsion-free this forces H≅R[G(H)].
as-functor: M↦R[M] is fully faithful from commutative groups to commutative Hopf algebras over connected R; anti-equivalence with diagonalizable group schemes.
why: domain: over 𝔽₂×𝔽₂ the counit R[G(R[C₂])]→R[C₂] is surjective and not injective
origin: native
compute: group-likes, then rank comparison
engines: none
formal: mathlib HopfAlgebra.IsDiagonalizable, HopfAlgebra.isDiagonalizable_iff_span_isGroupLikeElem_eq_top
needs: 076.group-like-adjunction 076.group-likes-of-monoid-algebra
test: ℂ^{C₃} is diagonalizable, ℝ^{C₃} is not ; not: every commutative cocommutative Hopf algebra over ℝ is diagonalizable
from: survey; Mathlib/RingTheory/HopfAlgebra/Diagonalizable.lean

### 076.tensor-hopf-algebra
kind: constructor
statement: T_R(M) with every m∈M primitive is a cocommutative graded connected Hopf algebra: Δ(m₁…m_n)=Σ_{I⊔J}m_I⊗m_J, the unshuffle coproduct, S(m₁…m_n)=(−1)^nm_n…m₁. Sym(M) is its quotient by commutators and U(L) by [x,y]−xy+yx.
as-functor: Mod_R→Hopf_R, left adjoint to P composed with the forgetful functor to modules (no Lie structure).
why: none
origin: native
compute: sum over subsets of positions
engines: Sage: coproduct_on_basis, antipode_on_basis, counit (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/tensor_algebra.py)
formal: mathlib SymmetricAlgebra.instBialgebra, SymmetricAlgebra.instIsCocomm (bialgebra Sym M) ; new for T(M), U(L) and the antipodes, by TensorAlgebra.lift and UniversalEnvelopingAlgebra.lift
needs: 076.primitive-lie-algebra 075.tensor-algebra 035.symmetric-algebra
test: Δ(ab)=ab⊗1+a⊗b+b⊗a+1⊗ab ; not: Δ is deconcatenation (that is the coproduct dual to concatenation, compatible with the shuffle product)
from: cap:algebras.tensor-algebra; Mathlib/RingTheory/Bialgebra/SymmetricAlgebra.lean

### 076.shuffle-hopf-algebra
kind: constructor
statement: T(M) with shuffle product and deconcatenation is a commutative Hopf algebra Sh(M), S(m₁…m_n)=(−1)^nm_n…m₁. For M free of finite rank the graded dual of T(M^∨) is Sh(M). Over ℚ it is a free commutative algebra. The Hopf map from 076.tensor-hopf-algebra with m↦m sends m₁…m_n to the sum of all permuted words, with image in the symmetric tensors.
as-functor: Sh:Mod_R→Hopf_R.
why: finite rank for the duality in each degree: (M^{⊗n})^∨≅(M^∨)^{⊗n} fails for infinite rank; ℚ for freeness: over ℤ, a⧢a=2aa
origin: native
compute: recursion on words
engines: Sage: ShuffleAlgebra, product_on_basis, antipode_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/shuffle_algebra.py)
formal: new from words and shuffle sums on TensorPower
needs: 076.tensor-hopf-algebra coalgebras-r.cofree-coalgebra
test: a⧢b=ab+ba ; not: Sh(ℤa) is ℤ[a] (it is the divided power algebra)
from: cap:algebras.tensor-algebra

### 076.graded-filtered-connected
kind: constructor
statement: A graded bialgebra (over a commutative monoid I): μ,η,Δ,ε homogeneous. A filtered bialgebra: ℕ-filtration with F_iF_j⊆F_{i+j}, Δ(F_n)⊆ΣF_i⊗F_{n−i}. Connected: degree 0 (F₀) is R·1. The signed variant uses the Koszul symmetry of 078 in the compatibility of Δ and μ.
as-functor: objects of Bialg in the monoidal categories 078, 079; gr:filtered→graded when the graded pieces are flat.
why: none
origin: native
compute: homogeneous bases
engines: Sage: antipode_on_basis, counit_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/graded_hopf_algebras_with_basis.py)
formal: new bimonoids in CategoryTheory.GradedObject (ModuleCat R)
needs: 076.antipode coalgebras-r.graded-coalgebra coalgebras-r.filtered-and-connected graded-algebras.object filtered-algebras.object
test: for connected graded H, ε is the projection to degree 0 ; not: R[C₂] with trivial grading is connected
from: op:graded_bialgebras:GradedBialgebras op:graded_bialgebras_with_basis:GradedBialgebrasWithBasis op:graded_hopf_algebras:GradedHopfAlgebras cat:graded_hopf_algebras_with_basis:GradedHopfAlgebrasWithBasis cat:graded_hopf_algebras_with_basis:GradedHopfAlgebrasWithBasis.Connected op:graded_hopf_algebras_with_basis:GradedHopfAlgebrasWithBasis.Connected.ParentMethods.counit_on_basis cat:filtered_hopf_algebras_with_basis:FilteredHopfAlgebrasWithBasis cat:filtered_hopf_algebras_with_basis:FilteredHopfAlgebrasWithBasis.Connected

### 076.antipode-of-connected
kind: theorem
statement: A connected ℕ-filtered bialgebra is a Hopf algebra: S=Σ_{n≥0}(ηε−id)^{*n}, a finite sum on each F_n. Recursively S(1)=1 and for x∈ker ε∩F_n with Δx=x⊗1+1⊗x+Σx'⊗x'': S(x)=−x−ΣS(x')x''.
as-functor: full inclusion connected filtered bialgebras→Hopf_R.
why: connected: R[{1,e}], e²=e, filtered by F₀=R[{1,e}] has no antipode
origin: native
compute: recursion on the filtration degree
engines: Sage: antipode, antipode_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/filtered_hopf_algebras_with_basis.py) ; Sage: antipode_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/graded_hopf_algebras_with_basis.py)
formal: new from locally nilpotent convolution powers and HopfAlgebra.ofConvInverse
needs: 076.graded-filtered-connected 076.convolution-power
test: divided power Hopf algebra: S(γ_n)=(−1)^nγ_n ; not: every graded bialgebra is Hopf (degree 0 part must be Hopf)
from: op:filtered_hopf_algebras_with_basis:FilteredHopfAlgebrasWithBasis.Connected.ParentMethods.antipode op:filtered_hopf_algebras_with_basis:FilteredHopfAlgebrasWithBasis.Connected.ParentMethods.antipode_on_basis op:graded_hopf_algebras_with_basis:GradedHopfAlgebrasWithBasis.Connected.ParentMethods.antipode_on_basis; Takeuchi, Milnor–Moore

### 076.structure-theorem-cocommutative
kind: theorem
statement: Over a field k of characteristic 0: a connected (conilpotent) cocommutative Hopf algebra H is U(P(H)) (Cartier–Milnor–Moore); if k is algebraically closed every cocommutative H is U(P(H))⋊k[G(H)].
as-functor: U:Lie_k≅conilpotent cocommutative Hopf algebras:P, an equivalence.
why: characteristic 0: in characteristic p, k[x]/(x^p) with x primitive is not an enveloping algebra; algebraically closed: ℝ^{C₃} is cocommutative with only one group-like
origin: native
compute: P(H) by linear algebra in each filtration degree
engines: none
formal: new from PBW and Bialgebra.IsPrimitiveElem (primitive elements)
needs: 076.primitive-lie-algebra 076.tensor-hopf-algebra 076.antipode-of-connected
test: H=ℚ[x] gives P=ℚx, U(P)=H ; not: every connected cocommutative Hopf algebra over ℤ is U(P(H)) (the divided power algebra Γ_ℤ(ℤ) has P=ℤγ₁ and is larger than ℤ[γ₁])
from: survey; Cartier, Milnor–Moore

### 076.integrals
kind: method
statement: A left integral in H is Λ with hΛ=ε(h)Λ. For H finitely generated projective over R the left integrals form an invertible R-module, S is bijective and, when that module is free, H is a Frobenius algebra. Over a field H is semisimple iff ε(Λ)≠0 for a left integral Λ (Maschke).
as-functor: left integrals: natural for isomorphisms; the modular character α: Λh=α(h)Λ.
why: finite: k[ℤ] has no nonzero integral; field: over ℤ the ring ℤ[C₂] is not semisimple although ε(Λ)=2≠0
origin: native
compute: linear system hΛ=ε(h)Λ on generators
engines: none
formal: new from HopfAlgebra and submodule kernels
needs: 076.antipode 025.kernel
test: for finite G, Λ=Σg and ε(Λ)=|G| ; not: ℂ[x] with x primitive has a nonzero integral
from: cat:finite_dimensional_hopf_algebras_with_basis:FiniteDimensionalHopfAlgebrasWithBasis; Larson–Sweedler, Pareigis

### 076.modules-monoidal
kind: functor
statement: For a bialgebra B, M⊗_RN is a B-module by b(m⊗n)=Σb₁m⊗b₂n and R by ε. For Hopf H with M finitely generated projective over R, M^∨ with (hf)(m)=f(S(h)m) is a left dual; Hom_R(M,N) has (hf)(m)=Σh₁f(S(h₂)m). For cocommutative B the swap is B-linear.
as-functor: Mod_B monoidal, U:Mod_B→Mod_R strict monoidal; symmetric if B is cocommutative; B-maps B→B' give monoidal restriction.
why: finitely generated projective M for the left dual: for M=R^{(ℕ)} no coevaluation exists
origin: native
compute: matrices of generators through Δ
engines: GAP: TensorProductOfAlgebraModules (https://github.com/gap-system/gap/blob/master/lib/algrep.gd)
formal: new from CoalgebraStruct.comul acting on TensorProduct
needs: 076.bialgebra 076.antipode 075.modules-over 025.tensor
test: for B=R[G] this is the diagonal action of 084 ; not: over a mere algebra A the tensor product M⊗_RN is an A-module naturally
from: survey

### 076.module-algebra-smash
kind: constructor
statement: A left H-module algebra A satisfies h(ab)=Σ(h₁a)(h₂b), h1=ε(h)1. The smash product A#H is A⊗H with (a#h)(b#k)=Σa(h₁b)#h₂k; Mod_{A#H} are A-modules in Mod_H. Invariants A^H={a:ha=ε(h)a} is a subalgebra. For H=R[G]: skew group algebra A⋊G.
as-functor: (H-module algebras)→Ass_R; A→A#H←H.
why: none
origin: native
compute: direct formula
engines: none
formal: mathlib SkewMonoidAlgebra
needs: 076.modules-monoidal 075.tensor-product
test: ℂ⋊Gal(ℂ/ℝ)≅M₂(ℝ) ; not: A#H=A⊗H as algebras for nontrivial actions
from: survey; Montgomery

### 076.hopf-modules
kind: theorem
statement: A right Hopf module is a right H-module and comodule M with ρ(mh)=Σm₀h₁⊗m₁h₂. For every Hopf algebra H over R: M^{coH}⊗H→M, m⊗h↦mh, is an isomorphism, M^{coH}={m:ρm=m⊗1}; Mod_R≅Hopf modules.
as-functor: N↦N⊗H is an equivalence Mod_R→M_H^H with inverse coinvariants.
why: none
origin: native
compute: projection m↦Σm₀S(m₁)
engines: none
formal: new from Bialgebra comodules and antipode
needs: 076.antipode coalgebras-r.comodules
test: M=H gives H^{coH}=R ; not: the statement holds for bialgebras without antipode (B=R[t] with t group-like and M=tR[t] has M^{coB}=0)
from: survey; Sweedler, fundamental theorem

### 076.quasitriangular
kind: constructor
statement: (H,𝓡) with 𝓡∈(H⊗H)^×: 𝓡Δ(h)=Δ^{op}(h)𝓡, (Δ⊗1)𝓡=𝓡₁₃𝓡₂₃, (1⊗Δ)𝓡=𝓡₁₃𝓡₁₂. Then Mod_H is braided by m⊗n↦τ(𝓡(m⊗n)) and 𝓡₁₂𝓡₁₃𝓡₂₃=𝓡₂₃𝓡₁₃𝓡₁₂. For H finite projective the Drinfeld double D(H)=(H^∨)^{cop}⊗H has a canonical 𝓡=Σe_i⊗e^i.
as-functor: quasitriangular structures are chosen data; D on isomorphisms.
why: finite projective: the element Σe_i⊗e^i exists only then
origin: native
compute: verification is finite for finite free H; finding 𝓡 is a polynomial system
engines: Sage: R_matrix (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/quantum_groups/quantum_group_gap.py)
formal: new from 076.modules-monoidal and braided categories
needs: 076.modules-monoidal 076.dual
test: cocommutative H with 𝓡=1⊗1 ; not: 𝓡 is unique (ℂ[C₂] has two structures)
from: survey; Drinfeld

### 076.twist
kind: constructor
statement: For J∈(H⊗H)^× with (J⊗1)(Δ⊗1)J=(1⊗J)(1⊗Δ)J and (ε⊗1)J=1=(1⊗ε)J, Δ^J=JΔJ⁻¹ gives a bialgebra H^J with the same algebra and Mod_{H^J}≅Mod_H monoidally. Dually a 2-cocycle σ:H⊗H→R deforms the product.
as-functor: gauge equivalence: H↦H^J on pairs (H,J).
why: none
origin: native
compute: direct for given J
engines: none
formal: new from Bialgebra and units of the tensor square
needs: 076.modules-monoidal
test: J=1⊗1 gives H ; not: H^J≅H as Hopf algebras for all J
from: survey; Drinfeld twists
