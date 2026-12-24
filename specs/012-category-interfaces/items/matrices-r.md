# matrices-r: Matrices over a ring R (finite index sets or natural numbers)
objects: natural numbers n; equivalently finite sets J, the skeleton being n ↔ Fin n. R is any ring; items that need commutativity, a field or a PID say so.
morphisms: Hom(n,m) = Mat_{m×n}(R), arrays with m rows and n columns; composition is the matrix product BA for A ∈ Hom(n,m), B ∈ Hom(m,p); identities 1_n. A matrix is not a linear map: it gives one by matrices-r.to-modules, and a linear map gives one after bases are chosen (056.matrix-of-map).
kind: both-none (the entries are the whole datum: the standard basis is part of the definition of R^n, and nothing is chosen for a module)
paired-with: none; compare 056-coord (based modules, linear maps) and 059-finite-rank-modules through matrices-r.equivalence-finite-free
equality: A = B iff sizes and all entries agree, decidable when equality in R is. Weaker relations with their own names: row equivalence UA, equivalence UAV, similarity PAP⁻¹, congruence PAPᵀ, with U, V, P invertible.
forgets-to: matrices-r.to-modules matrices-r.entries
parallel-routes: to Sets, the array R^{m×n} (matrices-r.entries) and the hom set of linear maps through matrices-r.to-modules: cell matrices-r.to-modules (its bijection on hom sets). Underlying module of n by matrices-r.to-modules then 025.forget-to-sets and R^n as a product of sets: the identity.

