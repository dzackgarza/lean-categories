# tensors-r: Tensors on finite free modules, without chosen bases
objects: triples (M, (p,q), t): R commutative, M a finite free R-module, p, q ∈ ℕ, t ∈ T^{p,q}(M) = M^{⊗p}⊗(M^*)^{⊗q}. p counts contravariant (vector) slots and q covariant (form) slots.
morphisms: isomorphisms g : M ≅ N with T^{p,q}(g)(t) = t', where g acts on M^* by (g^*)⁻¹; only between equal types. For q = 0 every linear map acts on t covariantly, and for p = 0 contravariantly.
kind: both-none (t is structure; bases are not chosen)
paired-with: component-arrays: tensors with a chosen basis of M; functor component-arrays.forget-basis, choice by 059.choose-basis
equality: t = t' in T^{p,q}(M), decided through any basis when equality in R is decidable. The number array of t is not t: it depends on the basis.
forgets-to: tensors-r.forget-to-modules
parallel-routes: T^{1,1}(M) maps to End(M) and, for a symmetric nondegenerate form, to T^{2,0}, T^{0,2}: two functors tensors-r.type-one-one tensors-r.musical (the second uses extra structure)

### tensors-r.tensor-space
kind: functor
statement: T^{p,q}(M) = M^{⊗p}⊗(M^*)^{⊗q}, finite free of rank n^{p+q} for rank M = n; T^{0,0} = R, T^{1,0} = M, T^{0,1} = M^*, T^{0,q}(M) = (M^{⊗q})^*.
as-functor: functor Core(FiniteFree_R) → FiniteFree_R; T^{p,0} is covariant and T^{0,q} contravariant on all maps.
why: isomorphisms: for f : M → N not invertible there is no map M⊗M^* → N⊗N^*. Finite free for T^{0,q}(M) = (M^{⊗q})^* and rank n^{p+q}.
origin: derived 025.tensor 025.dual 059.tensor-closure
compute: none; components need a basis.
engines: none
formal: mathlib TensorPower, Module.Dual, PiTensorProduct.dualDistribEquiv (tensor powers and T^{0,q}(M) = (M^{⊗q})^*) ; new for the mixed space T^{p,q} as a functor
needs: 025.tensor 025.dual 059.tensor-closure
test: rank T^{1,1}(ℤ²) = 4. not: T^{1,1} is a functor on all linear maps by g⊗g^*.
from: m:based:tensor_module m:based:tensor_power m:based:tensor_type m:based:TensorFreeModule m:based:FreeModuleTensor m:based:ReflexiveModule_tensor cap:tensor-free-modules.tensors-and-components m:based:base_module

### tensors-r.forget-to-modules
kind: functor
statement: (M,(p,q),t) ↦ M, a functor to Core of finite free modules; the fibre over M is the discrete set ⊔_{p,q}T^{p,q}(M): a discrete fibration.
as-functor: the category is the Grothendieck construction of U∘T^{p,q} over Core(FiniteFree_R).
why: none
origin: derived tensors-r.tensor-space
compute: projection.
engines: none
formal: mathlib CategoryTheory.Functor.Elements, CategoryTheory.Functor.Elements.π
needs: tensors-r.tensor-space 059.finite-free
test: Aut(M,t) is the stabiliser of t in GL(M); for M = ℤ², t = e_1⊗e_1 it contains [[1,1],[0,1]]. not: Aut(M,t) = GL(M) for every t.
from: m:based:base_module

### tensors-r.transport
kind: method
statement: For g ∈ Iso(M,N): T^{p,q}(g)(v_1⊗…⊗φ_1⊗…) = g v_1⊗…⊗φ_1g⁻¹⊗…; T(hg) = T(h)T(g), T(1) = 1. For q-forms and any linear f : M → N the pullback (f^*ω)(v_1,…,v_q) = ω(fv_1,…,fv_q).
as-functor: action part of tensors-r.tensor-space.
why: invertible in mixed type.
origin: derived tensors-r.tensor-space
compute: matrix products in each slot.
engines: Sage: apply_morphism (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2859)
formal: mathlib TensorProduct.map [Mathlib/LinearAlgebra/TensorProduct/Map.lean:56]
needs: tensors-r.tensor-space
test: g = 2 on ℤ[1/2], t of type (1,2): t ↦ 2^{1−2}t. not: pullback of forms is covariant.
from: m:based:apply_morphism m:based:pushforward

