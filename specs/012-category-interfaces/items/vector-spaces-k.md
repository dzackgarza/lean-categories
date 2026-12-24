# vector-spaces-k: Vector spaces over a division ring
objects: modules over a division ring K, of any dimension; statements with duals as objects of the same category, tensor products and determinants assume K commutative and say so. Everything of 025 applies; this file has only what fails for general rings.
morphisms: K-linear maps.
kind: existence
paired-with: 054-based-module (a chosen basis); existence of a basis is a theorem, a basis is data
equality: isomorphism is equality of dimension (vector-spaces-k.isomorphic-iff-dimension); subspaces, maps, elements as in 025
forgets-to: vector-spaces-k.as-modules to Mod_K; 025.forget-to-sets
parallel-routes: Vect_K -> free modules (057) -> Mod_K and Vect_K -> Mod_K: `cell vector-spaces-k.as-modules`, identity components

### vector-spaces-k.as-modules
kind: functor
statement: Vect_K=Mod_K for K a division ring, the identity functor; it also lands in free modules, and Free_K=Mod_K here. Hence every notion that all free modules have (projective, flat) or that every module over a semisimple ring has (injective, semisimple) holds for all objects.
as-functor: Isomorphism of categories. A ring R≠0 with all modules free is a division ring.
why: Division ring (truth): over Z/6 all modules are projective and Z/2 is not free.
origin: native
compute: total.
engines: none
formal: mathlib Module.Free.of_divisionRing ; new for the converse
needs: 025.from-scalar-operation 057.free
test: Q-vector spaces. not: Z-modules.
from: cat:vector_spaces:VectorSpaces ; Mathlib, the declaration under formal

### vector-spaces-k.basis-exists
kind: theorem
statement: Every independent family extends to a basis and every generating set contains one; all bases of V have the same cardinality.
as-functor: The functor from modules with a chosen basis (054) to Vect_K forgetting it is surjective on objects; it has no section that is a functor.
why: Uses the axiom of choice for infinite dimension (it is equivalent to it over all fields); for finitely generated V no choice is needed.
origin: native
compute: V given by a finite generating set with decidable linear dependence: greedy selection.
engines: Sage: vector space basis ; Magma: ExtendBasis
formal: mathlib Module.Basis.ofVectorSpace, Module.Basis.extend, Module.Basis.ofSpan, mk_eq_mk_of_basis
needs: 025.is-linearly-independent 025.is-generating-family vector-spaces-k.as-modules
test: (1,1),(1,2) in Q^2. not: a basis of the reals over Q can be listed by an algorithm.
from: ; Mathlib, the declaration under formal