### matrices-r.matrix
kind: constructor
statement: A ∈ Mat_{I×J}(R) is a function I×J → R on finite sets I (rows) and J (columns), (i,j) ↦ a_ij. Any function gives a matrix, and m = 0 or n = 0 are allowed: then there is exactly one matrix, and matrices 0×2 and 0×3 are different objects.
as-functor: Mat_{I×J}(−) : Rings → Sets is R ↦ U(R)^{I×J}; a ring map acts on entries.
why: finite index sets so that the product is a finite sum; column-finite arrays for infinite sets are 055.coordinate-map.
origin: native
compute: every ring with stored elements.
engines: Sage: matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L2198) ; AbstractAlgebra: matrix (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L8031) ; Hecke: matrix (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Dual.jl#L320) ; GAP: Matrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matobj2.gd#L1412) ; Macaulay2: matrix (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/matrix-doc.m2#L8)
formal: mathlib Matrix.of (functions as matrices), CategoryTheory.Mat (the category of matrices with finite types as objects; a map X → Y is a matrix X×Y and f ≫ g is f*g, so transposed to the convention here)
needs: 001.map 001.product
test: the function (i,j) ↦ i+j on Fin 2 × Fin 2 is [[0,1],[1,2]]. not: the 0×2 and 0×3 matrices over ℤ are equal.
from: api:001-A46 api:001-A54 leaf:001-r46 leaf:001-r54 m:based:matrix m:based:Matrix m:based:MatrixSpace m:based:matrix_space m:based:Matrix_integer_dense cap:matrices.arithmetic cap:matrices.core-and-backends m:based:dimensions m:based:dims m:based:ncols m:based:nrows m:based:matrix_from_rows m:based:column_matrix m:based:vector m:based:FreeModuleElement m:based:FreeModuleElement_generic_dense cap:modules.vector-backends m:based:FreeModuleElement_generic_sparse

### matrices-r.entries
kind: comparison
statement: The underlying set of Mat_{I×J}(R) is U(R)^{I×J}. A bijection I×J ≅ Fin(mn), row by row or column by column, turns a matrix into a list; vec stacks columns, and vec(AXB) = (Bᵀ⊗A)·vec(X) for commutative R. Cardinality |R|^{mn}. An enumeration is that of a finite product of copies of U(R), transported.
as-functor: natural isomorphism in R of functors to Sets; for abelian groups Mat_{I×J}(R) ≅ R^{I×J}.
why: R commutative for the vec identity only; finiteness for |R|^{mn} as a finite power.
origin: derived 001.product 005.cardinality 046.product-traversal
compute: index arithmetic mn ↔ (i,j).
engines: Sage: list (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L121) ; Macaulay2: reshape (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/Hom.m2#L106)
formal: mathlib Matrix.of, Matrix.vec (stacks columns), Matrix.kronecker_mulVec_vec (the identity vec(AXB)), Matrix.card_matrix (cardinality)
needs: matrices-r.matrix 001.product 005.cardinality 046.product-traversal
test: vec [[1,2],[3,4]] = (1,3,2,4). not: |Mat_{2×2}(𝔽_2)| = 8.
from: m:based:list m:based:values m:based:cardinality m:based:is_finite m:based:get m:based:set m:based:copy m:based:coordinates m:based:dense_coefficient_list m:based:dict_to_list

### matrices-r.submatrix
kind: method
statement: For maps p : I' → I, q : J' → J the matrix A[p,q] with entries a_{p(i'),q(j')}; rows, columns, windows, deletions, permuted copies and repetitions are special cases. A[p,q] = P A Q with the 0/1 matrices of p and q. Submatrices compose: A[p,q][p',q'] = A[pp',qq'].
as-functor: contravariant functor FinSet^op × FinSet^op → Sets, (I,J) ↦ Mat_{I×J}(R), natural in R.
why: none
origin: derived 001.compose
compute: index lookup.
engines: Sage: matrix_from_rows_and_columns (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L2179) ; AbstractAlgebra: sub (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L785) ; Macaulay2: submatrix (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/submatrix-doc.m2#L148) ; GAP: ExtractSubMatrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matobj2.gd#L1039) ; PARI/GP 2.15.4: matrix slices A[a..b,c..d], vecextract (operators)
formal: mathlib Matrix.submatrix, Matrix.submatrix_submatrix, Matrix.one_submatrix_mul, Matrix.mul_submatrix_one (multiplication by 0/1 matrices)
needs: matrices-r.matrix 001.compose
test: rows (2,1) and column 1 of [[1,2],[3,4]] give (3,1)ᵀ. not: det A[p,p] = det A for every map p : Fin n → Fin n.
from: m:based:submatrix m:based:matrix_from_rows m:based:matrix_from_columns m:based:matrix_from_rows_and_columns m:based:matrix_window m:based:delete_rows m:based:delete_columns m:based:row m:based:column m:based:rows m:based:columns m:based:dense_columns m:based:dense_rows m:based:sparse_columns m:based:sparse_rows m:based:reverse_rows_and_columns m:based:list_from_positions m:based:insert_row m:based:set_block m:based:set_row m:based:set_column m:based:diagonal

### matrices-r.composition
kind: method
statement: (BA)_ik = Σ_j b_ij a_jk with 1_n = (δ_ij); associative and unital. Row i of BA is Σ_j b_ij·(row j of A); column k is B·(column k of A).
as-functor: composition of the category Mat(R); preadditive (bilinear).
why: finite middle index set, so the sum exists.
origin: native
compute: O(n³) ring operations or a fast multiplication for large sizes.
engines: AbstractAlgebra: mul! (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1200) ; all six engines: * (operator)
formal: mathlib Matrix.mul_apply, Matrix.mul_assoc, Matrix.one_mul, Matrix.mul_one
needs: matrices-r.matrix
test: [[1,1],[0,1]]² = [[1,2],[0,1]]. not: AB = BA for all 2×2 matrices.
from: m:based:identity_matrix m:based:set_to_product m:based:scale m:based:linear_combination_of_rows m:based:linear_combination_of_columns m:based:identity m:based:one m:based:is_one m:based:commutator m:based:anticommutator

### matrices-r.additive-structure
kind: method
statement: Mat_{m×n}(R) with entrywise sum is an R-R-bimodule, (rAs)_ij = r a_ij s; it is free as left module with basis the matrix units E_ij, and E_ij E_kl = δ_jk E_il. For commutative R composition is R-bilinear.
as-functor: Mat(R) is a preadditive category, R-linear for commutative R.
why: none
origin: derived 025.product matrices-r.matrix
compute: entrywise.
engines: Sage: basis (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L1814) ; AbstractAlgebra: matrix_space (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L8598) ; Macaulay2: elementary (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Bruns.m2#L91)
formal: mathlib Matrix.stdBasis, Matrix.single_mul_single_same, Matrix.single_mul_single_of_ne (products of matrix units)
needs: matrices-r.composition 025.product
test: E_12E_21 = E_11. not: E_12E_12 = E_12.
from: m:based:zero_matrix m:based:elementary_matrix m:based:zero m:based:zero_vector m:based:sum m:based:linear_combination m:based:add_to_entry m:based:rescale_row m:based:rescale_col m:based:identity_matrix m:based:basis m:based:is_zero

### matrices-r.to-modules
kind: functor
statement: n ↦ R^n (columns), A ↦ (x ↦ Ax). For commutative R this is a fully faithful R-linear functor Mat(R) → Mod_R: Mat_{m×n}(R) ≅ Hom_R(R^n,R^m). For any ring it is fully faithful into right R-modules, since A(xr) = (Ax)r; for left R-modules use Mat(R^op) → Mod_R, where the product of entries is that of R^op. Standard basis vectors: A e_j is column j.
as-functor: fully faithful functor, additive, preserving finite biproducts; essential image the finite free modules.
why: for left modules over noncommutative R the map x ↦ Ax is not left linear: A(rx) ≠ r(Ax) for 1×1 matrices a with ar ≠ ra.
origin: native
compute: matrix–vector product.
engines: Sage: linear_transformation (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/vector_space_morphism.py#L338) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; AbstractAlgebra: module_homomorphism (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/ModuleHomomorphism.jl#L257) ; GAP: LeftModuleHomomorphismByMatrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/vspchom.gd#L167)
formal: mathlib Matrix.mulVecLin, Matrix.mulVecLin_mul, Matrix.toLin' (bijection for commutative R), Matrix.toLinearMapRight' (row vectors, any R) ; new for the functor on the category of matrices
needs: matrices-r.composition 025.free 025.product 025.hom-module
test: [[1,2],[3,4]]·(1,1)ᵀ = (3,7)ᵀ. not: (BA)x = A(Bx) for all square A, B.
from: m:based:hom api:052-A03 cap:matrices.arithmetic m:based:linear_combination_of_columns cap:tensor-free-modules.free-rank-and-maps api:025-A03 leaf:025-r03 ; Sage acts on rows from the right: x ↦ xA is the transpose convention, also Mathlib CategoryTheory.Mat

### matrices-r.equivalence-finite-free
kind: comparison
statement: matrices-r.to-modules is an equivalence Mat(R) ≃ FiniteFree_R (R commutative; for general R onto finite free right modules). An inverse needs a chosen basis of every finite free module: it is the composite of 059.choose-basis and 056.equivalence-matrices, and A ↦ [x ↦ Ax] is the identity.
as-functor: equivalence of categories, without a canonical inverse.
why: finite free: a finitely generated module such as ℤ/2 has no matrix category model of this kind; presentations-r is the replacement.
origin: derived matrices-r.to-modules 059.choose-basis 056.equivalence-matrices
compute: as 059.choose-basis.
engines: none
formal: new: from Matrix.toLin' and Module.finBasis
needs: matrices-r.to-modules 059.choose-basis 056.equivalence-matrices
test: the module of integer solutions of x+y+z = 0 corresponds to 2. not: Mat(ℤ) → Mod_ℤ is an equivalence.
from: api:059-A02 ; survey 5.3

### matrices-r.matrix-ring
kind: comparison
statement: M_n(R) = End_{Mat(R)}(n) is a ring; for commutative R an R-algebra isomorphic to End_R(R^n). Its centre is Z(R)·1_n for n ≥ 1; its two-sided ideals are M_n(I) for two-sided ideals I. Morita: R^n⊗− : Mod_R ≃ Mod_{M_n(R)} for n ≥ 1.
as-functor: functor Rings → Rings, R ↦ M_n(R).
why: n ≥ 1: M_0(R) = 0 is Morita equivalent to 0 only.
origin: derived matrices-r.composition 020.matrix-ring-as-endomorphisms
compute: ring arithmetic.
engines: Sage: MatrixSpace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L426) ; AbstractAlgebra: matrix_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/MatRing.jl#L1056) ; GAP: MatrixAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd#L2039)
formal: mathlib Matrix.scalar [Mathlib/Data/Matrix/Basic.lean:213]
needs: matrices-r.composition matrices-r.additive-structure
test: the centre of M_2(ℤ) is ℤ·1. not: M_2(k) has a two-sided ideal different from 0 and itself.
from: m:based:MatrixSpace m:based:is_scalar m:based:characteristic m:based:mutate m:based:matrix_space

### matrices-r.unit-group
kind: comparison
statement: GL_n(R) = Aut_{Mat(R)}(n) = {A : AB = BA = 1 for some B}. For commutative R: A ∈ GL_n(R) iff det A ∈ R^×. R ↦ GL_n(R) is a functor to groups, and row equivalence, equivalence, similarity and congruence are orbits of GL_m, GL_m×GL_n, GL_n, GL_n.
as-functor: functor Rings → Groups; for commutative rings representable by ℤ[x_ij,1/det].
why: R commutative for the determinant test.
origin: derived matrices-r.matrix-ring matrices-r.determinant 020.multiplicative-monoid
compute: matrices-r.inverse.
engines: Oscar: general_linear_group (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Groups/matrices/MatGrp.jl#L899)
formal: mathlib Matrix.isUnit_iff_isUnit_det [Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:126]
needs: matrices-r.matrix-ring matrices-r.determinant
test: [[2,1],[1,1]] ∈ GL_2(ℤ). not: [[2,0],[0,1]] ∈ GL_2(ℤ).
from: m:based:is_invertible m:based:is_singular m:based:is_unimodular m:based:general_linear_group m:based:random_unimodular_matrix

### matrices-r.biproduct
kind: constructor
statement: n+m is the biproduct of n and m: injections (1,0)ᵀ, (0,1)ᵀ and projections (1,0), (0,1). A map ⊕n_j → ⊕m_i is a block matrix (A_ij), and block matrices multiply by (BA)_ik = Σ_j B_ij A_jk. Horizontal and vertical concatenation are the copairing and the pairing.
as-functor: finite biproducts in Mat(R); Mat(R) is the free additive category on the one-object category R.
why: finite: no infinite biproducts exist.
origin: native
compute: copying.
engines: Sage: block_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L1785) ; Sage: augment (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L1779) ; Sage: stack (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L1486) ; AbstractAlgebra: hcat (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7675) ; AbstractAlgebra: vcat (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7616)
formal: mathlib Matrix.fromBlocks, Matrix.fromBlocks_multiply (2×2 blocks), Matrix.fromRows, Matrix.fromCols (concatenations), CategoryTheory.Mat_.hasFiniteBiproducts (biproducts in the matrix category of a preadditive category) ; new for CategoryTheory.Mat itself
needs: matrices-r.composition
test: (A|B)·(x,y)ᵀ = Ax+By. not: [[A,B],[C,D]] with square blocks has determinant det A det D − det B det C (A = D = 0, B = C = 1_2: the determinant is 1).
from: m:based:block_matrix m:based:block_sum m:based:augment m:based:stack m:based:concatenate m:based:direct_sum m:based:subdivide m:based:subdivision m:based:subdivisions m:based:subdivision_entry

### matrices-r.block-diagonal
kind: constructor
statement: diag(A_1,…,A_k) = ⊕A_i; products, transposes, determinants (∏det A_i for square blocks), traces and ranks over a field are computed blockwise. A matrix decomposes as ⊕ along partitions of rows and columns iff the entries off the blocks vanish; the finest such partition is given by the connected components of the bipartite graph of nonzero entries.
as-functor: ⊕ on morphisms of Mat(R).
why: none
origin: derived matrices-r.biproduct
compute: connected components of a finite graph.
engines: Sage: block_diagonal_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L2222) ; AbstractAlgebra: block_diagonal_matrix (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L588) ; SymPy: connected_components_decomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5599)
formal: mathlib Matrix.blockDiagonal [Mathlib/Data/Matrix/Block.lean:348]
needs: matrices-r.biproduct
test: det diag([2],[[0,1],[1,0]]) = −2. not: the minimal polynomial of diag(A,B) is the product of those of A and B.
from: m:based:block_diagonal_matrix m:based:diagonal_matrix

### matrices-r.diagonal
kind: constructor
statement: diag(d_1,…,d_n) = Σ d_i E_ii; a ring homomorphism R^n → M_n(R), with inverse on units by d_i⁻¹. The diagonal of a matrix is (a_ii)_{i<min(m,n)}.
as-functor: ring map natural in R; its image for a field is a maximal commutative subalgebra.
why: none
origin: derived matrices-r.additive-structure
compute: copying.
engines: Sage: diagonal_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L678) ; AbstractAlgebra: diagonal_matrix (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L8305) ; Macaulay2: diagonalMatrix (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/diagonalMatrix-doc.m2#L6) ; PARI/GP 2.15.4: matdiagonal (built-in help ?matdiagonal) ; GAP: DiagonalMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1844)
formal: mathlib Matrix.diagonal [Mathlib/Data/Matrix/Diagonal.lean:55]
needs: matrices-r.additive-structure
test: diag(1,2)·diag(3,4) = diag(3,8). not: the diagonal of AB is the product of the diagonals of A and B.
from: m:based:diagonal_matrix m:based:diagonal m:based:is_diagonal m:based:is_scalar

### matrices-r.elementary-operations
kind: method
statement: Row operations are left multiplications: T_ij(r) = 1+rE_ij (i ≠ j) adds r·row j to row i; swaps are permutation matrices; D_i(u) scales row i by a unit u. Column operations are the corresponding right multiplications. T_ij(r)⁻¹ = T_ij(−r); [T_ij(r),T_jk(s)] = T_ik(rs) for distinct i,j,k. Over a field or Euclidean domain these generate GL_n.
as-functor: for n ≥ 3 the homomorphism from the Steinberg group St_n(R), presented by the relations above, to GL_n(R), natural in R; image E_n(R).
why: Euclidean or field for generation: for some PIDs and Dedekind domains SL_n(R) ≠ E_n(R).
origin: derived matrices-r.composition matrices-r.additive-structure
compute: O(n) operations each.
engines: Sage: elementary_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L1129) ; AbstractAlgebra: add_row (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7479) ; AbstractAlgebra: multiply_row (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7575) ; AbstractAlgebra: swap_rows (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7234) ; Macaulay2: rowAdd (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/mutablemat.m2#L157) ; Macaulay2: columnAdd (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/mutablemat.m2#L164) ; Macaulay2: rowSwap (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/mutablemat.m2#L127)
formal: mathlib Matrix.transvection, Matrix.transvection_mul_transvection_same, Matrix.swap, Matrix.rowScale, Matrix.RowEquivalent, Matrix.Pivot.exists_list_transvec_mul_diagonal_mul_list_transvec (generation over a field) ; new for the commutator relation and Euclidean domains
needs: matrices-r.composition matrices-r.additive-structure
test: T_12(3)·[[1,0],[0,1]] = [[1,3],[0,1]]. not: scaling a row by 2 is an elementary operation over ℤ.
from: m:based:elementary_matrix m:based:add_multiple_of_row m:based:add_multiple_of_column m:based:rescale_row m:based:rescale_col m:based:scale m:based:swap_rows m:based:swap_columns m:based:with_added_multiple_of_row m:based:with_added_multiple_of_column m:based:with_rescaled_row m:based:with_rescaled_col m:based:with_swapped_rows m:based:with_swapped_columns m:based:set_row_to_multiple_of_row m:based:set_col_to_multiple_of_col m:based:with_row_set_to_multiple_of_row m:based:with_col_set_to_multiple_of_col ; the set-to-multiple variants with source ≠ target row are singular matrices, not in GL_n

### matrices-r.permutation-matrix
kind: constructor
statement: For σ ∈ S_n the matrix P_σ with P_σ e_j = e_{σ(j)}; P_{στ} = P_σP_τ, P_σ⁻¹ = P_σᵀ, det P_σ = sgn σ. P_σA permutes rows, AP_σ permutes columns. More generally a map or partial injection of finite sets gives a 0/1 matrix.
as-functor: functor from finite sets (or finite partial injections) to Mat(R); restricted to bijections a homomorphism S_n → GL_n(R), injective for R ≠ 0.
why: none
origin: derived matrices-r.to-modules 001.map
compute: index permutation.
engines: GAP: PermutationMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1757) ; Sage: permute_rows_and_columns (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L2951)
formal: mathlib PEquiv.toMatrix [Mathlib/Data/Matrix/PEquiv.lean:57]
needs: matrices-r.submatrix matrices-r.composition
test: P_(12) = [[0,1],[1,0]]. not: P_{στ} = P_τP_σ in this convention for all σ, τ.
from: m:based:permute_rows m:based:permute_columns m:based:permute_rows_and_columns m:based:with_permuted_rows m:based:with_permuted_columns m:based:with_permuted_rows_and_columns

### matrices-r.transpose
kind: functor
statement: (Aᵀ)_ij = a_ji. For commutative R: (BA)ᵀ = AᵀBᵀ, (Aᵀ)ᵀ = A, and ᵀ is the duality n ↦ (R^n)^* in dual standard bases. For any R it is an isomorphism Mat(R)^op ≅ Mat(R^op). The anti-transpose is JAᵀJ with J the reversal permutation.
as-functor: contravariant involution of Mat(R), identity on objects, lifting 025.dual.
why: commutative: over ℍ, (BA)ᵀ ≠ AᵀBᵀ for 1×1 matrices i, j.
origin: native
compute: index swap.
engines: Sage: transpose (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L5745) ; AbstractAlgebra: transpose (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1789) ; GAP: TransposedMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1118) ; Macaulay2: transpose (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/TensorComplexes.m2#L2012) ; Sage: antitranspose (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L5796)
formal: mathlib Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.transposeRingEquiv (square, commutative R), RingEquiv.mopMatrix (square, any R) ; new for the anti-transpose
needs: matrices-r.composition 025.dual
test: [[1,2],[3,4]]ᵀ = [[1,3],[2,4]]. not: (AB)ᵀ = AᵀBᵀ.
from: m:based:transpose m:based:transposed m:based:antitranspose m:based:T

### matrices-r.conjugate-transpose
kind: functor
statement: For a ring R with an anti-automorphism ⁻ of order ≤ 2 (complex conjugation, quaternion conjugation), A* = (ā_ji): (BA)* = A*B*, A** = A. It is a contravariant involution of Mat(R) over any such R; entrywise conjugation Ā is covariant for commutative R.
as-functor: dagger structure on Mat(R).
why: the involution is data; without it the notion does not exist.
origin: derived matrices-r.transpose matrices-r.entry-map
compute: conjugation in R.
engines: Sage: conjugate_transpose (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L16163) ; Macaulay2: conjugate (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc_arithmetic.m2#L106)
formal: mathlib Matrix.conjTranspose, Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose
needs: matrices-r.transpose matrices-r.entry-map
test: over ℂ, [[i,1]]* = (−i,1)ᵀ. not: (iA)* = iA* for all complex A.
from: m:based:conjugate m:based:conjugate_transpose m:based:H m:based:is_hermitian m:based:C

### matrices-r.base-change
kind: functor
statement: A ring map φ : R → S gives the functor Mat(R) → Mat(S), n ↦ n, A ↦ (φ(a_ij)). It commutes with ⊕, ᵀ, ⊗, det, tr, characteristic polynomial, adjugate and minors, and corresponds to 025.extension-of-scalars under matrices-r.to-modules. It does not commute with rank, kernels, Smith form or minimal polynomial.
as-functor: strict functor Rings → Cat, R ↦ Mat(R).
why: φ a ring map: entrywise application of other maps is .entry-map.
origin: derived 025.extension-of-scalars
compute: apply φ to each entry.
engines: Sage: change_ring (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L1665) ; AbstractAlgebra: change_base_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7790) ; Macaulay2: promote (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/promote-doc.m2#L113)
formal: mathlib RingHom.mapMatrix [Mathlib/Data/Matrix/Basic.lean:648]
needs: matrices-r.to-modules 025.extension-of-scalars
test: det([[1,2],[3,4]] mod 2) = −2 mod 2 = 0. not: rank(A mod 2) = rank A for all integer matrices.
from: m:based:change_ring m:based:base_extend m:based:mod m:based:base_ring m:based:matrix_over_field m:based:coordinate_ring

### matrices-r.entry-map
kind: method
statement: For any map of sets g : U(R) → U(S) the matrix (g(a_ij)); additive for additive g; compatible with products only for ring maps (matrices-r.base-change). Maps with g(0) = 0 preserve supports of sparse matrices. For a derivation D of commutative R: D(AB) = D(A)B + A D(B).
as-functor: Sets → Sets on entries, U(R)^{I×J} → U(S)^{I×J}.
why: none
origin: derived 001.map matrices-r.entries
compute: entrywise.
engines: Sage: apply_map (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2905) ; AbstractAlgebra: map_entries (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7866) ; SymPy: applyfunc (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L2328)
formal: mathlib Matrix.map [Mathlib/LinearAlgebra/Matrix/Defs.lean:121]
needs: matrices-r.entries
test: d/dt [[t,t²]] = [[1,2t]]. not: entrywise squaring is multiplicative on M_2(ℤ).
from: m:based:apply_map m:based:apply_morphism m:based:derivative m:based:subs m:based:integral ; integral applies an antiderivative or a definite integral to each entry

### matrices-r.hadamard-product
kind: method
statement: (A∘B)_ij = a_ij b_ij, a commutative R-algebra structure on Mat_{m×n}(R) for commutative R, with unit the all-ones matrix. A∘B is the principal submatrix of A⊗B on the diagonal index pairs. For positive semidefinite real A, B, A∘B is positive semidefinite.
as-functor: product ring R^{I×J}; natural in R; invariant under simultaneous row and column permutations, not under GL.
why: R commutative for commutativity.
origin: derived matrices-r.entries 020.limit
compute: entrywise.
engines: Sage: elementwise_product (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L1318) ; SymPy: hadamard_product (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/expressions/hadamard.py#L22)
formal: mathlib Matrix.hadamard, Matrix.hadamard_comm, Matrix.PosSemidef.hadamard (positive semidefinite matrices over ℝ or ℂ)
needs: matrices-r.entries
test: [[1,2]]∘[[3,4]] = [[3,8]]. not: A∘1_n = A.
from: m:based:elementwise_product

### matrices-r.kronecker
kind: functor
statement: R commutative. (A⊗B)_{(i,k),(j,l)} = a_ij b_kl, of size mp×nq; (A⊗B)(C⊗D) = AC⊗BD. tr(A⊗B) = tr A tr B; det(A⊗B) = (det A)^q (det B)^n for A ∈ M_n, B ∈ M_q; rank multiplies over a field; A⊗B ≅ B⊗A by permutation matrices.
as-functor: symmetric monoidal structure on Mat(R) with n⊗m = nm and unit 1; matrices-r.to-modules is strong monoidal.
why: commutative for the interchange law.
origin: derived 025.tensor matrices-r.to-modules
compute: mnpq products.
engines: AbstractAlgebra: kronecker_product (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1832) ; Sage: tensor_product (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L9923) ; GAP: KroneckerProduct (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1239) ; Macaulay2: tensor (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_modules.m2#L512)
formal: mathlib Matrix.kronecker, Matrix.mul_kronecker_mul, Matrix.trace_kronecker, Matrix.det_kronecker ; new for the rank and A⊗B ≅ B⊗A
needs: matrices-r.to-modules matrices-r.composition 025.tensor
test: [2]⊗[[1,1]] = [[2,2]]. not: det(A⊗B) = det A det B for all 2×2 A, B.
from: m:based:tensor_product

### matrices-r.special-shapes
kind: constructor
statement: Named matrices given by a formula for entries: ones (1); Toeplitz t_{i−j}; Hankel h_{i+j}; circulant c_{(j−i) mod n}; Hilbert 1/(i+j+1); Lehmer min(i,j)/max(i,j) with indices from 1; zero patterns {a_ij ≠ 0}. Circulants form the commutative algebra R[x]/(x^n−1).
as-functor: for circulants an injective ring map R[x]/(x^n−1) → M_n(R), x ↦ cyclic shift; for the others maps of sets.
why: the integers occurring as denominators must be units: 1,…,2n−1 for the n×n Hilbert matrix, 1,…,n for the Lehmer matrix.
origin: derived matrices-r.matrix
compute: evaluation of the formula.
engines: Sage: toeplitz (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L3897) ; Sage: hankel (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L3943) ; Sage: circulant (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L1522) ; Sage: hilbert (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L3829) ; Sage: lehmer (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L954) ; Sage: ones_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L1036)
formal: mathlib Matrix.circulant, Matrix.circulant_mul_comm (circulants) ; new for the Toeplitz, Hankel, Hilbert and Lehmer matrices and for the isomorphism with R[x]/(x^n−1)
needs: matrices-r.matrix
test: the circulant of (1,2,3) has second row (3,1,2). not: every Toeplitz matrix is circulant.
from: m:based:toeplitz m:based:hankel m:based:circulant m:based:hilbert m:based:lehmer m:based:ones_matrix m:based:zero_pattern_matrix

### matrices-r.vandermonde
kind: constructor
statement: R commutative, V(x_1,…,x_n) = (x_i^{j−1}): det V = ∏_{i<j}(x_j−x_i). V represents evaluation of polynomials of degree < n at x_1,…,x_n in the basis 1,x,…,x^{n−1}; it is invertible iff all differences x_j−x_i are units.
as-functor: natural in R; the matrix of a map from polynomials of degree < n to R^n.
why: R commutative for the evaluation to be a ring map.
origin: derived matrices-r.matrix
compute: powers; inverse by Lagrange interpolation.
engines: Sage: vandermonde (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L3863)
formal: mathlib Matrix.det_vandermonde [Mathlib/LinearAlgebra/Vandermonde.lean:223]
needs: matrices-r.determinant
test: det V(1,2,4) = 6. not: V(1,3) is invertible over ℤ.
from: m:based:vandermonde

### matrices-r.companion
kind: constructor
statement: For monic f = x^n+c_{n−1}x^{n−1}+…+c_0 over commutative R the matrix C(f) of multiplication by x on R[x]/(f) in the basis 1,x,…,x^{n−1}: ones below the diagonal and last column (−c_0,…,−c_{n−1}). Its characteristic and minimal polynomials are f. Other conventions are its transpose and reversed-basis form, all similar to C(f).
as-functor: map from monic polynomials to matrices, natural in R; R[x]/(f) as object of endomorphism-modules with chosen basis.
why: f monic so that R[x]/(f) is free of rank n.
origin: derived 056.matrix-of-map
compute: copying coefficients.
engines: Sage: companion_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L2302) ; PARI/GP 2.15.4: matcompanion (built-in help ?matcompanion) ; GAP: CompanionMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/upoly.gd#L228)
formal: lean-categories LeanCategories.Algebra.companionMatrix
needs: 056.matrix-of-map 022.polynomial-ring
test: C(x²−x−1) = [[0,1],[1,1]]. not: C(f)C(g) = C(fg).
from: m:based:companion_matrix

### matrices-r.jordan-block
kind: constructor
statement: R commutative, λ ∈ R: J_n(λ) = λ1_n+N with N e_j = e_{j−1}, N e_1 = 0 (ones above the diagonal). (J_n(λ)−λ)^n = 0 and (J_n(λ)−λ)^{n−1} ≠ 0 for R ≠ 0. J_n(λ) is the matrix of x on R[x]/((x−λ)^n) in the basis (x−λ)^{n−1},…,x−λ,1. For f ∈ R[x], f(J_n(λ)) has k-th superdiagonal f^{[k]}(λ), the divided derivative.
as-functor: natural in (R,λ).
why: divided derivatives instead of f^{(k)}/k!, valid in every characteristic.
origin: derived matrices-r.companion
compute: copying.
engines: Sage: jordan_block (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L2259) ; SymPy: jordan_block (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L1241)
formal: lean-categories LeanCategories.Algebra.JordanBlock
needs: matrices-r.companion
test: J_2(3)² = [[9,6],[0,9]]. not: J_2(3) is similar to diag(3,3).
from: m:based:jordan_block

### matrices-r.outer-product
kind: method
statement: For x ∈ R^m, y ∈ R^n the matrix xyᵀ = (x_iy_j) of rank ≤ 1; R commutative: xyᵀ is the matrix of z ↦ ⟨y,z⟩x and the image of x⊗y under R^m⊗R^n ≅ Mat_{m×n}(R). Over a field a matrix has rank ≤ 1 iff it is of this form.
as-functor: bilinear map R^m×R^n → Mat_{m×n}(R), (gx)(hy)ᵀ = g(xyᵀ)hᵀ.
why: field (or UFD) for the converse: over k[a,b,c,d]/(ad−bc) the matrix [[a,b],[c,d]] has zero 2×2 minors and is no outer product.
origin: derived matrices-r.composition
compute: mn products.
engines: Sage: outer_product (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L3407)
formal: mathlib Matrix.vecMulVec [Mathlib/Data/Matrix/Mul.lean:652], Matrix.rank_vecMulVec_le ; new for the converse over a field
needs: matrices-r.composition matrices-r.transpose
test: (1,2)ᵀ(3,4) = [[3,4],[6,8]]. not: the identity 1_2 is an outer product over a field.
from: m:based:outer_product m:based:column_matrix

### matrices-r.rotation-matrices
kind: constructor
statement: Over ℝ, for x ≠ 0 there are rotations moving x onto a coordinate axis: the plane rotation in coordinates i, j with cos = x_j/ρ, sin = x_i/ρ, ρ² = x_i²+x_j² makes coordinate i zero and coordinate j equal to ρ. Composites of n−1 of them send x to ‖x‖e_k. The exact entries lie in the field with the needed square roots.
as-functor: object-level choice; not continuous in x at 0.
why: square roots: no rotation with rational entries sends (1,1) to a multiple of e_1, because √2 is irrational.
origin: derived matrices-r.composition
compute: exact over real quadratic closures; over floating point numbers an approximation.
engines: Sage: vector_on_axis_rotation_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L3647) ; Sage: ith_to_zero_rotation_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/special.py#L3720) ; SymPy: rot_givens (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/dense.py#L190)
formal: mathlib Matrix.orthogonalGroup [Mathlib/LinearAlgebra/UnitaryGroup.lean:322] (the group) ; new for the reduction by plane rotations
needs: matrices-r.composition matrices-r.symmetry-predicates
test: (3,4) ↦ (5,0) by [[3/5,4/5],[−4/5,3/5]]. not: a rotation can send (1,0) to (2,0).
from: m:based:vector_on_axis_rotation_matrix m:based:ith_to_zero_rotation_matrix

### matrices-r.sylvester
kind: constructor
statement: For f, g ∈ R[x], R commutative, of degree bounds m, n ≥ 1, the matrix of (u,v) ↦ uf+vg on polynomials of degrees < n and < m, of size m+n; its determinant is the resultant Res_{m,n}(f,g). For a field and exact degrees, the kernel has dimension deg gcd(f,g).
as-functor: natural in R for fixed degree bounds.
why: field and nonzero leading coefficient of f or g for the gcd statement; f = 0·x²+x, g = 0·x²+x+1 of bounds 2, 2 have resultant 0 and are coprime.
origin: derived 056.matrix-of-map matrices-r.determinant
compute: copying coefficients.
engines: Macaulay2: sylvesterMatrix (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Elimination.m2#L240) ; AbstractAlgebra: sylvester_matrix (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Poly.jl#L2897)
formal: mathlib Polynomial.sylvester, Polynomial.sylvesterMap, Polynomial.toMatrix_sylvesterMap', Polynomial.resultant, Polynomial.resultant_eq_zero_iff ; new for the dimension of the kernel
needs: 056.matrix-of-map matrices-r.determinant 022.polynomial-ring
test: Res(x²−1,x−2) = 3 up to the sign convention. not: Res(f,g) = 0 for coprime f, g of exact degrees over a field.
from: none ; survey 5.1

### matrices-r.blown-up
kind: constructor
statement: Let S be a commutative ring that is free over R with basis a_1,…,a_d. Restriction of scalars on finite free modules is A ↦ (block matrices of multiplication by a_ij) : Mat_{m×n}(S) → Mat_{md×nd}(R); it is a functor, det_R = N_{S/R}(det_S), tr_R = Tr_{S/R}(tr_S), and over fields rank multiplies by d.
as-functor: faithful functor Mat(S) → Mat(R), n ↦ nd, for the chosen basis; another basis gives an isomorphic functor.
why: S free of finite rank over R.
origin: derived 025.restriction-of-scalars 053.restriction-tower 056.matrix-of-map
compute: multiplication table of S.
engines: GAP: BlownUpMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1517) ; Hecke: restrict_scalars (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAss/AbsAlgAss.jl#L1012)
formal: mathlib Algebra.leftMulMatrix [Mathlib/LinearAlgebra/Matrix/ToLin.lean:1046]
needs: 025.restriction-of-scalars 053.restriction-tower 056.matrix-of-map
test: [i] over ℂ becomes [[0,−1],[1,0]]. not: it becomes diag(i,−i) over ℝ.
from: m:based:nonembedded_free_module

### matrices-r.polynomial-coefficients
kind: comparison
statement: Mat_{m×n}(R[x]) ≅ Mat_{m×n}(R)[x]: a matrix of polynomials is a polynomial with matrix coefficients, A = Σ x^k A_k. For m = n this is a ring isomorphism M_n(R[x]) ≅ M_n(R)[x] with x central.
as-functor: natural isomorphism in R.
why: finite matrices: a common degree bound exists.
origin: derived matrices-r.base-change
compute: regrouping coefficients.
engines: Sage: degree (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L1034) ; AbstractAlgebra: coeff (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/LaurentMPoly.jl#L606) ; Macaulay2: coefficients (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc_ringelement.m2#L132)
formal: mathlib matPolyEquiv [Mathlib/RingTheory/MatrixPolynomialAlgebra.lean:19]
needs: matrices-r.composition 022.polynomial-ring
test: [[x,1],[0,x²]] = E_12 + xE_11 + x²E_22. not: evaluation of Σ x^kA_k at a matrix B is multiplicative in A for all B.
from: m:based:degree

### matrices-r.jacobian
kind: constructor
statement: For f = (f_1,…,f_m) in k[x_1,…,x_n] (or smooth functions) J(f) = (∂f_i/∂x_j), with chain rule J(g∘f) = (J(g)∘f)·J(f). The gradient, Hessian (∂²f/∂x_i∂x_j), divergence tr J(F) and curl of F ∈ R³ (∂_2F_3−∂_3F_2, ∂_3F_1−∂_1F_3, ∂_1F_2−∂_2F_1) are read from J; curl(grad f) = 0 and div(curl F) = 0.
as-functor: functor from polynomial maps with a base point to Mat(k): (f,p) ↦ J(f)(p).
why: commuting partial derivatives give the last two identities.
origin: derived matrices-r.entry-map matrices-r.trace
compute: formal differentiation; for symbolic functions decided only up to the engine's simplification.
engines: SymPy: jacobian (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3866) ; Macaulay2: jacobian (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/jacobian-doc.m2#L6) ; Sage: curl (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L3086) ; Sage: div (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L3046)
formal: mathlib fderiv, fderiv_comp (smooth functions, as linear maps), Algebra.PreSubmersivePresentation.jacobiMatrix (relations of a presentation), MvPolynomial.pderiv_comm ; lean-categories LeanCategories/AlgebraicGeometry/HessianSingular.lean (the Hessian matrix of a polynomial at a point) ; new for the matrix of polynomials, its chain rule, divergence and curl
needs: matrices-r.entry-map matrices-r.composition matrices-r.trace
test: J(xy,x) = [[y,x],[1,0]]. not: J(g∘f) = J(f)·J(g).
from: m:based:derivative m:based:curl m:based:div

### matrices-r.commutator
kind: method
statement: [A,B] = AB−BA and {A,B} = AB+BA on M_n(R). [·,·] makes M_n(R) a Lie algebra gl_n(R) for commutative R; tr[A,B] = 0; [A,BC] = [A,B]C+B[A,C]; over a field of characteristic 0 a matrix of trace 0 is a commutator.
as-functor: functor from associative to Lie algebras applied to matrices-r.matrix-ring; equivariant for conjugation.
why: commutative R for bilinearity over R.
origin: derived matrices-r.composition matrices-r.additive-structure
compute: two products.
engines: Sage: commutator (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L2519) ; AbstractAlgebra: comm (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Groups.jl#L201)
formal: mathlib LieRing.of_associative_ring_bracket, LinearMap.trace_lie (for endomorphisms) ; new for the anticommutator and for matrices of trace 0 as commutators
needs: matrices-r.composition matrices-r.additive-structure matrices-r.trace
test: [E_12,E_21] = E_11−E_22. not: [A,B] = 0 implies A or B is scalar.
from: m:based:commutator m:based:anticommutator m:based:is_normal

### matrices-r.krylov
kind: method
statement: For A ∈ M_n(R) and x ∈ R^n the vectors x, Ax, A²x, … span the submodule R[A]x, the smallest A-stable submodule containing x. Over a field a basis is x,…,A^{d−1}x with d the degree of the monic generator of {f ∈ k[t] : f(A)x = 0}; for several vectors the union of such chains with independent leading parts.
as-functor: (A,x) ↦ R[A]x, natural for maps commuting with the actions: the cyclic submodule of endomorphism-modules.
why: field for a basis: over commutative R, Cayley–Hamilton still gives R[A]x = Rx+…+RA^{n−1}x, but this module need not be free (R = ℤ/4, n = 1, x = 2).
origin: derived endomorphism-modules.cyclic-submodule matrices-r.to-modules
compute: iterated products with elimination.
engines: Sage: krylov_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L19004) ; Sage: krylov_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L19504) ; Sage: krylov_kernel_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L19818) ; Sage: cyclic_subspace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L13176) ; Sage: maxspin (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6241) ; Sage: wiedemann (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L6294)
formal: mathlib Module.AEval (R^n as module over R[t], whose cyclic submodules are the spans here) ; new for the bases of Krylov vectors
needs: endomorphism-modules.cyclic-submodule matrices-r.to-modules matrices-r.row-echelon
test: for A = J_2(0), x = e_2 the span is k². not: for x = e_1 the span is k².
from: m:based:krylov_basis m:based:krylov_matrix m:based:krylov_kernel_basis m:based:cyclic_subspace m:based:maxspin m:based:iterates m:based:wiedemann m:based:decomp_seq

### matrices-r.trace
kind: method
statement: tr(A) = Σ a_ii for A ∈ M_n(R). It is additive, tr(rA) = r tr(A), and for commutative R tr(AB) = tr(BA) for A ∈ Mat_{m×n}, B ∈ Mat_{n×m}, so tr(PAP⁻¹) = tr A. tr(AB) = Σ a_ij b_ji can be computed without forming AB.
as-functor: natural transformation M_n(−) → U(−) of functors of R; for commutative R the universal linear map with f(AB) = f(BA) normalised by f(E_11) = 1.
why: commutative for cyclicity: 1×1 matrices a, b over ℍ.
origin: derived matrices-r.additive-structure
compute: n additions; tr(AB) in mn products.
engines: Sage: trace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3638) ; Sage: trace_of_product (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3674) ; AbstractAlgebra: tr (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1927) ; GAP: TraceMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L2180) ; Macaulay2: trace (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L270)
formal: mathlib Matrix.trace, Matrix.trace_add, Matrix.trace_smul, Matrix.trace_mul_comm, Matrix.trace_mul_cycle (for conjugation)
needs: matrices-r.additive-structure matrices-r.composition
test: tr [[1,2],[3,4]] = 5. not: tr(AB) = tr A tr B.
from: m:based:trace m:based:trace_of_product

