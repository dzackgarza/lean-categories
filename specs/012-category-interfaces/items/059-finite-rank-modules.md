# 059-finite-rank-modules: Finite free modules (existence of a finite basis)
objects: left R-modules M that admit a basis indexed by a finite set, over any ring R; no basis is part of the object. The descriptive name is finite free: "finite rank" alone is ambiguous, since ℚ has rank 1 over ℤ and is not free.
morphisms: all R-linear maps. A full subcategory FiniteFree_R of Mod_R.
kind: existence
paired-with: 054-based-module (basis-preserving maps) and 056-coord (all linear maps); functors 054.to-finite-free, 056.forget-to-finite-free; choice 059.choose-basis with values in 056
equality: as in Mod_R; isomorphism by rank when R has invariant basis number
forgets-to: 059.forget-to-free 059.forget-to-finitely-generated
parallel-routes: to Mod_R by 059.forget-to-free then 057.forget-to-modules and by 059.forget-to-finitely-generated then 058.forget-to-modules: cell 059.forget-square

### 059.finite-free
kind: theorem
statement: M is finite free iff M ≅ R^n for some n ∈ ℕ. If R ≠ 0, a free module that is finitely generated has only finite bases, so finite free = free ∧ finitely generated; over R = 0 every module is 0 and the equality holds trivially.
as-functor: full replete subcategory: the essential image of FinSet → Mod_R, S ↦ R^S; also the intersection of 057 and 058.
why: both conditions: ℤ^(ℕ) is free, not finitely generated; ℤ/2 is finitely generated, not free.
origin: native
compute: decidable for finitely presented modules over ℤ, k[x], fields.
engines: Hecke: is_free (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L1168)
formal: lean-categories LeanCategories.Modules.Mathlib.IsFiniteRank (Module.Free and Module.Finite)
needs: 057.free 058.finitely-generated
test: Hom_ℤ(ℤ²,ℤ) is finite free. not: ℤ[x] is finite free over ℤ.
from: api:059-A01 leaf:059-r01 m:based:FiniteRankFreeModule m:based:FiniteRankFreeModule_abstract cap:tensor-free-modules.free-rank-and-maps cat:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis

### 059.forget-to-free
kind: functor
statement: Inclusion into free modules, fully faithful; image the free modules with a finite basis.
as-functor: FiniteFree_R → Free_R.
why: none
origin: native
compute: none.
engines: none
formal: lean-categories LeanCategories.Modules.Mathlib.FiniteRankModuleCat
needs: 059.finite-free 057.free
test: ℤ² ↦ ℤ². not: the inclusion is an equivalence.
from: api:059-A01 leaf:059-r01

### 059.forget-to-finitely-generated
kind: functor
statement: Inclusion into finitely generated modules, fully faithful.
as-functor: FiniteFree_R → FGMod_R.
why: none
origin: native
compute: none.
engines: none
formal: new: object property implication
needs: 059.finite-free 058.finitely-generated
test: every M ∈ FGMod_R is a quotient of an object in the image. not: the inclusion is an equivalence for R = ℤ.
from: api:059-A01 leaf:059-r01

### 059.forget-square
kind: cell
statement: Both inclusions into Mod_R agree.
as-functor: identity natural isomorphism 057.forget-to-modules ∘ 059.forget-to-free = 058.forget-to-modules ∘ 059.forget-to-finitely-generated.
why: none
origin: native
compute: identities.
engines: none
formal: new: reflexivity
needs: 059.forget-to-free 059.forget-to-finitely-generated 057.forget-to-modules 058.forget-to-modules
test: ℤ² by either route is the module ℤ². not: one route yields the module with a selected basis.
from: none ; coherence of A059-1