### tensors-r.tensor-product
kind: method
statement: t ∈ T^{p,q}(M), s ∈ T^{r,u}(M): t⊗s ∈ T^{p+r,q+u}(M) after moving vector slots before form slots by the canonical permutation. Associative, bilinear, with unit 1 ∈ T^{0,0}; ⊕T^{p,q}(M) is a bigraded associative algebra.
as-functor: natural transformation T^{p,q}×T^{r,u} → T^{p+r,q+u} on Core.
why: none
origin: derived 025.tensor
compute: n^{p+q+r+u} products.
engines: Sage: tensor_product (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L9923)
formal: mathlib TensorPower.mulEquiv, PiTensorProduct.tmulEquiv (tensor powers of one module) ; new for the mixed types and the bigraded algebra
needs: tensors-r.tensor-space 025.tensor
test: e_1⊗e_1^* for e_1 ∈ T^{1,0}, e_1^* ∈ T^{0,1}. not: v⊗w = w⊗v in T^{2,0}(M).
from: m:based:tensor_product

### tensors-r.permute-slots
kind: method
statement: S_p×S_q acts on T^{p,q}(M) by σ·(v_1⊗…⊗v_p) = v_{σ⁻¹(1)}⊗…⊗v_{σ⁻¹(p)} and likewise on forms: a left action commuting with GL(M). Vector and form slots cannot be exchanged.
as-functor: S_p×S_q acts by natural automorphisms of T^{p,q}.
why: none
origin: derived 025.tensor
compute: permute indices.
engines: SymPy: permutedims (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/tensor/array/arrayop.py#L360)
formal: mathlib PiTensorProduct.reindex
needs: tensors-r.tensor-space
test: the transposition sends e_1⊗e_2 to e_2⊗e_1. not: σ·(v_1⊗v_2⊗v_3) = v_{σ(1)}⊗v_{σ(2)}⊗v_{σ(3)} is a left action.
from: m:based:symmetries

### tensors-r.symmetrization
kind: method
statement: Sym-sum N(t) = Σ_σ σt and alternating sum N^−(t) = Σ_σ sgn(σ)σt over the permutations of a chosen set of k slots of equal variance. For k! invertible in R, S = N/k!, A = N^−/k! are projections onto the symmetric, respectively alternating tensors in these slots. t is symmetric (alternating for 2 invertible) in the slots iff S t = t (A t = t).
as-functor: natural endomorphisms of T^{p,q}, elements of R[S_p×S_q].
why: k! ∈ R^×: over ℤ the symmetric tensor e_1⊗e_1 is not in the image of N, since N(e_1⊗e_1) = 2e_1⊗e_1.
origin: derived tensors-r.permute-slots
compute: k! terms.
engines: none
formal: mathlib MultilinearMap.alternatization [Mathlib/LinearAlgebra/Alternating/Basic.lean:842] ; new for the symmetric sum and the projections
needs: tensors-r.permute-slots
test: over ℚ, S(e_1⊗e_2) = ½(e_1⊗e_2+e_2⊗e_1). not: S+A = 1 on three slots.
from: m:based:symmetrize m:based:antisymmetrize

### tensors-r.contraction
kind: method
statement: C_{i,j} : T^{p,q}(M) → T^{p−1,q−1}(M) evaluates the j-th form slot on the i-th vector slot. For T^{1,1} it is the trace. Contractions in disjoint slot pairs commute. The contraction of t and s in given slots is C applied to t⊗s; application of f ∈ End(M) to v is the contraction of f⊗v.
as-functor: natural transformation T^{p,q} → T^{p−1,q−1} on Core.
why: one slot of each variance: contraction of two vector slots needs a bilinear form.
origin: derived 025.dual tensors-r.tensor-product
compute: Σ over one index in dual bases.
engines: Sage: trace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3638) ; SymPy: tensorcontraction (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/tensor/array/arrayop.py#L138)
formal: mathlib contractLeft, LinearMap.trace_eq_contract (the case T^{1,1} and the trace) ; new for C_{i,j} on T^{p,q}
needs: tensors-r.tensor-space tensors-r.tensor-product 025.dual
test: C(e_1⊗e_1^*+2e_2⊗e_2^*) = 3. not: C(v⊗w) is defined for v,w ∈ M without a form.
from: m:based:contract m:based:trace

### tensors-r.type-one-one
kind: comparison
statement: M⊗M^* ≅ End_R(M), v⊗φ ↦ (x ↦ φ(x)v), natural for isomorphisms; composition is a contraction of the tensor product, tr is C, id_M is the canonical tensor Σe_i⊗e_i^*. Similarly T^{1,2}(M) ≅ bilinear maps M×M → M (algebra structures).
as-functor: natural isomorphism T^{1,1} ≅ End on Core(FiniteFree_R).
why: finite free: on k^(ℕ) the image consists of finite rank maps.
origin: derived 059.tensor-closure
compute: none.
engines: Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427)
formal: mathlib dualTensorHomEquiv, LinearMap.trace_eq_contract (for M^*⊗N ≅ Hom(M,N)) ; new for composition as a contraction and T^{1,2}
needs: tensors-r.tensor-space 059.tensor-closure
test: e_1⊗e_2^* is E_12. not: v⊗φ is invertible for rank M ≥ 2.
from: m:based:endomorphism m:based:automorphism m:based:FiniteRankFreeModuleEndomorphism m:based:FreeModuleAutomorphism