### matrices-r.determinant
kind: method
statement: R commutative, A ∈ M_n(R): det A = Σ_σ sgn(σ)∏ a_{i,σ(i)}; the unique function of the columns that is multilinear, alternating and 1 on 1_n. det(AB) = det A det B, det Aᵀ = det A, det(1_0) = 1; Laplace expansion.
as-functor: natural transformation of functors CommRings → Monoids, M_n(−) → U(−); restricted to units GL_n → GL_1.
why: commutative: over ℍ the Leibniz sum is neither alternating nor multiplicative; the Dieudonné determinant of a division ring takes values in its abelianised units together with 0.
origin: native
compute: field: elimination; domain: fraction-free (Bareiss); ℤ: modular with Hadamard bound; any commutative ring: division-free (Samuelson–Berkowitz).
engines: Sage: det (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2206) ; AbstractAlgebra: det (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2844) ; Hecke: det (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LinearAlgebra/FakeFmpqMat.jl#L458) ; GAP: DeterminantMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L426) ; Macaulay2: determinant (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SparseResultants.m2#L1460) ; PARI/GP 2.15.4: matdet (built-in help ?matdet) ; SymPy: det (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3400)
formal: mathlib Matrix.det [Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:65]
needs: matrices-r.matrix matrices-r.composition matrices-r.transpose
test: det [[1,2],[3,4]] = −2. not: det(2A) = 2 det A for 2×2 matrices.
from: api:001-A47 leaf:001-r47 m:based:det m:based:determinant cap:matrices.core-and-backends

### matrices-r.minors
kind: method
statement: For I, J of size k the minor det A[I,J]. Cauchy–Binet: det (BA)[I,K] = Σ_J det B[I,J]·det A[J,K]. All minors of size k are the entries of the compound matrix.
as-functor: natural in R; functorial by Cauchy–Binet.
why: commutative as for the determinant.
origin: derived matrices-r.determinant matrices-r.submatrix
compute: C(m,k)C(n,k) determinants.
engines: Sage: minors (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2144) ; AbstractAlgebra: minors (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2982) ; Macaulay2: minors (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/minors-doc.m2#L6) ; Singular 4.3.2: minor (kernel command)
formal: new: Cauchy–Binet formula from Matrix.det
needs: matrices-r.determinant matrices-r.submatrix
test: the 2×2 minors of [[1,0,2],[0,1,3]] are 1, 3, −2. not: det(BA) = Σ_J det B[J,J]det A[J,J] for square A,B.
from: m:based:minors

### matrices-r.compound
kind: functor
statement: R commutative: C_k(A) = Λ^kA is the matrix of minors det A[I,J] in the lexicographic order of k-subsets. C_k(BA) = C_k(B)C_k(A), C_k(1) = 1, C_k(Aᵀ) = C_k(A)ᵀ, det C_k(A) = (det A)^{C(n−1,k−1)} for A ∈ M_n.
as-functor: functor Mat(R) → Mat(R), n ↦ C(n,k); the exterior power on finite free modules.
why: commutative.
origin: derived matrices-r.minors
compute: minors.
engines: AbstractAlgebra: exterior_power (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3076) ; Macaulay2: exteriorPower (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L224) ; Oscar: exterior_power (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ExteriorPowers/FreeModules.jl#L11) ; Singular 4.3.2: exteriorPower (matrix.lib)
formal: mathlib exteriorPower.map, exteriorPower.map_comp (on linear maps) ; new for the matrix of minors and its determinant
needs: matrices-r.minors
test: C_2(1_3) = 1_3. not: C_2(A+B) = C_2(A)+C_2(B).
from: m:based:exterior_power

### matrices-r.adjugate
kind: method
statement: R commutative: adj(A)_ij = (−1)^{i+j} det(A without row j and column i); A adj(A) = adj(A) A = det(A)1. adj(BA) = adj(A)adj(B); if f = det(x−A) = x^n+…+c_0 then adj(A) = (−1)^{n+1}(A^{n−1}+c_{n−1}A^{n−2}+…+c_1).
as-functor: natural in R; antihomomorphism M_n(R) → M_n(R); it is Λ^{n−1} up to the pairing Λ^{n−1}⊗Λ^1 → Λ^n.
why: commutative; n ≥ 1, with adj = [1] for n = 1.
origin: derived matrices-r.minors
compute: from the characteristic polynomial, division-free.
engines: Sage: adjugate (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10801) ; PARI/GP 2.15.4: matadjoint (built-in help ?matadjoint) ; SymPy: adjugate (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3388)
formal: mathlib Matrix.adjugate [Mathlib/LinearAlgebra/Matrix/Adjugate.lean:184]
needs: matrices-r.minors matrices-r.determinant
test: adj [[1,2],[3,4]] = [[4,−2],[−3,1]]. not: adj(A) = det(A)A⁻¹ defines adj for singular A.
from: m:based:adjugate

### matrices-r.determinantal-ideals
kind: method
statement: R commutative: D_k(A) = ideal generated by the k×k minors, D_0 = R, D_k = 0 for k > min(m,n). D_{k+1} ⊆ D_k; D_k(BAC) ⊆ D_k(A) with equality for invertible B, C; D_k(φ(A)) = φ(D_k(A))S. For coker A with n = number of rows, D_{n−i}(A) is the i-th Fitting ideal.
as-functor: functor from Mat arrows under equivalence (discrete groupoid) to decreasing chains of ideals, compatible with base change.
why: commutative.
origin: derived matrices-r.minors
compute: ideal generators always; equality of ideals needs ℤ, k[x] or Gröbner bases.
engines: AbstractAlgebra: minors (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2982) ; Macaulay2: minors (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/minors-doc.m2#L6) ; Sage: fitting_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L16849)
formal: mathlib MvPolynomial.determinantalIdeal [Mathlib/RingTheory/MvPolynomial/DeterminantalIdeal.lean:88] (generic matrix) ; new for a given matrix
needs: matrices-r.minors 047.ideal
test: for diag(2,6): D_1 = (2), D_2 = (12). not: D_1(A)D_1(A) = D_2(A) for all A.
from: m:based:fitting_ideal

### matrices-r.rank
kind: method
statement: Over a field k: rank A = dim im A = dim of the row space = largest k with D_k ≠ 0. Over a commutative domain it is the rank over the fraction field. Over a general commutative ring there are two numbers: the largest r with D_r(A) ≠ 0 and the largest r with Ann D_r(A) = 0 (McCoy). rank(BA) ≤ min(rank A, rank B); Sylvester: rank A+rank B−n ≤ rank(BA) for middle size n.
as-functor: over a field, functor from the groupoid of matrices under equivalence to ℕ; complete invariant for given size.
why: domain so that a fraction field exists; over ℤ/6 diag(2,3) has D_2 = 0, D_1 = R.
origin: derived matrices-r.determinantal-ideals 023.fraction-field
compute: elimination over exact fields; modular methods with certificate over ℤ. For floating point numbers the rank is not computable, only the number of singular values above a tolerance.
engines: Sage: rank (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4842) ; AbstractAlgebra: rank (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3359) ; Hecke: rank (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L531) ; PARI/GP 2.15.4: matrank (built-in help ?matrank) ; GAP: RankMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L874) ; Macaulay2: rank (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_matrices.m2#L575) ; SymPy: rank (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3457)
formal: mathlib Matrix.finrank_span_range_col [Mathlib/LinearAlgebra/Matrix/Rank.lean:149]
needs: matrices-r.determinantal-ideals 057.vector-spaces
test: rank [[1,2],[2,4]] = 1. not: rank(A+B) = rank A+rank B.
from: m:based:rank cap:matrices.rank m:based:nullity m:based:left_nullity m:based:right_nullity m:based:NotFullRankError

### matrices-r.permanent
kind: method
statement: R commutative, A ∈ Mat_{m×n}(R), m ≤ n: per A = Σ over injections σ : Fin m → Fin n of ∏ a_{i,σ(i)}. It is multilinear in rows, invariant under row and column permutations and, for m = n, under transpose; not multiplicative. The k-th permanental minor sum p_k(A) = Σ_{|I|=|J|=k} per A[I,J].
as-functor: natural in R; invariant for the groupoid of row and column permutations with diagonal scalings acting by their product.
why: commutative for the order of the product.
origin: derived matrices-r.submatrix
compute: Ryser's formula, O(2^n n); counting perfect matchings, so no polynomial algorithm is expected.
engines: Sage: permanent (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L1495) ; Sage: permanental_minor (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L1651) ; PARI/GP 2.15.4: matpermanent (built-in help ?matpermanent) ; Macaulay2: permanents (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/permanents-doc.m2#L6) ; GAP: Permanent (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/combinat.gd#L1570) ; SymPy: per (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3403)
formal: mathlib Matrix.permanent [Mathlib/LinearAlgebra/Matrix/Permanent.lean:35]
needs: matrices-r.submatrix
test: per [[1,2],[3,4]] = 10. not: per(AB) = per A per B.
from: m:based:permanent m:based:permanental_minor m:based:prod_of_row_sums ; the product of row sums over chosen columns is the summand of Ryser's formula

### matrices-r.rook-numbers
kind: method
statement: For a 0/1 matrix B the k-th rook number r_k(B) is the number of ways to place k non-attacking rooks on the cells with b_ij = 1; r_k(B) = p_k(B). For the complement B' of B in an m×n board: r_k(B') = Σ_i (−1)^i C(m−i,k−i)C(n−i,k−i)(k−i)! r_i(B).
as-functor: function of the bipartite graph of B: number of matchings of size k; invariant under row and column permutations.
why: entries 0/1 for the combinatorial meaning.
origin: derived matrices-r.permanent
compute: polynomial-time only for special shapes.
engines: Sage: rook_vector (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L1917)
formal: new: matchings in SimpleGraph with edge count
needs: matrices-r.permanent
test: the full 2×2 board has rook numbers 1, 4, 2. not: the identity board of size 2 has rook numbers 1, 2, 2.
from: m:based:rook_vector

### matrices-r.pfaffian
kind: method
statement: R commutative, A alternating of size 2m (A ᵀ= −A and zero diagonal): Pf(A) = Σ over perfect matchings of signed products of a_ij; det A = Pf(A)², Pf(BABᵀ) = det(B)Pf(A), Pf(diag blocks [[0,1],[−1,0]]) = 1. For odd size det A = 0 and Pf(A) = 0 by convention.
as-functor: natural in R; scalar of ω^m/m! in Λ^{2m} for ω = Σ_{i<j} a_ij e_i∧e_j, defined over ℤ by the matching sum.
why: alternating, not only skew-symmetric: over 𝔽_2 the matrix [1]⊕[1] is skew-symmetric with nonzero diagonal.
origin: native
compute: over a domain by symplectic elimination; division-free formulas over any commutative ring.
engines: Sage: pfaffian (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2535) ; AbstractAlgebra: pfaffian (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3181) ; Macaulay2: pfaffians (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/pfaffians-doc.m2#L6)
formal: new: Pfaffian
needs: matrices-r.determinant matrices-r.alternating-normal-form
test: Pf [[0,3],[−3,0]] = 3. not: Pf(A) = +√det A determines the sign without an ordering of the basis.
from: m:based:pfaffian

### matrices-r.quantum-determinant
kind: method
statement: For R commutative and q ∈ R: det_q(A) = Σ_σ (−q)^{ℓ(σ)} ∏ a_{i,σ(i)}, ℓ the number of inversions; det_1 = det, det_{−1} = per. For the coordinate ring of quantum matrices with entries satisfying the q-commutation relations the element det_q is central and grouplike; for ordinary commuting entries and q ≠ 1 it is not multiplicative.
as-functor: natural in (R,q).
why: multiplicativity needs the q-commutation relations between entries.
origin: derived matrices-r.submatrix
compute: sum over permutations or q-Laplace expansion along rows.
engines: Sage: quantum_determinant (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2459)
formal: new from Equiv.Perm ; mathlib Matrix.det_apply (q = 1), Matrix.permanent (q = −1)
needs: matrices-r.determinant matrices-r.permanent
test: det_q [[a,b],[c,d]] = ad−qbc. not: det_q(AB) = det_q(A)det_q(B) for matrices over a commutative ring and all q.
from: m:based:quantum_determinant

### matrices-r.inverse
kind: decision
statement: A ∈ M_n(R), R commutative: A is invertible iff det A ∈ R^×, and then A⁻¹ = det(A)⁻¹ adj(A) is unique. In particular AB = 1_n implies BA = 1_n for square matrices over commutative R.
as-functor: inversion of the group functor GL_n; partial function on M_n(R) with decidable domain when units of R are.
why: commutative for AB = 1 ⟹ BA = 1: it fails for 1×1 matrices over End_k(k^(ℕ)).
origin: derived matrices-r.adjugate matrices-r.unit-group
compute: field: elimination of (A|1); ℤ: Hermite form or modular lifting; result over the fraction field when only det A ≠ 0.
engines: Sage: inverse (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10749) ; AbstractAlgebra: inv (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L4417) ; Hecke: inv (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Dual.jl#L121) ; GAP: InverseMutable (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/arith.gd#L1706) ; Macaulay2: inverse (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/InverseSystems.m2#L972) ; SymPy: inv (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5589) ; Sage: inverse_of_unit (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L5970)
formal: mathlib Matrix.nonsing_inv_mul [Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:214]
needs: matrices-r.adjugate matrices-r.determinant
test: [[2,1],[1,1]]⁻¹ = [[1,−1],[−1,2]]. not: [[2]] has an inverse over ℤ.
from: m:based:inverse m:based:is_invertible m:based:is_singular m:based:inverse_of_unit m:based:inverse_positive_definite

### matrices-r.schur-complement
kind: method
statement: For a block matrix X = [[A,B],[C,D]] with A, D square and A invertible: S = D−CA⁻¹B and X = [[1,0],[CA⁻¹,1]]·diag(A,S)·[[1,A⁻¹B],[0,1]]. So X is invertible iff S is, and then S⁻¹ is the lower right block of X⁻¹; for commutative R, det X = det A·det S; over a field, rank X = rank A + rank S. Symmetrically with D⁻¹. For A of size m, B of size m×n, C of size n×m: det(1_m+BC) = det(1_n+CB).
as-functor: block diagonalisation of X as a morphism of biproducts; natural in ring maps.
why: A invertible: [[0,1],[1,0]] is invertible with A = [0].
origin: derived matrices-r.biproduct matrices-r.inverse matrices-r.determinant
compute: one inverse, or one linear system AX = B; the step of blockwise elimination.
engines: SymPy: BlockMatrix.schur (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/expressions/blockmatrix.py)
formal: mathlib Matrix.det_fromBlocks₁₁ [Mathlib/LinearAlgebra/Matrix/SchurComplement.lean:370], Matrix.isUnit_fromBlocks_iff_of_invertible₁₁
needs: matrices-r.biproduct matrices-r.inverse matrices-r.determinant matrices-r.rank
test: [[1,2],[3,4]] with 1×1 blocks: S = −2 and det = 1·(−2). not: det X = det A·det D − det B·det C for 2×2 blocks.
from: ; Mathlib, LinearAlgebra/Matrix/SchurComplement; SymPy blockmatrix

### matrices-r.one-sided-inverses
kind: decision
statement: R commutative ≠ 0, A ∈ Mat_{m×n}(R). x ↦ Ax is surjective iff A has a right inverse iff D_m(A) = R (then m ≤ n). It is injective iff Ann(D_n(A)) = 0 (McCoy; then n ≤ m). A has a left inverse iff D_n(A) = R. Right inverses form a coset of Hom(R^m, ker A).
as-functor: predicates on arrows of Mat(R): split epimorphism, monomorphism, split monomorphism.
why: [2] over ℤ is injective without left inverse, so the two conditions on D_n differ.
origin: derived matrices-r.determinantal-ideals matrices-r.to-modules
compute: ideal membership of 1; field: full rank.
engines: AbstractAlgebra: solve (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Solve.jl#L586) ; Macaulay2: quotient (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/quotient-remainder-doc.m2#L3) ; Sage: is_surjective (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_morphism.py#L658)
formal: mathlib Matrix.mulVec_surjective_iff_exists_right_inverse, Matrix.vecMul_surjective_iff_exists_left_inverse, Matrix.mulVec_injective_iff (injective iff the columns are independent) ; new for the criteria by ideals of minors
needs: matrices-r.determinantal-ideals matrices-r.to-modules
test: (2,3) has the right inverse (−1,1)ᵀ over ℤ. not: a surjective map ℤ² → ℤ² can fail to be injective.
from: m:based:is_injective m:based:is_surjective m:based:is_bijective m:based:is_vector

### matrices-r.kernel
kind: method
statement: ker A = {x ∈ R^n : Ax = 0} (right kernel) and the left kernel {y : yᵀA = 0} = ker Aᵀ. Over a field or PID ker A is free of rank n − rank A, with chosen basis the columns of a matrix K, unique up to K ↦ KU; over a PID ker A is saturated: rx ∈ ker A, r ≠ 0 ⟹ x ∈ ker A. The common kernel of A_1,…,A_s is the kernel of the stacked matrix (A_1;…;A_s).
as-functor: the universal arrow with AK = 0 in Mod_R; kernel of an arrow of Mat(R) inside Mat(R) exists when ker A is finite free.
why: PID for free kernels: over k[x,y,z] the kernel of (x,y,z) needs 3 generators and has rank 2. In general generators only (syzygies).
origin: derived 025.kernel matrices-r.to-modules
compute: field: echelon form; ℤ, k[x]: zero rows of a Hermite form with transformation; ℤ/n: Howell form; k[x_1..x_n]: syzygies; LLL-reduced basis over ℤ as an option.
engines: Sage: right_kernel_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L4245) ; AbstractAlgebra: kernel (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Solve.jl#L716) ; Hecke: kernel (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Dual.jl#L199) ; PARI/GP 2.15.4: matker (built-in help ?matker) ; PARI/GP 2.15.4: matkerint (built-in help ?matkerint) ; GAP: NullspaceIntMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L437) ; GAP: TriangulizedNullspaceMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L672) ; Macaulay2: syz (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/syz-doc.m2#L7) ; SymPy: nullspace (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3696)
formal: mathlib Matrix.mulVecLin with LinearMap.ker, LinearMap.finrank_range_add_finrank_ker (dimension over a field), Submodule.basisOfPid (a basis over a PID) ; new for saturatedness and for the common kernel
needs: 025.kernel matrices-r.to-modules matrices-r.hermite-form
test: ker (2,3) over ℤ is ℤ(3,−2). not: (6,−4) is a basis of ker (2,3) over ℤ.
from: api:001-A48 leaf:001-r48 cap:matrices.kernel m:based:kernel m:based:right_kernel m:based:left_kernel m:based:right_kernel_matrix m:based:left_kernel_matrix m:based:kernel_on m:based:integer_kernel m:based:nullity m:based:basis_matrix op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods.kernel op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.annihilator op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.annihilator_basis

### matrices-r.image
kind: method
statement: im A = span of the columns = column space ⊆ R^m; the row space is im Aᵀ. im(AU) = im A for U ∈ GL_n(R), and im A = im A' iff A = A'X and A' = AY for some X, Y. Over a field the pivot columns of A form a basis; over a PID im A has a basis given by the nonzero vectors of the column Hermite form.
as-functor: image of an arrow, in Sub(R^m); functorial for commuting squares.
why: field for "pivot columns are a basis": over ℤ the image of (2,3) is ℤ and neither column spans it.
origin: derived 025.image matrices-r.to-modules
compute: membership and equality by matrices-r.solve or canonical forms.
engines: Sage: column_space (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L5726) ; Sage: row_space (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L5680) ; PARI/GP 2.15.4: matimage (built-in help ?matimage) ; GAP: BaseMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L299) ; AbstractAlgebra: image (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/MapTypes.jl#L102) ; SymPy: columnspace (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3693)
formal: mathlib Matrix.range_mulVecLin [Mathlib/LinearAlgebra/Matrix/ToLin.lean:365]
needs: 025.image matrices-r.to-modules
test: im [[1,2],[2,4]] over ℚ is ℚ(1,2). not: row space and column space of a square matrix are equal.
from: m:based:image m:based:column_space m:based:row_space m:based:column_module m:based:row_module m:based:column_ambient_module m:based:row_ambient_module m:based:span m:based:vector_space_span m:based:vector_space_span_of_basis op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods.image

### matrices-r.solve
kind: method
statement: Solutions of AX = B: a right coset X_0+{K : AK = 0}, or empty. Solvable iff im B ⊆ im A. Over a field: rank(A|B) = rank A; over a PID: D_k(A|B) = D_k(A) for all k. YA = B is solved by transposing. A particular solution is a selection; the kernel gives all others.
as-functor: pullback of A along B in Mod_R: fibre product of pointed sets for one column.
why: the determinantal criterion uses the PID; over k[x,y], solvability is ideal or module membership.
origin: derived 001.pullback matrices-r.kernel matrices-r.image
compute: field: echelon form; ℤ, k[x]: Smith or Hermite form with transformations, or Dixon lifting; ℤ/n: Howell form; k[x_1..x_n]: Gröbner bases with change matrix.
engines: Sage: solve_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L427) ; Sage: solve_left (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L197) ; AbstractAlgebra: solve (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Solve.jl#L586) ; AbstractAlgebra: can_solve_with_solution_and_kernel (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Solve.jl#L678) ; PARI/GP 2.15.4: matsolve (built-in help ?matsolve) ; PARI/GP 2.15.4: matinverseimage (built-in help ?matinverseimage) ; GAP: SolutionIntMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L465) ; GAP: SolutionNullspaceIntMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L494) ; Macaulay2: quotient (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/quotient-remainder-doc.m2#L3) ; SymPy: gauss_jordan_solve (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5543)
formal: new for the coset of solutions and the rank criterion ; mathlib Matrix.range_mulVecLin (the image is the span of the columns)
needs: matrices-r.kernel matrices-r.image matrices-r.determinantal-ideals
test: 2x+3y = 1 over ℤ: (−1,1)+ℤ(3,−2). not: 2x+4y = 1 is solvable over ℤ.
from: m:based:solve_right m:based:solve_left m:based:linear_dependence m:based:preimage m:based:inverse_image

### matrices-r.solve-congruences
kind: method
statement: For A ∈ Mat_{m×n}(ℤ), b ∈ ℤ^m and moduli d_1,…,d_m ≥ 0 the solutions of Ax ≡ b (mod d_i in row i) are the projections to x of solutions of (A|diag(d))(x,y) = b, a coset of a subgroup of ℤ^n. Over ℤ/N it is the case d_i = N.
as-functor: pullback of ℤ^n → ⊕ℤ/d_i along b.
why: ℤ, or any PID with moduli.
origin: derived matrices-r.solve matrices-r.biproduct
compute: Hermite form of (A|diag(d)); no factorization of moduli needed.
engines: PARI/GP 2.15.4: matsolvemod (built-in help ?matsolvemod) ; GAP: SolutionNullspaceIntMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L494) ; Sage: solve_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L427) ; AbstractAlgebra: solve (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Solve.jl#L586)
formal: new: from .solve over ℤ
needs: matrices-r.solve matrices-r.biproduct
test: x ≡ 1 mod 2, x ≡ 2 mod 3 has solutions 5+6ℤ. not: x ≡ 0 mod 2, x ≡ 1 mod 4 is solvable.
from: m:based:mod

### matrices-r.row-echelon
kind: constructor
statement: k a field: for A ∈ Mat_{m×n}(k) there are P ∈ GL_m(k) and a unique reduced row echelon matrix E = PA: pivots 1 at columns j_1<…<j_r, other entries of pivot columns 0, zero rows last. E depends only on the row space of A; P is unique iff r = m. The pivots are the lexicographically first basis of the column space among the columns.
as-functor: canonical representatives of the orbits GL_m(k)\Mat_{m×n}(k), i.e. a bijection from subspaces of k^n of dimension ≤ m to reduced echelon matrices with m rows.
why: field: [2] over ℤ has no row multiple with pivot 1. The order of the columns is used.
origin: native
compute: exact computable fields: elimination on (A|1) returns (E|P). Floating point: only with pivoting and a rank tolerance.
engines: Sage: echelon_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L8490) ; Sage: extended_echelon_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L8848) ; AbstractAlgebra: rref (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2582) ; Hecke: rref (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Sparse/Rref.jl#L9) ; GAP: TriangulizeMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1385) ; GAP: SemiEchelonMatTransformation (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L992) ; SymPy: rref (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3483) ; Macaulay2: reducedRowEchelonForm (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/mutablemat.m2#L357)
formal: mathlib Matrix.IsRowEchelon, Matrix.IsReducedRowEchelon, Echelon.Decomposition (a certificate L·σA in echelon form), Echelon.Decomposition.rank_eq ; new for existence and uniqueness of the reduced form
needs: matrices-r.elementary-operations matrices-r.image
test: [[1,2],[3,4]] over ℚ has E = 1_2, P = A⁻¹. not: A and Aᵀ have the same reduced row echelon form.
from: m:based:echelon_form m:based:rref m:based:echelonize m:based:extended_echelon_form m:based:pivots m:based:nonpivots m:based:pivot_rows op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.echelon_form op:modules_with_basis:ModulesWithBasis.ParentMethods.echelon_form m:based:echelonized_basis_matrix m:based:EchelonMatrixKey m:based:is_equal_subspace

### matrices-r.rank-normal-form
kind: theorem
statement: k a field (or division ring), A of rank r: there are P ∈ GL_m, Q ∈ GL_n with PAQ = [[1_r,0],[0,0]]. So A, A' of equal size are equivalent iff their ranks are equal. (P,Q) is unique up to the stabiliser of the normal form.
as-functor: π_0 of the groupoid of m×n matrices under equivalence is {0,…,min(m,n)}.
why: field: over ℤ the invariant is the Smith form.
origin: derived matrices-r.row-echelon
compute: row then column reduction.
engines: GAP: DiagonalizeMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1579) ; AbstractAlgebra: rref (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2582) ; AbstractAlgebra: snf_with_transform (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6372)
formal: mathlib Matrix.exists_rank_normal_form [Mathlib/LinearAlgebra/Matrix/Rank.lean:447] (square matrices) ; new for rectangular matrices and the stabiliser
needs: matrices-r.row-echelon matrices-r.rank
test: (1,2) ∼ (1,0). not: matrices of equal rank and size over ℤ are equivalent.
from: cap:matrices.rank

### matrices-r.lu-decomposition
kind: constructor
statement: k a field, A ∈ Mat_{m×n}(k): there are a permutation matrix P, a unit lower triangular L and an upper echelon (upper triangular for m = n) U with PA = LU. For A invertible, A = LU without P exists iff all leading principal minors are nonzero, and is then unique with L unit lower triangular; u_ii is the quotient of consecutive leading minors.
as-functor: object-level choice (pivoting strategy); without P a function on the open set of matrices with nonzero leading minors.
why: field; [[0,1],[1,0]] needs P. Over a domain see .fraction-free-lu.
origin: native
compute: exact fields; over floating point numbers with partial pivoting an approximation PA ≈ LU with backward error control.
engines: Sage: LU (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L14101) ; AbstractAlgebra: lu (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2184) ; SymPy: LUdecomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5492) ; Macaulay2: LUdecomposition (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/LU-doc.m2#L2) ; Singular 4.3.2: ludecomp (kernel command)
formal: mathlib Echelon.Decomposition (certificate: L·PA is in echelon form for a lower triangular L with nonzero diagonal) ; new for existence, the form PA = LU and uniqueness
needs: matrices-r.elementary-operations matrices-r.permutation-matrix matrices-r.determinant
test: [[2,1],[4,5]] = [[1,0],[2,1]]·[[2,1],[0,3]]. not: [[0,1],[1,0]] has an LU decomposition with P = 1.
from: m:based:LU

### matrices-r.fraction-free-lu
kind: constructor
statement: R a domain with exact division, A ∈ M_n(R) with nonzero leading principal minors d_1,…,d_n, d_0 = 1: A = L·diag(d_0d_1,…,d_{n−1}d_n)⁻¹·U with L, U triangular over R, l_ii = u_ii = d_i, all entries minors of A (Bareiss). With pivoting for general A.
as-functor: natural for ring maps that keep the leading minors nonzero.
why: domain: exact division d_{i−1} | (minor combinations) is Sylvester's identity; only the divisions need the domain.
origin: derived matrices-r.minors
compute: every domain with exact division; entries bounded by Hadamard.
engines: AbstractAlgebra: fflu (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2356) ; SymPy: LUdecompositionFF (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5506) ; Sage: echelon_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L8490)
formal: mathlib Echelon.Decomposition (certificate over a commutative ring, produced by a Bareiss elimination in the tactic library) ; new for the statement on minors and the exact divisions
needs: matrices-r.minors matrices-r.lu-decomposition
test: [[2,1],[4,5]]: d = (2,6), L = [[2,0],[4,6]], U = [[2,1],[0,6]]. not: the intermediate entries are fractions.
from: m:based:det

### matrices-r.rank-factorization
kind: constructor
statement: k a field, A of rank r: A = CF with C ∈ Mat_{m×r} of independent columns, F ∈ Mat_{r×n} of independent rows; two factorisations differ by C' = CG, F' = G⁻¹F, G ∈ GL_r(k). One choice: C the pivot columns of A, F the nonzero rows of the reduced echelon form.
as-functor: epi–mono factorisation of the arrow A in Mat(k), unique up to unique isomorphism.
why: field, or a PID, so that im A is free of rank r; over k[x,y] the image of the row (x,y) is the ideal (x,y), which is not free.
origin: derived 025.image matrices-r.row-echelon
compute: one echelon form.
engines: SymPy: rank_decomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5478) ; AbstractAlgebra: lu (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2184)
formal: new: from LinearMap.rangeRestrict
needs: matrices-r.row-echelon matrices-r.image
test: [[1,2],[2,4]] = (1,2)ᵀ(1,2). not: C is unique.
from: m:based:image

### matrices-r.hermite-form
kind: constructor
statement: R a PID with chosen representatives of associates and of residues modulo nonzero elements. For A ∈ Mat_{m×n}(R) there are U ∈ GL_m(R) and H = UA in row Hermite form: pivots h_i in columns j_1<…<j_r normalised, entries left of a pivot 0, entries above h_i reduced modulo h_i, zero rows last. H is unique and depends only on the row module of A; U is unique iff rank A = m, otherwise it varies by the rows in the left kernel.
as-functor: canonical representatives of GL_m(R)\Mat_{m×n}(R): bijection between submodules of R^n generated by ≤ m elements and Hermite matrices with m rows. Column form: transpose.
why: PID: over ℤ[x] the ideal (2,x) is not generated by one element, so no H exists. Representatives give uniqueness only.
origin: native
compute: ℤ, 𝔽_q[x], ℚ[x] and Euclidean domains with computable division; output (H,U).
engines: Sage: hermite_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L17118) ; AbstractAlgebra: hnf_with_transform (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6073) ; PARI/GP 2.15.4: mathnf (built-in help ?mathnf) ; GAP: HermiteNormalFormIntegerMatTransform (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L149) ; SymPy: hermite_normal_form (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/normalforms.py#L100)
formal: new: Hermite normal form (existence of bases is Submodule.basisOfPid)
needs: matrices-r.elementary-operations matrices-r.image
test: [[2,4],[1,3]] has H = [[1,1],[0,2]]. not: H = [[1,3],[0,2]] is a Hermite form over ℤ with residues 0 ≤ r < 2.
from: m:based:hermite_form cap:matrices.hermite-normal-form m:based:echelon_form m:based:echelonize ; survey 5.2 lists which engines use column conventions

### matrices-r.howell-form
kind: constructor
statement: R = ℤ/N, or any quotient of a PID: for A ∈ Mat_{m×n}(R), m ≥ n after adding zero rows, there is a unique Howell matrix H with the same row module: echelon form with pivots normalised divisors of N, entries above reduced, and every element of the row module with zeros in the first j columns is a combination of the rows of H with zeros there. H = UA with U ∈ GL.
as-functor: bijection between submodules of R^n and Howell matrices with n rows.
why: over ℤ/4 the matrix (2 1) has the row module element 2·(2,1) = (0,2), which echelon form alone misses. Principal ideals are needed for the pivots.
origin: native
compute: ℤ/N without factoring N; k[x]/(f).
engines: Hecke: howell_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LinearAlgebra/Howell.jl#L12) ; AbstractAlgebra: howell_form (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/MatrixNormalForms.jl#L326) ; PARI/GP 2.15.4: mathnfmod (built-in help ?mathnfmod)
formal: new: Howell normal form
needs: matrices-r.hermite-form
test: (2 1) over ℤ/4 has Howell rows (2,1),(0,2). not: its Howell form is the single row (2,1).
from: m:based:hermite_form m:based:echelon_form ; survey 5.2

### matrices-r.popov-form
kind: constructor
statement: k a field, A ∈ Mat_{m×n}(k[x]) of rank r. Row equivalent to A there is a matrix in weak Popov form: the nonzero rows have distinct leading positions (rightmost entry of maximal degree in the row); it is row reduced and has minimal row degrees among all generating matrices. The Popov form, with monic pivots of maximal degree in their columns and rows ordered, is unique.
as-functor: canonical representatives of GL_m(k[x])\Mat_{m×n}(k[x]) different from the Hermite representatives; shifts of degrees give a family between both.
why: k[x] for the degree function.
origin: native
compute: polynomial time over computable k; transformation as output.
engines: AbstractAlgebra: popov_with_transform (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6880) ; AbstractAlgebra: weak_popov (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6530) ; Sage: popov_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_polynomial_dense.pyx#L2343)
formal: new: Popov form
needs: matrices-r.hermite-form matrices-r.polynomial-coefficients
test: [[1,0],[x,1]] has Popov form 1_2. not: the Hermite form has minimal row degrees ([[x,1],[1,x]] is weak Popov with degrees 1,1 and has Hermite form [[1,x],[0,x²−1]]).
from: m:based:hermite_form

### matrices-r.pseudo-hermite-form
kind: constructor
statement: R a Dedekind domain with fraction field K. A pseudo-matrix is (A,(I_i)) with A ∈ Mat_{m×n}(K) and fractional ideals I_i, standing for the module ΣI_i·(row i) ⊆ K^n. Every finitely generated submodule of K^n of rank r has a pseudo-basis in echelon form with pivots 1: M = ⊕ I_i h_i. The ideals I_i at the pivots are unique, the h_i unique modulo the evident reductions by the ideals.
as-functor: classification of submodules of K^n for fixed standard basis.
why: Dedekind: modules need not be free, (2,1+√−5) ⊆ R has no Hermite basis but has the pseudo-basis (I,1).
origin: native
compute: rings of integers with ideal arithmetic and reduction modulo ideals.
engines: Hecke: pseudo_hnf (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/NumFieldOrd/NfOrd/LinearAlgebra.jl#L479) ; Hecke: pseudo_matrix (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GenOrd/Matrix.jl#L461) ; PARI/GP 2.15.4: nfhnf, nfsnf (built-in help ?nfhnf)
formal: new: pseudo-bases over Dedekind domains
needs: matrices-r.hermite-form 058.dedekind-structure
test: over ℤ[√−5] the row module generated by (2),(1+√−5) has pseudo-basis ((2,1+√−5),1). not: it has a one-row Hermite matrix over R.
from: none ; survey 5.2

### matrices-r.smith-form
kind: constructor
statement: R a PID, A ∈ Mat_{m×n}(R): there are U ∈ GL_m(R), V ∈ GL_n(R) with UAV = D, d_ij = 0 for i ≠ j, d_i = d_ii, d_1 | d_2 | … | d_r ≠ 0, d_i = 0 for i > r = rank A. The output is (D,U,V), with U⁻¹, V⁻¹ on request. The columns of U⁻¹ are a basis of R^m adapted to im A, the last n−r columns of V a basis of ker A.
as-functor: representatives of the double cosets GL_m\Mat_{m×n}/GL_n; D is a function of A up to units, (U,V) is a choice.
why: PID, more generally elementary divisor rings: over k[x,y], diag(x,y) is not equivalent to a divisibility chain.
origin: native
compute: ℤ, k[x] with k computable, ℤ_(p), valuation rings; not every engine offers other PIDs.
engines: Sage: smith_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L16609) ; AbstractAlgebra: snf_with_transform (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6372) ; PARI/GP 2.15.4: matsnf (built-in help ?matsnf) ; GAP: SmithNormalFormIntegerMatTransforms (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L190) ; Macaulay2: smithNormalForm (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/smithNormalForm-doc.m2#L2) ; SymPy: smith_normal_decomp (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/normalforms.py#L57) ; Singular 4.3.2: smith (jacobson.lib)
formal: mathlib Submodule.smithNormalForm (bases of a finite free module over a PID and of a submodule in which the inclusion is diagonal; without divisibility of the entries) ; new for matrices with U and V, for d_1 | d_2 | … and uniqueness
needs: matrices-r.hermite-form matrices-r.elementary-operations
test: diag(2,3) has D = diag(1,6) with U = [[−1,1],[−3,2]], V = [[1,−3],[1,−2]]. not: D = diag(2,3) is a Smith form.
from: m:based:smith_form cap:matrices.smith-normal-form m:based:elementary_divisors leaf:052-r05 api:052-A05 ; M2 returns the diagonal without the ascending divisibility order, survey 5.2

### matrices-r.smith-uniqueness
kind: theorem
statement: R commutative and UAV = diag(d_1 | … | d_r) with d_i nonzerodivisors: then (d_1⋯d_k) = D_k(A) for k ≤ r. So over a domain the ideals (d_k) are determined by A. (U,V) and (U',V') give the same D iff U' = PU, V' = VQ with PDQ = D.
as-functor: the invariant factor chain is a functor from the groupoid of matrices under equivalence to chains of ideals; the choice of (U,V) is a torsor under the stabiliser of D.
why: domain for cancellation d_1⋯d_k / d_1⋯d_{k−1}.
origin: derived matrices-r.determinantal-ideals
compute: comparison of generators up to units.
engines: AbstractAlgebra: minors (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2982) ; Macaulay2: minors (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/minors-doc.m2#L6)
formal: lean-categories LeanCategories.Algebra.matrixDeterminantalDivisor (square matrices over F[x]) ; new for a commutative ring
needs: matrices-r.smith-form matrices-r.determinantal-ideals
test: for diag(4,6): D_1 = 2, D_2 = 24, so d = (2,12). not: the matrices U, V are unique.
from: cap:matrices.smith-normal-form m:based:elementary_divisors

### matrices-r.equivalence-decision
kind: decision
statement: R a PID, A, B ∈ Mat_{m×n}(R): B = UAV for invertible U, V iff the invariant factor ideals agree; U = U_B⁻¹U_A, V = V_AV_B⁻¹. Equivalent matrices have isomorphic cokernels, kernels and images; conversely coker A ≅ coker B for equal sizes implies equivalence over a PID.
as-functor: characteristic function on isomorphism classes of arrows of Mat(R).
why: PID: over other rings Fitting ideals are invariants but not complete.
origin: derived matrices-r.smith-form matrices-r.smith-uniqueness
compute: two Smith forms.
engines: AbstractAlgebra: snf_with_transform (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6372)
formal: lean-categories LeanCategories.Modules.Matrix.Equivalent (the relation) ; new for the criterion by invariant factors
needs: matrices-r.smith-form matrices-r.smith-uniqueness
test: diag(2,3) ∼ diag(1,6). not: diag(2,2) ∼ diag(1,4).
from: m:based:is_permutation_of ; Sage's is_permutation_of is the finer relation under permutation matrices

### matrices-r.saturation
kind: method
statement: R a domain with fraction field K, L ⊆ R^n the row module of A: Sat(L) = (K·L)∩R^n = {x : rx ∈ L for some r ≠ 0}. Over a PID Sat(L)/L is torsion with order ideal (Sat(L):L) = (d_1⋯d_r) = D_r(A), r = rank A (over ℤ the index), and L is saturated (primitive) iff D_r(A) = R iff L is a direct summand of R^n.
as-functor: closure operator on Sub(R^n), natural for automorphisms of R^n; intersection-preserving.
why: PID for the summand statement: over k[x,y] the saturated submodule generated by (y,−x) is no direct summand of R², since (y,−x) is not unimodular.
origin: derived matrices-r.smith-form matrices-r.kernel
compute: kernel of a kernel; or p-saturation for the primes dividing D_r.
engines: Sage: saturation (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L2163) ; Sage: index_in_saturation (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L2243) ; Hecke: saturate (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L2250) ; PARI/GP 2.15.4: matrixqz (built-in help ?matrixqz) ; GAP: ComplementIntMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L409)
formal: lean-categories LeanCategories/Lattices/Valued/Sublattice.lean (saturation of a submodule over a domain, primitive = torsion-free quotient = equal to its saturation) ; new for the order ideal of Sat(L)/L and the criterion by minors
needs: matrices-r.smith-form matrices-r.kernel matrices-r.determinantal-ideals
test: Sat(ℤ(2,4)) = ℤ(1,2), index 2. not: (3,5) generates a non-saturated subgroup of ℤ².
from: m:based:saturation m:based:index_in_saturation cap:matrices.kernel

### matrices-r.unimodular-completion
kind: constructor
statement: R a PID (or k[x_1..x_n]), A ∈ Mat_{m×n}(R), m ≤ n, with D_m(A) = R: there is B ∈ GL_n(R) with first m rows A; B' is another completion iff B' = [[1,0],[C,G]]B with G ∈ GL_{n−m}(R).
as-functor: torsor of extensions of a split exact sequence to a basis.
why: D_m = R is necessary; stably free ⟹ free is needed for sufficiency: fails for the row (x,y,z) on the real 2-sphere.
origin: derived matrices-r.smith-form matrices-r.one-sided-inverses
compute: PID: from Smith or Hermite form of A; polynomial rings: Quillen–Suslin algorithms.
engines: GAP: ComplementIntMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matint.gd#L409) ; Hecke: complete_to_basis (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L283) ; Macaulay2 1.22 package QuillenSuslin: completeMatrix
formal: new: completion of unimodular rows
needs: matrices-r.smith-form matrices-r.one-sided-inverses
test: (2,3) completes to [[2,3],[1,2]]. not: (2,4) completes to a matrix in GL_2(ℤ).
from: m:based:random_unimodular_matrix m:based:complement

### matrices-r.characteristic-polynomial
kind: method
statement: R commutative, A ∈ M_n(R): χ_A(x) = det(x·1−A) ∈ R[x], monic of degree n, = Σ (−1)^k e_k x^{n−k} with e_k the sum of the principal k×k minors; e_1 = tr A, e_n = det A. χ_{PAP⁻¹} = χ_A, χ_{Aᵀ} = χ_A, χ_{diag(A,B)} = χ_Aχ_B, and x^m χ_{AB} = x^n χ_{BA} for A of size n×m, B of size m×n.
as-functor: natural transformation M_n(−) → monic polynomials of degree n, invariant under conjugation; the matrix form of endomorphism-modules.characteristic-polynomial.
why: commutative.
origin: derived matrices-r.determinant matrices-r.polynomial-coefficients
compute: field: Hessenberg form; ℤ: multimodular; any commutative ring: Berkowitz, division-free.
engines: Sage: charpoly (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3135) ; AbstractAlgebra: charpoly (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L5136) ; Hecke: charpoly (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAss/Elem.jl#L1070) ; PARI/GP 2.15.4: charpoly (built-in help ?charpoly) ; GAP: CharacteristicPolynomial (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L2366) ; SymPy: charpoly (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3391) ; Singular 4.3.2: charpoly (linalg.lib)
formal: mathlib Matrix.charpoly [Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean:145]
needs: matrices-r.determinant matrices-r.polynomial-coefficients
test: χ of [[1,2],[3,4]] is x²−5x−2. not: matrices with equal characteristic polynomial are similar (1_2 and J_2(1)).
from: m:based:charpoly m:based:characteristic_polynomial m:based:fcp

### matrices-r.minimal-polynomial
kind: method
statement: k a field, A ∈ M_n(k): μ_A is the monic generator of {f ∈ k[x] : f(A) = 0}. μ_A | χ_A, both have the same irreducible factors, χ_A | μ_A^n; μ_A is unchanged by field extension and conjugation, and μ_{diag(A,B)} = lcm(μ_A,μ_B). It is the last invariant factor of x−A.
as-functor: invariant of the groupoid of matrices under similarity.
why: field: over R = ℤ/4, A = diag(0,2) has the ideal {f : f(0) = f(2) = 0} = (2x, x²), which is not principal and contains two monic polynomials of least degree, x² and x²−2x. Over an integrally closed domain μ over the fraction field has coefficients in R.
origin: derived endomorphism-modules.minimal-polynomial
compute: lcm of Krylov relations, or Smith/Frobenius form.
engines: Sage: minpoly (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3059) ; AbstractAlgebra: minpoly (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L5217) ; Hecke: minpoly (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Poly.jl#L1094) ; PARI/GP 2.15.4: minpoly (built-in help ?minpoly) ; GAP: MinimalPolynomial (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/ringpoly.gd#L452) ; Macaulay2: minimalPolynomial (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/RealRoots.m2#L636)
formal: mathlib Matrix.minpoly_dvd_charpoly [Mathlib/LinearAlgebra/Matrix/Charpoly/Minpoly.lean:49]
needs: matrices-r.characteristic-polynomial endomorphism-modules.minimal-polynomial
test: μ of 1_2 is x−1. not: μ_{diag(A,B)} = μ_Aμ_B.
from: m:based:minpoly m:based:minimal_polynomial

### matrices-r.null-ideal
kind: method
statement: B ∈ M_n(ℤ), b ∈ ℤ: N_b(B) = {f ∈ ℤ[x] : f(B) ∈ bM_n(ℤ)}, an ideal; N_0(B) = μ_Bℤ[x]. For b = p^t it is generated by p-minimal polynomials: monic ν_s of least degree with ν_s(B) ∈ p^sM_n(ℤ), 0 ≤ s ≤ t, times powers of p. The ring Int(B) = {f ∈ ℚ[x] : f(B) ∈ M_n(ℤ)} is μ_Bℚ[x] + Σ_b b⁻¹N_b(B).
as-functor: N : divisibility poset of b → ideals, order reversing; invariant under GL_n(ℤ)-conjugation.
why: ℤ, or a PID with ℤ replaced; finitely many b suffice for Int(B) modulo μ_Bℚ[x].
origin: native
compute: exact over ℤ.
engines: Sage: null_ideal (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L5996) ; Sage: p_minimal_polynomials (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L5943) ; Sage: integer_valued_polynomials_generators (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L6034)
formal: new: from Matrix evaluation of polynomials
needs: matrices-r.minimal-polynomial
test: B = diag(0,1): x²−x ∈ N_0(B), and N_2(B) contains 2 and x²−x. not: x ∈ N_2(diag(0,1)).
from: m:based:null_ideal m:based:p_minimal_polynomials m:based:integer_valued_polynomials_generators

### matrices-r.hessenberg-form
kind: constructor
statement: k a field, A ∈ M_n(k): there is P ∈ GL_n(k) with PAP⁻¹ = H upper Hessenberg, h_ij = 0 for i > j+1. H and P are not unique. If all subdiagonal entries are nonzero, A is cyclic (minimal = characteristic polynomial). χ_H is computed by a recursion over the leading principal blocks in O(n³) operations of k.
as-functor: object-level choice in the orbit of A under conjugation.
why: field: pivots are inverted.
origin: native
compute: exact fields; floating point: Householder reductions, approximate.
engines: Sage: hessenberg_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3732) ; AbstractAlgebra: hessenberg (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L4807) ; PARI/GP 2.15.4: mathess (built-in help ?mathess) ; Singular 4.3.2: hessenberg (linalg.lib) ; SymPy: upper_hessenberg_decomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5516)
formal: mathlib Matrix.IsUpperHessenberg, Matrix.Hessenberg.Similarity (certificate of a similarity), Matrix.Hessenberg.Similarity.charpoly_eq ; new for existence and for the criterion of cyclicity
needs: matrices-r.elementary-operations matrices-r.characteristic-polynomial
test: every 2×2 matrix is Hessenberg with P = 1. not: H is uniquely determined by A.
from: m:based:hessenberg_form m:based:hessenbergize

### matrices-r.frobenius-form
kind: constructor
statement: k a field, A ∈ M_n(k): there are P ∈ GL_n(k) and unique monic non-constant f_1 | f_2 | … | f_s with PAP⁻¹ = diag(C(f_1),…,C(f_s)). ∏f_i = χ_A, f_s = μ_A; the f_i are the non-unit invariant factors of x−A over k[x]. P is unique up to left multiplication by units commuting with the form.
as-functor: complete representatives of similarity classes; matrix form of endomorphism-modules.rational-canonical-form.
why: field: over ℤ, similarity classes with the same f_i can differ (ideal classes).
origin: derived endomorphism-modules.rational-canonical-form matrices-r.companion
compute: any computable field, no factorization.
engines: Sage: rational_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L17816) ; Sage: frobenius_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L2512) ; Hecke: rational_canonical_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L387) ; PARI/GP 2.15.4: matfrobenius (built-in help ?matfrobenius) ; GAP: RationalCanonicalFormTransform (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L2519)
formal: lean-categories LeanCategories.Algebra.rationalCanonicalMatrix
needs: endomorphism-modules.rational-canonical-form matrices-r.companion matrices-r.smith-form
test: diag(1,2) has s = 1, f_1 = x²−3x+2. not: diag(1,1) has s = 1.
from: m:based:rational_form m:based:frobenius_form

