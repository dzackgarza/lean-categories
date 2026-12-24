# 056-coord: Modules with a chosen finite ordered basis and all linear maps
objects: triples (n, M, b) with b : R^n ≅ M, as in 054-based-module.
morphisms: all R-linear maps M → N. Matrices are not the morphisms: a matrix represents a morphism relative to the two chosen bases (056.matrix-of-map). Matrix conventions: columns are images of basis vectors, matrices act on column vectors; R is commutative wherever the product of matrices over R is used, and left modules over a noncommutative R use matrices over R^op.
kind: chosen
paired-with: 059-finite-rank-modules; the functor 056.forget-to-finite-free is an equivalence, choice 059.choose-basis
equality: maps by their matrices in fixed bases, decidable when equality in R is; objects are isomorphic iff R^n ≅ R^m, which for rings with invariant basis number means n = m.
forgets-to: 056.forget-to-finite-free 056.to-indexed
parallel-routes: from 054 to 059 directly (054.to-finite-free) and through this category: cell 056.based-square. To 057 through 055 and through 059: cell 056.free-square.

### 056.from-based
kind: functor
statement: Basis-preserving maps are linear maps: 054 → 056, identity on objects, faithful for R ≠ 0, not full; the matrix of the image of σ is the 0/1 matrix with a single 1 in each column.
as-functor: BasedModule_fin(R) → Coord_fin(R), identity on objects.
why: R ≠ 0 for faithfulness.
origin: native
compute: forget σ.
engines: none
formal: lean-categories LeanCategories.Modules.Coord.fromBasedModule (R commutative) ; new for a noncommutative ring
needs: 054.basis
test: σ : Fin 2 → Fin 1 gives the matrix (1 1). not: the matrix (1 2) comes from a map of 054.
from: none ; api:055-A01 at I = Fin n

### 056.to-indexed
kind: functor
statement: The inclusion of finite ordered bases into indexed bases, fully faithful.
as-functor: Coord_fin(R) → Coord(R).
why: none
origin: native
compute: relabelling n ↦ Fin n.
engines: none
formal: lean-categories LeanCategories.Modules.Coord (I = Fin n, R commutative) ; new for the functor and a noncommutative ring
needs: 054.to-indexed 055.from-based
test: Hom(ℤ²,ℤ³) is the same group in both. not: ℤ[x] with monomials lies in the essential image.
from: api:056-A01 leaf:056-r01