### 059.choose-basis
kind: constructor
statement: Selecting an ordered basis of each finite free M gives a functor FiniteFree_R → Coord_fin(R), quasi-inverse to 056.forget-to-finite-free; two selections are uniquely naturally isomorphic by identities, whose matrices are the change-of-basis matrices.
as-functor: quasi-inverse functor, into 056 and not into 054.
why: choice for all M at once.
origin: derived 057.choose-basis
compute: as 057.choose-basis.
engines: Hecke: basis (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/Fields.jl#L128) ; AbstractAlgebra: gens (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Groups.jl#L153)
formal: mathlib Module.finBasis [Mathlib/LinearAlgebra/Dimension/Free.lean:346]
needs: 059.finite-free 056.forget-to-finite-free 057.choose-basis
test: M = {(x,y,z) ∈ ℤ³ : x+y+z = 0} may get the basis (1,−1,0),(0,1,−1). not: M has a canonical ordered basis invariant under S_3.
from: api:059-A02 leaf:059-r02 api:053-A02 m:based:pick_a_basis

### 059.rank
kind: method
statement: For R with invariant basis number, rank M = n iff M ≅ R^n; rank(M⊕N) = rank M+rank N, rank(M⊗N) = rank M·rank N, rank Hom(M,N) = rank M·rank N for commutative R ≠ 0.
as-functor: functor Core(FiniteFree_R) → ℕ, homomorphism of rigs on isomorphism classes, induces K_0(FiniteFree_R) ≅ ℤ.
why: invariant basis number as in 057.invariant-basis-number.
origin: derived 057.rank
compute: length of any basis.
engines: Sage: rank (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L4842) ; Hecke: rank (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L531) ; AbstractAlgebra: rank (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3359) ; Macaulay2: rank (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_matrices.m2#L575)
formal: mathlib Module.finrank [Mathlib/LinearAlgebra/Dimension/Finrank.lean:65]
needs: 059.finite-free 057.rank 057.invariant-basis-number
test: rank {(x,y,z) ∈ ℤ³ : x+y+z=0} = 2. not: a proper submodule of ℤ² has rank less than 2 (2ℤ²).
from: api:059-A02 leaf:059-r02 m:based:rank m:based:dimension op:modules_with_basis:ModulesWithBasis.ParentMethods.rank op:modules_with_basis:ModulesWithBasis.ParentMethods.dimension

### 059.isomorphism-iff-rank
kind: theorem
statement: For R ≠ 0 with invariant basis number: M ≅ N iff rank M = rank N, and Iso(M,N) is then an Aut(M)-torsor, identified with GL_n(R^op) by two bases.
as-functor: π_0 Core(FiniteFree_R) ≅ ℕ and Core(FiniteFree_R) ≃ ⊔_n B GL_n(R^op).
why: invariant basis number.
origin: derived 057.isomorphism-decision
compute: from two bases.
engines: AbstractAlgebra: is_isomorphic (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Module.jl#L334) ; Hecke: is_isomorphic (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/GrpAbFinGen.jl#L628)
formal: mathlib LinearEquiv.ofFinrankEq [Mathlib/LinearAlgebra/Dimension/Free.lean:263]
needs: 059.rank 057.isomorphism-decision
test: ℤ² ≅ 2ℤ² . not: 2ℤ² = ℤ² as submodules because they have equal rank.
from: none ; survey 5.4

### 059.determinant-line
kind: functor
statement: R commutative. On modules of constant rank n, det M = Λ^n M is free of rank 1, and det(f) : det M → det N for f : M → N is Λ^n f; f is an isomorphism iff det(f) is.
as-functor: functor FiniteFree_R^{(n)} → modules free of rank 1, all maps; symmetric monoidal in the graded sense on the core: det(M⊕N) ≅ det M⊗det N.
why: R commutative. Constant rank n: for ranks n ≠ m there is no map Λ^n M → Λ^m N induced by f.
origin: derived 059.forget-to-free 025.exterior-power
compute: exterior power in a basis: one minor.
engines: AbstractAlgebra: exterior_power (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3076) ; Macaulay2: exteriorPower (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L224) ; Oscar: exterior_power (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ExteriorPowers/FreeModules.jl#L11)
formal: mathlib exteriorPower.map, ModuleCat.exteriorPower.functor, exteriorPower.instFree, exteriorPower.finrank_eq ; new for det(f) invertible iff f is, and for det(M⊕N)≅det M⊗det N
needs: 059.rank 059.finite-free 025.exterior-power 059.forget-to-free 059.determinant
test: det(ℤ²) ≅ ℤ with generator e_1∧e_2. not: det M is canonically R (the isomorphism depends on a basis, by the unit det P).
from: m:based:determinant

### 059.determinant
kind: method
statement: R commutative, f ∈ End(M), M finite free: det(f) ∈ R is det [f]_{b,b} for any basis b; it does not depend on b, because [f] in another basis is P[f]P⁻¹. det(gf) = det g det f, det(id) = 1, det(gfg⁻¹) = det f, and f ∈ Aut(M) iff det f ∈ R^×. The action on the top exterior power is multiplication by det f (059.determinant-line).
as-functor: monoid homomorphism End(M) → (R,·), constant on isomorphism classes in the category of endomorphisms of finite free modules (endomorphism-modules).
why: finite rank: the shift on ℤ^(ℕ) has no determinant. Endomorphism: for f : M → N with N ≠ M the determinant is a map of lines and a number only after choosing bases, up to units.
origin: derived matrices-r.determinant 056.matrix-of-map
compute: one matrix determinant.
engines: Sage: det (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L2206) ; AbstractAlgebra: det (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L2844) ; Hecke: det (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/LinearAlgebra/FakeFmpqMat.jl#L458) ; Macaulay2: determinant (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/SparseResultants.m2#L1460)
formal: mathlib LinearMap.det [Mathlib/LinearAlgebra/Determinant.lean:168]
needs: matrices-r.determinant 056.matrix-of-map 059.finite-free
test: det(x ↦ 2x on ℤ²) = 4. not: det(f+g) = det f+det g.
from: op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets.Endset.ElementMethods.determinant m:based:determinant m:based:det m:based:FiniteRankFreeModuleEndomorphism m:based:FreeModuleAutomorphism

### 059.trace
kind: method
statement: R commutative, f ∈ End(M): tr(f) is the image of f under End(M) ≅ M⊗M^* → R; equal to Σ [f]_ii in any basis. tr(fg) = tr(gf) for f : N → M, g : M → N; tr(f⊕g) = tr f+tr g; tr(f⊗g) = tr f·tr g; tr(id_M) = rank M·1_R.
as-functor: linear map End(M) → R, dinatural in M (cyclicity); the categorical trace of the rigid category FiniteFree_R.
why: finite rank: id on ℤ^(ℕ) would have trace ∞. R commutative: over M_2(k) the diagonal sum of a 1×1 matrix changes under conjugation.
origin: derived 059.dual 059.tensor-closure matrices-r.trace 056.matrix-of-map
compute: sum of n entries.
engines: Sage: trace (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix2.pyx#L3638) ; AbstractAlgebra: tr (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L1927) ; Hecke: tr (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/Misc/RelFiniteField.jl#L366) ; Macaulay2: trace (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L270)
formal: mathlib LinearMap.trace [Mathlib/LinearAlgebra/Trace.lean:78]
needs: 059.dual 059.tensor-closure matrices-r.trace 056.matrix-of-map
test: tr(swap on ℤ²) = 0. not: tr(fgh) = tr(gfh) for all f,g,h (f = E_12, g = E_21, h = E_11).
from: op:finite_dimensional_modules_with_basis:FiniteDimensionalModulesWithBasis.Homsets.Endset.ElementMethods.trace m:based:trace

### 059.dual
kind: functor
statement: R commutative (over general R the dual is a right module). M^* = Hom_R(M,R) is finite free of the same rank and ev : M → M^{**} is a natural isomorphism. (gf)^* = f^*g^*, (f^*)^* = f under ev, coker and kernels are exchanged for split maps.
as-functor: contravariant equivalence FiniteFree_R^op ≃ FiniteFree_{R^op}.
why: finite rank: for M = k^(ℕ) the map M → M^{**} is not surjective.
origin: derived 025.dual 054.dual-basis
compute: transpose in dual bases.
engines: Hecke: dual (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/GrpAb/Dual.jl#L225) ; Oscar: dual (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/UngradedModules/Methods.jl#L453) ; Macaulay2: dual (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/functions/Hom-doc.m2#L274)
formal: mathlib Module.evalEquiv, Module.Dual.eval [Mathlib/LinearAlgebra/Dual/Defs.lean:72], LinearMap.dualMap
needs: 059.finite-free 025.dual 054.dual-basis
test: (ℤ²)^* ≅ ℤ² . not: M ≅ M^* by an isomorphism natural for all automorphisms of M.
from: m:based:dual m:based:ReflexiveModule_abstract m:based:ReflexiveModule_base m:based:ReflexiveModule_dual cat:modules_with_basis:ModulesWithBasis.DualObjects

### 059.tensor-closure
kind: functor
statement: R commutative: FiniteFree_R is a rigid symmetric monoidal category under ⊗ with unit R: M^*⊗N ≅ Hom_R(M,N) by φ⊗n ↦ (m ↦ φ(m)n), evaluation φ⊗m ↦ φ(m), coevaluation 1 ↦ Σ b_i⊗b_i^* (independent of the basis).
as-functor: symmetric monoidal functor to Mod_R, closed under ⊗, Hom, dual, ⊕.
why: finite rank of M or N: for M = N = k^(ℕ) the image of M^*⊗N consists of finite-rank maps and misses id.
origin: derived 025.tensor 025.hom-module 059.dual
compute: bases E_ij.
engines: Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2378) ; Oscar: hom (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Modules/ModulesGraded.jl#L2427) ; Macaulay2: Hom (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/ov_modules.m2#L520)
formal: mathlib dualTensorHomEquiv [Mathlib/LinearAlgebra/Contraction.lean:287]
needs: 059.dual 025.tensor 025.hom-module
test: the coevaluation of ℤ² is e_1⊗e_1^*+e_2⊗e_2^*. not: the image of M^*⊗N → Hom(M,N) consists of maps of rank ≤ 1 only.
from: m:based:tensor_product m:based:tensor_module m:based:endomorphism m:based:FreeModuleEndset m:based:FreeModuleHomset m:based:general_linear_group m:based:FreeModuleLinearGroup

### 059.exterior-symmetric-powers
kind: functor
statement: R commutative, M finite free of rank n with basis b: T^kM, Λ^kM, S^kM are finite free of ranks n^k, C(n,k), C(n+k−1,k) (all 1 for k = 0), with bases b_{i_1}⊗…⊗b_{i_k}, b_{i_1}∧…∧b_{i_k} (i_1<…<i_k), b_{i_1}⋯b_{i_k} (i_1≤…≤i_k). In these bases T^kf, Λ^kf, S^kf are the Kronecker power, the k-th compound matrix and the k-th induced matrix of [f].
as-functor: functors FiniteFree_R → FiniteFree_R, restrictions of those on Mod_R.
why: R commutative.
origin: derived 025.tensor-power 025.exterior-power 025.symmetric-power
compute: minors for Λ^k.
engines: AbstractAlgebra: exterior_power (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L3076) ; Macaulay2: exteriorPower (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/Macaulay2Doc/doc7.m2#L224) ; Macaulay2: symmetricPower (https://github.com/Macaulay2/M2/blob/79ddd0bd62629a2357a9d6184a33ff5b87dfc2ca/M2/Macaulay2/packages/ToricVectorBundles.m2#L3638) ; Singular 4.3.2: exteriorPower, symmetricPower (matrix.lib)
formal: mathlib exteriorPower.map (the modules ⋀[R]^n M) [Mathlib/LinearAlgebra/ExteriorPower/Basic.lean:260], Module.Basis.exteriorPower ; new for the bases of the tensor and symmetric powers
needs: 059.rank matrices-r.compound 025.tensor-power 025.exterior-power 025.symmetric-power
test: Λ²ℤ³ has rank 3. not: Λ^4ℤ³ ≠ 0.
from: m:based:ExtPowerFreeModule m:based:ExtPowerDualFreeModule m:based:exterior_power m:based:dual_exterior_power m:based:symmetric_power m:based:dual_symmetric_power

### 059.base-change
kind: functor
statement: For φ : R → R' extension of scalars restricts to finite free modules and preserves rank (when R, R' have invariant basis number); for commutative R, R' also duals, tensor products, determinant and trace: det(φ_*f) = φ(det f), tr(φ_*f) = φ(tr f).
as-functor: strong symmetric monoidal functor FiniteFree_R → FiniteFree_{R'}.
why: invariant basis number: over R' = 0 the rank is not defined. R, R' commutative for the tensor, determinant and trace statements.
origin: derived 025.extension-of-scalars 054.basis
compute: apply φ to matrix entries.
engines: AbstractAlgebra: change_base_ring (https://github.com/Nemocas/AbstractAlgebra.jl/blob/b1c3da74555f4936015e3f95e90a20178d6a30e1/src/Matrix.jl#L7790) ; Sage: change_ring (https://github.com/sagemath/sage/blob/10.9/src/sage/matrix/matrix0.pyx#L1665)
formal: mathlib LinearMap.det_baseChange [Mathlib/LinearAlgebra/Charpoly/BaseChange.lean:42]
needs: 059.determinant 059.trace 025.extension-of-scalars
test: ℤ/5⊗ℤ² has 25 elements. not: rank_{R'}(R'⊗M) can exceed rank_R M for a free M.
from: m:based:base_extend m:based:change_ring

### 059.rank-one
kind: theorem
statement: R commutative ≠ 0. A finitely generated projective module L is invertible (L⊗L^* ≅ R) iff it has constant rank 1; a finite free module is invertible iff its rank is 1, and End(L) = R for such L. Isomorphism classes of invertible modules form Pic(R); Pic(R) = 0 iff each of them is free.
as-functor: Pic : CommRing → abelian groups; the core of the free modules of rank 1 is the connected groupoid B R^×.
why: commutative as ⊗ is internal only then.
origin: native
compute: free of rank 1: a unit; Pic of ℤ, k[x_1..x_n] is 0; for rings of integers class group computations.
engines: Hecke: picard_group (https://github.com/thofma/Hecke.jl/blob/5b51e916e01212948182f0ad0066ea30c3c9f230/src/AlgAssAbsOrd/PicardGroup.jl#L60)
formal: mathlib CommRing.Pic [Mathlib/RingTheory/PicardGroup.lean:430]
needs: 059.tensor-closure 059.rank
test: Aut(ℤ) = {±1}. not: the ideal (2,1+√−5) of ℤ[√−5] is free of rank 1.
from: m:based:BaseIsomorphism1D m:based:BaseIsomorphism1D_from_FM m:based:BaseIsomorphism1D_to_FM

