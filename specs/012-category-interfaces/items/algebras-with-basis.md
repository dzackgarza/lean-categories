# algebras-with-basis: algebras with a chosen module basis (structure constants)
objects: (A,I,b): an R-module A, a set I (any cardinality), a family b:I→A that is an R-basis of A, and an R-bilinear product on A; variants: unital, associative unital, commutative. Equivalently (I,c) with c:I×I→025.free(I), b_ib_j=Σ_k c_{ij}^k b_k, for each (i,j) a finite sum
morphisms: algebra homomorphisms, with no condition on bases (the basis is data for computing); the wide subcategory of maps with f(b_i)∈{b'_j}, and the one of maps sending b_i to unit multiples of basis elements, are named separately
kind: chosen
paired-with: 075-associative-unital-algebras with "U_mod(A) is a free module" as existence; the functor is algebras-with-basis.forget-to-algebras
equality: elements: equality of coordinate functions, decidable when R and I have decidable equality; morphisms: on b; isomorphism: separate; equality of the based objects includes equality of the tables
forgets-to: algebras-with-basis.forget-to-algebras algebras-with-basis.forget-to-based-modules
parallel-routes: AWB→Ass_R→Mod_R and AWB→BasedMod_R→Mod_R: cell algebras-with-basis.module-cell (identities)

### algebras-with-basis.from-structure-constants
kind: constructor
statement: A function c:I×I→R^{(I)} gives a magmatic algebra on R^{(I)} with b_ib_j=c_{ij}. It is associative iff Σ_l c_{ij}^l c_{lk}^m=Σ_l c_{jk}^l c_{il}^m for all i,j,k,m; commutative iff c_{ij}=c_{ji}. No finiteness of I is needed: each product is a finite sum.
as-functor: equivalence between pairs (I,c) with algebra maps and based algebras; bijections σ:I→I' with matching tables are the strict isomorphisms.
why: c takes values in finitely supported functions, so that b_ib_j is a linear combination
origin: native
compute: product of two elements is finite; associativity is a finite check for finite I, a statement over I otherwise
engines: GAP: AlgebraByStructureConstants, EmptySCTable, SetEntrySCTable (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Sage: FiniteDimensionalAlgebra, is_associative (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra.py) ; Hecke: structure_constant_algebra (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/StructureConstantAlgebra.jl)
formal: new on Finsupp from Finsupp.linearCombination and bilinear extension
needs: 025.free 001.finitely-supported-functions magmatic-algebras.from-bilinear-map
test: c: b₁b₁=b₁, b₁b₂=b₂b₁=b₂, b₂b₂=−b₁ over ℝ gives ℂ ; not: every table on a finite set is associative
from: m:based:one_basis m:based:product_on_basis op:additive_magmas:AdditiveMagmas.AdditiveUnital.Algebras.ParentMethods.one_basis op:additive_magmas:AdditiveMagmas.Algebras.ParentMethods.product_on_basis op:additive_semigroups:AdditiveSemigroups.Algebras.ParentMethods.product_on_basis op:monoids:Monoids.Algebras.ParentMethods.one_basis op:semigroups:Semigroups.Algebras.ParentMethods.product_on_basis cat:magmatic_algebras:MagmaticAlgebras.WithBasis cat:magmatic_algebras:MagmaticAlgebras.WithBasis.FiniteDimensional op:magmatic_algebras:MagmaticAlgebras.WithBasis.ParentMethods.product_on_basis op:magmatic_algebras:MagmaticAlgebras.WithBasis.ParentMethods.product cap:algebras.finite-dimensional

### algebras-with-basis.forget-to-algebras
kind: functor
statement: (A,I,b)↦A in 075 (or in magmatic algebras for a nonassociative product); fully faithful with the chosen morphisms, essentially surjective onto algebras whose module is free.
as-functor: AWB_R→Ass_R; a functor in the other direction requires a choice of basis (over a field, the axiom of choice).
why: none
origin: native
compute: identity on data
engines: none
formal: new functor (the data Module.Basis on an algebra exists in Mathlib, the category and the functor do not)
needs: algebras-with-basis.from-structure-constants 075.hom 054.basis
test: M₂(ℤ) with the matrix units ; not: every algebra over ℤ has a module basis (ℤ/2 has none)
from: cat:algebras_with_basis:AlgebrasWithBasis cat:unital_algebras:UnitalAlgebras.WithBasis; Mathlib/LinearAlgebra/Basis/Defs.lean

### algebras-with-basis.forget-to-based-modules
kind: functor
statement: (A,I,b)↦(A,I,b) as a module with chosen basis; coordinates, support, leading terms for an order on I, matrices of linear maps all come from that category.
as-functor: AWB_R→BasedMod_R (054-type category with linear maps).
why: none
origin: native
compute: identity on data
engines: Sage: CombinatorialFreeModule (https://github.com/sagemath/sage/blob/develop/src/sage/combinat/free_module.py)
formal: mathlib Module.Basis.repr (coordinates), Module.Basis.constr, LinearMap.toMatrix ; new for the functor
needs: algebras-with-basis.from-structure-constants 054.basis 056.coordinates
test: coordinates of (1+i)² in (1,i) are (0,2) ; not: a based algebra map preserves supports
from: cat:algebras_with_basis:AlgebrasWithBasis; Mathlib/LinearAlgebra/Basis/Defs.lean

### algebras-with-basis.module-cell
kind: cell
statement: The two composites AWB→Mod_R through algebras and through based modules are equal, with identity components.
as-functor: natural isomorphism with identity components.
why: none
origin: native
compute: identity
engines: none
formal: new from Module.Basis on the module underlying an algebra
needs: algebras-with-basis.forget-to-algebras algebras-with-basis.forget-to-based-modules 075.forget-to-modules
test: rank of ℂ over ℝ is 2 by both routes ; not: the cell permutes the basis
from: survey

### algebras-with-basis.unit-coordinates
kind: method
statement: If the product is unital, 1=Σu_ib_i is determined by c: Σ_iu_ic_{ij}=b_j=Σ_iu_ic_{ji}. When 1=b_{i₀}, i₀ is the unit index and R→A is r↦r·b_{i₀}. Uniqueness of 1 makes this a method, not extra data.
as-functor: the unit is a natural element: a map R→U_mod(A) natural in unital maps.
why: none
origin: native
compute: finite I: linear system; infinite I: 1 has finite support, found by the data or by enumeration
engines: GAP: IdentityFromSCTable (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Hecke: find_one (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/StructureConstantAlgebra.jl) ; Sage: one_basis, one_from_one_basis, from_base_ring (https://github.com/sagemath/sage/blob/develop/src/sage/categories/unital_algebras.py)
formal: new from Module.Basis.repr applied to 1 and Module.Basis.ext_elem
needs: algebras-with-basis.from-structure-constants 056.coordinates
test: for matrix units 1=E₁₁+E₂₂, not a basis element ; not: 1 is always a basis element
from: op:unital_algebras:UnitalAlgebras.WithBasis.ParentMethods.one_basis op:unital_algebras:UnitalAlgebras.WithBasis.ParentMethods.one op:unital_algebras:UnitalAlgebras.WithBasis.ParentMethods.one_from_one_basis op:unital_algebras:UnitalAlgebras.WithBasis.ParentMethods.from_base_ring op:unital_algebras:UnitalAlgebras.WithBasis.ParentMethods.from_base_ring_from_one_basis op:algebras_with_basis:AlgebrasWithBasis.CartesianProducts.ParentMethods.one

### algebras-with-basis.change-of-basis
kind: comparison
statement: For two bases b, b' of A with b'_j=Σ_iP_{ij}b_i, the identity of A is an isomorphism (A,I,b)→(A,I',b') and c' is c transported: c'(j,k)=P⁻¹(Σ P_{ij}P_{lk}c_{il}). Different realizations of one algebra are such pairs, and product, coproduct, unit computed in either agree.
as-functor: the fibre of algebras-with-basis.forget-to-algebras over A is a contractible groupoid when nonempty.
why: none
origin: native
compute: conjugation by P; P triangular for an order on I inverts recursively
engines: GAP: StructureConstantsTable (https://github.com/gap-system/gap/blob/master/lib/basis.gd)
formal: mathlib Module.Basis.toMatrix, Module.Basis.reindex ; new for the transported structure constants
needs: algebras-with-basis.forget-to-algebras matrices-r.matrix
test: ℚ[C₂]: from (1,g) to ((1+g)/2,(1−g)/2) the table becomes diagonal ; not: isomorphic algebras have equal tables
from: op:magmatic_algebras:MagmaticAlgebras.WithBasis.FiniteDimensional.ParentMethods.to_finite_dimensional_algebra; realizations

### algebras-with-basis.map-from-basis
kind: map
statement: A linear map given by images a_i=f(b_i) is an algebra map iff f(b_ib_j)=a_ia_j for all i,j and Σu_ia_i=1. For A,B with finite bases f is a matrix together with this condition.
as-functor: Hom(A,B)⊆B^I equalizer of the two maps to B^{I×I}×B.
why: finite bases only for writing f as a finite matrix
origin: derived algebras-with-basis.forget-to-algebras 025.free-forgetful-adjunction
compute: finite check when I is finite
engines: Sage: FiniteDimensionalAlgebraMorphism, matrix (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra_morphism.py) ; GAP: AlgebraWithOneHomomorphismByImages (https://github.com/gap-system/gap/blob/master/lib/alghom.gd)
formal: mathlib Module.Basis.constr (the linear map), AlgHom.ofLinearMap (algebra map from f 1 = 1 and multiplicativity for all elements) ; new for testing multiplicativity on basis elements only
needs: algebras-with-basis.from-structure-constants 075.hom 025.free-forgetful-adjunction
test: ℂ→M₂(ℝ), 1↦I, i↦[[0,−1],[1,0]] ; not: i↦[[0,1],[1,0]] defines an algebra map (its square is +I)
from: survey; Mathlib/Algebra/Algebra/Hom.lean

### algebras-with-basis.product-basis
kind: comparison
statement: The basis of A×B is the disjoint union I⊔J, with b_ib'_j=0 for i∈I, j∈J; for a family (A_k)_{k∈K} of nonzero algebras this is a basis of ⊕A_k, equal to ΠA_k iff K is finite.
as-functor: the product functor lifted to based algebras for finite K.
why: finite K: Πℤ over ℕ is not a free ℤ-module; the unit (1)_k is missing from the direct sum
origin: native
compute: block-diagonal tables
engines: Hecke: direct_product (https://github.com/thofma/Hecke.jl/blob/master/src/AlgAss/StructureConstantAlgebra.jl) ; Sage: one_from_cartesian_product_of_one_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/algebras_with_basis.py)
formal: mathlib Module.Basis.prod, DFinsupp.basis (direct sums), Pi.basis (finite products) ; new for the product table
needs: algebras-with-basis.forget-to-algebras 075.product 001.coproduct
test: M₂×M₃ has basis of size 13 ; not: 1 of ℤ×ℤ is a basis element of the union basis
from: cat:algebras_with_basis:AlgebrasWithBasis.CartesianProducts op:algebras_with_basis:AlgebrasWithBasis.CartesianProducts.ParentMethods.one_from_cartesian_product_of_one_basis

### algebras-with-basis.tensor-basis
kind: comparison
statement: A⊗B has basis b_i⊗b'_j indexed by I×J, table c⊗c', unit index (i₀,j₀) when both units are basis elements.
as-functor: the tensor functor lifted to based algebras; associator and unitors are bijections of index sets.
why: none
origin: native
compute: product of tables
engines: Sage: product_on_basis, one_basis (https://github.com/sagemath/sage/blob/develop/src/sage/categories/algebras_with_basis.py)
formal: mathlib Module.Basis.tensorProduct ; new for the structure constants
needs: algebras-with-basis.forget-to-algebras 075.tensor-product 001.product
test: E_{ij}⊗E_{kl} gives the matrix units of M_{mn} ; not: every element of A⊗B is a pure tensor
from: cat:algebras_with_basis:AlgebrasWithBasis.TensorProducts op:algebras_with_basis:AlgebrasWithBasis.TensorProducts.ParentMethods.one_basis op:algebras_with_basis:AlgebrasWithBasis.TensorProducts.ParentMethods.product_on_basis

### algebras-with-basis.quotient-basis
kind: method
statement: Let I be well-ordered and N⊆A a two-sided ideal over a field. Then the b_i that are not leading terms of elements of N map to a basis of A/N, and every class has a unique normal form in their span.
as-functor: depends on the order; an operation on (A,I,b,≤,N).
why: field: for A=ℤ, N=2ℤ the leading coefficient 2 is not a unit and A/N is not free; well-order: reduction of leading terms must terminate
origin: native
compute: finite dimensional N: echelon form; in general through a Gröbner basis
engines: GAP: QuotientFromSCTable (https://github.com/gap-system/gap/blob/master/lib/algebra.gd) ; Sage: quotient_map (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/finite_dimensional_algebras/finite_dimensional_algebra.py)
formal: new from well-founded recursion on leading terms
needs: algebras-with-basis.forget-to-based-modules 075.quotient 009.linear-order
test: k[x]/(x²+1): normal words 1,x ; not: A/N is free over R for R=ℤ
from: survey

### algebras-with-basis.monoid-basis-algebras
kind: functor
statement: Associative R-algebras (R≠0) with a basis closed under multiplication are the semigroup algebras R[M] with basis the semigroup M; the basis contains 1 iff M is a monoid, and then this is the monoid algebra. With b_ib_j∈{0}∪{b_k} they are the contracted algebras R₀[M] of semigroups M with zero, with basis M∖{0}.
as-functor: Mon→AWB, M↦(R[M],M); it is an equivalence onto algebras with a multiplicative basis containing 1, with algebra maps sending basis elements to basis elements (R≠0).
why: 1 in the basis: truth, for the semilattice M={a,b,ab} the algebra R[M] has unit a+b−ab and M has none
origin: derived 076.monoid-algebra 025.free
compute: table of M
engines: GAP: FreeMagmaRing (https://github.com/gap-system/gap/blob/master/lib/mgmring.gd)
formal: mathlib MonoidAlgebra, MonoidAlgebra.lift ; new for the characterisation by a multiplicative basis and for contracted semigroup algebras
needs: algebras-with-basis.forget-to-algebras 076.monoid-algebra
test: M_n(R) with the matrix units is the contracted algebra of the semigroup {E_ij}∪{0} ; not: every based algebra has a multiplicative basis
from: survey

### algebras-with-basis.incidence-algebra
kind: constructor
statement: For a locally finite poset P, I(P,R)={f:{(x,y):x≤y}→R} with (fg)(x,z)=Σ_{x≤y≤z}f(x,y)g(y,z) and unit δ. The interval functions e_{xy} are a basis iff P has finitely many intervals. f is a unit iff f(x,x)∈R^× for all x.
as-functor: contravariant for convex full embeddings (restriction); for finite P it is the algebra of upper triangular matrices of shape P for a linear extension.
why: locally finite: the sum over [x,z] must be finite; finitely many intervals only for the basis statement: I(ℕ,R) is a product over infinitely many pairs
origin: native
compute: pointwise, finite sums; inverse by recursion on interval length
engines: Sage: IncidenceAlgebra, product_on_basis, is_unit, to_matrix (https://github.com/sagemath/sage/blob/develop/src/sage/combinat/posets/incidence_algebras.py)
formal: mathlib IncidenceAlgebra, IncidenceAlgebra.zeta_mul_mu (zeta and mu are inverse) ; new for the unit criterion and the basis
needs: 008.poset 008.interval 075.hom algebras-with-basis.from-structure-constants
test: for the chain 0<1, I(P,R) is the algebra of upper triangular 2×2 matrices ; not: I(P,R) is commutative for every P
from: cap:algebras.incidence-algebra cap:algebras.incidence-moebius; Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean

### algebras-with-basis.zeta-moebius
kind: method
statement: ζ(x,y)=1, μ=ζ⁻¹: μ(x,x)=1, Σ_{x≤z≤y}μ(x,z)=0 for x<y. Möbius inversion: if every lower set ↓y is finite and g(y)=Σ_{x≤y}f(x) then f(y)=Σ_{x≤y}g(x)μ(x,y), for f,g with values in any R-module. μ_{P×Q}=μ_Pμ_Q.
as-functor: ζ, μ are natural for isomorphisms of posets and restriction to intervals.
why: finite ↓y: for P=ℤ and constant f the sum defining g is infinite; μ itself needs only finite intervals
origin: native
compute: recursion on [x,y]
engines: Sage: zeta, moebius (https://github.com/sagemath/sage/blob/develop/src/sage/combinat/posets/incidence_algebras.py)
formal: mathlib IncidenceAlgebra.zeta, IncidenceAlgebra.mu, IncidenceAlgebra.zeta_mul_mu
needs: algebras-with-basis.incidence-algebra
test: for divisors, μ(1,12)=0 and μ(1,6)=1 ; not: μ(x,y)∈{−1,0,1} for every poset (three atoms between 0 and 1 give 2)
from: cap:algebras.incidence-moebius; Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean

### algebras-with-basis.reduced-incidence-algebra
kind: constructor
statement: For an order-compatible equivalence ~ on intervals of P (in particular isomorphism of intervals), the functions constant on classes form a subalgebra of I(P,R) containing δ, ζ, μ. Its structure constants count [x,z] ∈ class with prescribed classes of [x,y], [y,z].
as-functor: contravariant for isomorphism-reflecting convex embeddings.
why: none
origin: native
compute: classes of finite intervals by isomorphism testing
engines: Sage: ReducedIncidenceAlgebra, reduced_subalgebra, lift (https://github.com/sagemath/sage/blob/develop/src/sage/combinat/posets/incidence_algebras.py)
formal: new subalgebra of IncidenceAlgebra
needs: algebras-with-basis.incidence-algebra 075.subalgebra 008.isomorphism
test: for ℕ with ≤ the reduced algebra is R[[t]] with ζ=1/(1−t) ; not: an arbitrary equivalence on intervals gives a subalgebra
from: cap:algebras.incidence-algebra; Doubilet–Rota–Stanley

### algebras-with-basis.moebius-algebra
kind: constructor
statement: For a finite lattice L, M(L)=R[(L,∨)] with E_xE_y=E_{x∨y}. The elements I_x=Σ_{y≥x}μ(x,y)E_y are orthogonal idempotents with E_x=Σ_{y≥x}I_y and Σ_xI_x=1, so M(L)≅R^L as algebras.
as-functor: monoid algebra functor on join semilattices with 0; the isomorphism with R^L is natural for lattice isomorphisms.
why: finite L: for infinite L the sums over y≥x are infinite and the I_x are not elements of M(L)
origin: native
compute: matrix of ζ and its inverse μ
engines: Sage: MoebiusAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/combinat/posets/moebius_algebra.py)
formal: mathlib MonoidAlgebra (idempotent basis is new from IncidenceAlgebra.mu)
needs: algebras-with-basis.zeta-moebius algebras-with-basis.monoid-basis-algebras 076.monoid-algebra
test: L={0<1}: I₀=E₀−E₁, I₁=E₁ ; not: E_xE_y=E_{x∧y} in this algebra
from: cap:algebras.moebius-algebra; Solomon

### algebras-with-basis.quantum-moebius-algebra
kind: constructor
statement: For a finite ranked lattice L with rank function rk and q∈R: E_xE_y=Σ_{z≥a≥x∨y}μ(a,z)q^{crk a}E_z, crk a=rk 1−rk a. In terms of I_a=Σ_{z≥a}μ(a,z)E_z this is I_aI_b=δ_{ab}q^{crk a}I_a; so it is commutative and associative, with unit Σ_aq^{−crk a}I_a when q∈R^×. At q=1 it is algebras-with-basis.moebius-algebra.
as-functor: natural for rank-preserving lattice isomorphisms.
why: q invertible for the unit: at q=0 and rk 1>0 the element I₀ satisfies I₀A=0; finite as in algebras-with-basis.moebius-algebra
origin: native
compute: change of basis by ζ and μ
engines: Sage: QuantumMoebiusAlgebra (https://github.com/sagemath/sage/blob/develop/src/sage/combinat/posets/moebius_algebra.py)
formal: new from algebras-with-basis.moebius-algebra by rescaling idempotents
needs: algebras-with-basis.moebius-algebra
test: L={0<1}: E₀E₀=qE₀+(1−q)E₁ ; not: E₀ is the unit for every q
from: cap:algebras.moebius-algebra; Elias–Proudfoot–Wakefield; characteristic basis Σ_{a≥x}χ(F^x;q)E_a and Kazhdan–Lusztig basis Σ_{a≥x}P_{x,a}(q)E_a are unitriangular changes of basis

### algebras-with-basis.dual-coalgebra-table
kind: functor
statement: If I is finite, the dual basis (b^i) of A^∨ carries Δ(b^k)=Σ_{i,j}c_{ij}^k b^i⊗b^j and ε(b^k)=u_k, a coalgebra with basis whose axioms are the transposes of associativity and unit.
as-functor: (−)^∨:(finite based algebras)^op→finite based coalgebras, with inverse of the same form.
why: finite I: for A=R[t] the transpose of the product maps A^∨ to (A⊗A)^∨, which is strictly larger than A^∨⊗A^∨
origin: derived 025.dual coalgebras-r.dual-of-algebra
compute: transpose of the table
engines: Sage: dual (https://github.com/sagemath/sage/blob/develop/src/sage/categories/algebras.py)
formal: mathlib Module.Basis.dualBasis ; new for the coalgebra
needs: algebras-with-basis.from-structure-constants 025.dual coalgebras-r.dual-of-algebra
test: (R×R)^∨ has two group-like basis elements ; not: the dual of every algebra is a coalgebra
from: cat:algebras:Algebras.DualObjects

### algebras-with-basis.enumeration
kind: method
statement: If I is counted and R is counted (046.enumeration), then |A|=I→₀R is counted by 046.finite-support-traversal. No property of the product enters.
as-functor: AWB with counted I, R → counted sets, through algebras-with-basis.forget-to-based-modules.
why: counted I and R: ℝ[t] has uncountably many elements
origin: derived algebras-with-basis.forget-to-based-modules 046.finite-support-traversal
compute: the traversal of finitely supported functions
engines: none
formal: new composite with the traversal of Finsupp
needs: algebras-with-basis.forget-to-based-modules 046.finite-support-traversal
test: the traversal of 𝔽₂[t] lists every polynomial exactly once ; not: enumeration needs the multiplication table
from: survey; transport along forgetful functors
