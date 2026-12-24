# lie-modules: Modules over a Lie algebra
objects: For a Lie algebra L over a commutative ring R: an R-module V with an R-bilinear map L × V → V, (x,v) ↦ x·v, such that [x,y]·v = x·(y·v) - y·(x·v). Equivalently a homomorphism L → gl(V), equivalently a left U(L)-module.
morphisms: R-linear maps f: V → W with f(x·v) = x·f(v), for fixed L.
kind: both-none
paired-with: none
equality: Elements: equality in V. Morphisms: equality on generators of V as an L-module. Isomorphism of finite-dimensional modules is a separate decision.
forgets-to: lie-modules.forget-to-modules lie-modules.to-enveloping-modules
parallel-routes: lie-modules.to-enveloping-modules followed by restriction along R → U(L), and lie-modules.forget-to-modules: cell lie-modules.enveloping-square with identity components

### lie-modules.forget-to-modules
kind: functor
statement: Sends (V, action) to the R-module V. It is exact, faithful, conservative and creates all limits and colimits. It is restriction of scalars along R → U(L), hence has both adjoints.
as-functor: Functor L-Mod → R-Mod.
why: none
origin: native
compute: no computation
engines: Sage: sage.algebras.lie_algebras.representation Representation_abstract (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/representation.html)
formal: mathlib LieModule, LieModuleHom ; lean-categories LeanCategories/Homological/LieModuleCategory.lean (LieModuleCat, preadditive category) ; new for the forgetful functor, its exactness and adjoints
needs: 025.forget-to-sets
test: the adjoint module of sl_2(Q) goes to Q³; not: the functor is full.
from: cap:algebras.lie-modules-and-representations