### matrices-r.jordan-form
kind: constructor
statement: k a field over which χ_A splits: PAP⁻¹ = ⊕J_{n_i}(λ_i); the multiset of (λ_i,n_i) is unique, the order of blocks is a choice. For a general field the generalized Jordan form has blocks with C(p) repeated on the diagonal, p irreducible, consecutive copies linked by a single entry 1 (hypercompanion matrix of p^e); links by identity matrices 1_{deg p} are possible for e > 1 iff p is separable.
as-functor: complete representatives of similarity classes when all eigenvalues lie in k; matrix form of endomorphism-modules.jordan-canonical-form.
why: splitting: [[0,−1],[1,0]] has no Jordan form over ℝ.
origin: derived endomorphism-modules.jordan-canonical-form matrices-r.jordan-block
compute: exact fields with root finding. Over ℝ or ℂ with inexact entries not computable: the form is discontinuous in A.
engines: Sage: jordan_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L11734) ; Hecke: jordan_normal_form (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L447) ; SymPy: jordan_form (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3766) ; Singular 4.3.2: jordan, jordannf, jordanbasis (linalg.lib)
formal: lean-categories LeanCategories.Algebra.IsJordanCanonical, LeanCategories.Algebra.HasJordanCanonicalForm (the predicates) ; new for existence and uniqueness
needs: endomorphism-modules.jordan-canonical-form matrices-r.jordan-block
test: [[1,1],[0,1]] is its own Jordan form; [[2,1],[1,2]] has form diag(1,3) over ℚ. not: [[1,2],[0,1]] is similar to 1_2.
from: m:based:jordan_form