### 056.forget-to-finite-free
kind: functor
statement: (n,M,b) ↦ M, f ↦ f to finite free modules; fully faithful and surjective on objects, hence an equivalence. A quasi-inverse is a choice of basis for each module.
as-functor: equivalence Coord_fin(R) → FiniteFree_R.
why: none
origin: native
compute: forget b.
engines: none
formal: lean-categories LeanCategories.Modules.Coord.toFiniteRankModuleCat (R commutative) ; new for a noncommutative ring
needs: 054.basis 059.finite-free
test: Hom((ℤ²,b),(ℤ²,b')) = End(ℤ²) for all b, b'. not: the functor is an isomorphism of categories (ℤ has two bases, so two objects over it).
from: api:056-A01 leaf:056-r01

### 056.based-square
kind: cell
statement: 056.forget-to-finite-free ∘ 056.from-based = 054.to-finite-free.
as-functor: identity natural isomorphism.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: 056.from-based 056.forget-to-finite-free 054.to-finite-free
test: the swap gives the same map of ℤ² by both routes. not: the composite is an equivalence.
from: none ; coherence of A054-2

### 056.free-square
kind: cell
statement: 056.to-indexed then 055.forget-to-free equals 056.forget-to-finite-free then 059.forget-to-free.
as-functor: identity natural isomorphism of functors Coord_fin(R) → Free_R.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: 056.to-indexed 056.forget-to-finite-free 055.forget-to-free 059.forget-to-free
test: both send (ℤ²,e) to the free module ℤ². not: the two composites differ by the matrix of b.
from: none ; coherence of A056-1

### 056.coordinates
kind: comparison
statement: The functor V : (n,M,b) ↦ R^n, f ↦ b'⁻¹ f b, together with the isomorphisms b⁻¹ : M ≅ R^n; on underlying sets U(M) ≅ U(R)^n. The square with the matrix [f]: coordinates of f(x) are [f]·(coordinates of x).
as-functor: natural isomorphism from 056.forget-to-finite-free followed by the inclusion in Mod_R to V, natural for all linear maps f, because V is defined to carry f to its coordinate map.
why: n finite: then coordinates are all of R^n.
origin: derived 054.coordinates 052.source-comparison
compute: stored, or one linear solve in an ambient R^m.
engines: Sage: coordinates (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L2816) ; Oscar: coordinates (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Posur.jl#L455) ; Hecke: coordinates (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/FPModuleDedekind.jl#L145) ; GAP: Coefficients (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L490) ; AbstractAlgebra: coordinates (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Module.jl#L371)
formal: mathlib Module.Basis.equivFun [Mathlib/LinearAlgebra/Basis/Defs.lean:220]
needs: 054.coordinates 052.source-comparison 056.forget-to-finite-free
test: with b = ((1,0),(1,1)) the vector (5,3) ↦ (2,3). not: b ↦ (U(M) ≅ U(R)^n) is the same map for all bases of M.
from: api:054-A03 leaf:054-r03 m:based:coordinate_vector m:based:coordinates m:based:vector api:025-A14 leaf:025-r14 ; the module-level form used by 046.enumeration transports

### 056.matrix-of-map
kind: comparison
statement: R commutative, bases b of M (length n), c of N (length m). [f]_{c,b} ∈ Mat_{m×n}(R) has entry (i,j) = c_i^*(f(b_j)). The map Hom_R(M,N) → Mat_{m×n}(R) is an R-linear isomorphism; the inverse sends A to x ↦ c(A·b⁻¹(x)).
as-functor: isomorphism of R-modules for each pair of objects, i.e. 056.equivalence-matrices on hom sets.
why: R commutative; for left modules over a general ring the same formula lands in Mat_{m×n}(R^op). Finite n, m: the array is finite.
origin: derived 055.coordinate-map matrices-r.matrix
compute: evaluate f on n vectors and take coordinates.
engines: Sage: matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L2198) ; Oscar: matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2421) ; AbstractAlgebra: matrix (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L8031) ; GAP: MappingGeneratorsImages (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd#L1533)
formal: mathlib LinearMap.toMatrix [Mathlib/LinearAlgebra/Matrix/ToLin.lean:636]
needs: 055.coordinate-map 056.coordinates matrices-r.matrix
test: f(x,y) = (x+y,y) has matrix [[1,1],[0,1]] in the standard bases. not: its matrix has rows (1,0),(1,1) in this convention.
from: api:056-A01 leaf:056-r01 api:056-A02 leaf:056-r02 op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods.matrix m:based:matrix m:based:FreeModuleMorphism m:based:MatrixMorphism m:based:MatrixMorphism_abstract m:based:FreeModuleHomspace m:based:FiniteRankFreeModuleMorphism m:based:representation_matrix m:based:matrix_method cat:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets cat:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods

### 056.composition
kind: cell
statement: For f : M → N, g : N → P with bases b_M, b_N used for f and b'_N used for g: [g f]_{b_P,b_M} = [g]_{b_P,b'_N} · (b'_N⁻¹ b_N) · [f]_{b_N,b_M}. For b_N = b'_N the middle factor is 1 and the product is the ordinary one.
as-functor: 056.matrix-of-map is compatible with composition: functoriality of 056.equivalence-matrices, with the comparison isomorphism id_N between (N,b_N) and (N,b'_N).
why: none
origin: derived 055.composition 055.change-of-basis
compute: two matrix products.
engines: Oscar: compose (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubQuoHom.jl#L950)
formal: mathlib LinearMap.toMatrix_comp (R commutative) [Mathlib/LinearAlgebra/Matrix/ToLin.lean:812] ; new for a noncommutative ring
needs: 056.matrix-of-map 056.change-of-basis 055.composition
test: with b_N = (e_0,e_1), b'_N = (e_1,e_0) the middle factor is the swap. not: [g]_{b_P,b'_N}[f]_{b_N,b_M} = [gf] for all b_N, b'_N.
from: api:056-A02 leaf:056-r02

### 056.change-of-basis
kind: method
statement: For bases b, b̃ of M of lengths n and ñ, P = [id_M]_{b̃,b} is invertible, its column j is the b̃-coordinate vector of b_j; x̃ = P x for coordinate vectors, and the basis vectors satisfy b_j = Σ_i P_ij b̃_i. Then [f]_{c̃,b̃} = Q [f]_{c,b} P⁻¹ with Q = [id_N]_{c̃,c}.
as-functor: the action of the groupoid of bases of M and N on matrices; for M = N, c = b it is conjugation P A P⁻¹.
why: none
origin: derived 055.change-of-basis 056.matrix-of-map
compute: one inversion or solve over R.
engines: none
formal: mathlib Module.Basis.toMatrix, basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix (R commutative) [Mathlib/LinearAlgebra/Matrix/Basis.lean:54, Mathlib/LinearAlgebra/Matrix/Basis.lean:204] ; new for a noncommutative ring
needs: 056.matrix-of-map 055.change-of-basis
test: for b = ((1,0),(1,1)) and b̃ = e, P = [[1,1],[0,1]]. not: coordinates transform by the same matrix as basis vectors, x̃ = P⁻¹x.
from: m:based:change_of_basis m:based:set_change_of_basis m:based:common_basis m:based:isomorphism_with_fixed_basis api:055-A03

### 056.equivalence-matrices
kind: comparison
statement: R commutative. (n,M,b) ↦ n, f ↦ [f] is an equivalence of categories Coord_fin(R) → Mat(R), with inverse n ↦ (n,R^n,e), A ↦ (x ↦ Ax). The composite Mat(R) → Mat(R) is the identity and the other composite is isomorphic to the identity by b⁻¹.
as-functor: equivalence of categories; surjective on objects, full, faithful.
why: R commutative, else replace Mat(R) by Mat(R^op).
origin: derived 056.matrix-of-map matrices-r.to-modules
compute: no algorithm beyond 056.matrix-of-map.
engines: none
formal: mathlib LinearMap.toMatrix' (the linear equivalence on maps) [Mathlib/LinearAlgebra/Matrix/ToLin.lean:388], CategoryTheory.Mat (the category of matrices) ; new for the equivalence of categories
needs: 056.matrix-of-map 056.composition matrices-r.to-modules
test: over ℤ the object (ℤ²,((1,0),(1,1))) goes to 2 and is isomorphic to (ℤ²,e). not: two maps with equal matrices in some bases are equal maps.
from: none ; api:056-A01, survey 5.3

### 056.dual
kind: constructor
statement: R commutative. (n,M,b) ↦ (n,M^*,b^*), f ↦ f^* is a contravariant equivalence of Coord_fin(R) with [f^*]_{b^*,c^*} = [f]_{c,b}ᵀ; the double dual is naturally isomorphic to the identity by x ↦ (φ ↦ φ(x)).
as-functor: Coord_fin(R)^op ≃ Coord_fin(R), lifting transpose on Mat(R).
why: finite bases: for R^(ℕ) the map M → M^{**} is not surjective. Over noncommutative R the dual is a module over R^op.
origin: derived 054.dual-basis 025.dual matrices-r.transpose
compute: transposition.
engines: Sage: dual (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/filtered_vector_space.py#L1143) ; Hecke: dual (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Dual.jl#L225) ; Oscar: dual (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/Methods.jl#L453)
formal: mathlib LinearMap.toMatrix_transpose [Mathlib/LinearAlgebra/Matrix/Dual.lean:35]
needs: 054.dual-basis 025.dual 056.matrix-of-map matrices-r.transpose
test: the dual of (x,y) ↦ x+y has matrix with one column (1,1). not: [f^*] is the conjugate transpose over ℂ.
from: m:based:dual m:based:ReflexiveModule_abstract m:based:ReflexiveModule_base

### 056.tensor
kind: cell
statement: R commutative. [f⊗g] in the lexicographic bases b_j⊗b'_l is the Kronecker product [f]⊗[g].
as-functor: 056.equivalence-matrices is strong monoidal for 054.tensor and matrices-r.kronecker.
why: R commutative.
origin: derived 054.tensor matrices-r.kronecker
compute: entrywise products.
engines: AbstractAlgebra: kronecker_product (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1832) ; Sage: tensor_product (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L9923)
formal: mathlib TensorProduct.toMatrix_map [Mathlib/LinearAlgebra/TensorProduct/Matrix.lean:42]
needs: 054.tensor matrices-r.kronecker 056.matrix-of-map
test: [2]⊗[3] = [6]. not: [f⊗g] = [f][g].
from: m:based:tensor_product

### 056.direct-sum
kind: cell
statement: In concatenated bases [f⊕g] is the block diagonal matrix, and a map ⊕M_j → ⊕N_i is the block matrix ([f_ij]) with f_ij = π_i f ι_j; blocks multiply like entries.
as-functor: 056.equivalence-matrices preserves biproducts; finite biproducts of modules correspond to addition of sizes.
why: finite families, so that sums equal products.
origin: derived 054.direct-sum matrices-r.biproduct
compute: block copy.
engines: Sage: block_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L1785) ; AbstractAlgebra: block_diagonal_matrix (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L588)
formal: mathlib LinearMap.toMatrix_prodMap (two summands, R commutative) [Mathlib/LinearAlgebra/Matrix/ToLin.lean:1015] ; new for general blocks and a noncommutative ring
needs: 054.direct-sum matrices-r.biproduct 056.matrix-of-map
test: the projection ℤ⊕ℤ² → ℤ is (1 0 0). not: [f⊕g] = [f]+[g].
from: m:based:direct_sum

### 056.hom-basis
kind: constructor
statement: R commutative. Hom_R(M,N) has the ordered basis E_ij : b_k ↦ δ_jk c_i, i < m, j < n, so it is again an object, of length mn; the matrix entries are its coordinates and Hom(M,N) ≅ N⊗M^* with E_ij = c_i⊗b_j^*.
as-functor: internal hom of Coord_fin(R); f ↦ g f h acts by [g]·−·[h].
why: finite n: for M = R^(ℕ) the module Hom(M,R) ≅ R^ℕ need not be free (R = ℤ).
origin: derived 054.dual-basis 054.tensor 025.hom-module
compute: index arithmetic.
engines: Sage: hom (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3148) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; AbstractAlgebra: matrix_space (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L8598)
formal: mathlib Module.Basis.linearMap [Mathlib/LinearAlgebra/Matrix/ToLin.lean:1173]
needs: 056.matrix-of-map 025.hom-module 054.dual-basis 054.tensor
test: Hom(ℤ²,ℤ³) has length 6. not: rank Hom(ℤ²,ℤ³) = 5.
from: m:based:FreeModuleHomspace m:based:FreeModuleEndset m:based:endomorphism m:based:FiniteRankFreeModuleEndomorphism cat:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets.Endset.ElementMethods m:based:FreeModuleHomset

### 056.general-linear-group
kind: comparison
statement: For (n,M,b), f ↦ [f]_{b,b} is an isomorphism of rings End_R(M) ≅ M_n(R) and of groups GL(M) ≅ GL_n(R) (R commutative). Two bases give isomorphisms that differ by conjugation with P ∈ GL_n(R).
as-functor: for each object an isomorphism; on the core of 059 only the outer class is independent of the basis.
why: same basis on both sides: with different source and target bases f ↦ [f]_{c,b} is not multiplicative.
origin: derived 056.matrix-of-map 056.change-of-basis
compute: matrix inverse.
engines: Oscar: general_linear_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Groups/matrices/MatGrp.jl#L899)
formal: mathlib LinearMap.toMatrixAlgEquiv [Mathlib/LinearAlgebra/Matrix/ToLin.lean:861]
needs: 056.matrix-of-map 056.change-of-basis matrices-r.matrix-ring
test: x ↦ −x on ℤ² corresponds to −1 in every basis. not: End(M) ≅ M_n(R) is independent of b (conjugate [[1,1],[0,1]] by the swap).
from: m:based:FreeModuleLinearGroup m:based:general_linear_group m:based:FreeModuleAutomorphism m:based:automorphism m:based:identity_map m:based:identity

### 056.based-submodule
kind: constructor
statement: Let L ⊆ M be a submodule with a chosen basis (v_1,…,v_k), written by its coordinate matrix B ∈ Mat_{n×k}(R) of rank k in the basis b. Then L with v is an object, its inclusion is a morphism with matrix B, and x ∈ L iff B y = [x] is solvable, with y the coordinates in v. Two matrices B, B' give the same L iff B' = B U with U ∈ GL_k(R). k = 0 gives L = 0; L = M iff k = n and B is invertible; over a field n − k is the codimension of L.
as-functor: functor from pairs (object, based submodule) to arrows of Coord_fin(R); equality of submodules is column equivalence.
why: k finite by the ambient n when R is a PID; for R = ℤ/4 the submodule 2R ⊆ R is not free and is no object.
origin: derived 053.span-basis 056.matrix-of-map
compute: field, ℤ, k[x]: solve with 056.solution; free generators from 056.canonical-submodule-basis.
engines: Sage: span_of_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L4284) ; Sage: submodule_with_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L4355) ; Oscar: sub (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubquoModuleElem.jl#L480) ; AbstractAlgebra: sub (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L785) ; Hecke: sub (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L1185)
formal: mathlib Module.Basis.span [Mathlib/LinearAlgebra/Basis/Basic.lean:173]
needs: 053.span-basis 056.matrix-of-map matrices-r.solve
test: (1,1) in the lattice with basis (1,1),(0,2) has coordinates (1,0). not: (0,1) lies in that lattice.
from: m:based:span_of_basis m:based:submodule_with_basis m:based:FreeModule_submodule_with_basis_pid m:based:FreeModule_submodule_with_basis_field m:based:FreeModule_submodule_with_basis_integer m:based:FreeModule_submodule_pid m:based:FreeModule_submodule_field m:based:basis_matrix m:based:echelon_coordinates m:based:echelon_coordinate_vector m:based:user_to_echelon_matrix m:based:echelon_to_user_matrix m:based:has_user_basis m:based:new_basis m:based:FreeModule_generic m:based:FreeModule_generic_pid m:based:FreeModule_generic_domain m:based:FreeModule_generic_field m:based:zero_submodule m:based:zero_subspace m:based:subspace m:based:is_subspace m:based:ambient m:based:ambient_vector_space m:based:is_ambient m:based:is_full m:based:codimension

### 056.canonical-submodule-basis
kind: constructor
statement: R a PID with chosen representatives of associates and of residues modulo each nonzero element (ℤ: positive, 0 ≤ r < d; k[x]: monic, smaller degree) and M based of length n. Every submodule L ⊆ M has exactly one basis in Hermite form relative to b; over a field it is the reduced echelon basis. So L = L' iff the two bases are equal.
as-functor: bijection from submodules of M to Hermite matrices without zero vectors, for fixed (n,M,b); not natural for automorphisms of M.
why: PID: over ℤ[x] the ideal (2,x) of R¹ has no basis. The representatives are needed for uniqueness only.
origin: derived matrices-r.hermite-form 056.based-submodule
compute: Euclidean domains with computable division; ℤ, 𝔽_q[x], ℚ[x], fields.
engines: Sage: echelonized_basis_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L2744) ; AbstractAlgebra: hnf (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6044) ; Hecke: hnf (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LinearAlgebra/FakeFmpqMat.jl#L345) ; PARI/GP 2.15.4: mathnf (built-in help ?mathnf) ; GAP: BaseIntMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L333)
formal: mathlib Submodule.basisOfPid (existence of a basis; the Hermite condition is new) [Mathlib/LinearAlgebra/FreeModule/PID.lean:304]
needs: matrices-r.hermite-form 056.based-submodule
test: ⟨(2,4),(1,3)⟩ ⊆ ℤ² has canonical rows (1,1),(0,2). not: its canonical rows are (1,3),(0,2).
from: m:based:echelonized_basis_matrix m:based:echelonized_basis m:based:echelonize m:based:FreeModule_ambient_pid m:based:is_equal_subspace api:058-A02 leaf:058-r02

### 056.adapted-bases
kind: constructor
statement: R a PID, (n,M,b), L ⊆ M a submodule of rank k. There are a basis (m_1,…,m_n) of M and nonzero d_1 | … | d_k with (d_1 m_1,…,d_k m_k) a basis of L. The d_i are unique up to units and depend only on (M,L); the bases are not unique.
as-functor: object-level choice; the ideals (d_i) are a functor from the core of pairs (M ⊇ L) to chains of ideals.
why: PID: for L = (2,x) ⊆ ℤ[x] there is no basis of L at all.
origin: derived matrices-r.smith-form 056.based-submodule
compute: ℤ, k[x] with computable k: Smith form with transformations; m = columns of U⁻¹.
engines: AbstractAlgebra: snf_with_transform (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6372) ; GAP: SmithNormalFormIntegerMatTransforms (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L190) ; PARI/GP 2.15.4: matsnf (built-in help ?matsnf)
formal: mathlib Submodule.smithNormalForm [Mathlib/LinearAlgebra/FreeModule/PID.lean:518]
needs: matrices-r.smith-form 056.based-submodule
test: L = ⟨(2,0),(0,3)⟩ ⊆ ℤ² has d = (1,6). not: the given basis (2,0),(0,3) with d = (2,3) is an answer with d_1 | d_2.
from: m:based:index_in m:based:elementary_divisors

### 056.restrict
kind: method
statement: For f : M → N, a based submodule (L,v) of M and a based submodule (L',v') of N with f(L) ⊆ L', the restriction f|_L^{L'} has the unique matrix X with B' X = [f] B. For M = N and L invariant it is the matrix of f on L.
as-functor: functor from arrows of pairs (module, based submodule) to arrows of Coord_fin(R).
why: f(L) ⊆ L' for the codomain; uniqueness of X because v' is a basis.
origin: derived 056.based-submodule 056.solution
compute: linear solving over R.
engines: Sage: restrict (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6098) ; Sage: restrict_codomain (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6200) ; Sage: restrict_domain (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6168)
formal: mathlib LinearMap.restrict [Mathlib/Algebra/Module/Submodule/LinearMap.lean:212]
needs: 056.based-submodule 056.solution
test: x ↦ (x_1+x_2,x_2) restricted to ℤe_1 is the identity. not: it restricts to ℤe_2.
from: m:based:restrict m:based:restrict_domain m:based:restrict_codomain

### 056.solution
kind: method
statement: For f : M → N and y ∈ N, the fibre f⁻¹(y) is empty or a coset x_0+ker f. In coordinates: solve [f]x = [y]. A particular solution is a selection; the coset is determined.
as-functor: fibre functor over pointed targets; transported from matrices-r.solve by 056.equivalence-matrices.
why: none
origin: derived matrices-r.solve 056.matrix-of-map
compute: as matrices-r.solve.
engines: Sage: solve_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L427) ; AbstractAlgebra: preimage (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/MapTypes.jl#L109) ; Oscar: preimage (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/SubQuoHom.jl#L575) ; GAP: PreImagesRepresentative (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/mapping.gd#L1057)
formal: mathlib LinearMap.ker [Mathlib/Algebra/Module/Submodule/Ker.lean:61]
needs: matrices-r.solve 056.matrix-of-map
test: x_1+2x_2 = 3 in ℤ²: (3,0)+ℤ(−2,1). not: 2x = 1 has a solution in ℤ.
from: m:based:inverse_image m:based:preimage m:based:kernel m:based:image op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods.kernel op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods.image m:based:is_injective m:based:is_surjective m:based:is_bijective m:based:nullity m:based:rank

### 056.standard-pairing
kind: method
statement: For (n,M,b), R commutative, the symmetric bilinear form ⟨x,y⟩_b = Σ x_i y_i with Gram matrix 1 in b; it induces b_i ↦ b_i^* : M ≅ M^*. For R = ℂ with conjugation the sesquilinear version is Σ x̄_i y_i.
as-functor: natural for isomorphisms with orthogonal matrix, P Pᵀ = 1; so it is structure from b, not from M.
why: R commutative for bilinearity.
origin: derived 055.pairing 054.dual-basis
compute: ring arithmetic.
engines: Sage: dot_product (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L2580) ; AbstractAlgebra: dot (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/NCRings.jl#L391) ; Sage: hermitian_inner_product (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L3525)
formal: mathlib dotProduct [Mathlib/Data/Matrix/Mul.lean:81]
needs: 055.pairing 054.dual-basis
test: ⟨(1,2),(3,4)⟩ = 11. not: ⟨x,x⟩ = 0 implies x = 0 over ℂ for the bilinear form ((1,i)).
from: m:based:dot_product m:based:inner_product m:based:hermitian_inner_product m:based:pairwise_product m:based:inner_product_matrix m:based:gram_matrix m:based:uses_ambient_inner_product m:based:act_on_polynomial

### 056.coordinatewise-product
kind: method
statement: The multiplication (x_i)(y_i) = (x_i y_i) on R^n transported along b: M becomes a commutative R-algebra isomorphic to R^n with unit Σ b_i.
as-functor: natural for permutations of the basis; if R≠0 has only the idempotents 0,1 no other change of basis keeps the product, since the algebra automorphisms of R^n are then the permutations.
why: R commutative for a commutative algebra; the formula needs only a ring.
origin: derived 056.coordinates 020.limit
compute: ring arithmetic.
engines: Sage: pairwise_product (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L2895)
formal: mathlib Module.Basis.equivFun with the ring structure of functions Fin n → R [Mathlib/LinearAlgebra/Basis/Defs.lean:220]
needs: 056.coordinates 020.limit
test: (1,2)(3,4) = (3,8). not: the product is independent of the basis (in ℤ² with (1,0),(1,1)).
from: m:based:pairwise_product

### 056.cross-product
kind: method
statement: On R^3, R commutative: x × y = (x_2y_3−x_3y_2, x_3y_1−x_1y_3, x_1y_2−x_2y_1). It is alternating, satisfies Jacobi, ⟨x×y,z⟩ = det(x,y,z), and [x]_× is the skew matrix of y ↦ x×y. It is the composite of ∧ : M×M → Λ²M, the volume isomorphism Λ²M ≅ M^* and the standard pairing M^* ≅ M. In dimension 7 the octonion product gives an analogous alternating product, depending on a chosen Fano-plane labelling and without Jacobi.
as-functor: equivariant for SO_3(R): g(x×y) = gx×gy; for g ∈ GL_3: gx×gy = det(g) g^{-T}(x×y).
why: n = 3: for a commutative ring and other n the composite Λ²M ≅ M^* does not exist (rank n(n−1)/2 = n only for n = 3 or 0).
origin: derived 056.standard-pairing 025.dual
compute: ring arithmetic.
engines: Sage: cross_product (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L2702) ; Sage: cross_product_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L2812)
formal: mathlib crossProduct, cross_self, jacobi_cross, triple_product_eq_det ; new for the factorization through Λ²M≅M^* and for dimension 7
needs: 056.standard-pairing 056.coordinates
test: e_1×e_2 = e_3. not: × is associative ((e_1×e_1)×e_2 = 0 ≠ e_1×(e_1×e_2) = −e_2).
from: m:based:cross_product m:based:cross_product_matrix

