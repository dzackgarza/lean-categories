# 055-coord-indexed: Based modules with all linear maps
objects: the objects (I, M, b) of 053-based-module-indexed: a module with a chosen basis indexed by a set I.
morphisms: (I,M,b) → (J,N,b') is any R-linear map f : M → N, with no condition on the bases. Composition is that of linear maps. A linear map and its coordinate array are different things: the array is a function of f and both bases (055.coordinate-map).
kind: chosen
paired-with: 057-free-modules; the functor 055.forget-to-free is an equivalence of categories, its inverse on objects is the choice 057.choose-basis
equality: maps: f = g iff f(b_i) = g(b_i) for all i; decidable for finite I with decidable equality in N. Elements as in 053. Isomorphism: M ≅ N as modules, the bases do not matter.
forgets-to: 055.forget-to-free
parallel-routes: from 053 to 057 directly (053.to-free) and through this category: cell 055.based-square. The index set is not a functor on this category.

### 055.from-based
kind: functor
statement: The inclusion (I,M,b) ↦ (I,M,b), (σ,f) ↦ f of basis-preserving maps into all linear maps. Identity on objects, faithful for R ≠ 0, not full.
as-functor: BasedModule(R) → Coord(R), identity on objects.
why: R ≠ 0 for faithfulness: over the zero ring all maps are 0.
origin: native
compute: forget σ.
engines: none
formal: lean-categories LeanCategories.Modules.Coord.fromBasedModule (R commutative) ; new for a noncommutative ring
needs: 053.from-basis
test: the swap of e_1,e_2 comes from 053. not: e_1 ↦ e_1+e_2, e_2 ↦ e_2 comes from 053.
from: api:055-A01 leaf:055-r01 cat:modules_with_basis:ModulesWithBasis

### 055.forget-to-free
kind: functor
statement: (I,M,b) ↦ M, f ↦ f to the category of free modules. Fully faithful and surjective on objects, so an equivalence of categories; a quasi-inverse selects a basis of each free module, and two selections differ by a unique natural isomorphism whose components are the identities of M.
as-functor: equivalence Coord(R) → Free_R.
why: choosing a basis for every free module at once is a use of the axiom of choice; for one module given by finite data it is an algorithm (057.free).
origin: native
compute: forget b.
engines: none
formal: lean-categories LeanCategories.Modules.Coord.forget (Full, Faithful; R commutative) ; new for a noncommutative ring
needs: 053.from-basis 057.free
test: Hom from (ℤ,1) to (ℤ,−1) is Hom_ℤ(ℤ,ℤ) = ℤ. not: (ℤ²,e) and (ℤ²,b') with b' = (1,0),(1,1) are non-isomorphic objects here.
from: api:055-A01 leaf:055-r01 api:053-A03 leaf:053-r03

### 055.based-square
kind: cell
statement: 053.to-free equals the composite of 055.from-based and 055.forget-to-free.
as-functor: identity natural isomorphism 055.forget-to-free ∘ 055.from-based = 053.to-free.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: 055.from-based 055.forget-to-free 053.to-free
test: the swap of ℤ² gives the same linear map by both routes. not: the equality uses a change of basis.
from: none ; coherence of A055-1

### 055.on-basis
kind: constructor
statement: For a based module (I,M,b) and any module N, evaluation at the basis is a bijection Hom_R(M,N) ≅ U(N)^I, f ↦ (f(b_i))_i; the inverse sends (y_i) to the unique linear f with f(b_i) = y_i, f(x) = Σ x_i y_i. It is an isomorphism of abelian groups, and of R-modules for commutative R.
as-functor: natural isomorphism in N of functors Hom_R(M,−) ≅ U(−)^I; the adjunction 025.free-forgetful-adjunction transported along b.
why: none
origin: derived 025.free-forgetful-adjunction 053.coordinates
compute: any y : I → N; evaluation is a finite sum because x has finite support.
engines: Sage: module_morphism (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L227) ; GAP: LeftModuleHomomorphismByImages (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/vspchom.gd#L118) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; AbstractAlgebra: module_homomorphism (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/ModuleHomomorphism.jl#L257)
formal: mathlib Module.Basis.constr [Mathlib/LinearAlgebra/Basis/Defs.lean:507]
needs: 053.coordinates 025.free-forgetful-adjunction
test: there is a unique linear ℤ[x] → ℤ with x^n ↦ n. not: for the generators 2,3 of ℤ every pair of values extends to a linear map (0,1 does not).
from: op:modules_with_basis:ModulesWithBasis.MorphismMethods.on_basis op:modules_with_basis:ModulesWithBasis.ParentMethods.module_morphism m:based:on_basis m:based:ModuleMorphismByLinearity m:based:ModuleMorphism m:based:ModuleMorphismFromFunction m:based:hom m:based:im_gens cat:modules_with_basis:ModulesWithBasis.Homsets cat:modules_with_basis:ModulesWithBasisHomset cat:modules_with_basis:ModulesWithBasis.MorphismMethods cat:modules_with_basis:ModulesWithBasis.Homsets.ParentMethods m:based:FreeModuleHomset m:based:FiniteRankFreeModuleMorphism

### 055.coordinate-map
kind: comparison
statement: For based modules (I,M,b), (J,N,b') and f : M → N put a_{ji} = b'^*_j(f(b_i)). This gives an isomorphism of abelian groups Hom_R(M,N) ≅ {(a_{ji}) ∈ R^{J×I} : for each i only finitely many j with a_{ji} ≠ 0}, equal to f ↦ b'⁻¹ f b ∈ Hom(R^(I),R^(J)).
as-functor: natural isomorphism Hom(M,N) ≅ (R^(J))^I on pairs of objects with their coordinate isomorphisms; R-linear for R commutative.
why: column-finite, not finite: the identity of R^(ℕ) has infinitely many nonzero entries, and the array with a row of ones is allowed (the sum map R^(ℕ) → R) while a column of ones is not.
origin: derived 055.on-basis 053.coordinates
compute: a rule i ↦ finite column; a finite matrix when I and J are finite (matrices-r).
engines: Sage: on_basis (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/with_basis/morphism.py#L355) ; Oscar: matrix (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2421)
formal: mathlib Matrix.toLin (finite source); Module.Basis.constr with Finsupp values in general [Mathlib/LinearAlgebra/Matrix/ToLin.lean:647]
needs: 055.on-basis 053.coordinates
test: d/dx on ℤ[x] has a_{n−1,n} = n. not: every array in ℤ^{ℕ×ℕ} is the coordinate array of a linear map ℤ^(ℕ) → ℤ^(ℕ).
from: api:055-A02 leaf:055-r02 m:based:ModuleMorphismFromMatrix

### 055.composition
kind: cell
statement: Coordinate arrays multiply: (g f)_{ki} = Σ_j f_{ji}·g_{kj} in R, with the factors in this order for left modules over a noncommutative ring, and = Σ_j g_{kj} f_{ji} for commutative R; the sum is finite because column i of f is. The identity in one basis is (δ_ij).
as-functor: 055.coordinate-map is an equivalence of categories from Coord(R) to the category with objects sets I and morphisms column-finite arrays with this product: fully faithful and surjective on objects, not injective on them since each I carries many (M,b).
why: the middle basis must be the same for both arrays; otherwise insert the change of coordinates (.change-of-basis).
origin: derived 055.coordinate-map
compute: finite column combinations.
engines: none
formal: mathlib LinearMap.toMatrix_comp (R commutative, finite bases) [Mathlib/LinearAlgebra/Matrix/ToLin.lean:812] ; new for infinite index sets and a noncommutative ring
needs: 055.coordinate-map
test: over ℤ, the arrays of d/dx and of multiplication by x satisfy DX−XD = 1. not: for R noncommutative the array of gf on left modules is Σ_j g_{kj} f_{ji} (1×1 case: x ↦ xa then x ↦ xb is x ↦ xab).
from: api:055-A03 leaf:055-r03

### 055.change-of-basis
kind: cell
statement: For two bases b, b̃ of M and c, c̃ of N with P = b̃⁻¹b and Q = c̃⁻¹c the arrays of one map f satisfy Ã = Q A P⁻¹, products of arrays being those of 055.composition. The identity of M, read from basis b to basis b̃, has array P, which is the identity array only if b = b̃.
as-functor: naturality of 055.coordinate-map in both variables along the isomorphisms id_M : (M,b) → (M,b̃) and id_N of this category.
why: none
origin: derived 055.coordinate-map 053.change-of-frame
compute: for infinite index sets: evaluate column by column.
engines: none
formal: mathlib basis_toMatrix_mul_linearMap_toMatrix_mul_basis_toMatrix (R commutative, finite bases) [Mathlib/LinearAlgebra/Matrix/Basis.lean:204] ; new for infinite index sets and a noncommutative ring
needs: 055.coordinate-map 053.change-of-frame
test: x ↦ 2x on ℤ² has array 2·1 in every basis. not: changing the basis leaves the array of id : (M,b) → (M,b̃) equal to the identity matrix.
from: api:055-A03 leaf:055-r03 m:based:FreeModuleHomset

### 055.direct-sum
kind: constructor
statement: ⊕ of based modules with the disjoint union basis is a coproduct in this category for any family, and a biproduct for finite families: the projections are linear, although they are not morphisms of 053.
as-functor: coproduct functor over 053.direct-sum; 055.forget-to-free preserves it.
why: finite families for the product: a map ℤ → ⊕_ℕ ℤ has finitely many nonzero components, so the family of identities ℤ → ℤ, n ∈ ℕ, does not factor through ⊕_ℕ ℤ.
origin: derived 053.direct-sum 025.direct-sum
compute: concatenation of index sets.
engines: Sage: cartesian_product (https://github.com/sagemath/sage/blob/10.9/src/sage/homology/chain_complex.py#L1816) ; Sage: block_sum (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L2792)
formal: mathlib Module.Basis.prod (two summands) [Mathlib/LinearAlgebra/Basis/Prod.lean:43] ; new for any family and the universal property
needs: 053.direct-sum 025.direct-sum
test: the projection ℤ[x]⊕ℤ → ℤ is a morphism here. not: that projection is a morphism of based modules.
from: m:based:cartesian_projection m:based:cartesian_embedding

### 055.pairing
kind: constructor
statement: R commutative. For based modules (I,M,b), (J,N,c) the bilinear maps β : M×N → P correspond to families (β(b_i,c_j)) ∈ P^{I×J}, with β(x,y) = Σ x_i y_j β(b_i,c_j). For P = R the family is the Gram array of β.
as-functor: natural isomorphism Bil(M,N;P) ≅ U(P)^{I×J}; with change of bases G̃ = (P_b⁻¹)ᵀ G P_c⁻¹.
why: R commutative: for R noncommutative β(ax,by) = ab β(x,y) forces the values into elements killed by commutators.
origin: derived 055.on-basis 053.tensor 025.tensor
compute: finite sums over the supports.
engines: Sage: bilinear_form (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/with_basis/cell_module.py#L188) ; Hecke: gram_matrix (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/QuadForm/Herm/Genus.jl#L533)
formal: mathlib LinearMap.toMatrix₂ [Mathlib/LinearAlgebra/Matrix/SesquilinearForm.lean:330]
needs: 055.on-basis 053.tensor 025.tensor
test: the form with β(b_1,b_2) = 1, β(b_2,b_1) = 0 is a bilinear form on ℤ². not: Gram arrays transform by conjugation P G P⁻¹.
from: m:based:nonzero_bilinear_form op:modules_with_basis:ModulesWithBasis.TensorProducts.ElementMethods.apply_multilinear_morphism m:based:bilinear_form_matrix m:based:sym_bilinear_form ; formed modules themselves are 031 and 032

### 055.scalar-diagonal-map
kind: constructor
statement: For a family d : I → R of central elements the linear map D_d(b_i) = d_i b_i; D_d D_e = D_{de}, and D_d is an isomorphism iff every d_i is a unit. For a bijection σ : I → J and units d_i the monomial map b_i ↦ d_i b'_{σ(i)} is an isomorphism with inverse b'_{σ(i)} ↦ d_i⁻¹ b_i.
as-functor: monoid homomorphism Z(R)^I → End_R(M), depending on b.
why: central or acting on the correct side: over noncommutative R, x ↦ Σ x_i d_i b_i is linear for all d_i ∈ R and D_d D_e uses the product e·d.
origin: derived 055.on-basis
compute: coordinatewise; inverse by coordinatewise inversion.
engines: Sage: DiagonalModuleMorphism (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/with_basis/morphism.py#L1400) ; Macaulay2: diagonalMatrix (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/diagonalMatrix-doc.m2#L6)
formal: mathlib Matrix.diagonal (finite index set) [Mathlib/Data/Matrix/Diagonal.lean:55]
needs: 055.on-basis
test: x^n ↦ (n+1)x^n on ℚ[x] is invertible. not: it is invertible on ℤ[x].
from: m:based:DiagonalModuleMorphism m:based:pointwise_inverse m:based:pointwise_inverse_function m:based:PointwiseInverseFunction m:based:inverse_of_unit

### 055.triangular-map
kind: method
statement: Let J be linearly ordered, φ : I → J injective and f : M → N linear with f(b_i) = u_i b'_{φ(i)} + (terms of index < φ(i)), all u_i ∈ R^×. Then f is injective. If J is well-ordered, the classes of b'_j with j ∉ φ(I) are a basis of N/f(M); in particular f is an isomorphism iff φ is bijective.
as-functor: statement about morphisms of 055 between objects with ordered index sets; for I = J well-ordered the maps with φ = id are a subgroup of Aut(M).
why: units u_i: b_1 ↦ 2b_1 on ℤ is triangular with φ = id and not surjective. Well-ordered J: on the basis (b_i)_{i∈ℤ} the map b_i ↦ b_i + b_{i−1} has φ = id and cokernel ≅ R.
origin: native
compute: preimages and cokernel coordinates by repeated subtraction of leading terms; φ and membership in φ(I) must be computable.
engines: Sage: TriangularModuleMorphism (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/with_basis/morphism.py#L417) ; Sage: coreduced (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/with_basis/morphism.py#L983) ; Sage: preimage (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/with_basis/morphism.py#L882)
formal: new: well-founded induction on the leading index of 053.leading-term
needs: 053.leading-term 009.linear-order 053.support
test: x^n ↦ (x+1)^n is an automorphism of ℤ[x]. not: x^n ↦ x^n + x^{n+1} on ℤ[x] is surjective (φ(n) = n+1 misses 0).
from: m:based:TriangularModuleMorphism m:based:TriangularModuleMorphismByLinearity m:based:TriangularModuleMorphismFromFunction m:based:coreduced m:based:preimage m:based:section m:based:cokernel_basis_indices m:based:cokernel_projection

### 055.echelon-family
kind: constructor
statement: An echelon family in (J,N,b'), J linearly ordered, is a family (v_k)_{k∈K} with distinct leading indices ℓ(k) and leading coefficients 1; it is reduced if moreover the coefficient of v_k at ℓ(k') is 0 for k' ≠ k. It is independent. Over a field every finite-dimensional subspace has exactly one reduced echelon basis for the given order.
as-functor: for fixed (J,N,b',<): bijection between finite-dimensional subspaces and finite reduced echelon families; it depends on the basis and the order.
why: field for existence: over ℤ the subgroup 2ℤ ⊆ ℤ has no element with leading coefficient 1; over ℤ use matrices-r.hermite-form. Finite dimension is computability: elimination runs on finitely many generators.
origin: native
compute: Gaussian elimination on finitely many generators with decidable equality and inverses.
engines: Sage: echelon_form (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L8490) ; GAP: SemiEchelonBasis (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/basis.gd#L696) ; GAP: TriangulizeMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1385) ; AbstractAlgebra: rref (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2582)
formal: mathlib Matrix.IsReducedRowEchelon (finite index sets) [Mathlib/LinearAlgebra/Matrix/Echelon/Basic.lean:88]
needs: 053.leading-term 053.independence-decision 009.linear-order
test: span of b_1+b_2, b_1−b_2 over ℚ has the reduced family b_1, b_2. not: the reduced echelon basis is the same for every order of the basis of N (span of b_1+2b_2).
from: op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.ParentMethods.echelon_form op:modules_with_basis:ModulesWithBasis.ParentMethods.echelon_form m:based:echelon_form op:modules_with_basis:ModulesWithBasis.ParentMethods.submodule m:based:submodule m:based:echelonized_basis m:based:echelon_coordinates m:based:echelon_coordinate_vector m:based:SubmoduleWithBasis m:based:has_user_basis op:modules_with_basis:ModulesWithBasis.ParentMethods.intersection op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods.image_basis op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.MorphismMethods.kernel_basis m:based:kernel_basis

### 055.quotient-basis
kind: constructor
statement: Let L ⊆ N be the span of a reduced echelon family with leading index set Λ ⊆ J. Then the classes of b'_j, j ∈ J∖Λ, are a basis of N/L; the projection N → N/L subtracts Σ_k x_{ℓ(k)} v_k from x, and b'_j-class ↦ b'_j is a linear section, the retraction onto normal forms.
as-functor: functor from (based module, reduced echelon family) to Coord(R); the projection is a map in this category.
why: leading coefficients 1: ℤ/2ℤ has no basis over ℤ.
origin: derived 055.echelon-family 025.quotient
compute: reduction of x by the finitely many v_k whose leading index lies in supp x.
engines: Sage: QuotientModuleWithBasis (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/with_basis/subquotient.py#L18) ; Sage: quotient_module (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L1881) ; Sage: retract (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L7180) ; Sage: lift (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix1.pyx#L793)
formal: new: from .echelon-family and Submodule.mkQ
needs: 055.echelon-family 025.quotient 053.projection-section
test: ℤ[x]/(x²−1) as a module has basis 1, x. not: for L = 2ℤ ⊆ ℤ the class of 1 is a basis of ℤ/L.
from: op:modules_with_basis:ModulesWithBasis.ParentMethods.quotient_module m:based:QuotientModuleWithBasis m:based:quotient_module m:based:retract m:based:lift m:based:reduce

### 055.tensor
kind: constructor
statement: R commutative: the tensor product of based modules with all linear maps is symmetric monoidal; the array of f⊗g is (f⊗g)_{(j,l),(i,k)} = f_{ji} g_{lk}.
as-functor: symmetric monoidal structure on Coord(R), making 055.forget-to-free and 055.from-based strong monoidal.
why: R commutative as in 053.tensor.
origin: derived 053.tensor 025.tensor 055.coordinate-map
compute: products of column entries.
engines: Sage: tensor (https://github.com/sagemath/sage/blob/10.9/src/sage/categories/modules_with_basis.py#L974) ; Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2378)
formal: mathlib TensorProduct.toMatrix_map [Mathlib/LinearAlgebra/TensorProduct/Matrix.lean:42]
needs: 053.tensor 025.tensor 055.coordinate-map
test: (d/dx)⊗id on ℤ[x]⊗ℤ[y] is ∂/∂x. not: (f⊗g)_{(j,l),(i,k)} = f_{ji}+g_{lk}.
from: cat:modules_with_basis:ModulesWithBasis.TensorProducts