### matrices-r.zigzag-form
kind: constructor
statement: k a field: A is similar to a block diagonal matrix whose blocks are alternately C(f)ᵀ-like and C(f)-like with single links between blocks (Storjohann's zigzag form), reachable by O(n³) operations; the Frobenius form is obtained from it. It is an intermediate form and not unique.
as-functor: object-level choice in the similarity orbit.
why: field.
origin: native
compute: exact fields.
engines: Sage: zigzag_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L17542)
formal: new: used only as an intermediate certificate, checked by P A = Z P
needs: matrices-r.companion matrices-r.frobenius-form
test: the companion matrix of any monic f is a zigzag form with one block. not: two similar matrices have equal zigzag forms.
from: m:based:zigzag_form

### matrices-r.similarity-decision
kind: decision
statement: k a field, A, B ∈ M_n(k): B = PAP⁻¹ for some P ∈ GL_n(k) iff x−A and x−B are equivalent over k[x], iff the f_i of matrices-r.frobenius-form agree, iff they are similar over some extension field. P = P_B⁻¹P_A. Over a commutative ring, similarity is isomorphism of R[x]-modules, and equality of determinantal ideals of x−A is necessary only.
as-functor: characteristic function on the isomorphism classes of endomorphisms of finite free modules.
why: field: over ℤ, [[0,1],[−5,0]] and [[1,2],[−3,−1]] have the same χ = x²+5 and are not similar (class number 2 of ℤ[√−5]).
origin: derived matrices-r.frobenius-form endomorphism-modules.similarity
compute: any computable field; over ℤ decidable by Grunewald's theorem, with practical algorithms in the engine below.
engines: Sage: is_similar (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L12632) ; Hecke: is_similar (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L174) ; Hecke: is_GLZ_conjugate (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAssAbsOrd/Conjugacy/Conjugacy.jl#L312)
formal: lean-categories LeanCategories.Algebra.SimilarMatrices (the relation) ; new for the criteria
needs: matrices-r.frobenius-form matrices-r.unit-group endomorphism-modules.similarity
test: A and Aᵀ are similar over every field. not: diag(1,2) and diag(1,1) are similar.
from: m:based:is_similar

### matrices-r.diagonalizable-decision
kind: decision
statement: k a field: A is similar to a diagonal matrix over k iff μ_A is a product of distinct linear factors over k iff k^n has a basis of eigenvectors. Output (D,P) with AP = PD, columns of P eigenvectors; D unique up to order, P up to the block centraliser of D.
as-functor: predicate on similarity classes.
why: field: [[1,1],[0,2]] is diagonalizable over ℤ, [[1,1],[0,3]] over ℚ and not over ℤ.
origin: derived endomorphism-modules.diagonalizable matrices-r.minimal-polynomial
compute: exact fields with root finding.
engines: Sage: is_diagonalizable (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L12440) ; Sage: diagonalization (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L12320) ; SymPy: diagonalize (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3731) ; Sage: eigenmatrix_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L7893)
formal: mathlib Module.End.HasEigenvector, Module.End.isSemisimple_of_squarefree_aeval_eq_zero, Module.End.IsFinitelySemisimple.iSup_maxGenEigenspace_eq_top_iff (parts of the criterion) ; new for the criterion by the minimal polynomial and the pair (D,P)
needs: endomorphism-modules.diagonalizable matrices-r.minimal-polynomial matrices-r.diagonal
test: [[0,1],[1,0]] over ℚ is similar to diag(1,−1). not: it is diagonalizable over 𝔽_2.
from: m:based:is_diagonalizable m:based:diagonalization m:based:eigenmatrix_left m:based:eigenmatrix_right

