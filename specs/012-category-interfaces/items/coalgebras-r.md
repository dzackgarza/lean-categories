# coalgebras-r: coalgebras over a commutative ring R
objects: a comonoid (C,Δ,ε) in (Mod_R,⊗): Δ:C→C⊗_R C coassociative, ε:C→R with (ε⊗1)Δ=1=(1⊗ε)Δ; no freeness or finiteness of C
morphisms: R-linear f with (f⊗f)Δ=Δf and εf=ε
kind: both-none
paired-with: none; with a chosen module basis the structure is the pair of functions Δ(b_i), ε(b_i), see coalgebras-r.from-basis
equality: elements: equality in C; equality in C⊗C decides coassociativity and cocommutativity; morphisms: on a module generating set; isomorphism: separate
forgets-to: coalgebras-r.forget-to-modules
parallel-routes: none

### coalgebras-r.object
kind: constructor
statement: (C,Δ,ε) as in the header. Sweedler notation Δc=Σc₁⊗c₂. The unit coalgebra is R with Δ1=1⊗1, ε=id; the coalgebra of a set S is R^{(S)}, Δs=s⊗s, εs=1.
as-functor: Coalg_R=Comon(Mod_R,⊗)=Mon(Mod_R^op)^op.
why: none
origin: native
compute: for a module given by generators, Δ and ε on generators must respect relations
engines: Sage: coproduct, counit (https://github.com/sagemath/sage/blob/develop/src/sage/categories/coalgebras.py)
formal: mathlib Coalgebra, CoalgCat.comonEquivalence
needs: 025.tensor
test: the matrix coalgebra: basis e_{ij}, Δe_{ij}=Σ_ke_{ik}⊗e_{kj}, εe_{ij}=δ_{ij} ; not: Δs=s⊗s, εs=0 is a coalgebra
from: cat:coalgebras:Coalgebras op:coalgebras:Coalgebras.ElementMethods.coproduct op:coalgebras:Coalgebras.ElementMethods.counit op:coalgebras:Coalgebras.ParentMethods.coproduct op:coalgebras:Coalgebras.ParentMethods.counit op:coalgebras:Coalgebras.WithRealizations.ParentMethods.coproduct op:coalgebras:Coalgebras.WithRealizations.ParentMethods.counit; Mathlib/RingTheory/Coalgebra/Basic.lean

### coalgebras-r.hom
kind: map
statement: Hom_{Coalg}(C,D)={f∈Hom_R(C,D):(f⊗f)Δ_C=Δ_Df, ε_Df=ε_C}; closed under composition, not under addition. Maps R→C are the group-like elements, by f↦f(1).
as-functor: Hom:Coalg^op×Coalg→Set.
why: none
origin: native
compute: finite check on module generators
engines: none
formal: mathlib CoalgHom, CoalgEquiv
needs: coalgebras-r.object
test: for every C the counit is the unique coalgebra map C→R ; not: the zero map C→D is a coalgebra map for C with ε≠0
from: survey; Mathlib/RingTheory/Coalgebra/Hom.lean

### coalgebras-r.forget-to-modules
kind: functor
statement: U:Coalg_R→Mod_R; faithful, conservative, creates all colimits; it does not preserve products. Over a field U has a right adjoint (cofree coalgebra).
as-functor: Coalg_R→Mod_R.
why: field in the adjoint: the explicit construction uses that ⊗ preserves injections; over general R existence follows from local presentability of Coalg_R
origin: native
compute: identity on data
engines: none
formal: mathlib CoalgCat.hasForgetToModule
needs: coalgebras-r.object 025.from-action
test: U(R^{(S)})=025.free(S) ; not: U preserves products (the terminal coalgebra is R, not 0)
from: survey; Mathlib/Algebra/Category/CoalgCat/Basic.lean

### coalgebras-r.from-basis
kind: constructor
statement: On a free module with basis (b_i)_{i∈I}, families Δ(b_i)∈C⊗C and ε(b_i)∈R extend uniquely to linear maps; they give a coalgebra iff the axioms hold on each b_i. With structure constants Δb_k=Σd_k^{ij}b_i⊗b_j each sum is finite.
as-functor: based coalgebras→Coalg_R; transport along φ:C→C' (change of basis, realizations): Δ'=(φ⊗φ)Δφ^{-1}, ε'=εφ^{-1}.
why: C⊗C consists of finite sums; Δ(x^∨)=Σ over infinitely many pairs is excluded
origin: derived coalgebras-r.object 025.free-forgetful-adjunction
compute: axioms are finite checks for each index
engines: Sage: coproduct_on_basis, counit_on_basis, coproduct, counit (https://github.com/sagemath/sage/blob/develop/src/sage/categories/coalgebras_with_basis.py)
formal: mathlib Module.Basis.constr
needs: coalgebras-r.object 054.basis 025.free-forgetful-adjunction
test: divided power coalgebra: Δγ_n=Σ_{i+j=n}γ_i⊗γ_j, εγ_n=δ_{n0} ; not: Δγ₁=γ₁⊗γ₁, εγ₁=0 satisfies the counit law
from: cat:coalgebras_with_basis:CoalgebrasWithBasis op:finite_dimensional_coalgebras_with_basis:FiniteDimensionalCoalgebrasWithBasis op:coalgebras_with_basis:CoalgebrasWithBasis.ParentMethods.coproduct op:coalgebras_with_basis:CoalgebrasWithBasis.ParentMethods.coproduct_on_basis op:coalgebras_with_basis:CoalgebrasWithBasis.ParentMethods.counit op:coalgebras_with_basis:CoalgebrasWithBasis.ParentMethods.counit_on_basis op:coalgebras:Coalgebras.Realizations.ParentMethods.coproduct_by_coercion op:coalgebras:Coalgebras.Realizations.ParentMethods.counit_by_coercion

### coalgebras-r.iterated-coproduct
kind: method
statement: Δ^{(0)}=id, Δ^{(n)}=(Δ⊗id^{⊗(n−1)})Δ^{(n−1)}:C→C^{⊗(n+1)}; by coassociativity every way of iterating gives the same map, and applying ε in any slot lowers n by 1.
as-functor: natural transformation U⇒U^{⊗(n+1)}; the family is the cosimplicial structure of the comonoid.
why: none
origin: native
compute: finite sums on elements with known Δ
engines: Sage: coproduct_iterated (https://github.com/sagemath/sage/blob/develop/src/sage/categories/coalgebras_with_basis.py)
formal: new (by recursion from Coalgebra.comul, with Coalgebra.coassoc)
needs: coalgebras-r.object
test: for s∈S, Δ^{(3)}(s)=s⊗s⊗s⊗s ; not: Δ^{(2)}=(id⊗Δ)Δ requires cocommutativity
from: op:coalgebras_with_basis:CoalgebrasWithBasis.ElementMethods.coproduct_iterated

### coalgebras-r.is-cocommutative
kind: decision
statement: τΔ=Δ with τ the swap on C⊗C. The cocommutative coalgebras are a full subcategory in which ⊗ is the categorical product with projections 1⊗ε, ε⊗1 and terminal object R.
as-functor: full subcategory Cocom_R⊆Coalg_R, cartesian monoidal, coreflective.
why: none
origin: native
compute: check on module generators
engines: none
formal: mathlib Coalgebra.IsCocomm, CategoryTheory.CommComon, CategoryTheory.CommComon.forget₂Comon ; new for ⊗ as the categorical product of cocommutative coalgebras
needs: coalgebras-r.object coalgebras-r.tensor-product
test: R^{(S)} is cocommutative ; not: the matrix coalgebra of size 2 is cocommutative
from: cat:coalgebras:Coalgebras.Cocommutative op:coalgebras:Coalgebras.SubcategoryMethods.Cocommutative; Mathlib/RingTheory/Coalgebra/Basic.lean

### coalgebras-r.tensor-product
kind: functor
statement: C⊗D with Δ(c⊗d)=Σ(c₁⊗d₁)⊗(c₂⊗d₂), ε(c⊗d)=ε(c)ε(d). Basis b_i⊗b'_j for based ones.
as-functor: symmetric monoidal structure on Coalg_R, unit R; U is strong monoidal.
why: none
origin: native
compute: from factors
engines: Sage: coproduct, counit (https://github.com/sagemath/sage/blob/develop/src/sage/categories/coalgebras.py)
formal: mathlib TensorProduct.instCoalgebra
needs: coalgebras-r.object 025.tensor
test: R^{(S)}⊗R^{(T)}≅R^{(S×T)} ; not: C⊗D is the categorical product for noncocommutative C, D
from: cat:coalgebras:Coalgebras.TensorProducts; Mathlib/RingTheory/Coalgebra/TensorProduct.lean

### coalgebras-r.colimits
kind: universal
statement: Coproduct ⊕C_i with Δ on each summand followed by C_i⊗C_i→(⊕C_i)⊗(⊕C_i), for any family; coequalizer of f,g: C→D is D/im(f−g), a coideal quotient. All colimits are those of modules.
as-functor: colimits in Coalg_R, created by U.
why: none
origin: native
compute: direct sums and cokernels
engines: none
formal: mathlib Finsupp.instCoalgebra, Submodule.IsCoideal
needs: coalgebras-r.forget-to-modules 025.direct-sum 025.cokernel
test: R^{(S)}=⊕_{s∈S}R ; not: ΠC_i of modules is a coalgebra for infinite families by the same formula
from: survey

### coalgebras-r.quotient-by-coideal
kind: universal
statement: A coideal is a submodule I with Δ(I)⊆im(I⊗C)+im(C⊗I) and ε(I)=0. C/I has a unique coalgebra structure making C→C/I a coalgebra map, universal among coalgebra maps vanishing on I.
as-functor: on pairs (C,I).
why: none
origin: native
compute: cokernel, then factor Δ
engines: none
formal: mathlib Submodule.IsCoideal, Coalgebra.Quotient.mkQCoalgHom
needs: coalgebras-r.hom 025.quotient
test: span{s−t} is a coideal of R^{(S)} ; not: ker of a coalgebra map satisfies Δ(I)⊆I⊗I
from: survey; Mathlib/RingTheory/Coalgebra/Quotient.lean

### coalgebras-r.subcoalgebra
kind: constructor
statement: D⊆C with Δ(D)⊆im(D⊗D→C⊗C); Δ restricts to a unique coalgebra structure on D when D⊗D→C⊗C and D⊗D⊗D→C⊗C⊗C are injective, for instance if C and C/D are flat, or R is a field. Over a field sums and intersections of subcoalgebras are subcoalgebras and every element lies in a finite dimensional one (fundamental theorem).
as-functor: image of subcoalgebras under coalgebra maps are subcoalgebras (field case).
why: field or flatness: over ℤ the map D⊗D→C⊗C can have a kernel, and Δ|_D then has no canonical lift
origin: native
compute: span of the middle factors of Δ^{(2)}(c)
engines: none
formal: new (from Coalgebra.comul and flatness of Submodule inclusions)
needs: coalgebras-r.hom 028.submodule
test: the subcoalgebra generated by e₁₁ in the matrix coalgebra of size 2 is everything ; not: every element of C lies in a one-dimensional subcoalgebra
from: survey; Sweedler

### coalgebras-r.dual-of-coalgebra
kind: functor
statement: C^∨=Hom_R(C,R) with (fg)(c)=Σf(c₁)g(c₂) and unit ε is an associative algebra for EVERY coalgebra C; commutative if C is cocommutative.
as-functor: Coalg_R^op→Ass_R; more generally Hom_R(C,A) for an algebra A, see coalgebras-r.convolution.
why: none
origin: derived coalgebras-r.convolution 025.dual
compute: pointwise from Δ
engines: Sage: dual (https://github.com/sagemath/sage/blob/develop/src/sage/categories/coalgebras.py)
formal: mathlib LinearMap.convRing, LinearMap.convAlgebra, LinearMap.convCommRing (convolution on linear maps from C to an R-algebra, here R; the last for cocommutative C)
needs: coalgebras-r.object 025.dual 075.hom
test: (divided power coalgebra)^∨≅R[[t]] ; not: the dual of every algebra is a coalgebra by the same formula
from: cat:coalgebras:Coalgebras.DualObjects; Mathlib/RingTheory/Coalgebra/Convolution.lean

### coalgebras-r.dual-of-algebra
kind: functor
statement: If U_mod(A) is finitely generated projective, μ^∨:A^∨→(A⊗A)^∨≅A^∨⊗A^∨ and evaluation at 1 make A^∨ a coalgebra, and (−)^∨ is a contravariant equivalence between finite projective algebras and finite projective coalgebras. For arbitrary A over a field the finite dual A°={f: ker f contains a cofinite ideal} is a coalgebra, right adjoint side of (−)^∨: Hom_Alg(A,C^∨)≅Hom_Coalg(C,A°).
as-functor: Ass_{R,fgp}^op≅Coalg_{R,fgp}; A↦A°:Ass_k^op→Coalg_k.
why: finite projective: A^∨⊗A^∨→(A⊗A)^∨ is not surjective for A=k[t]; field for A°: cofinite ideals need complements
origin: native
compute: transpose of structure constants
engines: Sage: dual (https://github.com/sagemath/sage/blob/develop/src/sage/categories/algebras.py)
formal: new (from dualTensorHomEquiv and transposition)
needs: coalgebras-r.object 025.dual 075.hom
test: M_n(R)^∨ is the matrix coalgebra ; not: k[t]°=k[t]^∨
from: cat:algebras:Algebras.DualObjects; Sweedler ch. VI

### coalgebras-r.convolution
kind: method
statement: For a coalgebra C and an algebra A, Hom_R(C,A) is an associative algebra under f*g=μ_A(f⊗g)Δ_C with unit ηε. Coalgebra maps C'→C and algebra maps A→A' induce algebra maps. f₁*…*f_n=μ^{(n−1)}(f₁⊗…⊗f_n)Δ^{(n−1)}.
as-functor: Coalg_R^op×Ass_R→Ass_R.
why: none
origin: native
compute: finite sums per element
engines: Sage: convolution_product (https://github.com/sagemath/sage/blob/develop/src/sage/categories/bialgebras_with_basis.py)
formal: mathlib LinearMap.convMul, CoalgHom.convPrecomp, AlgHom.convPostcomp
needs: coalgebras-r.object coalgebras-r.iterated-coproduct 075.hom 025.hom-module
test: for C=R^{(S)}: functions S→A with pointwise product ; not: f*g=g*f for every C and A
from: op:bialgebras_with_basis:BialgebrasWithBasis.ParentMethods.convolution_product; Mathlib/RingTheory/Coalgebra/Convolution.lean

### coalgebras-r.group-like-elements
kind: functor
statement: G(C)={c:Δc=c⊗c, ε(c)=1}≅Hom_{Coalg}(R,C). Over an integral domain, distinct group-likes of a torsion-free C are linearly independent. The condition ε(c)=1 is needed: c=0 satisfies the first equation.
as-functor: G:Coalg_R→Set, right adjoint to S↦R^{(S)}: Hom_Coalg(R^{(S)},C)≅Hom_Set(S,G(C)).
why: integral domain and torsion-free for independence: over 𝔽₂×𝔽₂ the coalgebra on {s,t} has the further group-likes (1,0)s+(0,1)t and (0,1)s+(1,0)t
origin: native
compute: quadratic equations; finite C over a field: elimination or eigenvectors
engines: Sage: is_grouplike (https://github.com/sagemath/sage/blob/develop/src/sage/categories/bialgebras.py)
formal: mathlib IsGroupLikeElem, linearIndepOn_isGroupLikeElem
needs: coalgebras-r.hom
test: G(ℤ^{(S)})=S ; not: G(R^{(S)})=S for every R
from: op:bialgebras:Bialgebras.ElementMethods.is_grouplike; Mathlib/RingTheory/Coalgebra/GroupLike.lean

### coalgebras-r.primitive-elements
kind: method
statement: For group-likes g,h, P_{g,h}(C)={c:Δc=c⊗g+h⊗c}, a submodule; c∈P_{g,h} has ε(c)=0, and g−h∈P_{g,h}. With a chosen group-like 1, P(C)=P_{1,1}.
as-functor: P:(coalgebras with a chosen group-like)→Mod_R; for bialgebras 1 is the unit.
why: none
origin: native
compute: kernel of the linear map c↦Δc−c⊗g−h⊗c
engines: Sage: is_primitive (https://github.com/sagemath/sage/blob/develop/src/sage/categories/bialgebras.py)
formal: mathlib Bialgebra.IsPrimitiveElem, Coalgebra.IsSkewPrimitiveElem
needs: coalgebras-r.group-like-elements 025.kernel
test: in the divided power coalgebra P=R·γ₁ ; not: P(R^{(S)}) for chosen s₀ is spanned by the s−s₀ (Δ(s−s₀)=s⊗s−s₀⊗s₀, not primitive)
from: op:bialgebras:Bialgebras.ElementMethods.is_primitive; Mathlib/RingTheory/Coalgebra/Primitive.lean

### coalgebras-r.comodules
kind: functor
statement: A right C-comodule is N with ρ:N→N⊗C, (ρ⊗1)ρ=(1⊗Δ)ρ, (1⊗ε)ρ=1. N becomes a left C^∨-module by f·n=Σf(n₁)n₀. If C is projective this functor is fully faithful, onto the rational modules.
as-functor: Comod^C→Mod_{C^∨}; covariant in C by pushing ρ along f:C→D.
why: projective C: the functor needs N⊗C→Hom(C^∨,N) injective
origin: native
compute: from ρ on generators
engines: none
formal: new for comodules, the C^∨-module and the rational modules (mathlib has only the comonoid: CategoryTheory.Comon, Coalgebra)
needs: coalgebras-r.dual-of-coalgebra 025.tensor
test: an R^{(S)}-comodule is an S-graded module ; not: every C^∨-module comes from a comodule (R[[t]] over itself, for the divided power coalgebra)
from: survey

### coalgebras-r.filtered-and-connected
kind: constructor
statement: A coalgebra filtration is an increasing exhaustive family (F_n)_{n∈ℕ} of submodules with Δ(F_n)⊆Σ_{i+j=n}im(F_i⊗F_j). It is connected if F₀=R·1, 1 group-like. Over a field the coradical filtration F_n=Δ⁻¹(C⊗F₀+F_{n−1}⊗C), F₀ the sum of simple subcoalgebras, is one. Reduced coproduct on F_n: Δx−1⊗x−x⊗1∈ΣF_i⊗F_{n−i}, 0<i<n, for x∈ker ε in the connected case.
as-functor: filtered coalgebras: morphisms preserving F_n; associated graded is a graded coalgebra when the pieces are flat.
why: field for the coradical filtration (sums of simple subcoalgebras); flat pieces so that gr C⊗gr C is the graded of C⊗C
origin: native
compute: iterated kernels
engines: none
formal: new (from Submodule filtrations, Coalgebra.comul and IsGroupLikeElem)
needs: coalgebras-r.subcoalgebra coalgebras-r.group-like-elements 079.object
test: the divided power coalgebra has F_n=span(γ₀..γ_n) ; not: R^{(S)} with |S|=2 is connected
from: cat:coalgebras:Coalgebras.Filtered cat:coalgebras_with_basis:CoalgebrasWithBasis.Filtered

### coalgebras-r.graded-coalgebra
kind: constructor
statement: C=⊕_{n∈I}C_n over a commutative monoid I with Δ(C_n)⊆⊕_{i+j=n}C_i⊗C_j and ε(C_n)=0 for n≠0: a comonoid in graded modules 078. The signed tensor product of ℤ- or ℤ/2-graded ones has Δ(c⊗d)=Σ(−1)^{|c₂||d₁|}(c₁⊗d₁)⊗(c₂⊗d₂).
as-functor: Comon(GrMod_R^I); forgets to Coalg_R by the direct sum; the signed product is the monoidal structure from the Koszul symmetry.
why: none
origin: native
compute: degreewise
engines: Sage: coproduct (https://github.com/sagemath/sage/blob/develop/src/sage/categories/coalgebras_with_basis.py)
formal: new Comon of CategoryTheory.GradedObject (ModuleCat R)
needs: coalgebras-r.object coalgebras-r.tensor-product 078.tensor 078.koszul-symmetry
test: T(M) with deconcatenation is graded ; not: a graded module with coalgebra structure is automatically a graded coalgebra
from: cat:graded_coalgebras:GradedCoalgebras cat:graded_coalgebras_with_basis:GradedCoalgebrasWithBasis cat:graded_coalgebras:GradedCoalgebras.SignedTensorProducts cat:graded_coalgebras_with_basis:GradedCoalgebrasWithBasis.SignedTensorProducts op:graded_coalgebras:GradedCoalgebras.SubcategoryMethods.SignedTensorProducts

### coalgebras-r.super-coalgebra
kind: constructor
statement: A comonoid in super modules 080: C=C₀⊕C₁ with Δ, ε even. Supercocommutative: τ_sΔ=Δ with τ_s(c⊗d)=(−1)^{|c||d|}d⊗c.
as-functor: Comon(SMod_R); full subcategory of supercocommutative ones; tensor product with signs.
why: none
origin: native
compute: parity-homogeneous basis
engines: none
formal: new Comon of super modules
needs: coalgebras-r.graded-coalgebra 080.symmetry
test: Λ(M) with M primitive is supercocommutative ; not: for M free of rank 2 and 2≠0 in R, Λ(M) is cocommutative for the swap without signs
from: cat:coalgebras:Coalgebras.Super cat:coalgebras_with_basis:CoalgebrasWithBasis.Super cat:coalgebras:Coalgebras.Super.Supercocommutative op:coalgebras:Coalgebras.Super.SubcategoryMethods.Supercocommutative

### coalgebras-r.cofree-coalgebra
kind: universal
statement: For an R-module M, the connected conilpotent cofree coalgebra is T^c(M)=⊕M^{⊗n} with deconcatenation Δ(m₁…m_n)=Σ_i m₁…m_i⊗m_{i+1}…m_n: for a conilpotent coaugmented C, linear maps C̄→M correspond to coalgebra maps C→T^c(M). Over a field the cofree object among all coalgebras exists and is larger.
as-functor: T^c:Mod_R→conilpotent coaugmented coalgebras, right adjoint to C↦C̄=ker ε.
why: conilpotent: for general C the sum Σ_nf^{⊗n}Δ^{(n−1)} is infinite
origin: native
compute: finite sum on each element
engines: Sage: coproduct_on_basis (https://github.com/sagemath/sage/blob/develop/src/sage/algebras/shuffle_algebra.py)
formal: new (on the module of TensorAlgebra, with deconcatenation)
needs: coalgebras-r.iterated-coproduct coalgebras-r.filtered-and-connected 075.tensor-algebra
test: Δ(ab)=1⊗ab+a⊗b+ab⊗1 ; not: deconcatenation is cocommutative on T^c(R²)
from: cap:algebras.tensor-algebra; Loday–Vallette

### coalgebras-r.base-change
kind: functor
statement: S⊗_R C is an S-coalgebra with Δ(s⊗c)=s⊗Δc; group-likes map to group-likes.
as-functor: Coalg_R→Coalg_S, strong monoidal and preserving colimits.
why: none
origin: derived coalgebras-r.tensor-product 025.extension-of-scalars
compute: apply R→S to the structure constants
engines: none
formal: mathlib TensorProduct.instCoalgebra
needs: coalgebras-r.tensor-product 025.extension-of-scalars
test: over ℂ, ℝ[C₃]^∨⊗ℂ has 3 group-likes while ℝ[C₃]^∨ has 1 ; not: G(S⊗C)=G(C)
from: survey
