# 054-based-module: Modules with a chosen finite ordered basis
objects: triples (n, M, b) with n ∈ ℕ and b : R^n ≅ M, equivalently an ordered basis (b_0,…,b_{n−1}); R any ring. For fixed n this is BasedModule(R, Fin n).
morphisms: as in 053: (σ : Fin n → Fin m, f linear) with f(b_i) = b'_{σ(i)}; over fixed n with σ = id there is exactly one map between any two objects. Arbitrary linear maps between modules with chosen bases are the morphisms of 056-coord.
kind: chosen
paired-with: 059-finite-rank-modules (existence of a finite basis); functor 054.to-finite-free, choice in the other direction 059.choose-basis with values in 056
equality: morphisms by σ; elements by coordinate vectors in R^n, decidable when equality in R is
forgets-to: 054.to-indexed 054.to-free-cover 054.to-finite-free 056.from-based
parallel-routes: to finitely generated modules by 054.to-free-cover then 052.forget-to-finitely-generated and by 054.to-finite-free then 059.forget-to-finitely-generated: cell 054.generated-square. To 051 by 054.to-indexed then 053.to-free-cover and by 054.to-free-cover then 052.to-indexed: cell 054.cover-square.

### 054.basis
kind: constructor
statement: An ordered basis of M: a tuple (b_0,…,b_{n−1}) such that c ↦ Σ c_i b_i is an isomorphism b : R^n ≅ M. The standard basis of R^n is e_0,…,e_{n−1}. This is the chosen datum whose existence is membership in 059.
as-functor: object of BasedModule(R, Fin n), equal to 053.from-basis at I = Fin n composed with 052.source-comparison.
why: n finite by definition of the category; R[x] has bases but none indexed by Fin n.
origin: derived 054.to-indexed 053.from-basis 052.source-comparison
compute: a tuple of vectors in R^n is a basis iff its matrix is invertible over R (determinant a unit for commutative R).
engines: Sage: basis (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L1814) ; Hecke: basis (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Fields.jl#L128) ; GAP: Basis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L640) ; AbstractAlgebra: gens (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Groups.jl#L153)
formal: mathlib Module.Basis (index Fin n) [Mathlib/LinearAlgebra/Basis/Defs.lean:87]
needs: 053.from-basis 052.source-comparison 054.to-indexed
test: ((1,0),(1,1)) is a basis of ℤ². not: ((2,1),(0,1)) is a basis of ℤ² (determinant 2).
from: api:054-A01 leaf:054-r01 m:based:basis m:based:bases m:based:gens m:based:gen op:modules_with_basis:ModulesWithBasis.ParentMethods.basis m:based:FreeModuleBasis m:based:default_basis m:based:set_default_basis m:based:basis_seq op:modules:Modules.SubcategoryMethods.WithBasis cat:vector_spaces:VectorSpaces.WithBasis

### 054.to-indexed
kind: functor
statement: The inclusion of ordered finite bases into bases indexed by sets, n ↦ Fin n; fully faithful, essential image the based modules with finite index set.
as-functor: fully faithful functor BasedModule_fin(R) → BasedModule(R).
why: none
origin: native
compute: relabelling.
engines: none
formal: lean-categories LeanCategories.Modules.BasedModule (I = Fin n, R commutative) ; new for the functor and a noncommutative ring
needs: 053.from-basis
test: a basis of polynomials of degree < 3 indexed by {1,x,x²} becomes one indexed by Fin 3 after ordering. not: the monomial basis of ℤ[x] is in the essential image.
from: api:054-A01 leaf:054-r01

### 054.to-free-cover
kind: functor
statement: Forget that the generating tuple has no relations: (n,M,b) ↦ (n,M,b : R^n ↠ M), fully faithful onto covers with zero relation submodule.
as-functor: BasedModule_fin(R) → FreeCover_fin(R).
why: none
origin: native
compute: none.
engines: none
formal: lean-categories LeanCategories.Modules.basedModuleToFreeCover (I = Fin n, R commutative) ; new for a noncommutative ring
needs: 054.basis 052.free-cover
test: ((1,0),(0,1)) becomes a cover of ℤ² with relations 0. not: every cover of a free module comes from a basis ((2,3) of ℤ).
from: api:054-A02 leaf:054-r02

### 054.to-finite-free
kind: functor
statement: (n,M,b) ↦ M in the full subcategory of finite free modules; essentially surjective, not full. The chosen basis, its order and its length n are forgotten.
as-functor: BasedModule_fin(R) → FiniteFree_R.
why: none
origin: native
compute: none.
engines: none
formal: new: from Module.Free.of_basis and Module.Finite.of_basis
needs: 054.basis 059.finite-free
test: ((1,0),(0,1)) and ((1,0),(1,1)) have the same image ℤ². not: multiplication by 2 on ℤ is the image of a map from the based module (1).
from: api:054-A02 leaf:054-r02

### 054.generated-square
kind: cell
statement: Forgetting to finitely generated modules through covers and through finite free modules agree.
as-functor: identity natural isomorphism 052.forget-to-finitely-generated ∘ 054.to-free-cover = 059.forget-to-finitely-generated ∘ 054.to-finite-free.
why: none
origin: native
compute: identities on M.
engines: none
formal: new: reflexivity
needs: 054.to-free-cover 054.to-finite-free 052.forget-to-finitely-generated 059.forget-to-finitely-generated
test: both routes send (ℤ²,e) to ℤ². not: the two routes to 058 differ by the coordinate isomorphism.
from: none ; coherence of A054-2

### 054.cover-square
kind: cell
statement: Forgetting to indexed covers through indexed bases and through finite covers agree: both give (Fin n, M, b∘κ⁻¹).
as-functor: identity natural isomorphism 053.to-free-cover ∘ 054.to-indexed = 052.to-indexed ∘ 054.to-free-cover.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: 054.to-indexed 054.to-free-cover 053.to-free-cover 052.to-indexed
test: both give the family e_0,e_1 of ℤ² indexed by Fin 2. not: they give different index sets.
from: none ; coherence of A054-1 and A054-2

### 054.length
kind: method
statement: The number n of basis vectors, a functor to the discrete category ℕ on isomorphisms. It is the length of the chosen basis; it equals the rank of M (059.rank) for every other basis as well when R has invariant basis number.
as-functor: BasedModule_fin(R) → FinSet by n ↦ Fin n on all maps; its value in ℕ is functorial on the core.
why: invariant basis number for the comparison with a rank: R = End_k(k^(ℕ)) satisfies R ≅ R² as left modules, so M = R has bases of lengths 1 and 2. Every nonzero commutative ring and every nonzero left Noetherian ring has it.
origin: derived 053.forget-to-index 005.cardinality
compute: stored.
engines: Sage: rank (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4842) ; Sage: dimension (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix_space.py#L1847) ; AbstractAlgebra: rank (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3359) ; Hecke: rank (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L531)
formal: mathlib Module.finrank_eq_card_basis [Mathlib/LinearAlgebra/Dimension/StrongRankCondition.lean:441]
needs: 054.basis 053.forget-to-index 005.cardinality
test: length of the standard basis of ℤ³ is 3. not: over every ring two finite bases of a module have the same length.
from: api:054-A02 leaf:054-r02 m:based:ngens m:based:degree m:based:dimension cat:vector_spaces:VectorSpaces.WithBasis.FiniteDimensional

### 054.coordinates
kind: method
statement: The isomorphism of sets with coordinates U(M) ≅ U(R)^n, x ↦ (x_0,…,x_{n−1}), x = Σ x_i b_i. It is the finite case of 053.coordinates composed with κ, so no element of R^n is excluded by a support condition.
as-functor: natural isomorphism, on maps with σ = id: U(M) → U(R)^n; the module-level version is 056.coordinates.
why: none
origin: derived 053.coordinates 052.source-comparison 025.forget-to-sets
compute: stored coordinates, or one linear solve when the basis is given in an ambient R^m.
engines: Sage: coordinates (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L2816) ; Oscar: coordinates (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/Posur.jl#L455) ; Hecke: coordinates (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/FPModuleDedekind.jl#L145) ; GAP: Coefficients (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L490)
formal: mathlib Module.Basis.equivFun [Mathlib/LinearAlgebra/Basis/Defs.lean:220]
needs: 054.basis 053.coordinates 052.source-comparison
test: (5,3) has coordinates (2,3) in the basis (1,0),(1,1). not: the coordinates of x do not depend on the order of the basis.
from: api:054-A03 leaf:054-r03 op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ElementMethods.dense_coefficient_list m:based:dense_coefficient_list m:based:coordinate_module m:based:coordinate_vector m:based:FiniteRankFreeModuleElement

### 054.enumeration
kind: method
statement: An enumeration of U(M) from one of U(R): enumerate U(R)^n as an n-fold product and transport along U(b). The module contributes only the isomorphism of 054.coordinates; the algorithm is the one for finite products of enumerated sets.
as-functor: transport of 046.enumeration along the isomorphism of 054.coordinates; not invariant under change of basis.
why: R countable: ℝ¹ has no enumeration. n finite is what makes the plain product enough; for infinite index sets see 053.enumeration.
origin: derived 046.product-traversal 054.coordinates 025.forget-to-sets
compute: every enumerated R; the k-th element is Σ (v_k)_i b_i.
engines: GAP: EnumeratorByBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L366)
formal: mathlib Equiv.countable_iff (existence) [Mathlib/Basic/Countable/Defs.lean:74]
needs: 054.coordinates 046.enumeration 046.product-traversal
test: for ℤ² with the standard basis and the enumeration of ℤ×ℤ the k-th vector is the k-th pair. not: ℤ² with two different bases gets the same enumeration by transport.
from: api:054-A03 leaf:054-r03 m:based:irange

### 054.transport
kind: method
statement: For a permutation σ of Fin n the basis (b_i) becomes (b_{σ⁻¹(i)}); for f : M ≅ N the image (f(b_i)) is a basis of N; for A ∈ GL_n(R^op) = Aut(R^n) the family b∘A is a basis of M.
as-functor: S_n and Aut_R(M) act on the set of bases; the second and the action of Aut(R^n) commute.
why: none
origin: derived 053.reindex
compute: permute or multiply coordinate vectors.
engines: none
formal: mathlib Module.Basis.map [Mathlib/LinearAlgebra/Basis/Defs.lean:166]
needs: 054.basis 053.reindex
test: the swap turns (e_0,e_1) into (e_1,e_0). not: applying x ↦ 2x to a basis of ℤ gives a basis of ℤ.
from: api:054-A01 leaf:054-r01

### 054.basis-torsor
kind: comparison
statement: For M free with a basis of length n, the set Bas_n(M) = Iso(R^n, M) of ordered bases of length n is a torsor: Aut_R(R^n) acts simply transitively on the right by b·A = b∘A, and Aut_R(M) simply transitively on the left by f·b = f∘b. A chosen b identifies GL(M) with Aut(R^n) by f ↦ b⁻¹fb.
as-functor: functor Core(FiniteFree_R) → (Aut(R^n)-torsors ∪ {∅}), M ↦ Bas_n(M).
why: M must have a basis of length n: Bas_2(ℤ) is empty.
origin: native
compute: finite R: |Bas_n(R^n)| = |GL_n(R)|; membership by invertibility.
engines: none
formal: mathlib Module.Basis.toMatrix_mul_toMatrix_flip (commutative R) [Mathlib/LinearAlgebra/Matrix/Basis.lean:257] ; new for the two simply transitive actions and a noncommutative ring
needs: 054.basis 054.transport
test: ℤ has the two bases (1),(−1), a torsor under {±1}. not: two bases of ℤ² differ by a unique permutation.
from: m:based:bases

### 054.dual-basis
kind: constructor
statement: For (n,M,b) the dual M^* = Hom_R(M,R) (a right R-module) has the ordered basis b_i^* with b_i^*(b_j) = δ_ij; f = Σ f(b_i)·b_i^* as x ↦ Σ x_i f(b_i), and x = Σ b_i^*(x) b_i. The double dual basis is the image of b under M ≅ M^{**}.
as-functor: functor on the core, (n,M,b) ↦ (n,M^*,b^*) over R^op; an isomorphism f : (M,b) → (N,b') of based modules goes to (f^*)⁻¹.
why: n finite: for M = R^(ℕ) the functionals b_i^* do not generate M^* ≅ R^ℕ.
origin: derived 053.coordinate-functional 025.dual
compute: for a basis given by the columns of B the dual basis is given by the rows of B⁻¹.
engines: none
formal: mathlib Module.Basis.dualBasis (commutative R) [Mathlib/LinearAlgebra/Dual/Basis.lean:135] ; new for a noncommutative ring
needs: 054.basis 053.coordinate-functional 025.dual
test: for (1,0),(1,1) of ℤ² the dual basis is x−y, y. not: the assignment b_i ↦ b_i^* defines a linear isomorphism M ≅ M^* independent of the basis.
from: m:based:dual_basis m:based:dual m:based:FreeModuleCoBasis cat:modules_with_basis:ModulesWithBasis.DualObjects m:based:FiniteRankDualFreeModule m:based:ReflexiveModule_dual

### 054.direct-sum
kind: constructor
statement: Concatenation: (n,M,b) ⊕ (m,N,c) = (n+m, M⊕N, (b_0,…,b_{n−1},c_0,…,c_{m−1})); the coproduct, with unit 0. Associativity holds on the nose for the ordered index sets.
as-functor: coproduct functor, transported from the coproduct of finite sets with the identification Fin n ⊔ Fin m ≅ Fin(n+m).
why: none
origin: derived 053.direct-sum 054.to-indexed
compute: concatenate.
engines: Sage: direct_sum (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L2788) ; Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/DirectSum.jl#L153) ; AbstractAlgebra: direct_sum (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/DirectSum.jl#L62)
formal: mathlib Module.Basis.prod [Mathlib/LinearAlgebra/Basis/Prod.lean:43]
needs: 053.direct-sum 054.to-indexed
test: ℤ ⊕ ℤ² has length 3. not: M⊕N and N⊕M have equal ordered bases under the swap (the order differs by a block permutation).
from: m:based:direct_sum cat:vector_spaces:VectorSpaces.WithBasis.CartesianProducts

### 054.tensor
kind: constructor
statement: R commutative. (n,M,b) ⊗ (m,N,c) has basis b_i⊗c_j, ordered lexicographically: index m·i+j for the chosen bijection Fin n × Fin m ≅ Fin(nm).
as-functor: monoidal structure over 053.tensor; the order is an extra choice of bijection, associative and unital but not symmetric on the nose.
why: R commutative as in 053.tensor.
origin: derived 053.tensor 054.to-indexed
compute: index arithmetic.
engines: Sage: tensor (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L974) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2378)
formal: mathlib Module.Basis.tensorProduct [Mathlib/LinearAlgebra/TensorProduct/Basis.lean:39]
needs: 053.tensor 054.to-indexed
test: ℤ²⊗ℤ³ has b_1⊗c_0 at index 3. not: the lexicographic orders of M⊗N and N⊗M correspond under the swap.
from: m:based:tensor_module cat:vector_spaces:VectorSpaces.WithBasis.TensorProducts cat:vector_spaces:VectorSpaces.WithBasis.FiniteDimensional.TensorProducts