### matrices-r.simultaneous-diagonalization
kind: theorem
statement: k a field, (A_i) a family in M_n(k): there is one P with all PA_iP⁻¹ diagonal iff each A_i is diagonalizable over k and A_iA_j = A_jA_i for all i, j. k^n is then the direct sum of joint eigenspaces for functions i ↦ λ_i.
as-functor: finite-dimensional modules over the commutative algebra k[A_i] that are sums of characters.
why: commuting: diag(1,−1) and [[0,1],[1,0]] over ℚ.
origin: derived matrices-r.diagonalizable-decision
compute: refine eigenspace decompositions one matrix at a time.
engines: GAP: SimultaneousEigenvalues (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L2153) ; Hecke: simultaneous_diagonalization (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/jordan.jl#L737)
formal: mathlib LinearMap.IsSymmetric.directSum_isInternal_of_pairwise_commute (real or complex symmetric case) [Mathlib/Analysis/InnerProductSpace/JointEigenspace.lean:139] ; new for diagonalizable matrices over a field
needs: matrices-r.diagonalizable-decision matrices-r.commutator
test: diag(1,2) and diag(3,4) are simultaneously diagonal. not: J_2(0) and 1_2 are simultaneously diagonalizable.
from: m:based:diagonalization

### matrices-r.finite-order
kind: method
statement: A ∈ GL_n(R): ord(A) = least d ≥ 1 with A^d = 1, or ∞; the projective order is the least d with A^d ∈ R^×·1. Over 𝔽_q with characteristic p: ord(A) = lcm of the orders of x modulo the factors p_i of μ_A, times p^t, the least power of p that is ≥ the largest exponent of a p_i. Over ℤ a finite order is the lcm of numbers m_i with Σφ(m_i) ≤ n, so finiteness is decidable.
as-functor: conjugation-invariant function on GL_n(R).
why: over ℚ or ℤ the order may be infinite: [[1,1],[0,1]].
origin: derived matrices-r.unit-group
compute: 𝔽_q with factorization of q^i−1; ℤ, ℚ: check μ_A is a product of distinct cyclotomic polynomials.
engines: Sage: multiplicative_order (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L5089) ; GAP: ProjectiveOrder (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L823) ; GAP: Order (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/arith.gd#L2015)
formal: mathlib orderOf (order in any monoid) ; new for the projective order, the formula over 𝔽_q and the bound over ℤ
needs: matrices-r.unit-group matrices-r.minimal-polynomial
test: [[0,−1],[1,1]] has order 6. not: J_2(1) has finite order over ℚ.
from: m:based:multiplicative_order

### matrices-r.nonnegative-primitive
kind: decision
statement: A ∈ M_n(ℝ) with a_ij ≥ 0 is irreducible iff the directed graph with an edge j → i for a_ij > 0 is strongly connected (n ≥ 2), and primitive iff A^k > 0 entrywise for some k; equivalently irreducible with gcd of cycle lengths 1. If primitive, k ≤ (n−1)²+1. Primitive matrices have a simple eigenvalue ρ > |λ| for all other eigenvalues (Perron–Frobenius).
as-functor: invariant under simultaneous permutations and positive diagonal conjugation.
why: nonnegative entries: signs can cancel in powers.
origin: derived matrices-r.composition
compute: depends only on the zero pattern: finite graph search.
engines: Sage: is_primitive (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L1145) ; SymPy: strongly_connected_components (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5603)
formal: mathlib Matrix.IsPrimitive [Mathlib/LinearAlgebra/Matrix/Irreducible/Defs.lean:92]
needs: matrices-r.composition matrices-r.block-diagonal
test: [[1,1],[1,0]] is primitive (its square is positive). not: [[0,1],[1,0]] is primitive.
from: m:based:is_primitive ; not the lattice notion, which is .saturation

### matrices-r.block-triangular-permutation
kind: method
statement: For A ∈ M_n(R), R any ring, there is a permutation matrix P with PAP⁻¹ block upper triangular whose diagonal blocks correspond to the strongly connected components of the directed graph of nonzero entries; the components are unique and their order is any linear extension of the reachability order. χ_A is the product over the blocks for commutative R.
as-functor: invariant under permutation conjugation only; depends on the zero pattern.
why: finite graph.
origin: derived matrices-r.permutation-matrix matrices-r.block-diagonal
compute: Tarjan's algorithm.
engines: SymPy: strongly_connected_components_decomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5606)
formal: mathlib Matrix.BlockTriangular, Matrix.BlockTriangular.charpoly_eq (product over the blocks) ; new for the permutation given by the strongly connected components
needs: matrices-r.permutation-matrix matrices-r.block-diagonal
test: [[1,0],[1,1]] becomes upper triangular after swapping. not: a dense matrix becomes block triangular by permutations.
from: m:based:is_triangular m:based:zero_pattern_matrix

### matrices-r.permutation-equivalence
kind: decision
statement: A, B ∈ Mat_{m×n}(R) are permutation equivalent iff B = PAQ with permutation matrices. Aut(A) ⊆ S_m×S_n is the stabiliser. As functions on edges, A is a complete bipartite graph with labelled edges, and equivalence is isomorphism of labelled bipartite graphs preserving the two sides. A normal form is the lexicographically largest matrix in the orbit.
as-functor: orbits of the action of S_m×S_n on U(R)^{m×n}.
why: a total order on the entries for the normal form.
origin: derived matrices-r.permutation-matrix matrices-r.submatrix
compute: decidable equality in R; graph canonical labelling.
engines: Sage: is_permutation_of (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L9316) ; Sage: automorphisms_of_rows_and_columns (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L9087) ; Sage: permutation_normal_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L9139) ; Sage: as_bipartite_graph (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L9042)
formal: new: from MulAction of permutation groups on Matrix.submatrix
needs: matrices-r.permutation-matrix matrices-r.submatrix 009.linear-order
test: [[0,1],[1,0]] ∼ 1_2. not: [[1,1],[0,0]] ∼ 1_2.
from: m:based:is_permutation_of m:based:automorphisms_of_rows_and_columns m:based:permutation_normal_form m:based:as_bipartite_graph

### matrices-r.congruence-gram
kind: method
statement: R commutative, G ∈ M_n(R) the matrix of a bilinear form in a basis, B the matrix whose columns are vectors: the values are BᵀGB. Change of basis acts by G ↦ PᵀGP (congruence), det changes by (det P)²; compare conjugation for endomorphisms.
as-functor: M_n(−) as contravariant functor of invertible P: action of GL_n on bilinear forms.
why: commutative.
origin: derived 055.pairing matrices-r.transpose
compute: two products.
engines: Sage: gram_matrix (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3100) ; Hecke: gram_matrix (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/QuadForm/Herm/Genus.jl#L533) ; Oscar: gram_matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Groups/matrices/forms.jl#L430) ; PARI/GP 2.15.4: qflllgram (built-in help ?qflllgram)
formal: mathlib LinearMap.toMatrix₂ [Mathlib/LinearAlgebra/Matrix/SesquilinearForm.lean:330]
needs: 055.pairing matrices-r.transpose
test: G = 1_2, B = [[1,1],[0,1]]: BᵀB = [[1,1],[1,2]]. not: congruent matrices have equal determinants over ℚ.
from: m:based:gram_matrix m:based:inner_product_matrix ; forms as objects belong to 031, 032 and 034

### matrices-r.symmetry-predicates
kind: decision
statement: Linear or quadratic conditions on A ∈ M_n(R): symmetric Aᵀ = A; skew-symmetric Aᵀ = −A; alternating: skew-symmetric with zero diagonal (equal to skew-symmetric if 2 is a nonzerodivisor); hermitian A* = A; skew-hermitian A* = −A; orthogonal AᵀA = 1; unitary A*A = 1; normal AA* = A*A; diagonal; scalar; upper or lower triangular; square.
as-functor: subfunctors of M_n(−); symmetric, skew-symmetric and alternating are stable under congruence PᵀAP, hermitian and skew-hermitian under P*AP, orthogonal and unitary groups under products, triangular matrices under products.
why: characteristic 2 separates alternating from skew-symmetric: 1_2 over 𝔽_2.
origin: derived matrices-r.transpose matrices-r.conjugate-transpose
compute: decidable equality of entries; for floating point entries only up to a tolerance, which is not an equivalence relation.
engines: Sage: is_symmetric (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4130) ; Sage: is_skew_symmetric (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4439) ; Sage: is_alternating (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4487) ; Sage: is_hermitian (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4307) ; Sage: is_unitary (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10267) ; Sage: is_normal (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10378) ; Sage: is_triangular (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10227) ; AbstractAlgebra: is_symmetric (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1757) ; GAP: IsDiagonalMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L92) ; GAP: IsUpperTriangularMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L122) ; GAP: IsMonomialMatrix (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1191)
formal: mathlib Matrix.IsSymm, Matrix.IsHermitian, Matrix.IsDiag, Matrix.IsUpperTriangular, Matrix.IsLowerTriangular, Matrix.orthogonalGroup, Matrix.unitaryGroup, IsStarNormal, LinearMap.BilinForm.IsAlt (of the form) ; new for skew-symmetric and alternating matrices as predicates
needs: matrices-r.transpose matrices-r.conjugate-transpose
test: [[0,1],[−1,0]] is alternating, orthogonal and normal. not: every normal real matrix is symmetric.
from: m:based:is_symmetric m:based:is_skew_symmetric m:based:is_alternating m:based:is_hermitian m:based:is_skew_hermitian m:based:is_unitary m:based:is_normal m:based:is_diagonal m:based:is_triangular m:based:is_scalar m:based:is_square m:based:is_identity m:based:is_one m:based:is_zero

