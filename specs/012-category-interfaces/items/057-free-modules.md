# 057-free-modules: Free modules (existence of a basis)
objects: left R-modules M over any ring R that admit a basis, of any cardinality; no basis is part of the object.
morphisms: all R-linear maps. A full subcategory of Mod_R.
kind: existence
paired-with: 053-based-module-indexed (basis-preserving maps) and 055-coord-indexed (all linear maps); functors 053.to-free, 055.forget-to-free; the choice 057.choose-basis goes to 055 only
equality: as in Mod_R; elements of M are compared through any basis; isomorphism M ≅ N iff bases of equal cardinality exist
forgets-to: 057.forget-to-modules
parallel-routes: from 055 to Mod_R by 057.forget-to-modules after 055.forget-to-free, and by 053.to-free-cover on objects: cell 053.forget-square on basis-preserving maps; for arbitrary linear maps only the route through 057 exists.

### 057.free
kind: theorem
statement: M is free iff there are a set I and an isomorphism R^(I) ≅ M, equivalently M is in the essential image of 025.free. The predicate is invariant under isomorphism.
as-functor: full replete subcategory Free_R ⊆ Mod_R, the essential image of 025.free on objects.
why: none
origin: native
compute: decidable for finitely presented modules over ℤ, k[x] and fields (invariant factors); for k[x_1,…,x_n] equivalent to projective (057.quillen-suslin), decidable through Fitting ideals.
engines: Macaulay2: isFreeModule (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/isFreeModule-doc.m2#L6) ; Hecke: is_free (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L1168)
formal: mathlib Module.Free [Mathlib/LinearAlgebra/FreeModule/Basic.lean:47]
needs: 025.free
test: ℤ² and ℤ[x] are free over ℤ. not: ℚ is a free ℤ-module.
from: api:057-A01 leaf:057-r01 api:057-A02 leaf:057-r02 m:based:VectorSpace m:based:FreeModule cap:modules.free-and-quotient

### 057.forget-to-modules
kind: functor
statement: The inclusion of the full subcategory; fully faithful, preserves all coproducts, reflects isomorphisms.
as-functor: Free_R → Mod_R.
why: none
origin: native
compute: none.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.FreeModuleCat
needs: 057.free
test: Hom of ℤ and ℤ² in Free is Hom_ℤ(ℤ,ℤ²). not: cokernels of Mod_ℤ of maps in Free lie in Free (ℤ/2).
from: api:057-A01 leaf:057-r01

### 057.free-module
kind: functor
statement: The functor I ↦ R^(I), σ ↦ R^(σ) with values in free modules; essentially surjective, neither full nor (for R = 0) faithful.
as-functor: Sets → Free_R, 025.free with restricted codomain.
why: none
origin: derived 025.free 053.standard 053.to-free
compute: finite supports.
engines: Sage: FreeModule (https://github.com/sagemath/sage/blob/10.9/src/sage/modules/free_module.py#L314) ; Oscar: free_module (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/FreeMod.jl#L56) ; AbstractAlgebra: free_module (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/FreeModule.jl#L18)
formal: mathlib ModuleCat.free [Mathlib/Algebra/Category/ModuleCat/Adjunctions.lean:42]
needs: 057.free 025.free
test: |I| = 2 gives ℤ². not: every linear map ℤ^(I) → ℤ^(J) comes from a map I → J.
from: m:based:FreeModule m:based:free_module m:based:ambient_module m:based:FreeModule_ambient m:based:VectorSpace m:based:FreeModuleFactory m:based:FreeModule_ambient_field m:based:FreeModule_ambient_domain m:based:Module_free_ambient m:based:vector_space

### 057.choose-basis
kind: constructor
statement: Selecting a basis b_M of every free M gives a functor Free_R → Coord(R), M ↦ (I_M,M,b_M), f ↦ f, a quasi-inverse of 055.forget-to-free. Two selections are related by the unique natural isomorphism with components id_M.
as-functor: section on objects of 055.forget-to-free, a functor because 055 allows all linear maps. There is no such functor into 053: an automorphism −1 of ℤ would have to permute the one-element basis.
why: choosing for all M simultaneously uses the axiom of choice; for one finitely presented M over a PID it is Smith normal form.
origin: native
compute: finitely presented M over ℤ, k[x] or a field; k[x_1..x_n] through an effective Quillen–Suslin algorithm.
engines: Hecke: basis (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Fields.jl#L128) ; Macaulay2 1.22 package QuillenSuslin: computeFreeBasis
formal: mathlib Module.Free.chooseBasis [Mathlib/LinearAlgebra/FreeModule/Basic.lean:94]
needs: 057.free 055.forget-to-free
test: for coker of (2,−3)ᵀ : ℤ → ℤ² the class of any vector v with (3,2)·v = 1 is a basis. not: a functor Free_ℤ → 053 splitting 053.to-free exists.
from: api:057-A01 leaf:057-r01 m:based:pick_a_basis api:051-A04

### 057.closure
kind: theorem
statement: Free modules are closed under direct sums (any index set), under tensor product over commutative R, under extension of scalars, and under extensions 0 → A → B → C → 0 with C free (which split). For commutative R they are closed under submodules iff R is 0 or a principal ideal domain. They are not closed under direct summands, quotients or infinite products in general.
as-functor: the inclusion creates coproducts; 025.tensor and 025.extension-of-scalars restrict to Free.
why: counterexamples: (2,x) ⊆ ℤ[x] is not free; over ℤ/6 the summand 3ℤ/6 of ℤ/6 is not free; ℤ^ℕ is not free (Baer); ℤ/2 is a quotient of ℤ.
origin: derived 053.direct-sum 053.tensor 053.base-change
compute: bases of the results from bases of the inputs.
engines: none
formal: mathlib Module.Free.directSum, Module.Free.tensor, Module.Free.of_equiv [Mathlib/LinearAlgebra/FreeModule/Basic.lean:126] ; new for extensions and the characterization by submodules
needs: 057.free 053.direct-sum 053.tensor 053.base-change
test: ℤ[x]⊕ℤ² is free. not: a direct product of free ℤ-modules is free.
from: m:based:direct_sum

### 057.submodules-over-pid
kind: theorem
statement: Over a PID every submodule L of a free module F of any rank is free, with rank L ≤ rank F. Over a commutative ring R ≠ 0 this property for all F forces R to be a PID.
as-functor: Free_R is closed under subobjects in Mod_R.
why: PID: in ℤ/4 the submodule 2ℤ/4 is not free. No finiteness: for infinite rank the proof well-orders a basis (truth, uses choice).
origin: native
compute: finite rank: Hermite form of a generating matrix.
engines: AbstractAlgebra: hnf (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6044) ; Hecke: hnf (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LinearAlgebra/FakeFmpqMat.jl#L345) ; PARI/GP 2.15.4: mathnf (built-in help ?mathnf)
formal: mathlib Submodule.nonempty_basis_of_pid (finite index); Module.Free instance for submodules over a PID [Mathlib/LinearAlgebra/FreeModule/PID.lean:283]
needs: 057.free
test: the subgroup {(x,y) : x+y even} of ℤ² has basis (1,1),(0,2). not: every ideal of ℤ[√−5] is free.
from: m:based:is_submodule m:based:FreeModule_generic_pid m:based:FreeModule_ambient_pid

### 057.vector-spaces
kind: theorem
statement: Over a division ring every module is free; more precisely every independent set extends to a basis (053.extend-to-basis). Conversely, if every R-module is free and R ≠ 0, then R is a division ring. So Free_D = Mod_D and M is classified by dim M.
as-functor: equality of full subcategories Free_D = Mod_D.
why: division ring by the converse. Infinite dimension: existence needs Zorn's lemma (ℝ over ℚ has no explicit basis).
origin: derived 053.extend-to-basis
compute: finite-dimensional: row reduction.
engines: GAP: BaseSteinitzVectors (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/matrix.gd#L1484) ; AbstractAlgebra: rref (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2582)
formal: mathlib Module.Free.of_divisionRing, Module.Basis.extend [Mathlib/LinearAlgebra/Basis/VectorSpace.lean:55] ; new for the converse
needs: 057.free 053.extend-to-basis
test: ℝ is a free ℚ-module of dimension 2^ℵ_0. not: every module over ℤ/4 is free.
from: m:based:VectorSpace m:based:base_field m:based:matrix_over_field

### 057.projective-torsion-free
kind: theorem
statement: Free ⟹ projective ⟹ flat; over an integral domain flat ⟹ torsion-free. All three implications are strict. For R local or R = k[x_1..x_n] finitely generated projective ⟹ free (Kaplansky: for local R without finiteness).
as-functor: inclusions of full subcategories Free_R ⊆ Proj_R ⊆ Flat_R, and Flat_R ⊆ TorsionFree_R for a domain R.
why: strict: (2,1+√−5) ⊆ ℤ[√−5] is projective, not free; ℚ is flat over ℤ, not projective; (x,y) ⊆ k[x,y] is torsion-free, not flat. Domain: torsion-free is about nonzerodivisors in general.
origin: native
compute: 057.free on the classes where it is decidable.
engines: Macaulay2: isFreeModule (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/isFreeModule-doc.m2#L6)
formal: mathlib Module.Projective.of_free, Module.Flat.of_projective, Module.Flat.isTorsionFree, Module.free_of_flat_of_isLocalRing (finite modules) ; new for strictness, Kaplansky's theorem and polynomial rings
needs: 057.free
test: ℤ^(ℕ) is flat over ℤ. not: every finitely generated torsion-free module over k[x,y] is free.
from: none ; survey 5.4

### 057.quillen-suslin
kind: theorem
statement: For k a field (or a PID) and any n ≥ 0, every finitely generated projective module over k[x_1,…,x_n] is free. Equivalently a unimodular row (f_1,…,f_m) over this ring is the first row of an invertible matrix.
as-functor: equality FGProj_R = FiniteFree_R of full subcategories for R = k[x_1..x_n].
why: polynomial ring over a PID: for ℤ[√−5] itself it fails. Finitely generated: infinitely generated projectives over a connected Noetherian ring are free by Bass, a different theorem.
origin: native
compute: k computable: algorithmic completion of unimodular rows (Logar–Sturmfels).
engines: Macaulay2 1.22 package QuillenSuslin: completeMatrix, computeFreeBasis
formal: new: Quillen–Suslin theorem
needs: 057.free 059.finite-free
test: the kernel of (x,y,1−xy) : k[x,y]³ → k[x,y] is free of rank 2. not: the kernel of (x,y,z) on the coordinate ring of the real 2-sphere is free.
from: none ; survey 5.4

### 057.invariant-basis-number
kind: theorem
statement: R has invariant basis number if R^n ≅ R^m for n, m ∈ ℕ implies n = m. This holds for every ring with a homomorphism to a nonzero ring that has it, so for all nonzero commutative rings, and for nonzero left Noetherian rings. If M has an infinite basis, any two bases of M have equal cardinality over every R ≠ 0.
as-functor: property of R: the object map n ↦ R^n is injective on isomorphism classes.
why: End_k(k^(ℕ)) =: R has R ≅ R² as left module. For infinite bases compare finite supports: |I| ≤ |J|·ℵ_0.
origin: native
compute: known for the coefficient rings of the engines; not decidable from a ring presentation.
engines: none
formal: mathlib InvariantBasisNumber [Mathlib/LinearAlgebra/InvariantBasisNumber.lean:198]
needs: 057.free
test: ℤ² ≇ ℤ³. not: in every ring R ≠ 0, R ≅ R² is impossible.
from: leaf:059-r02 api:059-A02

### 057.rank
kind: method
statement: For R with invariant basis number, rank M = |I| for any basis of M: a cardinal. For commutative R ≠ 0 it is dim_{R/m} M/mM for every maximal ideal m, and for a domain with fraction field K it is dim_K K⊗M.
as-functor: functor Core(Free_R) → cardinals (discrete).
why: invariant basis number, see .invariant-basis-number; without it the basis length is not a function of M.
origin: derived 053.cardinality 057.invariant-basis-number 053.forget-to-index
compute: from any basis; for finitely presented M over a PID from the invariant factors.
engines: Sage: rank (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4842) ; Hecke: rank (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L531) ; Oscar: rank (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2129) ; Macaulay2: rank (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_matrices.m2#L575) ; GAP: Dimension (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/module.gd#L280)
formal: mathlib Module.rank [Mathlib/LinearAlgebra/Dimension/Basic.lean:71]
needs: 057.free 057.invariant-basis-number 005.cardinality
test: rank ℤ[x] = ℵ_0. not: rank(M/N) = rank M − rank N is defined in this category for N = 2ℤ ⊆ M = ℤ (M/N is not free).
from: m:based:rank m:based:dimension op:modules_with_basis:ModulesWithBasis.ParentMethods.rank op:modules_with_basis:ModulesWithBasis.ParentMethods.dimension m:based:degree

### 057.isomorphism-decision
kind: decision
statement: For R ≠ 0 with invariant basis number, M ≅ N in Free_R iff rank M = rank N; an isomorphism is given by a choice of bases and a bijection of index sets, and all isomorphisms are a torsor under Aut(M).
as-functor: π_0(Core(Free_R)) ≅ cardinals.
why: invariant basis number.
origin: derived 057.rank 057.choose-basis
compute: finite rank with computable bases.
engines: AbstractAlgebra: is_isomorphic (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Module.jl#L334) ; Hecke: is_isomorphic (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L628)
formal: mathlib Module.nonempty_linearEquiv_iff_rank_eq [Mathlib/LinearAlgebra/Dimension/Free.lean:248]
needs: 057.rank 057.choose-basis
test: ℤ^(ℕ) ≅ ℤ[x]. not: ℤ² ≅ ℤ² has a unique isomorphism.
from: none ; survey 5.4

### 057.torsion-free-decision
kind: decision
statement: R a PID, M finitely generated: M is free iff it is torsion-free, iff all invariant factors are 0. A basis is then the images of the last n−r new generators in Smith form of a presentation matrix of rank r.
as-functor: equality of full subcategories FGMod_R ∩ TorsionFree_R = FiniteFree_R.
why: finitely generated: ℚ is torsion-free over ℤ and not free. PID: (2,x) in ℤ[x].
origin: derived matrices-r.smith-form 058.invariant-factors
compute: Smith form over ℤ, k[x].
engines: AbstractAlgebra: snf (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L6344) ; Hecke: is_free (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L1168)
formal: mathlib Module.free_iff_isTorsionFree [Mathlib/LinearAlgebra/FreeModule/PID.lean:380]
needs: 057.free matrices-r.smith-form 058.invariant-factors
test: coker (2,−3)ᵀ over ℤ is free of rank 1. not: coker (2,−4)ᵀ over ℤ is free.
from: api:057-A02 leaf:057-r02

