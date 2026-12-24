# root-systems: Root data and root systems
objects: A root pairing over a commutative ring R: modules M, N in perfect duality <,>, a set Φ with injections α: Φ → M, α^∨: Φ → N, <α_i,α_i^∨> = 2, and reflections s_i(x) = x - <x,α_i^∨>α_i permuting the roots, dually the coroots. A root system is a root pairing over a field in which roots span M and coroots span N; a root datum has R = Z, M, N free of finite rank. No simple system is chosen.
morphisms: Pairs of linear maps M → M', N' → N adjoint to each other with a bijection Φ → Φ' compatible with roots and coroots.
kind: existence
paired-with: based-root-systems; based-root-systems.forget-base
equality: Equality of roots in M; isomorphism of finite root systems decided by Cartan type.
forgets-to: root-systems.forget-to-modules root-systems.coroot-dual
parallel-routes: none

### root-systems.object
kind: constructor
statement: From a subset Φ of M and coroots with the axioms; for a finite spanning subset not containing 0 of a vector space of characteristic 0 the coroot of a root is determined by the root.
as-functor: Objects of the category; for finite spanning Φ with 0 ∉ Φ in characteristic 0 the coroots are determined, so (M,N,Φ) ↦ (M,Φ) is full and faithful on isomorphisms.
why: finite and characteristic 0: otherwise two coroots for the same root can exist
origin: native
compute: finite Φ: check of axioms
engines: Oscar: root_system (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/BasisLieHighestWeight/src/BirationalSequence.jl); Sage: sage.combinat.root_system.root_system RootSystem (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html), sage.combinat.root_system.cartan_type CartanType_abstract.root_system (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_type.html), sage.combinat.root_system.cartan_matrix CartanMatrix.root_system (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html); GAP: RootSystem (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib RootPairing, RootPairing.IsRootSystem, RootPairing.mk'' (from roots and coroots over a field of characteristic 0), RootPairing.IsRootSystem.ext (the roots determine the coroots)
needs: 025.dual
test: {±1} ⊂ Q with coroots ±2 is type A1; not: {±1, 3} with coroots 2/x is a root system in Q.
from: cap:combinatorics.enumeration-and-structures

### root-systems.forget-to-modules
kind: functor
statement: (M,N,Φ) ↦ the dual pair (M,N); the span of Φ in M is the root lattice Q(Φ) (over Z) and of coroots Q^∨.
as-functor: Functor to pairs of modules in perfect duality.
why: none
origin: native
compute: no computation
engines: Sage: sage.combinat.root_system.root_system RootSystem.{root_lattice, root_space, coroot_lattice, coroot_space} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html), sage.combinat.root_system.root_space RootSpace (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_space.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{coroot_lattice, coroot_space} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.cartan_matrix CartanMatrix.root_space (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/cartan_matrix.html)
formal: mathlib RootPairing.rootSpan
needs: 025.dual
test: the root lattice of A1 has index 2 in its weight lattice; not: the root lattice of G2 is a proper sublattice of its weight lattice.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.root_space RootSpaceElement.to_ambient

### root-systems.coroot-dual
kind: functor
statement: (M,N,Φ,α,α^∨) ↦ (N,M,Φ,α^∨,α), a contravariant involution; it exchanges B_n and C_n.
as-functor: Functor RootPairings^op → RootPairings with square the identity.
why: none
origin: native
compute: swap of data
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.dual_type_cospace (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.to_dual_type_cospace; Oscar: dual (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/GModule/src/GModule.jl)
formal: mathlib RootPairing.flip, CartanMatrix.DynkinType.dual_B, CartanMatrix.DynkinType.dual_C (exchange of B and C, on types) ; new for the action on morphisms
needs: root-systems.object
test: the dual of a long root of B2 is short; not: the dual of B3 is isomorphic to B3.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.root_space RootSpace.to_coroot_space_morphism

### root-systems.scalar-product
kind: map
statement: The pairing <,>: M × N → R and the integers <α,β^∨>; for finite Φ whose pairings <α,β^∨> lie in an ordered subfield (e.g. crystallographic, characteristic 0) the form (x,y) = Σ_α <x,α^∨><y,α^∨> is invariant and nondegenerate on the span of the roots.
as-functor: Natural bilinear map; the canonical form is natural for isomorphisms.
why: finite: the sum over roots; ordered subfield: for the roots of the complex reflection group G(3,3,3) over Q(ζ_3) the form is 0; for infinite Φ an invariant form is extra data (symmetrizer)
origin: native
compute: direct
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{scalar, symmetric_form, norm_squared} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_space RootSpaceElement.scalar (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_space.html), sage.combinat.root_system.weight_space WeightSpaceElement.scalar (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_space.html); Oscar: dot (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/AlgebraicGeometry/ToricVarieties/Proj/constructors.jl); GAP: BilinearFormMat (https://github.com/gap-system/gap/blob/4947b6e6e59becf7f7cf7662087c7b9938454ab0/lib/alglie.gd)
formal: mathlib RootPairing.RootForm, RootPairing.rootForm_reflection_reflection_apply (invariance), RootPairing.rootForm_restrict_nondegenerate_of_ordered, RootPairing.rootForm_restrict_nondegenerate_of_isAnisotropic (nondegenerate on the span of the roots)
needs: root-systems.object
test: <α,β^∨><β,α^∨> ∈ {0,1,2,3} for non-proportional roots of a finite crystallographic system; not: <α,β^∨> = <β,α^∨> always.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.ambient_space AmbientSpaceElement.inner_product combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ElementMethods.symmetric_form combinat.root_system.type_affine AmbientSpace.Element.inner_product

### root-systems.reflection
kind: map
statement: s_α(x) = x - <x,α^∨>α on M and its transpose on N; s_α² = 1, s_α Φ = Φ. The group generated is the Weyl group W(Φ).
as-functor: Map Φ → Aut(M,N,Φ), equivariant for isomorphisms: s_{gα} = g s_α g^-1.
why: none
origin: native
compute: direct
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{reflection, associated_reflection} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.ambient_space AmbientSpace.reflection (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/ambient_space.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{projection, weyl_group}; Oscar: reflect (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl)
formal: mathlib RootPairing.reflection, RootPairing.coreflection, RootPairing.reflection_sq, RootPairing.mapsTo_reflection_root, RootPairing.weylGroup
needs: root-systems.object
test: in A2, s_α β = α + β for simple α ≠ β; not: s_α fixes α.
from: cap:combinatorics.enumeration-and-structures

### root-systems.roots-and-coroots
kind: method
statement: The set Φ with the bijection α ↔ α^∨; membership of x ∈ M in Φ; -α ∈ Φ. Long and short roots of an irreducible reduced finite crystallographic system are the at most two W-orbits by length.
as-functor: Φ is a functor to sets; length classes are natural for irreducible finite systems.
why: finite irreducible: lengths are compared by the canonical form, for reducible systems lengths in different components are not comparable
origin: native
compute: finite Φ: orbit of simple roots under reflections; infinite Φ: membership by reflecting to the dominant chamber
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{roots, long_roots, short_roots} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{associated_coroot, is_long_root, is_short_root}; Oscar: roots (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/Combinatorics/Graphs/functions.jl), coroots (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl), is_root (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/LinearAlgebraicGroups/src/LinearAlgebraicGroup.jl), is_coroot, number_of_roots, coroot
formal: mathlib RootPairing.root
needs: root-systems.object root-systems.reflection
test: G2 has 6 long and 6 short roots; not: the sum of two roots is always a root or 0.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.ambient_space AmbientSpaceElement.associated_coroot combinat.root_system.root_space RootSpaceElement.associated_coroot combinat.root_system.type_affine AmbientSpace.Element.associated_coroot combinat.root_system.type_* AmbientSpace.root

### root-systems.weight-lattice
kind: method
statement: P(Φ) = {x ∈ M⊗Q : <x,α^∨> ∈ Z for all α}, for a crystallographic system whose coroots span; Q(Φ) ⊆ P(Φ) and P/Q is finite of order det of the Cartan matrix for finite Φ.
as-functor: Functor to lattices on isomorphisms; semisimple root data with root system Φ correspond to the lattices X with Q ⊆ X ⊆ P.
why: coroots span: otherwise P has a vector space inside
origin: native
compute: finite Cartan type: Smith form of the Cartan matrix
engines: Sage: sage.combinat.root_system.root_system RootSystem.{weight_lattice, weight_space, coweight_lattice, coweight_space} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html), sage.combinat.root_system.weight_space WeightSpace (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_space.html), sage.combinat.root_system.weight_lattice_realizations WeightLatticeRealizations.ElementMethods.to_weight_space (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_lattice_realizations.html), sage.combinat.root_system.weight_space WeightSpaceElement.to_weight_space; Oscar: weight_lattice (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl)
formal: lean-categories LeanCategories/Algebra/IntegralWeightPredicates.lean (the set of integral weights of a Lie algebra with a Cartan subalgebra), LeanCategories/Algebra/RootSystemFundamentalGroup.lean (the quotient P/Q for given P and Q) ; new for P of a root system, Q ⊆ P and |P/Q| = det of the Cartan matrix
needs: root-systems.scalar-product
test: P/Q for D4 is Z/2×Z/2; not: P/Q for E8 is nontrivial.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.weight_space WeightSpaceElement.to_ambient

### root-systems.irreducible-components
kind: theorem
statement: Every root system is the direct sum of irreducible ones, uniquely: components are the classes of the relation generated by <α,β^∨> ≠ 0. Finite reduced irreducible crystallographic systems over a field of characteristic 0 are A_n,…,G2; the non-reduced ones are BC_n.
as-functor: Functor to families of irreducible objects; W is the (restricted) product of the Weyl groups.
why: finite: classification; crystallographic: H3 has no integral structure
origin: native
compute: finite Φ; graph components and type recognition
engines: Sage: sage.combinat.root_system.root_system RootSystem.is_irreducible (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html); Oscar: root_system_type_with_ordering (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/src/LieTheory/RootSystem.jl), is_simple (https://github.com/oscar-system/Oscar.jl/blob/bdfb8c11e6ccfb9c3f558263aac3a5e0f0cc2e5d/experimental/FiniteRingUnits/src/Ktheory.jl)
formal: mathlib RootPairing.IsIrreducible (definition), RootPairing.Base.equivOfCartanMatrixEq (the Cartan matrix determines the system), Matrix.IsFiniteCartan.hasDynkinType_addLeaf_A (a part of the classification) ; new for the decomposition, the complete classification and BC_n
needs: root-systems.roots-and-coroots cartan-types.finite-type-classification
test: {±e1, ±e2} is A1×A1; not: D4 is reducible.
from: cap:combinatorics.enumeration-and-structures

### root-systems.ambient-realization
kind: constructor
statement: Standard coordinates: finite types in Q^n with explicit roots (A_{n-1}: e_i - e_j; B_n: ±e_i±e_j, ±e_i; …; E8 in Q^8), with isometric map from the root or weight space. Affine types add δ and Λ_0 coordinates.
as-functor: Chosen embedding: a morphism from the root system to a root system in a Euclidean space; not canonical.
why: finite type gives a Euclidean model; affine type needs the extra coordinates because the form is degenerate
origin: native
compute: tables; linear map in given bases
engines: Sage: sage.combinat.root_system.root_system RootSystem.{ambient_space, ambient_lattice, coambient_space} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_system.html), sage.combinat.root_system.ambient_space AmbientSpace.{to_ambient_space_morphism, from_vector_notation, smallest_base_ring} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/ambient_space.html), sage.combinat.root_system.root_space RootSpace.to_ambient_space_morphism (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_space.html), sage.combinat.root_system.weight_space WeightSpace.to_ambient_space_morphism (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/weight_space.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.to_ambient (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html)
formal: lean-categories LeanCategories/ForMathlib/HumphreysClassicalRootModels.lean, LeanCategories/ForMathlib/HumphreysE8RootModel.lean, LeanCategories/ForMathlib/HumphreysF4RootModel.lean, LeanCategories/ForMathlib/HumphreysExceptionalCrystallographicRootModels.lean (the root sets in coordinates over ℝ, without the axioms) ; mathlib Matrix.IsFiniteCartan.toRootPairing (a root system from its Cartan matrix) ; new for the proofs, the isometric map and the affine types
needs: root-systems.object
test: A2 lies in the plane x+y+z = 0 of Q³; not: e1 is a root of D4.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_* AmbientSpace.* combinat.root_system.ambient_space AmbientSpaceElement.{coerce_to_e6, coerce_to_e7, coerce_to_sl, to_ambient} combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.to_ambient_space_morphism combinat.root_system.type_reducible AmbientSpace.{ambient_spaces, component_types, inject_weights}

### root-systems.real-and-imaginary-roots
kind: method
statement: For a symmetrizable generalized Cartan matrix with invariant form, a root is real if it is in the Weyl orbit of a simple root, equivalently (α,α) > 0, and imaginary otherwise; in affine type the imaginary roots are the nonzero multiples of δ, the null root.
as-functor: Partition of the set of roots of kac-moody-algebras, invariant under W and isomorphisms.
why: symmetrizable: the inequality needs the form
origin: native
compute: reduce by simple reflections to minimal height
engines: Sage: sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ElementMethods.{is_imaginary_root, is_real_root} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/root_lattice_realizations.html), sage.combinat.root_system.root_lattice_realizations RootLatticeRealizations.ParentMethods.{null_root, null_coroot, basic_imaginary_roots, positive_imaginary_roots, positive_real_roots}
formal: new
needs: root-systems.roots-and-coroots kac-moody-algebras.invariant-form
test: in A1^(1), δ = α_0 + α_1 is imaginary; not: finite root systems have imaginary roots.
from: cap:combinatorics.enumeration-and-structures

### root-systems.super-roots
kind: method
statement: For gl(m|n): even roots ε_i-ε_j and δ_i-δ_j, odd roots ±(ε_i-δ_j), with form (ε_i,ε_i) = 1, (δ_j,δ_j) = -1; odd roots are isotropic.
as-functor: Object of a category of root data with parity.
why: none
origin: native
compute: explicit
engines: Sage: sage.combinat.root_system.type_super_A AmbientSpace.{positive_even_roots, positive_odd_roots, negative_even_roots, negative_odd_roots, positive_roots, negative_roots, highest_root, simple_root, simple_coroot, fundamental_weight} (https://doc.sagemath.org/html/en/reference/combinat/sage/combinat/root_system/type_super_A.html)
formal: new
needs: cartan-types.super-type
test: gl(2|1) has 1 positive even root and 2 positive odd roots; not: odd roots of gl(m|n) have nonzero norm.
from: cap:combinatorics.enumeration-and-structures; Sage names of the same operation: combinat.root_system.type_super_A AmbientSpace.* combinat.root_system.type_super_A AmbientSpace.Element.*

### root-systems.root-string
kind: theorem
statement: Φ finite crystallographic over a ring of characteristic 0 without zero divisors, α, β ∈ Φ linearly independent: {k ∈ Z : β+kα ∈ Φ} is an interval [-p,q] with p, q ≥ 0 and p-q = <β,α^∨> and p+q ≤ 3.
as-functor: Function (α,β) ↦ (p,q), natural for isomorphisms; s_α reverses the string.
why: finite: otherwise strings can be infinite or broken; linearly independent: for β = α reduced the set is {-2,0}, not an interval
origin: native
compute: finite Φ: membership tests
engines: none
formal: mathlib RootPairing.setOfPred_root_add_zsmul_eq_Icc_of_linearIndependent, RootPairing.chainBotCoeff_sub_chainTopCoeff, RootPairing.chainBotCoeff_add_chainTopCoeff_le_three (with p = RootPairing.chainBotCoeff and q = RootPairing.chainTopCoeff)
needs: root-systems.roots-and-coroots root-systems.reflection
test: in G2 the string of a short simple root through the long simple root has p = 0, q = 3; not: in A2 a string has 3 roots.
from: review: Bourbaki, Lie VI §1.3; Mathlib LinearAlgebra.RootSystem.Chain