### matrices-r.symmetrizable
kind: decision
statement: Over an ordered domain, A ∈ M_n(R) is symmetrizable if DA is symmetric, and skew-symmetrizable if DA is skew-symmetric, for a diagonal D with positive entries. Criterion: a_ij ≠ 0 ⟺ a_ji ≠ 0, sign(a_ij) = ±sign(a_ji), and a_{i_1i_2}a_{i_2i_3}⋯a_{i_ki_1} = (±1)^k a_{i_2i_1}⋯a_{i_1i_k} for all cycles. D is unique up to one positive scalar per connected component of the graph of A.
as-functor: invariant under simultaneous permutation.
why: ordered domain for positivity; over ℂ one may ask for units instead, a different condition.
origin: derived matrices-r.symmetry-predicates matrices-r.diagonal
compute: propagate ratios along a spanning tree and check the other edges.
engines: Sage: is_symmetrizable (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4533) ; Sage: is_skew_symmetrizable (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4584)
formal: mathlib Matrix.IsPosSymmetrizable [Mathlib/LinearAlgebra/Matrix/Symmetrizable.lean:120]
needs: matrices-r.symmetry-predicates matrices-r.diagonal
test: [[2,−1],[−2,2]] is symmetrizable with D = diag(2,1). not: [[0,1,0],[0,0,1],[1,0,0]] is symmetrizable.
from: m:based:is_symmetrizable m:based:is_skew_symmetrizable

### matrices-r.symmetric-diagonalization
kind: constructor
statement: k a field of characteristic ≠ 2, S symmetric: there is P ∈ GL_n(k) with PᵀSP diagonal. If all leading principal minors d_i ≠ 0, S = LDLᵀ uniquely with L unit lower triangular and D = diag(d_1,d_2/d_1,…). In general a block version PᵀSP = LDLᵀ with permutation P and 1×1 and 2×2 blocks exists, without square roots.
as-functor: representatives of congruence orbits, not canonical: diag(1,1) and diag(2,2) are congruent over ℚ.
why: characteristic ≠ 2: [[0,1],[1,0]] over 𝔽_2 is alternating and not congruent to a diagonal matrix.
origin: native
compute: exact fields; Bunch–Kaufman pivoting for floating point as an approximation.
engines: Sage: indefinite_factorization (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L14847) ; Sage: block_ldlt (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L15293) ; PARI/GP 2.15.4: qfgaussred (built-in help ?qfgaussred) ; SymPy: LDLdecomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5489) ; Hecke: diagonal_with_transform (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/QuadForm/Herm/Spaces.jl#L146) ; Hecke: diagonal (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/QuadForm/Herm/Spaces.jl#L144)
formal: mathlib LinearMap.BilinForm.exists_orthogonal_basis, LDL.lower_conj_diag (positive definite matrices over ℝ or ℂ only) ; new for LDLᵀ over a field and the block version
needs: matrices-r.congruence-gram matrices-r.elementary-operations
test: [[1,2],[2,1]] = LDLᵀ with L = [[1,0],[2,1]], D = diag(1,−3). not: [[0,1],[1,0]] over ℚ has an LDLᵀ form with diagonal D and P = 1.
from: m:based:indefinite_factorization m:based:block_ldlt

### matrices-r.alternating-normal-form
kind: constructor
statement: R a PID, A ∈ M_n(R) alternating: there is P ∈ GL_n(R) with PᵀAP = diag of blocks d_i[[0,1],[−1,0]], d_1 | … | d_r nonzero, followed by zeros; the ideals (d_i) are unique, n−2r is the rank of the radical, and the Smith form of A is d_1,d_1,d_2,d_2,…. Over a field all d_i = 1.
as-functor: complete invariant of alternating forms on finite free modules under isometry.
why: PID; alternating: symmetric forms have no such classification.
origin: native
compute: ℤ, k[x], fields: symplectic elimination with the transformation as output.
engines: Sage: symplectic_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L12981)
formal: new: Frobenius normal form of alternating forms
needs: matrices-r.congruence-gram matrices-r.symmetry-predicates matrices-r.smith-form
test: [[0,2],[−2,0]] over ℤ has d_1 = 2. not: alternating forms over ℤ of the same rank are isometric.
from: m:based:symplectic_form

