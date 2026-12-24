# magmatic-algebras: not necessarily associative or unital algebras over a commutative ring R
objects: an R-module A with an R-bilinear map μ:A×A→A (equivalently a linear map A⊗_R A→A); no associativity, unit or commutativity
morphisms: R-linear maps f with f(ab)=f(a)f(b)
kind: both-none
paired-with: none; the version with a chosen module basis is algebras-with-basis (multiplication table)
equality: elements: equality in A; morphisms: on algebra generators; an identity such as associativity is decided on a finite spanning set after full linearization; isomorphism: separate problem with a witness
forgets-to: magmatic-algebras.forget-to-modules magmatic-algebras.multiplicative-magma magmatic-algebras.additive-magma
parallel-routes: Alg^{mag}_R→Mod_R→Set and Alg^{mag}_R→(mul)→Magma→Set: cell magmatic-algebras.underlying-set-cell (identities); the two magma structures: two functors magmatic-algebras.additive-magma magmatic-algebras.multiplicative-magma

### magmatic-algebras.from-bilinear-map
kind: constructor
statement: A pair (A,μ) with μ∈Bil_R(A,A;A)=Hom_R(A⊗A,A). The zero product gives the null algebra on every module.
as-functor: Mod_R→Alg^{mag}_R, A↦(A,0) is a fully faithful functor onto algebras with zero product; the general constructor is the fibre of magmatic-algebras.forget-to-modules over A.
why: none
origin: native
compute: for a finite presentation of A: μ is given on generators and must respect the relations
engines: GAP: NullAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Sage: FiniteDimensionalAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra.py)
formal: mathlib NonUnitalNonAssocSemiring, LinearMap.mul, TensorProduct.lift (the product of an algebra as a bilinear map) ; new for the algebra defined by a bilinear map
needs: 025.tensor 025.from-action
test: ℝ³ with the cross product: (e₁×e₂)×e₂=−e₁ and e₁×(e₂×e₂)=0 ; not: μ(ra,sb)=(r+s)μ(a,b)
from: cat:magmatic_algebras:MagmaticAlgebras; Mathlib/Algebra/Ring/Defs.lean

