# component-arrays: Tensors with components in a chosen basis
objects: tuples (M, b, (p,q), t) with b an ordered basis of length n of a finite free R-module M, R commutative, and t ∈ T^{p,q}(M); equivalently, by component-arrays.components, arrays (t^{i_1…i_p}_{j_1…j_q}) ∈ R^{n^{p+q}}.
morphisms: isomorphisms g : M ≅ N with g_*t = t', the bases being unconstrained; so an object is isomorphic to every other basis of the same tensor, and arrays are related by component-arrays.transformation-law.
kind: chosen
paired-with: tensors-r; functor component-arrays.forget-basis, an equivalence; choice 059.choose-basis
equality: arrays in the same basis entry by entry; arrays in different bases are compared after component-arrays.transformation-law
forgets-to: component-arrays.forget-basis 056.forget-to-finite-free
parallel-routes: to Core of finite free modules by component-arrays.forget-basis then tensors-r.forget-to-modules and by forgetting t then 056.forget-to-finite-free: cell component-arrays.forget-square

### component-arrays.components
kind: comparison
statement: t^{i_1…i_p}_{j_1…j_q} = t(b_{i_1}^*,…,b_{i_p}^*,b_{j_1},…,b_{j_q}) are the coordinates of t in the basis b_{i_1}⊗…⊗b_{i_p}⊗b_{j_1}^*⊗…⊗b_{j_q}^* of T^{p,q}(M). t ↦ array is an isomorphism T^{p,q}(M) ≅ R^{n^{p+q}} for fixed b.
as-functor: isomorphism of modules for each (M,b), natural for maps carrying b to b'.
why: finite basis for the dual basis.
origin: derived 054.dual-basis 054.tensor 056.coordinates tensors-r.multilinear-forms
compute: storage of n^{p+q} entries or of the nonzero ones.
engines: SymPy: MutableDenseNDimArray (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/tensor/array/dense_ndim_array.py#L183)
formal: mathlib Basis.piTensorProduct, Module.Basis.dualBasis (the basis of the tensor power; the coordinates are its repr)
needs: 054.dual-basis 054.tensor 056.coordinates tensors-r.multilinear-forms
test: for t = b_1⊗b_2^*: t^1_2 = 1, all others 0. not: the array of t is the same in all bases for type (1,1) and t = b_1⊗b_2^*.
from: m:based:components m:based:tensor_from_comp cap:tensor-free-modules.tensors-and-components m:based:items

### component-arrays.from-components
kind: constructor
statement: An array (c^{I}_{J}) and a basis b give t = Σ c^I_J b_I⊗b_J^*; inverse to component-arrays.components.
as-functor: inverse isomorphism.
why: none
origin: derived component-arrays.components
compute: sums of n^{p+q} terms.
engines: none
formal: mathlib Basis.piTensorProduct (for any finite number of slots; the inverse of its repr)
needs: component-arrays.components
test: the array δ^i_j gives id_M ∈ T^{1,1}(M) in every basis. not: the array δ_{ij} gives the same element of T^{0,2}(M) in every basis.
from: m:based:tensor_from_comp m:based:set_comp m:based:add_comp m:based:del_other_comp m:based:copy_from

### component-arrays.forget-basis
kind: functor
statement: (M,b,(p,q),t) ↦ (M,(p,q),t), fully faithful and surjective on objects, an equivalence; a quasi-inverse chooses a basis for each M.
as-functor: equivalence of groupoids over Core(FiniteFree_R).
why: choice: a quasi-inverse chooses a basis of every module at once.
origin: native
compute: forget b.
engines: none
formal: new: from Module.Basis and TensorPower
needs: component-arrays.components tensors-r.tensor-space
test: arrays (1) in basis e and (1/4) in basis 2e of ℚ for t = e⊗e ∈ T^{2,0} have the same image. not: the functor is injective on objects.
from: m:based:common_basis m:based:pick_a_basis m:based:set_default_basis m:based:default_basis

### component-arrays.forget-square
kind: cell
statement: Both routes to finite free modules return M.
as-functor: identity natural isomorphism.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: component-arrays.forget-basis tensors-r.forget-to-modules 056.forget-to-finite-free
test: both give ℤ² for a tensor on (ℤ²,e). not: the component is the matrix of b.
from: none ; coherence of the two forgetful routes

### component-arrays.transformation-law
kind: cell
statement: Two bases with b_j = Σ_i P_ij b̃_i (P = 056.change-of-basis): t̃^{i'…}_{j'…} = Σ P_{i'i}⋯ t^{i…}_{j…} (P⁻¹)_{jj'}⋯: one factor P for each vector slot and one factor P⁻¹ for each form slot. An array attached to every basis comes from a tensor iff it satisfies this law.
as-functor: descent: T^{p,q}(M) = GL_n-equivariant maps from bases to arrays.
why: P invertible.
origin: derived 056.change-of-basis tensors-r.transport component-arrays.components
compute: p+q matrix multiplications along slots.
engines: SymPy: replace_with_arrays (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/tensor/tensor.py#L2304)
formal: mathlib Module.Basis.toMatrix_mulVec_repr, Module.Basis.toMatrix_mul_toMatrix_flip (one slot); new the law for several slots and the descent statement
needs: 056.change-of-basis tensors-r.transport component-arrays.components
test: for type (1,1) it is PAP⁻¹, for (0,2) it is P⁻ᵀGP⁻¹. not: for type (0,2) it is PGP⁻¹.
from: m:based:common_basis m:based:change_of_basis m:based:FreeModuleBasis m:based:set_change_of_basis

### component-arrays.contraction-formula
kind: cell
statement: Components of tensors-r operations: (t⊗s)^{II'}_{JJ'} = t^I_J s^{I'}_{J'}; contraction Σ_k t^{…k…}_{…k…}; permutation of slots permutes indices; f(v)^i = Σ_j f^i_j v^j; matrix product for (1,1)∘(1,1). A repeated index, once up and once down, is summed (Einstein convention); an expression is well formed iff every other index occurs once and equally on both sides.
as-functor: component-arrays.components intertwines the natural transformations of tensors-r with array operations.
why: one upper and one lower index: Σ_i v^i w^i depends on the basis.
origin: derived tensors-r.contraction tensors-r.tensor-product tensors-r.permute-slots component-arrays.components
compute: loops over n^{number of distinct indices} terms; the order of contractions changes the cost, not the result.
engines: SymPy: tensorcontraction (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/tensor/array/arrayop.py#L138) ; SymPy: tensorproduct (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/tensor/array/arrayop.py#L26) ; Sage: trace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3638)
formal: mathlib Matrix.mul_apply, Matrix.mulVec (the case of matrices); new contraction and product of general component arrays
needs: tensors-r.contraction tensors-r.tensor-product tensors-r.permute-slots component-arrays.components
test: Σ_k δ^k_k = n·1_R. not: Σ_i v^iw^i is independent of the basis.
from: m:based:contract m:based:trace m:based:tensor_product

### component-arrays.symmetric-storage
kind: comparison
statement: An array symmetric in k indices of equal variance is determined by its entries with i_1 ≤ … ≤ i_k (C(n+k−1,k) numbers), an alternating one (antisymmetric and 0 at every repeated index) by those with i_1 < … < i_k (C(n,k) numbers), any choice of these being allowed. The alternating numbers are the coordinates in b_{i_1}∧…∧b_{i_k} under tensors-r.alternating-tensors.
as-functor: isomorphisms Sym-arrays ≅ R^{C(n+k−1,k)}, Alt-arrays ≅ R^{C(n,k)}.
why: 0 at repeated indices: truth, for R=𝔽_2 antisymmetric arrays are the symmetric ones.
origin: derived component-arrays.components tensors-r.symmetric-tensors tensors-r.alternating-tensors
compute: index sorting with sign.
engines: none
formal: mathlib Module.Basis.exteriorPower (alternating case), Matrix.IsSymm (two symmetric indices); new the symmetric case for k indices
needs: component-arrays.components tensors-r.symmetric-tensors tensors-r.alternating-tensors
test: ω = 3b_1^*∧b_2^* has ω_12 = 3, ω_21 = −3. not: ω_12 = 3/2 for this ω in the determinant convention.
from: m:based:symmetries m:based:symmetrize m:based:antisymmetrize m:based:TensorFreeSubmoduleBasis_sym m:based:irange

### component-arrays.flattening
kind: method
statement: A partition of the slots into two groups A, B turns the array into an n^{|A|}×n^{|B|} matrix; its rank over a field does not depend on the basis and is a lower bound for tensors-r.tensor-rank. The tuple of ranks for A a single slot is the multilinear rank.
as-functor: natural isomorphism ⊗_A⊗⊗_B; the rank is a function on Core.
why: field for the rank.
origin: derived component-arrays.components matrices-r.rank
compute: reindexing and elimination.
engines: SymPy: permutedims (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/tensor/array/arrayop.py#L360)
formal: mathlib Matrix.rank (of the resulting matrix) ; new for the flattening of an array
needs: component-arrays.components matrices-r.rank tensors-r.tensor-rank
test: e_1⊗e_1⊗e_1+e_2⊗e_2⊗e_2 has multilinear rank (2,2,2). not: the tensor rank equals the largest flattening rank for all tensors (W = e_1⊗e_1⊗e_2+e_1⊗e_2⊗e_1+e_2⊗e_1⊗e_1).
from: m:based:tensor_rank