### matrices-r.positive-definite
kind: decision
statement: Over an ordered field (or ℂ with conjugation) a symmetric (hermitian) S is positive definite iff x*Sx > 0 for all x ≠ 0, iff all leading principal minors are > 0, iff all D-entries of LDLᵀ are > 0, iff over a real closed field all eigenvalues are > 0. It is semidefinite iff all principal minors (not only leading ones) are ≥ 0. Positive definite S has positive definite inverse, computed through LDLᵀ.
as-functor: open convex cone, stable under congruence by invertible matrices.
why: leading minors do not suffice for semidefinite: diag(0,−1).
origin: derived matrices-r.symmetric-diagonalization matrices-r.determinant
compute: exact ordered fields; over computable reals positivity is semidecidable; floating point through a Cholesky attempt.
engines: Sage: is_positive_definite (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L15783) ; Sage: is_positive_semidefinite (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L15657) ; Hecke: is_positive_definite (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Matrix.jl#L400) ; PARI/GP 2.15.4: qfsign (built-in help ?qfsign) ; Sage: inverse_positive_definite (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L13980) ; SymPy: is_positive_definite (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3746)
formal: mathlib Matrix.PosDef, Matrix.posDef_iff_dotProduct_mulVec, Matrix.IsHermitian.posDef_iff_eigenvalues_pos (over ℝ or ℂ), Matrix.PosDef.inv ; new for the criteria by minors and by LDLᵀ
needs: matrices-r.symmetric-diagonalization matrices-r.determinant
test: [[2,1],[1,2]] is positive definite. not: [[1,2],[2,1]] is positive definite.
from: m:based:is_positive_definite m:based:is_positive_semidefinite m:based:inverse_positive_definite

### matrices-r.cholesky
kind: constructor
statement: S symmetric (hermitian) positive definite over a real closed field (or its algebraic closure): there is a unique lower triangular L with positive real diagonal and S = LL*. L = L_1·√D for S = L_1DL_1*. Over ℚ the entries lie in a tower of square roots.
as-functor: homeomorphism from positive definite matrices to lower triangular matrices with positive diagonal over ℝ.
why: square roots of positive elements: over ℚ, [2] = LL* has no rational solution. Semidefinite S has a non-unique factor.
origin: derived matrices-r.symmetric-diagonalization matrices-r.positive-definite
compute: exact over real algebraic numbers; over floating point an approximation of L.
engines: Sage: cholesky (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L13594) ; SymPy: cholesky (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5485)
formal: mathlib LDL.lower_conj_diag (S = LDL* over ℝ or ℂ) ; new for S = LL*, uniqueness and real closed fields
needs: matrices-r.symmetric-diagonalization matrices-r.positive-definite
test: [[4,2],[2,2]] = LLᵀ with L = [[2,0],[1,1]]. not: [[1,2],[2,1]] has a Cholesky factor.
from: m:based:cholesky ; matrix form of based-lattices.cholesky, whose object is a lattice with form and basis

### matrices-r.lll
kind: constructor
statement: Rows b_1,…,b_m of A over ℤ (or ℚ), independent, with a positive definite form, 1/4 < δ ≤ 1, 1/2 ≤ η < √δ: there is U ∈ GL_m(ℤ) such that UA is (δ,η)-LLL-reduced: |μ_ij| ≤ η and ‖b*_i‖² ≥ (δ−μ_{i,i−1}²)‖b*_{i−1}‖². UA is not unique. For dependent rows the algorithm returns zero rows and a reduced basis; BKZ with block size β strengthens the second condition.
as-functor: object-level choice in the orbit GL_m(ℤ)·A; the lattice is unchanged.
why: positive definite: the Gram–Schmidt norms measure size. Independence only so that μ is defined.
origin: native
compute: exact integer or floating point with certified check of the inequalities; polynomial time for δ < 1.
engines: Sage: LLL (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L2991) ; PARI/GP 2.15.4: qflll (built-in help ?qflll) ; PARI/GP 2.15.4: qflllgram (built-in help ?qflllgram) ; GAP: LLLReducedBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/zlattice.gd#L342) ; Macaulay2: LLL (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/LLLBases.m2#L819) ; SymPy: lll_transform (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/polys/matrices/domainmatrix.py#L4091) ; Sage: BKZ (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L2779)
formal: new: reducedness predicate from InnerProductSpace.gramSchmidt
needs: matrices-r.congruence-gram matrices-r.unit-group matrices-r.gram-schmidt
test: (1,0),(4,1) in ℤ² reduces to (1,0),(0,1). not: the first LLL vector is always a shortest nonzero vector.
from: m:based:LLL m:based:LLL_gram m:based:is_LLL_reduced m:based:BKZ m:based:reduced_basis ; matrix form of based-lattices.lll, whose object is a lattice with form and basis

### matrices-r.gram-schmidt
kind: constructor
statement: k an ordered field, b_1,…,b_m independent in k^n with the standard form: b*_i = b_i − Σ_{j<i} μ_ij b*_j, μ_ij = ⟨b_i,b*_j⟩/⟨b*_j,b*_j⟩. The b*_i are orthogonal, span(b*_1..b*_i) = span(b_1..b_i); B = M·B* with M unit lower triangular, both unique. Normalising needs square roots. For ℂ use the hermitian form.
as-functor: function of the ordered family; equivariant for the orthogonal group acting on k^n.
why: ordered field so that ⟨b*,b*⟩ ≠ 0; over ℂ with the bilinear form (1,i) is isotropic.
origin: derived 056.standard-pairing
compute: exact ordered fields; for floating point an approximation, for which modified Gram–Schmidt or Householder is used.
engines: Sage: gram_schmidt (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L11394) ; GAP: LLLReducedBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/zlattice.gd#L342) ; SymPy: GramSchmidt (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/dense.py#L810)
formal: mathlib InnerProductSpace.gramSchmidt [Mathlib/Analysis/InnerProductSpace/GramSchmidtOrtho.lean:53] (over ℝ or ℂ) ; new over an ordered field
needs: 056.standard-pairing
test: (1,1),(1,0) ↦ (1,1),(1/2,−1/2), μ_21 = 1/2. not: the result is independent of the order of the b_i.
from: m:based:gram_schmidt ; matrix form of based-lattices.gram-schmidt, whose object is a lattice with form and basis

### matrices-r.qr
kind: constructor
statement: A ∈ Mat_{m×n}(ℝ) or (ℂ), m ≥ n: A = QR with Q*Q = 1_n (thin) and R upper triangular with r_ii ≥ 0; full version with Q ∈ U(m) and R of size m×n. For A of full column rank the thin factorisation with r_ii > 0 is unique, r_ii = ‖a*_i‖.
as-functor: continuous section on full-rank matrices of the action of U(m): R is a complete invariant of A up to left multiplication by unitary matrices.
why: square roots: over ℚ the column (1,1) has no unit multiple. Full column rank for uniqueness.
origin: derived matrices-r.gram-schmidt
compute: exact over real algebraic numbers; a floating point result is an approximation with QR = A+E, ‖E‖ small.
engines: Sage: QR (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10961) ; PARI/GP 2.15.4: matqr (built-in help ?matqr) ; Macaulay2: QRDecomposition (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/m2/mutablemat.m2#L301) ; SymPy: QRdecomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5513)
formal: mathlib InnerProductSpace.gramSchmidtOrthonormalBasis, InnerProductSpace.gramSchmidtOrthonormalBasis_inv_isUpperTriangular (the coordinate matrix is upper triangular) ; new for the matrix statement, the thin form and uniqueness
needs: matrices-r.gram-schmidt
test: [[3],[4]] = (3/5,4/5)ᵀ·[5]. not: Q and R are unique for A = 0.
from: m:based:QR

### matrices-r.singular-values
kind: method
statement: A ∈ Mat_{m×n}(ℂ): σ_1 ≥ … ≥ σ_p ≥ 0, p = min(m,n), the square roots of the p largest eigenvalues of A*A (n×n), with multiplicity. Invariant under U(m)×U(n); the number of nonzero σ_i is rank A; σ_1 = ‖A‖_2, Σσ_i² = ‖A‖_F², ∏σ_i = |det A| for m = n. Each σ_i is 1-Lipschitz in A for the operator norm.
as-functor: complete invariant of A up to unitary equivalence; continuous.
why: real and complex numbers with conjugation.
origin: derived matrices-r.characteristic-polynomial matrices-r.conjugate-transpose
compute: for entries in a real number field: exact algebraic numbers. Floating point values are approximations with absolute error of order ε‖A‖.
engines: Sage: singular_values (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L7143) ; SymPy: singular_values (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3790) ; Macaulay2: SVD (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/SVD-doc.m2#L6)
formal: mathlib LinearMap.singularValues [Mathlib/Analysis/InnerProductSpace/SingularValues.lean:97]
needs: matrices-r.characteristic-polynomial matrices-r.conjugate-transpose matrices-r.rank
test: [[3,0],[4,0]] has σ = (5,0). not: the singular values are the absolute values of the eigenvalues ([[0,1],[0,0]]: σ = (1,0)).
from: m:based:singular_values

### matrices-r.svd
kind: constructor
statement: A ∈ Mat_{m×n}(ℂ): A = UΣV* with U ∈ U(m), V ∈ U(n), Σ diagonal with entries matrices-r.singular-values. Σ is unique; for distinct nonzero σ_i the pairs (u_i,v_i) are unique up to a common phase; for repeated ones up to a common unitary matrix on the block. Over ℝ with orthogonal matrices.
as-functor: object-level choice of (U,V); not continuous where singular values coincide.
why: ℝ or ℂ: over ℚ singular values are irrational in general.
origin: derived matrices-r.singular-values matrices-r.spectral-theorem
compute: floating point: an approximation (Ũ,Σ̃,Ṽ) with ŨΣ̃Ṽ* close to A; the singular vectors of close singular values are not determined to working precision.
engines: Macaulay2: SVD (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/SVD-doc.m2#L6) ; SymPy: singular_value_decomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5510) ; Sage 10.9: SVD of matrices over RDF, CDF (sage/matrix/matrix_double_dense.pyx)
formal: new: matrix singular value decomposition from LinearMap.singularValues
needs: matrices-r.singular-values matrices-r.spectral-theorem
test: diag(2,−1) = 1·diag(2,1)·diag(1,−1). not: U and V are functions of A.
from: m:based:singular_values cap:matrices.core-and-backends

### matrices-r.pseudoinverse
kind: method
statement: A ∈ Mat_{m×n}(ℂ): the unique A⁺ with AA⁺A = A, A⁺AA⁺ = A⁺, AA⁺ and A⁺A hermitian. A⁺b is the least-squares solution of minimal norm of Ax = b. A⁺ = VΣ⁺U*; with A = CF of full rank, A⁺ = F*(FF*)⁻¹(C*C)⁻¹C*. Entries stay in any subfield closed under conjugation.
as-functor: (A*)⁺ = (A⁺)*, (A⁺)⁺ = A; (AB)⁺ = B⁺A⁺ fails; not continuous where the rank jumps.
why: a field with involution such that x*x = 0 ⟹ x = 0: over 𝔽_2, (1,1) has none.
origin: derived matrices-r.rank-factorization matrices-r.conjugate-transpose matrices-r.inverse
compute: exact over number fields closed under conjugation; floating point needs a rank tolerance.
engines: Sage: pseudoinverse (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L1762) ; SymPy: pinv (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5565) ; AbstractAlgebra: pseudo_inv (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L4410)
formal: new: Moore–Penrose inverse
needs: matrices-r.rank-factorization matrices-r.conjugate-transpose matrices-r.inverse
test: (1,1)⁺ = (1/2,1/2)ᵀ. not: A⁺A = 1 for all A.
from: m:based:pseudoinverse ; AbstractAlgebra's pseudo_inv is the pair (adj-like matrix, denominator) of an invertible matrix, a different operation

### matrices-r.spectral-theorem
kind: theorem
statement: A ∈ M_n(ℂ) is normal iff A = UDU* with U unitary, D diagonal; hermitian iff moreover D is real; unitary iff |d_i| = 1. A real symmetric matrix is QDQᵀ with Q real orthogonal. D is unique up to order; the eigenspaces, hence the projections onto them, are unique, U is not.
as-functor: normal operators ≃ orthogonal decompositions of ℂ^n indexed by distinct eigenvalues.
why: normal: [[1,1],[0,2]] is diagonalizable, not by a unitary matrix.
origin: derived endomorphism-modules.diagonalizable matrices-r.symmetry-predicates
compute: exact over algebraic numbers; Jacobi or QR iterations give approximations with error bound ε‖A‖ for the eigenvalues.
engines: PARI/GP 2.15.4: qfjacobi (built-in help ?qfjacobi) ; PARI/GP 2.15.4: mateigen (built-in help ?mateigen) ; Macaulay2: eigenvectors (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/eigenvectors-doc.m2#L6) ; SymPy: diagonalize (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3731) ; Sage: eigenmatrix_right (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L7893)
formal: mathlib Matrix.IsHermitian.spectral_theorem [Mathlib/Analysis/Matrix/Spectrum.lean:146]
needs: endomorphism-modules.diagonalizable matrices-r.symmetry-predicates
test: [[0,1],[1,0]] = Q diag(1,−1) Qᵀ with columns of Q (1,1)/√2, (1,−1)/√2. not: every real square matrix is orthogonally diagonalizable.
from: m:based:eigenvalues m:based:eigenvectors m:based:eigenvectors_left m:based:eigenvectors_right m:based:is_normal

### matrices-r.schur-decomposition
kind: theorem
statement: Every A ∈ M_n(ℂ) is UTU* with U unitary and T upper triangular, with the eigenvalues on the diagonal in any prescribed order; T is diagonal iff A is normal. Over ℝ with orthogonal U, T is block triangular with 1×1 and 2×2 blocks.
as-functor: object-level choice.
why: algebraically closed for triangular form; unitary needs the hermitian form.
origin: derived endomorphism-modules.triangularizable matrices-r.gram-schmidt
compute: QR iteration, floating point: ŨT̃Ũ* = A+E with small E; the eigenvalues of non-normal A can move by ε^{1/n}.
engines: Sage 10.9: schur() for matrices over RDF, CDF (sage/matrix/matrix_double_dense.pyx) ; Macaulay2: eigenvalues (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/eigenvalues-doc.m2#L6)
formal: new from Module.End.exists_eigenvalue ; mathlib Matrix.IsHermitian.spectral_theorem (hermitian matrices only)
needs: endomorphism-modules.triangularizable matrices-r.gram-schmidt
test: J_2(1) is its own Schur form. not: T is unique.
from: m:based:eigenvalues

### matrices-r.polar-decomposition
kind: theorem
statement: A ∈ M_n(ℂ): A = UP with P = (A*A)^{1/2} positive semidefinite, unique, and U unitary, unique iff A is invertible. GL_n(ℂ) ≅ U(n) × {positive definite matrices} as spaces.
as-functor: retraction GL_n(ℂ) → U(n), equivariant for left and right multiplication by unitary matrices.
why: conjugation and square roots.
origin: derived matrices-r.svd matrices-r.principal-square-root
compute: Newton iteration U_{k+1} = (U_k+U_k^{-*})/2, approximation; exact over algebraic numbers.
engines: none
formal: new for U and uniqueness ; mathlib CFC.abs (the factor P = (A*A)^{1/2})
needs: matrices-r.svd matrices-r.principal-square-root
test: [−2] = (−1)·2. not: U is unique for A = 0.
from: none ; survey 5.2 table of inexact decompositions

### matrices-r.bidiagonal-form
kind: constructor
statement: A ∈ Mat_{m×n}(ℂ), m ≥ n: UAV = B with U, V unitary and B zero outside the diagonal and first superdiagonal, reached by finitely many Householder reflections. The singular values of B are those of A. Not unique.
as-functor: object-level choice in the orbit of U(m)×U(n).
why: square roots of sums of squares.
origin: derived matrices-r.rotation-matrices matrices-r.conjugate-transpose
compute: exact with nested square roots, floating point approximation as first step of an SVD.
engines: SymPy: bidiagonalize (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3739) ; SymPy: bidiagonal_decomposition (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L3742)
formal: new: from Householder reflections (Submodule.reflection)
needs: matrices-r.rotation-matrices matrices-r.singular-values
test: every 2×2 upper triangular matrix is bidiagonal. not: singular values can be read off the diagonal of B.
from: m:based:singular_values

### matrices-r.principal-square-root
kind: constructor
statement: A ∈ M_n(ℂ) without eigenvalues in (−∞,0]: there is exactly one X with X² = A and all eigenvalues of positive real part; it is a polynomial in A. For positive semidefinite A there is exactly one positive semidefinite square root. Other square roots can form infinite families, or not exist: J_2(0).
as-functor: natural for conjugation; continuous on its domain.
why: spectrum condition: −1_2 has infinitely many real square roots and no principal one.
origin: derived endomorphism-modules.polynomial-action
compute: exact when eigenvalues and their roots are available; otherwise iterations (Denman–Beavers) as approximation.
engines: Sage: principal_square_root (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L15947) ; Sage: is_positive_definite (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L15783)
formal: mathlib CFC.sqrt (positive elements) [Mathlib/Analysis/SpecialFunctions/ContinuousFunctionalCalculus/Rpow/Basic.lean:231]
needs: endomorphism-modules.polynomial-action matrices-r.positive-definite
test: [[4,0],[0,9]] ↦ diag(2,3). not: every complex matrix has a square root.
from: m:based:principal_square_root

### matrices-r.exponential
kind: method
statement: A ∈ M_n(ℂ): exp(A) = ΣA^k/k!, convergent; exp(A+B) = exp A exp B if AB = BA; det exp A = e^{tr A}; exp(PAP⁻¹) = P exp(A)P⁻¹. For nilpotent A over any commutative ℚ-algebra it is a finite sum with inverse log(1+N) = Σ(−1)^{k+1}N^k/k on unipotent matrices.
as-functor: M_n(ℂ) → GL_n(ℂ), equivariant for conjugation; t ↦ exp(tA) is the homomorphism ℝ → GL_n with derivative A.
why: convergence: complete normed algebra, or nilpotent with denominators k!.
origin: derived endomorphism-modules.polynomial-action
compute: nilpotent: exact; symbolic through Jordan form; floating point by scaling and squaring, an approximation.
engines: Sage: exp (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L16517) ; SymPy: exp (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L4981) ; Hecke: exp (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LocalField/Elem.jl#L751) ; AbstractAlgebra: exp (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/AbsSeries.jl#L982)
formal: mathlib NormedSpace.exp, Matrix.exp_add_of_commute, Matrix.exp_conj, IsNilpotent.exp (nilpotent elements of a ℚ-algebra) ; new for det exp A = e^{tr A} and the logarithm on unipotent matrices
needs: endomorphism-modules.polynomial-action matrices-r.unit-group
test: exp [[0,1],[0,0]] = [[1,1],[0,1]]. not: exp(A+B) = exp A exp B for E_12 and E_21.
from: m:based:exp

### matrices-r.norms
kind: method
statement: On Mat_{m×n}(ℂ): ‖A‖_1 = max column sum of |a_ij|, ‖A‖_∞ = max row sum, ‖A‖_F = √(Σ|a_ij|²), ‖A‖_2 = σ_1. All satisfy ‖AB‖ ≤ ‖A‖‖B‖. For vectors ‖x‖_p = (Σ|x_i|^p)^{1/p}, p ≥ 1; x/‖x‖ is the normalised vector, x ≠ 0. Condition number κ(A) = ‖A‖‖A⁻¹‖.
as-functor: ‖·‖_1, ‖·‖_∞ and ‖·‖_2 are operator norms and make Mat(ℂ) a category enriched in normed spaces with ‖1_n‖ = 1 for n > 0; ‖·‖_F is submultiplicative with ‖1_n‖_F = √n; ‖·‖_2 and ‖·‖_F are invariant under unitary matrices, ‖·‖_1, ‖·‖_∞ under signed permutations.
why: an absolute value on R.
origin: derived 056.standard-pairing
compute: exact algebraic values for number field entries; floating point otherwise, ‖·‖_2 by singular values.
engines: Sage: norm (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L16260) ; SymPy: norm (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L5249) ; SymPy: condition_number (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L4441)
formal: mathlib Matrix.linfty_opNorm_def, Matrix.linfty_opNorm_mul, Matrix.frobenius_norm_def, Matrix.frobenius_norm_mul, Matrix.l2_opNorm_mul ; new for the 1-norm (the ∞-norm of the transpose), ‖A‖_2 = σ_1 and the condition number
needs: 056.standard-pairing matrices-r.singular-values
test: [[1,2],[3,4]]: ‖·‖_1 = 6, ‖·‖_∞ = 7, ‖·‖_F = √30. not: ‖A‖_F = ‖A‖_2 for all A.
from: m:based:norm m:based:normalized

### matrices-r.hadamard-bound
kind: theorem
statement: A ∈ M_n(ℂ): |det A| ≤ ∏‖row_i‖_2 and ≤ ∏‖column_j‖_2; equality for nonzero rows iff they are pairwise orthogonal. So integer determinants are determined by their values modulo m > 2·bound.
as-functor: inequality of functions on M_n(ℂ).
why: real or complex absolute value; over ℤ_p the bound is |det A| ≤ ∏max|a_ij|.
origin: derived matrices-r.determinant matrices-r.gram-schmidt
compute: upper bound in floating point rounded up, used as a certificate for modular algorithms.
engines: Sage: hadamard_bound (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L15972)
formal: mathlib Orientation.abs_volumeForm_apply_le (the inequality for n vectors in a real inner product space of dimension n), Orientation.abs_volumeForm_apply_of_pairwise_orthogonal (equality for orthogonal vectors) ; new for matrices, for ℂ and the converse of the equality case (Matrix.det_le is the weaker n!-bound)
needs: matrices-r.determinant matrices-r.gram-schmidt
test: |det [[1,2],[3,4]]| = 2 ≤ √5·5. not: |det A| ≤ ∏|a_ii|.
from: m:based:hadamard_bound

### matrices-r.height-content
kind: method
statement: For A over ℤ: height max|a_ij|, content gcd(a_ij) = generator of D_1(A), and A = c·A_0 with A_0 of content 1. For A over ℚ or the fraction field K of a PID R: the denominator is a generator d of {r ∈ R : rA ∈ Mat(R)}, A = d⁻¹(dA). Values up to units.
as-functor: content: functor from equivalence classes to ideals (it is D_1); height is no invariant of equivalence.
why: PID (gcd domain) so that the ideals are principal and d exists.
origin: derived matrices-r.determinantal-ideals 023.fraction-field
compute: gcd and lcm of finitely many entries.
engines: Sage: height (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L1515) ; Sage: denominator (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3506) ; AbstractAlgebra: content (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1996) ; SymPy: content (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/polys/matrices/domainmatrix.py#L2176) ; Sage: gcd (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L5672)
formal: mathlib Finset.gcd, Finset.extract_gcd (family divided by its gcd), IsLocalization.exist_integer_multiples_of_finite (a common denominator) ; new for the height and the least denominator
needs: matrices-r.determinantal-ideals 023.fraction-field
test: [[1/2,1/3]] has denominator 6. not: the denominator of A+B is the lcm of the denominators.
from: m:based:height m:based:gcd m:based:denominator

### matrices-r.rational-reconstruction
kind: constructor
statement: For N ≥ 1 and A ∈ Mat(ℤ/N): for bounds P, Q with 2PQ < N at most one matrix B over ℚ exists whose entries p/q in lowest terms satisfy |p| ≤ P, 0 < q ≤ Q, gcd(q,N) = 1 and p ≡ q·a_ij mod N. The centred lift chooses integers in (−N/2,N/2], and determines an integer matrix with 2|a_ij| < N.
as-functor: partial section of reduction ℤ_(N) → ℤ/N, entrywise; not additive.
why: 2PQ < N for uniqueness.
origin: derived matrices-r.base-change
compute: half-extended Euclid per entry.
engines: Sage: rational_reconstruction (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_integer_dense.pyx#L3513) ; Sage: lift_centered (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L833) ; Hecke: rational_reconstruction (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LinearAlgebra/Solve.jl#L118) ; AbstractAlgebra: lift (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/AbsSeries.jl#L95)
formal: new for the fractions ; mathlib ZMod.valMinAbs, ZMod.valMinAbs_mem_Ioc (the centred lift)
needs: matrices-r.base-change
test: 34 mod 101 with P = Q = 7 is 1/3. not: the centred lift of 3 mod 5 is 3 (it is −2).
from: m:based:rational_reconstruction m:based:lift m:based:lift_centered m:based:Mod m:based:mod

### matrices-r.numerical-approximation
kind: method
statement: For a matrix with real or complex entries that are computable numbers, and a precision p, a matrix à of dyadic numbers with |ã_ij−a_ij| ≤ 2^{−p}max(1,|a_ij|). à is data about A, not equal to A; predicates such as rank, invertibility and Jordan type are not determined by Ã, but det A ≠ 0 is certified by |det Ã| exceeding an error bound.
as-functor: no functor: the choice of à is not compatible with products.
why: none
origin: derived matrices-r.entry-map
compute: interval or ball arithmetic yields the certified error.
engines: Sage: numerical_approx (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L16371) ; SymPy: evalf (https://github.com/sympy/sympy/blob/b3c62513209a5cee01d08b83d6877fa71794b6e2/sympy/matrices/matrixbase.py#L2387) ; Sage: numpy (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L671)
formal: new: approximation relation on real matrices
needs: matrices-r.entry-map matrices-r.norms
test: [1/3] at 4 decimal digits is [0.3333]. not: the approximation of AB is the product of the approximations.
from: m:based:numerical_approx

### matrices-r.bistochastic
kind: theorem
statement: A real n×n matrix is doubly stochastic (entries ≥ 0, all row and column sums 1) iff it is a convex combination ΣtₖP_{σ_k} of permutation matrices (Birkhoff–von Neumann); at most (n−1)²+1 terms are needed. More generally, equal row and column sums s ≥ 0 with nonnegative entries gives a nonnegative combination with sum s. The decomposition is not unique.
as-functor: the doubly stochastic matrices form a convex monoid under multiplication, with extreme points S_n.
why: ordered field; nonnegative entries for the combination to be convex.
origin: derived matrices-r.permutation-matrix
compute: repeated perfect matchings in the support graph; exact over ℚ.
engines: Sage: is_bistochastic (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10330) ; Sage: as_sum_of_permutations (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10572)
formal: mathlib doublyStochastic_eq_convexHull_permMatrix [Mathlib/Analysis/Convex/Birkhoff.lean:167]
needs: matrices-r.permutation-matrix
test: [[1/2,1/2],[1/2,1/2]] = ½·1_2+½·swap. not: [[1,1],[0,0]] is doubly stochastic.
from: m:based:is_bistochastic m:based:as_sum_of_permutations

### matrices-r.cone-operators
kind: decision
statement: K ⊆ ℝ^n a closed convex cone with dual K^* = {y : ⟨x,y⟩ ≥ 0 on K}. L ∈ M_n(ℝ) is a positive operator if L(K) ⊆ K; cross-positive (exponentially positive) if ⟨Lx,s⟩ ≥ 0 for all x ∈ K, s ∈ K^* with ⟨x,s⟩ = 0, iff exp(tL)K ⊆ K for t ≥ 0; a Z-operator if −L is cross-positive; Lyapunov-like if ⟨Lx,s⟩ = 0 for these pairs.
as-functor: positive operators form a submonoid cone of M_n(ℝ); Lyapunov-like operators are the Lie algebra of Aut(K).
why: for polyhedral K it suffices to test the finitely many pairs of generators of K and K^*.
origin: derived 056.standard-pairing matrices-r.exponential
compute: polyhedral cones with exact ordered field entries.
engines: Sage: is_positive_operator_on (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L18239) ; Sage: is_cross_positive_on (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L18407) ; Sage: is_Z_operator_on (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L18543) ; Sage: is_lyapunov_like_on (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L18661)
formal: mathlib PointedCone.map (invariance is map ≤), PointedCone.dual ; new for the predicates and the exponential criterion
needs: 056.standard-pairing matrices-r.exponential
test: on K = ℝ²_{≥0}, [[−1,1],[0,2]] is cross-positive. not: it is a positive operator on K.
from: m:based:is_positive_operator_on m:based:is_cross_positive_on m:based:is_Z_operator_on m:based:is_lyapunov_like_on

### matrices-r.hamming-weight
kind: method
statement: For x ∈ U(R)^n the weight |{i : x_i ≠ 0}|, a metric d(x,y) = wt(x−y) on R^n; the density of a matrix is the fraction of nonzero entries and its bandwidth the least b with a_ij = 0 for |i−j| > b. Positions of nonzero entries are the support.
as-functor: invariant under monomial matrices with unit entries, not under GL_n.
why: decidable equality with 0 (computability).
origin: derived 053.support matrices-r.entries
compute: count.
engines: Sage: hamming_weight (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_element.pyx#L3813) ; Sage: nonzero_positions (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4913) ; Sage: density (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L10706) ; Hecke: nnz (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Sparse/Matrix.jl#L137) ; AbstractAlgebra: is_zero_entry (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L475)
formal: mathlib hammingNorm, hammingDist, Hamming.dist_eq_hammingDist (metric on the type synonym Hamming) ; new for density and bandwidth
needs: 053.support matrices-r.entries
test: wt(1,0,2) = 2. not: wt(x+y) = wt(x)+wt(y).
from: m:based:hamming_weight m:based:density m:based:get_bandwidth m:based:nonzero_positions m:based:nonzero_positions_in_row m:based:nonzero_positions_in_column m:based:support m:based:find

### matrices-r.pseudolinear-matrix
kind: comparison
statement: R commutative, θ : R → R a ring endomorphism, δ a θ-derivation, δ(rs) = θ(r)δ(s)+δ(r)s. In a basis b of a finite free M a pseudolinear map f, f(rx) = θ(r)f(x)+δ(r)x, has coordinates [f(x)] = A·θ([x])+δ([x]) with column j of A equal to [f(b_j)]. If the coordinates in a second basis are P·[x], then A' = P·A·θ(P)⁻¹ + P·δ(P⁻¹).
as-functor: bijection between pseudolinear endomorphisms of (M,b) and M_n(R).
why: basis: f is determined by f(b_j) and the rule.
origin: native
compute: ring arithmetic with θ, δ.
engines: Sage: FreeModulePseudoMorphism (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module_pseudomorphism.py#L29) ; Sage: pseudohom (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L3204)
formal: mathlib LinearMap.toMatrix [Mathlib/LinearAlgebra/Matrix/ToLin.lean:636] (case δ = 0, θ = id) ; new for pseudolinear maps
needs: 056.coordinates matrices-r.entry-map endomorphism-modules.pseudolinear
test: R = ℚ(t), δ = d/dt, θ = id, f = δ on R: A = 0, and with basis b' = t·b: A' = 1/t. not: matrices of pseudolinear maps change by conjugation.
from: m:based:FreeModulePseudoHomspace m:based:pseudoHom m:based:matrix