### lie-modules.from-homomorphism
kind: constructor
statement: A homomorphism ρ: L → gl(V) of Lie algebras gives V the structure x·v = ρ(x)(v), and every L-module arises from exactly one ρ.
as-functor: Isomorphism between the category of pairs (V,ρ) and L-Mod. In a basis of V, ρ(x) is a representation matrix acting on columns.
why: none
origin: native
compute: check of the relation on generators of L when V is finitely presented
engines: Sage: sage.algebras.lie_algebras.representation RepresentationByMorphism (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/representation.html), sage.categories.lie_algebras LieAlgebras.ParentMethods.representation (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.algebras.lie_algebras.representation Representation_abstract.{lie_algebra, representation_matrix, side}; Oscar: abstract_module (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebraModule.jl), transformation_matrix; GAP: LeftAlgebraModule (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algrep.gd), MatrixOfAction
formal: mathlib LieModule.toEnd (homomorphism of a module), LieRingModule.compLieHom, LieModule.compLieHom with LieModule.ofAssociativeModule (module of a homomorphism) ; new for the bijection
needs: lie-algebras.from-associative-algebra
test: x ↦ x defines the standard sl_2(Q)-module Q²; not: x ↦ -x defines an sl_2(Q)-module.
from: op:lie_algebras:LieAlgebras.ParentMethods.representation cap:algebras.lie-modules-and-representations

### lie-modules.to-enveloping-modules
kind: functor
statement: Extending ρ: L → End(V)^- to U(L) → End(V) gives an isomorphism of categories L-Mod ≅ U(L)-Mod, the identity on underlying R-modules.
as-functor: Functor L-Mod → left modules over lie-algebras.universal-enveloping-algebra, with inverse restriction along ι.
why: none
origin: derived lie-algebras.universal-enveloping-algebra lie-modules.from-homomorphism
compute: action of a monomial x_1···x_k by composing actions
engines: Sage: sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasis.lie_algebra (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/poincare_birkhoff_witt.html)
formal: mathlib UniversalEnvelopingAlgebra.lift ; lean-categories LeanCategories/Algebra/VermaAnnihilatorData.lean (ueaModuleData: the U(L)-module of an L-module, over a field) ; new for the isomorphism of categories
needs: lie-modules.from-homomorphism
test: h² ∈ U(sl_2) acts on the standard module Q² as the identity; not: ef acts on it as the identity.
from: cap:algebras.lie-enveloping-and-center

### lie-modules.enveloping-square
kind: cell
statement: Restricting a U(L)-module to R along R → U(L) and forgetting the action of an L-module agree: the component at V is the identity of V.
as-functor: Natural isomorphism of functors L-Mod → R-Mod.
why: none
origin: native
compute: identity maps
engines: none
formal: new reflexivity
needs: lie-modules.to-enveloping-modules lie-modules.forget-to-modules
test: both routes send the trivial module Q to Q; not: they give modules of different rank for the standard module.
from: none

### lie-modules.trivial-module
kind: functor
statement: Every R-module V is an L-module with x·v = 0; this functor R-Mod → L-Mod has right adjoint the invariants V^L = {v : x·v = 0 for all x} and left adjoint the coinvariants V/(L·V).
as-functor: Functor R-Mod → L-Mod with adjoints on both sides.
why: none
origin: native
compute: invariants: common kernel of the actions of generators; coinvariants: cokernel
engines: Sage: sage.categories.lie_algebras LieAlgebras.ParentMethods.trivial_representation (https://doc.sagemath.org/html/en/reference/categories/sage/categories/lie_algebras.html), sage.algebras.lie_algebras.representation TrivialRepresentation (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/representation.html); Oscar: trivial_module (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebraModule.jl)
formal: mathlib LieModule.IsTrivial, LieModule.maxTrivSubmodule (invariants) ; lean-categories LeanCategories/Homological/LieModuleCategory.lean (trivialFunctor, invariantsFunctor, coinvariantsFunctor) ; new for the two adjunctions
needs: lie-modules.forget-to-modules
test: the invariants of the standard sl_2(Q)-module are 0; not: the coinvariants of the adjoint module of the Heisenberg algebra are 0 (they have dimension 2).
from: op:lie_algebras:LieAlgebras.ParentMethods.trivial_representation cap:algebras.lie-modules-and-representations

### lie-modules.submodule-quotient
kind: universal
statement: A submodule W ⊆ V with L·W ⊆ W is a submodule object; V/W has exactly one action making V → V/W a homomorphism, universal among maps killing W. Kernels, images and cokernels of homomorphisms are formed on R-modules.
as-functor: L-Mod is an abelian category and lie-modules.forget-to-modules creates kernels and cokernels.
why: none
origin: derived lie-modules.forget-to-modules 025.quotient
compute: V finitely generated over a computable field or PID; closure of a set under the generators of L
engines: GAP: SubAlgebraModule (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algrep.gd); Oscar: kernel (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Morphisms/simplified_complexes.jl), image (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/FiniteRingUnits/src/Map.jl)
formal: mathlib LieSubmodule, LieSubmodule.Quotient.lieQuotientLieModule, LieSubmodule.Quotient.mk', LieModuleHom.ker, LieModuleHom.range ; new for the universal property of the quotient
needs: 025.kernel 025.quotient
test: Q·1 is a submodule of the adjoint module of gl_2(Q); not: Q·e is a submodule of the adjoint module of sl_2(Q).
from: none

### lie-modules.direct-sum
kind: universal
statement: On ⊕V_i (any family) and ∏V_i the componentwise action; they are the coproduct and product in L-Mod.
as-functor: Colimit and limit created by lie-modules.forget-to-modules.
why: none
origin: derived lie-modules.forget-to-modules 025.direct-sum
compute: componentwise
engines: Oscar: direct_sum (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Objects/DirectSum.jl); GAP: DirectSumOfAlgebraModules (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algrep.gd)
formal: mathlib DirectSum.lieModuleOf
needs: 025.direct-sum 025.product
test: gl_2(Q) as an sl_2(Q)-module is the direct sum of the adjoint and the trivial module; not: Q² ⊕ Q² has only finitely many submodules.
from: none

### lie-modules.tensor-product
kind: universal
statement: V ⊗_R W with x·(v⊗w) = x·v ⊗ w + v ⊗ x·w, R with zero action as unit, and the flip make L-Mod symmetric monoidal; Sym^n V, Λ^n V and V^{⊗n} are quotients or powers with the induced action.
as-functor: Bifunctor L-Mod × L-Mod → L-Mod lifting 025.tensor along lie-modules.forget-to-modules.
why: none
origin: native
compute: as 025.tensor
engines: Oscar: tensor_product (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Morphisms/tensor_product.jl), exterior_power (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/DoubleAndHyperComplexes/src/Objects/Methods.jl), symmetric_power (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/IntersectionTheory/src/bott.jl), tensor_power (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/LieAlgebraModule.jl); GAP: TensorProductOfAlgebraModules (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algrep.gd), ExteriorPowerOfAlgebraModule, SymmetricPowerOfAlgebraModule
formal: mathlib TensorProduct.LieModule.lieModule, TensorProduct.LieModule.map ; new for the symmetric monoidal category and the action on Sym^n and Λ^n
needs: 025.tensor lie-algebras.enveloping-hopf-structure
test: for the standard module V of sl_2(Q), Λ²V is trivial; not: V⊗V is irreducible.
from: none

### lie-modules.hom-module
kind: universal
statement: Hom_R(V,W) with (x·f)(v) = x·f(v) - f(x·v) is the internal hom: Hom_L(U⊗V, W) ≅ Hom_L(U, Hom_R(V,W)); its invariants are Hom_L(V,W). The dual V* = Hom_R(V,R) has (x·φ)(v) = -φ(x·v).
as-functor: Bifunctor L-Mod^op × L-Mod → L-Mod right adjoint to lie-modules.tensor-product.
why: none
origin: native
compute: V finitely presented, as 025.hom-module; Hom_L by linear equations for generators of L
engines: Oscar: dual (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/GModule/src/GModule.jl)
formal: mathlib LinearMap.instLieModule (the action on Hom_R), TensorProduct.LieModule.liftLie (adjunction), LieModule.maxTrivLinearMapEquivLieModuleHom (invariants), Module.Dual.instLieModule (dual)
needs: 025.hom-module lie-modules.tensor-product
test: the dual of the standard module of sl_2(Q) is isomorphic to it; not: the dual of the standard module of sl_3(Q) is isomorphic to it.
from: none

### lie-modules.restriction-induction
kind: functor
statement: Along a homomorphism φ: M → L restriction φ*: L-Mod → M-Mod has left adjoint U(L)⊗_{U(M)} - and right adjoint Hom_{U(M)}(U(L), -).
as-functor: Adjoint triple of functors; φ ↦ φ* is contravariantly functorial.
why: none
origin: derived lie-modules.to-enveloping-modules 025.extension-of-scalars
compute: restriction always; induction when L is free over M with a PBW complement basis
engines: none
formal: mathlib LieModule.compLieHom (restriction on objects) ; new for the two adjoints, extension of scalars along UniversalEnvelopingAlgebra.lift
needs: lie-modules.to-enveloping-modules 025.extension-of-scalars
test: inducing the trivial module from 0 ⊂ L gives U(L); not: induction from a proper subalgebra of sl_2(Q) of a nonzero module can be finite-dimensional.
from: none

### lie-modules.is-irreducible
kind: decision
statement: V is irreducible when V ≠ 0 and its only submodules are 0 and V; completely reducible when it is a sum of irreducible submodules.
as-functor: Properties of objects invariant under isomorphism; completely reducible modules are closed under submodules, quotients and direct sums.
why: finite dimensional: computability only
origin: native
compute: V finite dimensional over a finite field or number field: MeatAxe on the matrix algebra generated by L
engines: none
formal: mathlib LieModule.IsIrreducible ; lean-categories LeanCategories/Algebra/CompletelyReducibleLieModuleData.lean (IsCompletelyReducibleLieModuleData: internal direct sum of irreducible submodules)
needs: lie-modules.submodule-quotient
test: the adjoint module of sl_2(Q) is irreducible; not: every module over the 1-dimensional Lie algebra is completely reducible.
from: none

### lie-modules.weyl-complete-reducibility
kind: theorem
statement: If L is a finite-dimensional semisimple Lie algebra over a field of characteristic 0, every finite-dimensional L-module is completely reducible, and its isotypic decomposition is canonical.
as-functor: The functor to isotypic components is natural for all homomorphisms; the splitting into irreducibles is not.
why: characteristic 0: for sl_2 over F_p, Sym^p of the standard module is not completely reducible; finite-dimensional modules: Verma modules are not
origin: native
compute: over a computable field of characteristic 0; projections by central elements of U(L)
engines: GAP: DirectSumDecomposition (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd)
formal: new complete reducibility (uses LieModule.IsIrreducible)
needs: lie-modules.is-irreducible lie-algebras.is-semisimple lie-algebras-with-basis.casimir-element
test: Q²⊗Q² for sl_2(Q) splits with dimensions 3 and 1; not: Q² ⊗ Q² ≅ Q² ⊕ Q².
from: none

### lie-modules.trace-form
kind: method
statement: For a finitely generated projective R-module V with L-action the form τ_V(x,y) = tr(ρ(x)ρ(y)) is symmetric and invariant: τ([x,y],z) = τ(x,[y,z]). It is additive in V, and τ of the adjoint module is the Killing form.
as-functor: Map from Core of such modules to invariant symmetric bilinear forms on L, additive on short exact sequences.
why: finitely generated projective: the trace of an endomorphism needs it
origin: native
compute: computable R; matrix products
engines: Sage: sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasis.casimir_element (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/poincare_birkhoff_witt.html)
formal: mathlib LieModule.traceForm, LieModule.traceForm_isSymm, LieModule.traceForm_lieInvariant, killingForm ; new for additivity in V
needs: lie-modules.from-homomorphism
test: for the standard module of sl_2(Q), τ(h,h) = 2 and τ(e,f) = 1; not: τ equals the Killing form.
from: cap:algebras.lie-enveloping-and-center

### lie-modules.weight-space
kind: method
statement: For a nilpotent Lie algebra H acting on V and a map χ: H → R the generalized weight space V^χ = {v : for every h some power of h - χ(h) kills v} is a submodule; distinct generalized weight spaces are independent if R is a domain and V torsion free, and they span V when V is a finite-dimensional triangularizable module over a field.
as-functor: For each χ a left exact functor H-Mod → H-Mod.
why: nilpotent: for non-nilpotent H generalized weight spaces need not be submodules; finite-dimensional triangularizable: rotation by 90° on R² has no real weights
origin: native
compute: V finite dimensional over a computable field containing the eigenvalues
engines: GAP: WeightVecFFE (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/listcoef.gd)
formal: mathlib LieModule.genWeightSpace, LieModule.iSupIndep_genWeightSpace, LieModule.iSup_genWeightSpace_eq_top
needs: lie-modules.submodule-quotient lie-algebras.is-nilpotent
test: for h on the module Sym²(Q²) the weights are 2, 0, -2; not: the weights of Sym³(Q²) include 0.
from: cap:algebras.lie-modules-and-representations

### lie-modules.ado-iwasawa
kind: theorem
statement: Every Lie algebra finite dimensional over a field K has a faithful finite-dimensional module; for nilpotent L of characteristic 0 one is obtained from a quotient of U(L) by a power-type ideal of the PBW filtration, and in characteristic p from p-polynomials in a basis.
as-functor: Existence statement; the constructions depend on a chosen basis and are not functorial.
why: finite dimension: an infinite-dimensional algebra has no faithful finite-dimensional module
origin: native
compute: all finite-dimensional L over computable fields; constructions named in the statement
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.faithful_representation (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.lie_algebras.representation {FaithfulRepresentationNilpotentPBW, FaithfulRepresentationPBWPosChar} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/representation.html); GAP: LieAlgebra (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/algebra.gd)
formal: new finite-dimensional quotient of UniversalEnvelopingAlgebra injective on L
needs: lie-algebras-with-basis.pbw-basis lie-modules.from-homomorphism
test: the Heisenberg algebra over Q has a faithful module of dimension 3; not: its adjoint module is faithful.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.faithful_representation cap:algebras.lie-modules-and-representations; Sage names of the same operation: algebras.lie_algebras.representation FaithfulRepresentationPBWPosChar.{groebner_basis, p_exponents}

### lie-modules.cochain-complex
kind: constructor
statement: C^n(L,V) = alternating R-multilinear maps L^n → V with (dω)(x_0..x_n) = Σ(-1)^i x_i·ω(..x̂_i..) + Σ_{i<j}(-1)^{i+j} ω([x_i,x_j],..x̂_i..x̂_j..); d² = 0. Dually C_n(L,V) = V ⊗ Λ^nL with boundary of degree -1.
as-functor: Functor from pairs (L,V), contravariant in L and covariant in V, to cochain complexes; the homology version is covariant in both.
why: finite rank: computability only
origin: native
compute: L of finite rank and V finitely generated over a computable ring; sparse matrices of d in the exterior basis
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.chevalley_eilenberg_complex (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html), sage.algebras.clifford_algebra ExteriorAlgebra* (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/clifford_algebra.html); GAP: Cochain (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd), LieCoboundaryOperator, CochainSpace
formal: mathlib LieModule.Cohomology.d₁₂, LieModule.Cohomology.d₂₃ (low degrees) ; new for all degrees and homology
needs: lie-modules.forget-to-modules 025.tensor
test: for L abelian and V trivial the differential is 0; not: d² can be nonzero for a non-abelian L.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.chevalley_eilenberg_complex cap:algebras.exterior-algebra cap:algebras.exterior-algebra-groebner cap:algebras.exterior-lie-algebra-differential

### lie-modules.cohomology
kind: functor
statement: H^n(L,V) = ker d / im d of lie-modules.cochain-complex. H^0(L,V) = V^L, H^1 = derivations modulo inner ones; if L is a projective R-module, H^n(L,V) = Ext^n_{U(L)}(R,V).
as-functor: For each n a functor Lie_R^op ⋉ modules → R-Mod; for fixed L a δ-functor in V when L is projective over R.
why: projective: the Chevalley-Eilenberg resolution of R is by projective U(L)-modules only then
origin: native
compute: L of finite rank, V finitely generated over a computable field or PID; Smith form
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.cohomology (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html); GAP: Cocycles (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd), Coboundaries
formal: mathlib LieModule.Cohomology.d₁₂, LieModule.Cohomology.d₂₃, LieModule.Cohomology.d₂₃_comp_d₁₂, LieModule.Cohomology.twoCocycle (degrees 1 to 3 only) ; lean-categories LeanCategories/Homological/LieHomology.lean (lieCohomology of a chosen injective resolution) ; new for all degrees by cochains, the low degree identifications and Ext
needs: lie-modules.cochain-complex
test: for the Heisenberg algebra over Q with trivial coefficients the Betti numbers are 1, 2, 2, 1; not: H¹ of sl_2(Q) with trivial coefficients is nonzero.
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.cohomology

### lie-modules.homology
kind: functor
statement: H_n(L,V) = homology of V ⊗ Λ^•L. H_0 = V/(L·V), H_1(L,R) = L/[L,L]; if L is projective over R, H_n(L,V) = Tor_n^{U(L)}(R,V).
as-functor: Functor in (L,V), covariant in both; long exact sequences in V when L is projective over R.
why: projective: as for lie-modules.cohomology
origin: native
compute: L of finite rank, V finitely generated over a computable field or PID
engines: Sage: sage.categories.finite_dimensional_lie_algebras_with_basis FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.homology (https://doc.sagemath.org/html/en/reference/categories/sage/categories/finite_dimensional_lie_algebras_with_basis.html)
formal: lean-categories LeanCategories/Homological/LieHomology.lean (lieHomology of a chosen projective resolution), LeanCategories/Homological/ChevalleyEilenberg.lean (chevalleyEilenbergBoundary with values in U(L) ⊗ Λ^p L) ; new for the comparison of the two, H_0, H_1 and Tor
needs: lie-modules.cochain-complex lie-algebras.derived-series
test: H_1(gl_2(Q),Q) = Q; not: H_1(sl_2(Z),Z) = 0 (it is Z/2 ⊕ Z/2).
from: op:finite_dimensional_lie_algebras_with_basis:FiniteDimensionalLieAlgebrasWithBasis.ParentMethods.homology

### lie-modules.whitehead-lemmas
kind: theorem
statement: For a finite-dimensional semisimple Lie algebra L over a field of characteristic 0 and a finite-dimensional module V, H¹(L,V) = 0 and H²(L,V) = 0; if V is irreducible and nontrivial, H^n(L,V) = 0 for all n.
as-functor: Vanishing of functors on the category of finite-dimensional modules.
why: characteristic 0: sl_2 over F_p has nonzero H¹ for some modules; finite-dimensional V: H¹ with values in infinite-dimensional modules can be nonzero
origin: native
compute: statement only; the Casimir element gives an explicit homotopy
engines: none
formal: new uses the Casimir element
needs: lie-modules.cohomology lie-algebras-with-basis.casimir-element
test: H²(sl_2(Q),Q) = 0; not: H³(sl_2(Q),Q) = 0 (it has dimension 1).
from: none

### lie-modules.verma-module
kind: universal
statement: Let L be a split semisimple algebra (more generally one with triangular decomposition, triangular-kac-moody-algebras) with Borel subalgebra b = h ⊕ n⁺, and λ ∈ h*. M(λ) = U(L) ⊗_{U(b)} K_λ: homomorphisms M(λ) → V correspond to vectors v ∈ V with n⁺v = 0 and hv = λ(h)v.
as-functor: Represents the functor of singular vectors of weight λ on L-Mod.
why: split: the weight λ must be a character of h
origin: native
compute: weight spaces finite-dimensional, computed by PBW monomials in n⁻
engines: Sage: sage.algebras.lie_algebras.verma_module VermaModule (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/verma_module.html), sage.algebras.lie_algebras.verma_module VermaModule.{highest_weight, highest_weight_vector, pbw_basis, homogeneous_component_basis, lie_algebra, is_projective}, sage.algebras.lie_algebras.virasoro VermaModule (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/virasoro.html), sage.algebras.lie_algebras.virasoro VermaModule.{central_charge, conformal_weight, highest_weight_vector}
formal: lean-categories LeanCategories/Algebra/VermaModuleData.lean (VermaModuleData: U(L) modulo the relations of λ and n⁺, for a LieAlgebra.Basis), LeanCategories/Algebra/VermaAnnihilatorData.lean (vermaAnnihilatorQuotientMapData: the map given by a vector) ; new for the bijection of the universal property, U(L) ⊗_{U(b)} K_λ and triangular decompositions in general
needs: lie-modules.restriction-induction triangular-kac-moody-algebras.triangular-decomposition
test: for sl_2 the weight λ-2k space of M(λ) has dimension 1 for every k ≥ 0; not: M(0) for sl_2(Q) is irreducible.
from: op:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.ParentMethods.verma_module cap:algebras.lie-modules-and-representations; Sage names of the same operation: algebras.lie_algebras.virasoro VirasoroAlgebra.verma_module categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras.ParentMethods.verma_module algebras.lie_algebras.verma_module ModulePrinting

### lie-modules.verma-homomorphisms
kind: theorem
statement: For finite-dimensional split semisimple L over a field of characteristic 0, dim Hom(M(μ),M(λ)) ≤ 1, every nonzero map is injective, and it is 1 exactly when μ is obtained from λ by a chain of dot reflections lowering the weight (BGG). A singular vector of weight μ in M(λ) gives the map.
as-functor: Describes the full subcategory of Verma modules as a poset on each dot orbit.
why: split semisimple of characteristic 0 and finite dimension: for affine algebras at critical level Hom spaces can be larger
origin: native
compute: finite Cartan type; search along the strong linkage order, singular vector by a linear system in one weight space
engines: Sage: sage.algebras.lie_algebras.verma_module VermaModuleHomset.{highest_weight_image, natural_map, singular_vector} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/verma_module.html), sage.algebras.lie_algebras.verma_module VermaModuleMorphism.{is_injective, is_surjective, image}, sage.algebras.lie_algebras.verma_module VermaModule.is_singular
formal: new
needs: lie-modules.verma-module coxeter-groups.bruhat-order
test: for sl_2 there is a nonzero map M(-2) → M(0); not: there is a nonzero map M(0) → M(-2).
from: cap:algebras.lie-modules-and-representations

### lie-modules.verma-is-simple
kind: decision
statement: M(λ) is irreducible exactly when <λ+ρ,α^∨> is not a positive integer for every positive root α, for finite-dimensional split semisimple L in characteristic 0.
as-functor: Truth value on h*; complement of a union of hyperplanes.
why: characteristic 0 and finite Cartan type: the criterion uses ρ and finitely many positive roots
origin: native
compute: finitely many pairings; exact arithmetic in K with a test for being a positive integer
engines: Sage: sage.algebras.lie_algebras.verma_module VermaModule.is_simple (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/verma_module.html)
formal: new
needs: lie-modules.verma-module based-root-systems.weyl-vector
test: for sl_2, M(-1) is irreducible; not: M(1) for sl_2(Q) is irreducible.
from: cap:algebras.lie-modules-and-representations

### lie-modules.contravariant-form
kind: method
statement: On M(λ) there is exactly one bilinear form with <v_λ,v_λ> = 1 and <xv,w> = <v,τ(x)w>, τ the Chevalley anti-involution. Its radical is the largest proper submodule. On U(L) it is the map (x,y) ↦ projection of τ(x)y to U(h).
as-functor: Morphism M(λ) → M(λ)^∨ to the dual of lie-modules.category-o-dual, natural up to the scalar <v_λ,v_λ>.
why: none
origin: native
compute: each weight space; matrix of a finite-rank form (Shapovalov matrix)
engines: Sage: sage.algebras.lie_algebras.verma_module VermaModule.contravariant_form (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/verma_module.html), sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasisSemisimpleLieAlgebra.contravariant_form (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/poincare_birkhoff_witt.html), sage.algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasisSemisimpleLieAlgebra.Element.transpose
formal: new
needs: lie-modules.verma-module triangular-kac-moody-algebras.transpose
test: for sl_2, <f v, f v> = λ on M(λ) with λ = λ(h); not: the form on M(0) is nondegenerate.
from: cap:algebras.lie-enveloping-and-center cap:algebras.lie-modules-and-representations; Sage names of the same operation: algebras.lie_algebras.poincare_birkhoff_witt PoincareBirkhoffWittBasisSemisimpleLieAlgebra.{e, f}

### lie-modules.simple-highest-weight-module
kind: constructor
statement: L(λ) = M(λ)/rad, the unique irreducible quotient of M(λ). For finite-dimensional split semisimple L in characteristic 0 it is finite dimensional exactly when λ is dominant integral, and these are all finite-dimensional irreducible modules.
as-functor: Bijection from h* to isomorphism classes of irreducible highest weight modules; from dominant weights to finite-dimensional irreducibles.
why: finite-dimensional split semisimple: the bijection with dominant integral weights needs characteristic 0
origin: native
compute: weight spaces via ranks of lie-modules.contravariant-form; dimension via based-root-systems.weyl-dimension-formula
engines: Sage: sage.categories.triangular_kac_moody_algebras TriangularKacMoodyAlgebras.ParentMethods.simple_module (https://doc.sagemath.org/html/en/reference/categories/sage/categories/triangular_kac_moody_algebras.html), sage.algebras.lie_algebras.bgg_dual_module {SimpleModule, FiniteDimensionalSimpleModule} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/bgg_dual_module.html), sage.algebras.lie_algebras.bgg_dual_module SimpleModuleIndices.weight_space_basis; Oscar: simple_module (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/SSLieAlgebraModule.jl); GAP: HighestWeightModule (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd)
formal: new quotient of a Verma module (predicates in lean-categories: LeanCategories/Algebra/StandardCyclicModuleData.lean, IsStandardCyclicModule ; LeanCategories/Algebra/IntegralWeightPredicates.lean, IsDominantIntegralWeight)
needs: lie-modules.contravariant-form
test: for sl_2 and λ = 3 the dimension is 4; not: L(1/2) for sl_2(Q) is finite dimensional.
from: op:triangular_kac_moody_algebras:TriangularKacMoodyAlgebras.ParentMethods.simple_module cap:algebras.lie-modules-and-representations; Sage names of the same operation: algebras.lie_algebras.bgg_dual_module SimpleModule.{homogeneous_component_basis, pbw_basis, dual, highest_weight, highest_weight_vector, lie_algebra}

### lie-modules.category-o-dual
kind: functor
statement: For M in category O (finitely generated, h-semisimple, locally n⁺-finite) the dual M^∨ is the direct sum of the duals of the weight spaces with action twisted by τ. It is an exact contravariant involution fixing irreducibles.
as-functor: Exact equivalence O^op → O with M^∨∨ ≅ M naturally.
why: finite weight spaces: the double dual of an infinite-dimensional weight space is larger
origin: native
compute: weight space by weight space
engines: Sage: sage.algebras.lie_algebras.bgg_dual_module BGGDualModule (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/bgg_dual_module.html), sage.algebras.lie_algebras.bgg_dual_module BGGDualModule.{dual, highest_weight, highest_weight_vector, lie_algebra}, sage.algebras.lie_algebras.verma_module VermaModule.dual (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/verma_module.html)
formal: new
needs: lie-modules.verma-module triangular-kac-moody-algebras.transpose
test: L(λ)^∨ ≅ L(λ); not: M(0)^∨ ≅ M(0) for sl_2(Q).
from: cap:algebras.lie-modules-and-representations

### lie-modules.bgg-resolution
kind: theorem
statement: For λ dominant integral, L of finite Cartan type in characteristic 0, there is an exact complex 0 → M(w_0·λ) → … → ⊕_{ℓ(w)=k} M(w·λ) → … → M(λ) → L(λ) → 0, w·λ = w(λ+ρ)-ρ, with maps ± the embeddings along the Bruhat order.
as-functor: Resolution in category O; unique up to signs on the edges of the Bruhat graph.
why: finite Cartan type: the Weyl group and hence the complex are finite; dominant integral: otherwise L(λ) has a different resolution
origin: native
compute: all finite types; signs solved from anticommuting squares
engines: Sage: sage.algebras.lie_algebras.bgg_resolution {BGGResolution, build_differentials} (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/bgg_resolution.html), sage.algebras.lie_algebras.bgg_resolution BGGResolution.{module_order, simple_module}, sage.algebras.lie_algebras.bgg_dual_module FiniteDimensionalSimpleModule.bgg_resolution (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/bgg_dual_module.html)
formal: new
needs: lie-modules.verma-homomorphisms coxeter-groups.bruhat-order
test: for sl_2 it is 0 → M(-λ-2) → M(λ) → L(λ) → 0; not: for sl_3 the complex has 3 nonzero Verma terms (degrees have 1, 2, 2, 1 summands).
from: cap:algebras.lie-modules-and-representations

### lie-modules.virasoro-density-module
kind: constructor
statement: For α, β in a field K of characteristic 0 the module V_{α,β} with basis v_n (n ∈ Z), d_m·v_n = -(α + n + βm)·v_{m+n}, c acting by 0, is a module over the Virasoro algebra: tensor densities on the circle.
as-functor: Family of objects of Vir-Mod parametrized by K²; V_{α,β} ≅ V_{α+1,β}.
why: characteristic 0: standing hypothesis of lie-algebras.virasoro
origin: native
compute: all computable K
engines: Sage: sage.algebras.lie_algebras.virasoro ChargelessRepresentation (https://doc.sagemath.org/html/en/reference/algebras/sage/algebras/lie_algebras/virasoro.html), sage.algebras.lie_algebras.virasoro ChargelessRepresentation.{parameters, virasoro_algebra}, sage.algebras.lie_algebras.virasoro VirasoroAlgebra.chargeless_representation
formal: new
needs: lie-algebras.virasoro
test: the functions on the circle (one value of β) contain the trivial module; not: V_{α,β} is irreducible for all α,β.
from: cap:algebras.lie-modules-and-representations

### lie-modules.simple-roots-of-tensor-product
kind: method
statement: For finite-dimensional modules over split semisimple L in characteristic 0, L(λ)⊗L(μ) ≅ ⊕ L(ν)^{c} with multiplicities computed from characters in weyl-characters.product.
as-functor: The Grothendieck ring of finite-dimensional modules is isomorphic to weyl-characters.object by the character.
why: finite-dimensional: characters are finite sums; characteristic 0: complete reducibility
origin: derived lie-modules.tensor-product weyl-characters.product
compute: all finite Cartan types; Brauer-Klimyk formula
engines: Oscar: tensor_product_decomposition (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LieAlgebras/src/SSLieAlgebraModule.jl); GAP: DecomposeTensorProduct (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/lierep.gd)
formal: new
needs: lie-modules.weyl-complete-reducibility weyl-characters.product
test: for sl_3, V⊗V* = L(1,1) ⊕ L(0,0); not: V⊗V for sl_3 contains the trivial module.
from: none

### lie-modules.lie-theorem
kind: theorem
statement: Let L be a solvable Lie algebra over a field of characteristic 0 and V ≠ 0 a finite-dimensional L-module on which every x ∈ L is triangularizable. Then V has a common eigenvector, hence a flag of submodules with one-dimensional quotients, and [L,L] acts by nilpotent endomorphisms.
as-functor: Existence only; the flag is not natural, the set of weights with multiplicities is.
why: solvable: sl_2 on Q² has no common eigenvector; characteristic 0: the Heisenberg algebra acts irreducibly on F_p[x]/(x^p); triangularizable: rotation of R²
origin: native
compute: over a computable field with the eigenvalues; iterate common eigenvectors along the derived series
engines: none
formal: mathlib LieModule.exists_nontrivial_weightSpace_of_isSolvable (the common eigenvector) ; new for the flag and the nilpotent action of [L,L]
needs: lie-algebras.is-solvable lie-modules.weight-space lie-modules.submodule-quotient
test: upper triangular matrices on Q^n have the eigenvector e_1; not: a solvable Lie algebra over Q acts by commuting matrices on every module.
from: ; Mathlib/Algebra/Lie/LieTheorem.lean