### vector-spaces-k.dimension
kind: functor
statement: dim V=cardinality of a basis=030.rank=length if finite. dim(V+W)=dim V+dim W, dim(V tensor W)=dim V·dim W, dim Hom(V,W)=dim V dim W for V,W finite-dimensional (K commutative), dim V=dim U+dim V/U.
as-functor: Core(Mod_K)->discrete cardinals, a complete invariant.
why: V,W finite-dimensional in the formula for Hom (truth): dim Hom(K^(N),K)=dim K^N is uncountable while the product is countable.
origin: derived 030.rank
compute: V finitely presented over a computable division ring: elimination.
engines: Oscar: vector_space_dim (https://github.com/oscar-system/Oscar.jl/blob/master/src/Modules/UngradedModules/SubquoModule.jl) ; QPA: Dimension (https://github.com/gap-packages/qpa/blob/master/lib/module.gd) ; Sage: dimension ; Macaulay2: rank (https://github.com/Macaulay2/M2/blob/master/M2/Macaulay2/packages/Macaulay2Doc/functions/rank-doc.m2)
formal: mathlib rank_eq_card_basis, rank_tensorProduct, Module.finrank_linearMap, Submodule.rank_quotient_add_rank
needs: 030.rank vector-spaces-k.basis-exists
test: dim K[x]=aleph_0, dim K^N is uncountable. not: dim V=card V.
from: op:vector_spaces:VectorSpaces.ParentMethods.dimension ; Mathlib, the declaration under formal

### vector-spaces-k.isomorphic-iff-dimension
kind: decision
statement: V≅W iff dim V=dim W; two chosen bases indexed by one set give the isomorphism.
as-functor: The dimension functor is injective on components.
why: none
origin: derived vector-spaces-k.dimension
compute: finite dimensions; for countable bases a bijection of enumerated bases.
engines: none
formal: mathlib Module.nonempty_linearEquiv_iff_rank_eq
needs: vector-spaces-k.dimension 030.isomorphism-decision
test: K[x]≅K^(N). not: K[x]≅K[[x]] as vector spaces.
from: api:030-A03 leaf:030-r03 ; Mathlib, the declaration under formal

### vector-spaces-k.all-subspaces-split
kind: theorem
statement: Every U<=V has a complement; every short exact sequence splits; every mono has a retraction and every epi a section.
as-functor: The complements of U form a torsor under Hom(V/U,U).
why: none
origin: derived 028.complement vector-spaces-k.basis-exists
compute: extend a basis of U to V.
engines: none
formal: mathlib Submodule.exists_isCompl ; new for the torsor of complements
needs: 028.complement vector-spaces-k.basis-exists
test: Complement of K(1,1) in K^2: K(1,0). not: a complement is canonical.
from: ; Mathlib, the declaration under formal

### vector-spaces-k.maps-by-rank
kind: theorem
statement: f,g:V->W are equivalent (027.equivalence-and-conjugacy) iff rank, nullity and corank agree. dim V=rank f+nullity f. If dim V=dim W is finite: injective iff surjective iff bijective.
as-functor: Complete invariant of Core(Arr(Vect_K)): triples of cardinals (rank,nullity,corank).
why: Finite dimension in the last statement (truth): the shift on K^(N).
origin: derived 027.rank-nullity 027.equivalence-and-conjugacy
compute: echelon form.
engines: none
formal: mathlib LinearMap.rank_range_add_rank_ker, LinearMap.injective_iff_surjective_of_finrank_eq_finrank ; new for the classification by rank, nullity and corank
needs: 027.rank-nullity 027.equivalence-and-conjugacy vector-spaces-k.all-subspaces-split
test: Rank 1 maps K^2->K^2 are one class. not: rank f=rank g implies conjugate.
from: ; Mathlib, the declaration under formal

### vector-spaces-k.dual-space
kind: functor
statement: V^*=Hom(V,K) (K commutative: again in Vect_K). V->V^** is injective always, bijective iff dim V is finite. If dim V is infinite, dim V^*=card(K)^{dim V}>dim V. U|->U^perp is an order reversing bijection for finite dim, and U=(U^perp)_perp always.
as-functor: Exact contravariant functor; an equivalence on finite-dimensional spaces.
why: Finite dimension (truth) as stated.
origin: derived 025.dual 028.annihilator-duality
compute: finite dimension: transposed maps.
engines: none
formal: mathlib Module.eval_ker, rank_dual_eq_card_dual_of_aleph0_le_rank, Subspace.dualAnnihilator_dualCoannihilator_eq, Subspace.orderIsoFiniteDimensional
needs: 025.dual 025.double-dual 028.annihilator-duality vector-spaces-k.basis-exists
test: (K[x])^*≅K^N. not: every subspace of V^* is U^perp for some U (infinite dim V).
from: cat:vector_spaces:VectorSpaces.DualObjects ; Mathlib, the declaration under formal

### vector-spaces-k.tensor-exact
kind: theorem
statement: For K commutative: tensor is exact in both variables; V^* tensor W->Hom(V,W) is injective with image the finite rank maps, bijective iff dim V or dim W is finite; (U tensor W)∩(U' tensor W)=(U∩U') tensor W.
as-functor: Vect_K closed symmetric monoidal with exact tensor.
why: Finite dimension as stated (truth): id of K^(N) has infinite rank.
origin: derived 025.hom-tensor-comparison 025.tensor-direct-sum
compute: total.
engines: none
formal: mathlib dualTensorHom, dualTensorHom_bijective, Module.Flat (exactness) ; new for injectivity, the image and the intersection formula
needs: 025.hom-tensor-comparison 025.tensor-direct-sum vector-spaces-k.as-modules
test: The rank of a tensor in V tensor W is the rank of V^*->W. not: V^* tensor W^*->(V tensor W)^* is onto for infinite dimension of both.
from: cat:vector_spaces:VectorSpaces.TensorProducts ; Mathlib, the declaration under formal

### vector-spaces-k.finite-dimensional
kind: functor
statement: The full subcategory of finite-dimensional spaces: abelian, closed under tensor, Hom, duals (K commutative); equal to noetherian, artinian, finite length, dualizable objects of Vect_K.
as-functor: Inclusion FinVect_K->Vect_K; equivalent to the category of numbers n and matrices only after choosing bases (matrices-r.to-modules).
why: The restriction is this subcategory; Vect_K itself has all dimensions.
origin: derived 059.finite-free vector-spaces-k.as-modules
compute: all operations of 025 are finite linear algebra over a computable field.
engines: Magma: VectorSpace (https://magma.maths.usyd.edu.au/magma/handbook/modules_over_an_algebra_and_group_representations) ; Oscar: vector_space ; Sage: VectorSpace
formal: mathlib FiniteDimensional, FGModuleCat, FGModuleCat.instAbelian ; new for the equality with the dualizable objects
needs: 059.finite-free vector-spaces-k.as-modules matrices-r.to-modules
test: Hom(K^2,K^3) has dimension 6. not: K^N is an object.
from: cat:vector_spaces:VectorSpaces.FiniteDimensional cat:modules:Modules.FiniteDimensional op:modules:Modules.SubcategoryMethods.FiniteDimensional cat:vector_spaces:VectorSpaces.FiniteDimensional.TensorProducts cat:modules:Modules.FiniteDimensional.TensorProducts ; Mathlib, the declaration under formal

### vector-spaces-k.grassmannian
kind: functor
statement: For a finite cardinal d, Gr_d(V)=set of subspaces of dimension d; Aut(V) acts transitively on it, for V of any dimension; for K=F_q and dim V finite it has the Gaussian binomial number of points. For commutative K, U|->Lambda^d U embeds Gr_d(V) in the lines of Lambda^d V.
as-functor: Core(Vect_K)->Sets; linear monos V->W induce Gr_d(V)->Gr_d(W).
why: d finite for transitivity (truth): then the codimension is determined by d and dim V; for infinite d, V itself and a subspace of codimension 1 have equal dimension and lie in different orbits. Finite K and dim V for the count.
origin: derived 028.lattice 025.exterior-power
compute: K finite: enumeration by reduced echelon forms.
engines: none
formal: new from 028.lattice and vector-spaces-k.dimension ; mathlib Module.Grassmannian (submodules with projective quotient of rank k: subspaces of codimension k) ; lean-categories LeanCategories/Topology/RealGrassmannian.lean (quotient of orthonormal frames in ℝ^k)
needs: 028.lattice 025.exterior-power vector-spaces-k.dimension
test: |Gr_1(F_2^3)|=7. not: Gr_d(V) is a vector space.
from: ; standard theory

### vector-spaces-k.restriction-from-larger-field
kind: comparison
statement: For division rings k in K: dim_k V=dim_K V·dim_k K; dim_K(K tensor_k W)=dim_k W. For a prime field of K every K-space is one over it.
as-functor: Restriction and extension of scalars on dimensions.
why: k in K division rings; no finiteness, the product is of cardinals.
origin: derived 025.restriction-of-scalars 025.extension-of-scalars
compute: finite values.
engines: none
formal: mathlib rank_mul_rank, Module.rank_baseChange
needs: 025.restriction-of-scalars 025.extension-of-scalars vector-spaces-k.dimension
test: dim over the reals of C^2 is 4. not: dim is preserved by restriction.
from: op:fields:Fields.ParentMethods.vector_space ; Mathlib, the declaration under formal