### magmatic-algebras.hom
kind: map
statement: Hom(A,B)={f∈Hom_R(A,B):f(ab)=f(a)f(b)}, closed under composition; not closed under addition. If X generates A as an algebra, f is determined by f|_X.
as-functor: Hom bifunctor to Set, subfunctor of Hom_R(U−,U−).
why: none
origin: native
compute: a linear f is checked on pairs from a module generating set
engines: GAP: AlgebraHomomorphismByImages, AlgebraGeneralMappingByImages (https://github.com/gap-system/gap/blob/master/lib/alghom.gd) ; Sage: FiniteDimensionalAlgebraMorphism, is_unitary (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra_morphism.py)
formal: mathlib NonUnitalAlgHom
needs: magmatic-algebras.from-bilinear-map
test: the zero map A→B is a morphism here ; not: the zero map between nonzero unital algebras preserves 1
from: survey; Mathlib/Algebra/Algebra/NonUnitalHom.lean

### magmatic-algebras.forget-to-modules
kind: functor
statement: U_mod:(A,μ)↦A; faithful, conservative, creates limits and filtered colimits. Left adjoint magmatic-algebras.free-on-module.
as-functor: Alg^{mag}_R→Mod_R.
why: none
origin: native
compute: identity on data
engines: none
formal: mathlib NonUnitalAlgHom (coercion to linear maps)
needs: magmatic-algebras.from-bilinear-map
test: U_mod(octonions over ℚ)≅ℚ⁸ ; not: U_mod is full
from: survey

### magmatic-algebras.multiplicative-magma
kind: functor
statement: mul:(A,μ)↦(|A|,μ), f↦f. This is the functor from which the name magmatic comes.
as-functor: Alg^{mag}_R→Magma (010.magma).
why: none
origin: native
compute: identity on data
engines: none
formal: new
needs: magmatic-algebras.from-bilinear-map 010.magma
test: for the cross product, e₁*e₂=e₃ ; not: mul(A) is associative for every A
from: survey

### magmatic-algebras.additive-magma
kind: functor
statement: add:(A,μ)↦(|A|,+), f↦f, factoring through magmatic-algebras.forget-to-modules. No natural isomorphism add≅mul exists: 0 is absorbing for μ and neutral for +.
as-functor: Alg^{mag}_R→Mod_R→Ab→Magma.
why: none
origin: derived magmatic-algebras.forget-to-modules 025.forget-to-abelian-groups
compute: identity on data
engines: none
formal: mathlib NonUnitalNonAssocSemiring (its additive monoid)
needs: magmatic-algebras.forget-to-modules 025.forget-to-abelian-groups
test: for the cross product add gives e₁*e₂=e₁+e₂ ; not: add and mul may be identified on the null algebra (there mul is constant 0)
from: survey

### magmatic-algebras.underlying-set-cell
kind: cell
statement: Both routes |A| through Mod_R and through mul or add are equal with identity components; pastings agree.
as-functor: invertible 2-cells in Fun(Alg^{mag}_R,Set).
why: none
origin: native
compute: identity
engines: none
formal: new from the carrier of the bundled structure
needs: magmatic-algebras.forget-to-modules magmatic-algebras.multiplicative-magma magmatic-algebras.additive-magma
test: the element e₁+e₂ is the same by every route ; not: the cell may be negation without changing results
from: survey

### magmatic-algebras.associative-inclusion
kind: functor
statement: Associative unital algebras 075 → associative nonunital algebras → magmatic algebras: the first forgets the condition f(1)=1, the second is a full inclusion. The second is reflective with reflector A↦A/((ab)c−a(bc)), the ideal generated by associators.
as-functor: Ass_R→Ass^{nu}_R→Alg^{mag}_R; reflector left adjoint to the full inclusion.
why: none
origin: native
compute: associativity on a finite module spanning set: finitely many triples; reflector by generated ideal
engines: Sage: is_associative, is_unitary (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra.py) ; GAP: IsAssociative (https://github.com/gap-system/gap/blob/master/lib/algebra.gi)
formal: mathlib AlgHom.toNonUnitalAlgHom, NonUnitalAlgHom, NonUnitalRing, associator_eq_zero_iff_associative ; new for the reflector (quotient by TwoSidedIdeal.span of the associators)
needs: magmatic-algebras.hom 075.hom magmatic-algebras.quotient
test: 2ℤ is associative and nonunital ; not: 075→Alg^{mag} is full (the zero map is a magmatic morphism)
from: cat:associative_algebras:AssociativeAlgebras; Mathlib/Algebra/Ring/Defs.lean

### magmatic-algebras.unital-algebras
kind: functor
statement: A unit is 1∈A with 1a=a=a1; it is unique when it exists. Unital algebras with unital maps form a non-full subcategory; existence of a unit is a property, preservation of it is a condition on maps. Structure map R→A, r↦r1, is multiplicative with central-nucleus image.
as-functor: Alg^{un}_R→Alg^{mag}_R, forgetting f(1)=1; left adjoint magmatic-algebras.unitization.
why: none
origin: native
compute: finite free A: solve the linear system xe_i=e_i=e_ix
engines: Sage: one, is_unitary (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra.py) ; GAP: IdentityFromSCTable (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: find_one (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/StructureConstantAlgebra.jl)
formal: mathlib NonAssocSemiring, IsUnital.toNonAssocSemiring, NonAssocSemiring.toNonUnitalNonAssocSemiring_injective (unital structure and uniqueness of the unit) ; new for the map R → A with values in the centre
needs: magmatic-algebras.hom magmatic-algebras.nucleus-center
test: the null algebra on R≠0 has no unit ; not: a one-sided unit is a unit (in the span of E₁₁,E₁₂ the element E₁₁ is only a left unit)
from: cat:unital_algebras:UnitalAlgebras op:unital_algebras:UnitalAlgebras.WithBasis.ParentMethods.one; Mathlib/Algebra/Ring/Defs.lean

### magmatic-algebras.unitization
kind: functor
statement: A⁺=R⊕A with (r,a)(s,b)=(rs,rb+sa+ab) and unit (1,0); every magmatic map A→B to a unital B extends uniquely to a unital map A⁺→B. If A already has unit e, A⁺≅R×A by (r,a)↦(r,re+a).
as-functor: Alg^{mag}_R→Alg^{un}_R, left adjoint to the forgetful functor; preserves associativity and commutativity.
why: none
origin: native
compute: direct formula
engines: none
formal: mathlib Unitization, Unitization.instNonAssocRing, Unitization.lift (the unital algebra for every A; the universal property for associative A and target) ; new for the universal property in the nonassociative case and A⁺ ≅ R×A for unital A
needs: magmatic-algebras.unital-algebras 025.direct-sum
test: (xℚ[x])⁺≅ℚ[x] ; not: A⁺≅A when A is unital
from: survey; Mathlib/Algebra/Algebra/Unitization.lean

### magmatic-algebras.free-on-set
kind: universal
statement: For any set S the free magmatic algebra R{S} has every function S→|A| extend uniquely to a morphism. As a module it is free on 010.free-magma(S), the binary-bracketed words of length ≥1; product of basis elements is the product in the free magma.
as-functor: Set→Alg^{mag}_R left adjoint to |−|; composite of 010.free-magma with the magma algebra functor; quotients by associators and by commutators give nonunital R⟨S⟩ and R[S].
why: none
origin: native
compute: finite sums of bracketed words; decidable equality when R and S have it
engines: GAP: FreeAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib FreeNonUnitalNonAssocAlgebra.lift
needs: magmatic-algebras.multiplicative-magma 010.free-magma 025.free
test: with S={x} there are 2 basis words of length 3, (xx)x and x(xx), and Catalan(n−1) of length n ; not: (xx)x=x(xx) in R{x}
from: survey; Mathlib/Algebra/FreeNonUnitalNonAssocAlgebra.lean

### magmatic-algebras.free-on-module
kind: functor
statement: M↦⊕_{n≥1}⊕_{b∈Br_n}M^{⊗n}, Br_n the set of binary bracketings of n letters, is left adjoint to U_mod; for M=025.free(S) it is magmatic-algebras.free-on-set.
as-functor: Mod_R→Alg^{mag}_R, f↦⊕f^{⊗n}.
why: none
origin: native
compute: generators and relations of M
engines: none
formal: new from 025.tensor, 025.direct-sum and planar binary trees (mathlib BinaryTree.treesOfNumNodesEq)
needs: magmatic-algebras.forget-to-modules 025.tensor 025.direct-sum magmatic-algebras.free-on-set
test: degree 2 part of the free algebra on ℤ/2 is ℤ/2 ; not: degree 3 part is M^{⊗3} (it is M^{⊗3}⊕M^{⊗3})
from: survey

### magmatic-algebras.magma-algebra
kind: universal
statement: For ANY magma M (not assumed associative, commutative, unital or finite) R[M]=025.free(|M|) with [m][n]=[mn]: algebra maps R[M]→A correspond to magma maps M→(A,·). For R≠0: R[M] is associative iff M is a semigroup, commutative iff M is, and [e] is a unit iff e is a unit of M. Additively written monoids give the same algebra with [m][n]=[m+n].
as-functor: Magma→MagAlg_R, left adjoint to magmatic-algebras.multiplicative-magma; restricts to semigroups, commutative magmas, and to monoids and unital maps (076.monoid-algebra). A generating set of M gives algebra generators of R[M].
why: finite support as in 025.free; no finiteness of M
origin: derived magmatic-algebras.multiplicative-magma 025.free
compute: product by the multiplication of M on supports; R[M] is a field for a monoid M iff R is a field and M trivial
engines: Sage: Magmas.Algebras (https://github.com/sagemath/sage/blob/develop/src/sage/categories/magmas.py) ; Sage: product_on_basis, algebra_generators (https://github.com/sagemath/sage/blob/develop/src/sage/categories/semigroups.py)
formal: mathlib MonoidAlgebra.liftMagma (universal property) ; new for the criteria for associativity, commutativity and the unit of R[M]
needs: magmatic-algebras.multiplicative-magma 010.magma 025.free
test: M={0,1} under max: R[M]≅R×R ; not: R[M] is unital for every semigroup M (left zero semigroup of 2 elements)
from: cat:additive_magmas:AdditiveMagmas.AdditiveCommutative.Algebras cat:additive_magmas:AdditiveMagmas.AdditiveUnital.Algebras cat:additive_magmas:AdditiveMagmas.AdditiveUnital.Algebras.ParentMethods cat:additive_magmas:AdditiveMagmas.Algebras cat:additive_magmas:AdditiveMagmas.Algebras.ParentMethods cat:magmas:Magmas.Algebras cat:magmas:Magmas.Algebras.ParentMethods cat:magmas:Magmas.Commutative.Algebras cat:magmas:Magmas.Unital.Algebras survey; groups coverage rows for Magmas.Algebras, Semigroups.Algebras, AdditiveMagmas.Algebras

### magmatic-algebras.generated-subalgebra
kind: constructor
statement: For X⊆A the subalgebra ⟨X⟩ is the smallest submodule containing X and closed under μ, the image of R{X}→A. X is a family of algebra generators if ⟨X⟩=A; a module generating set, in particular a basis, always is one.
as-functor: Sub(−):Alg^{mag}_R→Lattices, image ⊣ preimage.
why: none
origin: native
compute: finite over a field: close the span under products, at most dim A steps
engines: GAP: Subalgebra, GeneratorsOfAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Sage: subalgebra (https://github.com/sagemath/sage/blob/develop/src/sage/categories/finite_dimensional_algebras_with_basis.py)
formal: mathlib NonUnitalAlgebra.adjoin
needs: magmatic-algebras.hom magmatic-algebras.free-on-set 028.submodule
test: e₁,e₂ generate (ℝ³,×) ; not: the submodule spanned by X is always a subalgebra
from: op:magmatic_algebras:MagmaticAlgebras.ParentMethods.algebra_generators op:magmatic_algebras:MagmaticAlgebras.WithBasis.ParentMethods.algebra_generators; Mathlib/Algebra/Algebra/NonUnitalSubalgebra.lean

### magmatic-algebras.quotient
kind: universal
statement: An ideal is a submodule I with AI+IA⊆I. A/I has a unique product making the projection a morphism, and is universal among morphisms killing I. Kernels are ideals; morphisms factor A↠A/ker f≅im f↪B. The ideal generated by X is the union of iterated multiples.
as-functor: ideals: contravariant by preimage; A↦A/I functorial on pairs.
why: none
origin: native
compute: finite over a field: linear algebra closing X under left and right multiplications
engines: Sage: ideal, quotient_map, maximal_ideals (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra.py) ; GAP: TwoSidedIdealByGenerators (https://github.com/gap-system/gap/blob/master/lib/ideal.gd)
formal: new from RingCon and Submodule.hasQuotient
needs: magmatic-algebras.hom 025.quotient
test: sl₂ under the bracket over ℚ has only the ideals 0 and itself ; not: every subalgebra is an ideal
from: survey

### magmatic-algebras.product
kind: universal
statement: ΠA_i componentwise for any family, with projections; equalizers are subalgebras {f=g}; terminal object 0, which is also initial here, so the category is pointed.
as-functor: limits, created by U_mod.
why: none
origin: native
compute: componentwise
engines: GAP: DirectSumOfAlgebras (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: mathlib NonUnitalAlgHom.prodEquiv, Pi.nonUnitalNonAssocSemiring, NonUnitalAlgHom.equalizer (binary products with the universal property, the algebra ΠA_i, equalizers) ; new for the universal property of infinite products
needs: magmatic-algebras.forget-to-modules 025.product
test: A→A×B, a↦(a,0) is a morphism of magmatic algebras ; not: A×B is the coproduct
from: cat:unital_algebras:UnitalAlgebras.CartesianProducts

### magmatic-algebras.tensor-with-commutative
kind: functor
statement: For magmatic A,B: A⊗_R B with (a⊗b)(a'⊗b')=aa'⊗bb'. With B commutative associative unital this is extension of scalars along R→B and preserves every multilinear identity of A.
as-functor: symmetric monoidal structure on Alg^{mag}_R, unit R.
why: none
origin: native
compute: multiply structure constants
engines: none
formal: mathlib Algebra.TensorProduct.instMul
needs: 025.tensor magmatic-algebras.from-bilinear-map
test: sl₂(ℤ)⊗ℚ is sl₂(ℚ) ; not: the tensor product of two Lie algebras satisfies the Lie identities (the product of two antisymmetric products is symmetric)
from: survey; Mathlib/RingTheory/TensorProduct/Basic.lean

### magmatic-algebras.opposite
kind: functor
statement: A^op with a·^op b=ba; (−)^op is an involution. A commutative means id:A→A^op is a morphism.
as-functor: Alg^{mag}_R→Alg^{mag}_R.
why: none
origin: native
compute: transpose the multiplication table
engines: none
formal: mathlib MulOpposite
needs: magmatic-algebras.hom
test: (ℝ³,×)^op≅(ℝ³,×) by x↦−x ; not: A^op=A for all A
from: op:finite_dimensional_algebras_with_basis:FiniteDimensionalAlgebrasWithBasis.ParentMethods.is_commutative

### magmatic-algebras.associator-commutator
kind: method
statement: (a,b,c)=(ab)c−a(bc) trilinear and [a,b]=ab−ba bilinear. A is associative (commutative) iff the associator (commutator) vanishes. In every A: (ab,c,d)−(a,bc,d)+(a,b,cd)=a(b,c,d)+(a,b,c)d.
as-functor: natural transformations A^{⊗3}→A and A^{⊗2}→A of functors Alg^{mag}_R→Mod_R.
why: none
origin: native
compute: on generators of the module A
engines: none
formal: mathlib associator, AddMonoidHom.associator, associator_eq_zero_iff_associative, associator_cocycle
needs: magmatic-algebras.from-bilinear-map
test: cross product: (e₁,e₂,e₂)=−e₁ ; not: the associator is alternating in every algebra
from: survey; Mathlib/Algebra/Ring/Associator.lean

### magmatic-algebras.nucleus-center
kind: method
statement: Nucleus N(A)={n:(n,A,A)=(A,n,A)=(A,A,n)=0}, an associative subalgebra; center Z(A)={z∈N(A):[z,A]=0}. For unital A, R·1⊆Z(A).
as-functor: functorial for surjective morphisms, not for all.
why: none
origin: native
compute: kernels of linear maps built from the table
engines: none
formal: mathlib NonUnitalSubalgebra.center, IsMulCentral (the centre) ; new for the nucleus
needs: magmatic-algebras.associator-commutator 025.kernel
test: the nucleus and the center of the octonions over ℝ are ℝ ; not: every element commuting with A lies in the nucleus
from: survey

### magmatic-algebras.multiplication-algebra
kind: functor
statement: M(A)⊆End_R(A) is the unital associative subalgebra generated by all left and right multiplications L_a, R_a. Ideals of A are the M(A)-submodules of A; the centroid is End_{M(A)}(A).
as-functor: for surjective morphisms A→B gives M(A)→M(B).
why: none
origin: native
compute: finite free A: close matrices L_{e_i}, R_{e_i} under products
engines: GAP: AdjointBasis (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; GAP: AdjointAssociativeAlgebra (https://github.com/gap-system/gap/blob/master/lib/alglie.gd)
formal: mathlib LinearMap.mulLeft, LinearMap.mulRight, Algebra.adjoin, CentroidHom (multiplications, generated subalgebra, the centroid of the ring) ; new for the ideals as M(A)-submodules and the R-linear centroid
needs: magmatic-algebras.quotient 075.endomorphism-algebra 075.subalgebra
test: for M_n(k), M(A)=End_k(A) of dimension n⁴ ; not: L:A→End(A) is multiplicative for nonassociative A
from: survey

### magmatic-algebras.derivations
kind: method
statement: Der_R(A)={D∈End_R(A):D(ab)=D(a)b+aD(b)}, a Lie subalgebra of End_R(A) under commutators. For A associative, a↦[a,−] maps A to inner derivations; for a Lie algebra D=ad. Der_R(A,N) is defined likewise for a bimodule N.
as-functor: for isomorphisms: Core(Alg^{mag}_R)→Lie_R.
why: none
origin: native
compute: finite free A: linear system in the entries of D
engines: Sage: derivations_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/magmatic_algebras.py) ; GAP: Derivations (https://github.com/gap-system/gap/blob/master/lib/alglie.gd)
formal: mathlib Derivation, LieDerivation
needs: magmatic-algebras.from-bilinear-map 025.kernel
test: Der of the octonions over ℝ has dimension 14 and Der_ℚ(M₂(ℚ)) dimension 3 ; not: a product DE of derivations is a derivation
from: op:magmatic_algebras:MagmaticAlgebras.WithBasis.FiniteDimensional.ParentMethods.derivations_basis

### magmatic-algebras.is-alternative
kind: decision
statement: A is alternative if (a,a,b)=0=(b,a,a) for all a,b; equivalently the associator is alternating. Then any two elements generate an associative subalgebra (Artin). Linearized identities: (a,c,b)+(c,a,b)=0 and (b,a,c)+(b,c,a)=0.
as-functor: full subcategory, closed under subalgebras, quotients, products and scalar extension.
why: none
origin: native
compute: finitely generated module A: check (e_i,e_i,e_k) and the linearized identities on generators
engines: none
formal: new predicate on NonUnitalNonAssocRing using associators
needs: magmatic-algebras.associator-commutator
test: the octonions are alternative ; not: the sedenions are alternative
from: survey; Schafer

### magmatic-algebras.composition-algebra
kind: constructor
statement: Over a field k, a composition algebra is a unital A with a nondegenerate quadratic form n satisfying n(ab)=n(a)n(b). Then dim A∈{1,2,4,8}, A is alternative with standard involution ā=n(a,1)1−a, aā=n(a)1, and A is determined up to isomorphism by the isometry class of n.
as-functor: morphisms: unital algebra maps, which preserve n; forget to quadratic spaces is conservative.
why: nondegenerate: a null extension k⊕V with n(r,v)=r² is multiplicative in every dimension; dimension 1 requires characteristic ≠2, since the form x² has zero polar form in characteristic 2
origin: native
compute: from structure constants over a decidable field
engines: none
formal: new from QuadraticForm and unital magmatic algebras
needs: magmatic-algebras.is-alternative magmatic-algebras.unital-algebras 075.involution
test: n on Hamilton quaternions is x₀²+x₁²+x₂²+x₃² ; not: a composition algebra of dimension 16 exists
from: survey; Hurwitz, Springer–Veldkamp

### magmatic-algebras.cayley-dickson
kind: functor
statement: For a unital algebra A with standard involution and γ∈R, CD(A,γ)=A⊕Aℓ with (a+bℓ)(c+dℓ)=(ac+γd̄b)+(da+bc̄)ℓ and (a+bℓ)‾=ā−bℓ, n(a+bℓ)=n(a)−γn(b). CD(A,γ) is associative iff A is associative and commutative; alternative iff A is associative.
as-functor: on algebras with involution, functorial in involution-preserving maps.
why: none
origin: native
compute: direct formula
engines: Sage: OctonionAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/octonion_algebra.pyx) ; GAP: OctaveAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: new iterating a pair construction; the case A=quadratic algebra compares with Quaternion
needs: 075.involution magmatic-algebras.unital-algebras
test: CD(ℝ,−1)=ℂ, CD(ℂ,−1)=ℍ ; not: CD(ℍ,−1) is associative
from: survey; Cayley–Dickson

### magmatic-algebras.octonions
kind: constructor
statement: For a,b,c∈R the octonion algebra O(a,b,c)=CD(quaternion algebra (a,b),c), free of rank 8 with basis 1,i,j,k,ℓ,iℓ,jℓ,kℓ; conjugation x̄, norm n(x)=xx̄∈R multiplicative, real part (x+x̄)/2 when 2∈R^×; x is invertible iff n(x)∈R^×, with x⁻¹=n(x)⁻¹x̄. Over a field of characteristic ≠2, O is division iff n is anisotropic.
as-functor: the norm form is natural for isomorphisms; three-parameter family as a map R³→objects.
why: characteristic ≠2 for the diagonal basis i²=a: in characteristic 2 this norm form is degenerate; real part needs 1/2
origin: native
compute: all operations by structure constants
engines: Sage: OctonionAlgebra, conjugate, norm, real_part, imag_part, is_unit, quadratic_form (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/octonion_algebra.pyx) ; GAP: OctaveAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd)
formal: lean-categories LeanCategories.Algebra.SplitOctonionData, LeanCategories.Algebra.SplitOctonionData.mul (split octonions as vector matrices, definitions) ; new for the general O(a,b,c) from cayley-dickson over Mathlib Quaternion
needs: magmatic-algebras.cayley-dickson magmatic-algebras.composition-algebra quaternion-algebras.from-parameters
test: O(−1,−1,−1) over ℝ is a division algebra with norm the sum of 8 squares ; not: O over ℂ is a division algebra
from: cap:algebras.octonion

### magmatic-algebras.jordan-algebra
kind: constructor
statement: A (linear) Jordan algebra over R with 2∈R^× is commutative with (a²b)a=a²(ba). For an associative A, A⁺ is A with a∘b=(ab+ba)/2. The symmetric elements of an involution are a subalgebra H(A,σ)⊆A⁺. J is special if it embeds in some A⁺, else exceptional.
as-functor: (−)⁺:Ass_R→Jord_R, with left adjoint the special universal envelope T(J)/(a⊗b+b⊗a−2a∘b, 1_J−1) for unital J.
why: 2 invertible: the product ab+ba over ℤ/2 forgets squares, the quadratic operators U_a x=axa replace it there
origin: native
compute: table identities on linearizations over a finite spanning set
engines: Sage: JordanAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/jordan_algebra.py)
formal: mathlib IsCommJordan, SymAlg, SymAlg.instIsCommJordan (commutative Jordan algebras and the symmetrized product) ; new for H(A,σ) and special and exceptional algebras
needs: magmatic-algebras.from-bilinear-map 075.hom
test: E₁₁∘E₁₂=E₁₂/2 in M₂(ℚ)⁺ ; not: A⁺ is associative for every A
from: survey; Mathlib/Algebra/Jordan/Basic.lean

### magmatic-algebras.jordan-of-form
kind: constructor
statement: For a symmetric bilinear form (V,B) over R∋1/2, J(V,B)=R⊕V with (r+v)∘(s+w)=(rs+B(v,w))+(rw+sv). It is special, embedding in Cl(V,Q)⁺ with Q(v)=B(v,v). The exceptional algebra H₃(O) of 3×3 hermitian octonion matrices has dimension 27 over a field.
as-functor: (V,B)↦J(V,B) on isometries into unital Jordan algebras.
why: 1/2 as in magmatic-algebras.jordan-algebra
origin: native
compute: direct formula
engines: Sage: JordanAlgebraSymmetricBilinear, ExceptionalJordanAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/jordan_algebra.py)
formal: new from the Clifford algebra embedding and symmetrized product
needs: magmatic-algebras.jordan-algebra 075.clifford-algebra magmatic-algebras.octonions
test: in J(V,B) with B(v,v)=1, v∘v=1 ; not: H₃(O) is special
from: survey; Albert

### magmatic-algebras.zinbiel-algebra
kind: constructor
statement: A (left) Zinbiel algebra satisfies (a∘b)∘c=a∘(b∘c+c∘b); its symmetrization a∘b+b∘a is commutative and associative. The free one on S has basis the nonempty words, with half-shuffle a₁u∘v=a₁(u⧢v), and symmetrizes to the nonunital shuffle algebra.
as-functor: Zinb_R→nonunital commutative algebras, a∘b↦a∘b+b∘a; free functor Set→Zinb_R.
why: none
origin: native
compute: words, half-shuffles; finite sums
engines: Sage: FreeZinbielAlgebra, product_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/free_zinbiel_algebra.py)
formal: new from nonempty words and shuffles
needs: magmatic-algebras.from-bilinear-map magmatic-algebras.free-on-set 012.free-monoid
test: x∘(y)=xy, symmetrized x⧢y=xy+yx ; not: the half-shuffle is associative
from: survey; Loday

### magmatic-algebras.simple-solvable-radical
kind: decision
statement: A is simple if AA≠0 and its only ideals are 0 and A. Solvable: A^{(0)}=A, A^{(n+1)}=A^{(n)}A^{(n)} reaches 0. Nilpotent: all products of some length vanish. A finite dimensional algebra over a field has a largest solvable ideal.
as-functor: A↦A^{(n)} is a functor to subalgebras: f(A^{(n)})⊆B^{(n)} for every algebra map f:A→B, with equality for surjective f. Simplicity and the radical are invariant under isomorphisms only.
why: finite dimension over a field: in infinite dimension the sum of solvable ideals need not be solvable
origin: native
compute: linear algebra on the table; simplicity through magmatic-algebras.multiplication-algebra and the MeatAxe
engines: GAP: IsSimpleAlgebra (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: is_simple (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/AbsAlgAss.jl)
formal: mathlib IsSimpleRing (only ideals 0 and A, for nonassociative rings, without the condition AA≠0), LieAlgebra.IsSolvable, LieAlgebra.radical (Lie case) ; new for solvable and nilpotent nonassociative algebras and the largest solvable ideal
needs: magmatic-algebras.quotient magmatic-algebras.multiplication-algebra
test: k×k has the ideal k×0 ; not: the null algebra k is simple
from: survey