### tensors-r.multilinear-forms
kind: comparison
statement: T^{p,q}(M) ≅ multilinear maps (M^*)^p×M^q → R, t ↦ its evaluation; T^{0,q}(M) ≅ Mult^q(M;R), (φ_1⊗…⊗φ_q)(v_1,…,v_q) = ∏φ_i(v_i).
as-functor: natural isomorphism on Core; for p = 0 on all maps, contravariantly.
why: finite free.
origin: derived 025.tensor 025.dual
compute: evaluate through components.
engines: none
formal: mathlib PiTensorProduct.dualDistribEquiv, PiTensorProduct.lift (the case T^{0,q}) ; new for general (p,q)
needs: tensors-r.tensor-space
test: e_1^*⊗e_2^* on ((1,2),(3,4)) is 1·4 = 4. not: its value on ((3,4),(1,2)) is the same.
from: m:based:linear_form m:based:tensor

### tensors-r.symmetric-tensors
kind: comparison
statement: Two modules: the quotient S^kM of M^{⊗k}, for M free of rank n the homogeneous polynomials of degree k in n variables, and the submodule Γ^k(M) = (M^{⊗k})^{S_k} of symmetric tensors (divided powers for M free). The composite Γ^k ⊆ M^{⊗k} ↠ S^k is an isomorphism if k! ∈ R^×; S^k(M^*) are homogeneous polynomial functions formally of degree k and (S^kM)^* ≅ Γ^k(M^*).
as-functor: natural transformations of functors on FiniteFree_R.
why: k!: over ℤ, k = 2, M = ℤe: e⊗e ↦ e², but for M = ℤ²: e_1⊗e_2+e_2⊗e_1 ↦ 2e_1e_2, so the map is not surjective.
origin: derived tensors-r.permute-slots 059.exterior-symmetric-powers
compute: bases by multisets of indices.
engines: Sage: symmetric_power (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/filtered_vector_space.py#L1119) ; Macaulay2: symmetricPower (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/ToricVectorBundles.m2#L3638) ; Oscar: symmetric_power (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Groups/group_characters.jl#L3727)
formal: mathlib SymmetricPower, SymmetricAlgebra.equivMvPolynomial (the quotient; the whole symmetric algebra of a free module as polynomials) ; lean-categories LeanCategories.Algebra.homogeneousSymmetricTensors (the submodule Γ^k, definition) ; new for the comparison and the duality
needs: tensors-r.permute-slots 059.exterior-symmetric-powers
test: rank S²ℤ³ = rank Γ²ℤ³ = 6. not: Γ²(ℤ²) → S²(ℤ²) is an isomorphism.
from: m:based:symmetric_power m:based:dual_symmetric_power m:based:TensorFreeSubmodule_sym m:based:TensorFreeSubmoduleBasis_sym m:based:is_submodule

### tensors-r.alternating-tensors
kind: comparison
statement: Λ^kM = M^{⊗k}/(tensors with two equal factors); for M free, v_1∧…∧v_k ↦ Σsgn(σ)v_{σ(1)}⊗…⊗v_{σ(k)} is an isomorphism of Λ^kM onto the alternating tensors (vanishing on the diagonal of any two form slots), and Λ^k(M^*) ≅ Alt^k(M;R) by (φ_1∧…∧φ_k)(v_1,…,v_k) = det(φ_i(v_j)).
as-functor: natural isomorphism on FiniteFree_R, no factorial needed.
why: free: for general M the map to M^{⊗k} may have a kernel. Alternating, not merely antisymmetric: over 𝔽_2, e⊗e is antisymmetric.
origin: derived tensors-r.permute-slots 059.exterior-symmetric-powers
compute: k×k determinants.
engines: Sage: exterior_power (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/filtered_vector_space.py#L1087) ; Oscar: exterior_power (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ExteriorPowers/FreeModules.jl#L11) ; Macaulay2: exteriorPower (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L224)
formal: mathlib exteriorPower.toTensorPower, exteriorPower.pairingDual, exteriorPower.alternatingMapLinearEquiv ; new for the image in the tensor power
needs: tensors-r.permute-slots 059.exterior-symmetric-powers
test: e_1∧e_2 ↦ e_1⊗e_2−e_2⊗e_1. not: with this convention A(e_1⊗e_2) is the image of e_1∧e_2 (it is half of it).
from: m:based:exterior_power m:based:dual_exterior_power m:based:ExtPowerFreeModule m:based:ExtPowerDualFreeModule m:based:alternating_form m:based:alternating_contravariant_tensor m:based:FreeModuleAltForm cap:tensor-free-modules.alternating-forms

### tensors-r.wedge-product
kind: method
statement: ∧ : Λ^k×Λ^l → Λ^{k+l}, associative, graded commutative a∧b = (−1)^{kl}b∧a, a∧a = 0 for a ∈ Λ^1. On forms (α∧β)(v_1..v_{k+l}) = Σ over (k,l)-shuffles sgn(σ)α(v_{σ(1..k)})β(v_{σ(k+1..k+l)}). This is the determinant convention, without factorials; in the convention with A = N^−/k! one gets (k+l)!/(k!l!)·A(α⊗β) for the same element.
as-functor: natural; f^*(α∧β) = f^*α∧f^*β for every linear f; Λ^•(M) is a functor to graded algebras.
why: none
origin: derived tensors-r.alternating-tensors
compute: sums over shuffles in components.
engines: Macaulay2: wedgeProduct (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/multilin.m2#L123) ; Oscar: wedge (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ExteriorPowers/Generic.jl#L100)
formal: mathlib AlternatingMap.domCoprod (values in the tensor product) [Mathlib/LinearAlgebra/Alternating/DomCoprod.lean:136] ; new for associativity and graded commutativity
needs: tensors-r.alternating-tensors
test: (e_1^*∧e_2^*)(e_1,e_2) = 1. not: α∧α = 0 for all α ∈ Λ² (e_1∧e_2+e_3∧e_4).
from: m:based:wedge

### tensors-r.interior-product
kind: method
statement: For v ∈ M, ω ∈ Λ^q(M^*): (ι_vω)(v_2,…,v_q) = ω(v,v_2,…,v_q); ι_v² = 0, ι_v(α∧β) = ι_vα∧β+(−1)^kα∧ι_vβ for α ∈ Λ^k, ι_vι_w = −ι_wι_v. For a ∈ Λ^pM, p ≤ q, ι_a is the composite with ι_{v∧w} = ι_w∘ι_v. Dually forms contract into Λ^pM.
as-functor: natural pairing Λ^pM⊗Λ^q(M^*) → Λ^{q−p}(M^*) on Core.
why: none
origin: derived tensors-r.contraction tensors-r.wedge-product
compute: components with increasing indices.
engines: none
formal: mathlib AlternatingMap.curryLeft, AlternatingMap.curryLeft_same, CliffordAlgebra.contractLeft, CliffordAlgebra.contractLeft_contractLeft, CliffordAlgebra.contractLeft_ι_mul, CliffordAlgebra.contractLeft_comm (contraction by a linear form on the exterior algebra, the case Q = 0) ; new for ι_a with a ∈ Λ^pM
needs: tensors-r.contraction tensors-r.wedge-product
test: ι_{e_1}(e_1^*∧e_2^*) = e_2^*. not: ι_{e_2}(e_1^*∧e_2^*) = e_1^* (it is −e_1^*).
from: m:based:interior_product

### tensors-r.volume
kind: constructor
statement: rank M = n: a volume is a generator ω of det(M^*) = Λ^n(M^*); generators form an R^×-torsor. ω identifies Λ^kM ≅ Λ^{n−k}(M^*) by a ↦ ι_aω, and det f is defined by f^*ω = det(f)ω. A basis b gives ω_b = b_1^*∧…∧b_n^*.
as-functor: ω ∈ Iso(det M,R); structure group reduces from GL(M) to SL(M).
why: top degree n.
origin: derived 059.determinant-line tensors-r.interior-product
compute: one determinant.
engines: Sage: det (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2206)
formal: mathlib Module.Basis.det [Mathlib/LinearAlgebra/Determinant.lean:605]
needs: 059.determinant-line tensors-r.interior-product
test: ω_b(b_1,…,b_n) = 1. not: a volume is invariant under all of GL(M).
from: m:based:determinant

### tensors-r.musical
kind: comparison
statement: For a nondegenerate symmetric bilinear form g ∈ T^{0,2}(M), v ↦ g(v,−) is an isomorphism M ≅ M^*, and it moves any slot between the two variances: T^{p,q}(M) ≅ T^{p+q,0}(M). The inverse uses g⁻¹ ∈ T^{2,0}(M), with C(g⁻¹⊗g) = id_M.
as-functor: natural for isometries of (M,g), not for all isomorphisms.
why: nondegenerate over R means unimodular Gram matrix: for g = [2] over ℤ the map M → M^* has cokernel ℤ/2. For a nonsymmetric form left and right versions differ.
origin: derived tensors-r.contraction 055.pairing
compute: products with the Gram matrix and its inverse.
engines: none
formal: mathlib LinearMap.BilinForm.toDual [Mathlib/LinearAlgebra/BilinearForm/Properties.lean:351] (over a field) ; new for the isomorphisms of tensor modules
needs: tensors-r.contraction 055.pairing
test: for g = diag(1,−1), e_2 ↦ −e_2^*. not: M ≅ M^* is available without g, naturally in M.
from: none ; survey 5.6

### tensors-r.tensor-rank
kind: method
statement: For t ∈ M_1⊗…⊗M_k over a field the rank is the least r with t a sum of r pure tensors v_1⊗…⊗v_k. For k = 2 it is the matrix rank; subadditive; invariant under ∏GL(M_i); it can drop under field extension for k ≥ 3, and over ℝ, ℂ sets {rank ≤ r} need not be closed (border rank). It is unrelated to the number p+q of slots, which some engines call tensor rank.
as-functor: Core of tuples (M_i,t) → ℕ.
why: field; finite rank exists as M is finite free.
origin: derived tensors-r.tensor-product
compute: k = 2: elimination; k = 3: NP-hard over finite fields and undetermined in simple cases, so only bounds by flattenings are methods.
engines: none
formal: mathlib Holor.cprank, Holor.cprankMax_upper_bound (rank of a tensor given by its coordinate array) ; new for tensors in M_1⊗…⊗M_k and the comparison with the matrix rank
needs: tensors-r.tensor-product matrices-r.rank
test: e_1⊗e_1+e_2⊗e_2 has rank 2. not: e_1⊗e_1⊗e_2+e_1⊗e_2⊗e_1+e_2⊗e_1⊗e_1 has rank 2 (it is 3).
from: m:based:tensor_rank ; Sage's tensor_rank returns p+q

### tensors-r.base-change
kind: functor
statement: φ : R → S gives T^{p,q}(S⊗M) ≅ S⊗T^{p,q}(M) compatible with products, contractions, permutations and wedge products.
as-functor: natural isomorphism of functors on Core(FiniteFree_R).
why: finite free for the dual slots.
origin: derived 059.base-change tensors-r.tensor-space
compute: φ on components.
engines: Sage: change_ring (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L1665)
formal: mathlib TensorProduct.AlgebraTensorModule.distribBaseChange (one tensor product) [Mathlib/LinearAlgebra/TensorProduct/Tower.lean:454] ; new for mixed tensors
needs: 059.base-change tensors-r.tensor-space
test: the class of 2e_1⊗e_1 in T^{2,0}(𝔽_2²) is 0. not: symmetrisation S extends to R = 𝔽_2.
from: m:based:base_extend

